// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recipe_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NutritionInfo {

@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? get protein;@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? get fat;@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? get carbs;@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? get fiber;@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? get sugar;@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? get sodium;
/// Create a copy of NutritionInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NutritionInfoCopyWith<NutritionInfo> get copyWith => _$NutritionInfoCopyWithImpl<NutritionInfo>(this as NutritionInfo, _$identity);

  /// Serializes this NutritionInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NutritionInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NutritionInfo&&(identical(other.protein, _this.protein) || other.protein == _this.protein)&&(identical(other.fat, _this.fat) || other.fat == _this.fat)&&(identical(other.carbs, _this.carbs) || other.carbs == _this.carbs)&&(identical(other.fiber, _this.fiber) || other.fiber == _this.fiber)&&(identical(other.sugar, _this.sugar) || other.sugar == _this.sugar)&&(identical(other.sodium, _this.sodium) || other.sodium == _this.sodium));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NutritionInfo;
  return Object.hash(runtimeType,_this.protein,_this.fat,_this.carbs,_this.fiber,_this.sugar,_this.sodium);
}

@override
String toString() {
  final _this = this as NutritionInfo;
  return 'NutritionInfo(protein: ${_this.protein}, fat: ${_this.fat}, carbs: ${_this.carbs}, fiber: ${_this.fiber}, sugar: ${_this.sugar}, sodium: ${_this.sodium})';
}


}

/// @nodoc
abstract mixin class $NutritionInfoCopyWith<$Res>  {
  factory $NutritionInfoCopyWith(NutritionInfo value, $Res Function(NutritionInfo) _then) = _$NutritionInfoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? protein,@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? fat,@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? carbs,@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? fiber,@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? sugar,@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? sodium
});




}
/// @nodoc
class _$NutritionInfoCopyWithImpl<$Res>
    implements $NutritionInfoCopyWith<$Res> {
  _$NutritionInfoCopyWithImpl(this._self, this._then);

  final NutritionInfo _self;
  final $Res Function(NutritionInfo) _then;

/// Create a copy of NutritionInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? protein = freezed,Object? fat = freezed,Object? carbs = freezed,Object? fiber = freezed,Object? sugar = freezed,Object? sodium = freezed,}) {
  return _then(NutritionInfo(
protein: freezed == protein ? _self.protein : protein // ignore: cast_nullable_to_non_nullable
as num?,fat: freezed == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as num?,carbs: freezed == carbs ? _self.carbs : carbs // ignore: cast_nullable_to_non_nullable
as num?,fiber: freezed == fiber ? _self.fiber : fiber // ignore: cast_nullable_to_non_nullable
as num?,sugar: freezed == sugar ? _self.sugar : sugar // ignore: cast_nullable_to_non_nullable
as num?,sodium: freezed == sodium ? _self.sodium : sodium // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}

}


/// Adds pattern-matching-related methods to [NutritionInfo].
extension NutritionInfoPatterns on NutritionInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NutritionInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NutritionInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NutritionInfo value)  $default,){
final _that = this;
switch (_that) {
case _NutritionInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NutritionInfo value)?  $default,){
final _that = this;
switch (_that) {
case _NutritionInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? protein, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? fat, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? carbs, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? fiber, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? sugar, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? sodium)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NutritionInfo() when $default != null:
return $default(_that.protein,_that.fat,_that.carbs,_that.fiber,_that.sugar,_that.sodium);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? protein, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? fat, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? carbs, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? fiber, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? sugar, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? sodium)  $default,) {final _that = this;
switch (_that) {
case _NutritionInfo():
return $default(_that.protein,_that.fat,_that.carbs,_that.fiber,_that.sugar,_that.sodium);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? protein, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? fat, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? carbs, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? fiber, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? sugar, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? sodium)?  $default,) {final _that = this;
switch (_that) {
case _NutritionInfo() when $default != null:
return $default(_that.protein,_that.fat,_that.carbs,_that.fiber,_that.sugar,_that.sodium);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NutritionInfo implements NutritionInfo {
  const _NutritionInfo({@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) this.protein, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) this.fat, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) this.carbs, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) this.fiber, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) this.sugar, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) this.sodium});
  factory _NutritionInfo.fromJson(Map<String, dynamic> json) => _$NutritionInfoFromJson(json);

@override@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) final  num? protein;
@override@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) final  num? fat;
@override@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) final  num? carbs;
@override@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) final  num? fiber;
@override@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) final  num? sugar;
@override@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) final  num? sodium;

/// Create a copy of NutritionInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NutritionInfoCopyWith<_NutritionInfo> get copyWith => __$NutritionInfoCopyWithImpl<_NutritionInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NutritionInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NutritionInfo&&(identical(other.protein, protein) || other.protein == protein)&&(identical(other.fat, fat) || other.fat == fat)&&(identical(other.carbs, carbs) || other.carbs == carbs)&&(identical(other.fiber, fiber) || other.fiber == fiber)&&(identical(other.sugar, sugar) || other.sugar == sugar)&&(identical(other.sodium, sodium) || other.sodium == sodium));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,protein,fat,carbs,fiber,sugar,sodium);
}

@override
String toString() {
    return 'NutritionInfo(protein: $protein, fat: $fat, carbs: $carbs, fiber: $fiber, sugar: $sugar, sodium: $sodium)';
}


}

/// @nodoc
abstract mixin class _$NutritionInfoCopyWith<$Res> implements $NutritionInfoCopyWith<$Res> {
  factory _$NutritionInfoCopyWith(_NutritionInfo value, $Res Function(_NutritionInfo) _then) = __$NutritionInfoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? protein,@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? fat,@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? carbs,@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? fiber,@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? sugar,@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? sodium
});




}
/// @nodoc
class __$NutritionInfoCopyWithImpl<$Res>
    implements _$NutritionInfoCopyWith<$Res> {
  __$NutritionInfoCopyWithImpl(this._self, this._then);

  final _NutritionInfo _self;
  final $Res Function(_NutritionInfo) _then;

/// Create a copy of NutritionInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? protein = freezed,Object? fat = freezed,Object? carbs = freezed,Object? fiber = freezed,Object? sugar = freezed,Object? sodium = freezed,}) {
  return _then(_NutritionInfo(
protein: freezed == protein ? _self.protein : protein // ignore: cast_nullable_to_non_nullable
as num?,fat: freezed == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as num?,carbs: freezed == carbs ? _self.carbs : carbs // ignore: cast_nullable_to_non_nullable
as num?,fiber: freezed == fiber ? _self.fiber : fiber // ignore: cast_nullable_to_non_nullable
as num?,sugar: freezed == sugar ? _self.sugar : sugar // ignore: cast_nullable_to_non_nullable
as num?,sodium: freezed == sodium ? _self.sodium : sodium // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}


}


/// @nodoc
mixin _$TagOut {

 String get id; String get name; int get recipeCount;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;
/// Create a copy of TagOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TagOutCopyWith<TagOut> get copyWith => _$TagOutCopyWithImpl<TagOut>(this as TagOut, _$identity);

  /// Serializes this TagOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TagOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TagOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.recipeCount, _this.recipeCount) || other.recipeCount == _this.recipeCount)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TagOut;
  return Object.hash(runtimeType,_this.id,_this.name,_this.recipeCount,_this.createdAt);
}

@override
String toString() {
  final _this = this as TagOut;
  return 'TagOut(id: ${_this.id}, name: ${_this.name}, recipeCount: ${_this.recipeCount}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $TagOutCopyWith<$Res>  {
  factory $TagOutCopyWith(TagOut value, $Res Function(TagOut) _then) = _$TagOutCopyWithImpl;
@useResult
$Res call({
 String id, String name, int recipeCount,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt
});




}
/// @nodoc
class _$TagOutCopyWithImpl<$Res>
    implements $TagOutCopyWith<$Res> {
  _$TagOutCopyWithImpl(this._self, this._then);

  final TagOut _self;
  final $Res Function(TagOut) _then;

/// Create a copy of TagOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? recipeCount = null,Object? createdAt = freezed,}) {
  return _then(TagOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,recipeCount: null == recipeCount ? _self.recipeCount : recipeCount // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [TagOut].
extension TagOutPatterns on TagOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TagOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TagOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TagOut value)  $default,){
final _that = this;
switch (_that) {
case _TagOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TagOut value)?  $default,){
final _that = this;
switch (_that) {
case _TagOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  int recipeCount, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TagOut() when $default != null:
return $default(_that.id,_that.name,_that.recipeCount,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  int recipeCount, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _TagOut():
return $default(_that.id,_that.name,_that.recipeCount,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  int recipeCount, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _TagOut() when $default != null:
return $default(_that.id,_that.name,_that.recipeCount,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TagOut implements TagOut {
  const _TagOut({required this.id, required this.name, required this.recipeCount, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt});
  factory _TagOut.fromJson(Map<String, dynamic> json) => _$TagOutFromJson(json);

@override final  String id;
@override final  String name;
@override final  int recipeCount;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;

/// Create a copy of TagOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TagOutCopyWith<_TagOut> get copyWith => __$TagOutCopyWithImpl<_TagOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TagOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TagOut&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.recipeCount, recipeCount) || other.recipeCount == recipeCount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,recipeCount,createdAt);
}

@override
String toString() {
    return 'TagOut(id: $id, name: $name, recipeCount: $recipeCount, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$TagOutCopyWith<$Res> implements $TagOutCopyWith<$Res> {
  factory _$TagOutCopyWith(_TagOut value, $Res Function(_TagOut) _then) = __$TagOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, int recipeCount,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt
});




}
/// @nodoc
class __$TagOutCopyWithImpl<$Res>
    implements _$TagOutCopyWith<$Res> {
  __$TagOutCopyWithImpl(this._self, this._then);

  final _TagOut _self;
  final $Res Function(_TagOut) _then;

/// Create a copy of TagOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? recipeCount = null,Object? createdAt = freezed,}) {
  return _then(_TagOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,recipeCount: null == recipeCount ? _self.recipeCount : recipeCount // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$TagCreate {

 String get name;
/// Create a copy of TagCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TagCreateCopyWith<TagCreate> get copyWith => _$TagCreateCopyWithImpl<TagCreate>(this as TagCreate, _$identity);

  /// Serializes this TagCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TagCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TagCreate&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TagCreate;
  return Object.hash(runtimeType,_this.name);
}

@override
String toString() {
  final _this = this as TagCreate;
  return 'TagCreate(name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $TagCreateCopyWith<$Res>  {
  factory $TagCreateCopyWith(TagCreate value, $Res Function(TagCreate) _then) = _$TagCreateCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class _$TagCreateCopyWithImpl<$Res>
    implements $TagCreateCopyWith<$Res> {
  _$TagCreateCopyWithImpl(this._self, this._then);

  final TagCreate _self;
  final $Res Function(TagCreate) _then;

/// Create a copy of TagCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,}) {
  return _then(TagCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TagCreate].
extension TagCreatePatterns on TagCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TagCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TagCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TagCreate value)  $default,){
final _that = this;
switch (_that) {
case _TagCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TagCreate value)?  $default,){
final _that = this;
switch (_that) {
case _TagCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TagCreate() when $default != null:
return $default(_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name)  $default,) {final _that = this;
switch (_that) {
case _TagCreate():
return $default(_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name)?  $default,) {final _that = this;
switch (_that) {
case _TagCreate() when $default != null:
return $default(_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TagCreate implements TagCreate {
  const _TagCreate({required this.name});
  factory _TagCreate.fromJson(Map<String, dynamic> json) => _$TagCreateFromJson(json);

@override final  String name;

/// Create a copy of TagCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TagCreateCopyWith<_TagCreate> get copyWith => __$TagCreateCopyWithImpl<_TagCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TagCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TagCreate&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name);
}

@override
String toString() {
    return 'TagCreate(name: $name)';
}


}

/// @nodoc
abstract mixin class _$TagCreateCopyWith<$Res> implements $TagCreateCopyWith<$Res> {
  factory _$TagCreateCopyWith(_TagCreate value, $Res Function(_TagCreate) _then) = __$TagCreateCopyWithImpl;
@override @useResult
$Res call({
 String name
});




}
/// @nodoc
class __$TagCreateCopyWithImpl<$Res>
    implements _$TagCreateCopyWith<$Res> {
  __$TagCreateCopyWithImpl(this._self, this._then);

  final _TagCreate _self;
  final $Res Function(_TagCreate) _then;

/// Create a copy of TagCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(_TagCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$TagUpdate {

 String get name;
/// Create a copy of TagUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TagUpdateCopyWith<TagUpdate> get copyWith => _$TagUpdateCopyWithImpl<TagUpdate>(this as TagUpdate, _$identity);

  /// Serializes this TagUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TagUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TagUpdate&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TagUpdate;
  return Object.hash(runtimeType,_this.name);
}

@override
String toString() {
  final _this = this as TagUpdate;
  return 'TagUpdate(name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $TagUpdateCopyWith<$Res>  {
  factory $TagUpdateCopyWith(TagUpdate value, $Res Function(TagUpdate) _then) = _$TagUpdateCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class _$TagUpdateCopyWithImpl<$Res>
    implements $TagUpdateCopyWith<$Res> {
  _$TagUpdateCopyWithImpl(this._self, this._then);

  final TagUpdate _self;
  final $Res Function(TagUpdate) _then;

/// Create a copy of TagUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,}) {
  return _then(TagUpdate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TagUpdate].
extension TagUpdatePatterns on TagUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TagUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TagUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TagUpdate value)  $default,){
final _that = this;
switch (_that) {
case _TagUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TagUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _TagUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TagUpdate() when $default != null:
return $default(_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name)  $default,) {final _that = this;
switch (_that) {
case _TagUpdate():
return $default(_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name)?  $default,) {final _that = this;
switch (_that) {
case _TagUpdate() when $default != null:
return $default(_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TagUpdate implements TagUpdate {
  const _TagUpdate({required this.name});
  factory _TagUpdate.fromJson(Map<String, dynamic> json) => _$TagUpdateFromJson(json);

@override final  String name;

/// Create a copy of TagUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TagUpdateCopyWith<_TagUpdate> get copyWith => __$TagUpdateCopyWithImpl<_TagUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TagUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TagUpdate&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name);
}

@override
String toString() {
    return 'TagUpdate(name: $name)';
}


}

/// @nodoc
abstract mixin class _$TagUpdateCopyWith<$Res> implements $TagUpdateCopyWith<$Res> {
  factory _$TagUpdateCopyWith(_TagUpdate value, $Res Function(_TagUpdate) _then) = __$TagUpdateCopyWithImpl;
@override @useResult
$Res call({
 String name
});




}
/// @nodoc
class __$TagUpdateCopyWithImpl<$Res>
    implements _$TagUpdateCopyWith<$Res> {
  __$TagUpdateCopyWithImpl(this._self, this._then);

  final _TagUpdate _self;
  final $Res Function(_TagUpdate) _then;

/// Create a copy of TagUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(_TagUpdate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SubStepData {

 String get text; int get durationMinutes; int get position;
/// Create a copy of SubStepData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubStepDataCopyWith<SubStepData> get copyWith => _$SubStepDataCopyWithImpl<SubStepData>(this as SubStepData, _$identity);

  /// Serializes this SubStepData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SubStepData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubStepData&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.durationMinutes, _this.durationMinutes) || other.durationMinutes == _this.durationMinutes)&&(identical(other.position, _this.position) || other.position == _this.position));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SubStepData;
  return Object.hash(runtimeType,_this.text,_this.durationMinutes,_this.position);
}

@override
String toString() {
  final _this = this as SubStepData;
  return 'SubStepData(text: ${_this.text}, durationMinutes: ${_this.durationMinutes}, position: ${_this.position})';
}


}

/// @nodoc
abstract mixin class $SubStepDataCopyWith<$Res>  {
  factory $SubStepDataCopyWith(SubStepData value, $Res Function(SubStepData) _then) = _$SubStepDataCopyWithImpl;
@useResult
$Res call({
 String text, int durationMinutes, int position
});




}
/// @nodoc
class _$SubStepDataCopyWithImpl<$Res>
    implements $SubStepDataCopyWith<$Res> {
  _$SubStepDataCopyWithImpl(this._self, this._then);

  final SubStepData _self;
  final $Res Function(SubStepData) _then;

/// Create a copy of SubStepData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = null,Object? durationMinutes = null,Object? position = null,}) {
  return _then(SubStepData(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SubStepData].
extension SubStepDataPatterns on SubStepData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubStepData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubStepData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubStepData value)  $default,){
final _that = this;
switch (_that) {
case _SubStepData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubStepData value)?  $default,){
final _that = this;
switch (_that) {
case _SubStepData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String text,  int durationMinutes,  int position)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubStepData() when $default != null:
return $default(_that.text,_that.durationMinutes,_that.position);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String text,  int durationMinutes,  int position)  $default,) {final _that = this;
switch (_that) {
case _SubStepData():
return $default(_that.text,_that.durationMinutes,_that.position);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String text,  int durationMinutes,  int position)?  $default,) {final _that = this;
switch (_that) {
case _SubStepData() when $default != null:
return $default(_that.text,_that.durationMinutes,_that.position);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubStepData implements SubStepData {
  const _SubStepData({required this.text, required this.durationMinutes, required this.position});
  factory _SubStepData.fromJson(Map<String, dynamic> json) => _$SubStepDataFromJson(json);

@override final  String text;
@override final  int durationMinutes;
@override final  int position;

/// Create a copy of SubStepData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubStepDataCopyWith<_SubStepData> get copyWith => __$SubStepDataCopyWithImpl<_SubStepData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubStepDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubStepData&&(identical(other.text, text) || other.text == text)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.position, position) || other.position == position));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,text,durationMinutes,position);
}

@override
String toString() {
    return 'SubStepData(text: $text, durationMinutes: $durationMinutes, position: $position)';
}


}

/// @nodoc
abstract mixin class _$SubStepDataCopyWith<$Res> implements $SubStepDataCopyWith<$Res> {
  factory _$SubStepDataCopyWith(_SubStepData value, $Res Function(_SubStepData) _then) = __$SubStepDataCopyWithImpl;
@override @useResult
$Res call({
 String text, int durationMinutes, int position
});




}
/// @nodoc
class __$SubStepDataCopyWithImpl<$Res>
    implements _$SubStepDataCopyWith<$Res> {
  __$SubStepDataCopyWithImpl(this._self, this._then);

  final _SubStepData _self;
  final $Res Function(_SubStepData) _then;

/// Create a copy of SubStepData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,Object? durationMinutes = null,Object? position = null,}) {
  return _then(_SubStepData(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$RecipeStepCreate {

 String? get title; String? get body; int? get durationMinutes; List<SubStepData>? get subSteps;
/// Create a copy of RecipeStepCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipeStepCreateCopyWith<RecipeStepCreate> get copyWith => _$RecipeStepCreateCopyWithImpl<RecipeStepCreate>(this as RecipeStepCreate, _$identity);

  /// Serializes this RecipeStepCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecipeStepCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipeStepCreate&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.durationMinutes, _this.durationMinutes) || other.durationMinutes == _this.durationMinutes)&&const DeepCollectionEquality().equals(other.subSteps, _this.subSteps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecipeStepCreate;
  return Object.hash(runtimeType,_this.title,_this.body,_this.durationMinutes,const DeepCollectionEquality().hash(_this.subSteps));
}

@override
String toString() {
  final _this = this as RecipeStepCreate;
  return 'RecipeStepCreate(title: ${_this.title}, body: ${_this.body}, durationMinutes: ${_this.durationMinutes}, subSteps: ${_this.subSteps})';
}


}

/// @nodoc
abstract mixin class $RecipeStepCreateCopyWith<$Res>  {
  factory $RecipeStepCreateCopyWith(RecipeStepCreate value, $Res Function(RecipeStepCreate) _then) = _$RecipeStepCreateCopyWithImpl;
@useResult
$Res call({
 String? title, String? body, int? durationMinutes, List<SubStepData>? subSteps
});




}
/// @nodoc
class _$RecipeStepCreateCopyWithImpl<$Res>
    implements $RecipeStepCreateCopyWith<$Res> {
  _$RecipeStepCreateCopyWithImpl(this._self, this._then);

  final RecipeStepCreate _self;
  final $Res Function(RecipeStepCreate) _then;

/// Create a copy of RecipeStepCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = freezed,Object? body = freezed,Object? durationMinutes = freezed,Object? subSteps = freezed,}) {
  return _then(RecipeStepCreate(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,durationMinutes: freezed == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int?,subSteps: freezed == subSteps ? _self.subSteps : subSteps // ignore: cast_nullable_to_non_nullable
as List<SubStepData>?,
  ));
}

}


/// Adds pattern-matching-related methods to [RecipeStepCreate].
extension RecipeStepCreatePatterns on RecipeStepCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecipeStepCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecipeStepCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecipeStepCreate value)  $default,){
final _that = this;
switch (_that) {
case _RecipeStepCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecipeStepCreate value)?  $default,){
final _that = this;
switch (_that) {
case _RecipeStepCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? title,  String? body,  int? durationMinutes,  List<SubStepData>? subSteps)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecipeStepCreate() when $default != null:
return $default(_that.title,_that.body,_that.durationMinutes,_that.subSteps);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? title,  String? body,  int? durationMinutes,  List<SubStepData>? subSteps)  $default,) {final _that = this;
switch (_that) {
case _RecipeStepCreate():
return $default(_that.title,_that.body,_that.durationMinutes,_that.subSteps);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? title,  String? body,  int? durationMinutes,  List<SubStepData>? subSteps)?  $default,) {final _that = this;
switch (_that) {
case _RecipeStepCreate() when $default != null:
return $default(_that.title,_that.body,_that.durationMinutes,_that.subSteps);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _RecipeStepCreate implements RecipeStepCreate {
  const _RecipeStepCreate({this.title, this.body, this.durationMinutes,  List<SubStepData>? subSteps}): _subSteps = subSteps;
  factory _RecipeStepCreate.fromJson(Map<String, dynamic> json) => _$RecipeStepCreateFromJson(json);

@override final  String? title;
@override final  String? body;
@override final  int? durationMinutes;
 final  List<SubStepData>? _subSteps;
@override List<SubStepData>? get subSteps {
  final value = _subSteps;
  if (value == null) return null;
  if (_subSteps is EqualUnmodifiableListView) return _subSteps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of RecipeStepCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecipeStepCreateCopyWith<_RecipeStepCreate> get copyWith => __$RecipeStepCreateCopyWithImpl<_RecipeStepCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecipeStepCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecipeStepCreate&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&const DeepCollectionEquality().equals(other.subSteps, _subSteps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,body,durationMinutes,const DeepCollectionEquality().hash(_subSteps));
}

@override
String toString() {
    return 'RecipeStepCreate(title: $title, body: $body, durationMinutes: $durationMinutes, subSteps: $subSteps)';
}


}

/// @nodoc
abstract mixin class _$RecipeStepCreateCopyWith<$Res> implements $RecipeStepCreateCopyWith<$Res> {
  factory _$RecipeStepCreateCopyWith(_RecipeStepCreate value, $Res Function(_RecipeStepCreate) _then) = __$RecipeStepCreateCopyWithImpl;
@override @useResult
$Res call({
 String? title, String? body, int? durationMinutes, List<SubStepData>? subSteps
});




}
/// @nodoc
class __$RecipeStepCreateCopyWithImpl<$Res>
    implements _$RecipeStepCreateCopyWith<$Res> {
  __$RecipeStepCreateCopyWithImpl(this._self, this._then);

  final _RecipeStepCreate _self;
  final $Res Function(_RecipeStepCreate) _then;

/// Create a copy of RecipeStepCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = freezed,Object? body = freezed,Object? durationMinutes = freezed,Object? subSteps = freezed,}) {
  return _then(_RecipeStepCreate(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,durationMinutes: freezed == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int?,subSteps: freezed == subSteps ? _self._subSteps : subSteps // ignore: cast_nullable_to_non_nullable
as List<SubStepData>?,
  ));
}


}


/// @nodoc
mixin _$RecipeStepUpdate {

 String? get title; String? get body; int? get durationMinutes; List<SubStepData>? get subSteps;
/// Create a copy of RecipeStepUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipeStepUpdateCopyWith<RecipeStepUpdate> get copyWith => _$RecipeStepUpdateCopyWithImpl<RecipeStepUpdate>(this as RecipeStepUpdate, _$identity);

  /// Serializes this RecipeStepUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecipeStepUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipeStepUpdate&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.durationMinutes, _this.durationMinutes) || other.durationMinutes == _this.durationMinutes)&&const DeepCollectionEquality().equals(other.subSteps, _this.subSteps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecipeStepUpdate;
  return Object.hash(runtimeType,_this.title,_this.body,_this.durationMinutes,const DeepCollectionEquality().hash(_this.subSteps));
}

@override
String toString() {
  final _this = this as RecipeStepUpdate;
  return 'RecipeStepUpdate(title: ${_this.title}, body: ${_this.body}, durationMinutes: ${_this.durationMinutes}, subSteps: ${_this.subSteps})';
}


}

/// @nodoc
abstract mixin class $RecipeStepUpdateCopyWith<$Res>  {
  factory $RecipeStepUpdateCopyWith(RecipeStepUpdate value, $Res Function(RecipeStepUpdate) _then) = _$RecipeStepUpdateCopyWithImpl;
@useResult
$Res call({
 String? title, String? body, int? durationMinutes, List<SubStepData>? subSteps
});




}
/// @nodoc
class _$RecipeStepUpdateCopyWithImpl<$Res>
    implements $RecipeStepUpdateCopyWith<$Res> {
  _$RecipeStepUpdateCopyWithImpl(this._self, this._then);

  final RecipeStepUpdate _self;
  final $Res Function(RecipeStepUpdate) _then;

/// Create a copy of RecipeStepUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = freezed,Object? body = freezed,Object? durationMinutes = freezed,Object? subSteps = freezed,}) {
  return _then(RecipeStepUpdate(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,durationMinutes: freezed == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int?,subSteps: freezed == subSteps ? _self.subSteps : subSteps // ignore: cast_nullable_to_non_nullable
as List<SubStepData>?,
  ));
}

}


/// Adds pattern-matching-related methods to [RecipeStepUpdate].
extension RecipeStepUpdatePatterns on RecipeStepUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecipeStepUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecipeStepUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecipeStepUpdate value)  $default,){
final _that = this;
switch (_that) {
case _RecipeStepUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecipeStepUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _RecipeStepUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? title,  String? body,  int? durationMinutes,  List<SubStepData>? subSteps)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecipeStepUpdate() when $default != null:
return $default(_that.title,_that.body,_that.durationMinutes,_that.subSteps);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? title,  String? body,  int? durationMinutes,  List<SubStepData>? subSteps)  $default,) {final _that = this;
switch (_that) {
case _RecipeStepUpdate():
return $default(_that.title,_that.body,_that.durationMinutes,_that.subSteps);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? title,  String? body,  int? durationMinutes,  List<SubStepData>? subSteps)?  $default,) {final _that = this;
switch (_that) {
case _RecipeStepUpdate() when $default != null:
return $default(_that.title,_that.body,_that.durationMinutes,_that.subSteps);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _RecipeStepUpdate implements RecipeStepUpdate {
  const _RecipeStepUpdate({this.title, this.body, this.durationMinutes,  List<SubStepData>? subSteps}): _subSteps = subSteps;
  factory _RecipeStepUpdate.fromJson(Map<String, dynamic> json) => _$RecipeStepUpdateFromJson(json);

@override final  String? title;
@override final  String? body;
@override final  int? durationMinutes;
 final  List<SubStepData>? _subSteps;
@override List<SubStepData>? get subSteps {
  final value = _subSteps;
  if (value == null) return null;
  if (_subSteps is EqualUnmodifiableListView) return _subSteps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of RecipeStepUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecipeStepUpdateCopyWith<_RecipeStepUpdate> get copyWith => __$RecipeStepUpdateCopyWithImpl<_RecipeStepUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecipeStepUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecipeStepUpdate&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&const DeepCollectionEquality().equals(other.subSteps, _subSteps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,body,durationMinutes,const DeepCollectionEquality().hash(_subSteps));
}

@override
String toString() {
    return 'RecipeStepUpdate(title: $title, body: $body, durationMinutes: $durationMinutes, subSteps: $subSteps)';
}


}

/// @nodoc
abstract mixin class _$RecipeStepUpdateCopyWith<$Res> implements $RecipeStepUpdateCopyWith<$Res> {
  factory _$RecipeStepUpdateCopyWith(_RecipeStepUpdate value, $Res Function(_RecipeStepUpdate) _then) = __$RecipeStepUpdateCopyWithImpl;
@override @useResult
$Res call({
 String? title, String? body, int? durationMinutes, List<SubStepData>? subSteps
});




}
/// @nodoc
class __$RecipeStepUpdateCopyWithImpl<$Res>
    implements _$RecipeStepUpdateCopyWith<$Res> {
  __$RecipeStepUpdateCopyWithImpl(this._self, this._then);

  final _RecipeStepUpdate _self;
  final $Res Function(_RecipeStepUpdate) _then;

/// Create a copy of RecipeStepUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = freezed,Object? body = freezed,Object? durationMinutes = freezed,Object? subSteps = freezed,}) {
  return _then(_RecipeStepUpdate(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,durationMinutes: freezed == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int?,subSteps: freezed == subSteps ? _self._subSteps : subSteps // ignore: cast_nullable_to_non_nullable
as List<SubStepData>?,
  ));
}


}


/// @nodoc
mixin _$RecipeStepOut {

 String get id; String get title; String get body; int get position; int get durationMinutes; String get imagePath; List<SubStepData> get subSteps;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt;
/// Create a copy of RecipeStepOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipeStepOutCopyWith<RecipeStepOut> get copyWith => _$RecipeStepOutCopyWithImpl<RecipeStepOut>(this as RecipeStepOut, _$identity);

  /// Serializes this RecipeStepOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecipeStepOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipeStepOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.durationMinutes, _this.durationMinutes) || other.durationMinutes == _this.durationMinutes)&&(identical(other.imagePath, _this.imagePath) || other.imagePath == _this.imagePath)&&const DeepCollectionEquality().equals(other.subSteps, _this.subSteps)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecipeStepOut;
  return Object.hash(runtimeType,_this.id,_this.title,_this.body,_this.position,_this.durationMinutes,_this.imagePath,const DeepCollectionEquality().hash(_this.subSteps),_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as RecipeStepOut;
  return 'RecipeStepOut(id: ${_this.id}, title: ${_this.title}, body: ${_this.body}, position: ${_this.position}, durationMinutes: ${_this.durationMinutes}, imagePath: ${_this.imagePath}, subSteps: ${_this.subSteps}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $RecipeStepOutCopyWith<$Res>  {
  factory $RecipeStepOutCopyWith(RecipeStepOut value, $Res Function(RecipeStepOut) _then) = _$RecipeStepOutCopyWithImpl;
@useResult
$Res call({
 String id, String title, String body, int position, int durationMinutes, String imagePath, List<SubStepData> subSteps,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class _$RecipeStepOutCopyWithImpl<$Res>
    implements $RecipeStepOutCopyWith<$Res> {
  _$RecipeStepOutCopyWithImpl(this._self, this._then);

  final RecipeStepOut _self;
  final $Res Function(RecipeStepOut) _then;

/// Create a copy of RecipeStepOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? body = null,Object? position = null,Object? durationMinutes = null,Object? imagePath = null,Object? subSteps = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(RecipeStepOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,imagePath: null == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String,subSteps: null == subSteps ? _self.subSteps : subSteps // ignore: cast_nullable_to_non_nullable
as List<SubStepData>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [RecipeStepOut].
extension RecipeStepOutPatterns on RecipeStepOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecipeStepOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecipeStepOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecipeStepOut value)  $default,){
final _that = this;
switch (_that) {
case _RecipeStepOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecipeStepOut value)?  $default,){
final _that = this;
switch (_that) {
case _RecipeStepOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String body,  int position,  int durationMinutes,  String imagePath,  List<SubStepData> subSteps, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecipeStepOut() when $default != null:
return $default(_that.id,_that.title,_that.body,_that.position,_that.durationMinutes,_that.imagePath,_that.subSteps,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String body,  int position,  int durationMinutes,  String imagePath,  List<SubStepData> subSteps, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _RecipeStepOut():
return $default(_that.id,_that.title,_that.body,_that.position,_that.durationMinutes,_that.imagePath,_that.subSteps,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String body,  int position,  int durationMinutes,  String imagePath,  List<SubStepData> subSteps, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _RecipeStepOut() when $default != null:
return $default(_that.id,_that.title,_that.body,_that.position,_that.durationMinutes,_that.imagePath,_that.subSteps,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _RecipeStepOut implements RecipeStepOut {
  const _RecipeStepOut({required this.id, required this.title, required this.body, required this.position, required this.durationMinutes, required this.imagePath,  List<SubStepData> subSteps = const <SubStepData>[], @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt}): _subSteps = subSteps;
  factory _RecipeStepOut.fromJson(Map<String, dynamic> json) => _$RecipeStepOutFromJson(json);

@override final  String id;
@override final  String title;
@override final  String body;
@override final  int position;
@override final  int durationMinutes;
@override final  String imagePath;
 final  List<SubStepData> _subSteps;
@override@JsonKey() List<SubStepData> get subSteps {
  if (_subSteps is EqualUnmodifiableListView) return _subSteps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subSteps);
}

@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;

/// Create a copy of RecipeStepOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecipeStepOutCopyWith<_RecipeStepOut> get copyWith => __$RecipeStepOutCopyWithImpl<_RecipeStepOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecipeStepOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecipeStepOut&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.position, position) || other.position == position)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&const DeepCollectionEquality().equals(other.subSteps, _subSteps)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,body,position,durationMinutes,imagePath,const DeepCollectionEquality().hash(_subSteps),createdAt,updatedAt);
}

@override
String toString() {
    return 'RecipeStepOut(id: $id, title: $title, body: $body, position: $position, durationMinutes: $durationMinutes, imagePath: $imagePath, subSteps: $subSteps, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$RecipeStepOutCopyWith<$Res> implements $RecipeStepOutCopyWith<$Res> {
  factory _$RecipeStepOutCopyWith(_RecipeStepOut value, $Res Function(_RecipeStepOut) _then) = __$RecipeStepOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String body, int position, int durationMinutes, String imagePath, List<SubStepData> subSteps,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class __$RecipeStepOutCopyWithImpl<$Res>
    implements _$RecipeStepOutCopyWith<$Res> {
  __$RecipeStepOutCopyWithImpl(this._self, this._then);

  final _RecipeStepOut _self;
  final $Res Function(_RecipeStepOut) _then;

/// Create a copy of RecipeStepOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? body = null,Object? position = null,Object? durationMinutes = null,Object? imagePath = null,Object? subSteps = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_RecipeStepOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,imagePath: null == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String,subSteps: null == subSteps ? _self._subSteps : subSteps // ignore: cast_nullable_to_non_nullable
as List<SubStepData>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$RecipePhotoOut {

 String get id; String get filePath; String get fileUrl; String? get caption; int get position; bool get isCover;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;
/// Create a copy of RecipePhotoOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipePhotoOutCopyWith<RecipePhotoOut> get copyWith => _$RecipePhotoOutCopyWithImpl<RecipePhotoOut>(this as RecipePhotoOut, _$identity);

  /// Serializes this RecipePhotoOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecipePhotoOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipePhotoOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.filePath, _this.filePath) || other.filePath == _this.filePath)&&(identical(other.fileUrl, _this.fileUrl) || other.fileUrl == _this.fileUrl)&&(identical(other.caption, _this.caption) || other.caption == _this.caption)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.isCover, _this.isCover) || other.isCover == _this.isCover)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecipePhotoOut;
  return Object.hash(runtimeType,_this.id,_this.filePath,_this.fileUrl,_this.caption,_this.position,_this.isCover,_this.createdAt);
}

@override
String toString() {
  final _this = this as RecipePhotoOut;
  return 'RecipePhotoOut(id: ${_this.id}, filePath: ${_this.filePath}, fileUrl: ${_this.fileUrl}, caption: ${_this.caption}, position: ${_this.position}, isCover: ${_this.isCover}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $RecipePhotoOutCopyWith<$Res>  {
  factory $RecipePhotoOutCopyWith(RecipePhotoOut value, $Res Function(RecipePhotoOut) _then) = _$RecipePhotoOutCopyWithImpl;
@useResult
$Res call({
 String id, String filePath, String fileUrl, String? caption, int position, bool isCover,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt
});




}
/// @nodoc
class _$RecipePhotoOutCopyWithImpl<$Res>
    implements $RecipePhotoOutCopyWith<$Res> {
  _$RecipePhotoOutCopyWithImpl(this._self, this._then);

  final RecipePhotoOut _self;
  final $Res Function(RecipePhotoOut) _then;

/// Create a copy of RecipePhotoOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? filePath = null,Object? fileUrl = null,Object? caption = freezed,Object? position = null,Object? isCover = null,Object? createdAt = freezed,}) {
  return _then(RecipePhotoOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,filePath: null == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String,fileUrl: null == fileUrl ? _self.fileUrl : fileUrl // ignore: cast_nullable_to_non_nullable
as String,caption: freezed == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String?,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,isCover: null == isCover ? _self.isCover : isCover // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [RecipePhotoOut].
extension RecipePhotoOutPatterns on RecipePhotoOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecipePhotoOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecipePhotoOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecipePhotoOut value)  $default,){
final _that = this;
switch (_that) {
case _RecipePhotoOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecipePhotoOut value)?  $default,){
final _that = this;
switch (_that) {
case _RecipePhotoOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String filePath,  String fileUrl,  String? caption,  int position,  bool isCover, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecipePhotoOut() when $default != null:
return $default(_that.id,_that.filePath,_that.fileUrl,_that.caption,_that.position,_that.isCover,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String filePath,  String fileUrl,  String? caption,  int position,  bool isCover, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _RecipePhotoOut():
return $default(_that.id,_that.filePath,_that.fileUrl,_that.caption,_that.position,_that.isCover,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String filePath,  String fileUrl,  String? caption,  int position,  bool isCover, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _RecipePhotoOut() when $default != null:
return $default(_that.id,_that.filePath,_that.fileUrl,_that.caption,_that.position,_that.isCover,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RecipePhotoOut implements RecipePhotoOut {
  const _RecipePhotoOut({required this.id, required this.filePath, required this.fileUrl, this.caption, required this.position, required this.isCover, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt});
  factory _RecipePhotoOut.fromJson(Map<String, dynamic> json) => _$RecipePhotoOutFromJson(json);

@override final  String id;
@override final  String filePath;
@override final  String fileUrl;
@override final  String? caption;
@override final  int position;
@override final  bool isCover;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;

/// Create a copy of RecipePhotoOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecipePhotoOutCopyWith<_RecipePhotoOut> get copyWith => __$RecipePhotoOutCopyWithImpl<_RecipePhotoOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecipePhotoOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecipePhotoOut&&(identical(other.id, id) || other.id == id)&&(identical(other.filePath, filePath) || other.filePath == filePath)&&(identical(other.fileUrl, fileUrl) || other.fileUrl == fileUrl)&&(identical(other.caption, caption) || other.caption == caption)&&(identical(other.position, position) || other.position == position)&&(identical(other.isCover, isCover) || other.isCover == isCover)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,filePath,fileUrl,caption,position,isCover,createdAt);
}

@override
String toString() {
    return 'RecipePhotoOut(id: $id, filePath: $filePath, fileUrl: $fileUrl, caption: $caption, position: $position, isCover: $isCover, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$RecipePhotoOutCopyWith<$Res> implements $RecipePhotoOutCopyWith<$Res> {
  factory _$RecipePhotoOutCopyWith(_RecipePhotoOut value, $Res Function(_RecipePhotoOut) _then) = __$RecipePhotoOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String filePath, String fileUrl, String? caption, int position, bool isCover,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt
});




}
/// @nodoc
class __$RecipePhotoOutCopyWithImpl<$Res>
    implements _$RecipePhotoOutCopyWith<$Res> {
  __$RecipePhotoOutCopyWithImpl(this._self, this._then);

  final _RecipePhotoOut _self;
  final $Res Function(_RecipePhotoOut) _then;

/// Create a copy of RecipePhotoOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? filePath = null,Object? fileUrl = null,Object? caption = freezed,Object? position = null,Object? isCover = null,Object? createdAt = freezed,}) {
  return _then(_RecipePhotoOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,filePath: null == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String,fileUrl: null == fileUrl ? _self.fileUrl : fileUrl // ignore: cast_nullable_to_non_nullable
as String,caption: freezed == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String?,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,isCover: null == isCover ? _self.isCover : isCover // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$RecipePhotoUpdate {

 String? get caption;@JsonKey(includeFromJson: false, includeToJson: false) List<int>? get bytes;@JsonKey(includeFromJson: false, includeToJson: false) String? get name;
/// Create a copy of RecipePhotoUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipePhotoUpdateCopyWith<RecipePhotoUpdate> get copyWith => _$RecipePhotoUpdateCopyWithImpl<RecipePhotoUpdate>(this as RecipePhotoUpdate, _$identity);

  /// Serializes this RecipePhotoUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecipePhotoUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipePhotoUpdate&&(identical(other.caption, _this.caption) || other.caption == _this.caption)&&const DeepCollectionEquality().equals(other.bytes, _this.bytes)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecipePhotoUpdate;
  return Object.hash(runtimeType,_this.caption,const DeepCollectionEquality().hash(_this.bytes),_this.name);
}

@override
String toString() {
  final _this = this as RecipePhotoUpdate;
  return 'RecipePhotoUpdate(caption: ${_this.caption}, bytes: ${_this.bytes}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $RecipePhotoUpdateCopyWith<$Res>  {
  factory $RecipePhotoUpdateCopyWith(RecipePhotoUpdate value, $Res Function(RecipePhotoUpdate) _then) = _$RecipePhotoUpdateCopyWithImpl;
@useResult
$Res call({
 String? caption,@JsonKey(includeFromJson: false, includeToJson: false) List<int>? bytes,@JsonKey(includeFromJson: false, includeToJson: false) String? name
});




}
/// @nodoc
class _$RecipePhotoUpdateCopyWithImpl<$Res>
    implements $RecipePhotoUpdateCopyWith<$Res> {
  _$RecipePhotoUpdateCopyWithImpl(this._self, this._then);

  final RecipePhotoUpdate _self;
  final $Res Function(RecipePhotoUpdate) _then;

/// Create a copy of RecipePhotoUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? caption = freezed,Object? bytes = freezed,Object? name = freezed,}) {
  return _then(RecipePhotoUpdate(
caption: freezed == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String?,bytes: freezed == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as List<int>?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [RecipePhotoUpdate].
extension RecipePhotoUpdatePatterns on RecipePhotoUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecipePhotoUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecipePhotoUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecipePhotoUpdate value)  $default,){
final _that = this;
switch (_that) {
case _RecipePhotoUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecipePhotoUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _RecipePhotoUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? caption, @JsonKey(includeFromJson: false, includeToJson: false)  List<int>? bytes, @JsonKey(includeFromJson: false, includeToJson: false)  String? name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecipePhotoUpdate() when $default != null:
return $default(_that.caption,_that.bytes,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? caption, @JsonKey(includeFromJson: false, includeToJson: false)  List<int>? bytes, @JsonKey(includeFromJson: false, includeToJson: false)  String? name)  $default,) {final _that = this;
switch (_that) {
case _RecipePhotoUpdate():
return $default(_that.caption,_that.bytes,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? caption, @JsonKey(includeFromJson: false, includeToJson: false)  List<int>? bytes, @JsonKey(includeFromJson: false, includeToJson: false)  String? name)?  $default,) {final _that = this;
switch (_that) {
case _RecipePhotoUpdate() when $default != null:
return $default(_that.caption,_that.bytes,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RecipePhotoUpdate implements RecipePhotoUpdate {
  const _RecipePhotoUpdate({this.caption, @JsonKey(includeFromJson: false, includeToJson: false)  List<int>? bytes, @JsonKey(includeFromJson: false, includeToJson: false) this.name}): _bytes = bytes;
  factory _RecipePhotoUpdate.fromJson(Map<String, dynamic> json) => _$RecipePhotoUpdateFromJson(json);

@override final  String? caption;
 final  List<int>? _bytes;
@override@JsonKey(includeFromJson: false, includeToJson: false) List<int>? get bytes {
  final value = _bytes;
  if (value == null) return null;
  if (_bytes is EqualUnmodifiableListView) return _bytes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(includeFromJson: false, includeToJson: false) final  String? name;

/// Create a copy of RecipePhotoUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecipePhotoUpdateCopyWith<_RecipePhotoUpdate> get copyWith => __$RecipePhotoUpdateCopyWithImpl<_RecipePhotoUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecipePhotoUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecipePhotoUpdate&&(identical(other.caption, caption) || other.caption == caption)&&const DeepCollectionEquality().equals(other.bytes, _bytes)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,caption,const DeepCollectionEquality().hash(_bytes),name);
}

@override
String toString() {
    return 'RecipePhotoUpdate(caption: $caption, bytes: $bytes, name: $name)';
}


}

/// @nodoc
abstract mixin class _$RecipePhotoUpdateCopyWith<$Res> implements $RecipePhotoUpdateCopyWith<$Res> {
  factory _$RecipePhotoUpdateCopyWith(_RecipePhotoUpdate value, $Res Function(_RecipePhotoUpdate) _then) = __$RecipePhotoUpdateCopyWithImpl;
@override @useResult
$Res call({
 String? caption,@JsonKey(includeFromJson: false, includeToJson: false) List<int>? bytes,@JsonKey(includeFromJson: false, includeToJson: false) String? name
});




}
/// @nodoc
class __$RecipePhotoUpdateCopyWithImpl<$Res>
    implements _$RecipePhotoUpdateCopyWith<$Res> {
  __$RecipePhotoUpdateCopyWithImpl(this._self, this._then);

  final _RecipePhotoUpdate _self;
  final $Res Function(_RecipePhotoUpdate) _then;

/// Create a copy of RecipePhotoUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? caption = freezed,Object? bytes = freezed,Object? name = freezed,}) {
  return _then(_RecipePhotoUpdate(
caption: freezed == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String?,bytes: freezed == bytes ? _self._bytes : bytes // ignore: cast_nullable_to_non_nullable
as List<int>?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$RecipeReadiness {

@JsonKey(fromJson: RecipeReadinessStatus.fromJson, toJson: _recipeReadinessStatusToJson) RecipeReadinessStatus get status;@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num get coveragePercent; int get missingCount; int get requiredCount; int get availableCount; int get unlinkedCount;
/// Create a copy of RecipeReadiness
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipeReadinessCopyWith<RecipeReadiness> get copyWith => _$RecipeReadinessCopyWithImpl<RecipeReadiness>(this as RecipeReadiness, _$identity);

  /// Serializes this RecipeReadiness to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecipeReadiness;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipeReadiness&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.coveragePercent, _this.coveragePercent) || other.coveragePercent == _this.coveragePercent)&&(identical(other.missingCount, _this.missingCount) || other.missingCount == _this.missingCount)&&(identical(other.requiredCount, _this.requiredCount) || other.requiredCount == _this.requiredCount)&&(identical(other.availableCount, _this.availableCount) || other.availableCount == _this.availableCount)&&(identical(other.unlinkedCount, _this.unlinkedCount) || other.unlinkedCount == _this.unlinkedCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecipeReadiness;
  return Object.hash(runtimeType,_this.status,_this.coveragePercent,_this.missingCount,_this.requiredCount,_this.availableCount,_this.unlinkedCount);
}

@override
String toString() {
  final _this = this as RecipeReadiness;
  return 'RecipeReadiness(status: ${_this.status}, coveragePercent: ${_this.coveragePercent}, missingCount: ${_this.missingCount}, requiredCount: ${_this.requiredCount}, availableCount: ${_this.availableCount}, unlinkedCount: ${_this.unlinkedCount})';
}


}

/// @nodoc
abstract mixin class $RecipeReadinessCopyWith<$Res>  {
  factory $RecipeReadinessCopyWith(RecipeReadiness value, $Res Function(RecipeReadiness) _then) = _$RecipeReadinessCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: RecipeReadinessStatus.fromJson, toJson: _recipeReadinessStatusToJson) RecipeReadinessStatus status,@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num coveragePercent, int missingCount, int requiredCount, int availableCount, int unlinkedCount
});




}
/// @nodoc
class _$RecipeReadinessCopyWithImpl<$Res>
    implements $RecipeReadinessCopyWith<$Res> {
  _$RecipeReadinessCopyWithImpl(this._self, this._then);

  final RecipeReadiness _self;
  final $Res Function(RecipeReadiness) _then;

/// Create a copy of RecipeReadiness
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? coveragePercent = null,Object? missingCount = null,Object? requiredCount = null,Object? availableCount = null,Object? unlinkedCount = null,}) {
  return _then(RecipeReadiness(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RecipeReadinessStatus,coveragePercent: null == coveragePercent ? _self.coveragePercent : coveragePercent // ignore: cast_nullable_to_non_nullable
as num,missingCount: null == missingCount ? _self.missingCount : missingCount // ignore: cast_nullable_to_non_nullable
as int,requiredCount: null == requiredCount ? _self.requiredCount : requiredCount // ignore: cast_nullable_to_non_nullable
as int,availableCount: null == availableCount ? _self.availableCount : availableCount // ignore: cast_nullable_to_non_nullable
as int,unlinkedCount: null == unlinkedCount ? _self.unlinkedCount : unlinkedCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [RecipeReadiness].
extension RecipeReadinessPatterns on RecipeReadiness {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecipeReadiness value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecipeReadiness() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecipeReadiness value)  $default,){
final _that = this;
switch (_that) {
case _RecipeReadiness():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecipeReadiness value)?  $default,){
final _that = this;
switch (_that) {
case _RecipeReadiness() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: RecipeReadinessStatus.fromJson, toJson: _recipeReadinessStatusToJson)  RecipeReadinessStatus status, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num coveragePercent,  int missingCount,  int requiredCount,  int availableCount,  int unlinkedCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecipeReadiness() when $default != null:
return $default(_that.status,_that.coveragePercent,_that.missingCount,_that.requiredCount,_that.availableCount,_that.unlinkedCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: RecipeReadinessStatus.fromJson, toJson: _recipeReadinessStatusToJson)  RecipeReadinessStatus status, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num coveragePercent,  int missingCount,  int requiredCount,  int availableCount,  int unlinkedCount)  $default,) {final _that = this;
switch (_that) {
case _RecipeReadiness():
return $default(_that.status,_that.coveragePercent,_that.missingCount,_that.requiredCount,_that.availableCount,_that.unlinkedCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: RecipeReadinessStatus.fromJson, toJson: _recipeReadinessStatusToJson)  RecipeReadinessStatus status, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num coveragePercent,  int missingCount,  int requiredCount,  int availableCount,  int unlinkedCount)?  $default,) {final _that = this;
switch (_that) {
case _RecipeReadiness() when $default != null:
return $default(_that.status,_that.coveragePercent,_that.missingCount,_that.requiredCount,_that.availableCount,_that.unlinkedCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RecipeReadiness implements RecipeReadiness {
  const _RecipeReadiness({@JsonKey(fromJson: RecipeReadinessStatus.fromJson, toJson: _recipeReadinessStatusToJson) required this.status, @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required this.coveragePercent, required this.missingCount, required this.requiredCount, required this.availableCount, required this.unlinkedCount});
  factory _RecipeReadiness.fromJson(Map<String, dynamic> json) => _$RecipeReadinessFromJson(json);

@override@JsonKey(fromJson: RecipeReadinessStatus.fromJson, toJson: _recipeReadinessStatusToJson) final  RecipeReadinessStatus status;
@override@JsonKey(fromJson: _numFromJson, toJson: _numToJson) final  num coveragePercent;
@override final  int missingCount;
@override final  int requiredCount;
@override final  int availableCount;
@override final  int unlinkedCount;

/// Create a copy of RecipeReadiness
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecipeReadinessCopyWith<_RecipeReadiness> get copyWith => __$RecipeReadinessCopyWithImpl<_RecipeReadiness>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecipeReadinessToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecipeReadiness&&(identical(other.status, status) || other.status == status)&&(identical(other.coveragePercent, coveragePercent) || other.coveragePercent == coveragePercent)&&(identical(other.missingCount, missingCount) || other.missingCount == missingCount)&&(identical(other.requiredCount, requiredCount) || other.requiredCount == requiredCount)&&(identical(other.availableCount, availableCount) || other.availableCount == availableCount)&&(identical(other.unlinkedCount, unlinkedCount) || other.unlinkedCount == unlinkedCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status,coveragePercent,missingCount,requiredCount,availableCount,unlinkedCount);
}

@override
String toString() {
    return 'RecipeReadiness(status: $status, coveragePercent: $coveragePercent, missingCount: $missingCount, requiredCount: $requiredCount, availableCount: $availableCount, unlinkedCount: $unlinkedCount)';
}


}

/// @nodoc
abstract mixin class _$RecipeReadinessCopyWith<$Res> implements $RecipeReadinessCopyWith<$Res> {
  factory _$RecipeReadinessCopyWith(_RecipeReadiness value, $Res Function(_RecipeReadiness) _then) = __$RecipeReadinessCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: RecipeReadinessStatus.fromJson, toJson: _recipeReadinessStatusToJson) RecipeReadinessStatus status,@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num coveragePercent, int missingCount, int requiredCount, int availableCount, int unlinkedCount
});




}
/// @nodoc
class __$RecipeReadinessCopyWithImpl<$Res>
    implements _$RecipeReadinessCopyWith<$Res> {
  __$RecipeReadinessCopyWithImpl(this._self, this._then);

  final _RecipeReadiness _self;
  final $Res Function(_RecipeReadiness) _then;

/// Create a copy of RecipeReadiness
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? coveragePercent = null,Object? missingCount = null,Object? requiredCount = null,Object? availableCount = null,Object? unlinkedCount = null,}) {
  return _then(_RecipeReadiness(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RecipeReadinessStatus,coveragePercent: null == coveragePercent ? _self.coveragePercent : coveragePercent // ignore: cast_nullable_to_non_nullable
as num,missingCount: null == missingCount ? _self.missingCount : missingCount // ignore: cast_nullable_to_non_nullable
as int,requiredCount: null == requiredCount ? _self.requiredCount : requiredCount // ignore: cast_nullable_to_non_nullable
as int,availableCount: null == availableCount ? _self.availableCount : availableCount // ignore: cast_nullable_to_non_nullable
as int,unlinkedCount: null == unlinkedCount ? _self.unlinkedCount : unlinkedCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$RecipeOutSummary {

 String get id; String get name; String? get coverUrl; RecipeReadiness? get readiness;
/// Create a copy of RecipeOutSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipeOutSummaryCopyWith<RecipeOutSummary> get copyWith => _$RecipeOutSummaryCopyWithImpl<RecipeOutSummary>(this as RecipeOutSummary, _$identity);

  /// Serializes this RecipeOutSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecipeOutSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipeOutSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.coverUrl, _this.coverUrl) || other.coverUrl == _this.coverUrl)&&(identical(other.readiness, _this.readiness) || other.readiness == _this.readiness));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecipeOutSummary;
  return Object.hash(runtimeType,_this.id,_this.name,_this.coverUrl,_this.readiness);
}

@override
String toString() {
  final _this = this as RecipeOutSummary;
  return 'RecipeOutSummary(id: ${_this.id}, name: ${_this.name}, coverUrl: ${_this.coverUrl}, readiness: ${_this.readiness})';
}


}

/// @nodoc
abstract mixin class $RecipeOutSummaryCopyWith<$Res>  {
  factory $RecipeOutSummaryCopyWith(RecipeOutSummary value, $Res Function(RecipeOutSummary) _then) = _$RecipeOutSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? coverUrl, RecipeReadiness? readiness
});


$RecipeReadinessCopyWith<$Res>? get readiness;

}
/// @nodoc
class _$RecipeOutSummaryCopyWithImpl<$Res>
    implements $RecipeOutSummaryCopyWith<$Res> {
  _$RecipeOutSummaryCopyWithImpl(this._self, this._then);

  final RecipeOutSummary _self;
  final $Res Function(RecipeOutSummary) _then;

/// Create a copy of RecipeOutSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? coverUrl = freezed,Object? readiness = freezed,}) {
  return _then(RecipeOutSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,readiness: freezed == readiness ? _self.readiness : readiness // ignore: cast_nullable_to_non_nullable
as RecipeReadiness?,
  ));
}
/// Create a copy of RecipeOutSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecipeReadinessCopyWith<$Res>? get readiness {
    if (_self.readiness == null) {
    return null;
  }

  return $RecipeReadinessCopyWith<$Res>(_self.readiness!, (value) {
    return _then(_self.copyWith(readiness: value));
  });
}
}


/// Adds pattern-matching-related methods to [RecipeOutSummary].
extension RecipeOutSummaryPatterns on RecipeOutSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecipeOutSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecipeOutSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecipeOutSummary value)  $default,){
final _that = this;
switch (_that) {
case _RecipeOutSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecipeOutSummary value)?  $default,){
final _that = this;
switch (_that) {
case _RecipeOutSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? coverUrl,  RecipeReadiness? readiness)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecipeOutSummary() when $default != null:
return $default(_that.id,_that.name,_that.coverUrl,_that.readiness);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? coverUrl,  RecipeReadiness? readiness)  $default,) {final _that = this;
switch (_that) {
case _RecipeOutSummary():
return $default(_that.id,_that.name,_that.coverUrl,_that.readiness);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? coverUrl,  RecipeReadiness? readiness)?  $default,) {final _that = this;
switch (_that) {
case _RecipeOutSummary() when $default != null:
return $default(_that.id,_that.name,_that.coverUrl,_that.readiness);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RecipeOutSummary implements RecipeOutSummary {
  const _RecipeOutSummary({required this.id, required this.name, this.coverUrl, this.readiness});
  factory _RecipeOutSummary.fromJson(Map<String, dynamic> json) => _$RecipeOutSummaryFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? coverUrl;
@override final  RecipeReadiness? readiness;

/// Create a copy of RecipeOutSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecipeOutSummaryCopyWith<_RecipeOutSummary> get copyWith => __$RecipeOutSummaryCopyWithImpl<_RecipeOutSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecipeOutSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecipeOutSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.readiness, readiness) || other.readiness == readiness));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,coverUrl,readiness);
}

@override
String toString() {
    return 'RecipeOutSummary(id: $id, name: $name, coverUrl: $coverUrl, readiness: $readiness)';
}


}

/// @nodoc
abstract mixin class _$RecipeOutSummaryCopyWith<$Res> implements $RecipeOutSummaryCopyWith<$Res> {
  factory _$RecipeOutSummaryCopyWith(_RecipeOutSummary value, $Res Function(_RecipeOutSummary) _then) = __$RecipeOutSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? coverUrl, RecipeReadiness? readiness
});


@override $RecipeReadinessCopyWith<$Res>? get readiness;

}
/// @nodoc
class __$RecipeOutSummaryCopyWithImpl<$Res>
    implements _$RecipeOutSummaryCopyWith<$Res> {
  __$RecipeOutSummaryCopyWithImpl(this._self, this._then);

  final _RecipeOutSummary _self;
  final $Res Function(_RecipeOutSummary) _then;

/// Create a copy of RecipeOutSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? coverUrl = freezed,Object? readiness = freezed,}) {
  return _then(_RecipeOutSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,readiness: freezed == readiness ? _self.readiness : readiness // ignore: cast_nullable_to_non_nullable
as RecipeReadiness?,
  ));
}

/// Create a copy of RecipeOutSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecipeReadinessCopyWith<$Res>? get readiness {
    if (_self.readiness == null) {
    return null;
  }

  return $RecipeReadinessCopyWith<$Res>(_self.readiness!, (value) {
    return _then(_self.copyWith(readiness: value));
  });
}
}


/// @nodoc
mixin _$RecipeCreate {

 String get name; String? get description; int? get servings; int? get prepTime; int? get cookTime; String? get instructions; String? get categoryId; String? get notes; String? get cuisine; int? get calories; NutritionInfo? get nutrition;
/// Create a copy of RecipeCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipeCreateCopyWith<RecipeCreate> get copyWith => _$RecipeCreateCopyWithImpl<RecipeCreate>(this as RecipeCreate, _$identity);

  /// Serializes this RecipeCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecipeCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipeCreate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.servings, _this.servings) || other.servings == _this.servings)&&(identical(other.prepTime, _this.prepTime) || other.prepTime == _this.prepTime)&&(identical(other.cookTime, _this.cookTime) || other.cookTime == _this.cookTime)&&(identical(other.instructions, _this.instructions) || other.instructions == _this.instructions)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.cuisine, _this.cuisine) || other.cuisine == _this.cuisine)&&(identical(other.calories, _this.calories) || other.calories == _this.calories)&&(identical(other.nutrition, _this.nutrition) || other.nutrition == _this.nutrition));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecipeCreate;
  return Object.hash(runtimeType,_this.name,_this.description,_this.servings,_this.prepTime,_this.cookTime,_this.instructions,_this.categoryId,_this.notes,_this.cuisine,_this.calories,_this.nutrition);
}

@override
String toString() {
  final _this = this as RecipeCreate;
  return 'RecipeCreate(name: ${_this.name}, description: ${_this.description}, servings: ${_this.servings}, prepTime: ${_this.prepTime}, cookTime: ${_this.cookTime}, instructions: ${_this.instructions}, categoryId: ${_this.categoryId}, notes: ${_this.notes}, cuisine: ${_this.cuisine}, calories: ${_this.calories}, nutrition: ${_this.nutrition})';
}


}

/// @nodoc
abstract mixin class $RecipeCreateCopyWith<$Res>  {
  factory $RecipeCreateCopyWith(RecipeCreate value, $Res Function(RecipeCreate) _then) = _$RecipeCreateCopyWithImpl;
@useResult
$Res call({
 String name, String? description, int? servings, int? prepTime, int? cookTime, String? instructions, String? categoryId, String? notes, String? cuisine, int? calories, NutritionInfo? nutrition
});


$NutritionInfoCopyWith<$Res>? get nutrition;

}
/// @nodoc
class _$RecipeCreateCopyWithImpl<$Res>
    implements $RecipeCreateCopyWith<$Res> {
  _$RecipeCreateCopyWithImpl(this._self, this._then);

  final RecipeCreate _self;
  final $Res Function(RecipeCreate) _then;

/// Create a copy of RecipeCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = freezed,Object? servings = freezed,Object? prepTime = freezed,Object? cookTime = freezed,Object? instructions = freezed,Object? categoryId = freezed,Object? notes = freezed,Object? cuisine = freezed,Object? calories = freezed,Object? nutrition = freezed,}) {
  return _then(RecipeCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,servings: freezed == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int?,prepTime: freezed == prepTime ? _self.prepTime : prepTime // ignore: cast_nullable_to_non_nullable
as int?,cookTime: freezed == cookTime ? _self.cookTime : cookTime // ignore: cast_nullable_to_non_nullable
as int?,instructions: freezed == instructions ? _self.instructions : instructions // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,cuisine: freezed == cuisine ? _self.cuisine : cuisine // ignore: cast_nullable_to_non_nullable
as String?,calories: freezed == calories ? _self.calories : calories // ignore: cast_nullable_to_non_nullable
as int?,nutrition: freezed == nutrition ? _self.nutrition : nutrition // ignore: cast_nullable_to_non_nullable
as NutritionInfo?,
  ));
}
/// Create a copy of RecipeCreate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NutritionInfoCopyWith<$Res>? get nutrition {
    if (_self.nutrition == null) {
    return null;
  }

  return $NutritionInfoCopyWith<$Res>(_self.nutrition!, (value) {
    return _then(_self.copyWith(nutrition: value));
  });
}
}


/// Adds pattern-matching-related methods to [RecipeCreate].
extension RecipeCreatePatterns on RecipeCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecipeCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecipeCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecipeCreate value)  $default,){
final _that = this;
switch (_that) {
case _RecipeCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecipeCreate value)?  $default,){
final _that = this;
switch (_that) {
case _RecipeCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String? description,  int? servings,  int? prepTime,  int? cookTime,  String? instructions,  String? categoryId,  String? notes,  String? cuisine,  int? calories,  NutritionInfo? nutrition)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecipeCreate() when $default != null:
return $default(_that.name,_that.description,_that.servings,_that.prepTime,_that.cookTime,_that.instructions,_that.categoryId,_that.notes,_that.cuisine,_that.calories,_that.nutrition);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String? description,  int? servings,  int? prepTime,  int? cookTime,  String? instructions,  String? categoryId,  String? notes,  String? cuisine,  int? calories,  NutritionInfo? nutrition)  $default,) {final _that = this;
switch (_that) {
case _RecipeCreate():
return $default(_that.name,_that.description,_that.servings,_that.prepTime,_that.cookTime,_that.instructions,_that.categoryId,_that.notes,_that.cuisine,_that.calories,_that.nutrition);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String? description,  int? servings,  int? prepTime,  int? cookTime,  String? instructions,  String? categoryId,  String? notes,  String? cuisine,  int? calories,  NutritionInfo? nutrition)?  $default,) {final _that = this;
switch (_that) {
case _RecipeCreate() when $default != null:
return $default(_that.name,_that.description,_that.servings,_that.prepTime,_that.cookTime,_that.instructions,_that.categoryId,_that.notes,_that.cuisine,_that.calories,_that.nutrition);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _RecipeCreate implements RecipeCreate {
  const _RecipeCreate({required this.name, this.description, this.servings, this.prepTime, this.cookTime, this.instructions, this.categoryId, this.notes, this.cuisine, this.calories, this.nutrition});
  factory _RecipeCreate.fromJson(Map<String, dynamic> json) => _$RecipeCreateFromJson(json);

@override final  String name;
@override final  String? description;
@override final  int? servings;
@override final  int? prepTime;
@override final  int? cookTime;
@override final  String? instructions;
@override final  String? categoryId;
@override final  String? notes;
@override final  String? cuisine;
@override final  int? calories;
@override final  NutritionInfo? nutrition;

/// Create a copy of RecipeCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecipeCreateCopyWith<_RecipeCreate> get copyWith => __$RecipeCreateCopyWithImpl<_RecipeCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecipeCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecipeCreate&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.servings, servings) || other.servings == servings)&&(identical(other.prepTime, prepTime) || other.prepTime == prepTime)&&(identical(other.cookTime, cookTime) || other.cookTime == cookTime)&&(identical(other.instructions, instructions) || other.instructions == instructions)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.cuisine, cuisine) || other.cuisine == cuisine)&&(identical(other.calories, calories) || other.calories == calories)&&(identical(other.nutrition, nutrition) || other.nutrition == nutrition));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,description,servings,prepTime,cookTime,instructions,categoryId,notes,cuisine,calories,nutrition);
}

@override
String toString() {
    return 'RecipeCreate(name: $name, description: $description, servings: $servings, prepTime: $prepTime, cookTime: $cookTime, instructions: $instructions, categoryId: $categoryId, notes: $notes, cuisine: $cuisine, calories: $calories, nutrition: $nutrition)';
}


}

/// @nodoc
abstract mixin class _$RecipeCreateCopyWith<$Res> implements $RecipeCreateCopyWith<$Res> {
  factory _$RecipeCreateCopyWith(_RecipeCreate value, $Res Function(_RecipeCreate) _then) = __$RecipeCreateCopyWithImpl;
@override @useResult
$Res call({
 String name, String? description, int? servings, int? prepTime, int? cookTime, String? instructions, String? categoryId, String? notes, String? cuisine, int? calories, NutritionInfo? nutrition
});


@override $NutritionInfoCopyWith<$Res>? get nutrition;

}
/// @nodoc
class __$RecipeCreateCopyWithImpl<$Res>
    implements _$RecipeCreateCopyWith<$Res> {
  __$RecipeCreateCopyWithImpl(this._self, this._then);

  final _RecipeCreate _self;
  final $Res Function(_RecipeCreate) _then;

/// Create a copy of RecipeCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = freezed,Object? servings = freezed,Object? prepTime = freezed,Object? cookTime = freezed,Object? instructions = freezed,Object? categoryId = freezed,Object? notes = freezed,Object? cuisine = freezed,Object? calories = freezed,Object? nutrition = freezed,}) {
  return _then(_RecipeCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,servings: freezed == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int?,prepTime: freezed == prepTime ? _self.prepTime : prepTime // ignore: cast_nullable_to_non_nullable
as int?,cookTime: freezed == cookTime ? _self.cookTime : cookTime // ignore: cast_nullable_to_non_nullable
as int?,instructions: freezed == instructions ? _self.instructions : instructions // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,cuisine: freezed == cuisine ? _self.cuisine : cuisine // ignore: cast_nullable_to_non_nullable
as String?,calories: freezed == calories ? _self.calories : calories // ignore: cast_nullable_to_non_nullable
as int?,nutrition: freezed == nutrition ? _self.nutrition : nutrition // ignore: cast_nullable_to_non_nullable
as NutritionInfo?,
  ));
}

/// Create a copy of RecipeCreate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NutritionInfoCopyWith<$Res>? get nutrition {
    if (_self.nutrition == null) {
    return null;
  }

  return $NutritionInfoCopyWith<$Res>(_self.nutrition!, (value) {
    return _then(_self.copyWith(nutrition: value));
  });
}
}


/// @nodoc
mixin _$RecipeUpdate {

 String get name; String get description; int? get servings; int? get prepTime; int? get cookTime; String? get instructions; String? get categoryId; String? get notes; String? get cuisine; int? get calories; NutritionInfo? get nutrition;
/// Create a copy of RecipeUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipeUpdateCopyWith<RecipeUpdate> get copyWith => _$RecipeUpdateCopyWithImpl<RecipeUpdate>(this as RecipeUpdate, _$identity);

  /// Serializes this RecipeUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecipeUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipeUpdate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.servings, _this.servings) || other.servings == _this.servings)&&(identical(other.prepTime, _this.prepTime) || other.prepTime == _this.prepTime)&&(identical(other.cookTime, _this.cookTime) || other.cookTime == _this.cookTime)&&(identical(other.instructions, _this.instructions) || other.instructions == _this.instructions)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.cuisine, _this.cuisine) || other.cuisine == _this.cuisine)&&(identical(other.calories, _this.calories) || other.calories == _this.calories)&&(identical(other.nutrition, _this.nutrition) || other.nutrition == _this.nutrition));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecipeUpdate;
  return Object.hash(runtimeType,_this.name,_this.description,_this.servings,_this.prepTime,_this.cookTime,_this.instructions,_this.categoryId,_this.notes,_this.cuisine,_this.calories,_this.nutrition);
}

@override
String toString() {
  final _this = this as RecipeUpdate;
  return 'RecipeUpdate(name: ${_this.name}, description: ${_this.description}, servings: ${_this.servings}, prepTime: ${_this.prepTime}, cookTime: ${_this.cookTime}, instructions: ${_this.instructions}, categoryId: ${_this.categoryId}, notes: ${_this.notes}, cuisine: ${_this.cuisine}, calories: ${_this.calories}, nutrition: ${_this.nutrition})';
}


}

/// @nodoc
abstract mixin class $RecipeUpdateCopyWith<$Res>  {
  factory $RecipeUpdateCopyWith(RecipeUpdate value, $Res Function(RecipeUpdate) _then) = _$RecipeUpdateCopyWithImpl;
@useResult
$Res call({
 String name, String description, int? servings, int? prepTime, int? cookTime, String? instructions, String? categoryId, String? notes, String? cuisine, int? calories, NutritionInfo? nutrition
});


$NutritionInfoCopyWith<$Res>? get nutrition;

}
/// @nodoc
class _$RecipeUpdateCopyWithImpl<$Res>
    implements $RecipeUpdateCopyWith<$Res> {
  _$RecipeUpdateCopyWithImpl(this._self, this._then);

  final RecipeUpdate _self;
  final $Res Function(RecipeUpdate) _then;

/// Create a copy of RecipeUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = null,Object? servings = freezed,Object? prepTime = freezed,Object? cookTime = freezed,Object? instructions = freezed,Object? categoryId = freezed,Object? notes = freezed,Object? cuisine = freezed,Object? calories = freezed,Object? nutrition = freezed,}) {
  return _then(RecipeUpdate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,servings: freezed == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int?,prepTime: freezed == prepTime ? _self.prepTime : prepTime // ignore: cast_nullable_to_non_nullable
as int?,cookTime: freezed == cookTime ? _self.cookTime : cookTime // ignore: cast_nullable_to_non_nullable
as int?,instructions: freezed == instructions ? _self.instructions : instructions // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,cuisine: freezed == cuisine ? _self.cuisine : cuisine // ignore: cast_nullable_to_non_nullable
as String?,calories: freezed == calories ? _self.calories : calories // ignore: cast_nullable_to_non_nullable
as int?,nutrition: freezed == nutrition ? _self.nutrition : nutrition // ignore: cast_nullable_to_non_nullable
as NutritionInfo?,
  ));
}
/// Create a copy of RecipeUpdate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NutritionInfoCopyWith<$Res>? get nutrition {
    if (_self.nutrition == null) {
    return null;
  }

  return $NutritionInfoCopyWith<$Res>(_self.nutrition!, (value) {
    return _then(_self.copyWith(nutrition: value));
  });
}
}


/// Adds pattern-matching-related methods to [RecipeUpdate].
extension RecipeUpdatePatterns on RecipeUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecipeUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecipeUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecipeUpdate value)  $default,){
final _that = this;
switch (_that) {
case _RecipeUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecipeUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _RecipeUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String description,  int? servings,  int? prepTime,  int? cookTime,  String? instructions,  String? categoryId,  String? notes,  String? cuisine,  int? calories,  NutritionInfo? nutrition)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecipeUpdate() when $default != null:
return $default(_that.name,_that.description,_that.servings,_that.prepTime,_that.cookTime,_that.instructions,_that.categoryId,_that.notes,_that.cuisine,_that.calories,_that.nutrition);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String description,  int? servings,  int? prepTime,  int? cookTime,  String? instructions,  String? categoryId,  String? notes,  String? cuisine,  int? calories,  NutritionInfo? nutrition)  $default,) {final _that = this;
switch (_that) {
case _RecipeUpdate():
return $default(_that.name,_that.description,_that.servings,_that.prepTime,_that.cookTime,_that.instructions,_that.categoryId,_that.notes,_that.cuisine,_that.calories,_that.nutrition);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String description,  int? servings,  int? prepTime,  int? cookTime,  String? instructions,  String? categoryId,  String? notes,  String? cuisine,  int? calories,  NutritionInfo? nutrition)?  $default,) {final _that = this;
switch (_that) {
case _RecipeUpdate() when $default != null:
return $default(_that.name,_that.description,_that.servings,_that.prepTime,_that.cookTime,_that.instructions,_that.categoryId,_that.notes,_that.cuisine,_that.calories,_that.nutrition);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _RecipeUpdate implements RecipeUpdate {
  const _RecipeUpdate({required this.name, required this.description, this.servings, this.prepTime, this.cookTime, this.instructions, this.categoryId, this.notes, this.cuisine, this.calories, this.nutrition});
  factory _RecipeUpdate.fromJson(Map<String, dynamic> json) => _$RecipeUpdateFromJson(json);

@override final  String name;
@override final  String description;
@override final  int? servings;
@override final  int? prepTime;
@override final  int? cookTime;
@override final  String? instructions;
@override final  String? categoryId;
@override final  String? notes;
@override final  String? cuisine;
@override final  int? calories;
@override final  NutritionInfo? nutrition;

/// Create a copy of RecipeUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecipeUpdateCopyWith<_RecipeUpdate> get copyWith => __$RecipeUpdateCopyWithImpl<_RecipeUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecipeUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecipeUpdate&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.servings, servings) || other.servings == servings)&&(identical(other.prepTime, prepTime) || other.prepTime == prepTime)&&(identical(other.cookTime, cookTime) || other.cookTime == cookTime)&&(identical(other.instructions, instructions) || other.instructions == instructions)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.cuisine, cuisine) || other.cuisine == cuisine)&&(identical(other.calories, calories) || other.calories == calories)&&(identical(other.nutrition, nutrition) || other.nutrition == nutrition));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,description,servings,prepTime,cookTime,instructions,categoryId,notes,cuisine,calories,nutrition);
}

@override
String toString() {
    return 'RecipeUpdate(name: $name, description: $description, servings: $servings, prepTime: $prepTime, cookTime: $cookTime, instructions: $instructions, categoryId: $categoryId, notes: $notes, cuisine: $cuisine, calories: $calories, nutrition: $nutrition)';
}


}

/// @nodoc
abstract mixin class _$RecipeUpdateCopyWith<$Res> implements $RecipeUpdateCopyWith<$Res> {
  factory _$RecipeUpdateCopyWith(_RecipeUpdate value, $Res Function(_RecipeUpdate) _then) = __$RecipeUpdateCopyWithImpl;
@override @useResult
$Res call({
 String name, String description, int? servings, int? prepTime, int? cookTime, String? instructions, String? categoryId, String? notes, String? cuisine, int? calories, NutritionInfo? nutrition
});


@override $NutritionInfoCopyWith<$Res>? get nutrition;

}
/// @nodoc
class __$RecipeUpdateCopyWithImpl<$Res>
    implements _$RecipeUpdateCopyWith<$Res> {
  __$RecipeUpdateCopyWithImpl(this._self, this._then);

  final _RecipeUpdate _self;
  final $Res Function(_RecipeUpdate) _then;

/// Create a copy of RecipeUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = null,Object? servings = freezed,Object? prepTime = freezed,Object? cookTime = freezed,Object? instructions = freezed,Object? categoryId = freezed,Object? notes = freezed,Object? cuisine = freezed,Object? calories = freezed,Object? nutrition = freezed,}) {
  return _then(_RecipeUpdate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,servings: freezed == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int?,prepTime: freezed == prepTime ? _self.prepTime : prepTime // ignore: cast_nullable_to_non_nullable
as int?,cookTime: freezed == cookTime ? _self.cookTime : cookTime // ignore: cast_nullable_to_non_nullable
as int?,instructions: freezed == instructions ? _self.instructions : instructions // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,cuisine: freezed == cuisine ? _self.cuisine : cuisine // ignore: cast_nullable_to_non_nullable
as String?,calories: freezed == calories ? _self.calories : calories // ignore: cast_nullable_to_non_nullable
as int?,nutrition: freezed == nutrition ? _self.nutrition : nutrition // ignore: cast_nullable_to_non_nullable
as NutritionInfo?,
  ));
}

/// Create a copy of RecipeUpdate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NutritionInfoCopyWith<$Res>? get nutrition {
    if (_self.nutrition == null) {
    return null;
  }

  return $NutritionInfoCopyWith<$Res>(_self.nutrition!, (value) {
    return _then(_self.copyWith(nutrition: value));
  });
}
}


/// @nodoc
mixin _$RecipeOut {

 String get id; String get name; String get description; int get servings; int get prepTime; int get cookTime; String get instructions; String get imagePath; String get sourceType; String? get sourceName; String? get sourceUrl;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get importedAt; String? get notes; String? get cuisine; int? get calories; NutritionInfo? get nutrition;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt; FoodCategoryOut? get category; int get ingredientCount; List<RecipeIngredientOut> get ingredients; List<TagOut> get tags; RecipeReadiness get readiness; List<RecipeStepOut> get steps; int get totalStepTime; List<RecipePhotoOut> get photos; String? get coverUrl; List<RecipeOutSummary> get relatedRecipes; bool get isFavorite;/// Row version for optimistic concurrency (`If-Match`). Null from a
/// backend that predates versions.
 int? get version;
/// Create a copy of RecipeOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipeOutCopyWith<RecipeOut> get copyWith => _$RecipeOutCopyWithImpl<RecipeOut>(this as RecipeOut, _$identity);

  /// Serializes this RecipeOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecipeOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipeOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.servings, _this.servings) || other.servings == _this.servings)&&(identical(other.prepTime, _this.prepTime) || other.prepTime == _this.prepTime)&&(identical(other.cookTime, _this.cookTime) || other.cookTime == _this.cookTime)&&(identical(other.instructions, _this.instructions) || other.instructions == _this.instructions)&&(identical(other.imagePath, _this.imagePath) || other.imagePath == _this.imagePath)&&(identical(other.sourceType, _this.sourceType) || other.sourceType == _this.sourceType)&&(identical(other.sourceName, _this.sourceName) || other.sourceName == _this.sourceName)&&(identical(other.sourceUrl, _this.sourceUrl) || other.sourceUrl == _this.sourceUrl)&&(identical(other.importedAt, _this.importedAt) || other.importedAt == _this.importedAt)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.cuisine, _this.cuisine) || other.cuisine == _this.cuisine)&&(identical(other.calories, _this.calories) || other.calories == _this.calories)&&(identical(other.nutrition, _this.nutrition) || other.nutrition == _this.nutrition)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.ingredientCount, _this.ingredientCount) || other.ingredientCount == _this.ingredientCount)&&const DeepCollectionEquality().equals(other.ingredients, _this.ingredients)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&(identical(other.readiness, _this.readiness) || other.readiness == _this.readiness)&&const DeepCollectionEquality().equals(other.steps, _this.steps)&&(identical(other.totalStepTime, _this.totalStepTime) || other.totalStepTime == _this.totalStepTime)&&const DeepCollectionEquality().equals(other.photos, _this.photos)&&(identical(other.coverUrl, _this.coverUrl) || other.coverUrl == _this.coverUrl)&&const DeepCollectionEquality().equals(other.relatedRecipes, _this.relatedRecipes)&&(identical(other.isFavorite, _this.isFavorite) || other.isFavorite == _this.isFavorite)&&(identical(other.version, _this.version) || other.version == _this.version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecipeOut;
  return Object.hashAll([runtimeType,_this.id,_this.name,_this.description,_this.servings,_this.prepTime,_this.cookTime,_this.instructions,_this.imagePath,_this.sourceType,_this.sourceName,_this.sourceUrl,_this.importedAt,_this.notes,_this.cuisine,_this.calories,_this.nutrition,_this.createdAt,_this.updatedAt,_this.category,_this.ingredientCount,const DeepCollectionEquality().hash(_this.ingredients),const DeepCollectionEquality().hash(_this.tags),_this.readiness,const DeepCollectionEquality().hash(_this.steps),_this.totalStepTime,const DeepCollectionEquality().hash(_this.photos),_this.coverUrl,const DeepCollectionEquality().hash(_this.relatedRecipes),_this.isFavorite,_this.version]);
}

@override
String toString() {
  final _this = this as RecipeOut;
  return 'RecipeOut(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, servings: ${_this.servings}, prepTime: ${_this.prepTime}, cookTime: ${_this.cookTime}, instructions: ${_this.instructions}, imagePath: ${_this.imagePath}, sourceType: ${_this.sourceType}, sourceName: ${_this.sourceName}, sourceUrl: ${_this.sourceUrl}, importedAt: ${_this.importedAt}, notes: ${_this.notes}, cuisine: ${_this.cuisine}, calories: ${_this.calories}, nutrition: ${_this.nutrition}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, category: ${_this.category}, ingredientCount: ${_this.ingredientCount}, ingredients: ${_this.ingredients}, tags: ${_this.tags}, readiness: ${_this.readiness}, steps: ${_this.steps}, totalStepTime: ${_this.totalStepTime}, photos: ${_this.photos}, coverUrl: ${_this.coverUrl}, relatedRecipes: ${_this.relatedRecipes}, isFavorite: ${_this.isFavorite}, version: ${_this.version})';
}


}

/// @nodoc
abstract mixin class $RecipeOutCopyWith<$Res>  {
  factory $RecipeOutCopyWith(RecipeOut value, $Res Function(RecipeOut) _then) = _$RecipeOutCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, int servings, int prepTime, int cookTime, String instructions, String imagePath, String sourceType, String? sourceName, String? sourceUrl,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? importedAt, String? notes, String? cuisine, int? calories, NutritionInfo? nutrition,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt, FoodCategoryOut? category, int ingredientCount, List<RecipeIngredientOut> ingredients, List<TagOut> tags, RecipeReadiness readiness, List<RecipeStepOut> steps, int totalStepTime, List<RecipePhotoOut> photos, String? coverUrl, List<RecipeOutSummary> relatedRecipes, bool isFavorite, int? version
});


$NutritionInfoCopyWith<$Res>? get nutrition;$FoodCategoryOutCopyWith<$Res>? get category;$RecipeReadinessCopyWith<$Res> get readiness;

}
/// @nodoc
class _$RecipeOutCopyWithImpl<$Res>
    implements $RecipeOutCopyWith<$Res> {
  _$RecipeOutCopyWithImpl(this._self, this._then);

  final RecipeOut _self;
  final $Res Function(RecipeOut) _then;

/// Create a copy of RecipeOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? servings = null,Object? prepTime = null,Object? cookTime = null,Object? instructions = null,Object? imagePath = null,Object? sourceType = null,Object? sourceName = freezed,Object? sourceUrl = freezed,Object? importedAt = freezed,Object? notes = freezed,Object? cuisine = freezed,Object? calories = freezed,Object? nutrition = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? category = freezed,Object? ingredientCount = null,Object? ingredients = null,Object? tags = null,Object? readiness = null,Object? steps = null,Object? totalStepTime = null,Object? photos = null,Object? coverUrl = freezed,Object? relatedRecipes = null,Object? isFavorite = null,Object? version = freezed,}) {
  return _then(RecipeOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int,prepTime: null == prepTime ? _self.prepTime : prepTime // ignore: cast_nullable_to_non_nullable
as int,cookTime: null == cookTime ? _self.cookTime : cookTime // ignore: cast_nullable_to_non_nullable
as int,instructions: null == instructions ? _self.instructions : instructions // ignore: cast_nullable_to_non_nullable
as String,imagePath: null == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String,sourceType: null == sourceType ? _self.sourceType : sourceType // ignore: cast_nullable_to_non_nullable
as String,sourceName: freezed == sourceName ? _self.sourceName : sourceName // ignore: cast_nullable_to_non_nullable
as String?,sourceUrl: freezed == sourceUrl ? _self.sourceUrl : sourceUrl // ignore: cast_nullable_to_non_nullable
as String?,importedAt: freezed == importedAt ? _self.importedAt : importedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,cuisine: freezed == cuisine ? _self.cuisine : cuisine // ignore: cast_nullable_to_non_nullable
as String?,calories: freezed == calories ? _self.calories : calories // ignore: cast_nullable_to_non_nullable
as int?,nutrition: freezed == nutrition ? _self.nutrition : nutrition // ignore: cast_nullable_to_non_nullable
as NutritionInfo?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as FoodCategoryOut?,ingredientCount: null == ingredientCount ? _self.ingredientCount : ingredientCount // ignore: cast_nullable_to_non_nullable
as int,ingredients: null == ingredients ? _self.ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<RecipeIngredientOut>,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagOut>,readiness: null == readiness ? _self.readiness : readiness // ignore: cast_nullable_to_non_nullable
as RecipeReadiness,steps: null == steps ? _self.steps : steps // ignore: cast_nullable_to_non_nullable
as List<RecipeStepOut>,totalStepTime: null == totalStepTime ? _self.totalStepTime : totalStepTime // ignore: cast_nullable_to_non_nullable
as int,photos: null == photos ? _self.photos : photos // ignore: cast_nullable_to_non_nullable
as List<RecipePhotoOut>,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,relatedRecipes: null == relatedRecipes ? _self.relatedRecipes : relatedRecipes // ignore: cast_nullable_to_non_nullable
as List<RecipeOutSummary>,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of RecipeOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NutritionInfoCopyWith<$Res>? get nutrition {
    if (_self.nutrition == null) {
    return null;
  }

  return $NutritionInfoCopyWith<$Res>(_self.nutrition!, (value) {
    return _then(_self.copyWith(nutrition: value));
  });
}/// Create a copy of RecipeOut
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
}/// Create a copy of RecipeOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecipeReadinessCopyWith<$Res> get readiness {
  
  return $RecipeReadinessCopyWith<$Res>(_self.readiness, (value) {
    return _then(_self.copyWith(readiness: value));
  });
}
}


/// Adds pattern-matching-related methods to [RecipeOut].
extension RecipeOutPatterns on RecipeOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecipeOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecipeOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecipeOut value)  $default,){
final _that = this;
switch (_that) {
case _RecipeOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecipeOut value)?  $default,){
final _that = this;
switch (_that) {
case _RecipeOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  int servings,  int prepTime,  int cookTime,  String instructions,  String imagePath,  String sourceType,  String? sourceName,  String? sourceUrl, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? importedAt,  String? notes,  String? cuisine,  int? calories,  NutritionInfo? nutrition, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt,  FoodCategoryOut? category,  int ingredientCount,  List<RecipeIngredientOut> ingredients,  List<TagOut> tags,  RecipeReadiness readiness,  List<RecipeStepOut> steps,  int totalStepTime,  List<RecipePhotoOut> photos,  String? coverUrl,  List<RecipeOutSummary> relatedRecipes,  bool isFavorite,  int? version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecipeOut() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.servings,_that.prepTime,_that.cookTime,_that.instructions,_that.imagePath,_that.sourceType,_that.sourceName,_that.sourceUrl,_that.importedAt,_that.notes,_that.cuisine,_that.calories,_that.nutrition,_that.createdAt,_that.updatedAt,_that.category,_that.ingredientCount,_that.ingredients,_that.tags,_that.readiness,_that.steps,_that.totalStepTime,_that.photos,_that.coverUrl,_that.relatedRecipes,_that.isFavorite,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  int servings,  int prepTime,  int cookTime,  String instructions,  String imagePath,  String sourceType,  String? sourceName,  String? sourceUrl, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? importedAt,  String? notes,  String? cuisine,  int? calories,  NutritionInfo? nutrition, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt,  FoodCategoryOut? category,  int ingredientCount,  List<RecipeIngredientOut> ingredients,  List<TagOut> tags,  RecipeReadiness readiness,  List<RecipeStepOut> steps,  int totalStepTime,  List<RecipePhotoOut> photos,  String? coverUrl,  List<RecipeOutSummary> relatedRecipes,  bool isFavorite,  int? version)  $default,) {final _that = this;
switch (_that) {
case _RecipeOut():
return $default(_that.id,_that.name,_that.description,_that.servings,_that.prepTime,_that.cookTime,_that.instructions,_that.imagePath,_that.sourceType,_that.sourceName,_that.sourceUrl,_that.importedAt,_that.notes,_that.cuisine,_that.calories,_that.nutrition,_that.createdAt,_that.updatedAt,_that.category,_that.ingredientCount,_that.ingredients,_that.tags,_that.readiness,_that.steps,_that.totalStepTime,_that.photos,_that.coverUrl,_that.relatedRecipes,_that.isFavorite,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  int servings,  int prepTime,  int cookTime,  String instructions,  String imagePath,  String sourceType,  String? sourceName,  String? sourceUrl, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? importedAt,  String? notes,  String? cuisine,  int? calories,  NutritionInfo? nutrition, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt,  FoodCategoryOut? category,  int ingredientCount,  List<RecipeIngredientOut> ingredients,  List<TagOut> tags,  RecipeReadiness readiness,  List<RecipeStepOut> steps,  int totalStepTime,  List<RecipePhotoOut> photos,  String? coverUrl,  List<RecipeOutSummary> relatedRecipes,  bool isFavorite,  int? version)?  $default,) {final _that = this;
switch (_that) {
case _RecipeOut() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.servings,_that.prepTime,_that.cookTime,_that.instructions,_that.imagePath,_that.sourceType,_that.sourceName,_that.sourceUrl,_that.importedAt,_that.notes,_that.cuisine,_that.calories,_that.nutrition,_that.createdAt,_that.updatedAt,_that.category,_that.ingredientCount,_that.ingredients,_that.tags,_that.readiness,_that.steps,_that.totalStepTime,_that.photos,_that.coverUrl,_that.relatedRecipes,_that.isFavorite,_that.version);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _RecipeOut implements RecipeOut {
  const _RecipeOut({required this.id, required this.name, required this.description, required this.servings, required this.prepTime, required this.cookTime, required this.instructions, required this.imagePath, required this.sourceType, this.sourceName, this.sourceUrl, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.importedAt, this.notes, this.cuisine, this.calories, this.nutrition, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt, this.category, required this.ingredientCount,  List<RecipeIngredientOut> ingredients = const <RecipeIngredientOut>[],  List<TagOut> tags = const <TagOut>[], required this.readiness,  List<RecipeStepOut> steps = const <RecipeStepOut>[], required this.totalStepTime,  List<RecipePhotoOut> photos = const <RecipePhotoOut>[], this.coverUrl,  List<RecipeOutSummary> relatedRecipes = const <RecipeOutSummary>[], required this.isFavorite, this.version}): _ingredients = ingredients,_tags = tags,_steps = steps,_photos = photos,_relatedRecipes = relatedRecipes;
  factory _RecipeOut.fromJson(Map<String, dynamic> json) => _$RecipeOutFromJson(json);

@override final  String id;
@override final  String name;
@override final  String description;
@override final  int servings;
@override final  int prepTime;
@override final  int cookTime;
@override final  String instructions;
@override final  String imagePath;
@override final  String sourceType;
@override final  String? sourceName;
@override final  String? sourceUrl;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? importedAt;
@override final  String? notes;
@override final  String? cuisine;
@override final  int? calories;
@override final  NutritionInfo? nutrition;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;
@override final  FoodCategoryOut? category;
@override final  int ingredientCount;
 final  List<RecipeIngredientOut> _ingredients;
@override@JsonKey() List<RecipeIngredientOut> get ingredients {
  if (_ingredients is EqualUnmodifiableListView) return _ingredients;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ingredients);
}

 final  List<TagOut> _tags;
@override@JsonKey() List<TagOut> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override final  RecipeReadiness readiness;
 final  List<RecipeStepOut> _steps;
@override@JsonKey() List<RecipeStepOut> get steps {
  if (_steps is EqualUnmodifiableListView) return _steps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_steps);
}

@override final  int totalStepTime;
 final  List<RecipePhotoOut> _photos;
@override@JsonKey() List<RecipePhotoOut> get photos {
  if (_photos is EqualUnmodifiableListView) return _photos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photos);
}

@override final  String? coverUrl;
 final  List<RecipeOutSummary> _relatedRecipes;
@override@JsonKey() List<RecipeOutSummary> get relatedRecipes {
  if (_relatedRecipes is EqualUnmodifiableListView) return _relatedRecipes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_relatedRecipes);
}

@override final  bool isFavorite;
/// Row version for optimistic concurrency (`If-Match`). Null from a
/// backend that predates versions.
@override final  int? version;

/// Create a copy of RecipeOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecipeOutCopyWith<_RecipeOut> get copyWith => __$RecipeOutCopyWithImpl<_RecipeOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecipeOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecipeOut&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.servings, servings) || other.servings == servings)&&(identical(other.prepTime, prepTime) || other.prepTime == prepTime)&&(identical(other.cookTime, cookTime) || other.cookTime == cookTime)&&(identical(other.instructions, instructions) || other.instructions == instructions)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.sourceType, sourceType) || other.sourceType == sourceType)&&(identical(other.sourceName, sourceName) || other.sourceName == sourceName)&&(identical(other.sourceUrl, sourceUrl) || other.sourceUrl == sourceUrl)&&(identical(other.importedAt, importedAt) || other.importedAt == importedAt)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.cuisine, cuisine) || other.cuisine == cuisine)&&(identical(other.calories, calories) || other.calories == calories)&&(identical(other.nutrition, nutrition) || other.nutrition == nutrition)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.category, category) || other.category == category)&&(identical(other.ingredientCount, ingredientCount) || other.ingredientCount == ingredientCount)&&const DeepCollectionEquality().equals(other.ingredients, _ingredients)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.readiness, readiness) || other.readiness == readiness)&&const DeepCollectionEquality().equals(other.steps, _steps)&&(identical(other.totalStepTime, totalStepTime) || other.totalStepTime == totalStepTime)&&const DeepCollectionEquality().equals(other.photos, _photos)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&const DeepCollectionEquality().equals(other.relatedRecipes, _relatedRecipes)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,name,description,servings,prepTime,cookTime,instructions,imagePath,sourceType,sourceName,sourceUrl,importedAt,notes,cuisine,calories,nutrition,createdAt,updatedAt,category,ingredientCount,const DeepCollectionEquality().hash(_ingredients),const DeepCollectionEquality().hash(_tags),readiness,const DeepCollectionEquality().hash(_steps),totalStepTime,const DeepCollectionEquality().hash(_photos),coverUrl,const DeepCollectionEquality().hash(_relatedRecipes),isFavorite,version]);
}

@override
String toString() {
    return 'RecipeOut(id: $id, name: $name, description: $description, servings: $servings, prepTime: $prepTime, cookTime: $cookTime, instructions: $instructions, imagePath: $imagePath, sourceType: $sourceType, sourceName: $sourceName, sourceUrl: $sourceUrl, importedAt: $importedAt, notes: $notes, cuisine: $cuisine, calories: $calories, nutrition: $nutrition, createdAt: $createdAt, updatedAt: $updatedAt, category: $category, ingredientCount: $ingredientCount, ingredients: $ingredients, tags: $tags, readiness: $readiness, steps: $steps, totalStepTime: $totalStepTime, photos: $photos, coverUrl: $coverUrl, relatedRecipes: $relatedRecipes, isFavorite: $isFavorite, version: $version)';
}


}

/// @nodoc
abstract mixin class _$RecipeOutCopyWith<$Res> implements $RecipeOutCopyWith<$Res> {
  factory _$RecipeOutCopyWith(_RecipeOut value, $Res Function(_RecipeOut) _then) = __$RecipeOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, int servings, int prepTime, int cookTime, String instructions, String imagePath, String sourceType, String? sourceName, String? sourceUrl,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? importedAt, String? notes, String? cuisine, int? calories, NutritionInfo? nutrition,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt, FoodCategoryOut? category, int ingredientCount, List<RecipeIngredientOut> ingredients, List<TagOut> tags, RecipeReadiness readiness, List<RecipeStepOut> steps, int totalStepTime, List<RecipePhotoOut> photos, String? coverUrl, List<RecipeOutSummary> relatedRecipes, bool isFavorite, int? version
});


@override $NutritionInfoCopyWith<$Res>? get nutrition;@override $FoodCategoryOutCopyWith<$Res>? get category;@override $RecipeReadinessCopyWith<$Res> get readiness;

}
/// @nodoc
class __$RecipeOutCopyWithImpl<$Res>
    implements _$RecipeOutCopyWith<$Res> {
  __$RecipeOutCopyWithImpl(this._self, this._then);

  final _RecipeOut _self;
  final $Res Function(_RecipeOut) _then;

/// Create a copy of RecipeOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? servings = null,Object? prepTime = null,Object? cookTime = null,Object? instructions = null,Object? imagePath = null,Object? sourceType = null,Object? sourceName = freezed,Object? sourceUrl = freezed,Object? importedAt = freezed,Object? notes = freezed,Object? cuisine = freezed,Object? calories = freezed,Object? nutrition = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? category = freezed,Object? ingredientCount = null,Object? ingredients = null,Object? tags = null,Object? readiness = null,Object? steps = null,Object? totalStepTime = null,Object? photos = null,Object? coverUrl = freezed,Object? relatedRecipes = null,Object? isFavorite = null,Object? version = freezed,}) {
  return _then(_RecipeOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int,prepTime: null == prepTime ? _self.prepTime : prepTime // ignore: cast_nullable_to_non_nullable
as int,cookTime: null == cookTime ? _self.cookTime : cookTime // ignore: cast_nullable_to_non_nullable
as int,instructions: null == instructions ? _self.instructions : instructions // ignore: cast_nullable_to_non_nullable
as String,imagePath: null == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String,sourceType: null == sourceType ? _self.sourceType : sourceType // ignore: cast_nullable_to_non_nullable
as String,sourceName: freezed == sourceName ? _self.sourceName : sourceName // ignore: cast_nullable_to_non_nullable
as String?,sourceUrl: freezed == sourceUrl ? _self.sourceUrl : sourceUrl // ignore: cast_nullable_to_non_nullable
as String?,importedAt: freezed == importedAt ? _self.importedAt : importedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,cuisine: freezed == cuisine ? _self.cuisine : cuisine // ignore: cast_nullable_to_non_nullable
as String?,calories: freezed == calories ? _self.calories : calories // ignore: cast_nullable_to_non_nullable
as int?,nutrition: freezed == nutrition ? _self.nutrition : nutrition // ignore: cast_nullable_to_non_nullable
as NutritionInfo?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as FoodCategoryOut?,ingredientCount: null == ingredientCount ? _self.ingredientCount : ingredientCount // ignore: cast_nullable_to_non_nullable
as int,ingredients: null == ingredients ? _self._ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<RecipeIngredientOut>,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagOut>,readiness: null == readiness ? _self.readiness : readiness // ignore: cast_nullable_to_non_nullable
as RecipeReadiness,steps: null == steps ? _self._steps : steps // ignore: cast_nullable_to_non_nullable
as List<RecipeStepOut>,totalStepTime: null == totalStepTime ? _self.totalStepTime : totalStepTime // ignore: cast_nullable_to_non_nullable
as int,photos: null == photos ? _self._photos : photos // ignore: cast_nullable_to_non_nullable
as List<RecipePhotoOut>,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,relatedRecipes: null == relatedRecipes ? _self._relatedRecipes : relatedRecipes // ignore: cast_nullable_to_non_nullable
as List<RecipeOutSummary>,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of RecipeOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NutritionInfoCopyWith<$Res>? get nutrition {
    if (_self.nutrition == null) {
    return null;
  }

  return $NutritionInfoCopyWith<$Res>(_self.nutrition!, (value) {
    return _then(_self.copyWith(nutrition: value));
  });
}/// Create a copy of RecipeOut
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
}/// Create a copy of RecipeOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecipeReadinessCopyWith<$Res> get readiness {
  
  return $RecipeReadinessCopyWith<$Res>(_self.readiness, (value) {
    return _then(_self.copyWith(readiness: value));
  });
}
}


/// @nodoc
mixin _$FoodItemSummary {

 String get id; String get name;@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num get quantity; String get unit; String? get categoryId;
/// Create a copy of FoodItemSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodItemSummaryCopyWith<FoodItemSummary> get copyWith => _$FoodItemSummaryCopyWithImpl<FoodItemSummary>(this as FoodItemSummary, _$identity);

  /// Serializes this FoodItemSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FoodItemSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodItemSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FoodItemSummary;
  return Object.hash(runtimeType,_this.id,_this.name,_this.quantity,_this.unit,_this.categoryId);
}

@override
String toString() {
  final _this = this as FoodItemSummary;
  return 'FoodItemSummary(id: ${_this.id}, name: ${_this.name}, quantity: ${_this.quantity}, unit: ${_this.unit}, categoryId: ${_this.categoryId})';
}


}

/// @nodoc
abstract mixin class $FoodItemSummaryCopyWith<$Res>  {
  factory $FoodItemSummaryCopyWith(FoodItemSummary value, $Res Function(FoodItemSummary) _then) = _$FoodItemSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String name,@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity, String unit, String? categoryId
});




}
/// @nodoc
class _$FoodItemSummaryCopyWithImpl<$Res>
    implements $FoodItemSummaryCopyWith<$Res> {
  _$FoodItemSummaryCopyWithImpl(this._self, this._then);

  final FoodItemSummary _self;
  final $Res Function(FoodItemSummary) _then;

/// Create a copy of FoodItemSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? quantity = null,Object? unit = null,Object? categoryId = freezed,}) {
  return _then(FoodItemSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FoodItemSummary].
extension FoodItemSummaryPatterns on FoodItemSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodItemSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodItemSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodItemSummary value)  $default,){
final _that = this;
switch (_that) {
case _FoodItemSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodItemSummary value)?  $default,){
final _that = this;
switch (_that) {
case _FoodItemSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num quantity,  String unit,  String? categoryId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoodItemSummary() when $default != null:
return $default(_that.id,_that.name,_that.quantity,_that.unit,_that.categoryId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num quantity,  String unit,  String? categoryId)  $default,) {final _that = this;
switch (_that) {
case _FoodItemSummary():
return $default(_that.id,_that.name,_that.quantity,_that.unit,_that.categoryId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num quantity,  String unit,  String? categoryId)?  $default,) {final _that = this;
switch (_that) {
case _FoodItemSummary() when $default != null:
return $default(_that.id,_that.name,_that.quantity,_that.unit,_that.categoryId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FoodItemSummary implements FoodItemSummary {
  const _FoodItemSummary({required this.id, required this.name, @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required this.quantity, required this.unit, this.categoryId});
  factory _FoodItemSummary.fromJson(Map<String, dynamic> json) => _$FoodItemSummaryFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey(fromJson: _numFromJson, toJson: _numToJson) final  num quantity;
@override final  String unit;
@override final  String? categoryId;

/// Create a copy of FoodItemSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodItemSummaryCopyWith<_FoodItemSummary> get copyWith => __$FoodItemSummaryCopyWithImpl<_FoodItemSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FoodItemSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodItemSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,quantity,unit,categoryId);
}

@override
String toString() {
    return 'FoodItemSummary(id: $id, name: $name, quantity: $quantity, unit: $unit, categoryId: $categoryId)';
}


}

/// @nodoc
abstract mixin class _$FoodItemSummaryCopyWith<$Res> implements $FoodItemSummaryCopyWith<$Res> {
  factory _$FoodItemSummaryCopyWith(_FoodItemSummary value, $Res Function(_FoodItemSummary) _then) = __$FoodItemSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity, String unit, String? categoryId
});




}
/// @nodoc
class __$FoodItemSummaryCopyWithImpl<$Res>
    implements _$FoodItemSummaryCopyWith<$Res> {
  __$FoodItemSummaryCopyWithImpl(this._self, this._then);

  final _FoodItemSummary _self;
  final $Res Function(_FoodItemSummary) _then;

/// Create a copy of FoodItemSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? quantity = null,Object? unit = null,Object? categoryId = freezed,}) {
  return _then(_FoodItemSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SuppliesItemSummary {

 String get id; String get name;@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num get quantity; String get unit; String? get categoryId;
/// Create a copy of SuppliesItemSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuppliesItemSummaryCopyWith<SuppliesItemSummary> get copyWith => _$SuppliesItemSummaryCopyWithImpl<SuppliesItemSummary>(this as SuppliesItemSummary, _$identity);

  /// Serializes this SuppliesItemSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SuppliesItemSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuppliesItemSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SuppliesItemSummary;
  return Object.hash(runtimeType,_this.id,_this.name,_this.quantity,_this.unit,_this.categoryId);
}

@override
String toString() {
  final _this = this as SuppliesItemSummary;
  return 'SuppliesItemSummary(id: ${_this.id}, name: ${_this.name}, quantity: ${_this.quantity}, unit: ${_this.unit}, categoryId: ${_this.categoryId})';
}


}

/// @nodoc
abstract mixin class $SuppliesItemSummaryCopyWith<$Res>  {
  factory $SuppliesItemSummaryCopyWith(SuppliesItemSummary value, $Res Function(SuppliesItemSummary) _then) = _$SuppliesItemSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String name,@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity, String unit, String? categoryId
});




}
/// @nodoc
class _$SuppliesItemSummaryCopyWithImpl<$Res>
    implements $SuppliesItemSummaryCopyWith<$Res> {
  _$SuppliesItemSummaryCopyWithImpl(this._self, this._then);

  final SuppliesItemSummary _self;
  final $Res Function(SuppliesItemSummary) _then;

/// Create a copy of SuppliesItemSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? quantity = null,Object? unit = null,Object? categoryId = freezed,}) {
  return _then(SuppliesItemSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SuppliesItemSummary].
extension SuppliesItemSummaryPatterns on SuppliesItemSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SuppliesItemSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SuppliesItemSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SuppliesItemSummary value)  $default,){
final _that = this;
switch (_that) {
case _SuppliesItemSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SuppliesItemSummary value)?  $default,){
final _that = this;
switch (_that) {
case _SuppliesItemSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num quantity,  String unit,  String? categoryId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SuppliesItemSummary() when $default != null:
return $default(_that.id,_that.name,_that.quantity,_that.unit,_that.categoryId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num quantity,  String unit,  String? categoryId)  $default,) {final _that = this;
switch (_that) {
case _SuppliesItemSummary():
return $default(_that.id,_that.name,_that.quantity,_that.unit,_that.categoryId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num quantity,  String unit,  String? categoryId)?  $default,) {final _that = this;
switch (_that) {
case _SuppliesItemSummary() when $default != null:
return $default(_that.id,_that.name,_that.quantity,_that.unit,_that.categoryId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SuppliesItemSummary implements SuppliesItemSummary {
  const _SuppliesItemSummary({required this.id, required this.name, @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required this.quantity, required this.unit, this.categoryId});
  factory _SuppliesItemSummary.fromJson(Map<String, dynamic> json) => _$SuppliesItemSummaryFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey(fromJson: _numFromJson, toJson: _numToJson) final  num quantity;
@override final  String unit;
@override final  String? categoryId;

/// Create a copy of SuppliesItemSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuppliesItemSummaryCopyWith<_SuppliesItemSummary> get copyWith => __$SuppliesItemSummaryCopyWithImpl<_SuppliesItemSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SuppliesItemSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SuppliesItemSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,quantity,unit,categoryId);
}

@override
String toString() {
    return 'SuppliesItemSummary(id: $id, name: $name, quantity: $quantity, unit: $unit, categoryId: $categoryId)';
}


}

/// @nodoc
abstract mixin class _$SuppliesItemSummaryCopyWith<$Res> implements $SuppliesItemSummaryCopyWith<$Res> {
  factory _$SuppliesItemSummaryCopyWith(_SuppliesItemSummary value, $Res Function(_SuppliesItemSummary) _then) = __$SuppliesItemSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity, String unit, String? categoryId
});




}
/// @nodoc
class __$SuppliesItemSummaryCopyWithImpl<$Res>
    implements _$SuppliesItemSummaryCopyWith<$Res> {
  __$SuppliesItemSummaryCopyWithImpl(this._self, this._then);

  final _SuppliesItemSummary _self;
  final $Res Function(_SuppliesItemSummary) _then;

/// Create a copy of SuppliesItemSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? quantity = null,Object? unit = null,Object? categoryId = freezed,}) {
  return _then(_SuppliesItemSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$RecipeIngredientCreate {

 String get name;@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num get quantity; String get unit; bool get optional; String? get foodItemId; String? get suppliesItemId;
/// Create a copy of RecipeIngredientCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipeIngredientCreateCopyWith<RecipeIngredientCreate> get copyWith => _$RecipeIngredientCreateCopyWithImpl<RecipeIngredientCreate>(this as RecipeIngredientCreate, _$identity);

  /// Serializes this RecipeIngredientCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecipeIngredientCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipeIngredientCreate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.optional, _this.optional) || other.optional == _this.optional)&&(identical(other.foodItemId, _this.foodItemId) || other.foodItemId == _this.foodItemId)&&(identical(other.suppliesItemId, _this.suppliesItemId) || other.suppliesItemId == _this.suppliesItemId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecipeIngredientCreate;
  return Object.hash(runtimeType,_this.name,_this.quantity,_this.unit,_this.optional,_this.foodItemId,_this.suppliesItemId);
}

@override
String toString() {
  final _this = this as RecipeIngredientCreate;
  return 'RecipeIngredientCreate(name: ${_this.name}, quantity: ${_this.quantity}, unit: ${_this.unit}, optional: ${_this.optional}, foodItemId: ${_this.foodItemId}, suppliesItemId: ${_this.suppliesItemId})';
}


}

/// @nodoc
abstract mixin class $RecipeIngredientCreateCopyWith<$Res>  {
  factory $RecipeIngredientCreateCopyWith(RecipeIngredientCreate value, $Res Function(RecipeIngredientCreate) _then) = _$RecipeIngredientCreateCopyWithImpl;
@useResult
$Res call({
 String name,@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity, String unit, bool optional, String? foodItemId, String? suppliesItemId
});




}
/// @nodoc
class _$RecipeIngredientCreateCopyWithImpl<$Res>
    implements $RecipeIngredientCreateCopyWith<$Res> {
  _$RecipeIngredientCreateCopyWithImpl(this._self, this._then);

  final RecipeIngredientCreate _self;
  final $Res Function(RecipeIngredientCreate) _then;

/// Create a copy of RecipeIngredientCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? quantity = null,Object? unit = null,Object? optional = null,Object? foodItemId = freezed,Object? suppliesItemId = freezed,}) {
  return _then(RecipeIngredientCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,optional: null == optional ? _self.optional : optional // ignore: cast_nullable_to_non_nullable
as bool,foodItemId: freezed == foodItemId ? _self.foodItemId : foodItemId // ignore: cast_nullable_to_non_nullable
as String?,suppliesItemId: freezed == suppliesItemId ? _self.suppliesItemId : suppliesItemId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [RecipeIngredientCreate].
extension RecipeIngredientCreatePatterns on RecipeIngredientCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecipeIngredientCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecipeIngredientCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecipeIngredientCreate value)  $default,){
final _that = this;
switch (_that) {
case _RecipeIngredientCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecipeIngredientCreate value)?  $default,){
final _that = this;
switch (_that) {
case _RecipeIngredientCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num quantity,  String unit,  bool optional,  String? foodItemId,  String? suppliesItemId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecipeIngredientCreate() when $default != null:
return $default(_that.name,_that.quantity,_that.unit,_that.optional,_that.foodItemId,_that.suppliesItemId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num quantity,  String unit,  bool optional,  String? foodItemId,  String? suppliesItemId)  $default,) {final _that = this;
switch (_that) {
case _RecipeIngredientCreate():
return $default(_that.name,_that.quantity,_that.unit,_that.optional,_that.foodItemId,_that.suppliesItemId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num quantity,  String unit,  bool optional,  String? foodItemId,  String? suppliesItemId)?  $default,) {final _that = this;
switch (_that) {
case _RecipeIngredientCreate() when $default != null:
return $default(_that.name,_that.quantity,_that.unit,_that.optional,_that.foodItemId,_that.suppliesItemId);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _RecipeIngredientCreate implements RecipeIngredientCreate {
  const _RecipeIngredientCreate({required this.name, @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required this.quantity, required this.unit, required this.optional, this.foodItemId, this.suppliesItemId});
  factory _RecipeIngredientCreate.fromJson(Map<String, dynamic> json) => _$RecipeIngredientCreateFromJson(json);

@override final  String name;
@override@JsonKey(fromJson: _numFromJson, toJson: _numToJson) final  num quantity;
@override final  String unit;
@override final  bool optional;
@override final  String? foodItemId;
@override final  String? suppliesItemId;

/// Create a copy of RecipeIngredientCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecipeIngredientCreateCopyWith<_RecipeIngredientCreate> get copyWith => __$RecipeIngredientCreateCopyWithImpl<_RecipeIngredientCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecipeIngredientCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecipeIngredientCreate&&(identical(other.name, name) || other.name == name)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.optional, optional) || other.optional == optional)&&(identical(other.foodItemId, foodItemId) || other.foodItemId == foodItemId)&&(identical(other.suppliesItemId, suppliesItemId) || other.suppliesItemId == suppliesItemId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,quantity,unit,optional,foodItemId,suppliesItemId);
}

@override
String toString() {
    return 'RecipeIngredientCreate(name: $name, quantity: $quantity, unit: $unit, optional: $optional, foodItemId: $foodItemId, suppliesItemId: $suppliesItemId)';
}


}

/// @nodoc
abstract mixin class _$RecipeIngredientCreateCopyWith<$Res> implements $RecipeIngredientCreateCopyWith<$Res> {
  factory _$RecipeIngredientCreateCopyWith(_RecipeIngredientCreate value, $Res Function(_RecipeIngredientCreate) _then) = __$RecipeIngredientCreateCopyWithImpl;
@override @useResult
$Res call({
 String name,@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity, String unit, bool optional, String? foodItemId, String? suppliesItemId
});




}
/// @nodoc
class __$RecipeIngredientCreateCopyWithImpl<$Res>
    implements _$RecipeIngredientCreateCopyWith<$Res> {
  __$RecipeIngredientCreateCopyWithImpl(this._self, this._then);

  final _RecipeIngredientCreate _self;
  final $Res Function(_RecipeIngredientCreate) _then;

/// Create a copy of RecipeIngredientCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? quantity = null,Object? unit = null,Object? optional = null,Object? foodItemId = freezed,Object? suppliesItemId = freezed,}) {
  return _then(_RecipeIngredientCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,optional: null == optional ? _self.optional : optional // ignore: cast_nullable_to_non_nullable
as bool,foodItemId: freezed == foodItemId ? _self.foodItemId : foodItemId // ignore: cast_nullable_to_non_nullable
as String?,suppliesItemId: freezed == suppliesItemId ? _self.suppliesItemId : suppliesItemId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$RecipeIngredientUpdate {

 String get name;@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num get quantity; String get unit; bool get optional; String? get foodItemId; String? get suppliesItemId;
/// Create a copy of RecipeIngredientUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipeIngredientUpdateCopyWith<RecipeIngredientUpdate> get copyWith => _$RecipeIngredientUpdateCopyWithImpl<RecipeIngredientUpdate>(this as RecipeIngredientUpdate, _$identity);

  /// Serializes this RecipeIngredientUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecipeIngredientUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipeIngredientUpdate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.optional, _this.optional) || other.optional == _this.optional)&&(identical(other.foodItemId, _this.foodItemId) || other.foodItemId == _this.foodItemId)&&(identical(other.suppliesItemId, _this.suppliesItemId) || other.suppliesItemId == _this.suppliesItemId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecipeIngredientUpdate;
  return Object.hash(runtimeType,_this.name,_this.quantity,_this.unit,_this.optional,_this.foodItemId,_this.suppliesItemId);
}

@override
String toString() {
  final _this = this as RecipeIngredientUpdate;
  return 'RecipeIngredientUpdate(name: ${_this.name}, quantity: ${_this.quantity}, unit: ${_this.unit}, optional: ${_this.optional}, foodItemId: ${_this.foodItemId}, suppliesItemId: ${_this.suppliesItemId})';
}


}

/// @nodoc
abstract mixin class $RecipeIngredientUpdateCopyWith<$Res>  {
  factory $RecipeIngredientUpdateCopyWith(RecipeIngredientUpdate value, $Res Function(RecipeIngredientUpdate) _then) = _$RecipeIngredientUpdateCopyWithImpl;
@useResult
$Res call({
 String name,@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity, String unit, bool optional, String? foodItemId, String? suppliesItemId
});




}
/// @nodoc
class _$RecipeIngredientUpdateCopyWithImpl<$Res>
    implements $RecipeIngredientUpdateCopyWith<$Res> {
  _$RecipeIngredientUpdateCopyWithImpl(this._self, this._then);

  final RecipeIngredientUpdate _self;
  final $Res Function(RecipeIngredientUpdate) _then;

/// Create a copy of RecipeIngredientUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? quantity = null,Object? unit = null,Object? optional = null,Object? foodItemId = freezed,Object? suppliesItemId = freezed,}) {
  return _then(RecipeIngredientUpdate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,optional: null == optional ? _self.optional : optional // ignore: cast_nullable_to_non_nullable
as bool,foodItemId: freezed == foodItemId ? _self.foodItemId : foodItemId // ignore: cast_nullable_to_non_nullable
as String?,suppliesItemId: freezed == suppliesItemId ? _self.suppliesItemId : suppliesItemId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [RecipeIngredientUpdate].
extension RecipeIngredientUpdatePatterns on RecipeIngredientUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecipeIngredientUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecipeIngredientUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecipeIngredientUpdate value)  $default,){
final _that = this;
switch (_that) {
case _RecipeIngredientUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecipeIngredientUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _RecipeIngredientUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num quantity,  String unit,  bool optional,  String? foodItemId,  String? suppliesItemId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecipeIngredientUpdate() when $default != null:
return $default(_that.name,_that.quantity,_that.unit,_that.optional,_that.foodItemId,_that.suppliesItemId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num quantity,  String unit,  bool optional,  String? foodItemId,  String? suppliesItemId)  $default,) {final _that = this;
switch (_that) {
case _RecipeIngredientUpdate():
return $default(_that.name,_that.quantity,_that.unit,_that.optional,_that.foodItemId,_that.suppliesItemId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num quantity,  String unit,  bool optional,  String? foodItemId,  String? suppliesItemId)?  $default,) {final _that = this;
switch (_that) {
case _RecipeIngredientUpdate() when $default != null:
return $default(_that.name,_that.quantity,_that.unit,_that.optional,_that.foodItemId,_that.suppliesItemId);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _RecipeIngredientUpdate implements RecipeIngredientUpdate {
  const _RecipeIngredientUpdate({required this.name, @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required this.quantity, required this.unit, required this.optional, this.foodItemId, this.suppliesItemId});
  factory _RecipeIngredientUpdate.fromJson(Map<String, dynamic> json) => _$RecipeIngredientUpdateFromJson(json);

@override final  String name;
@override@JsonKey(fromJson: _numFromJson, toJson: _numToJson) final  num quantity;
@override final  String unit;
@override final  bool optional;
@override final  String? foodItemId;
@override final  String? suppliesItemId;

/// Create a copy of RecipeIngredientUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecipeIngredientUpdateCopyWith<_RecipeIngredientUpdate> get copyWith => __$RecipeIngredientUpdateCopyWithImpl<_RecipeIngredientUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecipeIngredientUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecipeIngredientUpdate&&(identical(other.name, name) || other.name == name)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.optional, optional) || other.optional == optional)&&(identical(other.foodItemId, foodItemId) || other.foodItemId == foodItemId)&&(identical(other.suppliesItemId, suppliesItemId) || other.suppliesItemId == suppliesItemId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,quantity,unit,optional,foodItemId,suppliesItemId);
}

@override
String toString() {
    return 'RecipeIngredientUpdate(name: $name, quantity: $quantity, unit: $unit, optional: $optional, foodItemId: $foodItemId, suppliesItemId: $suppliesItemId)';
}


}

/// @nodoc
abstract mixin class _$RecipeIngredientUpdateCopyWith<$Res> implements $RecipeIngredientUpdateCopyWith<$Res> {
  factory _$RecipeIngredientUpdateCopyWith(_RecipeIngredientUpdate value, $Res Function(_RecipeIngredientUpdate) _then) = __$RecipeIngredientUpdateCopyWithImpl;
@override @useResult
$Res call({
 String name,@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity, String unit, bool optional, String? foodItemId, String? suppliesItemId
});




}
/// @nodoc
class __$RecipeIngredientUpdateCopyWithImpl<$Res>
    implements _$RecipeIngredientUpdateCopyWith<$Res> {
  __$RecipeIngredientUpdateCopyWithImpl(this._self, this._then);

  final _RecipeIngredientUpdate _self;
  final $Res Function(_RecipeIngredientUpdate) _then;

/// Create a copy of RecipeIngredientUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? quantity = null,Object? unit = null,Object? optional = null,Object? foodItemId = freezed,Object? suppliesItemId = freezed,}) {
  return _then(_RecipeIngredientUpdate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,optional: null == optional ? _self.optional : optional // ignore: cast_nullable_to_non_nullable
as bool,foodItemId: freezed == foodItemId ? _self.foodItemId : foodItemId // ignore: cast_nullable_to_non_nullable
as String?,suppliesItemId: freezed == suppliesItemId ? _self.suppliesItemId : suppliesItemId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$RecipeIngredientOut {

 String get id; String get name;@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num get quantity; String get unit; bool get optional;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt; FoodItemSummary? get foodItem; SuppliesItemSummary? get suppliesItem; String get availabilityStatus;@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num get availableQuantity;@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num get requiredQuantity; String get linkType;
/// Create a copy of RecipeIngredientOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipeIngredientOutCopyWith<RecipeIngredientOut> get copyWith => _$RecipeIngredientOutCopyWithImpl<RecipeIngredientOut>(this as RecipeIngredientOut, _$identity);

  /// Serializes this RecipeIngredientOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecipeIngredientOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipeIngredientOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.optional, _this.optional) || other.optional == _this.optional)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.foodItem, _this.foodItem) || other.foodItem == _this.foodItem)&&(identical(other.suppliesItem, _this.suppliesItem) || other.suppliesItem == _this.suppliesItem)&&(identical(other.availabilityStatus, _this.availabilityStatus) || other.availabilityStatus == _this.availabilityStatus)&&(identical(other.availableQuantity, _this.availableQuantity) || other.availableQuantity == _this.availableQuantity)&&(identical(other.requiredQuantity, _this.requiredQuantity) || other.requiredQuantity == _this.requiredQuantity)&&(identical(other.linkType, _this.linkType) || other.linkType == _this.linkType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecipeIngredientOut;
  return Object.hash(runtimeType,_this.id,_this.name,_this.quantity,_this.unit,_this.optional,_this.createdAt,_this.updatedAt,_this.foodItem,_this.suppliesItem,_this.availabilityStatus,_this.availableQuantity,_this.requiredQuantity,_this.linkType);
}

@override
String toString() {
  final _this = this as RecipeIngredientOut;
  return 'RecipeIngredientOut(id: ${_this.id}, name: ${_this.name}, quantity: ${_this.quantity}, unit: ${_this.unit}, optional: ${_this.optional}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, foodItem: ${_this.foodItem}, suppliesItem: ${_this.suppliesItem}, availabilityStatus: ${_this.availabilityStatus}, availableQuantity: ${_this.availableQuantity}, requiredQuantity: ${_this.requiredQuantity}, linkType: ${_this.linkType})';
}


}

/// @nodoc
abstract mixin class $RecipeIngredientOutCopyWith<$Res>  {
  factory $RecipeIngredientOutCopyWith(RecipeIngredientOut value, $Res Function(RecipeIngredientOut) _then) = _$RecipeIngredientOutCopyWithImpl;
@useResult
$Res call({
 String id, String name,@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity, String unit, bool optional,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt, FoodItemSummary? foodItem, SuppliesItemSummary? suppliesItem, String availabilityStatus,@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num availableQuantity,@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num requiredQuantity, String linkType
});


$FoodItemSummaryCopyWith<$Res>? get foodItem;$SuppliesItemSummaryCopyWith<$Res>? get suppliesItem;

}
/// @nodoc
class _$RecipeIngredientOutCopyWithImpl<$Res>
    implements $RecipeIngredientOutCopyWith<$Res> {
  _$RecipeIngredientOutCopyWithImpl(this._self, this._then);

  final RecipeIngredientOut _self;
  final $Res Function(RecipeIngredientOut) _then;

/// Create a copy of RecipeIngredientOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? quantity = null,Object? unit = null,Object? optional = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? foodItem = freezed,Object? suppliesItem = freezed,Object? availabilityStatus = null,Object? availableQuantity = null,Object? requiredQuantity = null,Object? linkType = null,}) {
  return _then(RecipeIngredientOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,optional: null == optional ? _self.optional : optional // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,foodItem: freezed == foodItem ? _self.foodItem : foodItem // ignore: cast_nullable_to_non_nullable
as FoodItemSummary?,suppliesItem: freezed == suppliesItem ? _self.suppliesItem : suppliesItem // ignore: cast_nullable_to_non_nullable
as SuppliesItemSummary?,availabilityStatus: null == availabilityStatus ? _self.availabilityStatus : availabilityStatus // ignore: cast_nullable_to_non_nullable
as String,availableQuantity: null == availableQuantity ? _self.availableQuantity : availableQuantity // ignore: cast_nullable_to_non_nullable
as num,requiredQuantity: null == requiredQuantity ? _self.requiredQuantity : requiredQuantity // ignore: cast_nullable_to_non_nullable
as num,linkType: null == linkType ? _self.linkType : linkType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of RecipeIngredientOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FoodItemSummaryCopyWith<$Res>? get foodItem {
    if (_self.foodItem == null) {
    return null;
  }

  return $FoodItemSummaryCopyWith<$Res>(_self.foodItem!, (value) {
    return _then(_self.copyWith(foodItem: value));
  });
}/// Create a copy of RecipeIngredientOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SuppliesItemSummaryCopyWith<$Res>? get suppliesItem {
    if (_self.suppliesItem == null) {
    return null;
  }

  return $SuppliesItemSummaryCopyWith<$Res>(_self.suppliesItem!, (value) {
    return _then(_self.copyWith(suppliesItem: value));
  });
}
}


/// Adds pattern-matching-related methods to [RecipeIngredientOut].
extension RecipeIngredientOutPatterns on RecipeIngredientOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecipeIngredientOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecipeIngredientOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecipeIngredientOut value)  $default,){
final _that = this;
switch (_that) {
case _RecipeIngredientOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecipeIngredientOut value)?  $default,){
final _that = this;
switch (_that) {
case _RecipeIngredientOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num quantity,  String unit,  bool optional, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt,  FoodItemSummary? foodItem,  SuppliesItemSummary? suppliesItem,  String availabilityStatus, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num availableQuantity, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num requiredQuantity,  String linkType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecipeIngredientOut() when $default != null:
return $default(_that.id,_that.name,_that.quantity,_that.unit,_that.optional,_that.createdAt,_that.updatedAt,_that.foodItem,_that.suppliesItem,_that.availabilityStatus,_that.availableQuantity,_that.requiredQuantity,_that.linkType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num quantity,  String unit,  bool optional, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt,  FoodItemSummary? foodItem,  SuppliesItemSummary? suppliesItem,  String availabilityStatus, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num availableQuantity, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num requiredQuantity,  String linkType)  $default,) {final _that = this;
switch (_that) {
case _RecipeIngredientOut():
return $default(_that.id,_that.name,_that.quantity,_that.unit,_that.optional,_that.createdAt,_that.updatedAt,_that.foodItem,_that.suppliesItem,_that.availabilityStatus,_that.availableQuantity,_that.requiredQuantity,_that.linkType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num quantity,  String unit,  bool optional, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt,  FoodItemSummary? foodItem,  SuppliesItemSummary? suppliesItem,  String availabilityStatus, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num availableQuantity, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num requiredQuantity,  String linkType)?  $default,) {final _that = this;
switch (_that) {
case _RecipeIngredientOut() when $default != null:
return $default(_that.id,_that.name,_that.quantity,_that.unit,_that.optional,_that.createdAt,_that.updatedAt,_that.foodItem,_that.suppliesItem,_that.availabilityStatus,_that.availableQuantity,_that.requiredQuantity,_that.linkType);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _RecipeIngredientOut implements RecipeIngredientOut {
  const _RecipeIngredientOut({required this.id, required this.name, @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required this.quantity, required this.unit, required this.optional, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt, this.foodItem, this.suppliesItem, required this.availabilityStatus, @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required this.availableQuantity, @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required this.requiredQuantity, required this.linkType});
  factory _RecipeIngredientOut.fromJson(Map<String, dynamic> json) => _$RecipeIngredientOutFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey(fromJson: _numFromJson, toJson: _numToJson) final  num quantity;
@override final  String unit;
@override final  bool optional;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;
@override final  FoodItemSummary? foodItem;
@override final  SuppliesItemSummary? suppliesItem;
@override final  String availabilityStatus;
@override@JsonKey(fromJson: _numFromJson, toJson: _numToJson) final  num availableQuantity;
@override@JsonKey(fromJson: _numFromJson, toJson: _numToJson) final  num requiredQuantity;
@override final  String linkType;

/// Create a copy of RecipeIngredientOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecipeIngredientOutCopyWith<_RecipeIngredientOut> get copyWith => __$RecipeIngredientOutCopyWithImpl<_RecipeIngredientOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecipeIngredientOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecipeIngredientOut&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.optional, optional) || other.optional == optional)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.foodItem, foodItem) || other.foodItem == foodItem)&&(identical(other.suppliesItem, suppliesItem) || other.suppliesItem == suppliesItem)&&(identical(other.availabilityStatus, availabilityStatus) || other.availabilityStatus == availabilityStatus)&&(identical(other.availableQuantity, availableQuantity) || other.availableQuantity == availableQuantity)&&(identical(other.requiredQuantity, requiredQuantity) || other.requiredQuantity == requiredQuantity)&&(identical(other.linkType, linkType) || other.linkType == linkType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,quantity,unit,optional,createdAt,updatedAt,foodItem,suppliesItem,availabilityStatus,availableQuantity,requiredQuantity,linkType);
}

@override
String toString() {
    return 'RecipeIngredientOut(id: $id, name: $name, quantity: $quantity, unit: $unit, optional: $optional, createdAt: $createdAt, updatedAt: $updatedAt, foodItem: $foodItem, suppliesItem: $suppliesItem, availabilityStatus: $availabilityStatus, availableQuantity: $availableQuantity, requiredQuantity: $requiredQuantity, linkType: $linkType)';
}


}

/// @nodoc
abstract mixin class _$RecipeIngredientOutCopyWith<$Res> implements $RecipeIngredientOutCopyWith<$Res> {
  factory _$RecipeIngredientOutCopyWith(_RecipeIngredientOut value, $Res Function(_RecipeIngredientOut) _then) = __$RecipeIngredientOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity, String unit, bool optional,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt, FoodItemSummary? foodItem, SuppliesItemSummary? suppliesItem, String availabilityStatus,@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num availableQuantity,@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num requiredQuantity, String linkType
});


@override $FoodItemSummaryCopyWith<$Res>? get foodItem;@override $SuppliesItemSummaryCopyWith<$Res>? get suppliesItem;

}
/// @nodoc
class __$RecipeIngredientOutCopyWithImpl<$Res>
    implements _$RecipeIngredientOutCopyWith<$Res> {
  __$RecipeIngredientOutCopyWithImpl(this._self, this._then);

  final _RecipeIngredientOut _self;
  final $Res Function(_RecipeIngredientOut) _then;

/// Create a copy of RecipeIngredientOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? quantity = null,Object? unit = null,Object? optional = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? foodItem = freezed,Object? suppliesItem = freezed,Object? availabilityStatus = null,Object? availableQuantity = null,Object? requiredQuantity = null,Object? linkType = null,}) {
  return _then(_RecipeIngredientOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,optional: null == optional ? _self.optional : optional // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,foodItem: freezed == foodItem ? _self.foodItem : foodItem // ignore: cast_nullable_to_non_nullable
as FoodItemSummary?,suppliesItem: freezed == suppliesItem ? _self.suppliesItem : suppliesItem // ignore: cast_nullable_to_non_nullable
as SuppliesItemSummary?,availabilityStatus: null == availabilityStatus ? _self.availabilityStatus : availabilityStatus // ignore: cast_nullable_to_non_nullable
as String,availableQuantity: null == availableQuantity ? _self.availableQuantity : availableQuantity // ignore: cast_nullable_to_non_nullable
as num,requiredQuantity: null == requiredQuantity ? _self.requiredQuantity : requiredQuantity // ignore: cast_nullable_to_non_nullable
as num,linkType: null == linkType ? _self.linkType : linkType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of RecipeIngredientOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FoodItemSummaryCopyWith<$Res>? get foodItem {
    if (_self.foodItem == null) {
    return null;
  }

  return $FoodItemSummaryCopyWith<$Res>(_self.foodItem!, (value) {
    return _then(_self.copyWith(foodItem: value));
  });
}/// Create a copy of RecipeIngredientOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SuppliesItemSummaryCopyWith<$Res>? get suppliesItem {
    if (_self.suppliesItem == null) {
    return null;
  }

  return $SuppliesItemSummaryCopyWith<$Res>(_self.suppliesItem!, (value) {
    return _then(_self.copyWith(suppliesItem: value));
  });
}
}


/// @nodoc
mixin _$IngredientSelection {

 String get ingredientId; bool get include;@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num get quantity;
/// Create a copy of IngredientSelection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IngredientSelectionCopyWith<IngredientSelection> get copyWith => _$IngredientSelectionCopyWithImpl<IngredientSelection>(this as IngredientSelection, _$identity);

  /// Serializes this IngredientSelection to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as IngredientSelection;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IngredientSelection&&(identical(other.ingredientId, _this.ingredientId) || other.ingredientId == _this.ingredientId)&&(identical(other.include, _this.include) || other.include == _this.include)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as IngredientSelection;
  return Object.hash(runtimeType,_this.ingredientId,_this.include,_this.quantity);
}

@override
String toString() {
  final _this = this as IngredientSelection;
  return 'IngredientSelection(ingredientId: ${_this.ingredientId}, include: ${_this.include}, quantity: ${_this.quantity})';
}


}

/// @nodoc
abstract mixin class $IngredientSelectionCopyWith<$Res>  {
  factory $IngredientSelectionCopyWith(IngredientSelection value, $Res Function(IngredientSelection) _then) = _$IngredientSelectionCopyWithImpl;
@useResult
$Res call({
 String ingredientId, bool include,@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity
});




}
/// @nodoc
class _$IngredientSelectionCopyWithImpl<$Res>
    implements $IngredientSelectionCopyWith<$Res> {
  _$IngredientSelectionCopyWithImpl(this._self, this._then);

  final IngredientSelection _self;
  final $Res Function(IngredientSelection) _then;

/// Create a copy of IngredientSelection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ingredientId = null,Object? include = null,Object? quantity = null,}) {
  return _then(IngredientSelection(
ingredientId: null == ingredientId ? _self.ingredientId : ingredientId // ignore: cast_nullable_to_non_nullable
as String,include: null == include ? _self.include : include // ignore: cast_nullable_to_non_nullable
as bool,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,
  ));
}

}


/// Adds pattern-matching-related methods to [IngredientSelection].
extension IngredientSelectionPatterns on IngredientSelection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IngredientSelection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IngredientSelection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IngredientSelection value)  $default,){
final _that = this;
switch (_that) {
case _IngredientSelection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IngredientSelection value)?  $default,){
final _that = this;
switch (_that) {
case _IngredientSelection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String ingredientId,  bool include, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IngredientSelection() when $default != null:
return $default(_that.ingredientId,_that.include,_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String ingredientId,  bool include, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num quantity)  $default,) {final _that = this;
switch (_that) {
case _IngredientSelection():
return $default(_that.ingredientId,_that.include,_that.quantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String ingredientId,  bool include, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num quantity)?  $default,) {final _that = this;
switch (_that) {
case _IngredientSelection() when $default != null:
return $default(_that.ingredientId,_that.include,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IngredientSelection implements IngredientSelection {
  const _IngredientSelection({required this.ingredientId, required this.include, @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required this.quantity});
  factory _IngredientSelection.fromJson(Map<String, dynamic> json) => _$IngredientSelectionFromJson(json);

@override final  String ingredientId;
@override final  bool include;
@override@JsonKey(fromJson: _numFromJson, toJson: _numToJson) final  num quantity;

/// Create a copy of IngredientSelection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IngredientSelectionCopyWith<_IngredientSelection> get copyWith => __$IngredientSelectionCopyWithImpl<_IngredientSelection>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IngredientSelectionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _IngredientSelection&&(identical(other.ingredientId, ingredientId) || other.ingredientId == ingredientId)&&(identical(other.include, include) || other.include == include)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,ingredientId,include,quantity);
}

@override
String toString() {
    return 'IngredientSelection(ingredientId: $ingredientId, include: $include, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$IngredientSelectionCopyWith<$Res> implements $IngredientSelectionCopyWith<$Res> {
  factory _$IngredientSelectionCopyWith(_IngredientSelection value, $Res Function(_IngredientSelection) _then) = __$IngredientSelectionCopyWithImpl;
@override @useResult
$Res call({
 String ingredientId, bool include,@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity
});




}
/// @nodoc
class __$IngredientSelectionCopyWithImpl<$Res>
    implements _$IngredientSelectionCopyWith<$Res> {
  __$IngredientSelectionCopyWithImpl(this._self, this._then);

  final _IngredientSelection _self;
  final $Res Function(_IngredientSelection) _then;

/// Create a copy of IngredientSelection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ingredientId = null,Object? include = null,Object? quantity = null,}) {
  return _then(_IngredientSelection(
ingredientId: null == ingredientId ? _self.ingredientId : ingredientId // ignore: cast_nullable_to_non_nullable
as String,include: null == include ? _self.include : include // ignore: cast_nullable_to_non_nullable
as bool,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,
  ));
}


}


/// @nodoc
mixin _$AddToListRequest {

 String get shoppingListId; int get servings; String get mode; List<IngredientSelection> get ingredientSelections;
/// Create a copy of AddToListRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddToListRequestCopyWith<AddToListRequest> get copyWith => _$AddToListRequestCopyWithImpl<AddToListRequest>(this as AddToListRequest, _$identity);

  /// Serializes this AddToListRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AddToListRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddToListRequest&&(identical(other.shoppingListId, _this.shoppingListId) || other.shoppingListId == _this.shoppingListId)&&(identical(other.servings, _this.servings) || other.servings == _this.servings)&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&const DeepCollectionEquality().equals(other.ingredientSelections, _this.ingredientSelections));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AddToListRequest;
  return Object.hash(runtimeType,_this.shoppingListId,_this.servings,_this.mode,const DeepCollectionEquality().hash(_this.ingredientSelections));
}

@override
String toString() {
  final _this = this as AddToListRequest;
  return 'AddToListRequest(shoppingListId: ${_this.shoppingListId}, servings: ${_this.servings}, mode: ${_this.mode}, ingredientSelections: ${_this.ingredientSelections})';
}


}

/// @nodoc
abstract mixin class $AddToListRequestCopyWith<$Res>  {
  factory $AddToListRequestCopyWith(AddToListRequest value, $Res Function(AddToListRequest) _then) = _$AddToListRequestCopyWithImpl;
@useResult
$Res call({
 String shoppingListId, int servings, String mode, List<IngredientSelection> ingredientSelections
});




}
/// @nodoc
class _$AddToListRequestCopyWithImpl<$Res>
    implements $AddToListRequestCopyWith<$Res> {
  _$AddToListRequestCopyWithImpl(this._self, this._then);

  final AddToListRequest _self;
  final $Res Function(AddToListRequest) _then;

/// Create a copy of AddToListRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? shoppingListId = null,Object? servings = null,Object? mode = null,Object? ingredientSelections = null,}) {
  return _then(AddToListRequest(
shoppingListId: null == shoppingListId ? _self.shoppingListId : shoppingListId // ignore: cast_nullable_to_non_nullable
as String,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as String,ingredientSelections: null == ingredientSelections ? _self.ingredientSelections : ingredientSelections // ignore: cast_nullable_to_non_nullable
as List<IngredientSelection>,
  ));
}

}


/// Adds pattern-matching-related methods to [AddToListRequest].
extension AddToListRequestPatterns on AddToListRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddToListRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddToListRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddToListRequest value)  $default,){
final _that = this;
switch (_that) {
case _AddToListRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddToListRequest value)?  $default,){
final _that = this;
switch (_that) {
case _AddToListRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String shoppingListId,  int servings,  String mode,  List<IngredientSelection> ingredientSelections)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddToListRequest() when $default != null:
return $default(_that.shoppingListId,_that.servings,_that.mode,_that.ingredientSelections);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String shoppingListId,  int servings,  String mode,  List<IngredientSelection> ingredientSelections)  $default,) {final _that = this;
switch (_that) {
case _AddToListRequest():
return $default(_that.shoppingListId,_that.servings,_that.mode,_that.ingredientSelections);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String shoppingListId,  int servings,  String mode,  List<IngredientSelection> ingredientSelections)?  $default,) {final _that = this;
switch (_that) {
case _AddToListRequest() when $default != null:
return $default(_that.shoppingListId,_that.servings,_that.mode,_that.ingredientSelections);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _AddToListRequest implements AddToListRequest {
  const _AddToListRequest({required this.shoppingListId, required this.servings, required this.mode, required  List<IngredientSelection> ingredientSelections}): _ingredientSelections = ingredientSelections;
  factory _AddToListRequest.fromJson(Map<String, dynamic> json) => _$AddToListRequestFromJson(json);

@override final  String shoppingListId;
@override final  int servings;
@override final  String mode;
 final  List<IngredientSelection> _ingredientSelections;
@override List<IngredientSelection> get ingredientSelections {
  if (_ingredientSelections is EqualUnmodifiableListView) return _ingredientSelections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ingredientSelections);
}


/// Create a copy of AddToListRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddToListRequestCopyWith<_AddToListRequest> get copyWith => __$AddToListRequestCopyWithImpl<_AddToListRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AddToListRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddToListRequest&&(identical(other.shoppingListId, shoppingListId) || other.shoppingListId == shoppingListId)&&(identical(other.servings, servings) || other.servings == servings)&&(identical(other.mode, mode) || other.mode == mode)&&const DeepCollectionEquality().equals(other.ingredientSelections, _ingredientSelections));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,shoppingListId,servings,mode,const DeepCollectionEquality().hash(_ingredientSelections));
}

@override
String toString() {
    return 'AddToListRequest(shoppingListId: $shoppingListId, servings: $servings, mode: $mode, ingredientSelections: $ingredientSelections)';
}


}

/// @nodoc
abstract mixin class _$AddToListRequestCopyWith<$Res> implements $AddToListRequestCopyWith<$Res> {
  factory _$AddToListRequestCopyWith(_AddToListRequest value, $Res Function(_AddToListRequest) _then) = __$AddToListRequestCopyWithImpl;
@override @useResult
$Res call({
 String shoppingListId, int servings, String mode, List<IngredientSelection> ingredientSelections
});




}
/// @nodoc
class __$AddToListRequestCopyWithImpl<$Res>
    implements _$AddToListRequestCopyWith<$Res> {
  __$AddToListRequestCopyWithImpl(this._self, this._then);

  final _AddToListRequest _self;
  final $Res Function(_AddToListRequest) _then;

/// Create a copy of AddToListRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? shoppingListId = null,Object? servings = null,Object? mode = null,Object? ingredientSelections = null,}) {
  return _then(_AddToListRequest(
shoppingListId: null == shoppingListId ? _self.shoppingListId : shoppingListId // ignore: cast_nullable_to_non_nullable
as String,servings: null == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as String,ingredientSelections: null == ingredientSelections ? _self._ingredientSelections : ingredientSelections // ignore: cast_nullable_to_non_nullable
as List<IngredientSelection>,
  ));
}


}


/// @nodoc
mixin _$AddToListSkipped {

 String get id; String get name;/// `not-selected`, `excluded`, `available`, `unsupported-unit` or
/// `zero-quantity`.
 String get reason;
/// Create a copy of AddToListSkipped
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddToListSkippedCopyWith<AddToListSkipped> get copyWith => _$AddToListSkippedCopyWithImpl<AddToListSkipped>(this as AddToListSkipped, _$identity);

  /// Serializes this AddToListSkipped to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AddToListSkipped;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddToListSkipped&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AddToListSkipped;
  return Object.hash(runtimeType,_this.id,_this.name,_this.reason);
}

@override
String toString() {
  final _this = this as AddToListSkipped;
  return 'AddToListSkipped(id: ${_this.id}, name: ${_this.name}, reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $AddToListSkippedCopyWith<$Res>  {
  factory $AddToListSkippedCopyWith(AddToListSkipped value, $Res Function(AddToListSkipped) _then) = _$AddToListSkippedCopyWithImpl;
@useResult
$Res call({
 String id, String name, String reason
});




}
/// @nodoc
class _$AddToListSkippedCopyWithImpl<$Res>
    implements $AddToListSkippedCopyWith<$Res> {
  _$AddToListSkippedCopyWithImpl(this._self, this._then);

  final AddToListSkipped _self;
  final $Res Function(AddToListSkipped) _then;

/// Create a copy of AddToListSkipped
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? reason = null,}) {
  return _then(AddToListSkipped(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AddToListSkipped].
extension AddToListSkippedPatterns on AddToListSkipped {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddToListSkipped value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddToListSkipped() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddToListSkipped value)  $default,){
final _that = this;
switch (_that) {
case _AddToListSkipped():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddToListSkipped value)?  $default,){
final _that = this;
switch (_that) {
case _AddToListSkipped() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddToListSkipped() when $default != null:
return $default(_that.id,_that.name,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String reason)  $default,) {final _that = this;
switch (_that) {
case _AddToListSkipped():
return $default(_that.id,_that.name,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String reason)?  $default,) {final _that = this;
switch (_that) {
case _AddToListSkipped() when $default != null:
return $default(_that.id,_that.name,_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AddToListSkipped implements AddToListSkipped {
  const _AddToListSkipped({this.id = '', this.name = '', this.reason = ''});
  factory _AddToListSkipped.fromJson(Map<String, dynamic> json) => _$AddToListSkippedFromJson(json);

@override@JsonKey() final  String id;
@override@JsonKey() final  String name;
/// `not-selected`, `excluded`, `available`, `unsupported-unit` or
/// `zero-quantity`.
@override@JsonKey() final  String reason;

/// Create a copy of AddToListSkipped
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddToListSkippedCopyWith<_AddToListSkipped> get copyWith => __$AddToListSkippedCopyWithImpl<_AddToListSkipped>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AddToListSkippedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddToListSkipped&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,reason);
}

@override
String toString() {
    return 'AddToListSkipped(id: $id, name: $name, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$AddToListSkippedCopyWith<$Res> implements $AddToListSkippedCopyWith<$Res> {
  factory _$AddToListSkippedCopyWith(_AddToListSkipped value, $Res Function(_AddToListSkipped) _then) = __$AddToListSkippedCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String reason
});




}
/// @nodoc
class __$AddToListSkippedCopyWithImpl<$Res>
    implements _$AddToListSkippedCopyWith<$Res> {
  __$AddToListSkippedCopyWithImpl(this._self, this._then);

  final _AddToListSkipped _self;
  final $Res Function(_AddToListSkipped) _then;

/// Create a copy of AddToListSkipped
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? reason = null,}) {
  return _then(_AddToListSkipped(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AddToListResponse {

 List<ShoppingItemOut> get created; List<AddToListSkipped> get skipped;
/// Create a copy of AddToListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddToListResponseCopyWith<AddToListResponse> get copyWith => _$AddToListResponseCopyWithImpl<AddToListResponse>(this as AddToListResponse, _$identity);

  /// Serializes this AddToListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AddToListResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddToListResponse&&const DeepCollectionEquality().equals(other.created, _this.created)&&const DeepCollectionEquality().equals(other.skipped, _this.skipped));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AddToListResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.created),const DeepCollectionEquality().hash(_this.skipped));
}

@override
String toString() {
  final _this = this as AddToListResponse;
  return 'AddToListResponse(created: ${_this.created}, skipped: ${_this.skipped})';
}


}

/// @nodoc
abstract mixin class $AddToListResponseCopyWith<$Res>  {
  factory $AddToListResponseCopyWith(AddToListResponse value, $Res Function(AddToListResponse) _then) = _$AddToListResponseCopyWithImpl;
@useResult
$Res call({
 List<ShoppingItemOut> created, List<AddToListSkipped> skipped
});




}
/// @nodoc
class _$AddToListResponseCopyWithImpl<$Res>
    implements $AddToListResponseCopyWith<$Res> {
  _$AddToListResponseCopyWithImpl(this._self, this._then);

  final AddToListResponse _self;
  final $Res Function(AddToListResponse) _then;

/// Create a copy of AddToListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? created = null,Object? skipped = null,}) {
  return _then(AddToListResponse(
created: null == created ? _self.created : created // ignore: cast_nullable_to_non_nullable
as List<ShoppingItemOut>,skipped: null == skipped ? _self.skipped : skipped // ignore: cast_nullable_to_non_nullable
as List<AddToListSkipped>,
  ));
}

}


/// Adds pattern-matching-related methods to [AddToListResponse].
extension AddToListResponsePatterns on AddToListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddToListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddToListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddToListResponse value)  $default,){
final _that = this;
switch (_that) {
case _AddToListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddToListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _AddToListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ShoppingItemOut> created,  List<AddToListSkipped> skipped)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddToListResponse() when $default != null:
return $default(_that.created,_that.skipped);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ShoppingItemOut> created,  List<AddToListSkipped> skipped)  $default,) {final _that = this;
switch (_that) {
case _AddToListResponse():
return $default(_that.created,_that.skipped);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ShoppingItemOut> created,  List<AddToListSkipped> skipped)?  $default,) {final _that = this;
switch (_that) {
case _AddToListResponse() when $default != null:
return $default(_that.created,_that.skipped);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _AddToListResponse extends AddToListResponse {
  const _AddToListResponse({ List<ShoppingItemOut> created = const <ShoppingItemOut>[],  List<AddToListSkipped> skipped = const <AddToListSkipped>[]}): _created = created,_skipped = skipped,super._();
  factory _AddToListResponse.fromJson(Map<String, dynamic> json) => _$AddToListResponseFromJson(json);

 final  List<ShoppingItemOut> _created;
@override@JsonKey() List<ShoppingItemOut> get created {
  if (_created is EqualUnmodifiableListView) return _created;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_created);
}

 final  List<AddToListSkipped> _skipped;
@override@JsonKey() List<AddToListSkipped> get skipped {
  if (_skipped is EqualUnmodifiableListView) return _skipped;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_skipped);
}


/// Create a copy of AddToListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddToListResponseCopyWith<_AddToListResponse> get copyWith => __$AddToListResponseCopyWithImpl<_AddToListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AddToListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddToListResponse&&const DeepCollectionEquality().equals(other.created, _created)&&const DeepCollectionEquality().equals(other.skipped, _skipped));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_created),const DeepCollectionEquality().hash(_skipped));
}

@override
String toString() {
    return 'AddToListResponse(created: $created, skipped: $skipped)';
}


}

/// @nodoc
abstract mixin class _$AddToListResponseCopyWith<$Res> implements $AddToListResponseCopyWith<$Res> {
  factory _$AddToListResponseCopyWith(_AddToListResponse value, $Res Function(_AddToListResponse) _then) = __$AddToListResponseCopyWithImpl;
@override @useResult
$Res call({
 List<ShoppingItemOut> created, List<AddToListSkipped> skipped
});




}
/// @nodoc
class __$AddToListResponseCopyWithImpl<$Res>
    implements _$AddToListResponseCopyWith<$Res> {
  __$AddToListResponseCopyWithImpl(this._self, this._then);

  final _AddToListResponse _self;
  final $Res Function(_AddToListResponse) _then;

/// Create a copy of AddToListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? created = null,Object? skipped = null,}) {
  return _then(_AddToListResponse(
created: null == created ? _self._created : created // ignore: cast_nullable_to_non_nullable
as List<ShoppingItemOut>,skipped: null == skipped ? _self._skipped : skipped // ignore: cast_nullable_to_non_nullable
as List<AddToListSkipped>,
  ));
}


}


/// @nodoc
mixin _$ScrapedIngredient {

@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num get quantity; String get unit; String get name;
/// Create a copy of ScrapedIngredient
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScrapedIngredientCopyWith<ScrapedIngredient> get copyWith => _$ScrapedIngredientCopyWithImpl<ScrapedIngredient>(this as ScrapedIngredient, _$identity);

  /// Serializes this ScrapedIngredient to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ScrapedIngredient;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScrapedIngredient&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ScrapedIngredient;
  return Object.hash(runtimeType,_this.quantity,_this.unit,_this.name);
}

@override
String toString() {
  final _this = this as ScrapedIngredient;
  return 'ScrapedIngredient(quantity: ${_this.quantity}, unit: ${_this.unit}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $ScrapedIngredientCopyWith<$Res>  {
  factory $ScrapedIngredientCopyWith(ScrapedIngredient value, $Res Function(ScrapedIngredient) _then) = _$ScrapedIngredientCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity, String unit, String name
});




}
/// @nodoc
class _$ScrapedIngredientCopyWithImpl<$Res>
    implements $ScrapedIngredientCopyWith<$Res> {
  _$ScrapedIngredientCopyWithImpl(this._self, this._then);

  final ScrapedIngredient _self;
  final $Res Function(ScrapedIngredient) _then;

/// Create a copy of ScrapedIngredient
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? quantity = null,Object? unit = null,Object? name = null,}) {
  return _then(ScrapedIngredient(
quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ScrapedIngredient].
extension ScrapedIngredientPatterns on ScrapedIngredient {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScrapedIngredient value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScrapedIngredient() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScrapedIngredient value)  $default,){
final _that = this;
switch (_that) {
case _ScrapedIngredient():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScrapedIngredient value)?  $default,){
final _that = this;
switch (_that) {
case _ScrapedIngredient() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num quantity,  String unit,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScrapedIngredient() when $default != null:
return $default(_that.quantity,_that.unit,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num quantity,  String unit,  String name)  $default,) {final _that = this;
switch (_that) {
case _ScrapedIngredient():
return $default(_that.quantity,_that.unit,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num quantity,  String unit,  String name)?  $default,) {final _that = this;
switch (_that) {
case _ScrapedIngredient() when $default != null:
return $default(_that.quantity,_that.unit,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ScrapedIngredient implements ScrapedIngredient {
  const _ScrapedIngredient({@JsonKey(fromJson: _numFromJson, toJson: _numToJson) required this.quantity, required this.unit, required this.name});
  factory _ScrapedIngredient.fromJson(Map<String, dynamic> json) => _$ScrapedIngredientFromJson(json);

@override@JsonKey(fromJson: _numFromJson, toJson: _numToJson) final  num quantity;
@override final  String unit;
@override final  String name;

/// Create a copy of ScrapedIngredient
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScrapedIngredientCopyWith<_ScrapedIngredient> get copyWith => __$ScrapedIngredientCopyWithImpl<_ScrapedIngredient>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ScrapedIngredientToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScrapedIngredient&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,quantity,unit,name);
}

@override
String toString() {
    return 'ScrapedIngredient(quantity: $quantity, unit: $unit, name: $name)';
}


}

/// @nodoc
abstract mixin class _$ScrapedIngredientCopyWith<$Res> implements $ScrapedIngredientCopyWith<$Res> {
  factory _$ScrapedIngredientCopyWith(_ScrapedIngredient value, $Res Function(_ScrapedIngredient) _then) = __$ScrapedIngredientCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num quantity, String unit, String name
});




}
/// @nodoc
class __$ScrapedIngredientCopyWithImpl<$Res>
    implements _$ScrapedIngredientCopyWith<$Res> {
  __$ScrapedIngredientCopyWithImpl(this._self, this._then);

  final _ScrapedIngredient _self;
  final $Res Function(_ScrapedIngredient) _then;

/// Create a copy of ScrapedIngredient
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? quantity = null,Object? unit = null,Object? name = null,}) {
  return _then(_ScrapedIngredient(
quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ScrapedRecipeData {

 String get name; String? get description; int? get servings; int? get prepTime; int? get cookTime; String? get instructions; String? get categoryId; String? get notes; String? get cuisine; int? get calories; NutritionInfo? get nutrition; String? get sourceUrl; String? get sourceType; List<ScrapedIngredient>? get ingredients; List<String>? get steps;
/// Create a copy of ScrapedRecipeData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScrapedRecipeDataCopyWith<ScrapedRecipeData> get copyWith => _$ScrapedRecipeDataCopyWithImpl<ScrapedRecipeData>(this as ScrapedRecipeData, _$identity);

  /// Serializes this ScrapedRecipeData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ScrapedRecipeData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScrapedRecipeData&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.servings, _this.servings) || other.servings == _this.servings)&&(identical(other.prepTime, _this.prepTime) || other.prepTime == _this.prepTime)&&(identical(other.cookTime, _this.cookTime) || other.cookTime == _this.cookTime)&&(identical(other.instructions, _this.instructions) || other.instructions == _this.instructions)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.cuisine, _this.cuisine) || other.cuisine == _this.cuisine)&&(identical(other.calories, _this.calories) || other.calories == _this.calories)&&(identical(other.nutrition, _this.nutrition) || other.nutrition == _this.nutrition)&&(identical(other.sourceUrl, _this.sourceUrl) || other.sourceUrl == _this.sourceUrl)&&(identical(other.sourceType, _this.sourceType) || other.sourceType == _this.sourceType)&&const DeepCollectionEquality().equals(other.ingredients, _this.ingredients)&&const DeepCollectionEquality().equals(other.steps, _this.steps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ScrapedRecipeData;
  return Object.hash(runtimeType,_this.name,_this.description,_this.servings,_this.prepTime,_this.cookTime,_this.instructions,_this.categoryId,_this.notes,_this.cuisine,_this.calories,_this.nutrition,_this.sourceUrl,_this.sourceType,const DeepCollectionEquality().hash(_this.ingredients),const DeepCollectionEquality().hash(_this.steps));
}

@override
String toString() {
  final _this = this as ScrapedRecipeData;
  return 'ScrapedRecipeData(name: ${_this.name}, description: ${_this.description}, servings: ${_this.servings}, prepTime: ${_this.prepTime}, cookTime: ${_this.cookTime}, instructions: ${_this.instructions}, categoryId: ${_this.categoryId}, notes: ${_this.notes}, cuisine: ${_this.cuisine}, calories: ${_this.calories}, nutrition: ${_this.nutrition}, sourceUrl: ${_this.sourceUrl}, sourceType: ${_this.sourceType}, ingredients: ${_this.ingredients}, steps: ${_this.steps})';
}


}

/// @nodoc
abstract mixin class $ScrapedRecipeDataCopyWith<$Res>  {
  factory $ScrapedRecipeDataCopyWith(ScrapedRecipeData value, $Res Function(ScrapedRecipeData) _then) = _$ScrapedRecipeDataCopyWithImpl;
@useResult
$Res call({
 String name, String? description, int? servings, int? prepTime, int? cookTime, String? instructions, String? categoryId, String? notes, String? cuisine, int? calories, NutritionInfo? nutrition, String? sourceUrl, String? sourceType, List<ScrapedIngredient>? ingredients, List<String>? steps
});


$NutritionInfoCopyWith<$Res>? get nutrition;

}
/// @nodoc
class _$ScrapedRecipeDataCopyWithImpl<$Res>
    implements $ScrapedRecipeDataCopyWith<$Res> {
  _$ScrapedRecipeDataCopyWithImpl(this._self, this._then);

  final ScrapedRecipeData _self;
  final $Res Function(ScrapedRecipeData) _then;

/// Create a copy of ScrapedRecipeData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = freezed,Object? servings = freezed,Object? prepTime = freezed,Object? cookTime = freezed,Object? instructions = freezed,Object? categoryId = freezed,Object? notes = freezed,Object? cuisine = freezed,Object? calories = freezed,Object? nutrition = freezed,Object? sourceUrl = freezed,Object? sourceType = freezed,Object? ingredients = freezed,Object? steps = freezed,}) {
  return _then(ScrapedRecipeData(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,servings: freezed == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int?,prepTime: freezed == prepTime ? _self.prepTime : prepTime // ignore: cast_nullable_to_non_nullable
as int?,cookTime: freezed == cookTime ? _self.cookTime : cookTime // ignore: cast_nullable_to_non_nullable
as int?,instructions: freezed == instructions ? _self.instructions : instructions // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,cuisine: freezed == cuisine ? _self.cuisine : cuisine // ignore: cast_nullable_to_non_nullable
as String?,calories: freezed == calories ? _self.calories : calories // ignore: cast_nullable_to_non_nullable
as int?,nutrition: freezed == nutrition ? _self.nutrition : nutrition // ignore: cast_nullable_to_non_nullable
as NutritionInfo?,sourceUrl: freezed == sourceUrl ? _self.sourceUrl : sourceUrl // ignore: cast_nullable_to_non_nullable
as String?,sourceType: freezed == sourceType ? _self.sourceType : sourceType // ignore: cast_nullable_to_non_nullable
as String?,ingredients: freezed == ingredients ? _self.ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<ScrapedIngredient>?,steps: freezed == steps ? _self.steps : steps // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}
/// Create a copy of ScrapedRecipeData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NutritionInfoCopyWith<$Res>? get nutrition {
    if (_self.nutrition == null) {
    return null;
  }

  return $NutritionInfoCopyWith<$Res>(_self.nutrition!, (value) {
    return _then(_self.copyWith(nutrition: value));
  });
}
}


/// Adds pattern-matching-related methods to [ScrapedRecipeData].
extension ScrapedRecipeDataPatterns on ScrapedRecipeData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScrapedRecipeData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScrapedRecipeData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScrapedRecipeData value)  $default,){
final _that = this;
switch (_that) {
case _ScrapedRecipeData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScrapedRecipeData value)?  $default,){
final _that = this;
switch (_that) {
case _ScrapedRecipeData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String? description,  int? servings,  int? prepTime,  int? cookTime,  String? instructions,  String? categoryId,  String? notes,  String? cuisine,  int? calories,  NutritionInfo? nutrition,  String? sourceUrl,  String? sourceType,  List<ScrapedIngredient>? ingredients,  List<String>? steps)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScrapedRecipeData() when $default != null:
return $default(_that.name,_that.description,_that.servings,_that.prepTime,_that.cookTime,_that.instructions,_that.categoryId,_that.notes,_that.cuisine,_that.calories,_that.nutrition,_that.sourceUrl,_that.sourceType,_that.ingredients,_that.steps);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String? description,  int? servings,  int? prepTime,  int? cookTime,  String? instructions,  String? categoryId,  String? notes,  String? cuisine,  int? calories,  NutritionInfo? nutrition,  String? sourceUrl,  String? sourceType,  List<ScrapedIngredient>? ingredients,  List<String>? steps)  $default,) {final _that = this;
switch (_that) {
case _ScrapedRecipeData():
return $default(_that.name,_that.description,_that.servings,_that.prepTime,_that.cookTime,_that.instructions,_that.categoryId,_that.notes,_that.cuisine,_that.calories,_that.nutrition,_that.sourceUrl,_that.sourceType,_that.ingredients,_that.steps);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String? description,  int? servings,  int? prepTime,  int? cookTime,  String? instructions,  String? categoryId,  String? notes,  String? cuisine,  int? calories,  NutritionInfo? nutrition,  String? sourceUrl,  String? sourceType,  List<ScrapedIngredient>? ingredients,  List<String>? steps)?  $default,) {final _that = this;
switch (_that) {
case _ScrapedRecipeData() when $default != null:
return $default(_that.name,_that.description,_that.servings,_that.prepTime,_that.cookTime,_that.instructions,_that.categoryId,_that.notes,_that.cuisine,_that.calories,_that.nutrition,_that.sourceUrl,_that.sourceType,_that.ingredients,_that.steps);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ScrapedRecipeData implements ScrapedRecipeData {
  const _ScrapedRecipeData({required this.name, this.description, this.servings, this.prepTime, this.cookTime, this.instructions, this.categoryId, this.notes, this.cuisine, this.calories, this.nutrition, this.sourceUrl, this.sourceType,  List<ScrapedIngredient>? ingredients,  List<String>? steps}): _ingredients = ingredients,_steps = steps;
  factory _ScrapedRecipeData.fromJson(Map<String, dynamic> json) => _$ScrapedRecipeDataFromJson(json);

@override final  String name;
@override final  String? description;
@override final  int? servings;
@override final  int? prepTime;
@override final  int? cookTime;
@override final  String? instructions;
@override final  String? categoryId;
@override final  String? notes;
@override final  String? cuisine;
@override final  int? calories;
@override final  NutritionInfo? nutrition;
@override final  String? sourceUrl;
@override final  String? sourceType;
 final  List<ScrapedIngredient>? _ingredients;
@override List<ScrapedIngredient>? get ingredients {
  final value = _ingredients;
  if (value == null) return null;
  if (_ingredients is EqualUnmodifiableListView) return _ingredients;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _steps;
@override List<String>? get steps {
  final value = _steps;
  if (value == null) return null;
  if (_steps is EqualUnmodifiableListView) return _steps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of ScrapedRecipeData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScrapedRecipeDataCopyWith<_ScrapedRecipeData> get copyWith => __$ScrapedRecipeDataCopyWithImpl<_ScrapedRecipeData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ScrapedRecipeDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScrapedRecipeData&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.servings, servings) || other.servings == servings)&&(identical(other.prepTime, prepTime) || other.prepTime == prepTime)&&(identical(other.cookTime, cookTime) || other.cookTime == cookTime)&&(identical(other.instructions, instructions) || other.instructions == instructions)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.cuisine, cuisine) || other.cuisine == cuisine)&&(identical(other.calories, calories) || other.calories == calories)&&(identical(other.nutrition, nutrition) || other.nutrition == nutrition)&&(identical(other.sourceUrl, sourceUrl) || other.sourceUrl == sourceUrl)&&(identical(other.sourceType, sourceType) || other.sourceType == sourceType)&&const DeepCollectionEquality().equals(other.ingredients, _ingredients)&&const DeepCollectionEquality().equals(other.steps, _steps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,description,servings,prepTime,cookTime,instructions,categoryId,notes,cuisine,calories,nutrition,sourceUrl,sourceType,const DeepCollectionEquality().hash(_ingredients),const DeepCollectionEquality().hash(_steps));
}

@override
String toString() {
    return 'ScrapedRecipeData(name: $name, description: $description, servings: $servings, prepTime: $prepTime, cookTime: $cookTime, instructions: $instructions, categoryId: $categoryId, notes: $notes, cuisine: $cuisine, calories: $calories, nutrition: $nutrition, sourceUrl: $sourceUrl, sourceType: $sourceType, ingredients: $ingredients, steps: $steps)';
}


}

/// @nodoc
abstract mixin class _$ScrapedRecipeDataCopyWith<$Res> implements $ScrapedRecipeDataCopyWith<$Res> {
  factory _$ScrapedRecipeDataCopyWith(_ScrapedRecipeData value, $Res Function(_ScrapedRecipeData) _then) = __$ScrapedRecipeDataCopyWithImpl;
@override @useResult
$Res call({
 String name, String? description, int? servings, int? prepTime, int? cookTime, String? instructions, String? categoryId, String? notes, String? cuisine, int? calories, NutritionInfo? nutrition, String? sourceUrl, String? sourceType, List<ScrapedIngredient>? ingredients, List<String>? steps
});


@override $NutritionInfoCopyWith<$Res>? get nutrition;

}
/// @nodoc
class __$ScrapedRecipeDataCopyWithImpl<$Res>
    implements _$ScrapedRecipeDataCopyWith<$Res> {
  __$ScrapedRecipeDataCopyWithImpl(this._self, this._then);

  final _ScrapedRecipeData _self;
  final $Res Function(_ScrapedRecipeData) _then;

/// Create a copy of ScrapedRecipeData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = freezed,Object? servings = freezed,Object? prepTime = freezed,Object? cookTime = freezed,Object? instructions = freezed,Object? categoryId = freezed,Object? notes = freezed,Object? cuisine = freezed,Object? calories = freezed,Object? nutrition = freezed,Object? sourceUrl = freezed,Object? sourceType = freezed,Object? ingredients = freezed,Object? steps = freezed,}) {
  return _then(_ScrapedRecipeData(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,servings: freezed == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int?,prepTime: freezed == prepTime ? _self.prepTime : prepTime // ignore: cast_nullable_to_non_nullable
as int?,cookTime: freezed == cookTime ? _self.cookTime : cookTime // ignore: cast_nullable_to_non_nullable
as int?,instructions: freezed == instructions ? _self.instructions : instructions // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,cuisine: freezed == cuisine ? _self.cuisine : cuisine // ignore: cast_nullable_to_non_nullable
as String?,calories: freezed == calories ? _self.calories : calories // ignore: cast_nullable_to_non_nullable
as int?,nutrition: freezed == nutrition ? _self.nutrition : nutrition // ignore: cast_nullable_to_non_nullable
as NutritionInfo?,sourceUrl: freezed == sourceUrl ? _self.sourceUrl : sourceUrl // ignore: cast_nullable_to_non_nullable
as String?,sourceType: freezed == sourceType ? _self.sourceType : sourceType // ignore: cast_nullable_to_non_nullable
as String?,ingredients: freezed == ingredients ? _self._ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<ScrapedIngredient>?,steps: freezed == steps ? _self._steps : steps // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

/// Create a copy of ScrapedRecipeData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NutritionInfoCopyWith<$Res>? get nutrition {
    if (_self.nutrition == null) {
    return null;
  }

  return $NutritionInfoCopyWith<$Res>(_self.nutrition!, (value) {
    return _then(_self.copyWith(nutrition: value));
  });
}
}


/// @nodoc
mixin _$RecipeImportRequest {

 String get sourceType; String? get sourceName; String? get sourceUrl; String? get imageUrl; RecipeCreate get recipe; List<RecipeIngredientCreate>? get ingredients; List<String>? get steps; List<String>? get tags;
/// Create a copy of RecipeImportRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipeImportRequestCopyWith<RecipeImportRequest> get copyWith => _$RecipeImportRequestCopyWithImpl<RecipeImportRequest>(this as RecipeImportRequest, _$identity);

  /// Serializes this RecipeImportRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecipeImportRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipeImportRequest&&(identical(other.sourceType, _this.sourceType) || other.sourceType == _this.sourceType)&&(identical(other.sourceName, _this.sourceName) || other.sourceName == _this.sourceName)&&(identical(other.sourceUrl, _this.sourceUrl) || other.sourceUrl == _this.sourceUrl)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.recipe, _this.recipe) || other.recipe == _this.recipe)&&const DeepCollectionEquality().equals(other.ingredients, _this.ingredients)&&const DeepCollectionEquality().equals(other.steps, _this.steps)&&const DeepCollectionEquality().equals(other.tags, _this.tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecipeImportRequest;
  return Object.hash(runtimeType,_this.sourceType,_this.sourceName,_this.sourceUrl,_this.imageUrl,_this.recipe,const DeepCollectionEquality().hash(_this.ingredients),const DeepCollectionEquality().hash(_this.steps),const DeepCollectionEquality().hash(_this.tags));
}

@override
String toString() {
  final _this = this as RecipeImportRequest;
  return 'RecipeImportRequest(sourceType: ${_this.sourceType}, sourceName: ${_this.sourceName}, sourceUrl: ${_this.sourceUrl}, imageUrl: ${_this.imageUrl}, recipe: ${_this.recipe}, ingredients: ${_this.ingredients}, steps: ${_this.steps}, tags: ${_this.tags})';
}


}

/// @nodoc
abstract mixin class $RecipeImportRequestCopyWith<$Res>  {
  factory $RecipeImportRequestCopyWith(RecipeImportRequest value, $Res Function(RecipeImportRequest) _then) = _$RecipeImportRequestCopyWithImpl;
@useResult
$Res call({
 String sourceType, String? sourceName, String? sourceUrl, String? imageUrl, RecipeCreate recipe, List<RecipeIngredientCreate>? ingredients, List<String>? steps, List<String>? tags
});


$RecipeCreateCopyWith<$Res> get recipe;

}
/// @nodoc
class _$RecipeImportRequestCopyWithImpl<$Res>
    implements $RecipeImportRequestCopyWith<$Res> {
  _$RecipeImportRequestCopyWithImpl(this._self, this._then);

  final RecipeImportRequest _self;
  final $Res Function(RecipeImportRequest) _then;

/// Create a copy of RecipeImportRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sourceType = null,Object? sourceName = freezed,Object? sourceUrl = freezed,Object? imageUrl = freezed,Object? recipe = null,Object? ingredients = freezed,Object? steps = freezed,Object? tags = freezed,}) {
  return _then(RecipeImportRequest(
sourceType: null == sourceType ? _self.sourceType : sourceType // ignore: cast_nullable_to_non_nullable
as String,sourceName: freezed == sourceName ? _self.sourceName : sourceName // ignore: cast_nullable_to_non_nullable
as String?,sourceUrl: freezed == sourceUrl ? _self.sourceUrl : sourceUrl // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,recipe: null == recipe ? _self.recipe : recipe // ignore: cast_nullable_to_non_nullable
as RecipeCreate,ingredients: freezed == ingredients ? _self.ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<RecipeIngredientCreate>?,steps: freezed == steps ? _self.steps : steps // ignore: cast_nullable_to_non_nullable
as List<String>?,tags: freezed == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}
/// Create a copy of RecipeImportRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecipeCreateCopyWith<$Res> get recipe {
  
  return $RecipeCreateCopyWith<$Res>(_self.recipe, (value) {
    return _then(_self.copyWith(recipe: value));
  });
}
}


/// Adds pattern-matching-related methods to [RecipeImportRequest].
extension RecipeImportRequestPatterns on RecipeImportRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecipeImportRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecipeImportRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecipeImportRequest value)  $default,){
final _that = this;
switch (_that) {
case _RecipeImportRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecipeImportRequest value)?  $default,){
final _that = this;
switch (_that) {
case _RecipeImportRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sourceType,  String? sourceName,  String? sourceUrl,  String? imageUrl,  RecipeCreate recipe,  List<RecipeIngredientCreate>? ingredients,  List<String>? steps,  List<String>? tags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecipeImportRequest() when $default != null:
return $default(_that.sourceType,_that.sourceName,_that.sourceUrl,_that.imageUrl,_that.recipe,_that.ingredients,_that.steps,_that.tags);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sourceType,  String? sourceName,  String? sourceUrl,  String? imageUrl,  RecipeCreate recipe,  List<RecipeIngredientCreate>? ingredients,  List<String>? steps,  List<String>? tags)  $default,) {final _that = this;
switch (_that) {
case _RecipeImportRequest():
return $default(_that.sourceType,_that.sourceName,_that.sourceUrl,_that.imageUrl,_that.recipe,_that.ingredients,_that.steps,_that.tags);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sourceType,  String? sourceName,  String? sourceUrl,  String? imageUrl,  RecipeCreate recipe,  List<RecipeIngredientCreate>? ingredients,  List<String>? steps,  List<String>? tags)?  $default,) {final _that = this;
switch (_that) {
case _RecipeImportRequest() when $default != null:
return $default(_that.sourceType,_that.sourceName,_that.sourceUrl,_that.imageUrl,_that.recipe,_that.ingredients,_that.steps,_that.tags);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _RecipeImportRequest implements RecipeImportRequest {
  const _RecipeImportRequest({required this.sourceType, this.sourceName, this.sourceUrl, this.imageUrl, required this.recipe,  List<RecipeIngredientCreate>? ingredients,  List<String>? steps,  List<String>? tags}): _ingredients = ingredients,_steps = steps,_tags = tags;
  factory _RecipeImportRequest.fromJson(Map<String, dynamic> json) => _$RecipeImportRequestFromJson(json);

@override final  String sourceType;
@override final  String? sourceName;
@override final  String? sourceUrl;
@override final  String? imageUrl;
@override final  RecipeCreate recipe;
 final  List<RecipeIngredientCreate>? _ingredients;
@override List<RecipeIngredientCreate>? get ingredients {
  final value = _ingredients;
  if (value == null) return null;
  if (_ingredients is EqualUnmodifiableListView) return _ingredients;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _steps;
@override List<String>? get steps {
  final value = _steps;
  if (value == null) return null;
  if (_steps is EqualUnmodifiableListView) return _steps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _tags;
@override List<String>? get tags {
  final value = _tags;
  if (value == null) return null;
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of RecipeImportRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecipeImportRequestCopyWith<_RecipeImportRequest> get copyWith => __$RecipeImportRequestCopyWithImpl<_RecipeImportRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecipeImportRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecipeImportRequest&&(identical(other.sourceType, sourceType) || other.sourceType == sourceType)&&(identical(other.sourceName, sourceName) || other.sourceName == sourceName)&&(identical(other.sourceUrl, sourceUrl) || other.sourceUrl == sourceUrl)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.recipe, recipe) || other.recipe == recipe)&&const DeepCollectionEquality().equals(other.ingredients, _ingredients)&&const DeepCollectionEquality().equals(other.steps, _steps)&&const DeepCollectionEquality().equals(other.tags, _tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,sourceType,sourceName,sourceUrl,imageUrl,recipe,const DeepCollectionEquality().hash(_ingredients),const DeepCollectionEquality().hash(_steps),const DeepCollectionEquality().hash(_tags));
}

@override
String toString() {
    return 'RecipeImportRequest(sourceType: $sourceType, sourceName: $sourceName, sourceUrl: $sourceUrl, imageUrl: $imageUrl, recipe: $recipe, ingredients: $ingredients, steps: $steps, tags: $tags)';
}


}

/// @nodoc
abstract mixin class _$RecipeImportRequestCopyWith<$Res> implements $RecipeImportRequestCopyWith<$Res> {
  factory _$RecipeImportRequestCopyWith(_RecipeImportRequest value, $Res Function(_RecipeImportRequest) _then) = __$RecipeImportRequestCopyWithImpl;
@override @useResult
$Res call({
 String sourceType, String? sourceName, String? sourceUrl, String? imageUrl, RecipeCreate recipe, List<RecipeIngredientCreate>? ingredients, List<String>? steps, List<String>? tags
});


@override $RecipeCreateCopyWith<$Res> get recipe;

}
/// @nodoc
class __$RecipeImportRequestCopyWithImpl<$Res>
    implements _$RecipeImportRequestCopyWith<$Res> {
  __$RecipeImportRequestCopyWithImpl(this._self, this._then);

  final _RecipeImportRequest _self;
  final $Res Function(_RecipeImportRequest) _then;

/// Create a copy of RecipeImportRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sourceType = null,Object? sourceName = freezed,Object? sourceUrl = freezed,Object? imageUrl = freezed,Object? recipe = null,Object? ingredients = freezed,Object? steps = freezed,Object? tags = freezed,}) {
  return _then(_RecipeImportRequest(
sourceType: null == sourceType ? _self.sourceType : sourceType // ignore: cast_nullable_to_non_nullable
as String,sourceName: freezed == sourceName ? _self.sourceName : sourceName // ignore: cast_nullable_to_non_nullable
as String?,sourceUrl: freezed == sourceUrl ? _self.sourceUrl : sourceUrl // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,recipe: null == recipe ? _self.recipe : recipe // ignore: cast_nullable_to_non_nullable
as RecipeCreate,ingredients: freezed == ingredients ? _self._ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<RecipeIngredientCreate>?,steps: freezed == steps ? _self._steps : steps // ignore: cast_nullable_to_non_nullable
as List<String>?,tags: freezed == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

/// Create a copy of RecipeImportRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecipeCreateCopyWith<$Res> get recipe {
  
  return $RecipeCreateCopyWith<$Res>(_self.recipe, (value) {
    return _then(_self.copyWith(recipe: value));
  });
}
}


/// @nodoc
mixin _$RecipeScrapeResponse {

 ScrapedRecipeData get recipe; String get imageUrl; bool get partial; List<String>? get tags;
/// Create a copy of RecipeScrapeResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipeScrapeResponseCopyWith<RecipeScrapeResponse> get copyWith => _$RecipeScrapeResponseCopyWithImpl<RecipeScrapeResponse>(this as RecipeScrapeResponse, _$identity);

  /// Serializes this RecipeScrapeResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecipeScrapeResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipeScrapeResponse&&(identical(other.recipe, _this.recipe) || other.recipe == _this.recipe)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.partial, _this.partial) || other.partial == _this.partial)&&const DeepCollectionEquality().equals(other.tags, _this.tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecipeScrapeResponse;
  return Object.hash(runtimeType,_this.recipe,_this.imageUrl,_this.partial,const DeepCollectionEquality().hash(_this.tags));
}

@override
String toString() {
  final _this = this as RecipeScrapeResponse;
  return 'RecipeScrapeResponse(recipe: ${_this.recipe}, imageUrl: ${_this.imageUrl}, partial: ${_this.partial}, tags: ${_this.tags})';
}


}

/// @nodoc
abstract mixin class $RecipeScrapeResponseCopyWith<$Res>  {
  factory $RecipeScrapeResponseCopyWith(RecipeScrapeResponse value, $Res Function(RecipeScrapeResponse) _then) = _$RecipeScrapeResponseCopyWithImpl;
@useResult
$Res call({
 ScrapedRecipeData recipe, String imageUrl, bool partial, List<String>? tags
});


$ScrapedRecipeDataCopyWith<$Res> get recipe;

}
/// @nodoc
class _$RecipeScrapeResponseCopyWithImpl<$Res>
    implements $RecipeScrapeResponseCopyWith<$Res> {
  _$RecipeScrapeResponseCopyWithImpl(this._self, this._then);

  final RecipeScrapeResponse _self;
  final $Res Function(RecipeScrapeResponse) _then;

/// Create a copy of RecipeScrapeResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? recipe = null,Object? imageUrl = null,Object? partial = null,Object? tags = freezed,}) {
  return _then(RecipeScrapeResponse(
recipe: null == recipe ? _self.recipe : recipe // ignore: cast_nullable_to_non_nullable
as ScrapedRecipeData,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,partial: null == partial ? _self.partial : partial // ignore: cast_nullable_to_non_nullable
as bool,tags: freezed == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}
/// Create a copy of RecipeScrapeResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScrapedRecipeDataCopyWith<$Res> get recipe {
  
  return $ScrapedRecipeDataCopyWith<$Res>(_self.recipe, (value) {
    return _then(_self.copyWith(recipe: value));
  });
}
}


/// Adds pattern-matching-related methods to [RecipeScrapeResponse].
extension RecipeScrapeResponsePatterns on RecipeScrapeResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecipeScrapeResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecipeScrapeResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecipeScrapeResponse value)  $default,){
final _that = this;
switch (_that) {
case _RecipeScrapeResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecipeScrapeResponse value)?  $default,){
final _that = this;
switch (_that) {
case _RecipeScrapeResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ScrapedRecipeData recipe,  String imageUrl,  bool partial,  List<String>? tags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecipeScrapeResponse() when $default != null:
return $default(_that.recipe,_that.imageUrl,_that.partial,_that.tags);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ScrapedRecipeData recipe,  String imageUrl,  bool partial,  List<String>? tags)  $default,) {final _that = this;
switch (_that) {
case _RecipeScrapeResponse():
return $default(_that.recipe,_that.imageUrl,_that.partial,_that.tags);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ScrapedRecipeData recipe,  String imageUrl,  bool partial,  List<String>? tags)?  $default,) {final _that = this;
switch (_that) {
case _RecipeScrapeResponse() when $default != null:
return $default(_that.recipe,_that.imageUrl,_that.partial,_that.tags);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _RecipeScrapeResponse implements RecipeScrapeResponse {
  const _RecipeScrapeResponse({required this.recipe, required this.imageUrl, required this.partial,  List<String>? tags}): _tags = tags;
  factory _RecipeScrapeResponse.fromJson(Map<String, dynamic> json) => _$RecipeScrapeResponseFromJson(json);

@override final  ScrapedRecipeData recipe;
@override final  String imageUrl;
@override final  bool partial;
 final  List<String>? _tags;
@override List<String>? get tags {
  final value = _tags;
  if (value == null) return null;
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of RecipeScrapeResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecipeScrapeResponseCopyWith<_RecipeScrapeResponse> get copyWith => __$RecipeScrapeResponseCopyWithImpl<_RecipeScrapeResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecipeScrapeResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecipeScrapeResponse&&(identical(other.recipe, recipe) || other.recipe == recipe)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.partial, partial) || other.partial == partial)&&const DeepCollectionEquality().equals(other.tags, _tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,recipe,imageUrl,partial,const DeepCollectionEquality().hash(_tags));
}

@override
String toString() {
    return 'RecipeScrapeResponse(recipe: $recipe, imageUrl: $imageUrl, partial: $partial, tags: $tags)';
}


}

/// @nodoc
abstract mixin class _$RecipeScrapeResponseCopyWith<$Res> implements $RecipeScrapeResponseCopyWith<$Res> {
  factory _$RecipeScrapeResponseCopyWith(_RecipeScrapeResponse value, $Res Function(_RecipeScrapeResponse) _then) = __$RecipeScrapeResponseCopyWithImpl;
@override @useResult
$Res call({
 ScrapedRecipeData recipe, String imageUrl, bool partial, List<String>? tags
});


@override $ScrapedRecipeDataCopyWith<$Res> get recipe;

}
/// @nodoc
class __$RecipeScrapeResponseCopyWithImpl<$Res>
    implements _$RecipeScrapeResponseCopyWith<$Res> {
  __$RecipeScrapeResponseCopyWithImpl(this._self, this._then);

  final _RecipeScrapeResponse _self;
  final $Res Function(_RecipeScrapeResponse) _then;

/// Create a copy of RecipeScrapeResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? recipe = null,Object? imageUrl = null,Object? partial = null,Object? tags = freezed,}) {
  return _then(_RecipeScrapeResponse(
recipe: null == recipe ? _self.recipe : recipe // ignore: cast_nullable_to_non_nullable
as ScrapedRecipeData,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,partial: null == partial ? _self.partial : partial // ignore: cast_nullable_to_non_nullable
as bool,tags: freezed == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

/// Create a copy of RecipeScrapeResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScrapedRecipeDataCopyWith<$Res> get recipe {
  
  return $ScrapedRecipeDataCopyWith<$Res>(_self.recipe, (value) {
    return _then(_self.copyWith(recipe: value));
  });
}
}


/// @nodoc
mixin _$MealPlanCreate {

 String get recipeId; String get plannedDate;@JsonKey(fromJson: MealSlot.fromJson, toJson: _mealSlotToJson) MealSlot get mealSlot; String? get notes;/// Overrides the recipe's servings for this entry (`null` = default).
 int? get servings;
/// Create a copy of MealPlanCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MealPlanCreateCopyWith<MealPlanCreate> get copyWith => _$MealPlanCreateCopyWithImpl<MealPlanCreate>(this as MealPlanCreate, _$identity);

  /// Serializes this MealPlanCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MealPlanCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MealPlanCreate&&(identical(other.recipeId, _this.recipeId) || other.recipeId == _this.recipeId)&&(identical(other.plannedDate, _this.plannedDate) || other.plannedDate == _this.plannedDate)&&(identical(other.mealSlot, _this.mealSlot) || other.mealSlot == _this.mealSlot)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.servings, _this.servings) || other.servings == _this.servings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MealPlanCreate;
  return Object.hash(runtimeType,_this.recipeId,_this.plannedDate,_this.mealSlot,_this.notes,_this.servings);
}

@override
String toString() {
  final _this = this as MealPlanCreate;
  return 'MealPlanCreate(recipeId: ${_this.recipeId}, plannedDate: ${_this.plannedDate}, mealSlot: ${_this.mealSlot}, notes: ${_this.notes}, servings: ${_this.servings})';
}


}

/// @nodoc
abstract mixin class $MealPlanCreateCopyWith<$Res>  {
  factory $MealPlanCreateCopyWith(MealPlanCreate value, $Res Function(MealPlanCreate) _then) = _$MealPlanCreateCopyWithImpl;
@useResult
$Res call({
 String recipeId, String plannedDate,@JsonKey(fromJson: MealSlot.fromJson, toJson: _mealSlotToJson) MealSlot mealSlot, String? notes, int? servings
});




}
/// @nodoc
class _$MealPlanCreateCopyWithImpl<$Res>
    implements $MealPlanCreateCopyWith<$Res> {
  _$MealPlanCreateCopyWithImpl(this._self, this._then);

  final MealPlanCreate _self;
  final $Res Function(MealPlanCreate) _then;

/// Create a copy of MealPlanCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? recipeId = null,Object? plannedDate = null,Object? mealSlot = null,Object? notes = freezed,Object? servings = freezed,}) {
  return _then(MealPlanCreate(
recipeId: null == recipeId ? _self.recipeId : recipeId // ignore: cast_nullable_to_non_nullable
as String,plannedDate: null == plannedDate ? _self.plannedDate : plannedDate // ignore: cast_nullable_to_non_nullable
as String,mealSlot: null == mealSlot ? _self.mealSlot : mealSlot // ignore: cast_nullable_to_non_nullable
as MealSlot,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,servings: freezed == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [MealPlanCreate].
extension MealPlanCreatePatterns on MealPlanCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MealPlanCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MealPlanCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MealPlanCreate value)  $default,){
final _that = this;
switch (_that) {
case _MealPlanCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MealPlanCreate value)?  $default,){
final _that = this;
switch (_that) {
case _MealPlanCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String recipeId,  String plannedDate, @JsonKey(fromJson: MealSlot.fromJson, toJson: _mealSlotToJson)  MealSlot mealSlot,  String? notes,  int? servings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MealPlanCreate() when $default != null:
return $default(_that.recipeId,_that.plannedDate,_that.mealSlot,_that.notes,_that.servings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String recipeId,  String plannedDate, @JsonKey(fromJson: MealSlot.fromJson, toJson: _mealSlotToJson)  MealSlot mealSlot,  String? notes,  int? servings)  $default,) {final _that = this;
switch (_that) {
case _MealPlanCreate():
return $default(_that.recipeId,_that.plannedDate,_that.mealSlot,_that.notes,_that.servings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String recipeId,  String plannedDate, @JsonKey(fromJson: MealSlot.fromJson, toJson: _mealSlotToJson)  MealSlot mealSlot,  String? notes,  int? servings)?  $default,) {final _that = this;
switch (_that) {
case _MealPlanCreate() when $default != null:
return $default(_that.recipeId,_that.plannedDate,_that.mealSlot,_that.notes,_that.servings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MealPlanCreate implements MealPlanCreate {
  const _MealPlanCreate({required this.recipeId, required this.plannedDate, @JsonKey(fromJson: MealSlot.fromJson, toJson: _mealSlotToJson) required this.mealSlot, this.notes, this.servings});
  factory _MealPlanCreate.fromJson(Map<String, dynamic> json) => _$MealPlanCreateFromJson(json);

@override final  String recipeId;
@override final  String plannedDate;
@override@JsonKey(fromJson: MealSlot.fromJson, toJson: _mealSlotToJson) final  MealSlot mealSlot;
@override final  String? notes;
/// Overrides the recipe's servings for this entry (`null` = default).
@override final  int? servings;

/// Create a copy of MealPlanCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MealPlanCreateCopyWith<_MealPlanCreate> get copyWith => __$MealPlanCreateCopyWithImpl<_MealPlanCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MealPlanCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MealPlanCreate&&(identical(other.recipeId, recipeId) || other.recipeId == recipeId)&&(identical(other.plannedDate, plannedDate) || other.plannedDate == plannedDate)&&(identical(other.mealSlot, mealSlot) || other.mealSlot == mealSlot)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.servings, servings) || other.servings == servings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,recipeId,plannedDate,mealSlot,notes,servings);
}

@override
String toString() {
    return 'MealPlanCreate(recipeId: $recipeId, plannedDate: $plannedDate, mealSlot: $mealSlot, notes: $notes, servings: $servings)';
}


}

/// @nodoc
abstract mixin class _$MealPlanCreateCopyWith<$Res> implements $MealPlanCreateCopyWith<$Res> {
  factory _$MealPlanCreateCopyWith(_MealPlanCreate value, $Res Function(_MealPlanCreate) _then) = __$MealPlanCreateCopyWithImpl;
@override @useResult
$Res call({
 String recipeId, String plannedDate,@JsonKey(fromJson: MealSlot.fromJson, toJson: _mealSlotToJson) MealSlot mealSlot, String? notes, int? servings
});




}
/// @nodoc
class __$MealPlanCreateCopyWithImpl<$Res>
    implements _$MealPlanCreateCopyWith<$Res> {
  __$MealPlanCreateCopyWithImpl(this._self, this._then);

  final _MealPlanCreate _self;
  final $Res Function(_MealPlanCreate) _then;

/// Create a copy of MealPlanCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? recipeId = null,Object? plannedDate = null,Object? mealSlot = null,Object? notes = freezed,Object? servings = freezed,}) {
  return _then(_MealPlanCreate(
recipeId: null == recipeId ? _self.recipeId : recipeId // ignore: cast_nullable_to_non_nullable
as String,plannedDate: null == plannedDate ? _self.plannedDate : plannedDate // ignore: cast_nullable_to_non_nullable
as String,mealSlot: null == mealSlot ? _self.mealSlot : mealSlot // ignore: cast_nullable_to_non_nullable
as MealSlot,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,servings: freezed == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$MealPlanUpdate {

 String get plannedDate;@JsonKey(fromJson: MealSlot.fromJson, toJson: _mealSlotToJson) MealSlot get mealSlot; String? get notes; int? get servings;
/// Create a copy of MealPlanUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MealPlanUpdateCopyWith<MealPlanUpdate> get copyWith => _$MealPlanUpdateCopyWithImpl<MealPlanUpdate>(this as MealPlanUpdate, _$identity);

  /// Serializes this MealPlanUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MealPlanUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MealPlanUpdate&&(identical(other.plannedDate, _this.plannedDate) || other.plannedDate == _this.plannedDate)&&(identical(other.mealSlot, _this.mealSlot) || other.mealSlot == _this.mealSlot)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.servings, _this.servings) || other.servings == _this.servings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MealPlanUpdate;
  return Object.hash(runtimeType,_this.plannedDate,_this.mealSlot,_this.notes,_this.servings);
}

@override
String toString() {
  final _this = this as MealPlanUpdate;
  return 'MealPlanUpdate(plannedDate: ${_this.plannedDate}, mealSlot: ${_this.mealSlot}, notes: ${_this.notes}, servings: ${_this.servings})';
}


}

/// @nodoc
abstract mixin class $MealPlanUpdateCopyWith<$Res>  {
  factory $MealPlanUpdateCopyWith(MealPlanUpdate value, $Res Function(MealPlanUpdate) _then) = _$MealPlanUpdateCopyWithImpl;
@useResult
$Res call({
 String plannedDate,@JsonKey(fromJson: MealSlot.fromJson, toJson: _mealSlotToJson) MealSlot mealSlot, String? notes, int? servings
});




}
/// @nodoc
class _$MealPlanUpdateCopyWithImpl<$Res>
    implements $MealPlanUpdateCopyWith<$Res> {
  _$MealPlanUpdateCopyWithImpl(this._self, this._then);

  final MealPlanUpdate _self;
  final $Res Function(MealPlanUpdate) _then;

/// Create a copy of MealPlanUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? plannedDate = null,Object? mealSlot = null,Object? notes = freezed,Object? servings = freezed,}) {
  return _then(MealPlanUpdate(
plannedDate: null == plannedDate ? _self.plannedDate : plannedDate // ignore: cast_nullable_to_non_nullable
as String,mealSlot: null == mealSlot ? _self.mealSlot : mealSlot // ignore: cast_nullable_to_non_nullable
as MealSlot,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,servings: freezed == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [MealPlanUpdate].
extension MealPlanUpdatePatterns on MealPlanUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MealPlanUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MealPlanUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MealPlanUpdate value)  $default,){
final _that = this;
switch (_that) {
case _MealPlanUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MealPlanUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _MealPlanUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String plannedDate, @JsonKey(fromJson: MealSlot.fromJson, toJson: _mealSlotToJson)  MealSlot mealSlot,  String? notes,  int? servings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MealPlanUpdate() when $default != null:
return $default(_that.plannedDate,_that.mealSlot,_that.notes,_that.servings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String plannedDate, @JsonKey(fromJson: MealSlot.fromJson, toJson: _mealSlotToJson)  MealSlot mealSlot,  String? notes,  int? servings)  $default,) {final _that = this;
switch (_that) {
case _MealPlanUpdate():
return $default(_that.plannedDate,_that.mealSlot,_that.notes,_that.servings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String plannedDate, @JsonKey(fromJson: MealSlot.fromJson, toJson: _mealSlotToJson)  MealSlot mealSlot,  String? notes,  int? servings)?  $default,) {final _that = this;
switch (_that) {
case _MealPlanUpdate() when $default != null:
return $default(_that.plannedDate,_that.mealSlot,_that.notes,_that.servings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MealPlanUpdate implements MealPlanUpdate {
  const _MealPlanUpdate({required this.plannedDate, @JsonKey(fromJson: MealSlot.fromJson, toJson: _mealSlotToJson) required this.mealSlot, this.notes, this.servings});
  factory _MealPlanUpdate.fromJson(Map<String, dynamic> json) => _$MealPlanUpdateFromJson(json);

@override final  String plannedDate;
@override@JsonKey(fromJson: MealSlot.fromJson, toJson: _mealSlotToJson) final  MealSlot mealSlot;
@override final  String? notes;
@override final  int? servings;

/// Create a copy of MealPlanUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MealPlanUpdateCopyWith<_MealPlanUpdate> get copyWith => __$MealPlanUpdateCopyWithImpl<_MealPlanUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MealPlanUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MealPlanUpdate&&(identical(other.plannedDate, plannedDate) || other.plannedDate == plannedDate)&&(identical(other.mealSlot, mealSlot) || other.mealSlot == mealSlot)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.servings, servings) || other.servings == servings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,plannedDate,mealSlot,notes,servings);
}

@override
String toString() {
    return 'MealPlanUpdate(plannedDate: $plannedDate, mealSlot: $mealSlot, notes: $notes, servings: $servings)';
}


}

/// @nodoc
abstract mixin class _$MealPlanUpdateCopyWith<$Res> implements $MealPlanUpdateCopyWith<$Res> {
  factory _$MealPlanUpdateCopyWith(_MealPlanUpdate value, $Res Function(_MealPlanUpdate) _then) = __$MealPlanUpdateCopyWithImpl;
@override @useResult
$Res call({
 String plannedDate,@JsonKey(fromJson: MealSlot.fromJson, toJson: _mealSlotToJson) MealSlot mealSlot, String? notes, int? servings
});




}
/// @nodoc
class __$MealPlanUpdateCopyWithImpl<$Res>
    implements _$MealPlanUpdateCopyWith<$Res> {
  __$MealPlanUpdateCopyWithImpl(this._self, this._then);

  final _MealPlanUpdate _self;
  final $Res Function(_MealPlanUpdate) _then;

/// Create a copy of MealPlanUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? plannedDate = null,Object? mealSlot = null,Object? notes = freezed,Object? servings = freezed,}) {
  return _then(_MealPlanUpdate(
plannedDate: null == plannedDate ? _self.plannedDate : plannedDate // ignore: cast_nullable_to_non_nullable
as String,mealSlot: null == mealSlot ? _self.mealSlot : mealSlot // ignore: cast_nullable_to_non_nullable
as MealSlot,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,servings: freezed == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$MealPlanOut {

 String get id; String get recipeId; String get recipeName; String? get coverUrl; String get plannedDate;@JsonKey(fromJson: MealSlot.fromJson, toJson: _mealSlotToJson) MealSlot get mealSlot; String? get notes;/// Entry-specific servings; `null` means [recipeServings].
 int? get servings;/// The recipe's default servings (0 from servers that predate it).
 int get recipeServings;
/// Create a copy of MealPlanOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MealPlanOutCopyWith<MealPlanOut> get copyWith => _$MealPlanOutCopyWithImpl<MealPlanOut>(this as MealPlanOut, _$identity);

  /// Serializes this MealPlanOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MealPlanOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MealPlanOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.recipeId, _this.recipeId) || other.recipeId == _this.recipeId)&&(identical(other.recipeName, _this.recipeName) || other.recipeName == _this.recipeName)&&(identical(other.coverUrl, _this.coverUrl) || other.coverUrl == _this.coverUrl)&&(identical(other.plannedDate, _this.plannedDate) || other.plannedDate == _this.plannedDate)&&(identical(other.mealSlot, _this.mealSlot) || other.mealSlot == _this.mealSlot)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.servings, _this.servings) || other.servings == _this.servings)&&(identical(other.recipeServings, _this.recipeServings) || other.recipeServings == _this.recipeServings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MealPlanOut;
  return Object.hash(runtimeType,_this.id,_this.recipeId,_this.recipeName,_this.coverUrl,_this.plannedDate,_this.mealSlot,_this.notes,_this.servings,_this.recipeServings);
}

@override
String toString() {
  final _this = this as MealPlanOut;
  return 'MealPlanOut(id: ${_this.id}, recipeId: ${_this.recipeId}, recipeName: ${_this.recipeName}, coverUrl: ${_this.coverUrl}, plannedDate: ${_this.plannedDate}, mealSlot: ${_this.mealSlot}, notes: ${_this.notes}, servings: ${_this.servings}, recipeServings: ${_this.recipeServings})';
}


}

/// @nodoc
abstract mixin class $MealPlanOutCopyWith<$Res>  {
  factory $MealPlanOutCopyWith(MealPlanOut value, $Res Function(MealPlanOut) _then) = _$MealPlanOutCopyWithImpl;
@useResult
$Res call({
 String id, String recipeId, String recipeName, String? coverUrl, String plannedDate,@JsonKey(fromJson: MealSlot.fromJson, toJson: _mealSlotToJson) MealSlot mealSlot, String? notes, int? servings, int recipeServings
});




}
/// @nodoc
class _$MealPlanOutCopyWithImpl<$Res>
    implements $MealPlanOutCopyWith<$Res> {
  _$MealPlanOutCopyWithImpl(this._self, this._then);

  final MealPlanOut _self;
  final $Res Function(MealPlanOut) _then;

/// Create a copy of MealPlanOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? recipeId = null,Object? recipeName = null,Object? coverUrl = freezed,Object? plannedDate = null,Object? mealSlot = null,Object? notes = freezed,Object? servings = freezed,Object? recipeServings = null,}) {
  return _then(MealPlanOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,recipeId: null == recipeId ? _self.recipeId : recipeId // ignore: cast_nullable_to_non_nullable
as String,recipeName: null == recipeName ? _self.recipeName : recipeName // ignore: cast_nullable_to_non_nullable
as String,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,plannedDate: null == plannedDate ? _self.plannedDate : plannedDate // ignore: cast_nullable_to_non_nullable
as String,mealSlot: null == mealSlot ? _self.mealSlot : mealSlot // ignore: cast_nullable_to_non_nullable
as MealSlot,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,servings: freezed == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int?,recipeServings: null == recipeServings ? _self.recipeServings : recipeServings // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MealPlanOut].
extension MealPlanOutPatterns on MealPlanOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MealPlanOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MealPlanOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MealPlanOut value)  $default,){
final _that = this;
switch (_that) {
case _MealPlanOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MealPlanOut value)?  $default,){
final _that = this;
switch (_that) {
case _MealPlanOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String recipeId,  String recipeName,  String? coverUrl,  String plannedDate, @JsonKey(fromJson: MealSlot.fromJson, toJson: _mealSlotToJson)  MealSlot mealSlot,  String? notes,  int? servings,  int recipeServings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MealPlanOut() when $default != null:
return $default(_that.id,_that.recipeId,_that.recipeName,_that.coverUrl,_that.plannedDate,_that.mealSlot,_that.notes,_that.servings,_that.recipeServings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String recipeId,  String recipeName,  String? coverUrl,  String plannedDate, @JsonKey(fromJson: MealSlot.fromJson, toJson: _mealSlotToJson)  MealSlot mealSlot,  String? notes,  int? servings,  int recipeServings)  $default,) {final _that = this;
switch (_that) {
case _MealPlanOut():
return $default(_that.id,_that.recipeId,_that.recipeName,_that.coverUrl,_that.plannedDate,_that.mealSlot,_that.notes,_that.servings,_that.recipeServings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String recipeId,  String recipeName,  String? coverUrl,  String plannedDate, @JsonKey(fromJson: MealSlot.fromJson, toJson: _mealSlotToJson)  MealSlot mealSlot,  String? notes,  int? servings,  int recipeServings)?  $default,) {final _that = this;
switch (_that) {
case _MealPlanOut() when $default != null:
return $default(_that.id,_that.recipeId,_that.recipeName,_that.coverUrl,_that.plannedDate,_that.mealSlot,_that.notes,_that.servings,_that.recipeServings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MealPlanOut implements MealPlanOut {
  const _MealPlanOut({required this.id, required this.recipeId, required this.recipeName, this.coverUrl, required this.plannedDate, @JsonKey(fromJson: MealSlot.fromJson, toJson: _mealSlotToJson) required this.mealSlot, this.notes, this.servings, this.recipeServings = 0});
  factory _MealPlanOut.fromJson(Map<String, dynamic> json) => _$MealPlanOutFromJson(json);

@override final  String id;
@override final  String recipeId;
@override final  String recipeName;
@override final  String? coverUrl;
@override final  String plannedDate;
@override@JsonKey(fromJson: MealSlot.fromJson, toJson: _mealSlotToJson) final  MealSlot mealSlot;
@override final  String? notes;
/// Entry-specific servings; `null` means [recipeServings].
@override final  int? servings;
/// The recipe's default servings (0 from servers that predate it).
@override@JsonKey() final  int recipeServings;

/// Create a copy of MealPlanOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MealPlanOutCopyWith<_MealPlanOut> get copyWith => __$MealPlanOutCopyWithImpl<_MealPlanOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MealPlanOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MealPlanOut&&(identical(other.id, id) || other.id == id)&&(identical(other.recipeId, recipeId) || other.recipeId == recipeId)&&(identical(other.recipeName, recipeName) || other.recipeName == recipeName)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.plannedDate, plannedDate) || other.plannedDate == plannedDate)&&(identical(other.mealSlot, mealSlot) || other.mealSlot == mealSlot)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.servings, servings) || other.servings == servings)&&(identical(other.recipeServings, recipeServings) || other.recipeServings == recipeServings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,recipeId,recipeName,coverUrl,plannedDate,mealSlot,notes,servings,recipeServings);
}

@override
String toString() {
    return 'MealPlanOut(id: $id, recipeId: $recipeId, recipeName: $recipeName, coverUrl: $coverUrl, plannedDate: $plannedDate, mealSlot: $mealSlot, notes: $notes, servings: $servings, recipeServings: $recipeServings)';
}


}

/// @nodoc
abstract mixin class _$MealPlanOutCopyWith<$Res> implements $MealPlanOutCopyWith<$Res> {
  factory _$MealPlanOutCopyWith(_MealPlanOut value, $Res Function(_MealPlanOut) _then) = __$MealPlanOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String recipeId, String recipeName, String? coverUrl, String plannedDate,@JsonKey(fromJson: MealSlot.fromJson, toJson: _mealSlotToJson) MealSlot mealSlot, String? notes, int? servings, int recipeServings
});




}
/// @nodoc
class __$MealPlanOutCopyWithImpl<$Res>
    implements _$MealPlanOutCopyWith<$Res> {
  __$MealPlanOutCopyWithImpl(this._self, this._then);

  final _MealPlanOut _self;
  final $Res Function(_MealPlanOut) _then;

/// Create a copy of MealPlanOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? recipeId = null,Object? recipeName = null,Object? coverUrl = freezed,Object? plannedDate = null,Object? mealSlot = null,Object? notes = freezed,Object? servings = freezed,Object? recipeServings = null,}) {
  return _then(_MealPlanOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,recipeId: null == recipeId ? _self.recipeId : recipeId // ignore: cast_nullable_to_non_nullable
as String,recipeName: null == recipeName ? _self.recipeName : recipeName // ignore: cast_nullable_to_non_nullable
as String,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,plannedDate: null == plannedDate ? _self.plannedDate : plannedDate // ignore: cast_nullable_to_non_nullable
as String,mealSlot: null == mealSlot ? _self.mealSlot : mealSlot // ignore: cast_nullable_to_non_nullable
as MealSlot,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,servings: freezed == servings ? _self.servings : servings // ignore: cast_nullable_to_non_nullable
as int?,recipeServings: null == recipeServings ? _self.recipeServings : recipeServings // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
