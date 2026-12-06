// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shopping_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ShoppingFoodItemSummary {

 String get id; String get name;@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int get quantity; String get unit; String? get categoryId;
/// Create a copy of ShoppingFoodItemSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShoppingFoodItemSummaryCopyWith<ShoppingFoodItemSummary> get copyWith => _$ShoppingFoodItemSummaryCopyWithImpl<ShoppingFoodItemSummary>(this as ShoppingFoodItemSummary, _$identity);

  /// Serializes this ShoppingFoodItemSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShoppingFoodItemSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShoppingFoodItemSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShoppingFoodItemSummary;
  return Object.hash(runtimeType,_this.id,_this.name,_this.quantity,_this.unit,_this.categoryId);
}

@override
String toString() {
  final _this = this as ShoppingFoodItemSummary;
  return 'ShoppingFoodItemSummary(id: ${_this.id}, name: ${_this.name}, quantity: ${_this.quantity}, unit: ${_this.unit}, categoryId: ${_this.categoryId})';
}


}

/// @nodoc
abstract mixin class $ShoppingFoodItemSummaryCopyWith<$Res>  {
  factory $ShoppingFoodItemSummaryCopyWith(ShoppingFoodItemSummary value, $Res Function(ShoppingFoodItemSummary) _then) = _$ShoppingFoodItemSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String name,@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int quantity, String unit, String? categoryId
});




}
/// @nodoc
class _$ShoppingFoodItemSummaryCopyWithImpl<$Res>
    implements $ShoppingFoodItemSummaryCopyWith<$Res> {
  _$ShoppingFoodItemSummaryCopyWithImpl(this._self, this._then);

  final ShoppingFoodItemSummary _self;
  final $Res Function(ShoppingFoodItemSummary) _then;

/// Create a copy of ShoppingFoodItemSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? quantity = null,Object? unit = null,Object? categoryId = freezed,}) {
  return _then(ShoppingFoodItemSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShoppingFoodItemSummary].
extension ShoppingFoodItemSummaryPatterns on ShoppingFoodItemSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShoppingFoodItemSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShoppingFoodItemSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShoppingFoodItemSummary value)  $default,){
final _that = this;
switch (_that) {
case _ShoppingFoodItemSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShoppingFoodItemSummary value)?  $default,){
final _that = this;
switch (_that) {
case _ShoppingFoodItemSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int quantity,  String unit,  String? categoryId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShoppingFoodItemSummary() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int quantity,  String unit,  String? categoryId)  $default,) {final _that = this;
switch (_that) {
case _ShoppingFoodItemSummary():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int quantity,  String unit,  String? categoryId)?  $default,) {final _that = this;
switch (_that) {
case _ShoppingFoodItemSummary() when $default != null:
return $default(_that.id,_that.name,_that.quantity,_that.unit,_that.categoryId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShoppingFoodItemSummary implements ShoppingFoodItemSummary {
  const _ShoppingFoodItemSummary({required this.id, required this.name, @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required this.quantity, required this.unit, this.categoryId});
  factory _ShoppingFoodItemSummary.fromJson(Map<String, dynamic> json) => _$ShoppingFoodItemSummaryFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey(fromJson: _intFromJson, toJson: _intToJson) final  int quantity;
@override final  String unit;
@override final  String? categoryId;

/// Create a copy of ShoppingFoodItemSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShoppingFoodItemSummaryCopyWith<_ShoppingFoodItemSummary> get copyWith => __$ShoppingFoodItemSummaryCopyWithImpl<_ShoppingFoodItemSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShoppingFoodItemSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShoppingFoodItemSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,quantity,unit,categoryId);
}

@override
String toString() {
    return 'ShoppingFoodItemSummary(id: $id, name: $name, quantity: $quantity, unit: $unit, categoryId: $categoryId)';
}


}

/// @nodoc
abstract mixin class _$ShoppingFoodItemSummaryCopyWith<$Res> implements $ShoppingFoodItemSummaryCopyWith<$Res> {
  factory _$ShoppingFoodItemSummaryCopyWith(_ShoppingFoodItemSummary value, $Res Function(_ShoppingFoodItemSummary) _then) = __$ShoppingFoodItemSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int quantity, String unit, String? categoryId
});




}
/// @nodoc
class __$ShoppingFoodItemSummaryCopyWithImpl<$Res>
    implements _$ShoppingFoodItemSummaryCopyWith<$Res> {
  __$ShoppingFoodItemSummaryCopyWithImpl(this._self, this._then);

  final _ShoppingFoodItemSummary _self;
  final $Res Function(_ShoppingFoodItemSummary) _then;

/// Create a copy of ShoppingFoodItemSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? quantity = null,Object? unit = null,Object? categoryId = freezed,}) {
  return _then(_ShoppingFoodItemSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ShoppingSuppliesItemSummary {

 String get id; String get name;@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int get quantity; String get unit; String? get categoryId;
/// Create a copy of ShoppingSuppliesItemSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShoppingSuppliesItemSummaryCopyWith<ShoppingSuppliesItemSummary> get copyWith => _$ShoppingSuppliesItemSummaryCopyWithImpl<ShoppingSuppliesItemSummary>(this as ShoppingSuppliesItemSummary, _$identity);

  /// Serializes this ShoppingSuppliesItemSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShoppingSuppliesItemSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShoppingSuppliesItemSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShoppingSuppliesItemSummary;
  return Object.hash(runtimeType,_this.id,_this.name,_this.quantity,_this.unit,_this.categoryId);
}

@override
String toString() {
  final _this = this as ShoppingSuppliesItemSummary;
  return 'ShoppingSuppliesItemSummary(id: ${_this.id}, name: ${_this.name}, quantity: ${_this.quantity}, unit: ${_this.unit}, categoryId: ${_this.categoryId})';
}


}

/// @nodoc
abstract mixin class $ShoppingSuppliesItemSummaryCopyWith<$Res>  {
  factory $ShoppingSuppliesItemSummaryCopyWith(ShoppingSuppliesItemSummary value, $Res Function(ShoppingSuppliesItemSummary) _then) = _$ShoppingSuppliesItemSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String name,@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int quantity, String unit, String? categoryId
});




}
/// @nodoc
class _$ShoppingSuppliesItemSummaryCopyWithImpl<$Res>
    implements $ShoppingSuppliesItemSummaryCopyWith<$Res> {
  _$ShoppingSuppliesItemSummaryCopyWithImpl(this._self, this._then);

  final ShoppingSuppliesItemSummary _self;
  final $Res Function(ShoppingSuppliesItemSummary) _then;

/// Create a copy of ShoppingSuppliesItemSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? quantity = null,Object? unit = null,Object? categoryId = freezed,}) {
  return _then(ShoppingSuppliesItemSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShoppingSuppliesItemSummary].
extension ShoppingSuppliesItemSummaryPatterns on ShoppingSuppliesItemSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShoppingSuppliesItemSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShoppingSuppliesItemSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShoppingSuppliesItemSummary value)  $default,){
final _that = this;
switch (_that) {
case _ShoppingSuppliesItemSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShoppingSuppliesItemSummary value)?  $default,){
final _that = this;
switch (_that) {
case _ShoppingSuppliesItemSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int quantity,  String unit,  String? categoryId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShoppingSuppliesItemSummary() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int quantity,  String unit,  String? categoryId)  $default,) {final _that = this;
switch (_that) {
case _ShoppingSuppliesItemSummary():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int quantity,  String unit,  String? categoryId)?  $default,) {final _that = this;
switch (_that) {
case _ShoppingSuppliesItemSummary() when $default != null:
return $default(_that.id,_that.name,_that.quantity,_that.unit,_that.categoryId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShoppingSuppliesItemSummary implements ShoppingSuppliesItemSummary {
  const _ShoppingSuppliesItemSummary({required this.id, required this.name, @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required this.quantity, required this.unit, this.categoryId});
  factory _ShoppingSuppliesItemSummary.fromJson(Map<String, dynamic> json) => _$ShoppingSuppliesItemSummaryFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey(fromJson: _intFromJson, toJson: _intToJson) final  int quantity;
@override final  String unit;
@override final  String? categoryId;

/// Create a copy of ShoppingSuppliesItemSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShoppingSuppliesItemSummaryCopyWith<_ShoppingSuppliesItemSummary> get copyWith => __$ShoppingSuppliesItemSummaryCopyWithImpl<_ShoppingSuppliesItemSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShoppingSuppliesItemSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShoppingSuppliesItemSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,quantity,unit,categoryId);
}

@override
String toString() {
    return 'ShoppingSuppliesItemSummary(id: $id, name: $name, quantity: $quantity, unit: $unit, categoryId: $categoryId)';
}


}

/// @nodoc
abstract mixin class _$ShoppingSuppliesItemSummaryCopyWith<$Res> implements $ShoppingSuppliesItemSummaryCopyWith<$Res> {
  factory _$ShoppingSuppliesItemSummaryCopyWith(_ShoppingSuppliesItemSummary value, $Res Function(_ShoppingSuppliesItemSummary) _then) = __$ShoppingSuppliesItemSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int quantity, String unit, String? categoryId
});




}
/// @nodoc
class __$ShoppingSuppliesItemSummaryCopyWithImpl<$Res>
    implements _$ShoppingSuppliesItemSummaryCopyWith<$Res> {
  __$ShoppingSuppliesItemSummaryCopyWithImpl(this._self, this._then);

  final _ShoppingSuppliesItemSummary _self;
  final $Res Function(_ShoppingSuppliesItemSummary) _then;

/// Create a copy of ShoppingSuppliesItemSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? quantity = null,Object? unit = null,Object? categoryId = freezed,}) {
  return _then(_ShoppingSuppliesItemSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$StoreAisle {

 String? get id; String get name; int get position;
/// Create a copy of StoreAisle
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoreAisleCopyWith<StoreAisle> get copyWith => _$StoreAisleCopyWithImpl<StoreAisle>(this as StoreAisle, _$identity);

  /// Serializes this StoreAisle to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StoreAisle;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoreAisle&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.position, _this.position) || other.position == _this.position));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StoreAisle;
  return Object.hash(runtimeType,_this.id,_this.name,_this.position);
}

@override
String toString() {
  final _this = this as StoreAisle;
  return 'StoreAisle(id: ${_this.id}, name: ${_this.name}, position: ${_this.position})';
}


}

/// @nodoc
abstract mixin class $StoreAisleCopyWith<$Res>  {
  factory $StoreAisleCopyWith(StoreAisle value, $Res Function(StoreAisle) _then) = _$StoreAisleCopyWithImpl;
@useResult
$Res call({
 String? id, String name, int position
});




}
/// @nodoc
class _$StoreAisleCopyWithImpl<$Res>
    implements $StoreAisleCopyWith<$Res> {
  _$StoreAisleCopyWithImpl(this._self, this._then);

  final StoreAisle _self;
  final $Res Function(StoreAisle) _then;

/// Create a copy of StoreAisle
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = null,Object? position = null,}) {
  return _then(StoreAisle(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StoreAisle].
extension StoreAislePatterns on StoreAisle {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoreAisle value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoreAisle() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoreAisle value)  $default,){
final _that = this;
switch (_that) {
case _StoreAisle():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoreAisle value)?  $default,){
final _that = this;
switch (_that) {
case _StoreAisle() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String name,  int position)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoreAisle() when $default != null:
return $default(_that.id,_that.name,_that.position);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String name,  int position)  $default,) {final _that = this;
switch (_that) {
case _StoreAisle():
return $default(_that.id,_that.name,_that.position);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String name,  int position)?  $default,) {final _that = this;
switch (_that) {
case _StoreAisle() when $default != null:
return $default(_that.id,_that.name,_that.position);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StoreAisle implements StoreAisle {
  const _StoreAisle({this.id, required this.name, required this.position});
  factory _StoreAisle.fromJson(Map<String, dynamic> json) => _$StoreAisleFromJson(json);

@override final  String? id;
@override final  String name;
@override final  int position;

/// Create a copy of StoreAisle
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoreAisleCopyWith<_StoreAisle> get copyWith => __$StoreAisleCopyWithImpl<_StoreAisle>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StoreAisleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoreAisle&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.position, position) || other.position == position));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,position);
}

@override
String toString() {
    return 'StoreAisle(id: $id, name: $name, position: $position)';
}


}

/// @nodoc
abstract mixin class _$StoreAisleCopyWith<$Res> implements $StoreAisleCopyWith<$Res> {
  factory _$StoreAisleCopyWith(_StoreAisle value, $Res Function(_StoreAisle) _then) = __$StoreAisleCopyWithImpl;
@override @useResult
$Res call({
 String? id, String name, int position
});




}
/// @nodoc
class __$StoreAisleCopyWithImpl<$Res>
    implements _$StoreAisleCopyWith<$Res> {
  __$StoreAisleCopyWithImpl(this._self, this._then);

  final _StoreAisle _self;
  final $Res Function(_StoreAisle) _then;

/// Create a copy of StoreAisle
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = null,Object? position = null,}) {
  return _then(_StoreAisle(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$StoreCreate {

 String get name; String get description; String get address; String get color; List<StoreAisle> get aisles; Map<String, List<String>> get aisleCategoryMap;
/// Create a copy of StoreCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoreCreateCopyWith<StoreCreate> get copyWith => _$StoreCreateCopyWithImpl<StoreCreate>(this as StoreCreate, _$identity);

  /// Serializes this StoreCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StoreCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoreCreate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.color, _this.color) || other.color == _this.color)&&const DeepCollectionEquality().equals(other.aisles, _this.aisles)&&const DeepCollectionEquality().equals(other.aisleCategoryMap, _this.aisleCategoryMap));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StoreCreate;
  return Object.hash(runtimeType,_this.name,_this.description,_this.address,_this.color,const DeepCollectionEquality().hash(_this.aisles),const DeepCollectionEquality().hash(_this.aisleCategoryMap));
}

@override
String toString() {
  final _this = this as StoreCreate;
  return 'StoreCreate(name: ${_this.name}, description: ${_this.description}, address: ${_this.address}, color: ${_this.color}, aisles: ${_this.aisles}, aisleCategoryMap: ${_this.aisleCategoryMap})';
}


}

/// @nodoc
abstract mixin class $StoreCreateCopyWith<$Res>  {
  factory $StoreCreateCopyWith(StoreCreate value, $Res Function(StoreCreate) _then) = _$StoreCreateCopyWithImpl;
@useResult
$Res call({
 String name, String description, String address, String color, List<StoreAisle> aisles, Map<String, List<String>> aisleCategoryMap
});




}
/// @nodoc
class _$StoreCreateCopyWithImpl<$Res>
    implements $StoreCreateCopyWith<$Res> {
  _$StoreCreateCopyWithImpl(this._self, this._then);

  final StoreCreate _self;
  final $Res Function(StoreCreate) _then;

/// Create a copy of StoreCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = null,Object? address = null,Object? color = null,Object? aisles = null,Object? aisleCategoryMap = null,}) {
  return _then(StoreCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,aisles: null == aisles ? _self.aisles : aisles // ignore: cast_nullable_to_non_nullable
as List<StoreAisle>,aisleCategoryMap: null == aisleCategoryMap ? _self.aisleCategoryMap : aisleCategoryMap // ignore: cast_nullable_to_non_nullable
as Map<String, List<String>>,
  ));
}

}


/// Adds pattern-matching-related methods to [StoreCreate].
extension StoreCreatePatterns on StoreCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoreCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoreCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoreCreate value)  $default,){
final _that = this;
switch (_that) {
case _StoreCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoreCreate value)?  $default,){
final _that = this;
switch (_that) {
case _StoreCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String description,  String address,  String color,  List<StoreAisle> aisles,  Map<String, List<String>> aisleCategoryMap)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoreCreate() when $default != null:
return $default(_that.name,_that.description,_that.address,_that.color,_that.aisles,_that.aisleCategoryMap);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String description,  String address,  String color,  List<StoreAisle> aisles,  Map<String, List<String>> aisleCategoryMap)  $default,) {final _that = this;
switch (_that) {
case _StoreCreate():
return $default(_that.name,_that.description,_that.address,_that.color,_that.aisles,_that.aisleCategoryMap);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String description,  String address,  String color,  List<StoreAisle> aisles,  Map<String, List<String>> aisleCategoryMap)?  $default,) {final _that = this;
switch (_that) {
case _StoreCreate() when $default != null:
return $default(_that.name,_that.description,_that.address,_that.color,_that.aisles,_that.aisleCategoryMap);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StoreCreate implements StoreCreate {
  const _StoreCreate({required this.name, this.description = '', this.address = '', this.color = '#000000',  List<StoreAisle> aisles = const <StoreAisle>[],  Map<String, List<String>> aisleCategoryMap = const <String, List<String>>{}}): _aisles = aisles,_aisleCategoryMap = aisleCategoryMap;
  factory _StoreCreate.fromJson(Map<String, dynamic> json) => _$StoreCreateFromJson(json);

@override final  String name;
@override@JsonKey() final  String description;
@override@JsonKey() final  String address;
@override@JsonKey() final  String color;
 final  List<StoreAisle> _aisles;
@override@JsonKey() List<StoreAisle> get aisles {
  if (_aisles is EqualUnmodifiableListView) return _aisles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_aisles);
}

 final  Map<String, List<String>> _aisleCategoryMap;
@override@JsonKey() Map<String, List<String>> get aisleCategoryMap {
  if (_aisleCategoryMap is EqualUnmodifiableMapView) return _aisleCategoryMap;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_aisleCategoryMap);
}


/// Create a copy of StoreCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoreCreateCopyWith<_StoreCreate> get copyWith => __$StoreCreateCopyWithImpl<_StoreCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StoreCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoreCreate&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.address, address) || other.address == address)&&(identical(other.color, color) || other.color == color)&&const DeepCollectionEquality().equals(other.aisles, _aisles)&&const DeepCollectionEquality().equals(other.aisleCategoryMap, _aisleCategoryMap));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,description,address,color,const DeepCollectionEquality().hash(_aisles),const DeepCollectionEquality().hash(_aisleCategoryMap));
}

@override
String toString() {
    return 'StoreCreate(name: $name, description: $description, address: $address, color: $color, aisles: $aisles, aisleCategoryMap: $aisleCategoryMap)';
}


}

/// @nodoc
abstract mixin class _$StoreCreateCopyWith<$Res> implements $StoreCreateCopyWith<$Res> {
  factory _$StoreCreateCopyWith(_StoreCreate value, $Res Function(_StoreCreate) _then) = __$StoreCreateCopyWithImpl;
@override @useResult
$Res call({
 String name, String description, String address, String color, List<StoreAisle> aisles, Map<String, List<String>> aisleCategoryMap
});




}
/// @nodoc
class __$StoreCreateCopyWithImpl<$Res>
    implements _$StoreCreateCopyWith<$Res> {
  __$StoreCreateCopyWithImpl(this._self, this._then);

  final _StoreCreate _self;
  final $Res Function(_StoreCreate) _then;

/// Create a copy of StoreCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = null,Object? address = null,Object? color = null,Object? aisles = null,Object? aisleCategoryMap = null,}) {
  return _then(_StoreCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,aisles: null == aisles ? _self._aisles : aisles // ignore: cast_nullable_to_non_nullable
as List<StoreAisle>,aisleCategoryMap: null == aisleCategoryMap ? _self._aisleCategoryMap : aisleCategoryMap // ignore: cast_nullable_to_non_nullable
as Map<String, List<String>>,
  ));
}


}


/// @nodoc
mixin _$StoreUpdate {

 String get name; String get description; String get address; String get color; List<StoreAisle> get aisles; Map<String, List<String>> get aisleCategoryMap;
/// Create a copy of StoreUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoreUpdateCopyWith<StoreUpdate> get copyWith => _$StoreUpdateCopyWithImpl<StoreUpdate>(this as StoreUpdate, _$identity);

  /// Serializes this StoreUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StoreUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoreUpdate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.color, _this.color) || other.color == _this.color)&&const DeepCollectionEquality().equals(other.aisles, _this.aisles)&&const DeepCollectionEquality().equals(other.aisleCategoryMap, _this.aisleCategoryMap));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StoreUpdate;
  return Object.hash(runtimeType,_this.name,_this.description,_this.address,_this.color,const DeepCollectionEquality().hash(_this.aisles),const DeepCollectionEquality().hash(_this.aisleCategoryMap));
}

@override
String toString() {
  final _this = this as StoreUpdate;
  return 'StoreUpdate(name: ${_this.name}, description: ${_this.description}, address: ${_this.address}, color: ${_this.color}, aisles: ${_this.aisles}, aisleCategoryMap: ${_this.aisleCategoryMap})';
}


}

/// @nodoc
abstract mixin class $StoreUpdateCopyWith<$Res>  {
  factory $StoreUpdateCopyWith(StoreUpdate value, $Res Function(StoreUpdate) _then) = _$StoreUpdateCopyWithImpl;
@useResult
$Res call({
 String name, String description, String address, String color, List<StoreAisle> aisles, Map<String, List<String>> aisleCategoryMap
});




}
/// @nodoc
class _$StoreUpdateCopyWithImpl<$Res>
    implements $StoreUpdateCopyWith<$Res> {
  _$StoreUpdateCopyWithImpl(this._self, this._then);

  final StoreUpdate _self;
  final $Res Function(StoreUpdate) _then;

/// Create a copy of StoreUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = null,Object? address = null,Object? color = null,Object? aisles = null,Object? aisleCategoryMap = null,}) {
  return _then(StoreUpdate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,aisles: null == aisles ? _self.aisles : aisles // ignore: cast_nullable_to_non_nullable
as List<StoreAisle>,aisleCategoryMap: null == aisleCategoryMap ? _self.aisleCategoryMap : aisleCategoryMap // ignore: cast_nullable_to_non_nullable
as Map<String, List<String>>,
  ));
}

}


/// Adds pattern-matching-related methods to [StoreUpdate].
extension StoreUpdatePatterns on StoreUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoreUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoreUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoreUpdate value)  $default,){
final _that = this;
switch (_that) {
case _StoreUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoreUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _StoreUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String description,  String address,  String color,  List<StoreAisle> aisles,  Map<String, List<String>> aisleCategoryMap)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoreUpdate() when $default != null:
return $default(_that.name,_that.description,_that.address,_that.color,_that.aisles,_that.aisleCategoryMap);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String description,  String address,  String color,  List<StoreAisle> aisles,  Map<String, List<String>> aisleCategoryMap)  $default,) {final _that = this;
switch (_that) {
case _StoreUpdate():
return $default(_that.name,_that.description,_that.address,_that.color,_that.aisles,_that.aisleCategoryMap);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String description,  String address,  String color,  List<StoreAisle> aisles,  Map<String, List<String>> aisleCategoryMap)?  $default,) {final _that = this;
switch (_that) {
case _StoreUpdate() when $default != null:
return $default(_that.name,_that.description,_that.address,_that.color,_that.aisles,_that.aisleCategoryMap);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StoreUpdate implements StoreUpdate {
  const _StoreUpdate({required this.name, this.description = '', this.address = '', this.color = '#000000',  List<StoreAisle> aisles = const <StoreAisle>[],  Map<String, List<String>> aisleCategoryMap = const <String, List<String>>{}}): _aisles = aisles,_aisleCategoryMap = aisleCategoryMap;
  factory _StoreUpdate.fromJson(Map<String, dynamic> json) => _$StoreUpdateFromJson(json);

@override final  String name;
@override@JsonKey() final  String description;
@override@JsonKey() final  String address;
@override@JsonKey() final  String color;
 final  List<StoreAisle> _aisles;
@override@JsonKey() List<StoreAisle> get aisles {
  if (_aisles is EqualUnmodifiableListView) return _aisles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_aisles);
}

 final  Map<String, List<String>> _aisleCategoryMap;
@override@JsonKey() Map<String, List<String>> get aisleCategoryMap {
  if (_aisleCategoryMap is EqualUnmodifiableMapView) return _aisleCategoryMap;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_aisleCategoryMap);
}


/// Create a copy of StoreUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoreUpdateCopyWith<_StoreUpdate> get copyWith => __$StoreUpdateCopyWithImpl<_StoreUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StoreUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoreUpdate&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.address, address) || other.address == address)&&(identical(other.color, color) || other.color == color)&&const DeepCollectionEquality().equals(other.aisles, _aisles)&&const DeepCollectionEquality().equals(other.aisleCategoryMap, _aisleCategoryMap));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,description,address,color,const DeepCollectionEquality().hash(_aisles),const DeepCollectionEquality().hash(_aisleCategoryMap));
}

@override
String toString() {
    return 'StoreUpdate(name: $name, description: $description, address: $address, color: $color, aisles: $aisles, aisleCategoryMap: $aisleCategoryMap)';
}


}

/// @nodoc
abstract mixin class _$StoreUpdateCopyWith<$Res> implements $StoreUpdateCopyWith<$Res> {
  factory _$StoreUpdateCopyWith(_StoreUpdate value, $Res Function(_StoreUpdate) _then) = __$StoreUpdateCopyWithImpl;
@override @useResult
$Res call({
 String name, String description, String address, String color, List<StoreAisle> aisles, Map<String, List<String>> aisleCategoryMap
});




}
/// @nodoc
class __$StoreUpdateCopyWithImpl<$Res>
    implements _$StoreUpdateCopyWith<$Res> {
  __$StoreUpdateCopyWithImpl(this._self, this._then);

  final _StoreUpdate _self;
  final $Res Function(_StoreUpdate) _then;

/// Create a copy of StoreUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = null,Object? address = null,Object? color = null,Object? aisles = null,Object? aisleCategoryMap = null,}) {
  return _then(_StoreUpdate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,aisles: null == aisles ? _self._aisles : aisles // ignore: cast_nullable_to_non_nullable
as List<StoreAisle>,aisleCategoryMap: null == aisleCategoryMap ? _self._aisleCategoryMap : aisleCategoryMap // ignore: cast_nullable_to_non_nullable
as Map<String, List<String>>,
  ));
}


}


/// @nodoc
mixin _$StoreOut {

 String get id; String get name; String get description; String get address; String get color; String get logoPath; List<StoreAisle> get aisles; Map<String, List<String>> get aisleCategoryMap;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt;
/// Create a copy of StoreOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoreOutCopyWith<StoreOut> get copyWith => _$StoreOutCopyWithImpl<StoreOut>(this as StoreOut, _$identity);

  /// Serializes this StoreOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StoreOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoreOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.logoPath, _this.logoPath) || other.logoPath == _this.logoPath)&&const DeepCollectionEquality().equals(other.aisles, _this.aisles)&&const DeepCollectionEquality().equals(other.aisleCategoryMap, _this.aisleCategoryMap)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StoreOut;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.address,_this.color,_this.logoPath,const DeepCollectionEquality().hash(_this.aisles),const DeepCollectionEquality().hash(_this.aisleCategoryMap),_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as StoreOut;
  return 'StoreOut(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, address: ${_this.address}, color: ${_this.color}, logoPath: ${_this.logoPath}, aisles: ${_this.aisles}, aisleCategoryMap: ${_this.aisleCategoryMap}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $StoreOutCopyWith<$Res>  {
  factory $StoreOutCopyWith(StoreOut value, $Res Function(StoreOut) _then) = _$StoreOutCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, String address, String color, String logoPath, List<StoreAisle> aisles, Map<String, List<String>> aisleCategoryMap,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class _$StoreOutCopyWithImpl<$Res>
    implements $StoreOutCopyWith<$Res> {
  _$StoreOutCopyWithImpl(this._self, this._then);

  final StoreOut _self;
  final $Res Function(StoreOut) _then;

/// Create a copy of StoreOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? address = null,Object? color = null,Object? logoPath = null,Object? aisles = null,Object? aisleCategoryMap = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(StoreOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,logoPath: null == logoPath ? _self.logoPath : logoPath // ignore: cast_nullable_to_non_nullable
as String,aisles: null == aisles ? _self.aisles : aisles // ignore: cast_nullable_to_non_nullable
as List<StoreAisle>,aisleCategoryMap: null == aisleCategoryMap ? _self.aisleCategoryMap : aisleCategoryMap // ignore: cast_nullable_to_non_nullable
as Map<String, List<String>>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [StoreOut].
extension StoreOutPatterns on StoreOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoreOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoreOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoreOut value)  $default,){
final _that = this;
switch (_that) {
case _StoreOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoreOut value)?  $default,){
final _that = this;
switch (_that) {
case _StoreOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String address,  String color,  String logoPath,  List<StoreAisle> aisles,  Map<String, List<String>> aisleCategoryMap, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoreOut() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.address,_that.color,_that.logoPath,_that.aisles,_that.aisleCategoryMap,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String address,  String color,  String logoPath,  List<StoreAisle> aisles,  Map<String, List<String>> aisleCategoryMap, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _StoreOut():
return $default(_that.id,_that.name,_that.description,_that.address,_that.color,_that.logoPath,_that.aisles,_that.aisleCategoryMap,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  String address,  String color,  String logoPath,  List<StoreAisle> aisles,  Map<String, List<String>> aisleCategoryMap, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _StoreOut() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.address,_that.color,_that.logoPath,_that.aisles,_that.aisleCategoryMap,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _StoreOut implements StoreOut {
  const _StoreOut({required this.id, required this.name, this.description = '', this.address = '', this.color = '#000000', this.logoPath = '',  List<StoreAisle> aisles = const <StoreAisle>[],  Map<String, List<String>> aisleCategoryMap = const <String, List<String>>{}, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt}): _aisles = aisles,_aisleCategoryMap = aisleCategoryMap;
  factory _StoreOut.fromJson(Map<String, dynamic> json) => _$StoreOutFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey() final  String description;
@override@JsonKey() final  String address;
@override@JsonKey() final  String color;
@override@JsonKey() final  String logoPath;
 final  List<StoreAisle> _aisles;
@override@JsonKey() List<StoreAisle> get aisles {
  if (_aisles is EqualUnmodifiableListView) return _aisles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_aisles);
}

 final  Map<String, List<String>> _aisleCategoryMap;
@override@JsonKey() Map<String, List<String>> get aisleCategoryMap {
  if (_aisleCategoryMap is EqualUnmodifiableMapView) return _aisleCategoryMap;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_aisleCategoryMap);
}

@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;

/// Create a copy of StoreOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoreOutCopyWith<_StoreOut> get copyWith => __$StoreOutCopyWithImpl<_StoreOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StoreOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoreOut&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.address, address) || other.address == address)&&(identical(other.color, color) || other.color == color)&&(identical(other.logoPath, logoPath) || other.logoPath == logoPath)&&const DeepCollectionEquality().equals(other.aisles, _aisles)&&const DeepCollectionEquality().equals(other.aisleCategoryMap, _aisleCategoryMap)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,address,color,logoPath,const DeepCollectionEquality().hash(_aisles),const DeepCollectionEquality().hash(_aisleCategoryMap),createdAt,updatedAt);
}

@override
String toString() {
    return 'StoreOut(id: $id, name: $name, description: $description, address: $address, color: $color, logoPath: $logoPath, aisles: $aisles, aisleCategoryMap: $aisleCategoryMap, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$StoreOutCopyWith<$Res> implements $StoreOutCopyWith<$Res> {
  factory _$StoreOutCopyWith(_StoreOut value, $Res Function(_StoreOut) _then) = __$StoreOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, String address, String color, String logoPath, List<StoreAisle> aisles, Map<String, List<String>> aisleCategoryMap,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class __$StoreOutCopyWithImpl<$Res>
    implements _$StoreOutCopyWith<$Res> {
  __$StoreOutCopyWithImpl(this._self, this._then);

  final _StoreOut _self;
  final $Res Function(_StoreOut) _then;

/// Create a copy of StoreOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? address = null,Object? color = null,Object? logoPath = null,Object? aisles = null,Object? aisleCategoryMap = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_StoreOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,logoPath: null == logoPath ? _self.logoPath : logoPath // ignore: cast_nullable_to_non_nullable
as String,aisles: null == aisles ? _self._aisles : aisles // ignore: cast_nullable_to_non_nullable
as List<StoreAisle>,aisleCategoryMap: null == aisleCategoryMap ? _self._aisleCategoryMap : aisleCategoryMap // ignore: cast_nullable_to_non_nullable
as Map<String, List<String>>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$ShoppingListCreate {

 String get name; String get description; String get defaultCategory; bool get isTemplate; String? get sourceTemplateId;@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int get budget;@JsonKey(includeIfNull: false) String? get storeId;/// `#rrggbb`, or null for no color.
@JsonKey(includeIfNull: false) String? get color;
/// Create a copy of ShoppingListCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShoppingListCreateCopyWith<ShoppingListCreate> get copyWith => _$ShoppingListCreateCopyWithImpl<ShoppingListCreate>(this as ShoppingListCreate, _$identity);

  /// Serializes this ShoppingListCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShoppingListCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShoppingListCreate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.defaultCategory, _this.defaultCategory) || other.defaultCategory == _this.defaultCategory)&&(identical(other.isTemplate, _this.isTemplate) || other.isTemplate == _this.isTemplate)&&(identical(other.sourceTemplateId, _this.sourceTemplateId) || other.sourceTemplateId == _this.sourceTemplateId)&&(identical(other.budget, _this.budget) || other.budget == _this.budget)&&(identical(other.storeId, _this.storeId) || other.storeId == _this.storeId)&&(identical(other.color, _this.color) || other.color == _this.color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShoppingListCreate;
  return Object.hash(runtimeType,_this.name,_this.description,_this.defaultCategory,_this.isTemplate,_this.sourceTemplateId,_this.budget,_this.storeId,_this.color);
}

@override
String toString() {
  final _this = this as ShoppingListCreate;
  return 'ShoppingListCreate(name: ${_this.name}, description: ${_this.description}, defaultCategory: ${_this.defaultCategory}, isTemplate: ${_this.isTemplate}, sourceTemplateId: ${_this.sourceTemplateId}, budget: ${_this.budget}, storeId: ${_this.storeId}, color: ${_this.color})';
}


}

/// @nodoc
abstract mixin class $ShoppingListCreateCopyWith<$Res>  {
  factory $ShoppingListCreateCopyWith(ShoppingListCreate value, $Res Function(ShoppingListCreate) _then) = _$ShoppingListCreateCopyWithImpl;
@useResult
$Res call({
 String name, String description, String defaultCategory, bool isTemplate, String? sourceTemplateId,@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int budget,@JsonKey(includeIfNull: false) String? storeId,@JsonKey(includeIfNull: false) String? color
});




}
/// @nodoc
class _$ShoppingListCreateCopyWithImpl<$Res>
    implements $ShoppingListCreateCopyWith<$Res> {
  _$ShoppingListCreateCopyWithImpl(this._self, this._then);

  final ShoppingListCreate _self;
  final $Res Function(ShoppingListCreate) _then;

/// Create a copy of ShoppingListCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = null,Object? defaultCategory = null,Object? isTemplate = null,Object? sourceTemplateId = freezed,Object? budget = null,Object? storeId = freezed,Object? color = freezed,}) {
  return _then(ShoppingListCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,defaultCategory: null == defaultCategory ? _self.defaultCategory : defaultCategory // ignore: cast_nullable_to_non_nullable
as String,isTemplate: null == isTemplate ? _self.isTemplate : isTemplate // ignore: cast_nullable_to_non_nullable
as bool,sourceTemplateId: freezed == sourceTemplateId ? _self.sourceTemplateId : sourceTemplateId // ignore: cast_nullable_to_non_nullable
as String?,budget: null == budget ? _self.budget : budget // ignore: cast_nullable_to_non_nullable
as int,storeId: freezed == storeId ? _self.storeId : storeId // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShoppingListCreate].
extension ShoppingListCreatePatterns on ShoppingListCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShoppingListCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShoppingListCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShoppingListCreate value)  $default,){
final _that = this;
switch (_that) {
case _ShoppingListCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShoppingListCreate value)?  $default,){
final _that = this;
switch (_that) {
case _ShoppingListCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String description,  String defaultCategory,  bool isTemplate,  String? sourceTemplateId, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int budget, @JsonKey(includeIfNull: false)  String? storeId, @JsonKey(includeIfNull: false)  String? color)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShoppingListCreate() when $default != null:
return $default(_that.name,_that.description,_that.defaultCategory,_that.isTemplate,_that.sourceTemplateId,_that.budget,_that.storeId,_that.color);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String description,  String defaultCategory,  bool isTemplate,  String? sourceTemplateId, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int budget, @JsonKey(includeIfNull: false)  String? storeId, @JsonKey(includeIfNull: false)  String? color)  $default,) {final _that = this;
switch (_that) {
case _ShoppingListCreate():
return $default(_that.name,_that.description,_that.defaultCategory,_that.isTemplate,_that.sourceTemplateId,_that.budget,_that.storeId,_that.color);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String description,  String defaultCategory,  bool isTemplate,  String? sourceTemplateId, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int budget, @JsonKey(includeIfNull: false)  String? storeId, @JsonKey(includeIfNull: false)  String? color)?  $default,) {final _that = this;
switch (_that) {
case _ShoppingListCreate() when $default != null:
return $default(_that.name,_that.description,_that.defaultCategory,_that.isTemplate,_that.sourceTemplateId,_that.budget,_that.storeId,_that.color);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShoppingListCreate implements ShoppingListCreate {
  const _ShoppingListCreate({required this.name, this.description = '', this.defaultCategory = '', this.isTemplate = false, this.sourceTemplateId, @JsonKey(fromJson: _intFromJson, toJson: _intToJson) this.budget = 0, @JsonKey(includeIfNull: false) this.storeId, @JsonKey(includeIfNull: false) this.color});
  factory _ShoppingListCreate.fromJson(Map<String, dynamic> json) => _$ShoppingListCreateFromJson(json);

@override final  String name;
@override@JsonKey() final  String description;
@override@JsonKey() final  String defaultCategory;
@override@JsonKey() final  bool isTemplate;
@override final  String? sourceTemplateId;
@override@JsonKey(fromJson: _intFromJson, toJson: _intToJson) final  int budget;
@override@JsonKey(includeIfNull: false) final  String? storeId;
/// `#rrggbb`, or null for no color.
@override@JsonKey(includeIfNull: false) final  String? color;

/// Create a copy of ShoppingListCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShoppingListCreateCopyWith<_ShoppingListCreate> get copyWith => __$ShoppingListCreateCopyWithImpl<_ShoppingListCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShoppingListCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShoppingListCreate&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.defaultCategory, defaultCategory) || other.defaultCategory == defaultCategory)&&(identical(other.isTemplate, isTemplate) || other.isTemplate == isTemplate)&&(identical(other.sourceTemplateId, sourceTemplateId) || other.sourceTemplateId == sourceTemplateId)&&(identical(other.budget, budget) || other.budget == budget)&&(identical(other.storeId, storeId) || other.storeId == storeId)&&(identical(other.color, color) || other.color == color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,description,defaultCategory,isTemplate,sourceTemplateId,budget,storeId,color);
}

@override
String toString() {
    return 'ShoppingListCreate(name: $name, description: $description, defaultCategory: $defaultCategory, isTemplate: $isTemplate, sourceTemplateId: $sourceTemplateId, budget: $budget, storeId: $storeId, color: $color)';
}


}

/// @nodoc
abstract mixin class _$ShoppingListCreateCopyWith<$Res> implements $ShoppingListCreateCopyWith<$Res> {
  factory _$ShoppingListCreateCopyWith(_ShoppingListCreate value, $Res Function(_ShoppingListCreate) _then) = __$ShoppingListCreateCopyWithImpl;
@override @useResult
$Res call({
 String name, String description, String defaultCategory, bool isTemplate, String? sourceTemplateId,@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int budget,@JsonKey(includeIfNull: false) String? storeId,@JsonKey(includeIfNull: false) String? color
});




}
/// @nodoc
class __$ShoppingListCreateCopyWithImpl<$Res>
    implements _$ShoppingListCreateCopyWith<$Res> {
  __$ShoppingListCreateCopyWithImpl(this._self, this._then);

  final _ShoppingListCreate _self;
  final $Res Function(_ShoppingListCreate) _then;

/// Create a copy of ShoppingListCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = null,Object? defaultCategory = null,Object? isTemplate = null,Object? sourceTemplateId = freezed,Object? budget = null,Object? storeId = freezed,Object? color = freezed,}) {
  return _then(_ShoppingListCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,defaultCategory: null == defaultCategory ? _self.defaultCategory : defaultCategory // ignore: cast_nullable_to_non_nullable
as String,isTemplate: null == isTemplate ? _self.isTemplate : isTemplate // ignore: cast_nullable_to_non_nullable
as bool,sourceTemplateId: freezed == sourceTemplateId ? _self.sourceTemplateId : sourceTemplateId // ignore: cast_nullable_to_non_nullable
as String?,budget: null == budget ? _self.budget : budget // ignore: cast_nullable_to_non_nullable
as int,storeId: freezed == storeId ? _self.storeId : storeId // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ShoppingListUpdate {

 String? get name; String? get description; String? get defaultCategory;@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) int? get budget;/// Null keeps the current store, `''` clears it, an id sets it.
@JsonKey(includeIfNull: false) String? get storeId;/// Null keeps the current color, `''` clears it, `#rrggbb` sets it.
@JsonKey(includeIfNull: false) String? get color;
/// Create a copy of ShoppingListUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShoppingListUpdateCopyWith<ShoppingListUpdate> get copyWith => _$ShoppingListUpdateCopyWithImpl<ShoppingListUpdate>(this as ShoppingListUpdate, _$identity);

  /// Serializes this ShoppingListUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShoppingListUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShoppingListUpdate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.defaultCategory, _this.defaultCategory) || other.defaultCategory == _this.defaultCategory)&&(identical(other.budget, _this.budget) || other.budget == _this.budget)&&(identical(other.storeId, _this.storeId) || other.storeId == _this.storeId)&&(identical(other.color, _this.color) || other.color == _this.color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShoppingListUpdate;
  return Object.hash(runtimeType,_this.name,_this.description,_this.defaultCategory,_this.budget,_this.storeId,_this.color);
}

@override
String toString() {
  final _this = this as ShoppingListUpdate;
  return 'ShoppingListUpdate(name: ${_this.name}, description: ${_this.description}, defaultCategory: ${_this.defaultCategory}, budget: ${_this.budget}, storeId: ${_this.storeId}, color: ${_this.color})';
}


}

/// @nodoc
abstract mixin class $ShoppingListUpdateCopyWith<$Res>  {
  factory $ShoppingListUpdateCopyWith(ShoppingListUpdate value, $Res Function(ShoppingListUpdate) _then) = _$ShoppingListUpdateCopyWithImpl;
@useResult
$Res call({
 String? name, String? description, String? defaultCategory,@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) int? budget,@JsonKey(includeIfNull: false) String? storeId,@JsonKey(includeIfNull: false) String? color
});




}
/// @nodoc
class _$ShoppingListUpdateCopyWithImpl<$Res>
    implements $ShoppingListUpdateCopyWith<$Res> {
  _$ShoppingListUpdateCopyWithImpl(this._self, this._then);

  final ShoppingListUpdate _self;
  final $Res Function(ShoppingListUpdate) _then;

/// Create a copy of ShoppingListUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? description = freezed,Object? defaultCategory = freezed,Object? budget = freezed,Object? storeId = freezed,Object? color = freezed,}) {
  return _then(ShoppingListUpdate(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,defaultCategory: freezed == defaultCategory ? _self.defaultCategory : defaultCategory // ignore: cast_nullable_to_non_nullable
as String?,budget: freezed == budget ? _self.budget : budget // ignore: cast_nullable_to_non_nullable
as int?,storeId: freezed == storeId ? _self.storeId : storeId // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShoppingListUpdate].
extension ShoppingListUpdatePatterns on ShoppingListUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShoppingListUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShoppingListUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShoppingListUpdate value)  $default,){
final _that = this;
switch (_that) {
case _ShoppingListUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShoppingListUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _ShoppingListUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  String? description,  String? defaultCategory, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)  int? budget, @JsonKey(includeIfNull: false)  String? storeId, @JsonKey(includeIfNull: false)  String? color)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShoppingListUpdate() when $default != null:
return $default(_that.name,_that.description,_that.defaultCategory,_that.budget,_that.storeId,_that.color);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  String? description,  String? defaultCategory, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)  int? budget, @JsonKey(includeIfNull: false)  String? storeId, @JsonKey(includeIfNull: false)  String? color)  $default,) {final _that = this;
switch (_that) {
case _ShoppingListUpdate():
return $default(_that.name,_that.description,_that.defaultCategory,_that.budget,_that.storeId,_that.color);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  String? description,  String? defaultCategory, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)  int? budget, @JsonKey(includeIfNull: false)  String? storeId, @JsonKey(includeIfNull: false)  String? color)?  $default,) {final _that = this;
switch (_that) {
case _ShoppingListUpdate() when $default != null:
return $default(_that.name,_that.description,_that.defaultCategory,_that.budget,_that.storeId,_that.color);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShoppingListUpdate implements ShoppingListUpdate {
  const _ShoppingListUpdate({this.name, this.description, this.defaultCategory, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) this.budget, @JsonKey(includeIfNull: false) this.storeId, @JsonKey(includeIfNull: false) this.color});
  factory _ShoppingListUpdate.fromJson(Map<String, dynamic> json) => _$ShoppingListUpdateFromJson(json);

@override final  String? name;
@override final  String? description;
@override final  String? defaultCategory;
@override@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) final  int? budget;
/// Null keeps the current store, `''` clears it, an id sets it.
@override@JsonKey(includeIfNull: false) final  String? storeId;
/// Null keeps the current color, `''` clears it, `#rrggbb` sets it.
@override@JsonKey(includeIfNull: false) final  String? color;

/// Create a copy of ShoppingListUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShoppingListUpdateCopyWith<_ShoppingListUpdate> get copyWith => __$ShoppingListUpdateCopyWithImpl<_ShoppingListUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShoppingListUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShoppingListUpdate&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.defaultCategory, defaultCategory) || other.defaultCategory == defaultCategory)&&(identical(other.budget, budget) || other.budget == budget)&&(identical(other.storeId, storeId) || other.storeId == storeId)&&(identical(other.color, color) || other.color == color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,description,defaultCategory,budget,storeId,color);
}

@override
String toString() {
    return 'ShoppingListUpdate(name: $name, description: $description, defaultCategory: $defaultCategory, budget: $budget, storeId: $storeId, color: $color)';
}


}

/// @nodoc
abstract mixin class _$ShoppingListUpdateCopyWith<$Res> implements $ShoppingListUpdateCopyWith<$Res> {
  factory _$ShoppingListUpdateCopyWith(_ShoppingListUpdate value, $Res Function(_ShoppingListUpdate) _then) = __$ShoppingListUpdateCopyWithImpl;
@override @useResult
$Res call({
 String? name, String? description, String? defaultCategory,@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) int? budget,@JsonKey(includeIfNull: false) String? storeId,@JsonKey(includeIfNull: false) String? color
});




}
/// @nodoc
class __$ShoppingListUpdateCopyWithImpl<$Res>
    implements _$ShoppingListUpdateCopyWith<$Res> {
  __$ShoppingListUpdateCopyWithImpl(this._self, this._then);

  final _ShoppingListUpdate _self;
  final $Res Function(_ShoppingListUpdate) _then;

/// Create a copy of ShoppingListUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? description = freezed,Object? defaultCategory = freezed,Object? budget = freezed,Object? storeId = freezed,Object? color = freezed,}) {
  return _then(_ShoppingListUpdate(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,defaultCategory: freezed == defaultCategory ? _self.defaultCategory : defaultCategory // ignore: cast_nullable_to_non_nullable
as String?,budget: freezed == budget ? _self.budget : budget // ignore: cast_nullable_to_non_nullable
as int?,storeId: freezed == storeId ? _self.storeId : storeId // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ShoppingListOut {

 String get id; String get name; String get description;@JsonKey(fromJson: ShoppingListStatus.fromJson, toJson: _shoppingListStatusToJson) ShoppingListStatus get status;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get completedAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt; int get itemCount; int get checkedCount; String get defaultCategory; bool get isTemplate; String? get sourceTemplateId;@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int get budget;@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int get estimatedTotal;@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int get actualTotal; String? get storeId;/// `#rrggbb`; empty when the list has no color.
 String get color;
/// Create a copy of ShoppingListOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShoppingListOutCopyWith<ShoppingListOut> get copyWith => _$ShoppingListOutCopyWithImpl<ShoppingListOut>(this as ShoppingListOut, _$identity);

  /// Serializes this ShoppingListOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShoppingListOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShoppingListOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.completedAt, _this.completedAt) || other.completedAt == _this.completedAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.itemCount, _this.itemCount) || other.itemCount == _this.itemCount)&&(identical(other.checkedCount, _this.checkedCount) || other.checkedCount == _this.checkedCount)&&(identical(other.defaultCategory, _this.defaultCategory) || other.defaultCategory == _this.defaultCategory)&&(identical(other.isTemplate, _this.isTemplate) || other.isTemplate == _this.isTemplate)&&(identical(other.sourceTemplateId, _this.sourceTemplateId) || other.sourceTemplateId == _this.sourceTemplateId)&&(identical(other.budget, _this.budget) || other.budget == _this.budget)&&(identical(other.estimatedTotal, _this.estimatedTotal) || other.estimatedTotal == _this.estimatedTotal)&&(identical(other.actualTotal, _this.actualTotal) || other.actualTotal == _this.actualTotal)&&(identical(other.storeId, _this.storeId) || other.storeId == _this.storeId)&&(identical(other.color, _this.color) || other.color == _this.color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShoppingListOut;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.status,_this.completedAt,_this.createdAt,_this.updatedAt,_this.itemCount,_this.checkedCount,_this.defaultCategory,_this.isTemplate,_this.sourceTemplateId,_this.budget,_this.estimatedTotal,_this.actualTotal,_this.storeId,_this.color);
}

@override
String toString() {
  final _this = this as ShoppingListOut;
  return 'ShoppingListOut(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, status: ${_this.status}, completedAt: ${_this.completedAt}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, itemCount: ${_this.itemCount}, checkedCount: ${_this.checkedCount}, defaultCategory: ${_this.defaultCategory}, isTemplate: ${_this.isTemplate}, sourceTemplateId: ${_this.sourceTemplateId}, budget: ${_this.budget}, estimatedTotal: ${_this.estimatedTotal}, actualTotal: ${_this.actualTotal}, storeId: ${_this.storeId}, color: ${_this.color})';
}


}

/// @nodoc
abstract mixin class $ShoppingListOutCopyWith<$Res>  {
  factory $ShoppingListOutCopyWith(ShoppingListOut value, $Res Function(ShoppingListOut) _then) = _$ShoppingListOutCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description,@JsonKey(fromJson: ShoppingListStatus.fromJson, toJson: _shoppingListStatusToJson) ShoppingListStatus status,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? completedAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt, int itemCount, int checkedCount, String defaultCategory, bool isTemplate, String? sourceTemplateId,@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int budget,@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int estimatedTotal,@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int actualTotal, String? storeId, String color
});




}
/// @nodoc
class _$ShoppingListOutCopyWithImpl<$Res>
    implements $ShoppingListOutCopyWith<$Res> {
  _$ShoppingListOutCopyWithImpl(this._self, this._then);

  final ShoppingListOut _self;
  final $Res Function(ShoppingListOut) _then;

/// Create a copy of ShoppingListOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? status = null,Object? completedAt = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? itemCount = null,Object? checkedCount = null,Object? defaultCategory = null,Object? isTemplate = null,Object? sourceTemplateId = freezed,Object? budget = null,Object? estimatedTotal = null,Object? actualTotal = null,Object? storeId = freezed,Object? color = null,}) {
  return _then(ShoppingListOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ShoppingListStatus,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,checkedCount: null == checkedCount ? _self.checkedCount : checkedCount // ignore: cast_nullable_to_non_nullable
as int,defaultCategory: null == defaultCategory ? _self.defaultCategory : defaultCategory // ignore: cast_nullable_to_non_nullable
as String,isTemplate: null == isTemplate ? _self.isTemplate : isTemplate // ignore: cast_nullable_to_non_nullable
as bool,sourceTemplateId: freezed == sourceTemplateId ? _self.sourceTemplateId : sourceTemplateId // ignore: cast_nullable_to_non_nullable
as String?,budget: null == budget ? _self.budget : budget // ignore: cast_nullable_to_non_nullable
as int,estimatedTotal: null == estimatedTotal ? _self.estimatedTotal : estimatedTotal // ignore: cast_nullable_to_non_nullable
as int,actualTotal: null == actualTotal ? _self.actualTotal : actualTotal // ignore: cast_nullable_to_non_nullable
as int,storeId: freezed == storeId ? _self.storeId : storeId // ignore: cast_nullable_to_non_nullable
as String?,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ShoppingListOut].
extension ShoppingListOutPatterns on ShoppingListOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShoppingListOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShoppingListOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShoppingListOut value)  $default,){
final _that = this;
switch (_that) {
case _ShoppingListOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShoppingListOut value)?  $default,){
final _that = this;
switch (_that) {
case _ShoppingListOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description, @JsonKey(fromJson: ShoppingListStatus.fromJson, toJson: _shoppingListStatusToJson)  ShoppingListStatus status, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? completedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt,  int itemCount,  int checkedCount,  String defaultCategory,  bool isTemplate,  String? sourceTemplateId, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int budget, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int estimatedTotal, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int actualTotal,  String? storeId,  String color)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShoppingListOut() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.status,_that.completedAt,_that.createdAt,_that.updatedAt,_that.itemCount,_that.checkedCount,_that.defaultCategory,_that.isTemplate,_that.sourceTemplateId,_that.budget,_that.estimatedTotal,_that.actualTotal,_that.storeId,_that.color);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description, @JsonKey(fromJson: ShoppingListStatus.fromJson, toJson: _shoppingListStatusToJson)  ShoppingListStatus status, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? completedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt,  int itemCount,  int checkedCount,  String defaultCategory,  bool isTemplate,  String? sourceTemplateId, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int budget, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int estimatedTotal, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int actualTotal,  String? storeId,  String color)  $default,) {final _that = this;
switch (_that) {
case _ShoppingListOut():
return $default(_that.id,_that.name,_that.description,_that.status,_that.completedAt,_that.createdAt,_that.updatedAt,_that.itemCount,_that.checkedCount,_that.defaultCategory,_that.isTemplate,_that.sourceTemplateId,_that.budget,_that.estimatedTotal,_that.actualTotal,_that.storeId,_that.color);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description, @JsonKey(fromJson: ShoppingListStatus.fromJson, toJson: _shoppingListStatusToJson)  ShoppingListStatus status, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? completedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt,  int itemCount,  int checkedCount,  String defaultCategory,  bool isTemplate,  String? sourceTemplateId, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int budget, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int estimatedTotal, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int actualTotal,  String? storeId,  String color)?  $default,) {final _that = this;
switch (_that) {
case _ShoppingListOut() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.status,_that.completedAt,_that.createdAt,_that.updatedAt,_that.itemCount,_that.checkedCount,_that.defaultCategory,_that.isTemplate,_that.sourceTemplateId,_that.budget,_that.estimatedTotal,_that.actualTotal,_that.storeId,_that.color);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ShoppingListOut implements ShoppingListOut {
  const _ShoppingListOut({required this.id, required this.name, this.description = '', @JsonKey(fromJson: ShoppingListStatus.fromJson, toJson: _shoppingListStatusToJson) required this.status, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.completedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt, this.itemCount = 0, this.checkedCount = 0, this.defaultCategory = '', this.isTemplate = false, this.sourceTemplateId, @JsonKey(fromJson: _intFromJson, toJson: _intToJson) this.budget = 0, @JsonKey(fromJson: _intFromJson, toJson: _intToJson) this.estimatedTotal = 0, @JsonKey(fromJson: _intFromJson, toJson: _intToJson) this.actualTotal = 0, this.storeId, this.color = ''});
  factory _ShoppingListOut.fromJson(Map<String, dynamic> json) => _$ShoppingListOutFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey() final  String description;
@override@JsonKey(fromJson: ShoppingListStatus.fromJson, toJson: _shoppingListStatusToJson) final  ShoppingListStatus status;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? completedAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;
@override@JsonKey() final  int itemCount;
@override@JsonKey() final  int checkedCount;
@override@JsonKey() final  String defaultCategory;
@override@JsonKey() final  bool isTemplate;
@override final  String? sourceTemplateId;
@override@JsonKey(fromJson: _intFromJson, toJson: _intToJson) final  int budget;
@override@JsonKey(fromJson: _intFromJson, toJson: _intToJson) final  int estimatedTotal;
@override@JsonKey(fromJson: _intFromJson, toJson: _intToJson) final  int actualTotal;
@override final  String? storeId;
/// `#rrggbb`; empty when the list has no color.
@override@JsonKey() final  String color;

/// Create a copy of ShoppingListOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShoppingListOutCopyWith<_ShoppingListOut> get copyWith => __$ShoppingListOutCopyWithImpl<_ShoppingListOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShoppingListOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShoppingListOut&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.status, status) || other.status == status)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.itemCount, itemCount) || other.itemCount == itemCount)&&(identical(other.checkedCount, checkedCount) || other.checkedCount == checkedCount)&&(identical(other.defaultCategory, defaultCategory) || other.defaultCategory == defaultCategory)&&(identical(other.isTemplate, isTemplate) || other.isTemplate == isTemplate)&&(identical(other.sourceTemplateId, sourceTemplateId) || other.sourceTemplateId == sourceTemplateId)&&(identical(other.budget, budget) || other.budget == budget)&&(identical(other.estimatedTotal, estimatedTotal) || other.estimatedTotal == estimatedTotal)&&(identical(other.actualTotal, actualTotal) || other.actualTotal == actualTotal)&&(identical(other.storeId, storeId) || other.storeId == storeId)&&(identical(other.color, color) || other.color == color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,status,completedAt,createdAt,updatedAt,itemCount,checkedCount,defaultCategory,isTemplate,sourceTemplateId,budget,estimatedTotal,actualTotal,storeId,color);
}

@override
String toString() {
    return 'ShoppingListOut(id: $id, name: $name, description: $description, status: $status, completedAt: $completedAt, createdAt: $createdAt, updatedAt: $updatedAt, itemCount: $itemCount, checkedCount: $checkedCount, defaultCategory: $defaultCategory, isTemplate: $isTemplate, sourceTemplateId: $sourceTemplateId, budget: $budget, estimatedTotal: $estimatedTotal, actualTotal: $actualTotal, storeId: $storeId, color: $color)';
}


}

/// @nodoc
abstract mixin class _$ShoppingListOutCopyWith<$Res> implements $ShoppingListOutCopyWith<$Res> {
  factory _$ShoppingListOutCopyWith(_ShoppingListOut value, $Res Function(_ShoppingListOut) _then) = __$ShoppingListOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description,@JsonKey(fromJson: ShoppingListStatus.fromJson, toJson: _shoppingListStatusToJson) ShoppingListStatus status,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? completedAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt, int itemCount, int checkedCount, String defaultCategory, bool isTemplate, String? sourceTemplateId,@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int budget,@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int estimatedTotal,@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int actualTotal, String? storeId, String color
});




}
/// @nodoc
class __$ShoppingListOutCopyWithImpl<$Res>
    implements _$ShoppingListOutCopyWith<$Res> {
  __$ShoppingListOutCopyWithImpl(this._self, this._then);

  final _ShoppingListOut _self;
  final $Res Function(_ShoppingListOut) _then;

/// Create a copy of ShoppingListOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? status = null,Object? completedAt = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? itemCount = null,Object? checkedCount = null,Object? defaultCategory = null,Object? isTemplate = null,Object? sourceTemplateId = freezed,Object? budget = null,Object? estimatedTotal = null,Object? actualTotal = null,Object? storeId = freezed,Object? color = null,}) {
  return _then(_ShoppingListOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ShoppingListStatus,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,checkedCount: null == checkedCount ? _self.checkedCount : checkedCount // ignore: cast_nullable_to_non_nullable
as int,defaultCategory: null == defaultCategory ? _self.defaultCategory : defaultCategory // ignore: cast_nullable_to_non_nullable
as String,isTemplate: null == isTemplate ? _self.isTemplate : isTemplate // ignore: cast_nullable_to_non_nullable
as bool,sourceTemplateId: freezed == sourceTemplateId ? _self.sourceTemplateId : sourceTemplateId // ignore: cast_nullable_to_non_nullable
as String?,budget: null == budget ? _self.budget : budget // ignore: cast_nullable_to_non_nullable
as int,estimatedTotal: null == estimatedTotal ? _self.estimatedTotal : estimatedTotal // ignore: cast_nullable_to_non_nullable
as int,actualTotal: null == actualTotal ? _self.actualTotal : actualTotal // ignore: cast_nullable_to_non_nullable
as int,storeId: freezed == storeId ? _self.storeId : storeId // ignore: cast_nullable_to_non_nullable
as String?,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ShoppingListQuery {

@JsonKey(fromJson: _nullableShoppingListStatusFromJson, toJson: _nullableShoppingListStatusToJson) ShoppingListStatus? get status;@JsonKey(name: 'isTemplate') bool? get isTemplate; String? get storeId;
/// Create a copy of ShoppingListQuery
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShoppingListQueryCopyWith<ShoppingListQuery> get copyWith => _$ShoppingListQueryCopyWithImpl<ShoppingListQuery>(this as ShoppingListQuery, _$identity);

  /// Serializes this ShoppingListQuery to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShoppingListQuery;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShoppingListQuery&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.isTemplate, _this.isTemplate) || other.isTemplate == _this.isTemplate)&&(identical(other.storeId, _this.storeId) || other.storeId == _this.storeId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShoppingListQuery;
  return Object.hash(runtimeType,_this.status,_this.isTemplate,_this.storeId);
}

@override
String toString() {
  final _this = this as ShoppingListQuery;
  return 'ShoppingListQuery(status: ${_this.status}, isTemplate: ${_this.isTemplate}, storeId: ${_this.storeId})';
}


}

/// @nodoc
abstract mixin class $ShoppingListQueryCopyWith<$Res>  {
  factory $ShoppingListQueryCopyWith(ShoppingListQuery value, $Res Function(ShoppingListQuery) _then) = _$ShoppingListQueryCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _nullableShoppingListStatusFromJson, toJson: _nullableShoppingListStatusToJson) ShoppingListStatus? status,@JsonKey(name: 'isTemplate') bool? isTemplate, String? storeId
});




}
/// @nodoc
class _$ShoppingListQueryCopyWithImpl<$Res>
    implements $ShoppingListQueryCopyWith<$Res> {
  _$ShoppingListQueryCopyWithImpl(this._self, this._then);

  final ShoppingListQuery _self;
  final $Res Function(ShoppingListQuery) _then;

/// Create a copy of ShoppingListQuery
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = freezed,Object? isTemplate = freezed,Object? storeId = freezed,}) {
  return _then(ShoppingListQuery(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ShoppingListStatus?,isTemplate: freezed == isTemplate ? _self.isTemplate : isTemplate // ignore: cast_nullable_to_non_nullable
as bool?,storeId: freezed == storeId ? _self.storeId : storeId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShoppingListQuery].
extension ShoppingListQueryPatterns on ShoppingListQuery {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShoppingListQuery value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShoppingListQuery() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShoppingListQuery value)  $default,){
final _that = this;
switch (_that) {
case _ShoppingListQuery():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShoppingListQuery value)?  $default,){
final _that = this;
switch (_that) {
case _ShoppingListQuery() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _nullableShoppingListStatusFromJson, toJson: _nullableShoppingListStatusToJson)  ShoppingListStatus? status, @JsonKey(name: 'isTemplate')  bool? isTemplate,  String? storeId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShoppingListQuery() when $default != null:
return $default(_that.status,_that.isTemplate,_that.storeId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _nullableShoppingListStatusFromJson, toJson: _nullableShoppingListStatusToJson)  ShoppingListStatus? status, @JsonKey(name: 'isTemplate')  bool? isTemplate,  String? storeId)  $default,) {final _that = this;
switch (_that) {
case _ShoppingListQuery():
return $default(_that.status,_that.isTemplate,_that.storeId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _nullableShoppingListStatusFromJson, toJson: _nullableShoppingListStatusToJson)  ShoppingListStatus? status, @JsonKey(name: 'isTemplate')  bool? isTemplate,  String? storeId)?  $default,) {final _that = this;
switch (_that) {
case _ShoppingListQuery() when $default != null:
return $default(_that.status,_that.isTemplate,_that.storeId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShoppingListQuery extends ShoppingListQuery {
  const _ShoppingListQuery({@JsonKey(fromJson: _nullableShoppingListStatusFromJson, toJson: _nullableShoppingListStatusToJson) this.status, @JsonKey(name: 'isTemplate') this.isTemplate, this.storeId}): super._();
  factory _ShoppingListQuery.fromJson(Map<String, dynamic> json) => _$ShoppingListQueryFromJson(json);

@override@JsonKey(fromJson: _nullableShoppingListStatusFromJson, toJson: _nullableShoppingListStatusToJson) final  ShoppingListStatus? status;
@override@JsonKey(name: 'isTemplate') final  bool? isTemplate;
@override final  String? storeId;

/// Create a copy of ShoppingListQuery
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShoppingListQueryCopyWith<_ShoppingListQuery> get copyWith => __$ShoppingListQueryCopyWithImpl<_ShoppingListQuery>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShoppingListQueryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShoppingListQuery&&(identical(other.status, status) || other.status == status)&&(identical(other.isTemplate, isTemplate) || other.isTemplate == isTemplate)&&(identical(other.storeId, storeId) || other.storeId == storeId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status,isTemplate,storeId);
}

@override
String toString() {
    return 'ShoppingListQuery(status: $status, isTemplate: $isTemplate, storeId: $storeId)';
}


}

/// @nodoc
abstract mixin class _$ShoppingListQueryCopyWith<$Res> implements $ShoppingListQueryCopyWith<$Res> {
  factory _$ShoppingListQueryCopyWith(_ShoppingListQuery value, $Res Function(_ShoppingListQuery) _then) = __$ShoppingListQueryCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _nullableShoppingListStatusFromJson, toJson: _nullableShoppingListStatusToJson) ShoppingListStatus? status,@JsonKey(name: 'isTemplate') bool? isTemplate, String? storeId
});




}
/// @nodoc
class __$ShoppingListQueryCopyWithImpl<$Res>
    implements _$ShoppingListQueryCopyWith<$Res> {
  __$ShoppingListQueryCopyWithImpl(this._self, this._then);

  final _ShoppingListQuery _self;
  final $Res Function(_ShoppingListQuery) _then;

/// Create a copy of ShoppingListQuery
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = freezed,Object? isTemplate = freezed,Object? storeId = freezed,}) {
  return _then(_ShoppingListQuery(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ShoppingListStatus?,isTemplate: freezed == isTemplate ? _self.isTemplate : isTemplate // ignore: cast_nullable_to_non_nullable
as bool?,storeId: freezed == storeId ? _self.storeId : storeId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ShoppingItemCreate {

 String get name;@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int get quantity; String get unit; String get notes; String get category; String? get foodItemId; String? get suppliesItemId; List<String> get storeIds;@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) int? get estimatedPrice;
/// Create a copy of ShoppingItemCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShoppingItemCreateCopyWith<ShoppingItemCreate> get copyWith => _$ShoppingItemCreateCopyWithImpl<ShoppingItemCreate>(this as ShoppingItemCreate, _$identity);

  /// Serializes this ShoppingItemCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShoppingItemCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShoppingItemCreate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.foodItemId, _this.foodItemId) || other.foodItemId == _this.foodItemId)&&(identical(other.suppliesItemId, _this.suppliesItemId) || other.suppliesItemId == _this.suppliesItemId)&&const DeepCollectionEquality().equals(other.storeIds, _this.storeIds)&&(identical(other.estimatedPrice, _this.estimatedPrice) || other.estimatedPrice == _this.estimatedPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShoppingItemCreate;
  return Object.hash(runtimeType,_this.name,_this.quantity,_this.unit,_this.notes,_this.category,_this.foodItemId,_this.suppliesItemId,const DeepCollectionEquality().hash(_this.storeIds),_this.estimatedPrice);
}

@override
String toString() {
  final _this = this as ShoppingItemCreate;
  return 'ShoppingItemCreate(name: ${_this.name}, quantity: ${_this.quantity}, unit: ${_this.unit}, notes: ${_this.notes}, category: ${_this.category}, foodItemId: ${_this.foodItemId}, suppliesItemId: ${_this.suppliesItemId}, storeIds: ${_this.storeIds}, estimatedPrice: ${_this.estimatedPrice})';
}


}

/// @nodoc
abstract mixin class $ShoppingItemCreateCopyWith<$Res>  {
  factory $ShoppingItemCreateCopyWith(ShoppingItemCreate value, $Res Function(ShoppingItemCreate) _then) = _$ShoppingItemCreateCopyWithImpl;
@useResult
$Res call({
 String name,@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int quantity, String unit, String notes, String category, String? foodItemId, String? suppliesItemId, List<String> storeIds,@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) int? estimatedPrice
});




}
/// @nodoc
class _$ShoppingItemCreateCopyWithImpl<$Res>
    implements $ShoppingItemCreateCopyWith<$Res> {
  _$ShoppingItemCreateCopyWithImpl(this._self, this._then);

  final ShoppingItemCreate _self;
  final $Res Function(ShoppingItemCreate) _then;

/// Create a copy of ShoppingItemCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? quantity = null,Object? unit = null,Object? notes = null,Object? category = null,Object? foodItemId = freezed,Object? suppliesItemId = freezed,Object? storeIds = null,Object? estimatedPrice = freezed,}) {
  return _then(ShoppingItemCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,foodItemId: freezed == foodItemId ? _self.foodItemId : foodItemId // ignore: cast_nullable_to_non_nullable
as String?,suppliesItemId: freezed == suppliesItemId ? _self.suppliesItemId : suppliesItemId // ignore: cast_nullable_to_non_nullable
as String?,storeIds: null == storeIds ? _self.storeIds : storeIds // ignore: cast_nullable_to_non_nullable
as List<String>,estimatedPrice: freezed == estimatedPrice ? _self.estimatedPrice : estimatedPrice // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShoppingItemCreate].
extension ShoppingItemCreatePatterns on ShoppingItemCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShoppingItemCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShoppingItemCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShoppingItemCreate value)  $default,){
final _that = this;
switch (_that) {
case _ShoppingItemCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShoppingItemCreate value)?  $default,){
final _that = this;
switch (_that) {
case _ShoppingItemCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int quantity,  String unit,  String notes,  String category,  String? foodItemId,  String? suppliesItemId,  List<String> storeIds, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)  int? estimatedPrice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShoppingItemCreate() when $default != null:
return $default(_that.name,_that.quantity,_that.unit,_that.notes,_that.category,_that.foodItemId,_that.suppliesItemId,_that.storeIds,_that.estimatedPrice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int quantity,  String unit,  String notes,  String category,  String? foodItemId,  String? suppliesItemId,  List<String> storeIds, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)  int? estimatedPrice)  $default,) {final _that = this;
switch (_that) {
case _ShoppingItemCreate():
return $default(_that.name,_that.quantity,_that.unit,_that.notes,_that.category,_that.foodItemId,_that.suppliesItemId,_that.storeIds,_that.estimatedPrice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int quantity,  String unit,  String notes,  String category,  String? foodItemId,  String? suppliesItemId,  List<String> storeIds, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)  int? estimatedPrice)?  $default,) {final _that = this;
switch (_that) {
case _ShoppingItemCreate() when $default != null:
return $default(_that.name,_that.quantity,_that.unit,_that.notes,_that.category,_that.foodItemId,_that.suppliesItemId,_that.storeIds,_that.estimatedPrice);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShoppingItemCreate implements ShoppingItemCreate {
  const _ShoppingItemCreate({required this.name, @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required this.quantity, required this.unit, this.notes = '', this.category = 'food', this.foodItemId, this.suppliesItemId,  List<String> storeIds = const <String>[], @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) this.estimatedPrice}): _storeIds = storeIds;
  factory _ShoppingItemCreate.fromJson(Map<String, dynamic> json) => _$ShoppingItemCreateFromJson(json);

@override final  String name;
@override@JsonKey(fromJson: _intFromJson, toJson: _intToJson) final  int quantity;
@override final  String unit;
@override@JsonKey() final  String notes;
@override@JsonKey() final  String category;
@override final  String? foodItemId;
@override final  String? suppliesItemId;
 final  List<String> _storeIds;
@override@JsonKey() List<String> get storeIds {
  if (_storeIds is EqualUnmodifiableListView) return _storeIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_storeIds);
}

@override@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) final  int? estimatedPrice;

/// Create a copy of ShoppingItemCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShoppingItemCreateCopyWith<_ShoppingItemCreate> get copyWith => __$ShoppingItemCreateCopyWithImpl<_ShoppingItemCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShoppingItemCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShoppingItemCreate&&(identical(other.name, name) || other.name == name)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.category, category) || other.category == category)&&(identical(other.foodItemId, foodItemId) || other.foodItemId == foodItemId)&&(identical(other.suppliesItemId, suppliesItemId) || other.suppliesItemId == suppliesItemId)&&const DeepCollectionEquality().equals(other.storeIds, _storeIds)&&(identical(other.estimatedPrice, estimatedPrice) || other.estimatedPrice == estimatedPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,quantity,unit,notes,category,foodItemId,suppliesItemId,const DeepCollectionEquality().hash(_storeIds),estimatedPrice);
}

@override
String toString() {
    return 'ShoppingItemCreate(name: $name, quantity: $quantity, unit: $unit, notes: $notes, category: $category, foodItemId: $foodItemId, suppliesItemId: $suppliesItemId, storeIds: $storeIds, estimatedPrice: $estimatedPrice)';
}


}

/// @nodoc
abstract mixin class _$ShoppingItemCreateCopyWith<$Res> implements $ShoppingItemCreateCopyWith<$Res> {
  factory _$ShoppingItemCreateCopyWith(_ShoppingItemCreate value, $Res Function(_ShoppingItemCreate) _then) = __$ShoppingItemCreateCopyWithImpl;
@override @useResult
$Res call({
 String name,@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int quantity, String unit, String notes, String category, String? foodItemId, String? suppliesItemId, List<String> storeIds,@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) int? estimatedPrice
});




}
/// @nodoc
class __$ShoppingItemCreateCopyWithImpl<$Res>
    implements _$ShoppingItemCreateCopyWith<$Res> {
  __$ShoppingItemCreateCopyWithImpl(this._self, this._then);

  final _ShoppingItemCreate _self;
  final $Res Function(_ShoppingItemCreate) _then;

/// Create a copy of ShoppingItemCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? quantity = null,Object? unit = null,Object? notes = null,Object? category = null,Object? foodItemId = freezed,Object? suppliesItemId = freezed,Object? storeIds = null,Object? estimatedPrice = freezed,}) {
  return _then(_ShoppingItemCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,foodItemId: freezed == foodItemId ? _self.foodItemId : foodItemId // ignore: cast_nullable_to_non_nullable
as String?,suppliesItemId: freezed == suppliesItemId ? _self.suppliesItemId : suppliesItemId // ignore: cast_nullable_to_non_nullable
as String?,storeIds: null == storeIds ? _self._storeIds : storeIds // ignore: cast_nullable_to_non_nullable
as List<String>,estimatedPrice: freezed == estimatedPrice ? _self.estimatedPrice : estimatedPrice // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$ShoppingItemUpdate {

 String? get name;@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) int? get quantity; String? get unit; String? get notes; String? get category; String? get foodItemId; String? get suppliesItemId; List<String>? get storeIds;@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) int? get estimatedPrice;@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) int? get actualPrice;@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) int? get actualQuantity;
/// Create a copy of ShoppingItemUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShoppingItemUpdateCopyWith<ShoppingItemUpdate> get copyWith => _$ShoppingItemUpdateCopyWithImpl<ShoppingItemUpdate>(this as ShoppingItemUpdate, _$identity);

  /// Serializes this ShoppingItemUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShoppingItemUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShoppingItemUpdate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.foodItemId, _this.foodItemId) || other.foodItemId == _this.foodItemId)&&(identical(other.suppliesItemId, _this.suppliesItemId) || other.suppliesItemId == _this.suppliesItemId)&&const DeepCollectionEquality().equals(other.storeIds, _this.storeIds)&&(identical(other.estimatedPrice, _this.estimatedPrice) || other.estimatedPrice == _this.estimatedPrice)&&(identical(other.actualPrice, _this.actualPrice) || other.actualPrice == _this.actualPrice)&&(identical(other.actualQuantity, _this.actualQuantity) || other.actualQuantity == _this.actualQuantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShoppingItemUpdate;
  return Object.hash(runtimeType,_this.name,_this.quantity,_this.unit,_this.notes,_this.category,_this.foodItemId,_this.suppliesItemId,const DeepCollectionEquality().hash(_this.storeIds),_this.estimatedPrice,_this.actualPrice,_this.actualQuantity);
}

@override
String toString() {
  final _this = this as ShoppingItemUpdate;
  return 'ShoppingItemUpdate(name: ${_this.name}, quantity: ${_this.quantity}, unit: ${_this.unit}, notes: ${_this.notes}, category: ${_this.category}, foodItemId: ${_this.foodItemId}, suppliesItemId: ${_this.suppliesItemId}, storeIds: ${_this.storeIds}, estimatedPrice: ${_this.estimatedPrice}, actualPrice: ${_this.actualPrice}, actualQuantity: ${_this.actualQuantity})';
}


}

/// @nodoc
abstract mixin class $ShoppingItemUpdateCopyWith<$Res>  {
  factory $ShoppingItemUpdateCopyWith(ShoppingItemUpdate value, $Res Function(ShoppingItemUpdate) _then) = _$ShoppingItemUpdateCopyWithImpl;
@useResult
$Res call({
 String? name,@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) int? quantity, String? unit, String? notes, String? category, String? foodItemId, String? suppliesItemId, List<String>? storeIds,@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) int? estimatedPrice,@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) int? actualPrice,@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) int? actualQuantity
});




}
/// @nodoc
class _$ShoppingItemUpdateCopyWithImpl<$Res>
    implements $ShoppingItemUpdateCopyWith<$Res> {
  _$ShoppingItemUpdateCopyWithImpl(this._self, this._then);

  final ShoppingItemUpdate _self;
  final $Res Function(ShoppingItemUpdate) _then;

/// Create a copy of ShoppingItemUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? quantity = freezed,Object? unit = freezed,Object? notes = freezed,Object? category = freezed,Object? foodItemId = freezed,Object? suppliesItemId = freezed,Object? storeIds = freezed,Object? estimatedPrice = freezed,Object? actualPrice = freezed,Object? actualQuantity = freezed,}) {
  return _then(ShoppingItemUpdate(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,foodItemId: freezed == foodItemId ? _self.foodItemId : foodItemId // ignore: cast_nullable_to_non_nullable
as String?,suppliesItemId: freezed == suppliesItemId ? _self.suppliesItemId : suppliesItemId // ignore: cast_nullable_to_non_nullable
as String?,storeIds: freezed == storeIds ? _self.storeIds : storeIds // ignore: cast_nullable_to_non_nullable
as List<String>?,estimatedPrice: freezed == estimatedPrice ? _self.estimatedPrice : estimatedPrice // ignore: cast_nullable_to_non_nullable
as int?,actualPrice: freezed == actualPrice ? _self.actualPrice : actualPrice // ignore: cast_nullable_to_non_nullable
as int?,actualQuantity: freezed == actualQuantity ? _self.actualQuantity : actualQuantity // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShoppingItemUpdate].
extension ShoppingItemUpdatePatterns on ShoppingItemUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShoppingItemUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShoppingItemUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShoppingItemUpdate value)  $default,){
final _that = this;
switch (_that) {
case _ShoppingItemUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShoppingItemUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _ShoppingItemUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)  int? quantity,  String? unit,  String? notes,  String? category,  String? foodItemId,  String? suppliesItemId,  List<String>? storeIds, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)  int? estimatedPrice, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)  int? actualPrice, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)  int? actualQuantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShoppingItemUpdate() when $default != null:
return $default(_that.name,_that.quantity,_that.unit,_that.notes,_that.category,_that.foodItemId,_that.suppliesItemId,_that.storeIds,_that.estimatedPrice,_that.actualPrice,_that.actualQuantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)  int? quantity,  String? unit,  String? notes,  String? category,  String? foodItemId,  String? suppliesItemId,  List<String>? storeIds, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)  int? estimatedPrice, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)  int? actualPrice, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)  int? actualQuantity)  $default,) {final _that = this;
switch (_that) {
case _ShoppingItemUpdate():
return $default(_that.name,_that.quantity,_that.unit,_that.notes,_that.category,_that.foodItemId,_that.suppliesItemId,_that.storeIds,_that.estimatedPrice,_that.actualPrice,_that.actualQuantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)  int? quantity,  String? unit,  String? notes,  String? category,  String? foodItemId,  String? suppliesItemId,  List<String>? storeIds, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)  int? estimatedPrice, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)  int? actualPrice, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)  int? actualQuantity)?  $default,) {final _that = this;
switch (_that) {
case _ShoppingItemUpdate() when $default != null:
return $default(_that.name,_that.quantity,_that.unit,_that.notes,_that.category,_that.foodItemId,_that.suppliesItemId,_that.storeIds,_that.estimatedPrice,_that.actualPrice,_that.actualQuantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShoppingItemUpdate implements ShoppingItemUpdate {
  const _ShoppingItemUpdate({this.name, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) this.quantity, this.unit, this.notes, this.category, this.foodItemId, this.suppliesItemId,  List<String>? storeIds, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) this.estimatedPrice, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) this.actualPrice, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) this.actualQuantity}): _storeIds = storeIds;
  factory _ShoppingItemUpdate.fromJson(Map<String, dynamic> json) => _$ShoppingItemUpdateFromJson(json);

@override final  String? name;
@override@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) final  int? quantity;
@override final  String? unit;
@override final  String? notes;
@override final  String? category;
@override final  String? foodItemId;
@override final  String? suppliesItemId;
 final  List<String>? _storeIds;
@override List<String>? get storeIds {
  final value = _storeIds;
  if (value == null) return null;
  if (_storeIds is EqualUnmodifiableListView) return _storeIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) final  int? estimatedPrice;
@override@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) final  int? actualPrice;
@override@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) final  int? actualQuantity;

/// Create a copy of ShoppingItemUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShoppingItemUpdateCopyWith<_ShoppingItemUpdate> get copyWith => __$ShoppingItemUpdateCopyWithImpl<_ShoppingItemUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShoppingItemUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShoppingItemUpdate&&(identical(other.name, name) || other.name == name)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.category, category) || other.category == category)&&(identical(other.foodItemId, foodItemId) || other.foodItemId == foodItemId)&&(identical(other.suppliesItemId, suppliesItemId) || other.suppliesItemId == suppliesItemId)&&const DeepCollectionEquality().equals(other.storeIds, _storeIds)&&(identical(other.estimatedPrice, estimatedPrice) || other.estimatedPrice == estimatedPrice)&&(identical(other.actualPrice, actualPrice) || other.actualPrice == actualPrice)&&(identical(other.actualQuantity, actualQuantity) || other.actualQuantity == actualQuantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,quantity,unit,notes,category,foodItemId,suppliesItemId,const DeepCollectionEquality().hash(_storeIds),estimatedPrice,actualPrice,actualQuantity);
}

@override
String toString() {
    return 'ShoppingItemUpdate(name: $name, quantity: $quantity, unit: $unit, notes: $notes, category: $category, foodItemId: $foodItemId, suppliesItemId: $suppliesItemId, storeIds: $storeIds, estimatedPrice: $estimatedPrice, actualPrice: $actualPrice, actualQuantity: $actualQuantity)';
}


}

/// @nodoc
abstract mixin class _$ShoppingItemUpdateCopyWith<$Res> implements $ShoppingItemUpdateCopyWith<$Res> {
  factory _$ShoppingItemUpdateCopyWith(_ShoppingItemUpdate value, $Res Function(_ShoppingItemUpdate) _then) = __$ShoppingItemUpdateCopyWithImpl;
@override @useResult
$Res call({
 String? name,@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) int? quantity, String? unit, String? notes, String? category, String? foodItemId, String? suppliesItemId, List<String>? storeIds,@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) int? estimatedPrice,@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) int? actualPrice,@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) int? actualQuantity
});




}
/// @nodoc
class __$ShoppingItemUpdateCopyWithImpl<$Res>
    implements _$ShoppingItemUpdateCopyWith<$Res> {
  __$ShoppingItemUpdateCopyWithImpl(this._self, this._then);

  final _ShoppingItemUpdate _self;
  final $Res Function(_ShoppingItemUpdate) _then;

/// Create a copy of ShoppingItemUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? quantity = freezed,Object? unit = freezed,Object? notes = freezed,Object? category = freezed,Object? foodItemId = freezed,Object? suppliesItemId = freezed,Object? storeIds = freezed,Object? estimatedPrice = freezed,Object? actualPrice = freezed,Object? actualQuantity = freezed,}) {
  return _then(_ShoppingItemUpdate(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,foodItemId: freezed == foodItemId ? _self.foodItemId : foodItemId // ignore: cast_nullable_to_non_nullable
as String?,suppliesItemId: freezed == suppliesItemId ? _self.suppliesItemId : suppliesItemId // ignore: cast_nullable_to_non_nullable
as String?,storeIds: freezed == storeIds ? _self._storeIds : storeIds // ignore: cast_nullable_to_non_nullable
as List<String>?,estimatedPrice: freezed == estimatedPrice ? _self.estimatedPrice : estimatedPrice // ignore: cast_nullable_to_non_nullable
as int?,actualPrice: freezed == actualPrice ? _self.actualPrice : actualPrice // ignore: cast_nullable_to_non_nullable
as int?,actualQuantity: freezed == actualQuantity ? _self.actualQuantity : actualQuantity // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$ShoppingItemOut {

 String get id; String get name;@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int get quantity; String get unit; bool get checked; String get origin; String get notes; String get category; String? get sourceItemId;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt; ShoppingFoodItemSummary? get foodItem; ShoppingSuppliesItemSummary? get suppliesItem; List<StoreOut> get stores;@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int get estimatedPrice;@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int get actualPrice;@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) int? get actualQuantity; String get photoPath;
/// Create a copy of ShoppingItemOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShoppingItemOutCopyWith<ShoppingItemOut> get copyWith => _$ShoppingItemOutCopyWithImpl<ShoppingItemOut>(this as ShoppingItemOut, _$identity);

  /// Serializes this ShoppingItemOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShoppingItemOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShoppingItemOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.checked, _this.checked) || other.checked == _this.checked)&&(identical(other.origin, _this.origin) || other.origin == _this.origin)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.sourceItemId, _this.sourceItemId) || other.sourceItemId == _this.sourceItemId)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.foodItem, _this.foodItem) || other.foodItem == _this.foodItem)&&(identical(other.suppliesItem, _this.suppliesItem) || other.suppliesItem == _this.suppliesItem)&&const DeepCollectionEquality().equals(other.stores, _this.stores)&&(identical(other.estimatedPrice, _this.estimatedPrice) || other.estimatedPrice == _this.estimatedPrice)&&(identical(other.actualPrice, _this.actualPrice) || other.actualPrice == _this.actualPrice)&&(identical(other.actualQuantity, _this.actualQuantity) || other.actualQuantity == _this.actualQuantity)&&(identical(other.photoPath, _this.photoPath) || other.photoPath == _this.photoPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShoppingItemOut;
  return Object.hash(runtimeType,_this.id,_this.name,_this.quantity,_this.unit,_this.checked,_this.origin,_this.notes,_this.category,_this.sourceItemId,_this.createdAt,_this.updatedAt,_this.foodItem,_this.suppliesItem,const DeepCollectionEquality().hash(_this.stores),_this.estimatedPrice,_this.actualPrice,_this.actualQuantity,_this.photoPath);
}

@override
String toString() {
  final _this = this as ShoppingItemOut;
  return 'ShoppingItemOut(id: ${_this.id}, name: ${_this.name}, quantity: ${_this.quantity}, unit: ${_this.unit}, checked: ${_this.checked}, origin: ${_this.origin}, notes: ${_this.notes}, category: ${_this.category}, sourceItemId: ${_this.sourceItemId}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, foodItem: ${_this.foodItem}, suppliesItem: ${_this.suppliesItem}, stores: ${_this.stores}, estimatedPrice: ${_this.estimatedPrice}, actualPrice: ${_this.actualPrice}, actualQuantity: ${_this.actualQuantity}, photoPath: ${_this.photoPath})';
}


}

/// @nodoc
abstract mixin class $ShoppingItemOutCopyWith<$Res>  {
  factory $ShoppingItemOutCopyWith(ShoppingItemOut value, $Res Function(ShoppingItemOut) _then) = _$ShoppingItemOutCopyWithImpl;
@useResult
$Res call({
 String id, String name,@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int quantity, String unit, bool checked, String origin, String notes, String category, String? sourceItemId,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt, ShoppingFoodItemSummary? foodItem, ShoppingSuppliesItemSummary? suppliesItem, List<StoreOut> stores,@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int estimatedPrice,@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int actualPrice,@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) int? actualQuantity, String photoPath
});


$ShoppingFoodItemSummaryCopyWith<$Res>? get foodItem;$ShoppingSuppliesItemSummaryCopyWith<$Res>? get suppliesItem;

}
/// @nodoc
class _$ShoppingItemOutCopyWithImpl<$Res>
    implements $ShoppingItemOutCopyWith<$Res> {
  _$ShoppingItemOutCopyWithImpl(this._self, this._then);

  final ShoppingItemOut _self;
  final $Res Function(ShoppingItemOut) _then;

/// Create a copy of ShoppingItemOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? quantity = null,Object? unit = null,Object? checked = null,Object? origin = null,Object? notes = null,Object? category = null,Object? sourceItemId = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? foodItem = freezed,Object? suppliesItem = freezed,Object? stores = null,Object? estimatedPrice = null,Object? actualPrice = null,Object? actualQuantity = freezed,Object? photoPath = null,}) {
  return _then(ShoppingItemOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,checked: null == checked ? _self.checked : checked // ignore: cast_nullable_to_non_nullable
as bool,origin: null == origin ? _self.origin : origin // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,sourceItemId: freezed == sourceItemId ? _self.sourceItemId : sourceItemId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,foodItem: freezed == foodItem ? _self.foodItem : foodItem // ignore: cast_nullable_to_non_nullable
as ShoppingFoodItemSummary?,suppliesItem: freezed == suppliesItem ? _self.suppliesItem : suppliesItem // ignore: cast_nullable_to_non_nullable
as ShoppingSuppliesItemSummary?,stores: null == stores ? _self.stores : stores // ignore: cast_nullable_to_non_nullable
as List<StoreOut>,estimatedPrice: null == estimatedPrice ? _self.estimatedPrice : estimatedPrice // ignore: cast_nullable_to_non_nullable
as int,actualPrice: null == actualPrice ? _self.actualPrice : actualPrice // ignore: cast_nullable_to_non_nullable
as int,actualQuantity: freezed == actualQuantity ? _self.actualQuantity : actualQuantity // ignore: cast_nullable_to_non_nullable
as int?,photoPath: null == photoPath ? _self.photoPath : photoPath // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of ShoppingItemOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShoppingFoodItemSummaryCopyWith<$Res>? get foodItem {
    if (_self.foodItem == null) {
    return null;
  }

  return $ShoppingFoodItemSummaryCopyWith<$Res>(_self.foodItem!, (value) {
    return _then(_self.copyWith(foodItem: value));
  });
}/// Create a copy of ShoppingItemOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShoppingSuppliesItemSummaryCopyWith<$Res>? get suppliesItem {
    if (_self.suppliesItem == null) {
    return null;
  }

  return $ShoppingSuppliesItemSummaryCopyWith<$Res>(_self.suppliesItem!, (value) {
    return _then(_self.copyWith(suppliesItem: value));
  });
}
}


/// Adds pattern-matching-related methods to [ShoppingItemOut].
extension ShoppingItemOutPatterns on ShoppingItemOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShoppingItemOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShoppingItemOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShoppingItemOut value)  $default,){
final _that = this;
switch (_that) {
case _ShoppingItemOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShoppingItemOut value)?  $default,){
final _that = this;
switch (_that) {
case _ShoppingItemOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int quantity,  String unit,  bool checked,  String origin,  String notes,  String category,  String? sourceItemId, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt,  ShoppingFoodItemSummary? foodItem,  ShoppingSuppliesItemSummary? suppliesItem,  List<StoreOut> stores, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int estimatedPrice, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int actualPrice, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)  int? actualQuantity,  String photoPath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShoppingItemOut() when $default != null:
return $default(_that.id,_that.name,_that.quantity,_that.unit,_that.checked,_that.origin,_that.notes,_that.category,_that.sourceItemId,_that.createdAt,_that.updatedAt,_that.foodItem,_that.suppliesItem,_that.stores,_that.estimatedPrice,_that.actualPrice,_that.actualQuantity,_that.photoPath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int quantity,  String unit,  bool checked,  String origin,  String notes,  String category,  String? sourceItemId, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt,  ShoppingFoodItemSummary? foodItem,  ShoppingSuppliesItemSummary? suppliesItem,  List<StoreOut> stores, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int estimatedPrice, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int actualPrice, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)  int? actualQuantity,  String photoPath)  $default,) {final _that = this;
switch (_that) {
case _ShoppingItemOut():
return $default(_that.id,_that.name,_that.quantity,_that.unit,_that.checked,_that.origin,_that.notes,_that.category,_that.sourceItemId,_that.createdAt,_that.updatedAt,_that.foodItem,_that.suppliesItem,_that.stores,_that.estimatedPrice,_that.actualPrice,_that.actualQuantity,_that.photoPath);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int quantity,  String unit,  bool checked,  String origin,  String notes,  String category,  String? sourceItemId, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt,  ShoppingFoodItemSummary? foodItem,  ShoppingSuppliesItemSummary? suppliesItem,  List<StoreOut> stores, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int estimatedPrice, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int actualPrice, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)  int? actualQuantity,  String photoPath)?  $default,) {final _that = this;
switch (_that) {
case _ShoppingItemOut() when $default != null:
return $default(_that.id,_that.name,_that.quantity,_that.unit,_that.checked,_that.origin,_that.notes,_that.category,_that.sourceItemId,_that.createdAt,_that.updatedAt,_that.foodItem,_that.suppliesItem,_that.stores,_that.estimatedPrice,_that.actualPrice,_that.actualQuantity,_that.photoPath);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ShoppingItemOut implements ShoppingItemOut {
  const _ShoppingItemOut({required this.id, required this.name, @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required this.quantity, required this.unit, required this.checked, this.origin = '', this.notes = '', this.category = 'food', this.sourceItemId, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt, this.foodItem, this.suppliesItem,  List<StoreOut> stores = const <StoreOut>[], @JsonKey(fromJson: _intFromJson, toJson: _intToJson) this.estimatedPrice = 0, @JsonKey(fromJson: _intFromJson, toJson: _intToJson) this.actualPrice = 0, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) this.actualQuantity, this.photoPath = ''}): _stores = stores;
  factory _ShoppingItemOut.fromJson(Map<String, dynamic> json) => _$ShoppingItemOutFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey(fromJson: _intFromJson, toJson: _intToJson) final  int quantity;
@override final  String unit;
@override final  bool checked;
@override@JsonKey() final  String origin;
@override@JsonKey() final  String notes;
@override@JsonKey() final  String category;
@override final  String? sourceItemId;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;
@override final  ShoppingFoodItemSummary? foodItem;
@override final  ShoppingSuppliesItemSummary? suppliesItem;
 final  List<StoreOut> _stores;
@override@JsonKey() List<StoreOut> get stores {
  if (_stores is EqualUnmodifiableListView) return _stores;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stores);
}

@override@JsonKey(fromJson: _intFromJson, toJson: _intToJson) final  int estimatedPrice;
@override@JsonKey(fromJson: _intFromJson, toJson: _intToJson) final  int actualPrice;
@override@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) final  int? actualQuantity;
@override@JsonKey() final  String photoPath;

/// Create a copy of ShoppingItemOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShoppingItemOutCopyWith<_ShoppingItemOut> get copyWith => __$ShoppingItemOutCopyWithImpl<_ShoppingItemOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShoppingItemOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShoppingItemOut&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.checked, checked) || other.checked == checked)&&(identical(other.origin, origin) || other.origin == origin)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.category, category) || other.category == category)&&(identical(other.sourceItemId, sourceItemId) || other.sourceItemId == sourceItemId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.foodItem, foodItem) || other.foodItem == foodItem)&&(identical(other.suppliesItem, suppliesItem) || other.suppliesItem == suppliesItem)&&const DeepCollectionEquality().equals(other.stores, _stores)&&(identical(other.estimatedPrice, estimatedPrice) || other.estimatedPrice == estimatedPrice)&&(identical(other.actualPrice, actualPrice) || other.actualPrice == actualPrice)&&(identical(other.actualQuantity, actualQuantity) || other.actualQuantity == actualQuantity)&&(identical(other.photoPath, photoPath) || other.photoPath == photoPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,quantity,unit,checked,origin,notes,category,sourceItemId,createdAt,updatedAt,foodItem,suppliesItem,const DeepCollectionEquality().hash(_stores),estimatedPrice,actualPrice,actualQuantity,photoPath);
}

@override
String toString() {
    return 'ShoppingItemOut(id: $id, name: $name, quantity: $quantity, unit: $unit, checked: $checked, origin: $origin, notes: $notes, category: $category, sourceItemId: $sourceItemId, createdAt: $createdAt, updatedAt: $updatedAt, foodItem: $foodItem, suppliesItem: $suppliesItem, stores: $stores, estimatedPrice: $estimatedPrice, actualPrice: $actualPrice, actualQuantity: $actualQuantity, photoPath: $photoPath)';
}


}

/// @nodoc
abstract mixin class _$ShoppingItemOutCopyWith<$Res> implements $ShoppingItemOutCopyWith<$Res> {
  factory _$ShoppingItemOutCopyWith(_ShoppingItemOut value, $Res Function(_ShoppingItemOut) _then) = __$ShoppingItemOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int quantity, String unit, bool checked, String origin, String notes, String category, String? sourceItemId,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt, ShoppingFoodItemSummary? foodItem, ShoppingSuppliesItemSummary? suppliesItem, List<StoreOut> stores,@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int estimatedPrice,@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int actualPrice,@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) int? actualQuantity, String photoPath
});


@override $ShoppingFoodItemSummaryCopyWith<$Res>? get foodItem;@override $ShoppingSuppliesItemSummaryCopyWith<$Res>? get suppliesItem;

}
/// @nodoc
class __$ShoppingItemOutCopyWithImpl<$Res>
    implements _$ShoppingItemOutCopyWith<$Res> {
  __$ShoppingItemOutCopyWithImpl(this._self, this._then);

  final _ShoppingItemOut _self;
  final $Res Function(_ShoppingItemOut) _then;

/// Create a copy of ShoppingItemOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? quantity = null,Object? unit = null,Object? checked = null,Object? origin = null,Object? notes = null,Object? category = null,Object? sourceItemId = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? foodItem = freezed,Object? suppliesItem = freezed,Object? stores = null,Object? estimatedPrice = null,Object? actualPrice = null,Object? actualQuantity = freezed,Object? photoPath = null,}) {
  return _then(_ShoppingItemOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,checked: null == checked ? _self.checked : checked // ignore: cast_nullable_to_non_nullable
as bool,origin: null == origin ? _self.origin : origin // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,sourceItemId: freezed == sourceItemId ? _self.sourceItemId : sourceItemId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,foodItem: freezed == foodItem ? _self.foodItem : foodItem // ignore: cast_nullable_to_non_nullable
as ShoppingFoodItemSummary?,suppliesItem: freezed == suppliesItem ? _self.suppliesItem : suppliesItem // ignore: cast_nullable_to_non_nullable
as ShoppingSuppliesItemSummary?,stores: null == stores ? _self._stores : stores // ignore: cast_nullable_to_non_nullable
as List<StoreOut>,estimatedPrice: null == estimatedPrice ? _self.estimatedPrice : estimatedPrice // ignore: cast_nullable_to_non_nullable
as int,actualPrice: null == actualPrice ? _self.actualPrice : actualPrice // ignore: cast_nullable_to_non_nullable
as int,actualQuantity: freezed == actualQuantity ? _self.actualQuantity : actualQuantity // ignore: cast_nullable_to_non_nullable
as int?,photoPath: null == photoPath ? _self.photoPath : photoPath // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of ShoppingItemOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShoppingFoodItemSummaryCopyWith<$Res>? get foodItem {
    if (_self.foodItem == null) {
    return null;
  }

  return $ShoppingFoodItemSummaryCopyWith<$Res>(_self.foodItem!, (value) {
    return _then(_self.copyWith(foodItem: value));
  });
}/// Create a copy of ShoppingItemOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShoppingSuppliesItemSummaryCopyWith<$Res>? get suppliesItem {
    if (_self.suppliesItem == null) {
    return null;
  }

  return $ShoppingSuppliesItemSummaryCopyWith<$Res>(_self.suppliesItem!, (value) {
    return _then(_self.copyWith(suppliesItem: value));
  });
}
}


/// @nodoc
mixin _$CompleteItemAction {

 String get shoppingItemId; String get action; String? get linkToId;
/// Create a copy of CompleteItemAction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CompleteItemActionCopyWith<CompleteItemAction> get copyWith => _$CompleteItemActionCopyWithImpl<CompleteItemAction>(this as CompleteItemAction, _$identity);

  /// Serializes this CompleteItemAction to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CompleteItemAction;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CompleteItemAction&&(identical(other.shoppingItemId, _this.shoppingItemId) || other.shoppingItemId == _this.shoppingItemId)&&(identical(other.action, _this.action) || other.action == _this.action)&&(identical(other.linkToId, _this.linkToId) || other.linkToId == _this.linkToId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CompleteItemAction;
  return Object.hash(runtimeType,_this.shoppingItemId,_this.action,_this.linkToId);
}

@override
String toString() {
  final _this = this as CompleteItemAction;
  return 'CompleteItemAction(shoppingItemId: ${_this.shoppingItemId}, action: ${_this.action}, linkToId: ${_this.linkToId})';
}


}

/// @nodoc
abstract mixin class $CompleteItemActionCopyWith<$Res>  {
  factory $CompleteItemActionCopyWith(CompleteItemAction value, $Res Function(CompleteItemAction) _then) = _$CompleteItemActionCopyWithImpl;
@useResult
$Res call({
 String shoppingItemId, String action, String? linkToId
});




}
/// @nodoc
class _$CompleteItemActionCopyWithImpl<$Res>
    implements $CompleteItemActionCopyWith<$Res> {
  _$CompleteItemActionCopyWithImpl(this._self, this._then);

  final CompleteItemAction _self;
  final $Res Function(CompleteItemAction) _then;

/// Create a copy of CompleteItemAction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? shoppingItemId = null,Object? action = null,Object? linkToId = freezed,}) {
  return _then(CompleteItemAction(
shoppingItemId: null == shoppingItemId ? _self.shoppingItemId : shoppingItemId // ignore: cast_nullable_to_non_nullable
as String,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,linkToId: freezed == linkToId ? _self.linkToId : linkToId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CompleteItemAction].
extension CompleteItemActionPatterns on CompleteItemAction {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CompleteItemAction value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CompleteItemAction() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CompleteItemAction value)  $default,){
final _that = this;
switch (_that) {
case _CompleteItemAction():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CompleteItemAction value)?  $default,){
final _that = this;
switch (_that) {
case _CompleteItemAction() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String shoppingItemId,  String action,  String? linkToId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CompleteItemAction() when $default != null:
return $default(_that.shoppingItemId,_that.action,_that.linkToId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String shoppingItemId,  String action,  String? linkToId)  $default,) {final _that = this;
switch (_that) {
case _CompleteItemAction():
return $default(_that.shoppingItemId,_that.action,_that.linkToId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String shoppingItemId,  String action,  String? linkToId)?  $default,) {final _that = this;
switch (_that) {
case _CompleteItemAction() when $default != null:
return $default(_that.shoppingItemId,_that.action,_that.linkToId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CompleteItemAction implements CompleteItemAction {
  const _CompleteItemAction({required this.shoppingItemId, required this.action, this.linkToId});
  factory _CompleteItemAction.fromJson(Map<String, dynamic> json) => _$CompleteItemActionFromJson(json);

@override final  String shoppingItemId;
@override final  String action;
@override final  String? linkToId;

/// Create a copy of CompleteItemAction
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CompleteItemActionCopyWith<_CompleteItemAction> get copyWith => __$CompleteItemActionCopyWithImpl<_CompleteItemAction>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CompleteItemActionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CompleteItemAction&&(identical(other.shoppingItemId, shoppingItemId) || other.shoppingItemId == shoppingItemId)&&(identical(other.action, action) || other.action == action)&&(identical(other.linkToId, linkToId) || other.linkToId == linkToId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,shoppingItemId,action,linkToId);
}

@override
String toString() {
    return 'CompleteItemAction(shoppingItemId: $shoppingItemId, action: $action, linkToId: $linkToId)';
}


}

/// @nodoc
abstract mixin class _$CompleteItemActionCopyWith<$Res> implements $CompleteItemActionCopyWith<$Res> {
  factory _$CompleteItemActionCopyWith(_CompleteItemAction value, $Res Function(_CompleteItemAction) _then) = __$CompleteItemActionCopyWithImpl;
@override @useResult
$Res call({
 String shoppingItemId, String action, String? linkToId
});




}
/// @nodoc
class __$CompleteItemActionCopyWithImpl<$Res>
    implements _$CompleteItemActionCopyWith<$Res> {
  __$CompleteItemActionCopyWithImpl(this._self, this._then);

  final _CompleteItemAction _self;
  final $Res Function(_CompleteItemAction) _then;

/// Create a copy of CompleteItemAction
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? shoppingItemId = null,Object? action = null,Object? linkToId = freezed,}) {
  return _then(_CompleteItemAction(
shoppingItemId: null == shoppingItemId ? _self.shoppingItemId : shoppingItemId // ignore: cast_nullable_to_non_nullable
as String,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,linkToId: freezed == linkToId ? _self.linkToId : linkToId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CompleteListRequest {

 List<CompleteItemAction> get itemActions;
/// Create a copy of CompleteListRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CompleteListRequestCopyWith<CompleteListRequest> get copyWith => _$CompleteListRequestCopyWithImpl<CompleteListRequest>(this as CompleteListRequest, _$identity);

  /// Serializes this CompleteListRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CompleteListRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CompleteListRequest&&const DeepCollectionEquality().equals(other.itemActions, _this.itemActions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CompleteListRequest;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.itemActions));
}

@override
String toString() {
  final _this = this as CompleteListRequest;
  return 'CompleteListRequest(itemActions: ${_this.itemActions})';
}


}

/// @nodoc
abstract mixin class $CompleteListRequestCopyWith<$Res>  {
  factory $CompleteListRequestCopyWith(CompleteListRequest value, $Res Function(CompleteListRequest) _then) = _$CompleteListRequestCopyWithImpl;
@useResult
$Res call({
 List<CompleteItemAction> itemActions
});




}
/// @nodoc
class _$CompleteListRequestCopyWithImpl<$Res>
    implements $CompleteListRequestCopyWith<$Res> {
  _$CompleteListRequestCopyWithImpl(this._self, this._then);

  final CompleteListRequest _self;
  final $Res Function(CompleteListRequest) _then;

/// Create a copy of CompleteListRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemActions = null,}) {
  return _then(CompleteListRequest(
itemActions: null == itemActions ? _self.itemActions : itemActions // ignore: cast_nullable_to_non_nullable
as List<CompleteItemAction>,
  ));
}

}


/// Adds pattern-matching-related methods to [CompleteListRequest].
extension CompleteListRequestPatterns on CompleteListRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CompleteListRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CompleteListRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CompleteListRequest value)  $default,){
final _that = this;
switch (_that) {
case _CompleteListRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CompleteListRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CompleteListRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CompleteItemAction> itemActions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CompleteListRequest() when $default != null:
return $default(_that.itemActions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CompleteItemAction> itemActions)  $default,) {final _that = this;
switch (_that) {
case _CompleteListRequest():
return $default(_that.itemActions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CompleteItemAction> itemActions)?  $default,) {final _that = this;
switch (_that) {
case _CompleteListRequest() when $default != null:
return $default(_that.itemActions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CompleteListRequest implements CompleteListRequest {
  const _CompleteListRequest({ List<CompleteItemAction> itemActions = const <CompleteItemAction>[]}): _itemActions = itemActions;
  factory _CompleteListRequest.fromJson(Map<String, dynamic> json) => _$CompleteListRequestFromJson(json);

 final  List<CompleteItemAction> _itemActions;
@override@JsonKey() List<CompleteItemAction> get itemActions {
  if (_itemActions is EqualUnmodifiableListView) return _itemActions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_itemActions);
}


/// Create a copy of CompleteListRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CompleteListRequestCopyWith<_CompleteListRequest> get copyWith => __$CompleteListRequestCopyWithImpl<_CompleteListRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CompleteListRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CompleteListRequest&&const DeepCollectionEquality().equals(other.itemActions, _itemActions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_itemActions));
}

@override
String toString() {
    return 'CompleteListRequest(itemActions: $itemActions)';
}


}

/// @nodoc
abstract mixin class _$CompleteListRequestCopyWith<$Res> implements $CompleteListRequestCopyWith<$Res> {
  factory _$CompleteListRequestCopyWith(_CompleteListRequest value, $Res Function(_CompleteListRequest) _then) = __$CompleteListRequestCopyWithImpl;
@override @useResult
$Res call({
 List<CompleteItemAction> itemActions
});




}
/// @nodoc
class __$CompleteListRequestCopyWithImpl<$Res>
    implements _$CompleteListRequestCopyWith<$Res> {
  __$CompleteListRequestCopyWithImpl(this._self, this._then);

  final _CompleteListRequest _self;
  final $Res Function(_CompleteListRequest) _then;

/// Create a copy of CompleteListRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemActions = null,}) {
  return _then(_CompleteListRequest(
itemActions: null == itemActions ? _self._itemActions : itemActions // ignore: cast_nullable_to_non_nullable
as List<CompleteItemAction>,
  ));
}


}


/// @nodoc
mixin _$ToggleItemRequest {

@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) int? get actualQuantity;@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) int? get actualPrice;
/// Create a copy of ToggleItemRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ToggleItemRequestCopyWith<ToggleItemRequest> get copyWith => _$ToggleItemRequestCopyWithImpl<ToggleItemRequest>(this as ToggleItemRequest, _$identity);

  /// Serializes this ToggleItemRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ToggleItemRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ToggleItemRequest&&(identical(other.actualQuantity, _this.actualQuantity) || other.actualQuantity == _this.actualQuantity)&&(identical(other.actualPrice, _this.actualPrice) || other.actualPrice == _this.actualPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ToggleItemRequest;
  return Object.hash(runtimeType,_this.actualQuantity,_this.actualPrice);
}

@override
String toString() {
  final _this = this as ToggleItemRequest;
  return 'ToggleItemRequest(actualQuantity: ${_this.actualQuantity}, actualPrice: ${_this.actualPrice})';
}


}

/// @nodoc
abstract mixin class $ToggleItemRequestCopyWith<$Res>  {
  factory $ToggleItemRequestCopyWith(ToggleItemRequest value, $Res Function(ToggleItemRequest) _then) = _$ToggleItemRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) int? actualQuantity,@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) int? actualPrice
});




}
/// @nodoc
class _$ToggleItemRequestCopyWithImpl<$Res>
    implements $ToggleItemRequestCopyWith<$Res> {
  _$ToggleItemRequestCopyWithImpl(this._self, this._then);

  final ToggleItemRequest _self;
  final $Res Function(ToggleItemRequest) _then;

/// Create a copy of ToggleItemRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? actualQuantity = freezed,Object? actualPrice = freezed,}) {
  return _then(ToggleItemRequest(
actualQuantity: freezed == actualQuantity ? _self.actualQuantity : actualQuantity // ignore: cast_nullable_to_non_nullable
as int?,actualPrice: freezed == actualPrice ? _self.actualPrice : actualPrice // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ToggleItemRequest].
extension ToggleItemRequestPatterns on ToggleItemRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ToggleItemRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ToggleItemRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ToggleItemRequest value)  $default,){
final _that = this;
switch (_that) {
case _ToggleItemRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ToggleItemRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ToggleItemRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)  int? actualQuantity, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)  int? actualPrice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ToggleItemRequest() when $default != null:
return $default(_that.actualQuantity,_that.actualPrice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)  int? actualQuantity, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)  int? actualPrice)  $default,) {final _that = this;
switch (_that) {
case _ToggleItemRequest():
return $default(_that.actualQuantity,_that.actualPrice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)  int? actualQuantity, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)  int? actualPrice)?  $default,) {final _that = this;
switch (_that) {
case _ToggleItemRequest() when $default != null:
return $default(_that.actualQuantity,_that.actualPrice);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ToggleItemRequest implements ToggleItemRequest {
  const _ToggleItemRequest({@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) this.actualQuantity, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) this.actualPrice});
  factory _ToggleItemRequest.fromJson(Map<String, dynamic> json) => _$ToggleItemRequestFromJson(json);

@override@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) final  int? actualQuantity;
@override@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) final  int? actualPrice;

/// Create a copy of ToggleItemRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ToggleItemRequestCopyWith<_ToggleItemRequest> get copyWith => __$ToggleItemRequestCopyWithImpl<_ToggleItemRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ToggleItemRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ToggleItemRequest&&(identical(other.actualQuantity, actualQuantity) || other.actualQuantity == actualQuantity)&&(identical(other.actualPrice, actualPrice) || other.actualPrice == actualPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,actualQuantity,actualPrice);
}

@override
String toString() {
    return 'ToggleItemRequest(actualQuantity: $actualQuantity, actualPrice: $actualPrice)';
}


}

/// @nodoc
abstract mixin class _$ToggleItemRequestCopyWith<$Res> implements $ToggleItemRequestCopyWith<$Res> {
  factory _$ToggleItemRequestCopyWith(_ToggleItemRequest value, $Res Function(_ToggleItemRequest) _then) = __$ToggleItemRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) int? actualQuantity,@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) int? actualPrice
});




}
/// @nodoc
class __$ToggleItemRequestCopyWithImpl<$Res>
    implements _$ToggleItemRequestCopyWith<$Res> {
  __$ToggleItemRequestCopyWithImpl(this._self, this._then);

  final _ToggleItemRequest _self;
  final $Res Function(_ToggleItemRequest) _then;

/// Create a copy of ToggleItemRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? actualQuantity = freezed,Object? actualPrice = freezed,}) {
  return _then(_ToggleItemRequest(
actualQuantity: freezed == actualQuantity ? _self.actualQuantity : actualQuantity // ignore: cast_nullable_to_non_nullable
as int?,actualPrice: freezed == actualPrice ? _self.actualPrice : actualPrice // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$SyncItemsRequest {

 List<String> get itemIds;
/// Create a copy of SyncItemsRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncItemsRequestCopyWith<SyncItemsRequest> get copyWith => _$SyncItemsRequestCopyWithImpl<SyncItemsRequest>(this as SyncItemsRequest, _$identity);

  /// Serializes this SyncItemsRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SyncItemsRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncItemsRequest&&const DeepCollectionEquality().equals(other.itemIds, _this.itemIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SyncItemsRequest;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.itemIds));
}

@override
String toString() {
  final _this = this as SyncItemsRequest;
  return 'SyncItemsRequest(itemIds: ${_this.itemIds})';
}


}

/// @nodoc
abstract mixin class $SyncItemsRequestCopyWith<$Res>  {
  factory $SyncItemsRequestCopyWith(SyncItemsRequest value, $Res Function(SyncItemsRequest) _then) = _$SyncItemsRequestCopyWithImpl;
@useResult
$Res call({
 List<String> itemIds
});




}
/// @nodoc
class _$SyncItemsRequestCopyWithImpl<$Res>
    implements $SyncItemsRequestCopyWith<$Res> {
  _$SyncItemsRequestCopyWithImpl(this._self, this._then);

  final SyncItemsRequest _self;
  final $Res Function(SyncItemsRequest) _then;

/// Create a copy of SyncItemsRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemIds = null,}) {
  return _then(SyncItemsRequest(
itemIds: null == itemIds ? _self.itemIds : itemIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncItemsRequest].
extension SyncItemsRequestPatterns on SyncItemsRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncItemsRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncItemsRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncItemsRequest value)  $default,){
final _that = this;
switch (_that) {
case _SyncItemsRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncItemsRequest value)?  $default,){
final _that = this;
switch (_that) {
case _SyncItemsRequest() when $default != null:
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
case _SyncItemsRequest() when $default != null:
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
case _SyncItemsRequest():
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
case _SyncItemsRequest() when $default != null:
return $default(_that.itemIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SyncItemsRequest implements SyncItemsRequest {
  const _SyncItemsRequest({required  List<String> itemIds}): _itemIds = itemIds;
  factory _SyncItemsRequest.fromJson(Map<String, dynamic> json) => _$SyncItemsRequestFromJson(json);

 final  List<String> _itemIds;
@override List<String> get itemIds {
  if (_itemIds is EqualUnmodifiableListView) return _itemIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_itemIds);
}


/// Create a copy of SyncItemsRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncItemsRequestCopyWith<_SyncItemsRequest> get copyWith => __$SyncItemsRequestCopyWithImpl<_SyncItemsRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SyncItemsRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncItemsRequest&&const DeepCollectionEquality().equals(other.itemIds, _itemIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_itemIds));
}

@override
String toString() {
    return 'SyncItemsRequest(itemIds: $itemIds)';
}


}

/// @nodoc
abstract mixin class _$SyncItemsRequestCopyWith<$Res> implements $SyncItemsRequestCopyWith<$Res> {
  factory _$SyncItemsRequestCopyWith(_SyncItemsRequest value, $Res Function(_SyncItemsRequest) _then) = __$SyncItemsRequestCopyWithImpl;
@override @useResult
$Res call({
 List<String> itemIds
});




}
/// @nodoc
class __$SyncItemsRequestCopyWithImpl<$Res>
    implements _$SyncItemsRequestCopyWith<$Res> {
  __$SyncItemsRequestCopyWithImpl(this._self, this._then);

  final _SyncItemsRequest _self;
  final $Res Function(_SyncItemsRequest) _then;

/// Create a copy of SyncItemsRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemIds = null,}) {
  return _then(_SyncItemsRequest(
itemIds: null == itemIds ? _self._itemIds : itemIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$SyncItemsResult {

 int get created; int get failed;
/// Create a copy of SyncItemsResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncItemsResultCopyWith<SyncItemsResult> get copyWith => _$SyncItemsResultCopyWithImpl<SyncItemsResult>(this as SyncItemsResult, _$identity);

  /// Serializes this SyncItemsResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SyncItemsResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncItemsResult&&(identical(other.created, _this.created) || other.created == _this.created)&&(identical(other.failed, _this.failed) || other.failed == _this.failed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SyncItemsResult;
  return Object.hash(runtimeType,_this.created,_this.failed);
}

@override
String toString() {
  final _this = this as SyncItemsResult;
  return 'SyncItemsResult(created: ${_this.created}, failed: ${_this.failed})';
}


}

/// @nodoc
abstract mixin class $SyncItemsResultCopyWith<$Res>  {
  factory $SyncItemsResultCopyWith(SyncItemsResult value, $Res Function(SyncItemsResult) _then) = _$SyncItemsResultCopyWithImpl;
@useResult
$Res call({
 int created, int failed
});




}
/// @nodoc
class _$SyncItemsResultCopyWithImpl<$Res>
    implements $SyncItemsResultCopyWith<$Res> {
  _$SyncItemsResultCopyWithImpl(this._self, this._then);

  final SyncItemsResult _self;
  final $Res Function(SyncItemsResult) _then;

/// Create a copy of SyncItemsResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? created = null,Object? failed = null,}) {
  return _then(SyncItemsResult(
created: null == created ? _self.created : created // ignore: cast_nullable_to_non_nullable
as int,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncItemsResult].
extension SyncItemsResultPatterns on SyncItemsResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncItemsResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncItemsResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncItemsResult value)  $default,){
final _that = this;
switch (_that) {
case _SyncItemsResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncItemsResult value)?  $default,){
final _that = this;
switch (_that) {
case _SyncItemsResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int created,  int failed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncItemsResult() when $default != null:
return $default(_that.created,_that.failed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int created,  int failed)  $default,) {final _that = this;
switch (_that) {
case _SyncItemsResult():
return $default(_that.created,_that.failed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int created,  int failed)?  $default,) {final _that = this;
switch (_that) {
case _SyncItemsResult() when $default != null:
return $default(_that.created,_that.failed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SyncItemsResult implements SyncItemsResult {
  const _SyncItemsResult({this.created = 0, this.failed = 0});
  factory _SyncItemsResult.fromJson(Map<String, dynamic> json) => _$SyncItemsResultFromJson(json);

@override@JsonKey() final  int created;
@override@JsonKey() final  int failed;

/// Create a copy of SyncItemsResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncItemsResultCopyWith<_SyncItemsResult> get copyWith => __$SyncItemsResultCopyWithImpl<_SyncItemsResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SyncItemsResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncItemsResult&&(identical(other.created, created) || other.created == created)&&(identical(other.failed, failed) || other.failed == failed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,created,failed);
}

@override
String toString() {
    return 'SyncItemsResult(created: $created, failed: $failed)';
}


}

/// @nodoc
abstract mixin class _$SyncItemsResultCopyWith<$Res> implements $SyncItemsResultCopyWith<$Res> {
  factory _$SyncItemsResultCopyWith(_SyncItemsResult value, $Res Function(_SyncItemsResult) _then) = __$SyncItemsResultCopyWithImpl;
@override @useResult
$Res call({
 int created, int failed
});




}
/// @nodoc
class __$SyncItemsResultCopyWithImpl<$Res>
    implements _$SyncItemsResultCopyWith<$Res> {
  __$SyncItemsResultCopyWithImpl(this._self, this._then);

  final _SyncItemsResult _self;
  final $Res Function(_SyncItemsResult) _then;

/// Create a copy of SyncItemsResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? created = null,Object? failed = null,}) {
  return _then(_SyncItemsResult(
created: null == created ? _self.created : created // ignore: cast_nullable_to_non_nullable
as int,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ShoppingPriceHistoryOut {

 String get id; String get name;@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int get price; int get quantity; String get unit;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get purchasedAt; String? get storeId; String? get storeName;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;
/// Create a copy of ShoppingPriceHistoryOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShoppingPriceHistoryOutCopyWith<ShoppingPriceHistoryOut> get copyWith => _$ShoppingPriceHistoryOutCopyWithImpl<ShoppingPriceHistoryOut>(this as ShoppingPriceHistoryOut, _$identity);

  /// Serializes this ShoppingPriceHistoryOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShoppingPriceHistoryOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShoppingPriceHistoryOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.purchasedAt, _this.purchasedAt) || other.purchasedAt == _this.purchasedAt)&&(identical(other.storeId, _this.storeId) || other.storeId == _this.storeId)&&(identical(other.storeName, _this.storeName) || other.storeName == _this.storeName)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShoppingPriceHistoryOut;
  return Object.hash(runtimeType,_this.id,_this.name,_this.price,_this.quantity,_this.unit,_this.purchasedAt,_this.storeId,_this.storeName,_this.createdAt);
}

@override
String toString() {
  final _this = this as ShoppingPriceHistoryOut;
  return 'ShoppingPriceHistoryOut(id: ${_this.id}, name: ${_this.name}, price: ${_this.price}, quantity: ${_this.quantity}, unit: ${_this.unit}, purchasedAt: ${_this.purchasedAt}, storeId: ${_this.storeId}, storeName: ${_this.storeName}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $ShoppingPriceHistoryOutCopyWith<$Res>  {
  factory $ShoppingPriceHistoryOutCopyWith(ShoppingPriceHistoryOut value, $Res Function(ShoppingPriceHistoryOut) _then) = _$ShoppingPriceHistoryOutCopyWithImpl;
@useResult
$Res call({
 String id, String name,@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int price, int quantity, String unit,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? purchasedAt, String? storeId, String? storeName,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt
});




}
/// @nodoc
class _$ShoppingPriceHistoryOutCopyWithImpl<$Res>
    implements $ShoppingPriceHistoryOutCopyWith<$Res> {
  _$ShoppingPriceHistoryOutCopyWithImpl(this._self, this._then);

  final ShoppingPriceHistoryOut _self;
  final $Res Function(ShoppingPriceHistoryOut) _then;

/// Create a copy of ShoppingPriceHistoryOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? price = null,Object? quantity = null,Object? unit = null,Object? purchasedAt = freezed,Object? storeId = freezed,Object? storeName = freezed,Object? createdAt = freezed,}) {
  return _then(ShoppingPriceHistoryOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,purchasedAt: freezed == purchasedAt ? _self.purchasedAt : purchasedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,storeId: freezed == storeId ? _self.storeId : storeId // ignore: cast_nullable_to_non_nullable
as String?,storeName: freezed == storeName ? _self.storeName : storeName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShoppingPriceHistoryOut].
extension ShoppingPriceHistoryOutPatterns on ShoppingPriceHistoryOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShoppingPriceHistoryOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShoppingPriceHistoryOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShoppingPriceHistoryOut value)  $default,){
final _that = this;
switch (_that) {
case _ShoppingPriceHistoryOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShoppingPriceHistoryOut value)?  $default,){
final _that = this;
switch (_that) {
case _ShoppingPriceHistoryOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int price,  int quantity,  String unit, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? purchasedAt,  String? storeId,  String? storeName, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShoppingPriceHistoryOut() when $default != null:
return $default(_that.id,_that.name,_that.price,_that.quantity,_that.unit,_that.purchasedAt,_that.storeId,_that.storeName,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int price,  int quantity,  String unit, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? purchasedAt,  String? storeId,  String? storeName, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _ShoppingPriceHistoryOut():
return $default(_that.id,_that.name,_that.price,_that.quantity,_that.unit,_that.purchasedAt,_that.storeId,_that.storeName,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int price,  int quantity,  String unit, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? purchasedAt,  String? storeId,  String? storeName, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _ShoppingPriceHistoryOut() when $default != null:
return $default(_that.id,_that.name,_that.price,_that.quantity,_that.unit,_that.purchasedAt,_that.storeId,_that.storeName,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShoppingPriceHistoryOut implements ShoppingPriceHistoryOut {
  const _ShoppingPriceHistoryOut({required this.id, required this.name, @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required this.price, required this.quantity, required this.unit, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.purchasedAt, this.storeId, this.storeName, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt});
  factory _ShoppingPriceHistoryOut.fromJson(Map<String, dynamic> json) => _$ShoppingPriceHistoryOutFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey(fromJson: _intFromJson, toJson: _intToJson) final  int price;
@override final  int quantity;
@override final  String unit;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? purchasedAt;
@override final  String? storeId;
@override final  String? storeName;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;

/// Create a copy of ShoppingPriceHistoryOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShoppingPriceHistoryOutCopyWith<_ShoppingPriceHistoryOut> get copyWith => __$ShoppingPriceHistoryOutCopyWithImpl<_ShoppingPriceHistoryOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShoppingPriceHistoryOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShoppingPriceHistoryOut&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.price, price) || other.price == price)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.purchasedAt, purchasedAt) || other.purchasedAt == purchasedAt)&&(identical(other.storeId, storeId) || other.storeId == storeId)&&(identical(other.storeName, storeName) || other.storeName == storeName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,price,quantity,unit,purchasedAt,storeId,storeName,createdAt);
}

@override
String toString() {
    return 'ShoppingPriceHistoryOut(id: $id, name: $name, price: $price, quantity: $quantity, unit: $unit, purchasedAt: $purchasedAt, storeId: $storeId, storeName: $storeName, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$ShoppingPriceHistoryOutCopyWith<$Res> implements $ShoppingPriceHistoryOutCopyWith<$Res> {
  factory _$ShoppingPriceHistoryOutCopyWith(_ShoppingPriceHistoryOut value, $Res Function(_ShoppingPriceHistoryOut) _then) = __$ShoppingPriceHistoryOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int price, int quantity, String unit,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? purchasedAt, String? storeId, String? storeName,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt
});




}
/// @nodoc
class __$ShoppingPriceHistoryOutCopyWithImpl<$Res>
    implements _$ShoppingPriceHistoryOutCopyWith<$Res> {
  __$ShoppingPriceHistoryOutCopyWithImpl(this._self, this._then);

  final _ShoppingPriceHistoryOut _self;
  final $Res Function(_ShoppingPriceHistoryOut) _then;

/// Create a copy of ShoppingPriceHistoryOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? price = null,Object? quantity = null,Object? unit = null,Object? purchasedAt = freezed,Object? storeId = freezed,Object? storeName = freezed,Object? createdAt = freezed,}) {
  return _then(_ShoppingPriceHistoryOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,purchasedAt: freezed == purchasedAt ? _self.purchasedAt : purchasedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,storeId: freezed == storeId ? _self.storeId : storeId // ignore: cast_nullable_to_non_nullable
as String?,storeName: freezed == storeName ? _self.storeName : storeName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$SpendingPeriod {

 String get period;@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int get total; int get itemCount;
/// Create a copy of SpendingPeriod
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpendingPeriodCopyWith<SpendingPeriod> get copyWith => _$SpendingPeriodCopyWithImpl<SpendingPeriod>(this as SpendingPeriod, _$identity);

  /// Serializes this SpendingPeriod to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SpendingPeriod;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpendingPeriod&&(identical(other.period, _this.period) || other.period == _this.period)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.itemCount, _this.itemCount) || other.itemCount == _this.itemCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SpendingPeriod;
  return Object.hash(runtimeType,_this.period,_this.total,_this.itemCount);
}

@override
String toString() {
  final _this = this as SpendingPeriod;
  return 'SpendingPeriod(period: ${_this.period}, total: ${_this.total}, itemCount: ${_this.itemCount})';
}


}

/// @nodoc
abstract mixin class $SpendingPeriodCopyWith<$Res>  {
  factory $SpendingPeriodCopyWith(SpendingPeriod value, $Res Function(SpendingPeriod) _then) = _$SpendingPeriodCopyWithImpl;
@useResult
$Res call({
 String period,@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int total, int itemCount
});




}
/// @nodoc
class _$SpendingPeriodCopyWithImpl<$Res>
    implements $SpendingPeriodCopyWith<$Res> {
  _$SpendingPeriodCopyWithImpl(this._self, this._then);

  final SpendingPeriod _self;
  final $Res Function(SpendingPeriod) _then;

/// Create a copy of SpendingPeriod
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? period = null,Object? total = null,Object? itemCount = null,}) {
  return _then(SpendingPeriod(
period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SpendingPeriod].
extension SpendingPeriodPatterns on SpendingPeriod {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpendingPeriod value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpendingPeriod() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpendingPeriod value)  $default,){
final _that = this;
switch (_that) {
case _SpendingPeriod():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpendingPeriod value)?  $default,){
final _that = this;
switch (_that) {
case _SpendingPeriod() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String period, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int total,  int itemCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpendingPeriod() when $default != null:
return $default(_that.period,_that.total,_that.itemCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String period, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int total,  int itemCount)  $default,) {final _that = this;
switch (_that) {
case _SpendingPeriod():
return $default(_that.period,_that.total,_that.itemCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String period, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int total,  int itemCount)?  $default,) {final _that = this;
switch (_that) {
case _SpendingPeriod() when $default != null:
return $default(_that.period,_that.total,_that.itemCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SpendingPeriod implements SpendingPeriod {
  const _SpendingPeriod({required this.period, @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required this.total, this.itemCount = 0});
  factory _SpendingPeriod.fromJson(Map<String, dynamic> json) => _$SpendingPeriodFromJson(json);

@override final  String period;
@override@JsonKey(fromJson: _intFromJson, toJson: _intToJson) final  int total;
@override@JsonKey() final  int itemCount;

/// Create a copy of SpendingPeriod
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpendingPeriodCopyWith<_SpendingPeriod> get copyWith => __$SpendingPeriodCopyWithImpl<_SpendingPeriod>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SpendingPeriodToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpendingPeriod&&(identical(other.period, period) || other.period == period)&&(identical(other.total, total) || other.total == total)&&(identical(other.itemCount, itemCount) || other.itemCount == itemCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,period,total,itemCount);
}

@override
String toString() {
    return 'SpendingPeriod(period: $period, total: $total, itemCount: $itemCount)';
}


}

/// @nodoc
abstract mixin class _$SpendingPeriodCopyWith<$Res> implements $SpendingPeriodCopyWith<$Res> {
  factory _$SpendingPeriodCopyWith(_SpendingPeriod value, $Res Function(_SpendingPeriod) _then) = __$SpendingPeriodCopyWithImpl;
@override @useResult
$Res call({
 String period,@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int total, int itemCount
});




}
/// @nodoc
class __$SpendingPeriodCopyWithImpl<$Res>
    implements _$SpendingPeriodCopyWith<$Res> {
  __$SpendingPeriodCopyWithImpl(this._self, this._then);

  final _SpendingPeriod _self;
  final $Res Function(_SpendingPeriod) _then;

/// Create a copy of SpendingPeriod
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? period = null,Object? total = null,Object? itemCount = null,}) {
  return _then(_SpendingPeriod(
period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$StoreSpending {

 String? get storeId; String get storeName;@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int get total;
/// Create a copy of StoreSpending
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoreSpendingCopyWith<StoreSpending> get copyWith => _$StoreSpendingCopyWithImpl<StoreSpending>(this as StoreSpending, _$identity);

  /// Serializes this StoreSpending to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StoreSpending;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoreSpending&&(identical(other.storeId, _this.storeId) || other.storeId == _this.storeId)&&(identical(other.storeName, _this.storeName) || other.storeName == _this.storeName)&&(identical(other.total, _this.total) || other.total == _this.total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StoreSpending;
  return Object.hash(runtimeType,_this.storeId,_this.storeName,_this.total);
}

@override
String toString() {
  final _this = this as StoreSpending;
  return 'StoreSpending(storeId: ${_this.storeId}, storeName: ${_this.storeName}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $StoreSpendingCopyWith<$Res>  {
  factory $StoreSpendingCopyWith(StoreSpending value, $Res Function(StoreSpending) _then) = _$StoreSpendingCopyWithImpl;
@useResult
$Res call({
 String? storeId, String storeName,@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int total
});




}
/// @nodoc
class _$StoreSpendingCopyWithImpl<$Res>
    implements $StoreSpendingCopyWith<$Res> {
  _$StoreSpendingCopyWithImpl(this._self, this._then);

  final StoreSpending _self;
  final $Res Function(StoreSpending) _then;

/// Create a copy of StoreSpending
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? storeId = freezed,Object? storeName = null,Object? total = null,}) {
  return _then(StoreSpending(
storeId: freezed == storeId ? _self.storeId : storeId // ignore: cast_nullable_to_non_nullable
as String?,storeName: null == storeName ? _self.storeName : storeName // ignore: cast_nullable_to_non_nullable
as String,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StoreSpending].
extension StoreSpendingPatterns on StoreSpending {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoreSpending value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoreSpending() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoreSpending value)  $default,){
final _that = this;
switch (_that) {
case _StoreSpending():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoreSpending value)?  $default,){
final _that = this;
switch (_that) {
case _StoreSpending() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? storeId,  String storeName, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoreSpending() when $default != null:
return $default(_that.storeId,_that.storeName,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? storeId,  String storeName, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int total)  $default,) {final _that = this;
switch (_that) {
case _StoreSpending():
return $default(_that.storeId,_that.storeName,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? storeId,  String storeName, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int total)?  $default,) {final _that = this;
switch (_that) {
case _StoreSpending() when $default != null:
return $default(_that.storeId,_that.storeName,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StoreSpending implements StoreSpending {
  const _StoreSpending({this.storeId, required this.storeName, @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required this.total});
  factory _StoreSpending.fromJson(Map<String, dynamic> json) => _$StoreSpendingFromJson(json);

@override final  String? storeId;
@override final  String storeName;
@override@JsonKey(fromJson: _intFromJson, toJson: _intToJson) final  int total;

/// Create a copy of StoreSpending
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoreSpendingCopyWith<_StoreSpending> get copyWith => __$StoreSpendingCopyWithImpl<_StoreSpending>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StoreSpendingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoreSpending&&(identical(other.storeId, storeId) || other.storeId == storeId)&&(identical(other.storeName, storeName) || other.storeName == storeName)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,storeId,storeName,total);
}

@override
String toString() {
    return 'StoreSpending(storeId: $storeId, storeName: $storeName, total: $total)';
}


}

/// @nodoc
abstract mixin class _$StoreSpendingCopyWith<$Res> implements $StoreSpendingCopyWith<$Res> {
  factory _$StoreSpendingCopyWith(_StoreSpending value, $Res Function(_StoreSpending) _then) = __$StoreSpendingCopyWithImpl;
@override @useResult
$Res call({
 String? storeId, String storeName,@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int total
});




}
/// @nodoc
class __$StoreSpendingCopyWithImpl<$Res>
    implements _$StoreSpendingCopyWith<$Res> {
  __$StoreSpendingCopyWithImpl(this._self, this._then);

  final _StoreSpending _self;
  final $Res Function(_StoreSpending) _then;

/// Create a copy of StoreSpending
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? storeId = freezed,Object? storeName = null,Object? total = null,}) {
  return _then(_StoreSpending(
storeId: freezed == storeId ? _self.storeId : storeId // ignore: cast_nullable_to_non_nullable
as String?,storeName: null == storeName ? _self.storeName : storeName // ignore: cast_nullable_to_non_nullable
as String,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$TopItem {

 String get name;@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int get total; int get count;
/// Create a copy of TopItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TopItemCopyWith<TopItem> get copyWith => _$TopItemCopyWithImpl<TopItem>(this as TopItem, _$identity);

  /// Serializes this TopItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TopItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TopItem&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.count, _this.count) || other.count == _this.count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TopItem;
  return Object.hash(runtimeType,_this.name,_this.total,_this.count);
}

@override
String toString() {
  final _this = this as TopItem;
  return 'TopItem(name: ${_this.name}, total: ${_this.total}, count: ${_this.count})';
}


}

/// @nodoc
abstract mixin class $TopItemCopyWith<$Res>  {
  factory $TopItemCopyWith(TopItem value, $Res Function(TopItem) _then) = _$TopItemCopyWithImpl;
@useResult
$Res call({
 String name,@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int total, int count
});




}
/// @nodoc
class _$TopItemCopyWithImpl<$Res>
    implements $TopItemCopyWith<$Res> {
  _$TopItemCopyWithImpl(this._self, this._then);

  final TopItem _self;
  final $Res Function(TopItem) _then;

/// Create a copy of TopItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? total = null,Object? count = null,}) {
  return _then(TopItem(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TopItem].
extension TopItemPatterns on TopItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TopItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TopItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TopItem value)  $default,){
final _that = this;
switch (_that) {
case _TopItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TopItem value)?  $default,){
final _that = this;
switch (_that) {
case _TopItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int total,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TopItem() when $default != null:
return $default(_that.name,_that.total,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int total,  int count)  $default,) {final _that = this;
switch (_that) {
case _TopItem():
return $default(_that.name,_that.total,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name, @JsonKey(fromJson: _intFromJson, toJson: _intToJson)  int total,  int count)?  $default,) {final _that = this;
switch (_that) {
case _TopItem() when $default != null:
return $default(_that.name,_that.total,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TopItem implements TopItem {
  const _TopItem({required this.name, @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required this.total, this.count = 0});
  factory _TopItem.fromJson(Map<String, dynamic> json) => _$TopItemFromJson(json);

@override final  String name;
@override@JsonKey(fromJson: _intFromJson, toJson: _intToJson) final  int total;
@override@JsonKey() final  int count;

/// Create a copy of TopItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TopItemCopyWith<_TopItem> get copyWith => __$TopItemCopyWithImpl<_TopItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TopItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TopItem&&(identical(other.name, name) || other.name == name)&&(identical(other.total, total) || other.total == total)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,total,count);
}

@override
String toString() {
    return 'TopItem(name: $name, total: $total, count: $count)';
}


}

/// @nodoc
abstract mixin class _$TopItemCopyWith<$Res> implements $TopItemCopyWith<$Res> {
  factory _$TopItemCopyWith(_TopItem value, $Res Function(_TopItem) _then) = __$TopItemCopyWithImpl;
@override @useResult
$Res call({
 String name,@JsonKey(fromJson: _intFromJson, toJson: _intToJson) int total, int count
});




}
/// @nodoc
class __$TopItemCopyWithImpl<$Res>
    implements _$TopItemCopyWith<$Res> {
  __$TopItemCopyWithImpl(this._self, this._then);

  final _TopItem _self;
  final $Res Function(_TopItem) _then;

/// Create a copy of TopItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? total = null,Object? count = null,}) {
  return _then(_TopItem(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$SpendingOverview {

 List<SpendingPeriod> get totals; List<StoreSpending> get byStore; List<TopItem> get topItems;
/// Create a copy of SpendingOverview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpendingOverviewCopyWith<SpendingOverview> get copyWith => _$SpendingOverviewCopyWithImpl<SpendingOverview>(this as SpendingOverview, _$identity);

  /// Serializes this SpendingOverview to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SpendingOverview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpendingOverview&&const DeepCollectionEquality().equals(other.totals, _this.totals)&&const DeepCollectionEquality().equals(other.byStore, _this.byStore)&&const DeepCollectionEquality().equals(other.topItems, _this.topItems));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SpendingOverview;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.totals),const DeepCollectionEquality().hash(_this.byStore),const DeepCollectionEquality().hash(_this.topItems));
}

@override
String toString() {
  final _this = this as SpendingOverview;
  return 'SpendingOverview(totals: ${_this.totals}, byStore: ${_this.byStore}, topItems: ${_this.topItems})';
}


}

/// @nodoc
abstract mixin class $SpendingOverviewCopyWith<$Res>  {
  factory $SpendingOverviewCopyWith(SpendingOverview value, $Res Function(SpendingOverview) _then) = _$SpendingOverviewCopyWithImpl;
@useResult
$Res call({
 List<SpendingPeriod> totals, List<StoreSpending> byStore, List<TopItem> topItems
});




}
/// @nodoc
class _$SpendingOverviewCopyWithImpl<$Res>
    implements $SpendingOverviewCopyWith<$Res> {
  _$SpendingOverviewCopyWithImpl(this._self, this._then);

  final SpendingOverview _self;
  final $Res Function(SpendingOverview) _then;

/// Create a copy of SpendingOverview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totals = null,Object? byStore = null,Object? topItems = null,}) {
  return _then(SpendingOverview(
totals: null == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as List<SpendingPeriod>,byStore: null == byStore ? _self.byStore : byStore // ignore: cast_nullable_to_non_nullable
as List<StoreSpending>,topItems: null == topItems ? _self.topItems : topItems // ignore: cast_nullable_to_non_nullable
as List<TopItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [SpendingOverview].
extension SpendingOverviewPatterns on SpendingOverview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpendingOverview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpendingOverview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpendingOverview value)  $default,){
final _that = this;
switch (_that) {
case _SpendingOverview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpendingOverview value)?  $default,){
final _that = this;
switch (_that) {
case _SpendingOverview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<SpendingPeriod> totals,  List<StoreSpending> byStore,  List<TopItem> topItems)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpendingOverview() when $default != null:
return $default(_that.totals,_that.byStore,_that.topItems);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<SpendingPeriod> totals,  List<StoreSpending> byStore,  List<TopItem> topItems)  $default,) {final _that = this;
switch (_that) {
case _SpendingOverview():
return $default(_that.totals,_that.byStore,_that.topItems);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<SpendingPeriod> totals,  List<StoreSpending> byStore,  List<TopItem> topItems)?  $default,) {final _that = this;
switch (_that) {
case _SpendingOverview() when $default != null:
return $default(_that.totals,_that.byStore,_that.topItems);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _SpendingOverview implements SpendingOverview {
  const _SpendingOverview({ List<SpendingPeriod> totals = const <SpendingPeriod>[],  List<StoreSpending> byStore = const <StoreSpending>[],  List<TopItem> topItems = const <TopItem>[]}): _totals = totals,_byStore = byStore,_topItems = topItems;
  factory _SpendingOverview.fromJson(Map<String, dynamic> json) => _$SpendingOverviewFromJson(json);

 final  List<SpendingPeriod> _totals;
@override@JsonKey() List<SpendingPeriod> get totals {
  if (_totals is EqualUnmodifiableListView) return _totals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_totals);
}

 final  List<StoreSpending> _byStore;
@override@JsonKey() List<StoreSpending> get byStore {
  if (_byStore is EqualUnmodifiableListView) return _byStore;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_byStore);
}

 final  List<TopItem> _topItems;
@override@JsonKey() List<TopItem> get topItems {
  if (_topItems is EqualUnmodifiableListView) return _topItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_topItems);
}


/// Create a copy of SpendingOverview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpendingOverviewCopyWith<_SpendingOverview> get copyWith => __$SpendingOverviewCopyWithImpl<_SpendingOverview>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SpendingOverviewToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpendingOverview&&const DeepCollectionEquality().equals(other.totals, _totals)&&const DeepCollectionEquality().equals(other.byStore, _byStore)&&const DeepCollectionEquality().equals(other.topItems, _topItems));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_totals),const DeepCollectionEquality().hash(_byStore),const DeepCollectionEquality().hash(_topItems));
}

@override
String toString() {
    return 'SpendingOverview(totals: $totals, byStore: $byStore, topItems: $topItems)';
}


}

/// @nodoc
abstract mixin class _$SpendingOverviewCopyWith<$Res> implements $SpendingOverviewCopyWith<$Res> {
  factory _$SpendingOverviewCopyWith(_SpendingOverview value, $Res Function(_SpendingOverview) _then) = __$SpendingOverviewCopyWithImpl;
@override @useResult
$Res call({
 List<SpendingPeriod> totals, List<StoreSpending> byStore, List<TopItem> topItems
});




}
/// @nodoc
class __$SpendingOverviewCopyWithImpl<$Res>
    implements _$SpendingOverviewCopyWith<$Res> {
  __$SpendingOverviewCopyWithImpl(this._self, this._then);

  final _SpendingOverview _self;
  final $Res Function(_SpendingOverview) _then;

/// Create a copy of SpendingOverview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totals = null,Object? byStore = null,Object? topItems = null,}) {
  return _then(_SpendingOverview(
totals: null == totals ? _self._totals : totals // ignore: cast_nullable_to_non_nullable
as List<SpendingPeriod>,byStore: null == byStore ? _self._byStore : byStore // ignore: cast_nullable_to_non_nullable
as List<StoreSpending>,topItems: null == topItems ? _self._topItems : topItems // ignore: cast_nullable_to_non_nullable
as List<TopItem>,
  ));
}


}


/// @nodoc
mixin _$FrequencyItem {

 String get name; int get purchaseCount;@JsonKey(name: 'avgDaysBetween') int get avgDaysBetween;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get lastPurchased;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get predictedNext;
/// Create a copy of FrequencyItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FrequencyItemCopyWith<FrequencyItem> get copyWith => _$FrequencyItemCopyWithImpl<FrequencyItem>(this as FrequencyItem, _$identity);

  /// Serializes this FrequencyItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FrequencyItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FrequencyItem&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.purchaseCount, _this.purchaseCount) || other.purchaseCount == _this.purchaseCount)&&(identical(other.avgDaysBetween, _this.avgDaysBetween) || other.avgDaysBetween == _this.avgDaysBetween)&&(identical(other.lastPurchased, _this.lastPurchased) || other.lastPurchased == _this.lastPurchased)&&(identical(other.predictedNext, _this.predictedNext) || other.predictedNext == _this.predictedNext));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FrequencyItem;
  return Object.hash(runtimeType,_this.name,_this.purchaseCount,_this.avgDaysBetween,_this.lastPurchased,_this.predictedNext);
}

@override
String toString() {
  final _this = this as FrequencyItem;
  return 'FrequencyItem(name: ${_this.name}, purchaseCount: ${_this.purchaseCount}, avgDaysBetween: ${_this.avgDaysBetween}, lastPurchased: ${_this.lastPurchased}, predictedNext: ${_this.predictedNext})';
}


}

/// @nodoc
abstract mixin class $FrequencyItemCopyWith<$Res>  {
  factory $FrequencyItemCopyWith(FrequencyItem value, $Res Function(FrequencyItem) _then) = _$FrequencyItemCopyWithImpl;
@useResult
$Res call({
 String name, int purchaseCount,@JsonKey(name: 'avgDaysBetween') int avgDaysBetween,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? lastPurchased,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? predictedNext
});




}
/// @nodoc
class _$FrequencyItemCopyWithImpl<$Res>
    implements $FrequencyItemCopyWith<$Res> {
  _$FrequencyItemCopyWithImpl(this._self, this._then);

  final FrequencyItem _self;
  final $Res Function(FrequencyItem) _then;

/// Create a copy of FrequencyItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? purchaseCount = null,Object? avgDaysBetween = null,Object? lastPurchased = freezed,Object? predictedNext = freezed,}) {
  return _then(FrequencyItem(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,purchaseCount: null == purchaseCount ? _self.purchaseCount : purchaseCount // ignore: cast_nullable_to_non_nullable
as int,avgDaysBetween: null == avgDaysBetween ? _self.avgDaysBetween : avgDaysBetween // ignore: cast_nullable_to_non_nullable
as int,lastPurchased: freezed == lastPurchased ? _self.lastPurchased : lastPurchased // ignore: cast_nullable_to_non_nullable
as DateTime?,predictedNext: freezed == predictedNext ? _self.predictedNext : predictedNext // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [FrequencyItem].
extension FrequencyItemPatterns on FrequencyItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FrequencyItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FrequencyItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FrequencyItem value)  $default,){
final _that = this;
switch (_that) {
case _FrequencyItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FrequencyItem value)?  $default,){
final _that = this;
switch (_that) {
case _FrequencyItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  int purchaseCount, @JsonKey(name: 'avgDaysBetween')  int avgDaysBetween, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? lastPurchased, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? predictedNext)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FrequencyItem() when $default != null:
return $default(_that.name,_that.purchaseCount,_that.avgDaysBetween,_that.lastPurchased,_that.predictedNext);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  int purchaseCount, @JsonKey(name: 'avgDaysBetween')  int avgDaysBetween, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? lastPurchased, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? predictedNext)  $default,) {final _that = this;
switch (_that) {
case _FrequencyItem():
return $default(_that.name,_that.purchaseCount,_that.avgDaysBetween,_that.lastPurchased,_that.predictedNext);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  int purchaseCount, @JsonKey(name: 'avgDaysBetween')  int avgDaysBetween, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? lastPurchased, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? predictedNext)?  $default,) {final _that = this;
switch (_that) {
case _FrequencyItem() when $default != null:
return $default(_that.name,_that.purchaseCount,_that.avgDaysBetween,_that.lastPurchased,_that.predictedNext);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FrequencyItem implements FrequencyItem {
  const _FrequencyItem({required this.name, this.purchaseCount = 0, @JsonKey(name: 'avgDaysBetween') this.avgDaysBetween = 0, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.lastPurchased, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.predictedNext});
  factory _FrequencyItem.fromJson(Map<String, dynamic> json) => _$FrequencyItemFromJson(json);

@override final  String name;
@override@JsonKey() final  int purchaseCount;
@override@JsonKey(name: 'avgDaysBetween') final  int avgDaysBetween;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? lastPurchased;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? predictedNext;

/// Create a copy of FrequencyItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FrequencyItemCopyWith<_FrequencyItem> get copyWith => __$FrequencyItemCopyWithImpl<_FrequencyItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FrequencyItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FrequencyItem&&(identical(other.name, name) || other.name == name)&&(identical(other.purchaseCount, purchaseCount) || other.purchaseCount == purchaseCount)&&(identical(other.avgDaysBetween, avgDaysBetween) || other.avgDaysBetween == avgDaysBetween)&&(identical(other.lastPurchased, lastPurchased) || other.lastPurchased == lastPurchased)&&(identical(other.predictedNext, predictedNext) || other.predictedNext == predictedNext));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,purchaseCount,avgDaysBetween,lastPurchased,predictedNext);
}

@override
String toString() {
    return 'FrequencyItem(name: $name, purchaseCount: $purchaseCount, avgDaysBetween: $avgDaysBetween, lastPurchased: $lastPurchased, predictedNext: $predictedNext)';
}


}

/// @nodoc
abstract mixin class _$FrequencyItemCopyWith<$Res> implements $FrequencyItemCopyWith<$Res> {
  factory _$FrequencyItemCopyWith(_FrequencyItem value, $Res Function(_FrequencyItem) _then) = __$FrequencyItemCopyWithImpl;
@override @useResult
$Res call({
 String name, int purchaseCount,@JsonKey(name: 'avgDaysBetween') int avgDaysBetween,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? lastPurchased,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? predictedNext
});




}
/// @nodoc
class __$FrequencyItemCopyWithImpl<$Res>
    implements _$FrequencyItemCopyWith<$Res> {
  __$FrequencyItemCopyWithImpl(this._self, this._then);

  final _FrequencyItem _self;
  final $Res Function(_FrequencyItem) _then;

/// Create a copy of FrequencyItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? purchaseCount = null,Object? avgDaysBetween = null,Object? lastPurchased = freezed,Object? predictedNext = freezed,}) {
  return _then(_FrequencyItem(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,purchaseCount: null == purchaseCount ? _self.purchaseCount : purchaseCount // ignore: cast_nullable_to_non_nullable
as int,avgDaysBetween: null == avgDaysBetween ? _self.avgDaysBetween : avgDaysBetween // ignore: cast_nullable_to_non_nullable
as int,lastPurchased: freezed == lastPurchased ? _self.lastPurchased : lastPurchased // ignore: cast_nullable_to_non_nullable
as DateTime?,predictedNext: freezed == predictedNext ? _self.predictedNext : predictedNext // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$FrequencyResult {

 List<FrequencyItem> get items;
/// Create a copy of FrequencyResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FrequencyResultCopyWith<FrequencyResult> get copyWith => _$FrequencyResultCopyWithImpl<FrequencyResult>(this as FrequencyResult, _$identity);

  /// Serializes this FrequencyResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FrequencyResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FrequencyResult&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FrequencyResult;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as FrequencyResult;
  return 'FrequencyResult(items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $FrequencyResultCopyWith<$Res>  {
  factory $FrequencyResultCopyWith(FrequencyResult value, $Res Function(FrequencyResult) _then) = _$FrequencyResultCopyWithImpl;
@useResult
$Res call({
 List<FrequencyItem> items
});




}
/// @nodoc
class _$FrequencyResultCopyWithImpl<$Res>
    implements $FrequencyResultCopyWith<$Res> {
  _$FrequencyResultCopyWithImpl(this._self, this._then);

  final FrequencyResult _self;
  final $Res Function(FrequencyResult) _then;

/// Create a copy of FrequencyResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,}) {
  return _then(FrequencyResult(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<FrequencyItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [FrequencyResult].
extension FrequencyResultPatterns on FrequencyResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FrequencyResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FrequencyResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FrequencyResult value)  $default,){
final _that = this;
switch (_that) {
case _FrequencyResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FrequencyResult value)?  $default,){
final _that = this;
switch (_that) {
case _FrequencyResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<FrequencyItem> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FrequencyResult() when $default != null:
return $default(_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<FrequencyItem> items)  $default,) {final _that = this;
switch (_that) {
case _FrequencyResult():
return $default(_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<FrequencyItem> items)?  $default,) {final _that = this;
switch (_that) {
case _FrequencyResult() when $default != null:
return $default(_that.items);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _FrequencyResult implements FrequencyResult {
  const _FrequencyResult({ List<FrequencyItem> items = const <FrequencyItem>[]}): _items = items;
  factory _FrequencyResult.fromJson(Map<String, dynamic> json) => _$FrequencyResultFromJson(json);

 final  List<FrequencyItem> _items;
@override@JsonKey() List<FrequencyItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of FrequencyResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FrequencyResultCopyWith<_FrequencyResult> get copyWith => __$FrequencyResultCopyWithImpl<_FrequencyResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FrequencyResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FrequencyResult&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'FrequencyResult(items: $items)';
}


}

/// @nodoc
abstract mixin class _$FrequencyResultCopyWith<$Res> implements $FrequencyResultCopyWith<$Res> {
  factory _$FrequencyResultCopyWith(_FrequencyResult value, $Res Function(_FrequencyResult) _then) = __$FrequencyResultCopyWithImpl;
@override @useResult
$Res call({
 List<FrequencyItem> items
});




}
/// @nodoc
class __$FrequencyResultCopyWithImpl<$Res>
    implements _$FrequencyResultCopyWith<$Res> {
  __$FrequencyResultCopyWithImpl(this._self, this._then);

  final _FrequencyResult _self;
  final $Res Function(_FrequencyResult) _then;

/// Create a copy of FrequencyResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,}) {
  return _then(_FrequencyResult(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<FrequencyItem>,
  ));
}


}


/// @nodoc
mixin _$SeasonalItem {

 String get name;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get lastBought; int get yearsBought;
/// Create a copy of SeasonalItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SeasonalItemCopyWith<SeasonalItem> get copyWith => _$SeasonalItemCopyWithImpl<SeasonalItem>(this as SeasonalItem, _$identity);

  /// Serializes this SeasonalItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SeasonalItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SeasonalItem&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.lastBought, _this.lastBought) || other.lastBought == _this.lastBought)&&(identical(other.yearsBought, _this.yearsBought) || other.yearsBought == _this.yearsBought));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SeasonalItem;
  return Object.hash(runtimeType,_this.name,_this.lastBought,_this.yearsBought);
}

@override
String toString() {
  final _this = this as SeasonalItem;
  return 'SeasonalItem(name: ${_this.name}, lastBought: ${_this.lastBought}, yearsBought: ${_this.yearsBought})';
}


}

/// @nodoc
abstract mixin class $SeasonalItemCopyWith<$Res>  {
  factory $SeasonalItemCopyWith(SeasonalItem value, $Res Function(SeasonalItem) _then) = _$SeasonalItemCopyWithImpl;
@useResult
$Res call({
 String name,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? lastBought, int yearsBought
});




}
/// @nodoc
class _$SeasonalItemCopyWithImpl<$Res>
    implements $SeasonalItemCopyWith<$Res> {
  _$SeasonalItemCopyWithImpl(this._self, this._then);

  final SeasonalItem _self;
  final $Res Function(SeasonalItem) _then;

/// Create a copy of SeasonalItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? lastBought = freezed,Object? yearsBought = null,}) {
  return _then(SeasonalItem(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,lastBought: freezed == lastBought ? _self.lastBought : lastBought // ignore: cast_nullable_to_non_nullable
as DateTime?,yearsBought: null == yearsBought ? _self.yearsBought : yearsBought // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SeasonalItem].
extension SeasonalItemPatterns on SeasonalItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SeasonalItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SeasonalItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SeasonalItem value)  $default,){
final _that = this;
switch (_that) {
case _SeasonalItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SeasonalItem value)?  $default,){
final _that = this;
switch (_that) {
case _SeasonalItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? lastBought,  int yearsBought)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SeasonalItem() when $default != null:
return $default(_that.name,_that.lastBought,_that.yearsBought);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? lastBought,  int yearsBought)  $default,) {final _that = this;
switch (_that) {
case _SeasonalItem():
return $default(_that.name,_that.lastBought,_that.yearsBought);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? lastBought,  int yearsBought)?  $default,) {final _that = this;
switch (_that) {
case _SeasonalItem() when $default != null:
return $default(_that.name,_that.lastBought,_that.yearsBought);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SeasonalItem implements SeasonalItem {
  const _SeasonalItem({required this.name, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.lastBought, this.yearsBought = 0});
  factory _SeasonalItem.fromJson(Map<String, dynamic> json) => _$SeasonalItemFromJson(json);

@override final  String name;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? lastBought;
@override@JsonKey() final  int yearsBought;

/// Create a copy of SeasonalItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SeasonalItemCopyWith<_SeasonalItem> get copyWith => __$SeasonalItemCopyWithImpl<_SeasonalItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SeasonalItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SeasonalItem&&(identical(other.name, name) || other.name == name)&&(identical(other.lastBought, lastBought) || other.lastBought == lastBought)&&(identical(other.yearsBought, yearsBought) || other.yearsBought == yearsBought));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,lastBought,yearsBought);
}

@override
String toString() {
    return 'SeasonalItem(name: $name, lastBought: $lastBought, yearsBought: $yearsBought)';
}


}

/// @nodoc
abstract mixin class _$SeasonalItemCopyWith<$Res> implements $SeasonalItemCopyWith<$Res> {
  factory _$SeasonalItemCopyWith(_SeasonalItem value, $Res Function(_SeasonalItem) _then) = __$SeasonalItemCopyWithImpl;
@override @useResult
$Res call({
 String name,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? lastBought, int yearsBought
});




}
/// @nodoc
class __$SeasonalItemCopyWithImpl<$Res>
    implements _$SeasonalItemCopyWith<$Res> {
  __$SeasonalItemCopyWithImpl(this._self, this._then);

  final _SeasonalItem _self;
  final $Res Function(_SeasonalItem) _then;

/// Create a copy of SeasonalItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? lastBought = freezed,Object? yearsBought = null,}) {
  return _then(_SeasonalItem(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,lastBought: freezed == lastBought ? _self.lastBought : lastBought // ignore: cast_nullable_to_non_nullable
as DateTime?,yearsBought: null == yearsBought ? _self.yearsBought : yearsBought // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$SeasonalResult {

 List<SeasonalItem> get suggestions;
/// Create a copy of SeasonalResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SeasonalResultCopyWith<SeasonalResult> get copyWith => _$SeasonalResultCopyWithImpl<SeasonalResult>(this as SeasonalResult, _$identity);

  /// Serializes this SeasonalResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SeasonalResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SeasonalResult&&const DeepCollectionEquality().equals(other.suggestions, _this.suggestions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SeasonalResult;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.suggestions));
}

@override
String toString() {
  final _this = this as SeasonalResult;
  return 'SeasonalResult(suggestions: ${_this.suggestions})';
}


}

/// @nodoc
abstract mixin class $SeasonalResultCopyWith<$Res>  {
  factory $SeasonalResultCopyWith(SeasonalResult value, $Res Function(SeasonalResult) _then) = _$SeasonalResultCopyWithImpl;
@useResult
$Res call({
 List<SeasonalItem> suggestions
});




}
/// @nodoc
class _$SeasonalResultCopyWithImpl<$Res>
    implements $SeasonalResultCopyWith<$Res> {
  _$SeasonalResultCopyWithImpl(this._self, this._then);

  final SeasonalResult _self;
  final $Res Function(SeasonalResult) _then;

/// Create a copy of SeasonalResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? suggestions = null,}) {
  return _then(SeasonalResult(
suggestions: null == suggestions ? _self.suggestions : suggestions // ignore: cast_nullable_to_non_nullable
as List<SeasonalItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [SeasonalResult].
extension SeasonalResultPatterns on SeasonalResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SeasonalResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SeasonalResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SeasonalResult value)  $default,){
final _that = this;
switch (_that) {
case _SeasonalResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SeasonalResult value)?  $default,){
final _that = this;
switch (_that) {
case _SeasonalResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<SeasonalItem> suggestions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SeasonalResult() when $default != null:
return $default(_that.suggestions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<SeasonalItem> suggestions)  $default,) {final _that = this;
switch (_that) {
case _SeasonalResult():
return $default(_that.suggestions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<SeasonalItem> suggestions)?  $default,) {final _that = this;
switch (_that) {
case _SeasonalResult() when $default != null:
return $default(_that.suggestions);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _SeasonalResult implements SeasonalResult {
  const _SeasonalResult({ List<SeasonalItem> suggestions = const <SeasonalItem>[]}): _suggestions = suggestions;
  factory _SeasonalResult.fromJson(Map<String, dynamic> json) => _$SeasonalResultFromJson(json);

 final  List<SeasonalItem> _suggestions;
@override@JsonKey() List<SeasonalItem> get suggestions {
  if (_suggestions is EqualUnmodifiableListView) return _suggestions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_suggestions);
}


/// Create a copy of SeasonalResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SeasonalResultCopyWith<_SeasonalResult> get copyWith => __$SeasonalResultCopyWithImpl<_SeasonalResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SeasonalResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SeasonalResult&&const DeepCollectionEquality().equals(other.suggestions, _suggestions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_suggestions));
}

@override
String toString() {
    return 'SeasonalResult(suggestions: $suggestions)';
}


}

/// @nodoc
abstract mixin class _$SeasonalResultCopyWith<$Res> implements $SeasonalResultCopyWith<$Res> {
  factory _$SeasonalResultCopyWith(_SeasonalResult value, $Res Function(_SeasonalResult) _then) = __$SeasonalResultCopyWithImpl;
@override @useResult
$Res call({
 List<SeasonalItem> suggestions
});




}
/// @nodoc
class __$SeasonalResultCopyWithImpl<$Res>
    implements _$SeasonalResultCopyWith<$Res> {
  __$SeasonalResultCopyWithImpl(this._self, this._then);

  final _SeasonalResult _self;
  final $Res Function(_SeasonalResult) _then;

/// Create a copy of SeasonalResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? suggestions = null,}) {
  return _then(_SeasonalResult(
suggestions: null == suggestions ? _self._suggestions : suggestions // ignore: cast_nullable_to_non_nullable
as List<SeasonalItem>,
  ));
}


}


/// @nodoc
mixin _$ShoppingSSEEvent {

@JsonKey(fromJson: ShoppingSSEEventType.fromJson, toJson: _shoppingSSEEventTypeToJson) ShoppingSSEEventType get type; String? get userId;@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) int? get count; ShoppingItemOut? get item; ShoppingListOut? get list;
/// Create a copy of ShoppingSSEEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShoppingSSEEventCopyWith<ShoppingSSEEvent> get copyWith => _$ShoppingSSEEventCopyWithImpl<ShoppingSSEEvent>(this as ShoppingSSEEvent, _$identity);

  /// Serializes this ShoppingSSEEvent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShoppingSSEEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShoppingSSEEvent&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.count, _this.count) || other.count == _this.count)&&(identical(other.item, _this.item) || other.item == _this.item)&&(identical(other.list, _this.list) || other.list == _this.list));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShoppingSSEEvent;
  return Object.hash(runtimeType,_this.type,_this.userId,_this.count,_this.item,_this.list);
}

@override
String toString() {
  final _this = this as ShoppingSSEEvent;
  return 'ShoppingSSEEvent(type: ${_this.type}, userId: ${_this.userId}, count: ${_this.count}, item: ${_this.item}, list: ${_this.list})';
}


}

/// @nodoc
abstract mixin class $ShoppingSSEEventCopyWith<$Res>  {
  factory $ShoppingSSEEventCopyWith(ShoppingSSEEvent value, $Res Function(ShoppingSSEEvent) _then) = _$ShoppingSSEEventCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: ShoppingSSEEventType.fromJson, toJson: _shoppingSSEEventTypeToJson) ShoppingSSEEventType type, String? userId,@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) int? count, ShoppingItemOut? item, ShoppingListOut? list
});


$ShoppingItemOutCopyWith<$Res>? get item;$ShoppingListOutCopyWith<$Res>? get list;

}
/// @nodoc
class _$ShoppingSSEEventCopyWithImpl<$Res>
    implements $ShoppingSSEEventCopyWith<$Res> {
  _$ShoppingSSEEventCopyWithImpl(this._self, this._then);

  final ShoppingSSEEvent _self;
  final $Res Function(ShoppingSSEEvent) _then;

/// Create a copy of ShoppingSSEEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? userId = freezed,Object? count = freezed,Object? item = freezed,Object? list = freezed,}) {
  return _then(ShoppingSSEEvent(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ShoppingSSEEventType,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,count: freezed == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int?,item: freezed == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as ShoppingItemOut?,list: freezed == list ? _self.list : list // ignore: cast_nullable_to_non_nullable
as ShoppingListOut?,
  ));
}
/// Create a copy of ShoppingSSEEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShoppingItemOutCopyWith<$Res>? get item {
    if (_self.item == null) {
    return null;
  }

  return $ShoppingItemOutCopyWith<$Res>(_self.item!, (value) {
    return _then(_self.copyWith(item: value));
  });
}/// Create a copy of ShoppingSSEEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShoppingListOutCopyWith<$Res>? get list {
    if (_self.list == null) {
    return null;
  }

  return $ShoppingListOutCopyWith<$Res>(_self.list!, (value) {
    return _then(_self.copyWith(list: value));
  });
}
}


/// Adds pattern-matching-related methods to [ShoppingSSEEvent].
extension ShoppingSSEEventPatterns on ShoppingSSEEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShoppingSSEEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShoppingSSEEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShoppingSSEEvent value)  $default,){
final _that = this;
switch (_that) {
case _ShoppingSSEEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShoppingSSEEvent value)?  $default,){
final _that = this;
switch (_that) {
case _ShoppingSSEEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: ShoppingSSEEventType.fromJson, toJson: _shoppingSSEEventTypeToJson)  ShoppingSSEEventType type,  String? userId, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)  int? count,  ShoppingItemOut? item,  ShoppingListOut? list)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShoppingSSEEvent() when $default != null:
return $default(_that.type,_that.userId,_that.count,_that.item,_that.list);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: ShoppingSSEEventType.fromJson, toJson: _shoppingSSEEventTypeToJson)  ShoppingSSEEventType type,  String? userId, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)  int? count,  ShoppingItemOut? item,  ShoppingListOut? list)  $default,) {final _that = this;
switch (_that) {
case _ShoppingSSEEvent():
return $default(_that.type,_that.userId,_that.count,_that.item,_that.list);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: ShoppingSSEEventType.fromJson, toJson: _shoppingSSEEventTypeToJson)  ShoppingSSEEventType type,  String? userId, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)  int? count,  ShoppingItemOut? item,  ShoppingListOut? list)?  $default,) {final _that = this;
switch (_that) {
case _ShoppingSSEEvent() when $default != null:
return $default(_that.type,_that.userId,_that.count,_that.item,_that.list);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ShoppingSSEEvent implements ShoppingSSEEvent {
  const _ShoppingSSEEvent({@JsonKey(fromJson: ShoppingSSEEventType.fromJson, toJson: _shoppingSSEEventTypeToJson) required this.type, this.userId, @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) this.count, this.item, this.list});
  factory _ShoppingSSEEvent.fromJson(Map<String, dynamic> json) => _$ShoppingSSEEventFromJson(json);

@override@JsonKey(fromJson: ShoppingSSEEventType.fromJson, toJson: _shoppingSSEEventTypeToJson) final  ShoppingSSEEventType type;
@override final  String? userId;
@override@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) final  int? count;
@override final  ShoppingItemOut? item;
@override final  ShoppingListOut? list;

/// Create a copy of ShoppingSSEEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShoppingSSEEventCopyWith<_ShoppingSSEEvent> get copyWith => __$ShoppingSSEEventCopyWithImpl<_ShoppingSSEEvent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShoppingSSEEventToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShoppingSSEEvent&&(identical(other.type, type) || other.type == type)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.count, count) || other.count == count)&&(identical(other.item, item) || other.item == item)&&(identical(other.list, list) || other.list == list));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,userId,count,item,list);
}

@override
String toString() {
    return 'ShoppingSSEEvent(type: $type, userId: $userId, count: $count, item: $item, list: $list)';
}


}

/// @nodoc
abstract mixin class _$ShoppingSSEEventCopyWith<$Res> implements $ShoppingSSEEventCopyWith<$Res> {
  factory _$ShoppingSSEEventCopyWith(_ShoppingSSEEvent value, $Res Function(_ShoppingSSEEvent) _then) = __$ShoppingSSEEventCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: ShoppingSSEEventType.fromJson, toJson: _shoppingSSEEventTypeToJson) ShoppingSSEEventType type, String? userId,@JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson) int? count, ShoppingItemOut? item, ShoppingListOut? list
});


@override $ShoppingItemOutCopyWith<$Res>? get item;@override $ShoppingListOutCopyWith<$Res>? get list;

}
/// @nodoc
class __$ShoppingSSEEventCopyWithImpl<$Res>
    implements _$ShoppingSSEEventCopyWith<$Res> {
  __$ShoppingSSEEventCopyWithImpl(this._self, this._then);

  final _ShoppingSSEEvent _self;
  final $Res Function(_ShoppingSSEEvent) _then;

/// Create a copy of ShoppingSSEEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? userId = freezed,Object? count = freezed,Object? item = freezed,Object? list = freezed,}) {
  return _then(_ShoppingSSEEvent(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ShoppingSSEEventType,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,count: freezed == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int?,item: freezed == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as ShoppingItemOut?,list: freezed == list ? _self.list : list // ignore: cast_nullable_to_non_nullable
as ShoppingListOut?,
  ));
}

/// Create a copy of ShoppingSSEEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShoppingItemOutCopyWith<$Res>? get item {
    if (_self.item == null) {
    return null;
  }

  return $ShoppingItemOutCopyWith<$Res>(_self.item!, (value) {
    return _then(_self.copyWith(item: value));
  });
}/// Create a copy of ShoppingSSEEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShoppingListOutCopyWith<$Res>? get list {
    if (_self.list == null) {
    return null;
  }

  return $ShoppingListOutCopyWith<$Res>(_self.list!, (value) {
    return _then(_self.copyWith(list: value));
  });
}
}

// dart format on
