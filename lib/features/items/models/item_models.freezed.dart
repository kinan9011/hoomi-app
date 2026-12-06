// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'item_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ItemLocationSummary {

 String get id; String get name;
/// Create a copy of ItemLocationSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemLocationSummaryCopyWith<ItemLocationSummary> get copyWith => _$ItemLocationSummaryCopyWithImpl<ItemLocationSummary>(this as ItemLocationSummary, _$identity);

  /// Serializes this ItemLocationSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemLocationSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemLocationSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemLocationSummary;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as ItemLocationSummary;
  return 'ItemLocationSummary(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $ItemLocationSummaryCopyWith<$Res>  {
  factory $ItemLocationSummaryCopyWith(ItemLocationSummary value, $Res Function(ItemLocationSummary) _then) = _$ItemLocationSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class _$ItemLocationSummaryCopyWithImpl<$Res>
    implements $ItemLocationSummaryCopyWith<$Res> {
  _$ItemLocationSummaryCopyWithImpl(this._self, this._then);

  final ItemLocationSummary _self;
  final $Res Function(ItemLocationSummary) _then;

/// Create a copy of ItemLocationSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(ItemLocationSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemLocationSummary].
extension ItemLocationSummaryPatterns on ItemLocationSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemLocationSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemLocationSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemLocationSummary value)  $default,){
final _that = this;
switch (_that) {
case _ItemLocationSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemLocationSummary value)?  $default,){
final _that = this;
switch (_that) {
case _ItemLocationSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemLocationSummary() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name)  $default,) {final _that = this;
switch (_that) {
case _ItemLocationSummary():
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _ItemLocationSummary() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemLocationSummary implements ItemLocationSummary {
  const _ItemLocationSummary({required this.id, required this.name});
  factory _ItemLocationSummary.fromJson(Map<String, dynamic> json) => _$ItemLocationSummaryFromJson(json);

@override final  String id;
@override final  String name;

/// Create a copy of ItemLocationSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemLocationSummaryCopyWith<_ItemLocationSummary> get copyWith => __$ItemLocationSummaryCopyWithImpl<_ItemLocationSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemLocationSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemLocationSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'ItemLocationSummary(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$ItemLocationSummaryCopyWith<$Res> implements $ItemLocationSummaryCopyWith<$Res> {
  factory _$ItemLocationSummaryCopyWith(_ItemLocationSummary value, $Res Function(_ItemLocationSummary) _then) = __$ItemLocationSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class __$ItemLocationSummaryCopyWithImpl<$Res>
    implements _$ItemLocationSummaryCopyWith<$Res> {
  __$ItemLocationSummaryCopyWithImpl(this._self, this._then);

  final _ItemLocationSummary _self;
  final $Res Function(_ItemLocationSummary) _then;

/// Create a copy of ItemLocationSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_ItemLocationSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ItemTagSummary {

 String get id; String get name; String? get color;
/// Create a copy of ItemTagSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemTagSummaryCopyWith<ItemTagSummary> get copyWith => _$ItemTagSummaryCopyWithImpl<ItemTagSummary>(this as ItemTagSummary, _$identity);

  /// Serializes this ItemTagSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemTagSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemTagSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.color, _this.color) || other.color == _this.color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemTagSummary;
  return Object.hash(runtimeType,_this.id,_this.name,_this.color);
}

@override
String toString() {
  final _this = this as ItemTagSummary;
  return 'ItemTagSummary(id: ${_this.id}, name: ${_this.name}, color: ${_this.color})';
}


}

/// @nodoc
abstract mixin class $ItemTagSummaryCopyWith<$Res>  {
  factory $ItemTagSummaryCopyWith(ItemTagSummary value, $Res Function(ItemTagSummary) _then) = _$ItemTagSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? color
});




}
/// @nodoc
class _$ItemTagSummaryCopyWithImpl<$Res>
    implements $ItemTagSummaryCopyWith<$Res> {
  _$ItemTagSummaryCopyWithImpl(this._self, this._then);

  final ItemTagSummary _self;
  final $Res Function(ItemTagSummary) _then;

/// Create a copy of ItemTagSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? color = freezed,}) {
  return _then(ItemTagSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemTagSummary].
extension ItemTagSummaryPatterns on ItemTagSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemTagSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemTagSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemTagSummary value)  $default,){
final _that = this;
switch (_that) {
case _ItemTagSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemTagSummary value)?  $default,){
final _that = this;
switch (_that) {
case _ItemTagSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? color)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemTagSummary() when $default != null:
return $default(_that.id,_that.name,_that.color);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? color)  $default,) {final _that = this;
switch (_that) {
case _ItemTagSummary():
return $default(_that.id,_that.name,_that.color);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? color)?  $default,) {final _that = this;
switch (_that) {
case _ItemTagSummary() when $default != null:
return $default(_that.id,_that.name,_that.color);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemTagSummary implements ItemTagSummary {
  const _ItemTagSummary({required this.id, required this.name, this.color});
  factory _ItemTagSummary.fromJson(Map<String, dynamic> json) => _$ItemTagSummaryFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? color;

/// Create a copy of ItemTagSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemTagSummaryCopyWith<_ItemTagSummary> get copyWith => __$ItemTagSummaryCopyWithImpl<_ItemTagSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemTagSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemTagSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.color, color) || other.color == color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,color);
}

@override
String toString() {
    return 'ItemTagSummary(id: $id, name: $name, color: $color)';
}


}

/// @nodoc
abstract mixin class _$ItemTagSummaryCopyWith<$Res> implements $ItemTagSummaryCopyWith<$Res> {
  factory _$ItemTagSummaryCopyWith(_ItemTagSummary value, $Res Function(_ItemTagSummary) _then) = __$ItemTagSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? color
});




}
/// @nodoc
class __$ItemTagSummaryCopyWithImpl<$Res>
    implements _$ItemTagSummaryCopyWith<$Res> {
  __$ItemTagSummaryCopyWithImpl(this._self, this._then);

  final _ItemTagSummary _self;
  final $Res Function(_ItemTagSummary) _then;

/// Create a copy of ItemTagSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? color = freezed,}) {
  return _then(_ItemTagSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ItemSummary {

 String get id; String get assetId; String get name; String? get description; int get quantity; DateTime get createdAt; DateTime get updatedAt;@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? get purchasePrice;@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? get insuranceValue; bool get archived; String? get itemType; String? get condition; int get lowStockThreshold; ItemLocationSummary? get location; List<ItemTagSummary> get tags; String? get imageId;@JsonKey(name: 'thumbnailId') String? get thumbnailId;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? get warrantyExpires; String? get barcode;/// Row version for optimistic concurrency (`If-Match`). Null from a
/// backend that predates versions.
 int? get version;
/// Create a copy of ItemSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemSummaryCopyWith<ItemSummary> get copyWith => _$ItemSummaryCopyWithImpl<ItemSummary>(this as ItemSummary, _$identity);

  /// Serializes this ItemSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.assetId, _this.assetId) || other.assetId == _this.assetId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.purchasePrice, _this.purchasePrice) || other.purchasePrice == _this.purchasePrice)&&(identical(other.insuranceValue, _this.insuranceValue) || other.insuranceValue == _this.insuranceValue)&&(identical(other.archived, _this.archived) || other.archived == _this.archived)&&(identical(other.itemType, _this.itemType) || other.itemType == _this.itemType)&&(identical(other.condition, _this.condition) || other.condition == _this.condition)&&(identical(other.lowStockThreshold, _this.lowStockThreshold) || other.lowStockThreshold == _this.lowStockThreshold)&&(identical(other.location, _this.location) || other.location == _this.location)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&(identical(other.imageId, _this.imageId) || other.imageId == _this.imageId)&&(identical(other.thumbnailId, _this.thumbnailId) || other.thumbnailId == _this.thumbnailId)&&(identical(other.warrantyExpires, _this.warrantyExpires) || other.warrantyExpires == _this.warrantyExpires)&&(identical(other.barcode, _this.barcode) || other.barcode == _this.barcode)&&(identical(other.version, _this.version) || other.version == _this.version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemSummary;
  return Object.hashAll([runtimeType,_this.id,_this.assetId,_this.name,_this.description,_this.quantity,_this.createdAt,_this.updatedAt,_this.purchasePrice,_this.insuranceValue,_this.archived,_this.itemType,_this.condition,_this.lowStockThreshold,_this.location,const DeepCollectionEquality().hash(_this.tags),_this.imageId,_this.thumbnailId,_this.warrantyExpires,_this.barcode,_this.version]);
}

@override
String toString() {
  final _this = this as ItemSummary;
  return 'ItemSummary(id: ${_this.id}, assetId: ${_this.assetId}, name: ${_this.name}, description: ${_this.description}, quantity: ${_this.quantity}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, purchasePrice: ${_this.purchasePrice}, insuranceValue: ${_this.insuranceValue}, archived: ${_this.archived}, itemType: ${_this.itemType}, condition: ${_this.condition}, lowStockThreshold: ${_this.lowStockThreshold}, location: ${_this.location}, tags: ${_this.tags}, imageId: ${_this.imageId}, thumbnailId: ${_this.thumbnailId}, warrantyExpires: ${_this.warrantyExpires}, barcode: ${_this.barcode}, version: ${_this.version})';
}


}

/// @nodoc
abstract mixin class $ItemSummaryCopyWith<$Res>  {
  factory $ItemSummaryCopyWith(ItemSummary value, $Res Function(ItemSummary) _then) = _$ItemSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String assetId, String name, String? description, int quantity, DateTime createdAt, DateTime updatedAt,@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? purchasePrice,@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? insuranceValue, bool archived, String? itemType, String? condition, int lowStockThreshold, ItemLocationSummary? location, List<ItemTagSummary> tags, String? imageId,@JsonKey(name: 'thumbnailId') String? thumbnailId,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? warrantyExpires, String? barcode, int? version
});


$ItemLocationSummaryCopyWith<$Res>? get location;

}
/// @nodoc
class _$ItemSummaryCopyWithImpl<$Res>
    implements $ItemSummaryCopyWith<$Res> {
  _$ItemSummaryCopyWithImpl(this._self, this._then);

  final ItemSummary _self;
  final $Res Function(ItemSummary) _then;

/// Create a copy of ItemSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? assetId = null,Object? name = null,Object? description = freezed,Object? quantity = null,Object? createdAt = null,Object? updatedAt = null,Object? purchasePrice = freezed,Object? insuranceValue = freezed,Object? archived = null,Object? itemType = freezed,Object? condition = freezed,Object? lowStockThreshold = null,Object? location = freezed,Object? tags = null,Object? imageId = freezed,Object? thumbnailId = freezed,Object? warrantyExpires = freezed,Object? barcode = freezed,Object? version = freezed,}) {
  return _then(ItemSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,assetId: null == assetId ? _self.assetId : assetId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,purchasePrice: freezed == purchasePrice ? _self.purchasePrice : purchasePrice // ignore: cast_nullable_to_non_nullable
as num?,insuranceValue: freezed == insuranceValue ? _self.insuranceValue : insuranceValue // ignore: cast_nullable_to_non_nullable
as num?,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,itemType: freezed == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as String?,condition: freezed == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String?,lowStockThreshold: null == lowStockThreshold ? _self.lowStockThreshold : lowStockThreshold // ignore: cast_nullable_to_non_nullable
as int,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as ItemLocationSummary?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<ItemTagSummary>,imageId: freezed == imageId ? _self.imageId : imageId // ignore: cast_nullable_to_non_nullable
as String?,thumbnailId: freezed == thumbnailId ? _self.thumbnailId : thumbnailId // ignore: cast_nullable_to_non_nullable
as String?,warrantyExpires: freezed == warrantyExpires ? _self.warrantyExpires : warrantyExpires // ignore: cast_nullable_to_non_nullable
as DateTime?,barcode: freezed == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of ItemSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemLocationSummaryCopyWith<$Res>? get location {
    if (_self.location == null) {
    return null;
  }

  return $ItemLocationSummaryCopyWith<$Res>(_self.location!, (value) {
    return _then(_self.copyWith(location: value));
  });
}
}


/// Adds pattern-matching-related methods to [ItemSummary].
extension ItemSummaryPatterns on ItemSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemSummary value)  $default,){
final _that = this;
switch (_that) {
case _ItemSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemSummary value)?  $default,){
final _that = this;
switch (_that) {
case _ItemSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String assetId,  String name,  String? description,  int quantity,  DateTime createdAt,  DateTime updatedAt, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? purchasePrice, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? insuranceValue,  bool archived,  String? itemType,  String? condition,  int lowStockThreshold,  ItemLocationSummary? location,  List<ItemTagSummary> tags,  String? imageId, @JsonKey(name: 'thumbnailId')  String? thumbnailId, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? warrantyExpires,  String? barcode,  int? version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemSummary() when $default != null:
return $default(_that.id,_that.assetId,_that.name,_that.description,_that.quantity,_that.createdAt,_that.updatedAt,_that.purchasePrice,_that.insuranceValue,_that.archived,_that.itemType,_that.condition,_that.lowStockThreshold,_that.location,_that.tags,_that.imageId,_that.thumbnailId,_that.warrantyExpires,_that.barcode,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String assetId,  String name,  String? description,  int quantity,  DateTime createdAt,  DateTime updatedAt, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? purchasePrice, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? insuranceValue,  bool archived,  String? itemType,  String? condition,  int lowStockThreshold,  ItemLocationSummary? location,  List<ItemTagSummary> tags,  String? imageId, @JsonKey(name: 'thumbnailId')  String? thumbnailId, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? warrantyExpires,  String? barcode,  int? version)  $default,) {final _that = this;
switch (_that) {
case _ItemSummary():
return $default(_that.id,_that.assetId,_that.name,_that.description,_that.quantity,_that.createdAt,_that.updatedAt,_that.purchasePrice,_that.insuranceValue,_that.archived,_that.itemType,_that.condition,_that.lowStockThreshold,_that.location,_that.tags,_that.imageId,_that.thumbnailId,_that.warrantyExpires,_that.barcode,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String assetId,  String name,  String? description,  int quantity,  DateTime createdAt,  DateTime updatedAt, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? purchasePrice, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? insuranceValue,  bool archived,  String? itemType,  String? condition,  int lowStockThreshold,  ItemLocationSummary? location,  List<ItemTagSummary> tags,  String? imageId, @JsonKey(name: 'thumbnailId')  String? thumbnailId, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? warrantyExpires,  String? barcode,  int? version)?  $default,) {final _that = this;
switch (_that) {
case _ItemSummary() when $default != null:
return $default(_that.id,_that.assetId,_that.name,_that.description,_that.quantity,_that.createdAt,_that.updatedAt,_that.purchasePrice,_that.insuranceValue,_that.archived,_that.itemType,_that.condition,_that.lowStockThreshold,_that.location,_that.tags,_that.imageId,_that.thumbnailId,_that.warrantyExpires,_that.barcode,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemSummary implements ItemSummary {
  const _ItemSummary({required this.id, required this.assetId, required this.name, this.description, required this.quantity, required this.createdAt, required this.updatedAt, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) this.purchasePrice, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) this.insuranceValue, this.archived = false, this.itemType, this.condition, this.lowStockThreshold = 0, this.location,  List<ItemTagSummary> tags = const <ItemTagSummary>[], this.imageId, @JsonKey(name: 'thumbnailId') this.thumbnailId, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) this.warrantyExpires, this.barcode, this.version}): _tags = tags;
  factory _ItemSummary.fromJson(Map<String, dynamic> json) => _$ItemSummaryFromJson(json);

@override final  String id;
@override final  String assetId;
@override final  String name;
@override final  String? description;
@override final  int quantity;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) final  num? purchasePrice;
@override@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) final  num? insuranceValue;
@override@JsonKey() final  bool archived;
@override final  String? itemType;
@override final  String? condition;
@override@JsonKey() final  int lowStockThreshold;
@override final  ItemLocationSummary? location;
 final  List<ItemTagSummary> _tags;
@override@JsonKey() List<ItemTagSummary> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override final  String? imageId;
@override@JsonKey(name: 'thumbnailId') final  String? thumbnailId;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) final  DateTime? warrantyExpires;
@override final  String? barcode;
/// Row version for optimistic concurrency (`If-Match`). Null from a
/// backend that predates versions.
@override final  int? version;

/// Create a copy of ItemSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemSummaryCopyWith<_ItemSummary> get copyWith => __$ItemSummaryCopyWithImpl<_ItemSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.assetId, assetId) || other.assetId == assetId)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.purchasePrice, purchasePrice) || other.purchasePrice == purchasePrice)&&(identical(other.insuranceValue, insuranceValue) || other.insuranceValue == insuranceValue)&&(identical(other.archived, archived) || other.archived == archived)&&(identical(other.itemType, itemType) || other.itemType == itemType)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.lowStockThreshold, lowStockThreshold) || other.lowStockThreshold == lowStockThreshold)&&(identical(other.location, location) || other.location == location)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.imageId, imageId) || other.imageId == imageId)&&(identical(other.thumbnailId, thumbnailId) || other.thumbnailId == thumbnailId)&&(identical(other.warrantyExpires, warrantyExpires) || other.warrantyExpires == warrantyExpires)&&(identical(other.barcode, barcode) || other.barcode == barcode)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,assetId,name,description,quantity,createdAt,updatedAt,purchasePrice,insuranceValue,archived,itemType,condition,lowStockThreshold,location,const DeepCollectionEquality().hash(_tags),imageId,thumbnailId,warrantyExpires,barcode,version]);
}

@override
String toString() {
    return 'ItemSummary(id: $id, assetId: $assetId, name: $name, description: $description, quantity: $quantity, createdAt: $createdAt, updatedAt: $updatedAt, purchasePrice: $purchasePrice, insuranceValue: $insuranceValue, archived: $archived, itemType: $itemType, condition: $condition, lowStockThreshold: $lowStockThreshold, location: $location, tags: $tags, imageId: $imageId, thumbnailId: $thumbnailId, warrantyExpires: $warrantyExpires, barcode: $barcode, version: $version)';
}


}

/// @nodoc
abstract mixin class _$ItemSummaryCopyWith<$Res> implements $ItemSummaryCopyWith<$Res> {
  factory _$ItemSummaryCopyWith(_ItemSummary value, $Res Function(_ItemSummary) _then) = __$ItemSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String assetId, String name, String? description, int quantity, DateTime createdAt, DateTime updatedAt,@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? purchasePrice,@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? insuranceValue, bool archived, String? itemType, String? condition, int lowStockThreshold, ItemLocationSummary? location, List<ItemTagSummary> tags, String? imageId,@JsonKey(name: 'thumbnailId') String? thumbnailId,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? warrantyExpires, String? barcode, int? version
});


@override $ItemLocationSummaryCopyWith<$Res>? get location;

}
/// @nodoc
class __$ItemSummaryCopyWithImpl<$Res>
    implements _$ItemSummaryCopyWith<$Res> {
  __$ItemSummaryCopyWithImpl(this._self, this._then);

  final _ItemSummary _self;
  final $Res Function(_ItemSummary) _then;

/// Create a copy of ItemSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? assetId = null,Object? name = null,Object? description = freezed,Object? quantity = null,Object? createdAt = null,Object? updatedAt = null,Object? purchasePrice = freezed,Object? insuranceValue = freezed,Object? archived = null,Object? itemType = freezed,Object? condition = freezed,Object? lowStockThreshold = null,Object? location = freezed,Object? tags = null,Object? imageId = freezed,Object? thumbnailId = freezed,Object? warrantyExpires = freezed,Object? barcode = freezed,Object? version = freezed,}) {
  return _then(_ItemSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,assetId: null == assetId ? _self.assetId : assetId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,purchasePrice: freezed == purchasePrice ? _self.purchasePrice : purchasePrice // ignore: cast_nullable_to_non_nullable
as num?,insuranceValue: freezed == insuranceValue ? _self.insuranceValue : insuranceValue // ignore: cast_nullable_to_non_nullable
as num?,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,itemType: freezed == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as String?,condition: freezed == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String?,lowStockThreshold: null == lowStockThreshold ? _self.lowStockThreshold : lowStockThreshold // ignore: cast_nullable_to_non_nullable
as int,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as ItemLocationSummary?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<ItemTagSummary>,imageId: freezed == imageId ? _self.imageId : imageId // ignore: cast_nullable_to_non_nullable
as String?,thumbnailId: freezed == thumbnailId ? _self.thumbnailId : thumbnailId // ignore: cast_nullable_to_non_nullable
as String?,warrantyExpires: freezed == warrantyExpires ? _self.warrantyExpires : warrantyExpires // ignore: cast_nullable_to_non_nullable
as DateTime?,barcode: freezed == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of ItemSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemLocationSummaryCopyWith<$Res>? get location {
    if (_self.location == null) {
    return null;
  }

  return $ItemLocationSummaryCopyWith<$Res>(_self.location!, (value) {
    return _then(_self.copyWith(location: value));
  });
}
}


/// @nodoc
mixin _$ItemCustomField {

 String? get id; String get type; String get name; String get textValue; int get numberValue; bool get booleanValue;
/// Create a copy of ItemCustomField
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemCustomFieldCopyWith<ItemCustomField> get copyWith => _$ItemCustomFieldCopyWithImpl<ItemCustomField>(this as ItemCustomField, _$identity);

  /// Serializes this ItemCustomField to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemCustomField;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemCustomField&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.textValue, _this.textValue) || other.textValue == _this.textValue)&&(identical(other.numberValue, _this.numberValue) || other.numberValue == _this.numberValue)&&(identical(other.booleanValue, _this.booleanValue) || other.booleanValue == _this.booleanValue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemCustomField;
  return Object.hash(runtimeType,_this.id,_this.type,_this.name,_this.textValue,_this.numberValue,_this.booleanValue);
}

@override
String toString() {
  final _this = this as ItemCustomField;
  return 'ItemCustomField(id: ${_this.id}, type: ${_this.type}, name: ${_this.name}, textValue: ${_this.textValue}, numberValue: ${_this.numberValue}, booleanValue: ${_this.booleanValue})';
}


}

/// @nodoc
abstract mixin class $ItemCustomFieldCopyWith<$Res>  {
  factory $ItemCustomFieldCopyWith(ItemCustomField value, $Res Function(ItemCustomField) _then) = _$ItemCustomFieldCopyWithImpl;
@useResult
$Res call({
 String? id, String type, String name, String textValue, int numberValue, bool booleanValue
});




}
/// @nodoc
class _$ItemCustomFieldCopyWithImpl<$Res>
    implements $ItemCustomFieldCopyWith<$Res> {
  _$ItemCustomFieldCopyWithImpl(this._self, this._then);

  final ItemCustomField _self;
  final $Res Function(ItemCustomField) _then;

/// Create a copy of ItemCustomField
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? type = null,Object? name = null,Object? textValue = null,Object? numberValue = null,Object? booleanValue = null,}) {
  return _then(ItemCustomField(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,textValue: null == textValue ? _self.textValue : textValue // ignore: cast_nullable_to_non_nullable
as String,numberValue: null == numberValue ? _self.numberValue : numberValue // ignore: cast_nullable_to_non_nullable
as int,booleanValue: null == booleanValue ? _self.booleanValue : booleanValue // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemCustomField].
extension ItemCustomFieldPatterns on ItemCustomField {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemCustomField value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemCustomField() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemCustomField value)  $default,){
final _that = this;
switch (_that) {
case _ItemCustomField():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemCustomField value)?  $default,){
final _that = this;
switch (_that) {
case _ItemCustomField() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String type,  String name,  String textValue,  int numberValue,  bool booleanValue)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemCustomField() when $default != null:
return $default(_that.id,_that.type,_that.name,_that.textValue,_that.numberValue,_that.booleanValue);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String type,  String name,  String textValue,  int numberValue,  bool booleanValue)  $default,) {final _that = this;
switch (_that) {
case _ItemCustomField():
return $default(_that.id,_that.type,_that.name,_that.textValue,_that.numberValue,_that.booleanValue);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String type,  String name,  String textValue,  int numberValue,  bool booleanValue)?  $default,) {final _that = this;
switch (_that) {
case _ItemCustomField() when $default != null:
return $default(_that.id,_that.type,_that.name,_that.textValue,_that.numberValue,_that.booleanValue);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemCustomField implements ItemCustomField {
  const _ItemCustomField({this.id, required this.type, required this.name, this.textValue = '', this.numberValue = 0, this.booleanValue = false});
  factory _ItemCustomField.fromJson(Map<String, dynamic> json) => _$ItemCustomFieldFromJson(json);

@override final  String? id;
@override final  String type;
@override final  String name;
@override@JsonKey() final  String textValue;
@override@JsonKey() final  int numberValue;
@override@JsonKey() final  bool booleanValue;

/// Create a copy of ItemCustomField
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemCustomFieldCopyWith<_ItemCustomField> get copyWith => __$ItemCustomFieldCopyWithImpl<_ItemCustomField>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemCustomFieldToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemCustomField&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.name, name) || other.name == name)&&(identical(other.textValue, textValue) || other.textValue == textValue)&&(identical(other.numberValue, numberValue) || other.numberValue == numberValue)&&(identical(other.booleanValue, booleanValue) || other.booleanValue == booleanValue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,type,name,textValue,numberValue,booleanValue);
}

@override
String toString() {
    return 'ItemCustomField(id: $id, type: $type, name: $name, textValue: $textValue, numberValue: $numberValue, booleanValue: $booleanValue)';
}


}

/// @nodoc
abstract mixin class _$ItemCustomFieldCopyWith<$Res> implements $ItemCustomFieldCopyWith<$Res> {
  factory _$ItemCustomFieldCopyWith(_ItemCustomField value, $Res Function(_ItemCustomField) _then) = __$ItemCustomFieldCopyWithImpl;
@override @useResult
$Res call({
 String? id, String type, String name, String textValue, int numberValue, bool booleanValue
});




}
/// @nodoc
class __$ItemCustomFieldCopyWithImpl<$Res>
    implements _$ItemCustomFieldCopyWith<$Res> {
  __$ItemCustomFieldCopyWithImpl(this._self, this._then);

  final _ItemCustomField _self;
  final $Res Function(_ItemCustomField) _then;

/// Create a copy of ItemCustomField
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? type = null,Object? name = null,Object? textValue = null,Object? numberValue = null,Object? booleanValue = null,}) {
  return _then(_ItemCustomField(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,textValue: null == textValue ? _self.textValue : textValue // ignore: cast_nullable_to_non_nullable
as String,numberValue: null == numberValue ? _self.numberValue : numberValue // ignore: cast_nullable_to_non_nullable
as int,booleanValue: null == booleanValue ? _self.booleanValue : booleanValue // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$ItemAttachmentThumbnail {

 String get id; String get path; String? get title;@JsonKey(readValue: _readThumbnailMimeType) String? get mimeType;
/// Create a copy of ItemAttachmentThumbnail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemAttachmentThumbnailCopyWith<ItemAttachmentThumbnail> get copyWith => _$ItemAttachmentThumbnailCopyWithImpl<ItemAttachmentThumbnail>(this as ItemAttachmentThumbnail, _$identity);

  /// Serializes this ItemAttachmentThumbnail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemAttachmentThumbnail;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemAttachmentThumbnail&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.mimeType, _this.mimeType) || other.mimeType == _this.mimeType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemAttachmentThumbnail;
  return Object.hash(runtimeType,_this.id,_this.path,_this.title,_this.mimeType);
}

@override
String toString() {
  final _this = this as ItemAttachmentThumbnail;
  return 'ItemAttachmentThumbnail(id: ${_this.id}, path: ${_this.path}, title: ${_this.title}, mimeType: ${_this.mimeType})';
}


}

/// @nodoc
abstract mixin class $ItemAttachmentThumbnailCopyWith<$Res>  {
  factory $ItemAttachmentThumbnailCopyWith(ItemAttachmentThumbnail value, $Res Function(ItemAttachmentThumbnail) _then) = _$ItemAttachmentThumbnailCopyWithImpl;
@useResult
$Res call({
 String id, String path, String? title,@JsonKey(readValue: _readThumbnailMimeType) String? mimeType
});




}
/// @nodoc
class _$ItemAttachmentThumbnailCopyWithImpl<$Res>
    implements $ItemAttachmentThumbnailCopyWith<$Res> {
  _$ItemAttachmentThumbnailCopyWithImpl(this._self, this._then);

  final ItemAttachmentThumbnail _self;
  final $Res Function(ItemAttachmentThumbnail) _then;

/// Create a copy of ItemAttachmentThumbnail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? path = null,Object? title = freezed,Object? mimeType = freezed,}) {
  return _then(ItemAttachmentThumbnail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,mimeType: freezed == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemAttachmentThumbnail].
extension ItemAttachmentThumbnailPatterns on ItemAttachmentThumbnail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemAttachmentThumbnail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemAttachmentThumbnail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemAttachmentThumbnail value)  $default,){
final _that = this;
switch (_that) {
case _ItemAttachmentThumbnail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemAttachmentThumbnail value)?  $default,){
final _that = this;
switch (_that) {
case _ItemAttachmentThumbnail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String path,  String? title, @JsonKey(readValue: _readThumbnailMimeType)  String? mimeType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemAttachmentThumbnail() when $default != null:
return $default(_that.id,_that.path,_that.title,_that.mimeType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String path,  String? title, @JsonKey(readValue: _readThumbnailMimeType)  String? mimeType)  $default,) {final _that = this;
switch (_that) {
case _ItemAttachmentThumbnail():
return $default(_that.id,_that.path,_that.title,_that.mimeType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String path,  String? title, @JsonKey(readValue: _readThumbnailMimeType)  String? mimeType)?  $default,) {final _that = this;
switch (_that) {
case _ItemAttachmentThumbnail() when $default != null:
return $default(_that.id,_that.path,_that.title,_that.mimeType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemAttachmentThumbnail implements ItemAttachmentThumbnail {
  const _ItemAttachmentThumbnail({required this.id, this.path = '', this.title, @JsonKey(readValue: _readThumbnailMimeType) this.mimeType});
  factory _ItemAttachmentThumbnail.fromJson(Map<String, dynamic> json) => _$ItemAttachmentThumbnailFromJson(json);

@override final  String id;
@override@JsonKey() final  String path;
@override final  String? title;
@override@JsonKey(readValue: _readThumbnailMimeType) final  String? mimeType;

/// Create a copy of ItemAttachmentThumbnail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemAttachmentThumbnailCopyWith<_ItemAttachmentThumbnail> get copyWith => __$ItemAttachmentThumbnailCopyWithImpl<_ItemAttachmentThumbnail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemAttachmentThumbnailToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemAttachmentThumbnail&&(identical(other.id, id) || other.id == id)&&(identical(other.path, path) || other.path == path)&&(identical(other.title, title) || other.title == title)&&(identical(other.mimeType, mimeType) || other.mimeType == mimeType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,path,title,mimeType);
}

@override
String toString() {
    return 'ItemAttachmentThumbnail(id: $id, path: $path, title: $title, mimeType: $mimeType)';
}


}

/// @nodoc
abstract mixin class _$ItemAttachmentThumbnailCopyWith<$Res> implements $ItemAttachmentThumbnailCopyWith<$Res> {
  factory _$ItemAttachmentThumbnailCopyWith(_ItemAttachmentThumbnail value, $Res Function(_ItemAttachmentThumbnail) _then) = __$ItemAttachmentThumbnailCopyWithImpl;
@override @useResult
$Res call({
 String id, String path, String? title,@JsonKey(readValue: _readThumbnailMimeType) String? mimeType
});




}
/// @nodoc
class __$ItemAttachmentThumbnailCopyWithImpl<$Res>
    implements _$ItemAttachmentThumbnailCopyWith<$Res> {
  __$ItemAttachmentThumbnailCopyWithImpl(this._self, this._then);

  final _ItemAttachmentThumbnail _self;
  final $Res Function(_ItemAttachmentThumbnail) _then;

/// Create a copy of ItemAttachmentThumbnail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? path = null,Object? title = freezed,Object? mimeType = freezed,}) {
  return _then(_ItemAttachmentThumbnail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,mimeType: freezed == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ItemAttachment {

 String get id; DateTime get createdAt; DateTime get updatedAt; String get type; bool get primary; String get path; String get title; String? get mimeType; ItemAttachmentThumbnail? get thumbnail;
/// Create a copy of ItemAttachment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemAttachmentCopyWith<ItemAttachment> get copyWith => _$ItemAttachmentCopyWithImpl<ItemAttachment>(this as ItemAttachment, _$identity);

  /// Serializes this ItemAttachment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemAttachment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemAttachment&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.primary, _this.primary) || other.primary == _this.primary)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.mimeType, _this.mimeType) || other.mimeType == _this.mimeType)&&(identical(other.thumbnail, _this.thumbnail) || other.thumbnail == _this.thumbnail));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemAttachment;
  return Object.hash(runtimeType,_this.id,_this.createdAt,_this.updatedAt,_this.type,_this.primary,_this.path,_this.title,_this.mimeType,_this.thumbnail);
}

@override
String toString() {
  final _this = this as ItemAttachment;
  return 'ItemAttachment(id: ${_this.id}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, type: ${_this.type}, primary: ${_this.primary}, path: ${_this.path}, title: ${_this.title}, mimeType: ${_this.mimeType}, thumbnail: ${_this.thumbnail})';
}


}

/// @nodoc
abstract mixin class $ItemAttachmentCopyWith<$Res>  {
  factory $ItemAttachmentCopyWith(ItemAttachment value, $Res Function(ItemAttachment) _then) = _$ItemAttachmentCopyWithImpl;
@useResult
$Res call({
 String id, DateTime createdAt, DateTime updatedAt, String type, bool primary, String path, String title, String? mimeType, ItemAttachmentThumbnail? thumbnail
});


$ItemAttachmentThumbnailCopyWith<$Res>? get thumbnail;

}
/// @nodoc
class _$ItemAttachmentCopyWithImpl<$Res>
    implements $ItemAttachmentCopyWith<$Res> {
  _$ItemAttachmentCopyWithImpl(this._self, this._then);

  final ItemAttachment _self;
  final $Res Function(ItemAttachment) _then;

/// Create a copy of ItemAttachment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? createdAt = null,Object? updatedAt = null,Object? type = null,Object? primary = null,Object? path = null,Object? title = null,Object? mimeType = freezed,Object? thumbnail = freezed,}) {
  return _then(ItemAttachment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,primary: null == primary ? _self.primary : primary // ignore: cast_nullable_to_non_nullable
as bool,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,mimeType: freezed == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String?,thumbnail: freezed == thumbnail ? _self.thumbnail : thumbnail // ignore: cast_nullable_to_non_nullable
as ItemAttachmentThumbnail?,
  ));
}
/// Create a copy of ItemAttachment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemAttachmentThumbnailCopyWith<$Res>? get thumbnail {
    if (_self.thumbnail == null) {
    return null;
  }

  return $ItemAttachmentThumbnailCopyWith<$Res>(_self.thumbnail!, (value) {
    return _then(_self.copyWith(thumbnail: value));
  });
}
}


/// Adds pattern-matching-related methods to [ItemAttachment].
extension ItemAttachmentPatterns on ItemAttachment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemAttachment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemAttachment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemAttachment value)  $default,){
final _that = this;
switch (_that) {
case _ItemAttachment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemAttachment value)?  $default,){
final _that = this;
switch (_that) {
case _ItemAttachment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  DateTime createdAt,  DateTime updatedAt,  String type,  bool primary,  String path,  String title,  String? mimeType,  ItemAttachmentThumbnail? thumbnail)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemAttachment() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.type,_that.primary,_that.path,_that.title,_that.mimeType,_that.thumbnail);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  DateTime createdAt,  DateTime updatedAt,  String type,  bool primary,  String path,  String title,  String? mimeType,  ItemAttachmentThumbnail? thumbnail)  $default,) {final _that = this;
switch (_that) {
case _ItemAttachment():
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.type,_that.primary,_that.path,_that.title,_that.mimeType,_that.thumbnail);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  DateTime createdAt,  DateTime updatedAt,  String type,  bool primary,  String path,  String title,  String? mimeType,  ItemAttachmentThumbnail? thumbnail)?  $default,) {final _that = this;
switch (_that) {
case _ItemAttachment() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.type,_that.primary,_that.path,_that.title,_that.mimeType,_that.thumbnail);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemAttachment extends ItemAttachment {
  const _ItemAttachment({required this.id, required this.createdAt, required this.updatedAt, required this.type, this.primary = false, required this.path, required this.title, this.mimeType, this.thumbnail}): super._();
  factory _ItemAttachment.fromJson(Map<String, dynamic> json) => _$ItemAttachmentFromJson(json);

@override final  String id;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  String type;
@override@JsonKey() final  bool primary;
@override final  String path;
@override final  String title;
@override final  String? mimeType;
@override final  ItemAttachmentThumbnail? thumbnail;

/// Create a copy of ItemAttachment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemAttachmentCopyWith<_ItemAttachment> get copyWith => __$ItemAttachmentCopyWithImpl<_ItemAttachment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemAttachmentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemAttachment&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.type, type) || other.type == type)&&(identical(other.primary, primary) || other.primary == primary)&&(identical(other.path, path) || other.path == path)&&(identical(other.title, title) || other.title == title)&&(identical(other.mimeType, mimeType) || other.mimeType == mimeType)&&(identical(other.thumbnail, thumbnail) || other.thumbnail == thumbnail));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,createdAt,updatedAt,type,primary,path,title,mimeType,thumbnail);
}

@override
String toString() {
    return 'ItemAttachment(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, type: $type, primary: $primary, path: $path, title: $title, mimeType: $mimeType, thumbnail: $thumbnail)';
}


}

/// @nodoc
abstract mixin class _$ItemAttachmentCopyWith<$Res> implements $ItemAttachmentCopyWith<$Res> {
  factory _$ItemAttachmentCopyWith(_ItemAttachment value, $Res Function(_ItemAttachment) _then) = __$ItemAttachmentCopyWithImpl;
@override @useResult
$Res call({
 String id, DateTime createdAt, DateTime updatedAt, String type, bool primary, String path, String title, String? mimeType, ItemAttachmentThumbnail? thumbnail
});


@override $ItemAttachmentThumbnailCopyWith<$Res>? get thumbnail;

}
/// @nodoc
class __$ItemAttachmentCopyWithImpl<$Res>
    implements _$ItemAttachmentCopyWith<$Res> {
  __$ItemAttachmentCopyWithImpl(this._self, this._then);

  final _ItemAttachment _self;
  final $Res Function(_ItemAttachment) _then;

/// Create a copy of ItemAttachment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? createdAt = null,Object? updatedAt = null,Object? type = null,Object? primary = null,Object? path = null,Object? title = null,Object? mimeType = freezed,Object? thumbnail = freezed,}) {
  return _then(_ItemAttachment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,primary: null == primary ? _self.primary : primary // ignore: cast_nullable_to_non_nullable
as bool,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,mimeType: freezed == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String?,thumbnail: freezed == thumbnail ? _self.thumbnail : thumbnail // ignore: cast_nullable_to_non_nullable
as ItemAttachmentThumbnail?,
  ));
}

/// Create a copy of ItemAttachment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemAttachmentThumbnailCopyWith<$Res>? get thumbnail {
    if (_self.thumbnail == null) {
    return null;
  }

  return $ItemAttachmentThumbnailCopyWith<$Res>(_self.thumbnail!, (value) {
    return _then(_self.copyWith(thumbnail: value));
  });
}
}


/// @nodoc
mixin _$ItemDetail {

 String get id; String get assetId; String get name; String? get description; int get quantity; DateTime get createdAt; DateTime get updatedAt;@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? get purchasePrice;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? get purchaseTime; String? get purchaseFrom;@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? get insuranceValue; bool get insured; String? get insuranceProvider; String? get insurancePolicyNumber;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? get insuranceStartDate;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? get insuranceEndDate; String? get insuranceNotes; bool get lifetimeWarranty;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? get warrantyExpires; String? get warrantyDetails; String? get serialNumber; String? get modelNumber; String? get manufacturer; String? get itemType; String? get condition; int get lowStockThreshold; String? get notes; ItemLocationSummary? get location; List<ItemTagSummary> get tags; ItemSummary? get parent; List<ItemAttachment> get attachments; List<ItemCustomField> get fields; bool get archived; bool get syncChildItemsLocations;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? get soldTime; String? get soldTo;@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? get soldPrice; String? get soldNotes; String? get barcode;/// Template the item was created from (TPL7); null otherwise.
 String? get templateId;/// Row version for optimistic concurrency (`If-Match`). Null from a
/// backend that predates versions.
 int? get version;
/// Create a copy of ItemDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemDetailCopyWith<ItemDetail> get copyWith => _$ItemDetailCopyWithImpl<ItemDetail>(this as ItemDetail, _$identity);

  /// Serializes this ItemDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemDetail;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemDetail&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.assetId, _this.assetId) || other.assetId == _this.assetId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.purchasePrice, _this.purchasePrice) || other.purchasePrice == _this.purchasePrice)&&(identical(other.purchaseTime, _this.purchaseTime) || other.purchaseTime == _this.purchaseTime)&&(identical(other.purchaseFrom, _this.purchaseFrom) || other.purchaseFrom == _this.purchaseFrom)&&(identical(other.insuranceValue, _this.insuranceValue) || other.insuranceValue == _this.insuranceValue)&&(identical(other.insured, _this.insured) || other.insured == _this.insured)&&(identical(other.insuranceProvider, _this.insuranceProvider) || other.insuranceProvider == _this.insuranceProvider)&&(identical(other.insurancePolicyNumber, _this.insurancePolicyNumber) || other.insurancePolicyNumber == _this.insurancePolicyNumber)&&(identical(other.insuranceStartDate, _this.insuranceStartDate) || other.insuranceStartDate == _this.insuranceStartDate)&&(identical(other.insuranceEndDate, _this.insuranceEndDate) || other.insuranceEndDate == _this.insuranceEndDate)&&(identical(other.insuranceNotes, _this.insuranceNotes) || other.insuranceNotes == _this.insuranceNotes)&&(identical(other.lifetimeWarranty, _this.lifetimeWarranty) || other.lifetimeWarranty == _this.lifetimeWarranty)&&(identical(other.warrantyExpires, _this.warrantyExpires) || other.warrantyExpires == _this.warrantyExpires)&&(identical(other.warrantyDetails, _this.warrantyDetails) || other.warrantyDetails == _this.warrantyDetails)&&(identical(other.serialNumber, _this.serialNumber) || other.serialNumber == _this.serialNumber)&&(identical(other.modelNumber, _this.modelNumber) || other.modelNumber == _this.modelNumber)&&(identical(other.manufacturer, _this.manufacturer) || other.manufacturer == _this.manufacturer)&&(identical(other.itemType, _this.itemType) || other.itemType == _this.itemType)&&(identical(other.condition, _this.condition) || other.condition == _this.condition)&&(identical(other.lowStockThreshold, _this.lowStockThreshold) || other.lowStockThreshold == _this.lowStockThreshold)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.location, _this.location) || other.location == _this.location)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&(identical(other.parent, _this.parent) || other.parent == _this.parent)&&const DeepCollectionEquality().equals(other.attachments, _this.attachments)&&const DeepCollectionEquality().equals(other.fields, _this.fields)&&(identical(other.archived, _this.archived) || other.archived == _this.archived)&&(identical(other.syncChildItemsLocations, _this.syncChildItemsLocations) || other.syncChildItemsLocations == _this.syncChildItemsLocations)&&(identical(other.soldTime, _this.soldTime) || other.soldTime == _this.soldTime)&&(identical(other.soldTo, _this.soldTo) || other.soldTo == _this.soldTo)&&(identical(other.soldPrice, _this.soldPrice) || other.soldPrice == _this.soldPrice)&&(identical(other.soldNotes, _this.soldNotes) || other.soldNotes == _this.soldNotes)&&(identical(other.barcode, _this.barcode) || other.barcode == _this.barcode)&&(identical(other.templateId, _this.templateId) || other.templateId == _this.templateId)&&(identical(other.version, _this.version) || other.version == _this.version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemDetail;
  return Object.hashAll([runtimeType,_this.id,_this.assetId,_this.name,_this.description,_this.quantity,_this.createdAt,_this.updatedAt,_this.purchasePrice,_this.purchaseTime,_this.purchaseFrom,_this.insuranceValue,_this.insured,_this.insuranceProvider,_this.insurancePolicyNumber,_this.insuranceStartDate,_this.insuranceEndDate,_this.insuranceNotes,_this.lifetimeWarranty,_this.warrantyExpires,_this.warrantyDetails,_this.serialNumber,_this.modelNumber,_this.manufacturer,_this.itemType,_this.condition,_this.lowStockThreshold,_this.notes,_this.location,const DeepCollectionEquality().hash(_this.tags),_this.parent,const DeepCollectionEquality().hash(_this.attachments),const DeepCollectionEquality().hash(_this.fields),_this.archived,_this.syncChildItemsLocations,_this.soldTime,_this.soldTo,_this.soldPrice,_this.soldNotes,_this.barcode,_this.templateId,_this.version]);
}

@override
String toString() {
  final _this = this as ItemDetail;
  return 'ItemDetail(id: ${_this.id}, assetId: ${_this.assetId}, name: ${_this.name}, description: ${_this.description}, quantity: ${_this.quantity}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, purchasePrice: ${_this.purchasePrice}, purchaseTime: ${_this.purchaseTime}, purchaseFrom: ${_this.purchaseFrom}, insuranceValue: ${_this.insuranceValue}, insured: ${_this.insured}, insuranceProvider: ${_this.insuranceProvider}, insurancePolicyNumber: ${_this.insurancePolicyNumber}, insuranceStartDate: ${_this.insuranceStartDate}, insuranceEndDate: ${_this.insuranceEndDate}, insuranceNotes: ${_this.insuranceNotes}, lifetimeWarranty: ${_this.lifetimeWarranty}, warrantyExpires: ${_this.warrantyExpires}, warrantyDetails: ${_this.warrantyDetails}, serialNumber: ${_this.serialNumber}, modelNumber: ${_this.modelNumber}, manufacturer: ${_this.manufacturer}, itemType: ${_this.itemType}, condition: ${_this.condition}, lowStockThreshold: ${_this.lowStockThreshold}, notes: ${_this.notes}, location: ${_this.location}, tags: ${_this.tags}, parent: ${_this.parent}, attachments: ${_this.attachments}, fields: ${_this.fields}, archived: ${_this.archived}, syncChildItemsLocations: ${_this.syncChildItemsLocations}, soldTime: ${_this.soldTime}, soldTo: ${_this.soldTo}, soldPrice: ${_this.soldPrice}, soldNotes: ${_this.soldNotes}, barcode: ${_this.barcode}, templateId: ${_this.templateId}, version: ${_this.version})';
}


}

/// @nodoc
abstract mixin class $ItemDetailCopyWith<$Res>  {
  factory $ItemDetailCopyWith(ItemDetail value, $Res Function(ItemDetail) _then) = _$ItemDetailCopyWithImpl;
@useResult
$Res call({
 String id, String assetId, String name, String? description, int quantity, DateTime createdAt, DateTime updatedAt,@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? purchasePrice,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? purchaseTime, String? purchaseFrom,@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? insuranceValue, bool insured, String? insuranceProvider, String? insurancePolicyNumber,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? insuranceStartDate,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? insuranceEndDate, String? insuranceNotes, bool lifetimeWarranty,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? warrantyExpires, String? warrantyDetails, String? serialNumber, String? modelNumber, String? manufacturer, String? itemType, String? condition, int lowStockThreshold, String? notes, ItemLocationSummary? location, List<ItemTagSummary> tags, ItemSummary? parent, List<ItemAttachment> attachments, List<ItemCustomField> fields, bool archived, bool syncChildItemsLocations,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? soldTime, String? soldTo,@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? soldPrice, String? soldNotes, String? barcode, String? templateId, int? version
});


$ItemLocationSummaryCopyWith<$Res>? get location;$ItemSummaryCopyWith<$Res>? get parent;

}
/// @nodoc
class _$ItemDetailCopyWithImpl<$Res>
    implements $ItemDetailCopyWith<$Res> {
  _$ItemDetailCopyWithImpl(this._self, this._then);

  final ItemDetail _self;
  final $Res Function(ItemDetail) _then;

/// Create a copy of ItemDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? assetId = null,Object? name = null,Object? description = freezed,Object? quantity = null,Object? createdAt = null,Object? updatedAt = null,Object? purchasePrice = freezed,Object? purchaseTime = freezed,Object? purchaseFrom = freezed,Object? insuranceValue = freezed,Object? insured = null,Object? insuranceProvider = freezed,Object? insurancePolicyNumber = freezed,Object? insuranceStartDate = freezed,Object? insuranceEndDate = freezed,Object? insuranceNotes = freezed,Object? lifetimeWarranty = null,Object? warrantyExpires = freezed,Object? warrantyDetails = freezed,Object? serialNumber = freezed,Object? modelNumber = freezed,Object? manufacturer = freezed,Object? itemType = freezed,Object? condition = freezed,Object? lowStockThreshold = null,Object? notes = freezed,Object? location = freezed,Object? tags = null,Object? parent = freezed,Object? attachments = null,Object? fields = null,Object? archived = null,Object? syncChildItemsLocations = null,Object? soldTime = freezed,Object? soldTo = freezed,Object? soldPrice = freezed,Object? soldNotes = freezed,Object? barcode = freezed,Object? templateId = freezed,Object? version = freezed,}) {
  return _then(ItemDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,assetId: null == assetId ? _self.assetId : assetId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,purchasePrice: freezed == purchasePrice ? _self.purchasePrice : purchasePrice // ignore: cast_nullable_to_non_nullable
as num?,purchaseTime: freezed == purchaseTime ? _self.purchaseTime : purchaseTime // ignore: cast_nullable_to_non_nullable
as DateTime?,purchaseFrom: freezed == purchaseFrom ? _self.purchaseFrom : purchaseFrom // ignore: cast_nullable_to_non_nullable
as String?,insuranceValue: freezed == insuranceValue ? _self.insuranceValue : insuranceValue // ignore: cast_nullable_to_non_nullable
as num?,insured: null == insured ? _self.insured : insured // ignore: cast_nullable_to_non_nullable
as bool,insuranceProvider: freezed == insuranceProvider ? _self.insuranceProvider : insuranceProvider // ignore: cast_nullable_to_non_nullable
as String?,insurancePolicyNumber: freezed == insurancePolicyNumber ? _self.insurancePolicyNumber : insurancePolicyNumber // ignore: cast_nullable_to_non_nullable
as String?,insuranceStartDate: freezed == insuranceStartDate ? _self.insuranceStartDate : insuranceStartDate // ignore: cast_nullable_to_non_nullable
as DateTime?,insuranceEndDate: freezed == insuranceEndDate ? _self.insuranceEndDate : insuranceEndDate // ignore: cast_nullable_to_non_nullable
as DateTime?,insuranceNotes: freezed == insuranceNotes ? _self.insuranceNotes : insuranceNotes // ignore: cast_nullable_to_non_nullable
as String?,lifetimeWarranty: null == lifetimeWarranty ? _self.lifetimeWarranty : lifetimeWarranty // ignore: cast_nullable_to_non_nullable
as bool,warrantyExpires: freezed == warrantyExpires ? _self.warrantyExpires : warrantyExpires // ignore: cast_nullable_to_non_nullable
as DateTime?,warrantyDetails: freezed == warrantyDetails ? _self.warrantyDetails : warrantyDetails // ignore: cast_nullable_to_non_nullable
as String?,serialNumber: freezed == serialNumber ? _self.serialNumber : serialNumber // ignore: cast_nullable_to_non_nullable
as String?,modelNumber: freezed == modelNumber ? _self.modelNumber : modelNumber // ignore: cast_nullable_to_non_nullable
as String?,manufacturer: freezed == manufacturer ? _self.manufacturer : manufacturer // ignore: cast_nullable_to_non_nullable
as String?,itemType: freezed == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as String?,condition: freezed == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String?,lowStockThreshold: null == lowStockThreshold ? _self.lowStockThreshold : lowStockThreshold // ignore: cast_nullable_to_non_nullable
as int,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as ItemLocationSummary?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<ItemTagSummary>,parent: freezed == parent ? _self.parent : parent // ignore: cast_nullable_to_non_nullable
as ItemSummary?,attachments: null == attachments ? _self.attachments : attachments // ignore: cast_nullable_to_non_nullable
as List<ItemAttachment>,fields: null == fields ? _self.fields : fields // ignore: cast_nullable_to_non_nullable
as List<ItemCustomField>,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,syncChildItemsLocations: null == syncChildItemsLocations ? _self.syncChildItemsLocations : syncChildItemsLocations // ignore: cast_nullable_to_non_nullable
as bool,soldTime: freezed == soldTime ? _self.soldTime : soldTime // ignore: cast_nullable_to_non_nullable
as DateTime?,soldTo: freezed == soldTo ? _self.soldTo : soldTo // ignore: cast_nullable_to_non_nullable
as String?,soldPrice: freezed == soldPrice ? _self.soldPrice : soldPrice // ignore: cast_nullable_to_non_nullable
as num?,soldNotes: freezed == soldNotes ? _self.soldNotes : soldNotes // ignore: cast_nullable_to_non_nullable
as String?,barcode: freezed == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String?,templateId: freezed == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of ItemDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemLocationSummaryCopyWith<$Res>? get location {
    if (_self.location == null) {
    return null;
  }

  return $ItemLocationSummaryCopyWith<$Res>(_self.location!, (value) {
    return _then(_self.copyWith(location: value));
  });
}/// Create a copy of ItemDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemSummaryCopyWith<$Res>? get parent {
    if (_self.parent == null) {
    return null;
  }

  return $ItemSummaryCopyWith<$Res>(_self.parent!, (value) {
    return _then(_self.copyWith(parent: value));
  });
}
}


/// Adds pattern-matching-related methods to [ItemDetail].
extension ItemDetailPatterns on ItemDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemDetail value)  $default,){
final _that = this;
switch (_that) {
case _ItemDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemDetail value)?  $default,){
final _that = this;
switch (_that) {
case _ItemDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String assetId,  String name,  String? description,  int quantity,  DateTime createdAt,  DateTime updatedAt, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? purchasePrice, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? purchaseTime,  String? purchaseFrom, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? insuranceValue,  bool insured,  String? insuranceProvider,  String? insurancePolicyNumber, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? insuranceStartDate, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? insuranceEndDate,  String? insuranceNotes,  bool lifetimeWarranty, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? warrantyExpires,  String? warrantyDetails,  String? serialNumber,  String? modelNumber,  String? manufacturer,  String? itemType,  String? condition,  int lowStockThreshold,  String? notes,  ItemLocationSummary? location,  List<ItemTagSummary> tags,  ItemSummary? parent,  List<ItemAttachment> attachments,  List<ItemCustomField> fields,  bool archived,  bool syncChildItemsLocations, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? soldTime,  String? soldTo, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? soldPrice,  String? soldNotes,  String? barcode,  String? templateId,  int? version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemDetail() when $default != null:
return $default(_that.id,_that.assetId,_that.name,_that.description,_that.quantity,_that.createdAt,_that.updatedAt,_that.purchasePrice,_that.purchaseTime,_that.purchaseFrom,_that.insuranceValue,_that.insured,_that.insuranceProvider,_that.insurancePolicyNumber,_that.insuranceStartDate,_that.insuranceEndDate,_that.insuranceNotes,_that.lifetimeWarranty,_that.warrantyExpires,_that.warrantyDetails,_that.serialNumber,_that.modelNumber,_that.manufacturer,_that.itemType,_that.condition,_that.lowStockThreshold,_that.notes,_that.location,_that.tags,_that.parent,_that.attachments,_that.fields,_that.archived,_that.syncChildItemsLocations,_that.soldTime,_that.soldTo,_that.soldPrice,_that.soldNotes,_that.barcode,_that.templateId,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String assetId,  String name,  String? description,  int quantity,  DateTime createdAt,  DateTime updatedAt, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? purchasePrice, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? purchaseTime,  String? purchaseFrom, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? insuranceValue,  bool insured,  String? insuranceProvider,  String? insurancePolicyNumber, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? insuranceStartDate, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? insuranceEndDate,  String? insuranceNotes,  bool lifetimeWarranty, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? warrantyExpires,  String? warrantyDetails,  String? serialNumber,  String? modelNumber,  String? manufacturer,  String? itemType,  String? condition,  int lowStockThreshold,  String? notes,  ItemLocationSummary? location,  List<ItemTagSummary> tags,  ItemSummary? parent,  List<ItemAttachment> attachments,  List<ItemCustomField> fields,  bool archived,  bool syncChildItemsLocations, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? soldTime,  String? soldTo, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? soldPrice,  String? soldNotes,  String? barcode,  String? templateId,  int? version)  $default,) {final _that = this;
switch (_that) {
case _ItemDetail():
return $default(_that.id,_that.assetId,_that.name,_that.description,_that.quantity,_that.createdAt,_that.updatedAt,_that.purchasePrice,_that.purchaseTime,_that.purchaseFrom,_that.insuranceValue,_that.insured,_that.insuranceProvider,_that.insurancePolicyNumber,_that.insuranceStartDate,_that.insuranceEndDate,_that.insuranceNotes,_that.lifetimeWarranty,_that.warrantyExpires,_that.warrantyDetails,_that.serialNumber,_that.modelNumber,_that.manufacturer,_that.itemType,_that.condition,_that.lowStockThreshold,_that.notes,_that.location,_that.tags,_that.parent,_that.attachments,_that.fields,_that.archived,_that.syncChildItemsLocations,_that.soldTime,_that.soldTo,_that.soldPrice,_that.soldNotes,_that.barcode,_that.templateId,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String assetId,  String name,  String? description,  int quantity,  DateTime createdAt,  DateTime updatedAt, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? purchasePrice, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? purchaseTime,  String? purchaseFrom, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? insuranceValue,  bool insured,  String? insuranceProvider,  String? insurancePolicyNumber, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? insuranceStartDate, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? insuranceEndDate,  String? insuranceNotes,  bool lifetimeWarranty, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? warrantyExpires,  String? warrantyDetails,  String? serialNumber,  String? modelNumber,  String? manufacturer,  String? itemType,  String? condition,  int lowStockThreshold,  String? notes,  ItemLocationSummary? location,  List<ItemTagSummary> tags,  ItemSummary? parent,  List<ItemAttachment> attachments,  List<ItemCustomField> fields,  bool archived,  bool syncChildItemsLocations, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? soldTime,  String? soldTo, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? soldPrice,  String? soldNotes,  String? barcode,  String? templateId,  int? version)?  $default,) {final _that = this;
switch (_that) {
case _ItemDetail() when $default != null:
return $default(_that.id,_that.assetId,_that.name,_that.description,_that.quantity,_that.createdAt,_that.updatedAt,_that.purchasePrice,_that.purchaseTime,_that.purchaseFrom,_that.insuranceValue,_that.insured,_that.insuranceProvider,_that.insurancePolicyNumber,_that.insuranceStartDate,_that.insuranceEndDate,_that.insuranceNotes,_that.lifetimeWarranty,_that.warrantyExpires,_that.warrantyDetails,_that.serialNumber,_that.modelNumber,_that.manufacturer,_that.itemType,_that.condition,_that.lowStockThreshold,_that.notes,_that.location,_that.tags,_that.parent,_that.attachments,_that.fields,_that.archived,_that.syncChildItemsLocations,_that.soldTime,_that.soldTo,_that.soldPrice,_that.soldNotes,_that.barcode,_that.templateId,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemDetail extends ItemDetail {
  const _ItemDetail({required this.id, required this.assetId, required this.name, this.description, required this.quantity, required this.createdAt, required this.updatedAt, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) this.purchasePrice, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) this.purchaseTime, this.purchaseFrom, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) this.insuranceValue, this.insured = false, this.insuranceProvider, this.insurancePolicyNumber, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) this.insuranceStartDate, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) this.insuranceEndDate, this.insuranceNotes, this.lifetimeWarranty = false, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) this.warrantyExpires, this.warrantyDetails, this.serialNumber, this.modelNumber, this.manufacturer, this.itemType, this.condition, this.lowStockThreshold = 0, this.notes, this.location,  List<ItemTagSummary> tags = const <ItemTagSummary>[], this.parent,  List<ItemAttachment> attachments = const <ItemAttachment>[],  List<ItemCustomField> fields = const <ItemCustomField>[], this.archived = false, this.syncChildItemsLocations = false, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) this.soldTime, this.soldTo, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) this.soldPrice, this.soldNotes, this.barcode, this.templateId, this.version}): _tags = tags,_attachments = attachments,_fields = fields,super._();
  factory _ItemDetail.fromJson(Map<String, dynamic> json) => _$ItemDetailFromJson(json);

@override final  String id;
@override final  String assetId;
@override final  String name;
@override final  String? description;
@override final  int quantity;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) final  num? purchasePrice;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) final  DateTime? purchaseTime;
@override final  String? purchaseFrom;
@override@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) final  num? insuranceValue;
@override@JsonKey() final  bool insured;
@override final  String? insuranceProvider;
@override final  String? insurancePolicyNumber;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) final  DateTime? insuranceStartDate;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) final  DateTime? insuranceEndDate;
@override final  String? insuranceNotes;
@override@JsonKey() final  bool lifetimeWarranty;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) final  DateTime? warrantyExpires;
@override final  String? warrantyDetails;
@override final  String? serialNumber;
@override final  String? modelNumber;
@override final  String? manufacturer;
@override final  String? itemType;
@override final  String? condition;
@override@JsonKey() final  int lowStockThreshold;
@override final  String? notes;
@override final  ItemLocationSummary? location;
 final  List<ItemTagSummary> _tags;
@override@JsonKey() List<ItemTagSummary> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override final  ItemSummary? parent;
 final  List<ItemAttachment> _attachments;
@override@JsonKey() List<ItemAttachment> get attachments {
  if (_attachments is EqualUnmodifiableListView) return _attachments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_attachments);
}

 final  List<ItemCustomField> _fields;
@override@JsonKey() List<ItemCustomField> get fields {
  if (_fields is EqualUnmodifiableListView) return _fields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_fields);
}

@override@JsonKey() final  bool archived;
@override@JsonKey() final  bool syncChildItemsLocations;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) final  DateTime? soldTime;
@override final  String? soldTo;
@override@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) final  num? soldPrice;
@override final  String? soldNotes;
@override final  String? barcode;
/// Template the item was created from (TPL7); null otherwise.
@override final  String? templateId;
/// Row version for optimistic concurrency (`If-Match`). Null from a
/// backend that predates versions.
@override final  int? version;

/// Create a copy of ItemDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemDetailCopyWith<_ItemDetail> get copyWith => __$ItemDetailCopyWithImpl<_ItemDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemDetailToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.assetId, assetId) || other.assetId == assetId)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.purchasePrice, purchasePrice) || other.purchasePrice == purchasePrice)&&(identical(other.purchaseTime, purchaseTime) || other.purchaseTime == purchaseTime)&&(identical(other.purchaseFrom, purchaseFrom) || other.purchaseFrom == purchaseFrom)&&(identical(other.insuranceValue, insuranceValue) || other.insuranceValue == insuranceValue)&&(identical(other.insured, insured) || other.insured == insured)&&(identical(other.insuranceProvider, insuranceProvider) || other.insuranceProvider == insuranceProvider)&&(identical(other.insurancePolicyNumber, insurancePolicyNumber) || other.insurancePolicyNumber == insurancePolicyNumber)&&(identical(other.insuranceStartDate, insuranceStartDate) || other.insuranceStartDate == insuranceStartDate)&&(identical(other.insuranceEndDate, insuranceEndDate) || other.insuranceEndDate == insuranceEndDate)&&(identical(other.insuranceNotes, insuranceNotes) || other.insuranceNotes == insuranceNotes)&&(identical(other.lifetimeWarranty, lifetimeWarranty) || other.lifetimeWarranty == lifetimeWarranty)&&(identical(other.warrantyExpires, warrantyExpires) || other.warrantyExpires == warrantyExpires)&&(identical(other.warrantyDetails, warrantyDetails) || other.warrantyDetails == warrantyDetails)&&(identical(other.serialNumber, serialNumber) || other.serialNumber == serialNumber)&&(identical(other.modelNumber, modelNumber) || other.modelNumber == modelNumber)&&(identical(other.manufacturer, manufacturer) || other.manufacturer == manufacturer)&&(identical(other.itemType, itemType) || other.itemType == itemType)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.lowStockThreshold, lowStockThreshold) || other.lowStockThreshold == lowStockThreshold)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.location, location) || other.location == location)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.parent, parent) || other.parent == parent)&&const DeepCollectionEquality().equals(other.attachments, _attachments)&&const DeepCollectionEquality().equals(other.fields, _fields)&&(identical(other.archived, archived) || other.archived == archived)&&(identical(other.syncChildItemsLocations, syncChildItemsLocations) || other.syncChildItemsLocations == syncChildItemsLocations)&&(identical(other.soldTime, soldTime) || other.soldTime == soldTime)&&(identical(other.soldTo, soldTo) || other.soldTo == soldTo)&&(identical(other.soldPrice, soldPrice) || other.soldPrice == soldPrice)&&(identical(other.soldNotes, soldNotes) || other.soldNotes == soldNotes)&&(identical(other.barcode, barcode) || other.barcode == barcode)&&(identical(other.templateId, templateId) || other.templateId == templateId)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,assetId,name,description,quantity,createdAt,updatedAt,purchasePrice,purchaseTime,purchaseFrom,insuranceValue,insured,insuranceProvider,insurancePolicyNumber,insuranceStartDate,insuranceEndDate,insuranceNotes,lifetimeWarranty,warrantyExpires,warrantyDetails,serialNumber,modelNumber,manufacturer,itemType,condition,lowStockThreshold,notes,location,const DeepCollectionEquality().hash(_tags),parent,const DeepCollectionEquality().hash(_attachments),const DeepCollectionEquality().hash(_fields),archived,syncChildItemsLocations,soldTime,soldTo,soldPrice,soldNotes,barcode,templateId,version]);
}

@override
String toString() {
    return 'ItemDetail(id: $id, assetId: $assetId, name: $name, description: $description, quantity: $quantity, createdAt: $createdAt, updatedAt: $updatedAt, purchasePrice: $purchasePrice, purchaseTime: $purchaseTime, purchaseFrom: $purchaseFrom, insuranceValue: $insuranceValue, insured: $insured, insuranceProvider: $insuranceProvider, insurancePolicyNumber: $insurancePolicyNumber, insuranceStartDate: $insuranceStartDate, insuranceEndDate: $insuranceEndDate, insuranceNotes: $insuranceNotes, lifetimeWarranty: $lifetimeWarranty, warrantyExpires: $warrantyExpires, warrantyDetails: $warrantyDetails, serialNumber: $serialNumber, modelNumber: $modelNumber, manufacturer: $manufacturer, itemType: $itemType, condition: $condition, lowStockThreshold: $lowStockThreshold, notes: $notes, location: $location, tags: $tags, parent: $parent, attachments: $attachments, fields: $fields, archived: $archived, syncChildItemsLocations: $syncChildItemsLocations, soldTime: $soldTime, soldTo: $soldTo, soldPrice: $soldPrice, soldNotes: $soldNotes, barcode: $barcode, templateId: $templateId, version: $version)';
}


}

/// @nodoc
abstract mixin class _$ItemDetailCopyWith<$Res> implements $ItemDetailCopyWith<$Res> {
  factory _$ItemDetailCopyWith(_ItemDetail value, $Res Function(_ItemDetail) _then) = __$ItemDetailCopyWithImpl;
@override @useResult
$Res call({
 String id, String assetId, String name, String? description, int quantity, DateTime createdAt, DateTime updatedAt,@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? purchasePrice,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? purchaseTime, String? purchaseFrom,@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? insuranceValue, bool insured, String? insuranceProvider, String? insurancePolicyNumber,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? insuranceStartDate,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? insuranceEndDate, String? insuranceNotes, bool lifetimeWarranty,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? warrantyExpires, String? warrantyDetails, String? serialNumber, String? modelNumber, String? manufacturer, String? itemType, String? condition, int lowStockThreshold, String? notes, ItemLocationSummary? location, List<ItemTagSummary> tags, ItemSummary? parent, List<ItemAttachment> attachments, List<ItemCustomField> fields, bool archived, bool syncChildItemsLocations,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? soldTime, String? soldTo,@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? soldPrice, String? soldNotes, String? barcode, String? templateId, int? version
});


@override $ItemLocationSummaryCopyWith<$Res>? get location;@override $ItemSummaryCopyWith<$Res>? get parent;

}
/// @nodoc
class __$ItemDetailCopyWithImpl<$Res>
    implements _$ItemDetailCopyWith<$Res> {
  __$ItemDetailCopyWithImpl(this._self, this._then);

  final _ItemDetail _self;
  final $Res Function(_ItemDetail) _then;

/// Create a copy of ItemDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? assetId = null,Object? name = null,Object? description = freezed,Object? quantity = null,Object? createdAt = null,Object? updatedAt = null,Object? purchasePrice = freezed,Object? purchaseTime = freezed,Object? purchaseFrom = freezed,Object? insuranceValue = freezed,Object? insured = null,Object? insuranceProvider = freezed,Object? insurancePolicyNumber = freezed,Object? insuranceStartDate = freezed,Object? insuranceEndDate = freezed,Object? insuranceNotes = freezed,Object? lifetimeWarranty = null,Object? warrantyExpires = freezed,Object? warrantyDetails = freezed,Object? serialNumber = freezed,Object? modelNumber = freezed,Object? manufacturer = freezed,Object? itemType = freezed,Object? condition = freezed,Object? lowStockThreshold = null,Object? notes = freezed,Object? location = freezed,Object? tags = null,Object? parent = freezed,Object? attachments = null,Object? fields = null,Object? archived = null,Object? syncChildItemsLocations = null,Object? soldTime = freezed,Object? soldTo = freezed,Object? soldPrice = freezed,Object? soldNotes = freezed,Object? barcode = freezed,Object? templateId = freezed,Object? version = freezed,}) {
  return _then(_ItemDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,assetId: null == assetId ? _self.assetId : assetId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,purchasePrice: freezed == purchasePrice ? _self.purchasePrice : purchasePrice // ignore: cast_nullable_to_non_nullable
as num?,purchaseTime: freezed == purchaseTime ? _self.purchaseTime : purchaseTime // ignore: cast_nullable_to_non_nullable
as DateTime?,purchaseFrom: freezed == purchaseFrom ? _self.purchaseFrom : purchaseFrom // ignore: cast_nullable_to_non_nullable
as String?,insuranceValue: freezed == insuranceValue ? _self.insuranceValue : insuranceValue // ignore: cast_nullable_to_non_nullable
as num?,insured: null == insured ? _self.insured : insured // ignore: cast_nullable_to_non_nullable
as bool,insuranceProvider: freezed == insuranceProvider ? _self.insuranceProvider : insuranceProvider // ignore: cast_nullable_to_non_nullable
as String?,insurancePolicyNumber: freezed == insurancePolicyNumber ? _self.insurancePolicyNumber : insurancePolicyNumber // ignore: cast_nullable_to_non_nullable
as String?,insuranceStartDate: freezed == insuranceStartDate ? _self.insuranceStartDate : insuranceStartDate // ignore: cast_nullable_to_non_nullable
as DateTime?,insuranceEndDate: freezed == insuranceEndDate ? _self.insuranceEndDate : insuranceEndDate // ignore: cast_nullable_to_non_nullable
as DateTime?,insuranceNotes: freezed == insuranceNotes ? _self.insuranceNotes : insuranceNotes // ignore: cast_nullable_to_non_nullable
as String?,lifetimeWarranty: null == lifetimeWarranty ? _self.lifetimeWarranty : lifetimeWarranty // ignore: cast_nullable_to_non_nullable
as bool,warrantyExpires: freezed == warrantyExpires ? _self.warrantyExpires : warrantyExpires // ignore: cast_nullable_to_non_nullable
as DateTime?,warrantyDetails: freezed == warrantyDetails ? _self.warrantyDetails : warrantyDetails // ignore: cast_nullable_to_non_nullable
as String?,serialNumber: freezed == serialNumber ? _self.serialNumber : serialNumber // ignore: cast_nullable_to_non_nullable
as String?,modelNumber: freezed == modelNumber ? _self.modelNumber : modelNumber // ignore: cast_nullable_to_non_nullable
as String?,manufacturer: freezed == manufacturer ? _self.manufacturer : manufacturer // ignore: cast_nullable_to_non_nullable
as String?,itemType: freezed == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as String?,condition: freezed == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String?,lowStockThreshold: null == lowStockThreshold ? _self.lowStockThreshold : lowStockThreshold // ignore: cast_nullable_to_non_nullable
as int,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as ItemLocationSummary?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<ItemTagSummary>,parent: freezed == parent ? _self.parent : parent // ignore: cast_nullable_to_non_nullable
as ItemSummary?,attachments: null == attachments ? _self._attachments : attachments // ignore: cast_nullable_to_non_nullable
as List<ItemAttachment>,fields: null == fields ? _self._fields : fields // ignore: cast_nullable_to_non_nullable
as List<ItemCustomField>,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,syncChildItemsLocations: null == syncChildItemsLocations ? _self.syncChildItemsLocations : syncChildItemsLocations // ignore: cast_nullable_to_non_nullable
as bool,soldTime: freezed == soldTime ? _self.soldTime : soldTime // ignore: cast_nullable_to_non_nullable
as DateTime?,soldTo: freezed == soldTo ? _self.soldTo : soldTo // ignore: cast_nullable_to_non_nullable
as String?,soldPrice: freezed == soldPrice ? _self.soldPrice : soldPrice // ignore: cast_nullable_to_non_nullable
as num?,soldNotes: freezed == soldNotes ? _self.soldNotes : soldNotes // ignore: cast_nullable_to_non_nullable
as String?,barcode: freezed == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String?,templateId: freezed == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of ItemDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemLocationSummaryCopyWith<$Res>? get location {
    if (_self.location == null) {
    return null;
  }

  return $ItemLocationSummaryCopyWith<$Res>(_self.location!, (value) {
    return _then(_self.copyWith(location: value));
  });
}/// Create a copy of ItemDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemSummaryCopyWith<$Res>? get parent {
    if (_self.parent == null) {
    return null;
  }

  return $ItemSummaryCopyWith<$Res>(_self.parent!, (value) {
    return _then(_self.copyWith(parent: value));
  });
}
}


/// @nodoc
mixin _$ItemsPage {

 int get page; int get pageSize; int get total; List<ItemSummary> get items;
/// Create a copy of ItemsPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemsPageCopyWith<ItemsPage> get copyWith => _$ItemsPageCopyWithImpl<ItemsPage>(this as ItemsPage, _$identity);

  /// Serializes this ItemsPage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemsPage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemsPage&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.pageSize, _this.pageSize) || other.pageSize == _this.pageSize)&&(identical(other.total, _this.total) || other.total == _this.total)&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemsPage;
  return Object.hash(runtimeType,_this.page,_this.pageSize,_this.total,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as ItemsPage;
  return 'ItemsPage(page: ${_this.page}, pageSize: ${_this.pageSize}, total: ${_this.total}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $ItemsPageCopyWith<$Res>  {
  factory $ItemsPageCopyWith(ItemsPage value, $Res Function(ItemsPage) _then) = _$ItemsPageCopyWithImpl;
@useResult
$Res call({
 int page, int pageSize, int total, List<ItemSummary> items
});




}
/// @nodoc
class _$ItemsPageCopyWithImpl<$Res>
    implements $ItemsPageCopyWith<$Res> {
  _$ItemsPageCopyWithImpl(this._self, this._then);

  final ItemsPage _self;
  final $Res Function(ItemsPage) _then;

/// Create a copy of ItemsPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? page = null,Object? pageSize = null,Object? total = null,Object? items = null,}) {
  return _then(ItemsPage(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ItemSummary>,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemsPage].
extension ItemsPagePatterns on ItemsPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemsPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemsPage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemsPage value)  $default,){
final _that = this;
switch (_that) {
case _ItemsPage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemsPage value)?  $default,){
final _that = this;
switch (_that) {
case _ItemsPage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int page,  int pageSize,  int total,  List<ItemSummary> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemsPage() when $default != null:
return $default(_that.page,_that.pageSize,_that.total,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int page,  int pageSize,  int total,  List<ItemSummary> items)  $default,) {final _that = this;
switch (_that) {
case _ItemsPage():
return $default(_that.page,_that.pageSize,_that.total,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int page,  int pageSize,  int total,  List<ItemSummary> items)?  $default,) {final _that = this;
switch (_that) {
case _ItemsPage() when $default != null:
return $default(_that.page,_that.pageSize,_that.total,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemsPage implements ItemsPage {
  const _ItemsPage({this.page = 1, this.pageSize = 0, this.total = 0,  List<ItemSummary> items = const <ItemSummary>[]}): _items = items;
  factory _ItemsPage.fromJson(Map<String, dynamic> json) => _$ItemsPageFromJson(json);

@override@JsonKey() final  int page;
@override@JsonKey() final  int pageSize;
@override@JsonKey() final  int total;
 final  List<ItemSummary> _items;
@override@JsonKey() List<ItemSummary> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of ItemsPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemsPageCopyWith<_ItemsPage> get copyWith => __$ItemsPageCopyWithImpl<_ItemsPage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemsPageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemsPage&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,page,pageSize,total,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'ItemsPage(page: $page, pageSize: $pageSize, total: $total, items: $items)';
}


}

/// @nodoc
abstract mixin class _$ItemsPageCopyWith<$Res> implements $ItemsPageCopyWith<$Res> {
  factory _$ItemsPageCopyWith(_ItemsPage value, $Res Function(_ItemsPage) _then) = __$ItemsPageCopyWithImpl;
@override @useResult
$Res call({
 int page, int pageSize, int total, List<ItemSummary> items
});




}
/// @nodoc
class __$ItemsPageCopyWithImpl<$Res>
    implements _$ItemsPageCopyWith<$Res> {
  __$ItemsPageCopyWithImpl(this._self, this._then);

  final _ItemsPage _self;
  final $Res Function(_ItemsPage) _then;

/// Create a copy of ItemsPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? page = null,Object? pageSize = null,Object? total = null,Object? items = null,}) {
  return _then(_ItemsPage(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ItemSummary>,
  ));
}


}

/// @nodoc
mixin _$ItemsQuery {

 String get search; List<String> get locationIds; List<String> get tagIds; bool get includeArchived; PhotoFilter get photoFilter; ItemsSort get sort; int get page; int get pageSize;@JsonKey(includeIfNull: false) String? get parentId; bool get negateTags; List<String> get customFieldFilters; List<String> get itemTypes; List<String> get assignedModules;
/// Create a copy of ItemsQuery
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemsQueryCopyWith<ItemsQuery> get copyWith => _$ItemsQueryCopyWithImpl<ItemsQuery>(this as ItemsQuery, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ItemsQuery;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemsQuery&&(identical(other.search, _this.search) || other.search == _this.search)&&const DeepCollectionEquality().equals(other.locationIds, _this.locationIds)&&const DeepCollectionEquality().equals(other.tagIds, _this.tagIds)&&(identical(other.includeArchived, _this.includeArchived) || other.includeArchived == _this.includeArchived)&&(identical(other.photoFilter, _this.photoFilter) || other.photoFilter == _this.photoFilter)&&(identical(other.sort, _this.sort) || other.sort == _this.sort)&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.pageSize, _this.pageSize) || other.pageSize == _this.pageSize)&&(identical(other.parentId, _this.parentId) || other.parentId == _this.parentId)&&(identical(other.negateTags, _this.negateTags) || other.negateTags == _this.negateTags)&&const DeepCollectionEquality().equals(other.customFieldFilters, _this.customFieldFilters)&&const DeepCollectionEquality().equals(other.itemTypes, _this.itemTypes)&&const DeepCollectionEquality().equals(other.assignedModules, _this.assignedModules));
}


@override
int get hashCode {
  final _this = this as ItemsQuery;
  return Object.hash(runtimeType,_this.search,const DeepCollectionEquality().hash(_this.locationIds),const DeepCollectionEquality().hash(_this.tagIds),_this.includeArchived,_this.photoFilter,_this.sort,_this.page,_this.pageSize,_this.parentId,_this.negateTags,const DeepCollectionEquality().hash(_this.customFieldFilters),const DeepCollectionEquality().hash(_this.itemTypes),const DeepCollectionEquality().hash(_this.assignedModules));
}

@override
String toString() {
  final _this = this as ItemsQuery;
  return 'ItemsQuery(search: ${_this.search}, locationIds: ${_this.locationIds}, tagIds: ${_this.tagIds}, includeArchived: ${_this.includeArchived}, photoFilter: ${_this.photoFilter}, sort: ${_this.sort}, page: ${_this.page}, pageSize: ${_this.pageSize}, parentId: ${_this.parentId}, negateTags: ${_this.negateTags}, customFieldFilters: ${_this.customFieldFilters}, itemTypes: ${_this.itemTypes}, assignedModules: ${_this.assignedModules})';
}


}

/// @nodoc
abstract mixin class $ItemsQueryCopyWith<$Res>  {
  factory $ItemsQueryCopyWith(ItemsQuery value, $Res Function(ItemsQuery) _then) = _$ItemsQueryCopyWithImpl;
@useResult
$Res call({
 String search, List<String> locationIds, List<String> tagIds, bool includeArchived, PhotoFilter photoFilter, ItemsSort sort, int page, int pageSize,@JsonKey(includeIfNull: false) String? parentId, bool negateTags, List<String> customFieldFilters, List<String> itemTypes, List<String> assignedModules
});




}
/// @nodoc
class _$ItemsQueryCopyWithImpl<$Res>
    implements $ItemsQueryCopyWith<$Res> {
  _$ItemsQueryCopyWithImpl(this._self, this._then);

  final ItemsQuery _self;
  final $Res Function(ItemsQuery) _then;

/// Create a copy of ItemsQuery
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? search = null,Object? locationIds = null,Object? tagIds = null,Object? includeArchived = null,Object? photoFilter = null,Object? sort = null,Object? page = null,Object? pageSize = null,Object? parentId = freezed,Object? negateTags = null,Object? customFieldFilters = null,Object? itemTypes = null,Object? assignedModules = null,}) {
  return _then(ItemsQuery(
search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,locationIds: null == locationIds ? _self.locationIds : locationIds // ignore: cast_nullable_to_non_nullable
as List<String>,tagIds: null == tagIds ? _self.tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as List<String>,includeArchived: null == includeArchived ? _self.includeArchived : includeArchived // ignore: cast_nullable_to_non_nullable
as bool,photoFilter: null == photoFilter ? _self.photoFilter : photoFilter // ignore: cast_nullable_to_non_nullable
as PhotoFilter,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as ItemsSort,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String?,negateTags: null == negateTags ? _self.negateTags : negateTags // ignore: cast_nullable_to_non_nullable
as bool,customFieldFilters: null == customFieldFilters ? _self.customFieldFilters : customFieldFilters // ignore: cast_nullable_to_non_nullable
as List<String>,itemTypes: null == itemTypes ? _self.itemTypes : itemTypes // ignore: cast_nullable_to_non_nullable
as List<String>,assignedModules: null == assignedModules ? _self.assignedModules : assignedModules // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemsQuery].
extension ItemsQueryPatterns on ItemsQuery {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemsQuery value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemsQuery() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemsQuery value)  $default,){
final _that = this;
switch (_that) {
case _ItemsQuery():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemsQuery value)?  $default,){
final _that = this;
switch (_that) {
case _ItemsQuery() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String search,  List<String> locationIds,  List<String> tagIds,  bool includeArchived,  PhotoFilter photoFilter,  ItemsSort sort,  int page,  int pageSize, @JsonKey(includeIfNull: false)  String? parentId,  bool negateTags,  List<String> customFieldFilters,  List<String> itemTypes,  List<String> assignedModules)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemsQuery() when $default != null:
return $default(_that.search,_that.locationIds,_that.tagIds,_that.includeArchived,_that.photoFilter,_that.sort,_that.page,_that.pageSize,_that.parentId,_that.negateTags,_that.customFieldFilters,_that.itemTypes,_that.assignedModules);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String search,  List<String> locationIds,  List<String> tagIds,  bool includeArchived,  PhotoFilter photoFilter,  ItemsSort sort,  int page,  int pageSize, @JsonKey(includeIfNull: false)  String? parentId,  bool negateTags,  List<String> customFieldFilters,  List<String> itemTypes,  List<String> assignedModules)  $default,) {final _that = this;
switch (_that) {
case _ItemsQuery():
return $default(_that.search,_that.locationIds,_that.tagIds,_that.includeArchived,_that.photoFilter,_that.sort,_that.page,_that.pageSize,_that.parentId,_that.negateTags,_that.customFieldFilters,_that.itemTypes,_that.assignedModules);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String search,  List<String> locationIds,  List<String> tagIds,  bool includeArchived,  PhotoFilter photoFilter,  ItemsSort sort,  int page,  int pageSize, @JsonKey(includeIfNull: false)  String? parentId,  bool negateTags,  List<String> customFieldFilters,  List<String> itemTypes,  List<String> assignedModules)?  $default,) {final _that = this;
switch (_that) {
case _ItemsQuery() when $default != null:
return $default(_that.search,_that.locationIds,_that.tagIds,_that.includeArchived,_that.photoFilter,_that.sort,_that.page,_that.pageSize,_that.parentId,_that.negateTags,_that.customFieldFilters,_that.itemTypes,_that.assignedModules);case _:
  return null;

}
}

}

/// @nodoc


class _ItemsQuery extends ItemsQuery {
  const _ItemsQuery({this.search = '',  List<String> locationIds = const <String>[],  List<String> tagIds = const <String>[], this.includeArchived = false, this.photoFilter = PhotoFilter.any, this.sort = ItemsSort.newest, this.page = 1, this.pageSize = 25, @JsonKey(includeIfNull: false) this.parentId, this.negateTags = false,  List<String> customFieldFilters = const <String>[],  List<String> itemTypes = const <String>[],  List<String> assignedModules = const <String>[]}): _locationIds = locationIds,_tagIds = tagIds,_customFieldFilters = customFieldFilters,_itemTypes = itemTypes,_assignedModules = assignedModules,super._();
  

@override@JsonKey() final  String search;
 final  List<String> _locationIds;
@override@JsonKey() List<String> get locationIds {
  if (_locationIds is EqualUnmodifiableListView) return _locationIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_locationIds);
}

 final  List<String> _tagIds;
@override@JsonKey() List<String> get tagIds {
  if (_tagIds is EqualUnmodifiableListView) return _tagIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tagIds);
}

@override@JsonKey() final  bool includeArchived;
@override@JsonKey() final  PhotoFilter photoFilter;
@override@JsonKey() final  ItemsSort sort;
@override@JsonKey() final  int page;
@override@JsonKey() final  int pageSize;
@override@JsonKey(includeIfNull: false) final  String? parentId;
@override@JsonKey() final  bool negateTags;
 final  List<String> _customFieldFilters;
@override@JsonKey() List<String> get customFieldFilters {
  if (_customFieldFilters is EqualUnmodifiableListView) return _customFieldFilters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_customFieldFilters);
}

 final  List<String> _itemTypes;
@override@JsonKey() List<String> get itemTypes {
  if (_itemTypes is EqualUnmodifiableListView) return _itemTypes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_itemTypes);
}

 final  List<String> _assignedModules;
@override@JsonKey() List<String> get assignedModules {
  if (_assignedModules is EqualUnmodifiableListView) return _assignedModules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_assignedModules);
}


/// Create a copy of ItemsQuery
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemsQueryCopyWith<_ItemsQuery> get copyWith => __$ItemsQueryCopyWithImpl<_ItemsQuery>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemsQuery&&(identical(other.search, search) || other.search == search)&&const DeepCollectionEquality().equals(other.locationIds, _locationIds)&&const DeepCollectionEquality().equals(other.tagIds, _tagIds)&&(identical(other.includeArchived, includeArchived) || other.includeArchived == includeArchived)&&(identical(other.photoFilter, photoFilter) || other.photoFilter == photoFilter)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.parentId, parentId) || other.parentId == parentId)&&(identical(other.negateTags, negateTags) || other.negateTags == negateTags)&&const DeepCollectionEquality().equals(other.customFieldFilters, _customFieldFilters)&&const DeepCollectionEquality().equals(other.itemTypes, _itemTypes)&&const DeepCollectionEquality().equals(other.assignedModules, _assignedModules));
}


@override
int get hashCode {
    return Object.hash(runtimeType,search,const DeepCollectionEquality().hash(_locationIds),const DeepCollectionEquality().hash(_tagIds),includeArchived,photoFilter,sort,page,pageSize,parentId,negateTags,const DeepCollectionEquality().hash(_customFieldFilters),const DeepCollectionEquality().hash(_itemTypes),const DeepCollectionEquality().hash(_assignedModules));
}

@override
String toString() {
    return 'ItemsQuery(search: $search, locationIds: $locationIds, tagIds: $tagIds, includeArchived: $includeArchived, photoFilter: $photoFilter, sort: $sort, page: $page, pageSize: $pageSize, parentId: $parentId, negateTags: $negateTags, customFieldFilters: $customFieldFilters, itemTypes: $itemTypes, assignedModules: $assignedModules)';
}


}

/// @nodoc
abstract mixin class _$ItemsQueryCopyWith<$Res> implements $ItemsQueryCopyWith<$Res> {
  factory _$ItemsQueryCopyWith(_ItemsQuery value, $Res Function(_ItemsQuery) _then) = __$ItemsQueryCopyWithImpl;
@override @useResult
$Res call({
 String search, List<String> locationIds, List<String> tagIds, bool includeArchived, PhotoFilter photoFilter, ItemsSort sort, int page, int pageSize,@JsonKey(includeIfNull: false) String? parentId, bool negateTags, List<String> customFieldFilters, List<String> itemTypes, List<String> assignedModules
});




}
/// @nodoc
class __$ItemsQueryCopyWithImpl<$Res>
    implements _$ItemsQueryCopyWith<$Res> {
  __$ItemsQueryCopyWithImpl(this._self, this._then);

  final _ItemsQuery _self;
  final $Res Function(_ItemsQuery) _then;

/// Create a copy of ItemsQuery
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? search = null,Object? locationIds = null,Object? tagIds = null,Object? includeArchived = null,Object? photoFilter = null,Object? sort = null,Object? page = null,Object? pageSize = null,Object? parentId = freezed,Object? negateTags = null,Object? customFieldFilters = null,Object? itemTypes = null,Object? assignedModules = null,}) {
  return _then(_ItemsQuery(
search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,locationIds: null == locationIds ? _self._locationIds : locationIds // ignore: cast_nullable_to_non_nullable
as List<String>,tagIds: null == tagIds ? _self._tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as List<String>,includeArchived: null == includeArchived ? _self.includeArchived : includeArchived // ignore: cast_nullable_to_non_nullable
as bool,photoFilter: null == photoFilter ? _self.photoFilter : photoFilter // ignore: cast_nullable_to_non_nullable
as PhotoFilter,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as ItemsSort,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String?,negateTags: null == negateTags ? _self.negateTags : negateTags // ignore: cast_nullable_to_non_nullable
as bool,customFieldFilters: null == customFieldFilters ? _self._customFieldFilters : customFieldFilters // ignore: cast_nullable_to_non_nullable
as List<String>,itemTypes: null == itemTypes ? _self._itemTypes : itemTypes // ignore: cast_nullable_to_non_nullable
as List<String>,assignedModules: null == assignedModules ? _self._assignedModules : assignedModules // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$BulkEditRequest {

 List<String> get itemIds; BulkEditAction get action; String get value;
/// Create a copy of BulkEditRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BulkEditRequestCopyWith<BulkEditRequest> get copyWith => _$BulkEditRequestCopyWithImpl<BulkEditRequest>(this as BulkEditRequest, _$identity);

  /// Serializes this BulkEditRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BulkEditRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BulkEditRequest&&const DeepCollectionEquality().equals(other.itemIds, _this.itemIds)&&(identical(other.action, _this.action) || other.action == _this.action)&&(identical(other.value, _this.value) || other.value == _this.value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BulkEditRequest;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.itemIds),_this.action,_this.value);
}

@override
String toString() {
  final _this = this as BulkEditRequest;
  return 'BulkEditRequest(itemIds: ${_this.itemIds}, action: ${_this.action}, value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $BulkEditRequestCopyWith<$Res>  {
  factory $BulkEditRequestCopyWith(BulkEditRequest value, $Res Function(BulkEditRequest) _then) = _$BulkEditRequestCopyWithImpl;
@useResult
$Res call({
 List<String> itemIds, BulkEditAction action, String value
});




}
/// @nodoc
class _$BulkEditRequestCopyWithImpl<$Res>
    implements $BulkEditRequestCopyWith<$Res> {
  _$BulkEditRequestCopyWithImpl(this._self, this._then);

  final BulkEditRequest _self;
  final $Res Function(BulkEditRequest) _then;

/// Create a copy of BulkEditRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemIds = null,Object? action = null,Object? value = null,}) {
  return _then(BulkEditRequest(
itemIds: null == itemIds ? _self.itemIds : itemIds // ignore: cast_nullable_to_non_nullable
as List<String>,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as BulkEditAction,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BulkEditRequest].
extension BulkEditRequestPatterns on BulkEditRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BulkEditRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BulkEditRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BulkEditRequest value)  $default,){
final _that = this;
switch (_that) {
case _BulkEditRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BulkEditRequest value)?  $default,){
final _that = this;
switch (_that) {
case _BulkEditRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> itemIds,  BulkEditAction action,  String value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BulkEditRequest() when $default != null:
return $default(_that.itemIds,_that.action,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> itemIds,  BulkEditAction action,  String value)  $default,) {final _that = this;
switch (_that) {
case _BulkEditRequest():
return $default(_that.itemIds,_that.action,_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> itemIds,  BulkEditAction action,  String value)?  $default,) {final _that = this;
switch (_that) {
case _BulkEditRequest() when $default != null:
return $default(_that.itemIds,_that.action,_that.value);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BulkEditRequest implements BulkEditRequest {
  const _BulkEditRequest({required  List<String> itemIds, required this.action, required this.value}): _itemIds = itemIds;
  factory _BulkEditRequest.fromJson(Map<String, dynamic> json) => _$BulkEditRequestFromJson(json);

 final  List<String> _itemIds;
@override List<String> get itemIds {
  if (_itemIds is EqualUnmodifiableListView) return _itemIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_itemIds);
}

@override final  BulkEditAction action;
@override final  String value;

/// Create a copy of BulkEditRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BulkEditRequestCopyWith<_BulkEditRequest> get copyWith => __$BulkEditRequestCopyWithImpl<_BulkEditRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BulkEditRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BulkEditRequest&&const DeepCollectionEquality().equals(other.itemIds, _itemIds)&&(identical(other.action, action) || other.action == action)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_itemIds),action,value);
}

@override
String toString() {
    return 'BulkEditRequest(itemIds: $itemIds, action: $action, value: $value)';
}


}

/// @nodoc
abstract mixin class _$BulkEditRequestCopyWith<$Res> implements $BulkEditRequestCopyWith<$Res> {
  factory _$BulkEditRequestCopyWith(_BulkEditRequest value, $Res Function(_BulkEditRequest) _then) = __$BulkEditRequestCopyWithImpl;
@override @useResult
$Res call({
 List<String> itemIds, BulkEditAction action, String value
});




}
/// @nodoc
class __$BulkEditRequestCopyWithImpl<$Res>
    implements _$BulkEditRequestCopyWith<$Res> {
  __$BulkEditRequestCopyWithImpl(this._self, this._then);

  final _BulkEditRequest _self;
  final $Res Function(_BulkEditRequest) _then;

/// Create a copy of BulkEditRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemIds = null,Object? action = null,Object? value = null,}) {
  return _then(_BulkEditRequest(
itemIds: null == itemIds ? _self._itemIds : itemIds // ignore: cast_nullable_to_non_nullable
as List<String>,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as BulkEditAction,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$BulkEditResult {

 int get updated;/// Ids sent; `requested - updated` matched no item of the collection.
 int get requested; List<String> get errors;
/// Create a copy of BulkEditResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BulkEditResultCopyWith<BulkEditResult> get copyWith => _$BulkEditResultCopyWithImpl<BulkEditResult>(this as BulkEditResult, _$identity);

  /// Serializes this BulkEditResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BulkEditResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BulkEditResult&&(identical(other.updated, _this.updated) || other.updated == _this.updated)&&(identical(other.requested, _this.requested) || other.requested == _this.requested)&&const DeepCollectionEquality().equals(other.errors, _this.errors));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BulkEditResult;
  return Object.hash(runtimeType,_this.updated,_this.requested,const DeepCollectionEquality().hash(_this.errors));
}

@override
String toString() {
  final _this = this as BulkEditResult;
  return 'BulkEditResult(updated: ${_this.updated}, requested: ${_this.requested}, errors: ${_this.errors})';
}


}

/// @nodoc
abstract mixin class $BulkEditResultCopyWith<$Res>  {
  factory $BulkEditResultCopyWith(BulkEditResult value, $Res Function(BulkEditResult) _then) = _$BulkEditResultCopyWithImpl;
@useResult
$Res call({
 int updated, int requested, List<String> errors
});




}
/// @nodoc
class _$BulkEditResultCopyWithImpl<$Res>
    implements $BulkEditResultCopyWith<$Res> {
  _$BulkEditResultCopyWithImpl(this._self, this._then);

  final BulkEditResult _self;
  final $Res Function(BulkEditResult) _then;

/// Create a copy of BulkEditResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? updated = null,Object? requested = null,Object? errors = null,}) {
  return _then(BulkEditResult(
updated: null == updated ? _self.updated : updated // ignore: cast_nullable_to_non_nullable
as int,requested: null == requested ? _self.requested : requested // ignore: cast_nullable_to_non_nullable
as int,errors: null == errors ? _self.errors : errors // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [BulkEditResult].
extension BulkEditResultPatterns on BulkEditResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BulkEditResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BulkEditResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BulkEditResult value)  $default,){
final _that = this;
switch (_that) {
case _BulkEditResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BulkEditResult value)?  $default,){
final _that = this;
switch (_that) {
case _BulkEditResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int updated,  int requested,  List<String> errors)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BulkEditResult() when $default != null:
return $default(_that.updated,_that.requested,_that.errors);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int updated,  int requested,  List<String> errors)  $default,) {final _that = this;
switch (_that) {
case _BulkEditResult():
return $default(_that.updated,_that.requested,_that.errors);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int updated,  int requested,  List<String> errors)?  $default,) {final _that = this;
switch (_that) {
case _BulkEditResult() when $default != null:
return $default(_that.updated,_that.requested,_that.errors);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BulkEditResult implements BulkEditResult {
  const _BulkEditResult({this.updated = 0, this.requested = 0,  List<String> errors = const <String>[]}): _errors = errors;
  factory _BulkEditResult.fromJson(Map<String, dynamic> json) => _$BulkEditResultFromJson(json);

@override@JsonKey() final  int updated;
/// Ids sent; `requested - updated` matched no item of the collection.
@override@JsonKey() final  int requested;
 final  List<String> _errors;
@override@JsonKey() List<String> get errors {
  if (_errors is EqualUnmodifiableListView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_errors);
}


/// Create a copy of BulkEditResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BulkEditResultCopyWith<_BulkEditResult> get copyWith => __$BulkEditResultCopyWithImpl<_BulkEditResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BulkEditResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BulkEditResult&&(identical(other.updated, updated) || other.updated == updated)&&(identical(other.requested, requested) || other.requested == requested)&&const DeepCollectionEquality().equals(other.errors, _errors));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,updated,requested,const DeepCollectionEquality().hash(_errors));
}

@override
String toString() {
    return 'BulkEditResult(updated: $updated, requested: $requested, errors: $errors)';
}


}

/// @nodoc
abstract mixin class _$BulkEditResultCopyWith<$Res> implements $BulkEditResultCopyWith<$Res> {
  factory _$BulkEditResultCopyWith(_BulkEditResult value, $Res Function(_BulkEditResult) _then) = __$BulkEditResultCopyWithImpl;
@override @useResult
$Res call({
 int updated, int requested, List<String> errors
});




}
/// @nodoc
class __$BulkEditResultCopyWithImpl<$Res>
    implements _$BulkEditResultCopyWith<$Res> {
  __$BulkEditResultCopyWithImpl(this._self, this._then);

  final _BulkEditResult _self;
  final $Res Function(_BulkEditResult) _then;

/// Create a copy of BulkEditResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? updated = null,Object? requested = null,Object? errors = null,}) {
  return _then(_BulkEditResult(
updated: null == updated ? _self.updated : updated // ignore: cast_nullable_to_non_nullable
as int,requested: null == requested ? _self.requested : requested // ignore: cast_nullable_to_non_nullable
as int,errors: null == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$ItemPathEntry {

 ItemPathEntryType get type; String get id; String get name;
/// Create a copy of ItemPathEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemPathEntryCopyWith<ItemPathEntry> get copyWith => _$ItemPathEntryCopyWithImpl<ItemPathEntry>(this as ItemPathEntry, _$identity);

  /// Serializes this ItemPathEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemPathEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemPathEntry&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemPathEntry;
  return Object.hash(runtimeType,_this.type,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as ItemPathEntry;
  return 'ItemPathEntry(type: ${_this.type}, id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $ItemPathEntryCopyWith<$Res>  {
  factory $ItemPathEntryCopyWith(ItemPathEntry value, $Res Function(ItemPathEntry) _then) = _$ItemPathEntryCopyWithImpl;
@useResult
$Res call({
 ItemPathEntryType type, String id, String name
});




}
/// @nodoc
class _$ItemPathEntryCopyWithImpl<$Res>
    implements $ItemPathEntryCopyWith<$Res> {
  _$ItemPathEntryCopyWithImpl(this._self, this._then);

  final ItemPathEntry _self;
  final $Res Function(ItemPathEntry) _then;

/// Create a copy of ItemPathEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? id = null,Object? name = null,}) {
  return _then(ItemPathEntry(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ItemPathEntryType,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemPathEntry].
extension ItemPathEntryPatterns on ItemPathEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemPathEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemPathEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemPathEntry value)  $default,){
final _that = this;
switch (_that) {
case _ItemPathEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemPathEntry value)?  $default,){
final _that = this;
switch (_that) {
case _ItemPathEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ItemPathEntryType type,  String id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemPathEntry() when $default != null:
return $default(_that.type,_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ItemPathEntryType type,  String id,  String name)  $default,) {final _that = this;
switch (_that) {
case _ItemPathEntry():
return $default(_that.type,_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ItemPathEntryType type,  String id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _ItemPathEntry() when $default != null:
return $default(_that.type,_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemPathEntry implements ItemPathEntry {
  const _ItemPathEntry({required this.type, required this.id, required this.name});
  factory _ItemPathEntry.fromJson(Map<String, dynamic> json) => _$ItemPathEntryFromJson(json);

@override final  ItemPathEntryType type;
@override final  String id;
@override final  String name;

/// Create a copy of ItemPathEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemPathEntryCopyWith<_ItemPathEntry> get copyWith => __$ItemPathEntryCopyWithImpl<_ItemPathEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemPathEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemPathEntry&&(identical(other.type, type) || other.type == type)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,id,name);
}

@override
String toString() {
    return 'ItemPathEntry(type: $type, id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$ItemPathEntryCopyWith<$Res> implements $ItemPathEntryCopyWith<$Res> {
  factory _$ItemPathEntryCopyWith(_ItemPathEntry value, $Res Function(_ItemPathEntry) _then) = __$ItemPathEntryCopyWithImpl;
@override @useResult
$Res call({
 ItemPathEntryType type, String id, String name
});




}
/// @nodoc
class __$ItemPathEntryCopyWithImpl<$Res>
    implements _$ItemPathEntryCopyWith<$Res> {
  __$ItemPathEntryCopyWithImpl(this._self, this._then);

  final _ItemPathEntry _self;
  final $Res Function(_ItemPathEntry) _then;

/// Create a copy of ItemPathEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? id = null,Object? name = null,}) {
  return _then(_ItemPathEntry(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ItemPathEntryType,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$MaintenanceEntrySummary {

 String get id; String get itemId;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? get completedDate;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? get scheduledDate; String get name; String? get description;@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num get cost; int get recurringIntervalDays; String? get itemName;/// Row version for optimistic concurrency (`If-Match`). Null from a
/// backend that predates versions.
 int? get version;
/// Create a copy of MaintenanceEntrySummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MaintenanceEntrySummaryCopyWith<MaintenanceEntrySummary> get copyWith => _$MaintenanceEntrySummaryCopyWithImpl<MaintenanceEntrySummary>(this as MaintenanceEntrySummary, _$identity);

  /// Serializes this MaintenanceEntrySummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MaintenanceEntrySummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MaintenanceEntrySummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.completedDate, _this.completedDate) || other.completedDate == _this.completedDate)&&(identical(other.scheduledDate, _this.scheduledDate) || other.scheduledDate == _this.scheduledDate)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.cost, _this.cost) || other.cost == _this.cost)&&(identical(other.recurringIntervalDays, _this.recurringIntervalDays) || other.recurringIntervalDays == _this.recurringIntervalDays)&&(identical(other.itemName, _this.itemName) || other.itemName == _this.itemName)&&(identical(other.version, _this.version) || other.version == _this.version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MaintenanceEntrySummary;
  return Object.hash(runtimeType,_this.id,_this.itemId,_this.completedDate,_this.scheduledDate,_this.name,_this.description,_this.cost,_this.recurringIntervalDays,_this.itemName,_this.version);
}

@override
String toString() {
  final _this = this as MaintenanceEntrySummary;
  return 'MaintenanceEntrySummary(id: ${_this.id}, itemId: ${_this.itemId}, completedDate: ${_this.completedDate}, scheduledDate: ${_this.scheduledDate}, name: ${_this.name}, description: ${_this.description}, cost: ${_this.cost}, recurringIntervalDays: ${_this.recurringIntervalDays}, itemName: ${_this.itemName}, version: ${_this.version})';
}


}

/// @nodoc
abstract mixin class $MaintenanceEntrySummaryCopyWith<$Res>  {
  factory $MaintenanceEntrySummaryCopyWith(MaintenanceEntrySummary value, $Res Function(MaintenanceEntrySummary) _then) = _$MaintenanceEntrySummaryCopyWithImpl;
@useResult
$Res call({
 String id, String itemId,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? completedDate,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? scheduledDate, String name, String? description,@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num cost, int recurringIntervalDays, String? itemName, int? version
});




}
/// @nodoc
class _$MaintenanceEntrySummaryCopyWithImpl<$Res>
    implements $MaintenanceEntrySummaryCopyWith<$Res> {
  _$MaintenanceEntrySummaryCopyWithImpl(this._self, this._then);

  final MaintenanceEntrySummary _self;
  final $Res Function(MaintenanceEntrySummary) _then;

/// Create a copy of MaintenanceEntrySummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? itemId = null,Object? completedDate = freezed,Object? scheduledDate = freezed,Object? name = null,Object? description = freezed,Object? cost = null,Object? recurringIntervalDays = null,Object? itemName = freezed,Object? version = freezed,}) {
  return _then(MaintenanceEntrySummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,completedDate: freezed == completedDate ? _self.completedDate : completedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,scheduledDate: freezed == scheduledDate ? _self.scheduledDate : scheduledDate // ignore: cast_nullable_to_non_nullable
as DateTime?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as num,recurringIntervalDays: null == recurringIntervalDays ? _self.recurringIntervalDays : recurringIntervalDays // ignore: cast_nullable_to_non_nullable
as int,itemName: freezed == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [MaintenanceEntrySummary].
extension MaintenanceEntrySummaryPatterns on MaintenanceEntrySummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MaintenanceEntrySummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MaintenanceEntrySummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MaintenanceEntrySummary value)  $default,){
final _that = this;
switch (_that) {
case _MaintenanceEntrySummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MaintenanceEntrySummary value)?  $default,){
final _that = this;
switch (_that) {
case _MaintenanceEntrySummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String itemId, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? completedDate, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? scheduledDate,  String name,  String? description, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num cost,  int recurringIntervalDays,  String? itemName,  int? version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MaintenanceEntrySummary() when $default != null:
return $default(_that.id,_that.itemId,_that.completedDate,_that.scheduledDate,_that.name,_that.description,_that.cost,_that.recurringIntervalDays,_that.itemName,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String itemId, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? completedDate, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? scheduledDate,  String name,  String? description, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num cost,  int recurringIntervalDays,  String? itemName,  int? version)  $default,) {final _that = this;
switch (_that) {
case _MaintenanceEntrySummary():
return $default(_that.id,_that.itemId,_that.completedDate,_that.scheduledDate,_that.name,_that.description,_that.cost,_that.recurringIntervalDays,_that.itemName,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String itemId, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? completedDate, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? scheduledDate,  String name,  String? description, @JsonKey(fromJson: _numFromJson, toJson: _numToJson)  num cost,  int recurringIntervalDays,  String? itemName,  int? version)?  $default,) {final _that = this;
switch (_that) {
case _MaintenanceEntrySummary() when $default != null:
return $default(_that.id,_that.itemId,_that.completedDate,_that.scheduledDate,_that.name,_that.description,_that.cost,_that.recurringIntervalDays,_that.itemName,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MaintenanceEntrySummary implements MaintenanceEntrySummary {
  const _MaintenanceEntrySummary({required this.id, required this.itemId, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) this.completedDate, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) this.scheduledDate, required this.name, this.description, @JsonKey(fromJson: _numFromJson, toJson: _numToJson) this.cost = 0, this.recurringIntervalDays = 0, this.itemName, this.version});
  factory _MaintenanceEntrySummary.fromJson(Map<String, dynamic> json) => _$MaintenanceEntrySummaryFromJson(json);

@override final  String id;
@override final  String itemId;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) final  DateTime? completedDate;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) final  DateTime? scheduledDate;
@override final  String name;
@override final  String? description;
@override@JsonKey(fromJson: _numFromJson, toJson: _numToJson) final  num cost;
@override@JsonKey() final  int recurringIntervalDays;
@override final  String? itemName;
/// Row version for optimistic concurrency (`If-Match`). Null from a
/// backend that predates versions.
@override final  int? version;

/// Create a copy of MaintenanceEntrySummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MaintenanceEntrySummaryCopyWith<_MaintenanceEntrySummary> get copyWith => __$MaintenanceEntrySummaryCopyWithImpl<_MaintenanceEntrySummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MaintenanceEntrySummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MaintenanceEntrySummary&&(identical(other.id, id) || other.id == id)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.completedDate, completedDate) || other.completedDate == completedDate)&&(identical(other.scheduledDate, scheduledDate) || other.scheduledDate == scheduledDate)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.cost, cost) || other.cost == cost)&&(identical(other.recurringIntervalDays, recurringIntervalDays) || other.recurringIntervalDays == recurringIntervalDays)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,itemId,completedDate,scheduledDate,name,description,cost,recurringIntervalDays,itemName,version);
}

@override
String toString() {
    return 'MaintenanceEntrySummary(id: $id, itemId: $itemId, completedDate: $completedDate, scheduledDate: $scheduledDate, name: $name, description: $description, cost: $cost, recurringIntervalDays: $recurringIntervalDays, itemName: $itemName, version: $version)';
}


}

/// @nodoc
abstract mixin class _$MaintenanceEntrySummaryCopyWith<$Res> implements $MaintenanceEntrySummaryCopyWith<$Res> {
  factory _$MaintenanceEntrySummaryCopyWith(_MaintenanceEntrySummary value, $Res Function(_MaintenanceEntrySummary) _then) = __$MaintenanceEntrySummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String itemId,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? completedDate,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? scheduledDate, String name, String? description,@JsonKey(fromJson: _numFromJson, toJson: _numToJson) num cost, int recurringIntervalDays, String? itemName, int? version
});




}
/// @nodoc
class __$MaintenanceEntrySummaryCopyWithImpl<$Res>
    implements _$MaintenanceEntrySummaryCopyWith<$Res> {
  __$MaintenanceEntrySummaryCopyWithImpl(this._self, this._then);

  final _MaintenanceEntrySummary _self;
  final $Res Function(_MaintenanceEntrySummary) _then;

/// Create a copy of MaintenanceEntrySummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? itemId = null,Object? completedDate = freezed,Object? scheduledDate = freezed,Object? name = null,Object? description = freezed,Object? cost = null,Object? recurringIntervalDays = null,Object? itemName = freezed,Object? version = freezed,}) {
  return _then(_MaintenanceEntrySummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,completedDate: freezed == completedDate ? _self.completedDate : completedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,scheduledDate: freezed == scheduledDate ? _self.scheduledDate : scheduledDate // ignore: cast_nullable_to_non_nullable
as DateTime?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as num,recurringIntervalDays: null == recurringIntervalDays ? _self.recurringIntervalDays : recurringIntervalDays // ignore: cast_nullable_to_non_nullable
as int,itemName: freezed == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$MaintenancePage {

 List<MaintenanceEntrySummary> get items; int get total; int get page; int get pageSize;
/// Create a copy of MaintenancePage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MaintenancePageCopyWith<MaintenancePage> get copyWith => _$MaintenancePageCopyWithImpl<MaintenancePage>(this as MaintenancePage, _$identity);

  /// Serializes this MaintenancePage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MaintenancePage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MaintenancePage&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.pageSize, _this.pageSize) || other.pageSize == _this.pageSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MaintenancePage;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.total,_this.page,_this.pageSize);
}

@override
String toString() {
  final _this = this as MaintenancePage;
  return 'MaintenancePage(items: ${_this.items}, total: ${_this.total}, page: ${_this.page}, pageSize: ${_this.pageSize})';
}


}

/// @nodoc
abstract mixin class $MaintenancePageCopyWith<$Res>  {
  factory $MaintenancePageCopyWith(MaintenancePage value, $Res Function(MaintenancePage) _then) = _$MaintenancePageCopyWithImpl;
@useResult
$Res call({
 List<MaintenanceEntrySummary> items, int total, int page, int pageSize
});




}
/// @nodoc
class _$MaintenancePageCopyWithImpl<$Res>
    implements $MaintenancePageCopyWith<$Res> {
  _$MaintenancePageCopyWithImpl(this._self, this._then);

  final MaintenancePage _self;
  final $Res Function(MaintenancePage) _then;

/// Create a copy of MaintenancePage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? total = null,Object? page = null,Object? pageSize = null,}) {
  return _then(MaintenancePage(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<MaintenanceEntrySummary>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MaintenancePage].
extension MaintenancePagePatterns on MaintenancePage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MaintenancePage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MaintenancePage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MaintenancePage value)  $default,){
final _that = this;
switch (_that) {
case _MaintenancePage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MaintenancePage value)?  $default,){
final _that = this;
switch (_that) {
case _MaintenancePage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<MaintenanceEntrySummary> items,  int total,  int page,  int pageSize)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MaintenancePage() when $default != null:
return $default(_that.items,_that.total,_that.page,_that.pageSize);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<MaintenanceEntrySummary> items,  int total,  int page,  int pageSize)  $default,) {final _that = this;
switch (_that) {
case _MaintenancePage():
return $default(_that.items,_that.total,_that.page,_that.pageSize);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<MaintenanceEntrySummary> items,  int total,  int page,  int pageSize)?  $default,) {final _that = this;
switch (_that) {
case _MaintenancePage() when $default != null:
return $default(_that.items,_that.total,_that.page,_that.pageSize);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MaintenancePage implements MaintenancePage {
  const _MaintenancePage({ List<MaintenanceEntrySummary> items = const [], this.total = 0, this.page = 1, this.pageSize = 25}): _items = items;
  factory _MaintenancePage.fromJson(Map<String, dynamic> json) => _$MaintenancePageFromJson(json);

 final  List<MaintenanceEntrySummary> _items;
@override@JsonKey() List<MaintenanceEntrySummary> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  int total;
@override@JsonKey() final  int page;
@override@JsonKey() final  int pageSize;

/// Create a copy of MaintenancePage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MaintenancePageCopyWith<_MaintenancePage> get copyWith => __$MaintenancePageCopyWithImpl<_MaintenancePage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MaintenancePageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MaintenancePage&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),total,page,pageSize);
}

@override
String toString() {
    return 'MaintenancePage(items: $items, total: $total, page: $page, pageSize: $pageSize)';
}


}

/// @nodoc
abstract mixin class _$MaintenancePageCopyWith<$Res> implements $MaintenancePageCopyWith<$Res> {
  factory _$MaintenancePageCopyWith(_MaintenancePage value, $Res Function(_MaintenancePage) _then) = __$MaintenancePageCopyWithImpl;
@override @useResult
$Res call({
 List<MaintenanceEntrySummary> items, int total, int page, int pageSize
});




}
/// @nodoc
class __$MaintenancePageCopyWithImpl<$Res>
    implements _$MaintenancePageCopyWith<$Res> {
  __$MaintenancePageCopyWithImpl(this._self, this._then);

  final _MaintenancePage _self;
  final $Res Function(_MaintenancePage) _then;

/// Create a copy of MaintenancePage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? total = null,Object? page = null,Object? pageSize = null,}) {
  return _then(_MaintenancePage(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<MaintenanceEntrySummary>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ItemCreateRequest {

@JsonKey(includeIfNull: false) String? get parentId; String get name; int get quantity; String get description; String get locationId; List<String> get tagIds; String get serialNumber; String get itemType; String get condition; bool get skipDuplicateCheck;@JsonKey(includeIfNull: false) String? get barcode;
/// Create a copy of ItemCreateRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemCreateRequestCopyWith<ItemCreateRequest> get copyWith => _$ItemCreateRequestCopyWithImpl<ItemCreateRequest>(this as ItemCreateRequest, _$identity);

  /// Serializes this ItemCreateRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemCreateRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemCreateRequest&&(identical(other.parentId, _this.parentId) || other.parentId == _this.parentId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.locationId, _this.locationId) || other.locationId == _this.locationId)&&const DeepCollectionEquality().equals(other.tagIds, _this.tagIds)&&(identical(other.serialNumber, _this.serialNumber) || other.serialNumber == _this.serialNumber)&&(identical(other.itemType, _this.itemType) || other.itemType == _this.itemType)&&(identical(other.condition, _this.condition) || other.condition == _this.condition)&&(identical(other.skipDuplicateCheck, _this.skipDuplicateCheck) || other.skipDuplicateCheck == _this.skipDuplicateCheck)&&(identical(other.barcode, _this.barcode) || other.barcode == _this.barcode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemCreateRequest;
  return Object.hash(runtimeType,_this.parentId,_this.name,_this.quantity,_this.description,_this.locationId,const DeepCollectionEquality().hash(_this.tagIds),_this.serialNumber,_this.itemType,_this.condition,_this.skipDuplicateCheck,_this.barcode);
}

@override
String toString() {
  final _this = this as ItemCreateRequest;
  return 'ItemCreateRequest(parentId: ${_this.parentId}, name: ${_this.name}, quantity: ${_this.quantity}, description: ${_this.description}, locationId: ${_this.locationId}, tagIds: ${_this.tagIds}, serialNumber: ${_this.serialNumber}, itemType: ${_this.itemType}, condition: ${_this.condition}, skipDuplicateCheck: ${_this.skipDuplicateCheck}, barcode: ${_this.barcode})';
}


}

/// @nodoc
abstract mixin class $ItemCreateRequestCopyWith<$Res>  {
  factory $ItemCreateRequestCopyWith(ItemCreateRequest value, $Res Function(ItemCreateRequest) _then) = _$ItemCreateRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeIfNull: false) String? parentId, String name, int quantity, String description, String locationId, List<String> tagIds, String serialNumber, String itemType, String condition, bool skipDuplicateCheck,@JsonKey(includeIfNull: false) String? barcode
});




}
/// @nodoc
class _$ItemCreateRequestCopyWithImpl<$Res>
    implements $ItemCreateRequestCopyWith<$Res> {
  _$ItemCreateRequestCopyWithImpl(this._self, this._then);

  final ItemCreateRequest _self;
  final $Res Function(ItemCreateRequest) _then;

/// Create a copy of ItemCreateRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? parentId = freezed,Object? name = null,Object? quantity = null,Object? description = null,Object? locationId = null,Object? tagIds = null,Object? serialNumber = null,Object? itemType = null,Object? condition = null,Object? skipDuplicateCheck = null,Object? barcode = freezed,}) {
  return _then(ItemCreateRequest(
parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,locationId: null == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String,tagIds: null == tagIds ? _self.tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as List<String>,serialNumber: null == serialNumber ? _self.serialNumber : serialNumber // ignore: cast_nullable_to_non_nullable
as String,itemType: null == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as String,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String,skipDuplicateCheck: null == skipDuplicateCheck ? _self.skipDuplicateCheck : skipDuplicateCheck // ignore: cast_nullable_to_non_nullable
as bool,barcode: freezed == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemCreateRequest].
extension ItemCreateRequestPatterns on ItemCreateRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemCreateRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemCreateRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemCreateRequest value)  $default,){
final _that = this;
switch (_that) {
case _ItemCreateRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemCreateRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ItemCreateRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeIfNull: false)  String? parentId,  String name,  int quantity,  String description,  String locationId,  List<String> tagIds,  String serialNumber,  String itemType,  String condition,  bool skipDuplicateCheck, @JsonKey(includeIfNull: false)  String? barcode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemCreateRequest() when $default != null:
return $default(_that.parentId,_that.name,_that.quantity,_that.description,_that.locationId,_that.tagIds,_that.serialNumber,_that.itemType,_that.condition,_that.skipDuplicateCheck,_that.barcode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeIfNull: false)  String? parentId,  String name,  int quantity,  String description,  String locationId,  List<String> tagIds,  String serialNumber,  String itemType,  String condition,  bool skipDuplicateCheck, @JsonKey(includeIfNull: false)  String? barcode)  $default,) {final _that = this;
switch (_that) {
case _ItemCreateRequest():
return $default(_that.parentId,_that.name,_that.quantity,_that.description,_that.locationId,_that.tagIds,_that.serialNumber,_that.itemType,_that.condition,_that.skipDuplicateCheck,_that.barcode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeIfNull: false)  String? parentId,  String name,  int quantity,  String description,  String locationId,  List<String> tagIds,  String serialNumber,  String itemType,  String condition,  bool skipDuplicateCheck, @JsonKey(includeIfNull: false)  String? barcode)?  $default,) {final _that = this;
switch (_that) {
case _ItemCreateRequest() when $default != null:
return $default(_that.parentId,_that.name,_that.quantity,_that.description,_that.locationId,_that.tagIds,_that.serialNumber,_that.itemType,_that.condition,_that.skipDuplicateCheck,_that.barcode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemCreateRequest implements ItemCreateRequest {
  const _ItemCreateRequest({@JsonKey(includeIfNull: false) this.parentId, required this.name, this.quantity = 1, this.description = '', required this.locationId,  List<String> tagIds = const <String>[], this.serialNumber = '', this.itemType = '', this.condition = '', this.skipDuplicateCheck = false, @JsonKey(includeIfNull: false) this.barcode}): _tagIds = tagIds;
  factory _ItemCreateRequest.fromJson(Map<String, dynamic> json) => _$ItemCreateRequestFromJson(json);

@override@JsonKey(includeIfNull: false) final  String? parentId;
@override final  String name;
@override@JsonKey() final  int quantity;
@override@JsonKey() final  String description;
@override final  String locationId;
 final  List<String> _tagIds;
@override@JsonKey() List<String> get tagIds {
  if (_tagIds is EqualUnmodifiableListView) return _tagIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tagIds);
}

@override@JsonKey() final  String serialNumber;
@override@JsonKey() final  String itemType;
@override@JsonKey() final  String condition;
@override@JsonKey() final  bool skipDuplicateCheck;
@override@JsonKey(includeIfNull: false) final  String? barcode;

/// Create a copy of ItemCreateRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemCreateRequestCopyWith<_ItemCreateRequest> get copyWith => __$ItemCreateRequestCopyWithImpl<_ItemCreateRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemCreateRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemCreateRequest&&(identical(other.parentId, parentId) || other.parentId == parentId)&&(identical(other.name, name) || other.name == name)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.description, description) || other.description == description)&&(identical(other.locationId, locationId) || other.locationId == locationId)&&const DeepCollectionEquality().equals(other.tagIds, _tagIds)&&(identical(other.serialNumber, serialNumber) || other.serialNumber == serialNumber)&&(identical(other.itemType, itemType) || other.itemType == itemType)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.skipDuplicateCheck, skipDuplicateCheck) || other.skipDuplicateCheck == skipDuplicateCheck)&&(identical(other.barcode, barcode) || other.barcode == barcode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,parentId,name,quantity,description,locationId,const DeepCollectionEquality().hash(_tagIds),serialNumber,itemType,condition,skipDuplicateCheck,barcode);
}

@override
String toString() {
    return 'ItemCreateRequest(parentId: $parentId, name: $name, quantity: $quantity, description: $description, locationId: $locationId, tagIds: $tagIds, serialNumber: $serialNumber, itemType: $itemType, condition: $condition, skipDuplicateCheck: $skipDuplicateCheck, barcode: $barcode)';
}


}

/// @nodoc
abstract mixin class _$ItemCreateRequestCopyWith<$Res> implements $ItemCreateRequestCopyWith<$Res> {
  factory _$ItemCreateRequestCopyWith(_ItemCreateRequest value, $Res Function(_ItemCreateRequest) _then) = __$ItemCreateRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeIfNull: false) String? parentId, String name, int quantity, String description, String locationId, List<String> tagIds, String serialNumber, String itemType, String condition, bool skipDuplicateCheck,@JsonKey(includeIfNull: false) String? barcode
});




}
/// @nodoc
class __$ItemCreateRequestCopyWithImpl<$Res>
    implements _$ItemCreateRequestCopyWith<$Res> {
  __$ItemCreateRequestCopyWithImpl(this._self, this._then);

  final _ItemCreateRequest _self;
  final $Res Function(_ItemCreateRequest) _then;

/// Create a copy of ItemCreateRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? parentId = freezed,Object? name = null,Object? quantity = null,Object? description = null,Object? locationId = null,Object? tagIds = null,Object? serialNumber = null,Object? itemType = null,Object? condition = null,Object? skipDuplicateCheck = null,Object? barcode = freezed,}) {
  return _then(_ItemCreateRequest(
parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,locationId: null == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String,tagIds: null == tagIds ? _self._tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as List<String>,serialNumber: null == serialNumber ? _self.serialNumber : serialNumber // ignore: cast_nullable_to_non_nullable
as String,itemType: null == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as String,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String,skipDuplicateCheck: null == skipDuplicateCheck ? _self.skipDuplicateCheck : skipDuplicateCheck // ignore: cast_nullable_to_non_nullable
as bool,barcode: freezed == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ItemUpdateRequest {

@JsonKey(includeIfNull: false) String? get parentId;@JsonKey(includeIfNull: false) String? get assetId; String get name; String get description; int get quantity; bool get insured; String get insuranceProvider; String get insurancePolicyNumber;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? get insuranceStartDate;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? get insuranceEndDate;@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson, includeIfNull: false) num? get insuranceValue; String get insuranceNotes; bool get archived; bool get syncChildItemsLocations; String get locationId; List<String> get tagIds; String get serialNumber; String get modelNumber; String get manufacturer; bool get lifetimeWarranty;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? get warrantyExpires; String get warrantyDetails;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? get purchaseTime; String get purchaseFrom;@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson, includeIfNull: false) num? get purchasePrice;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? get soldTime; String get soldTo;@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson, includeIfNull: false) num? get soldPrice; String get soldNotes; String get notes; List<ItemCustomField> get fields; String get itemType; String get condition; int get lowStockThreshold; bool get skipDuplicateCheck;@JsonKey(includeIfNull: false) String? get barcode;
/// Create a copy of ItemUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemUpdateRequestCopyWith<ItemUpdateRequest> get copyWith => _$ItemUpdateRequestCopyWithImpl<ItemUpdateRequest>(this as ItemUpdateRequest, _$identity);

  /// Serializes this ItemUpdateRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemUpdateRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemUpdateRequest&&(identical(other.parentId, _this.parentId) || other.parentId == _this.parentId)&&(identical(other.assetId, _this.assetId) || other.assetId == _this.assetId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.insured, _this.insured) || other.insured == _this.insured)&&(identical(other.insuranceProvider, _this.insuranceProvider) || other.insuranceProvider == _this.insuranceProvider)&&(identical(other.insurancePolicyNumber, _this.insurancePolicyNumber) || other.insurancePolicyNumber == _this.insurancePolicyNumber)&&(identical(other.insuranceStartDate, _this.insuranceStartDate) || other.insuranceStartDate == _this.insuranceStartDate)&&(identical(other.insuranceEndDate, _this.insuranceEndDate) || other.insuranceEndDate == _this.insuranceEndDate)&&(identical(other.insuranceValue, _this.insuranceValue) || other.insuranceValue == _this.insuranceValue)&&(identical(other.insuranceNotes, _this.insuranceNotes) || other.insuranceNotes == _this.insuranceNotes)&&(identical(other.archived, _this.archived) || other.archived == _this.archived)&&(identical(other.syncChildItemsLocations, _this.syncChildItemsLocations) || other.syncChildItemsLocations == _this.syncChildItemsLocations)&&(identical(other.locationId, _this.locationId) || other.locationId == _this.locationId)&&const DeepCollectionEquality().equals(other.tagIds, _this.tagIds)&&(identical(other.serialNumber, _this.serialNumber) || other.serialNumber == _this.serialNumber)&&(identical(other.modelNumber, _this.modelNumber) || other.modelNumber == _this.modelNumber)&&(identical(other.manufacturer, _this.manufacturer) || other.manufacturer == _this.manufacturer)&&(identical(other.lifetimeWarranty, _this.lifetimeWarranty) || other.lifetimeWarranty == _this.lifetimeWarranty)&&(identical(other.warrantyExpires, _this.warrantyExpires) || other.warrantyExpires == _this.warrantyExpires)&&(identical(other.warrantyDetails, _this.warrantyDetails) || other.warrantyDetails == _this.warrantyDetails)&&(identical(other.purchaseTime, _this.purchaseTime) || other.purchaseTime == _this.purchaseTime)&&(identical(other.purchaseFrom, _this.purchaseFrom) || other.purchaseFrom == _this.purchaseFrom)&&(identical(other.purchasePrice, _this.purchasePrice) || other.purchasePrice == _this.purchasePrice)&&(identical(other.soldTime, _this.soldTime) || other.soldTime == _this.soldTime)&&(identical(other.soldTo, _this.soldTo) || other.soldTo == _this.soldTo)&&(identical(other.soldPrice, _this.soldPrice) || other.soldPrice == _this.soldPrice)&&(identical(other.soldNotes, _this.soldNotes) || other.soldNotes == _this.soldNotes)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&const DeepCollectionEquality().equals(other.fields, _this.fields)&&(identical(other.itemType, _this.itemType) || other.itemType == _this.itemType)&&(identical(other.condition, _this.condition) || other.condition == _this.condition)&&(identical(other.lowStockThreshold, _this.lowStockThreshold) || other.lowStockThreshold == _this.lowStockThreshold)&&(identical(other.skipDuplicateCheck, _this.skipDuplicateCheck) || other.skipDuplicateCheck == _this.skipDuplicateCheck)&&(identical(other.barcode, _this.barcode) || other.barcode == _this.barcode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemUpdateRequest;
  return Object.hashAll([runtimeType,_this.parentId,_this.assetId,_this.name,_this.description,_this.quantity,_this.insured,_this.insuranceProvider,_this.insurancePolicyNumber,_this.insuranceStartDate,_this.insuranceEndDate,_this.insuranceValue,_this.insuranceNotes,_this.archived,_this.syncChildItemsLocations,_this.locationId,const DeepCollectionEquality().hash(_this.tagIds),_this.serialNumber,_this.modelNumber,_this.manufacturer,_this.lifetimeWarranty,_this.warrantyExpires,_this.warrantyDetails,_this.purchaseTime,_this.purchaseFrom,_this.purchasePrice,_this.soldTime,_this.soldTo,_this.soldPrice,_this.soldNotes,_this.notes,const DeepCollectionEquality().hash(_this.fields),_this.itemType,_this.condition,_this.lowStockThreshold,_this.skipDuplicateCheck,_this.barcode]);
}

@override
String toString() {
  final _this = this as ItemUpdateRequest;
  return 'ItemUpdateRequest(parentId: ${_this.parentId}, assetId: ${_this.assetId}, name: ${_this.name}, description: ${_this.description}, quantity: ${_this.quantity}, insured: ${_this.insured}, insuranceProvider: ${_this.insuranceProvider}, insurancePolicyNumber: ${_this.insurancePolicyNumber}, insuranceStartDate: ${_this.insuranceStartDate}, insuranceEndDate: ${_this.insuranceEndDate}, insuranceValue: ${_this.insuranceValue}, insuranceNotes: ${_this.insuranceNotes}, archived: ${_this.archived}, syncChildItemsLocations: ${_this.syncChildItemsLocations}, locationId: ${_this.locationId}, tagIds: ${_this.tagIds}, serialNumber: ${_this.serialNumber}, modelNumber: ${_this.modelNumber}, manufacturer: ${_this.manufacturer}, lifetimeWarranty: ${_this.lifetimeWarranty}, warrantyExpires: ${_this.warrantyExpires}, warrantyDetails: ${_this.warrantyDetails}, purchaseTime: ${_this.purchaseTime}, purchaseFrom: ${_this.purchaseFrom}, purchasePrice: ${_this.purchasePrice}, soldTime: ${_this.soldTime}, soldTo: ${_this.soldTo}, soldPrice: ${_this.soldPrice}, soldNotes: ${_this.soldNotes}, notes: ${_this.notes}, fields: ${_this.fields}, itemType: ${_this.itemType}, condition: ${_this.condition}, lowStockThreshold: ${_this.lowStockThreshold}, skipDuplicateCheck: ${_this.skipDuplicateCheck}, barcode: ${_this.barcode})';
}


}

/// @nodoc
abstract mixin class $ItemUpdateRequestCopyWith<$Res>  {
  factory $ItemUpdateRequestCopyWith(ItemUpdateRequest value, $Res Function(ItemUpdateRequest) _then) = _$ItemUpdateRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeIfNull: false) String? parentId,@JsonKey(includeIfNull: false) String? assetId, String name, String description, int quantity, bool insured, String insuranceProvider, String insurancePolicyNumber,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? insuranceStartDate,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? insuranceEndDate,@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson, includeIfNull: false) num? insuranceValue, String insuranceNotes, bool archived, bool syncChildItemsLocations, String locationId, List<String> tagIds, String serialNumber, String modelNumber, String manufacturer, bool lifetimeWarranty,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? warrantyExpires, String warrantyDetails,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? purchaseTime, String purchaseFrom,@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson, includeIfNull: false) num? purchasePrice,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? soldTime, String soldTo,@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson, includeIfNull: false) num? soldPrice, String soldNotes, String notes, List<ItemCustomField> fields, String itemType, String condition, int lowStockThreshold, bool skipDuplicateCheck,@JsonKey(includeIfNull: false) String? barcode
});




}
/// @nodoc
class _$ItemUpdateRequestCopyWithImpl<$Res>
    implements $ItemUpdateRequestCopyWith<$Res> {
  _$ItemUpdateRequestCopyWithImpl(this._self, this._then);

  final ItemUpdateRequest _self;
  final $Res Function(ItemUpdateRequest) _then;

/// Create a copy of ItemUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? parentId = freezed,Object? assetId = freezed,Object? name = null,Object? description = null,Object? quantity = null,Object? insured = null,Object? insuranceProvider = null,Object? insurancePolicyNumber = null,Object? insuranceStartDate = freezed,Object? insuranceEndDate = freezed,Object? insuranceValue = freezed,Object? insuranceNotes = null,Object? archived = null,Object? syncChildItemsLocations = null,Object? locationId = null,Object? tagIds = null,Object? serialNumber = null,Object? modelNumber = null,Object? manufacturer = null,Object? lifetimeWarranty = null,Object? warrantyExpires = freezed,Object? warrantyDetails = null,Object? purchaseTime = freezed,Object? purchaseFrom = null,Object? purchasePrice = freezed,Object? soldTime = freezed,Object? soldTo = null,Object? soldPrice = freezed,Object? soldNotes = null,Object? notes = null,Object? fields = null,Object? itemType = null,Object? condition = null,Object? lowStockThreshold = null,Object? skipDuplicateCheck = null,Object? barcode = freezed,}) {
  return _then(ItemUpdateRequest(
parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String?,assetId: freezed == assetId ? _self.assetId : assetId // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,insured: null == insured ? _self.insured : insured // ignore: cast_nullable_to_non_nullable
as bool,insuranceProvider: null == insuranceProvider ? _self.insuranceProvider : insuranceProvider // ignore: cast_nullable_to_non_nullable
as String,insurancePolicyNumber: null == insurancePolicyNumber ? _self.insurancePolicyNumber : insurancePolicyNumber // ignore: cast_nullable_to_non_nullable
as String,insuranceStartDate: freezed == insuranceStartDate ? _self.insuranceStartDate : insuranceStartDate // ignore: cast_nullable_to_non_nullable
as DateTime?,insuranceEndDate: freezed == insuranceEndDate ? _self.insuranceEndDate : insuranceEndDate // ignore: cast_nullable_to_non_nullable
as DateTime?,insuranceValue: freezed == insuranceValue ? _self.insuranceValue : insuranceValue // ignore: cast_nullable_to_non_nullable
as num?,insuranceNotes: null == insuranceNotes ? _self.insuranceNotes : insuranceNotes // ignore: cast_nullable_to_non_nullable
as String,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,syncChildItemsLocations: null == syncChildItemsLocations ? _self.syncChildItemsLocations : syncChildItemsLocations // ignore: cast_nullable_to_non_nullable
as bool,locationId: null == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String,tagIds: null == tagIds ? _self.tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as List<String>,serialNumber: null == serialNumber ? _self.serialNumber : serialNumber // ignore: cast_nullable_to_non_nullable
as String,modelNumber: null == modelNumber ? _self.modelNumber : modelNumber // ignore: cast_nullable_to_non_nullable
as String,manufacturer: null == manufacturer ? _self.manufacturer : manufacturer // ignore: cast_nullable_to_non_nullable
as String,lifetimeWarranty: null == lifetimeWarranty ? _self.lifetimeWarranty : lifetimeWarranty // ignore: cast_nullable_to_non_nullable
as bool,warrantyExpires: freezed == warrantyExpires ? _self.warrantyExpires : warrantyExpires // ignore: cast_nullable_to_non_nullable
as DateTime?,warrantyDetails: null == warrantyDetails ? _self.warrantyDetails : warrantyDetails // ignore: cast_nullable_to_non_nullable
as String,purchaseTime: freezed == purchaseTime ? _self.purchaseTime : purchaseTime // ignore: cast_nullable_to_non_nullable
as DateTime?,purchaseFrom: null == purchaseFrom ? _self.purchaseFrom : purchaseFrom // ignore: cast_nullable_to_non_nullable
as String,purchasePrice: freezed == purchasePrice ? _self.purchasePrice : purchasePrice // ignore: cast_nullable_to_non_nullable
as num?,soldTime: freezed == soldTime ? _self.soldTime : soldTime // ignore: cast_nullable_to_non_nullable
as DateTime?,soldTo: null == soldTo ? _self.soldTo : soldTo // ignore: cast_nullable_to_non_nullable
as String,soldPrice: freezed == soldPrice ? _self.soldPrice : soldPrice // ignore: cast_nullable_to_non_nullable
as num?,soldNotes: null == soldNotes ? _self.soldNotes : soldNotes // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,fields: null == fields ? _self.fields : fields // ignore: cast_nullable_to_non_nullable
as List<ItemCustomField>,itemType: null == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as String,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String,lowStockThreshold: null == lowStockThreshold ? _self.lowStockThreshold : lowStockThreshold // ignore: cast_nullable_to_non_nullable
as int,skipDuplicateCheck: null == skipDuplicateCheck ? _self.skipDuplicateCheck : skipDuplicateCheck // ignore: cast_nullable_to_non_nullable
as bool,barcode: freezed == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemUpdateRequest].
extension ItemUpdateRequestPatterns on ItemUpdateRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemUpdateRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemUpdateRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemUpdateRequest value)  $default,){
final _that = this;
switch (_that) {
case _ItemUpdateRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemUpdateRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ItemUpdateRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeIfNull: false)  String? parentId, @JsonKey(includeIfNull: false)  String? assetId,  String name,  String description,  int quantity,  bool insured,  String insuranceProvider,  String insurancePolicyNumber, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? insuranceStartDate, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? insuranceEndDate, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson, includeIfNull: false)  num? insuranceValue,  String insuranceNotes,  bool archived,  bool syncChildItemsLocations,  String locationId,  List<String> tagIds,  String serialNumber,  String modelNumber,  String manufacturer,  bool lifetimeWarranty, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? warrantyExpires,  String warrantyDetails, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? purchaseTime,  String purchaseFrom, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson, includeIfNull: false)  num? purchasePrice, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? soldTime,  String soldTo, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson, includeIfNull: false)  num? soldPrice,  String soldNotes,  String notes,  List<ItemCustomField> fields,  String itemType,  String condition,  int lowStockThreshold,  bool skipDuplicateCheck, @JsonKey(includeIfNull: false)  String? barcode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemUpdateRequest() when $default != null:
return $default(_that.parentId,_that.assetId,_that.name,_that.description,_that.quantity,_that.insured,_that.insuranceProvider,_that.insurancePolicyNumber,_that.insuranceStartDate,_that.insuranceEndDate,_that.insuranceValue,_that.insuranceNotes,_that.archived,_that.syncChildItemsLocations,_that.locationId,_that.tagIds,_that.serialNumber,_that.modelNumber,_that.manufacturer,_that.lifetimeWarranty,_that.warrantyExpires,_that.warrantyDetails,_that.purchaseTime,_that.purchaseFrom,_that.purchasePrice,_that.soldTime,_that.soldTo,_that.soldPrice,_that.soldNotes,_that.notes,_that.fields,_that.itemType,_that.condition,_that.lowStockThreshold,_that.skipDuplicateCheck,_that.barcode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeIfNull: false)  String? parentId, @JsonKey(includeIfNull: false)  String? assetId,  String name,  String description,  int quantity,  bool insured,  String insuranceProvider,  String insurancePolicyNumber, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? insuranceStartDate, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? insuranceEndDate, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson, includeIfNull: false)  num? insuranceValue,  String insuranceNotes,  bool archived,  bool syncChildItemsLocations,  String locationId,  List<String> tagIds,  String serialNumber,  String modelNumber,  String manufacturer,  bool lifetimeWarranty, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? warrantyExpires,  String warrantyDetails, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? purchaseTime,  String purchaseFrom, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson, includeIfNull: false)  num? purchasePrice, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? soldTime,  String soldTo, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson, includeIfNull: false)  num? soldPrice,  String soldNotes,  String notes,  List<ItemCustomField> fields,  String itemType,  String condition,  int lowStockThreshold,  bool skipDuplicateCheck, @JsonKey(includeIfNull: false)  String? barcode)  $default,) {final _that = this;
switch (_that) {
case _ItemUpdateRequest():
return $default(_that.parentId,_that.assetId,_that.name,_that.description,_that.quantity,_that.insured,_that.insuranceProvider,_that.insurancePolicyNumber,_that.insuranceStartDate,_that.insuranceEndDate,_that.insuranceValue,_that.insuranceNotes,_that.archived,_that.syncChildItemsLocations,_that.locationId,_that.tagIds,_that.serialNumber,_that.modelNumber,_that.manufacturer,_that.lifetimeWarranty,_that.warrantyExpires,_that.warrantyDetails,_that.purchaseTime,_that.purchaseFrom,_that.purchasePrice,_that.soldTime,_that.soldTo,_that.soldPrice,_that.soldNotes,_that.notes,_that.fields,_that.itemType,_that.condition,_that.lowStockThreshold,_that.skipDuplicateCheck,_that.barcode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeIfNull: false)  String? parentId, @JsonKey(includeIfNull: false)  String? assetId,  String name,  String description,  int quantity,  bool insured,  String insuranceProvider,  String insurancePolicyNumber, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? insuranceStartDate, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? insuranceEndDate, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson, includeIfNull: false)  num? insuranceValue,  String insuranceNotes,  bool archived,  bool syncChildItemsLocations,  String locationId,  List<String> tagIds,  String serialNumber,  String modelNumber,  String manufacturer,  bool lifetimeWarranty, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? warrantyExpires,  String warrantyDetails, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? purchaseTime,  String purchaseFrom, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson, includeIfNull: false)  num? purchasePrice, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? soldTime,  String soldTo, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson, includeIfNull: false)  num? soldPrice,  String soldNotes,  String notes,  List<ItemCustomField> fields,  String itemType,  String condition,  int lowStockThreshold,  bool skipDuplicateCheck, @JsonKey(includeIfNull: false)  String? barcode)?  $default,) {final _that = this;
switch (_that) {
case _ItemUpdateRequest() when $default != null:
return $default(_that.parentId,_that.assetId,_that.name,_that.description,_that.quantity,_that.insured,_that.insuranceProvider,_that.insurancePolicyNumber,_that.insuranceStartDate,_that.insuranceEndDate,_that.insuranceValue,_that.insuranceNotes,_that.archived,_that.syncChildItemsLocations,_that.locationId,_that.tagIds,_that.serialNumber,_that.modelNumber,_that.manufacturer,_that.lifetimeWarranty,_that.warrantyExpires,_that.warrantyDetails,_that.purchaseTime,_that.purchaseFrom,_that.purchasePrice,_that.soldTime,_that.soldTo,_that.soldPrice,_that.soldNotes,_that.notes,_that.fields,_that.itemType,_that.condition,_that.lowStockThreshold,_that.skipDuplicateCheck,_that.barcode);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ItemUpdateRequest implements ItemUpdateRequest {
  const _ItemUpdateRequest({@JsonKey(includeIfNull: false) this.parentId, @JsonKey(includeIfNull: false) this.assetId, required this.name, this.description = '', this.quantity = 1, this.insured = false, this.insuranceProvider = '', this.insurancePolicyNumber = '', @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) this.insuranceStartDate, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) this.insuranceEndDate, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson, includeIfNull: false) this.insuranceValue, this.insuranceNotes = '', this.archived = false, this.syncChildItemsLocations = false, required this.locationId,  List<String> tagIds = const <String>[], this.serialNumber = '', this.modelNumber = '', this.manufacturer = '', this.lifetimeWarranty = false, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) this.warrantyExpires, this.warrantyDetails = '', @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) this.purchaseTime, this.purchaseFrom = '', @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson, includeIfNull: false) this.purchasePrice, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) this.soldTime, this.soldTo = '', @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson, includeIfNull: false) this.soldPrice, this.soldNotes = '', this.notes = '',  List<ItemCustomField> fields = const <ItemCustomField>[], this.itemType = '', this.condition = '', this.lowStockThreshold = 0, this.skipDuplicateCheck = false, @JsonKey(includeIfNull: false) this.barcode}): _tagIds = tagIds,_fields = fields;
  factory _ItemUpdateRequest.fromJson(Map<String, dynamic> json) => _$ItemUpdateRequestFromJson(json);

@override@JsonKey(includeIfNull: false) final  String? parentId;
@override@JsonKey(includeIfNull: false) final  String? assetId;
@override final  String name;
@override@JsonKey() final  String description;
@override@JsonKey() final  int quantity;
@override@JsonKey() final  bool insured;
@override@JsonKey() final  String insuranceProvider;
@override@JsonKey() final  String insurancePolicyNumber;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) final  DateTime? insuranceStartDate;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) final  DateTime? insuranceEndDate;
@override@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson, includeIfNull: false) final  num? insuranceValue;
@override@JsonKey() final  String insuranceNotes;
@override@JsonKey() final  bool archived;
@override@JsonKey() final  bool syncChildItemsLocations;
@override final  String locationId;
 final  List<String> _tagIds;
@override@JsonKey() List<String> get tagIds {
  if (_tagIds is EqualUnmodifiableListView) return _tagIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tagIds);
}

@override@JsonKey() final  String serialNumber;
@override@JsonKey() final  String modelNumber;
@override@JsonKey() final  String manufacturer;
@override@JsonKey() final  bool lifetimeWarranty;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) final  DateTime? warrantyExpires;
@override@JsonKey() final  String warrantyDetails;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) final  DateTime? purchaseTime;
@override@JsonKey() final  String purchaseFrom;
@override@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson, includeIfNull: false) final  num? purchasePrice;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) final  DateTime? soldTime;
@override@JsonKey() final  String soldTo;
@override@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson, includeIfNull: false) final  num? soldPrice;
@override@JsonKey() final  String soldNotes;
@override@JsonKey() final  String notes;
 final  List<ItemCustomField> _fields;
@override@JsonKey() List<ItemCustomField> get fields {
  if (_fields is EqualUnmodifiableListView) return _fields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_fields);
}

@override@JsonKey() final  String itemType;
@override@JsonKey() final  String condition;
@override@JsonKey() final  int lowStockThreshold;
@override@JsonKey() final  bool skipDuplicateCheck;
@override@JsonKey(includeIfNull: false) final  String? barcode;

/// Create a copy of ItemUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemUpdateRequestCopyWith<_ItemUpdateRequest> get copyWith => __$ItemUpdateRequestCopyWithImpl<_ItemUpdateRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemUpdateRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemUpdateRequest&&(identical(other.parentId, parentId) || other.parentId == parentId)&&(identical(other.assetId, assetId) || other.assetId == assetId)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.insured, insured) || other.insured == insured)&&(identical(other.insuranceProvider, insuranceProvider) || other.insuranceProvider == insuranceProvider)&&(identical(other.insurancePolicyNumber, insurancePolicyNumber) || other.insurancePolicyNumber == insurancePolicyNumber)&&(identical(other.insuranceStartDate, insuranceStartDate) || other.insuranceStartDate == insuranceStartDate)&&(identical(other.insuranceEndDate, insuranceEndDate) || other.insuranceEndDate == insuranceEndDate)&&(identical(other.insuranceValue, insuranceValue) || other.insuranceValue == insuranceValue)&&(identical(other.insuranceNotes, insuranceNotes) || other.insuranceNotes == insuranceNotes)&&(identical(other.archived, archived) || other.archived == archived)&&(identical(other.syncChildItemsLocations, syncChildItemsLocations) || other.syncChildItemsLocations == syncChildItemsLocations)&&(identical(other.locationId, locationId) || other.locationId == locationId)&&const DeepCollectionEquality().equals(other.tagIds, _tagIds)&&(identical(other.serialNumber, serialNumber) || other.serialNumber == serialNumber)&&(identical(other.modelNumber, modelNumber) || other.modelNumber == modelNumber)&&(identical(other.manufacturer, manufacturer) || other.manufacturer == manufacturer)&&(identical(other.lifetimeWarranty, lifetimeWarranty) || other.lifetimeWarranty == lifetimeWarranty)&&(identical(other.warrantyExpires, warrantyExpires) || other.warrantyExpires == warrantyExpires)&&(identical(other.warrantyDetails, warrantyDetails) || other.warrantyDetails == warrantyDetails)&&(identical(other.purchaseTime, purchaseTime) || other.purchaseTime == purchaseTime)&&(identical(other.purchaseFrom, purchaseFrom) || other.purchaseFrom == purchaseFrom)&&(identical(other.purchasePrice, purchasePrice) || other.purchasePrice == purchasePrice)&&(identical(other.soldTime, soldTime) || other.soldTime == soldTime)&&(identical(other.soldTo, soldTo) || other.soldTo == soldTo)&&(identical(other.soldPrice, soldPrice) || other.soldPrice == soldPrice)&&(identical(other.soldNotes, soldNotes) || other.soldNotes == soldNotes)&&(identical(other.notes, notes) || other.notes == notes)&&const DeepCollectionEquality().equals(other.fields, _fields)&&(identical(other.itemType, itemType) || other.itemType == itemType)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.lowStockThreshold, lowStockThreshold) || other.lowStockThreshold == lowStockThreshold)&&(identical(other.skipDuplicateCheck, skipDuplicateCheck) || other.skipDuplicateCheck == skipDuplicateCheck)&&(identical(other.barcode, barcode) || other.barcode == barcode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,parentId,assetId,name,description,quantity,insured,insuranceProvider,insurancePolicyNumber,insuranceStartDate,insuranceEndDate,insuranceValue,insuranceNotes,archived,syncChildItemsLocations,locationId,const DeepCollectionEquality().hash(_tagIds),serialNumber,modelNumber,manufacturer,lifetimeWarranty,warrantyExpires,warrantyDetails,purchaseTime,purchaseFrom,purchasePrice,soldTime,soldTo,soldPrice,soldNotes,notes,const DeepCollectionEquality().hash(_fields),itemType,condition,lowStockThreshold,skipDuplicateCheck,barcode]);
}

@override
String toString() {
    return 'ItemUpdateRequest(parentId: $parentId, assetId: $assetId, name: $name, description: $description, quantity: $quantity, insured: $insured, insuranceProvider: $insuranceProvider, insurancePolicyNumber: $insurancePolicyNumber, insuranceStartDate: $insuranceStartDate, insuranceEndDate: $insuranceEndDate, insuranceValue: $insuranceValue, insuranceNotes: $insuranceNotes, archived: $archived, syncChildItemsLocations: $syncChildItemsLocations, locationId: $locationId, tagIds: $tagIds, serialNumber: $serialNumber, modelNumber: $modelNumber, manufacturer: $manufacturer, lifetimeWarranty: $lifetimeWarranty, warrantyExpires: $warrantyExpires, warrantyDetails: $warrantyDetails, purchaseTime: $purchaseTime, purchaseFrom: $purchaseFrom, purchasePrice: $purchasePrice, soldTime: $soldTime, soldTo: $soldTo, soldPrice: $soldPrice, soldNotes: $soldNotes, notes: $notes, fields: $fields, itemType: $itemType, condition: $condition, lowStockThreshold: $lowStockThreshold, skipDuplicateCheck: $skipDuplicateCheck, barcode: $barcode)';
}


}

/// @nodoc
abstract mixin class _$ItemUpdateRequestCopyWith<$Res> implements $ItemUpdateRequestCopyWith<$Res> {
  factory _$ItemUpdateRequestCopyWith(_ItemUpdateRequest value, $Res Function(_ItemUpdateRequest) _then) = __$ItemUpdateRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeIfNull: false) String? parentId,@JsonKey(includeIfNull: false) String? assetId, String name, String description, int quantity, bool insured, String insuranceProvider, String insurancePolicyNumber,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? insuranceStartDate,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? insuranceEndDate,@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson, includeIfNull: false) num? insuranceValue, String insuranceNotes, bool archived, bool syncChildItemsLocations, String locationId, List<String> tagIds, String serialNumber, String modelNumber, String manufacturer, bool lifetimeWarranty,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? warrantyExpires, String warrantyDetails,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? purchaseTime, String purchaseFrom,@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson, includeIfNull: false) num? purchasePrice,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? soldTime, String soldTo,@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson, includeIfNull: false) num? soldPrice, String soldNotes, String notes, List<ItemCustomField> fields, String itemType, String condition, int lowStockThreshold, bool skipDuplicateCheck,@JsonKey(includeIfNull: false) String? barcode
});




}
/// @nodoc
class __$ItemUpdateRequestCopyWithImpl<$Res>
    implements _$ItemUpdateRequestCopyWith<$Res> {
  __$ItemUpdateRequestCopyWithImpl(this._self, this._then);

  final _ItemUpdateRequest _self;
  final $Res Function(_ItemUpdateRequest) _then;

/// Create a copy of ItemUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? parentId = freezed,Object? assetId = freezed,Object? name = null,Object? description = null,Object? quantity = null,Object? insured = null,Object? insuranceProvider = null,Object? insurancePolicyNumber = null,Object? insuranceStartDate = freezed,Object? insuranceEndDate = freezed,Object? insuranceValue = freezed,Object? insuranceNotes = null,Object? archived = null,Object? syncChildItemsLocations = null,Object? locationId = null,Object? tagIds = null,Object? serialNumber = null,Object? modelNumber = null,Object? manufacturer = null,Object? lifetimeWarranty = null,Object? warrantyExpires = freezed,Object? warrantyDetails = null,Object? purchaseTime = freezed,Object? purchaseFrom = null,Object? purchasePrice = freezed,Object? soldTime = freezed,Object? soldTo = null,Object? soldPrice = freezed,Object? soldNotes = null,Object? notes = null,Object? fields = null,Object? itemType = null,Object? condition = null,Object? lowStockThreshold = null,Object? skipDuplicateCheck = null,Object? barcode = freezed,}) {
  return _then(_ItemUpdateRequest(
parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String?,assetId: freezed == assetId ? _self.assetId : assetId // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,insured: null == insured ? _self.insured : insured // ignore: cast_nullable_to_non_nullable
as bool,insuranceProvider: null == insuranceProvider ? _self.insuranceProvider : insuranceProvider // ignore: cast_nullable_to_non_nullable
as String,insurancePolicyNumber: null == insurancePolicyNumber ? _self.insurancePolicyNumber : insurancePolicyNumber // ignore: cast_nullable_to_non_nullable
as String,insuranceStartDate: freezed == insuranceStartDate ? _self.insuranceStartDate : insuranceStartDate // ignore: cast_nullable_to_non_nullable
as DateTime?,insuranceEndDate: freezed == insuranceEndDate ? _self.insuranceEndDate : insuranceEndDate // ignore: cast_nullable_to_non_nullable
as DateTime?,insuranceValue: freezed == insuranceValue ? _self.insuranceValue : insuranceValue // ignore: cast_nullable_to_non_nullable
as num?,insuranceNotes: null == insuranceNotes ? _self.insuranceNotes : insuranceNotes // ignore: cast_nullable_to_non_nullable
as String,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,syncChildItemsLocations: null == syncChildItemsLocations ? _self.syncChildItemsLocations : syncChildItemsLocations // ignore: cast_nullable_to_non_nullable
as bool,locationId: null == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String,tagIds: null == tagIds ? _self._tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as List<String>,serialNumber: null == serialNumber ? _self.serialNumber : serialNumber // ignore: cast_nullable_to_non_nullable
as String,modelNumber: null == modelNumber ? _self.modelNumber : modelNumber // ignore: cast_nullable_to_non_nullable
as String,manufacturer: null == manufacturer ? _self.manufacturer : manufacturer // ignore: cast_nullable_to_non_nullable
as String,lifetimeWarranty: null == lifetimeWarranty ? _self.lifetimeWarranty : lifetimeWarranty // ignore: cast_nullable_to_non_nullable
as bool,warrantyExpires: freezed == warrantyExpires ? _self.warrantyExpires : warrantyExpires // ignore: cast_nullable_to_non_nullable
as DateTime?,warrantyDetails: null == warrantyDetails ? _self.warrantyDetails : warrantyDetails // ignore: cast_nullable_to_non_nullable
as String,purchaseTime: freezed == purchaseTime ? _self.purchaseTime : purchaseTime // ignore: cast_nullable_to_non_nullable
as DateTime?,purchaseFrom: null == purchaseFrom ? _self.purchaseFrom : purchaseFrom // ignore: cast_nullable_to_non_nullable
as String,purchasePrice: freezed == purchasePrice ? _self.purchasePrice : purchasePrice // ignore: cast_nullable_to_non_nullable
as num?,soldTime: freezed == soldTime ? _self.soldTime : soldTime // ignore: cast_nullable_to_non_nullable
as DateTime?,soldTo: null == soldTo ? _self.soldTo : soldTo // ignore: cast_nullable_to_non_nullable
as String,soldPrice: freezed == soldPrice ? _self.soldPrice : soldPrice // ignore: cast_nullable_to_non_nullable
as num?,soldNotes: null == soldNotes ? _self.soldNotes : soldNotes // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,fields: null == fields ? _self._fields : fields // ignore: cast_nullable_to_non_nullable
as List<ItemCustomField>,itemType: null == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as String,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String,lowStockThreshold: null == lowStockThreshold ? _self.lowStockThreshold : lowStockThreshold // ignore: cast_nullable_to_non_nullable
as int,skipDuplicateCheck: null == skipDuplicateCheck ? _self.skipDuplicateCheck : skipDuplicateCheck // ignore: cast_nullable_to_non_nullable
as bool,barcode: freezed == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ItemPatchRequest {

 int? get quantity;@JsonKey(includeIfNull: false) String? get locationId;@JsonKey(includeIfNull: false) List<String>? get tagIds;
/// Create a copy of ItemPatchRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemPatchRequestCopyWith<ItemPatchRequest> get copyWith => _$ItemPatchRequestCopyWithImpl<ItemPatchRequest>(this as ItemPatchRequest, _$identity);

  /// Serializes this ItemPatchRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemPatchRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemPatchRequest&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.locationId, _this.locationId) || other.locationId == _this.locationId)&&const DeepCollectionEquality().equals(other.tagIds, _this.tagIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemPatchRequest;
  return Object.hash(runtimeType,_this.quantity,_this.locationId,const DeepCollectionEquality().hash(_this.tagIds));
}

@override
String toString() {
  final _this = this as ItemPatchRequest;
  return 'ItemPatchRequest(quantity: ${_this.quantity}, locationId: ${_this.locationId}, tagIds: ${_this.tagIds})';
}


}

/// @nodoc
abstract mixin class $ItemPatchRequestCopyWith<$Res>  {
  factory $ItemPatchRequestCopyWith(ItemPatchRequest value, $Res Function(ItemPatchRequest) _then) = _$ItemPatchRequestCopyWithImpl;
@useResult
$Res call({
 int? quantity,@JsonKey(includeIfNull: false) String? locationId,@JsonKey(includeIfNull: false) List<String>? tagIds
});




}
/// @nodoc
class _$ItemPatchRequestCopyWithImpl<$Res>
    implements $ItemPatchRequestCopyWith<$Res> {
  _$ItemPatchRequestCopyWithImpl(this._self, this._then);

  final ItemPatchRequest _self;
  final $Res Function(ItemPatchRequest) _then;

/// Create a copy of ItemPatchRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? quantity = freezed,Object? locationId = freezed,Object? tagIds = freezed,}) {
  return _then(ItemPatchRequest(
quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int?,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,tagIds: freezed == tagIds ? _self.tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemPatchRequest].
extension ItemPatchRequestPatterns on ItemPatchRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemPatchRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemPatchRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemPatchRequest value)  $default,){
final _that = this;
switch (_that) {
case _ItemPatchRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemPatchRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ItemPatchRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? quantity, @JsonKey(includeIfNull: false)  String? locationId, @JsonKey(includeIfNull: false)  List<String>? tagIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemPatchRequest() when $default != null:
return $default(_that.quantity,_that.locationId,_that.tagIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? quantity, @JsonKey(includeIfNull: false)  String? locationId, @JsonKey(includeIfNull: false)  List<String>? tagIds)  $default,) {final _that = this;
switch (_that) {
case _ItemPatchRequest():
return $default(_that.quantity,_that.locationId,_that.tagIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? quantity, @JsonKey(includeIfNull: false)  String? locationId, @JsonKey(includeIfNull: false)  List<String>? tagIds)?  $default,) {final _that = this;
switch (_that) {
case _ItemPatchRequest() when $default != null:
return $default(_that.quantity,_that.locationId,_that.tagIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemPatchRequest implements ItemPatchRequest {
  const _ItemPatchRequest({this.quantity, @JsonKey(includeIfNull: false) this.locationId, @JsonKey(includeIfNull: false)  List<String>? tagIds}): _tagIds = tagIds;
  factory _ItemPatchRequest.fromJson(Map<String, dynamic> json) => _$ItemPatchRequestFromJson(json);

@override final  int? quantity;
@override@JsonKey(includeIfNull: false) final  String? locationId;
 final  List<String>? _tagIds;
@override@JsonKey(includeIfNull: false) List<String>? get tagIds {
  final value = _tagIds;
  if (value == null) return null;
  if (_tagIds is EqualUnmodifiableListView) return _tagIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of ItemPatchRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemPatchRequestCopyWith<_ItemPatchRequest> get copyWith => __$ItemPatchRequestCopyWithImpl<_ItemPatchRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemPatchRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemPatchRequest&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.locationId, locationId) || other.locationId == locationId)&&const DeepCollectionEquality().equals(other.tagIds, _tagIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,quantity,locationId,const DeepCollectionEquality().hash(_tagIds));
}

@override
String toString() {
    return 'ItemPatchRequest(quantity: $quantity, locationId: $locationId, tagIds: $tagIds)';
}


}

/// @nodoc
abstract mixin class _$ItemPatchRequestCopyWith<$Res> implements $ItemPatchRequestCopyWith<$Res> {
  factory _$ItemPatchRequestCopyWith(_ItemPatchRequest value, $Res Function(_ItemPatchRequest) _then) = __$ItemPatchRequestCopyWithImpl;
@override @useResult
$Res call({
 int? quantity,@JsonKey(includeIfNull: false) String? locationId,@JsonKey(includeIfNull: false) List<String>? tagIds
});




}
/// @nodoc
class __$ItemPatchRequestCopyWithImpl<$Res>
    implements _$ItemPatchRequestCopyWith<$Res> {
  __$ItemPatchRequestCopyWithImpl(this._self, this._then);

  final _ItemPatchRequest _self;
  final $Res Function(_ItemPatchRequest) _then;

/// Create a copy of ItemPatchRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? quantity = freezed,Object? locationId = freezed,Object? tagIds = freezed,}) {
  return _then(_ItemPatchRequest(
quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int?,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,tagIds: freezed == tagIds ? _self._tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}


}


/// @nodoc
mixin _$ItemAttachmentUpdateRequest {

 String get type; String get title; bool get primary;@JsonKey(includeFromJson: false, includeToJson: false) List<int>? get bytes;@JsonKey(includeFromJson: false, includeToJson: false) String? get name;
/// Create a copy of ItemAttachmentUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemAttachmentUpdateRequestCopyWith<ItemAttachmentUpdateRequest> get copyWith => _$ItemAttachmentUpdateRequestCopyWithImpl<ItemAttachmentUpdateRequest>(this as ItemAttachmentUpdateRequest, _$identity);

  /// Serializes this ItemAttachmentUpdateRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemAttachmentUpdateRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemAttachmentUpdateRequest&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.primary, _this.primary) || other.primary == _this.primary)&&const DeepCollectionEquality().equals(other.bytes, _this.bytes)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemAttachmentUpdateRequest;
  return Object.hash(runtimeType,_this.type,_this.title,_this.primary,const DeepCollectionEquality().hash(_this.bytes),_this.name);
}

@override
String toString() {
  final _this = this as ItemAttachmentUpdateRequest;
  return 'ItemAttachmentUpdateRequest(type: ${_this.type}, title: ${_this.title}, primary: ${_this.primary}, bytes: ${_this.bytes}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $ItemAttachmentUpdateRequestCopyWith<$Res>  {
  factory $ItemAttachmentUpdateRequestCopyWith(ItemAttachmentUpdateRequest value, $Res Function(ItemAttachmentUpdateRequest) _then) = _$ItemAttachmentUpdateRequestCopyWithImpl;
@useResult
$Res call({
 String type, String title, bool primary,@JsonKey(includeFromJson: false, includeToJson: false) List<int>? bytes,@JsonKey(includeFromJson: false, includeToJson: false) String? name
});




}
/// @nodoc
class _$ItemAttachmentUpdateRequestCopyWithImpl<$Res>
    implements $ItemAttachmentUpdateRequestCopyWith<$Res> {
  _$ItemAttachmentUpdateRequestCopyWithImpl(this._self, this._then);

  final ItemAttachmentUpdateRequest _self;
  final $Res Function(ItemAttachmentUpdateRequest) _then;

/// Create a copy of ItemAttachmentUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? title = null,Object? primary = null,Object? bytes = freezed,Object? name = freezed,}) {
  return _then(ItemAttachmentUpdateRequest(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,primary: null == primary ? _self.primary : primary // ignore: cast_nullable_to_non_nullable
as bool,bytes: freezed == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as List<int>?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemAttachmentUpdateRequest].
extension ItemAttachmentUpdateRequestPatterns on ItemAttachmentUpdateRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemAttachmentUpdateRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemAttachmentUpdateRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemAttachmentUpdateRequest value)  $default,){
final _that = this;
switch (_that) {
case _ItemAttachmentUpdateRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemAttachmentUpdateRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ItemAttachmentUpdateRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type,  String title,  bool primary, @JsonKey(includeFromJson: false, includeToJson: false)  List<int>? bytes, @JsonKey(includeFromJson: false, includeToJson: false)  String? name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemAttachmentUpdateRequest() when $default != null:
return $default(_that.type,_that.title,_that.primary,_that.bytes,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type,  String title,  bool primary, @JsonKey(includeFromJson: false, includeToJson: false)  List<int>? bytes, @JsonKey(includeFromJson: false, includeToJson: false)  String? name)  $default,) {final _that = this;
switch (_that) {
case _ItemAttachmentUpdateRequest():
return $default(_that.type,_that.title,_that.primary,_that.bytes,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type,  String title,  bool primary, @JsonKey(includeFromJson: false, includeToJson: false)  List<int>? bytes, @JsonKey(includeFromJson: false, includeToJson: false)  String? name)?  $default,) {final _that = this;
switch (_that) {
case _ItemAttachmentUpdateRequest() when $default != null:
return $default(_that.type,_that.title,_that.primary,_that.bytes,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemAttachmentUpdateRequest implements ItemAttachmentUpdateRequest {
  const _ItemAttachmentUpdateRequest({required this.type, required this.title, this.primary = false, @JsonKey(includeFromJson: false, includeToJson: false)  List<int>? bytes, @JsonKey(includeFromJson: false, includeToJson: false) this.name}): _bytes = bytes;
  factory _ItemAttachmentUpdateRequest.fromJson(Map<String, dynamic> json) => _$ItemAttachmentUpdateRequestFromJson(json);

@override final  String type;
@override final  String title;
@override@JsonKey() final  bool primary;
 final  List<int>? _bytes;
@override@JsonKey(includeFromJson: false, includeToJson: false) List<int>? get bytes {
  final value = _bytes;
  if (value == null) return null;
  if (_bytes is EqualUnmodifiableListView) return _bytes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(includeFromJson: false, includeToJson: false) final  String? name;

/// Create a copy of ItemAttachmentUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemAttachmentUpdateRequestCopyWith<_ItemAttachmentUpdateRequest> get copyWith => __$ItemAttachmentUpdateRequestCopyWithImpl<_ItemAttachmentUpdateRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemAttachmentUpdateRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemAttachmentUpdateRequest&&(identical(other.type, type) || other.type == type)&&(identical(other.title, title) || other.title == title)&&(identical(other.primary, primary) || other.primary == primary)&&const DeepCollectionEquality().equals(other.bytes, _bytes)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,title,primary,const DeepCollectionEquality().hash(_bytes),name);
}

@override
String toString() {
    return 'ItemAttachmentUpdateRequest(type: $type, title: $title, primary: $primary, bytes: $bytes, name: $name)';
}


}

/// @nodoc
abstract mixin class _$ItemAttachmentUpdateRequestCopyWith<$Res> implements $ItemAttachmentUpdateRequestCopyWith<$Res> {
  factory _$ItemAttachmentUpdateRequestCopyWith(_ItemAttachmentUpdateRequest value, $Res Function(_ItemAttachmentUpdateRequest) _then) = __$ItemAttachmentUpdateRequestCopyWithImpl;
@override @useResult
$Res call({
 String type, String title, bool primary,@JsonKey(includeFromJson: false, includeToJson: false) List<int>? bytes,@JsonKey(includeFromJson: false, includeToJson: false) String? name
});




}
/// @nodoc
class __$ItemAttachmentUpdateRequestCopyWithImpl<$Res>
    implements _$ItemAttachmentUpdateRequestCopyWith<$Res> {
  __$ItemAttachmentUpdateRequestCopyWithImpl(this._self, this._then);

  final _ItemAttachmentUpdateRequest _self;
  final $Res Function(_ItemAttachmentUpdateRequest) _then;

/// Create a copy of ItemAttachmentUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? title = null,Object? primary = null,Object? bytes = freezed,Object? name = freezed,}) {
  return _then(_ItemAttachmentUpdateRequest(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,primary: null == primary ? _self.primary : primary // ignore: cast_nullable_to_non_nullable
as bool,bytes: freezed == bytes ? _self._bytes : bytes // ignore: cast_nullable_to_non_nullable
as List<int>?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ItemMediaUploadDraft {

 String get name; String get filePath; String get type; bool get primary; String? get mimeType;@JsonKey(includeFromJson: false, includeToJson: false) List<int>? get bytes;@JsonKey(includeFromJson: false, includeToJson: false) String? get draftId;
/// Create a copy of ItemMediaUploadDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemMediaUploadDraftCopyWith<ItemMediaUploadDraft> get copyWith => _$ItemMediaUploadDraftCopyWithImpl<ItemMediaUploadDraft>(this as ItemMediaUploadDraft, _$identity);

  /// Serializes this ItemMediaUploadDraft to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemMediaUploadDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemMediaUploadDraft&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.filePath, _this.filePath) || other.filePath == _this.filePath)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.primary, _this.primary) || other.primary == _this.primary)&&(identical(other.mimeType, _this.mimeType) || other.mimeType == _this.mimeType)&&const DeepCollectionEquality().equals(other.bytes, _this.bytes)&&(identical(other.draftId, _this.draftId) || other.draftId == _this.draftId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemMediaUploadDraft;
  return Object.hash(runtimeType,_this.name,_this.filePath,_this.type,_this.primary,_this.mimeType,const DeepCollectionEquality().hash(_this.bytes),_this.draftId);
}

@override
String toString() {
  final _this = this as ItemMediaUploadDraft;
  return 'ItemMediaUploadDraft(name: ${_this.name}, filePath: ${_this.filePath}, type: ${_this.type}, primary: ${_this.primary}, mimeType: ${_this.mimeType}, bytes: ${_this.bytes}, draftId: ${_this.draftId})';
}


}

/// @nodoc
abstract mixin class $ItemMediaUploadDraftCopyWith<$Res>  {
  factory $ItemMediaUploadDraftCopyWith(ItemMediaUploadDraft value, $Res Function(ItemMediaUploadDraft) _then) = _$ItemMediaUploadDraftCopyWithImpl;
@useResult
$Res call({
 String name, String filePath, String type, bool primary, String? mimeType,@JsonKey(includeFromJson: false, includeToJson: false) List<int>? bytes,@JsonKey(includeFromJson: false, includeToJson: false) String? draftId
});




}
/// @nodoc
class _$ItemMediaUploadDraftCopyWithImpl<$Res>
    implements $ItemMediaUploadDraftCopyWith<$Res> {
  _$ItemMediaUploadDraftCopyWithImpl(this._self, this._then);

  final ItemMediaUploadDraft _self;
  final $Res Function(ItemMediaUploadDraft) _then;

/// Create a copy of ItemMediaUploadDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? filePath = null,Object? type = null,Object? primary = null,Object? mimeType = freezed,Object? bytes = freezed,Object? draftId = freezed,}) {
  return _then(ItemMediaUploadDraft(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,filePath: null == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,primary: null == primary ? _self.primary : primary // ignore: cast_nullable_to_non_nullable
as bool,mimeType: freezed == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String?,bytes: freezed == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as List<int>?,draftId: freezed == draftId ? _self.draftId : draftId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemMediaUploadDraft].
extension ItemMediaUploadDraftPatterns on ItemMediaUploadDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemMediaUploadDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemMediaUploadDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemMediaUploadDraft value)  $default,){
final _that = this;
switch (_that) {
case _ItemMediaUploadDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemMediaUploadDraft value)?  $default,){
final _that = this;
switch (_that) {
case _ItemMediaUploadDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String filePath,  String type,  bool primary,  String? mimeType, @JsonKey(includeFromJson: false, includeToJson: false)  List<int>? bytes, @JsonKey(includeFromJson: false, includeToJson: false)  String? draftId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemMediaUploadDraft() when $default != null:
return $default(_that.name,_that.filePath,_that.type,_that.primary,_that.mimeType,_that.bytes,_that.draftId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String filePath,  String type,  bool primary,  String? mimeType, @JsonKey(includeFromJson: false, includeToJson: false)  List<int>? bytes, @JsonKey(includeFromJson: false, includeToJson: false)  String? draftId)  $default,) {final _that = this;
switch (_that) {
case _ItemMediaUploadDraft():
return $default(_that.name,_that.filePath,_that.type,_that.primary,_that.mimeType,_that.bytes,_that.draftId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String filePath,  String type,  bool primary,  String? mimeType, @JsonKey(includeFromJson: false, includeToJson: false)  List<int>? bytes, @JsonKey(includeFromJson: false, includeToJson: false)  String? draftId)?  $default,) {final _that = this;
switch (_that) {
case _ItemMediaUploadDraft() when $default != null:
return $default(_that.name,_that.filePath,_that.type,_that.primary,_that.mimeType,_that.bytes,_that.draftId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemMediaUploadDraft implements ItemMediaUploadDraft {
  const _ItemMediaUploadDraft({required this.name, required this.filePath, this.type = 'attachment', this.primary = false, this.mimeType, @JsonKey(includeFromJson: false, includeToJson: false)  List<int>? bytes, @JsonKey(includeFromJson: false, includeToJson: false) this.draftId}): _bytes = bytes;
  factory _ItemMediaUploadDraft.fromJson(Map<String, dynamic> json) => _$ItemMediaUploadDraftFromJson(json);

@override final  String name;
@override final  String filePath;
@override@JsonKey() final  String type;
@override@JsonKey() final  bool primary;
@override final  String? mimeType;
 final  List<int>? _bytes;
@override@JsonKey(includeFromJson: false, includeToJson: false) List<int>? get bytes {
  final value = _bytes;
  if (value == null) return null;
  if (_bytes is EqualUnmodifiableListView) return _bytes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(includeFromJson: false, includeToJson: false) final  String? draftId;

/// Create a copy of ItemMediaUploadDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemMediaUploadDraftCopyWith<_ItemMediaUploadDraft> get copyWith => __$ItemMediaUploadDraftCopyWithImpl<_ItemMediaUploadDraft>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemMediaUploadDraftToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemMediaUploadDraft&&(identical(other.name, name) || other.name == name)&&(identical(other.filePath, filePath) || other.filePath == filePath)&&(identical(other.type, type) || other.type == type)&&(identical(other.primary, primary) || other.primary == primary)&&(identical(other.mimeType, mimeType) || other.mimeType == mimeType)&&const DeepCollectionEquality().equals(other.bytes, _bytes)&&(identical(other.draftId, draftId) || other.draftId == draftId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,filePath,type,primary,mimeType,const DeepCollectionEquality().hash(_bytes),draftId);
}

@override
String toString() {
    return 'ItemMediaUploadDraft(name: $name, filePath: $filePath, type: $type, primary: $primary, mimeType: $mimeType, bytes: $bytes, draftId: $draftId)';
}


}

/// @nodoc
abstract mixin class _$ItemMediaUploadDraftCopyWith<$Res> implements $ItemMediaUploadDraftCopyWith<$Res> {
  factory _$ItemMediaUploadDraftCopyWith(_ItemMediaUploadDraft value, $Res Function(_ItemMediaUploadDraft) _then) = __$ItemMediaUploadDraftCopyWithImpl;
@override @useResult
$Res call({
 String name, String filePath, String type, bool primary, String? mimeType,@JsonKey(includeFromJson: false, includeToJson: false) List<int>? bytes,@JsonKey(includeFromJson: false, includeToJson: false) String? draftId
});




}
/// @nodoc
class __$ItemMediaUploadDraftCopyWithImpl<$Res>
    implements _$ItemMediaUploadDraftCopyWith<$Res> {
  __$ItemMediaUploadDraftCopyWithImpl(this._self, this._then);

  final _ItemMediaUploadDraft _self;
  final $Res Function(_ItemMediaUploadDraft) _then;

/// Create a copy of ItemMediaUploadDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? filePath = null,Object? type = null,Object? primary = null,Object? mimeType = freezed,Object? bytes = freezed,Object? draftId = freezed,}) {
  return _then(_ItemMediaUploadDraft(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,filePath: null == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,primary: null == primary ? _self.primary : primary // ignore: cast_nullable_to_non_nullable
as bool,mimeType: freezed == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String?,bytes: freezed == bytes ? _self._bytes : bytes // ignore: cast_nullable_to_non_nullable
as List<int>?,draftId: freezed == draftId ? _self.draftId : draftId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$LendingRecord {

 String get id; String get itemId; String get borrowerName;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? get lentDate;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? get expectedReturnDate;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get returnedDate; String? get notes;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;
/// Create a copy of LendingRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LendingRecordCopyWith<LendingRecord> get copyWith => _$LendingRecordCopyWithImpl<LendingRecord>(this as LendingRecord, _$identity);

  /// Serializes this LendingRecord to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LendingRecord;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LendingRecord&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.borrowerName, _this.borrowerName) || other.borrowerName == _this.borrowerName)&&(identical(other.lentDate, _this.lentDate) || other.lentDate == _this.lentDate)&&(identical(other.expectedReturnDate, _this.expectedReturnDate) || other.expectedReturnDate == _this.expectedReturnDate)&&(identical(other.returnedDate, _this.returnedDate) || other.returnedDate == _this.returnedDate)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LendingRecord;
  return Object.hash(runtimeType,_this.id,_this.itemId,_this.borrowerName,_this.lentDate,_this.expectedReturnDate,_this.returnedDate,_this.notes,_this.createdAt);
}

@override
String toString() {
  final _this = this as LendingRecord;
  return 'LendingRecord(id: ${_this.id}, itemId: ${_this.itemId}, borrowerName: ${_this.borrowerName}, lentDate: ${_this.lentDate}, expectedReturnDate: ${_this.expectedReturnDate}, returnedDate: ${_this.returnedDate}, notes: ${_this.notes}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $LendingRecordCopyWith<$Res>  {
  factory $LendingRecordCopyWith(LendingRecord value, $Res Function(LendingRecord) _then) = _$LendingRecordCopyWithImpl;
@useResult
$Res call({
 String id, String itemId, String borrowerName,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? lentDate,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? expectedReturnDate,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? returnedDate, String? notes,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt
});




}
/// @nodoc
class _$LendingRecordCopyWithImpl<$Res>
    implements $LendingRecordCopyWith<$Res> {
  _$LendingRecordCopyWithImpl(this._self, this._then);

  final LendingRecord _self;
  final $Res Function(LendingRecord) _then;

/// Create a copy of LendingRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? itemId = null,Object? borrowerName = null,Object? lentDate = freezed,Object? expectedReturnDate = freezed,Object? returnedDate = freezed,Object? notes = freezed,Object? createdAt = freezed,}) {
  return _then(LendingRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,borrowerName: null == borrowerName ? _self.borrowerName : borrowerName // ignore: cast_nullable_to_non_nullable
as String,lentDate: freezed == lentDate ? _self.lentDate : lentDate // ignore: cast_nullable_to_non_nullable
as DateTime?,expectedReturnDate: freezed == expectedReturnDate ? _self.expectedReturnDate : expectedReturnDate // ignore: cast_nullable_to_non_nullable
as DateTime?,returnedDate: freezed == returnedDate ? _self.returnedDate : returnedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [LendingRecord].
extension LendingRecordPatterns on LendingRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LendingRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LendingRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LendingRecord value)  $default,){
final _that = this;
switch (_that) {
case _LendingRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LendingRecord value)?  $default,){
final _that = this;
switch (_that) {
case _LendingRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String itemId,  String borrowerName, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? lentDate, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? expectedReturnDate, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? returnedDate,  String? notes, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LendingRecord() when $default != null:
return $default(_that.id,_that.itemId,_that.borrowerName,_that.lentDate,_that.expectedReturnDate,_that.returnedDate,_that.notes,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String itemId,  String borrowerName, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? lentDate, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? expectedReturnDate, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? returnedDate,  String? notes, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _LendingRecord():
return $default(_that.id,_that.itemId,_that.borrowerName,_that.lentDate,_that.expectedReturnDate,_that.returnedDate,_that.notes,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String itemId,  String borrowerName, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? lentDate, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? expectedReturnDate, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? returnedDate,  String? notes, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _LendingRecord() when $default != null:
return $default(_that.id,_that.itemId,_that.borrowerName,_that.lentDate,_that.expectedReturnDate,_that.returnedDate,_that.notes,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LendingRecord extends LendingRecord {
  const _LendingRecord({required this.id, required this.itemId, required this.borrowerName, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) this.lentDate, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) this.expectedReturnDate, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.returnedDate, this.notes, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt}): super._();
  factory _LendingRecord.fromJson(Map<String, dynamic> json) => _$LendingRecordFromJson(json);

@override final  String id;
@override final  String itemId;
@override final  String borrowerName;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) final  DateTime? lentDate;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) final  DateTime? expectedReturnDate;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? returnedDate;
@override final  String? notes;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;

/// Create a copy of LendingRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LendingRecordCopyWith<_LendingRecord> get copyWith => __$LendingRecordCopyWithImpl<_LendingRecord>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LendingRecordToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LendingRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.borrowerName, borrowerName) || other.borrowerName == borrowerName)&&(identical(other.lentDate, lentDate) || other.lentDate == lentDate)&&(identical(other.expectedReturnDate, expectedReturnDate) || other.expectedReturnDate == expectedReturnDate)&&(identical(other.returnedDate, returnedDate) || other.returnedDate == returnedDate)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,itemId,borrowerName,lentDate,expectedReturnDate,returnedDate,notes,createdAt);
}

@override
String toString() {
    return 'LendingRecord(id: $id, itemId: $itemId, borrowerName: $borrowerName, lentDate: $lentDate, expectedReturnDate: $expectedReturnDate, returnedDate: $returnedDate, notes: $notes, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$LendingRecordCopyWith<$Res> implements $LendingRecordCopyWith<$Res> {
  factory _$LendingRecordCopyWith(_LendingRecord value, $Res Function(_LendingRecord) _then) = __$LendingRecordCopyWithImpl;
@override @useResult
$Res call({
 String id, String itemId, String borrowerName,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? lentDate,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? expectedReturnDate,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? returnedDate, String? notes,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt
});




}
/// @nodoc
class __$LendingRecordCopyWithImpl<$Res>
    implements _$LendingRecordCopyWith<$Res> {
  __$LendingRecordCopyWithImpl(this._self, this._then);

  final _LendingRecord _self;
  final $Res Function(_LendingRecord) _then;

/// Create a copy of LendingRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? itemId = null,Object? borrowerName = null,Object? lentDate = freezed,Object? expectedReturnDate = freezed,Object? returnedDate = freezed,Object? notes = freezed,Object? createdAt = freezed,}) {
  return _then(_LendingRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,borrowerName: null == borrowerName ? _self.borrowerName : borrowerName // ignore: cast_nullable_to_non_nullable
as String,lentDate: freezed == lentDate ? _self.lentDate : lentDate // ignore: cast_nullable_to_non_nullable
as DateTime?,expectedReturnDate: freezed == expectedReturnDate ? _self.expectedReturnDate : expectedReturnDate // ignore: cast_nullable_to_non_nullable
as DateTime?,returnedDate: freezed == returnedDate ? _self.returnedDate : returnedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$LendingRecordCreate {

 String get borrowerName;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _lentDateToJson) DateTime? get lentDate;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? get expectedReturnDate;@JsonKey(includeIfNull: false) String? get notes;
/// Create a copy of LendingRecordCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LendingRecordCreateCopyWith<LendingRecordCreate> get copyWith => _$LendingRecordCreateCopyWithImpl<LendingRecordCreate>(this as LendingRecordCreate, _$identity);

  /// Serializes this LendingRecordCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LendingRecordCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LendingRecordCreate&&(identical(other.borrowerName, _this.borrowerName) || other.borrowerName == _this.borrowerName)&&(identical(other.lentDate, _this.lentDate) || other.lentDate == _this.lentDate)&&(identical(other.expectedReturnDate, _this.expectedReturnDate) || other.expectedReturnDate == _this.expectedReturnDate)&&(identical(other.notes, _this.notes) || other.notes == _this.notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LendingRecordCreate;
  return Object.hash(runtimeType,_this.borrowerName,_this.lentDate,_this.expectedReturnDate,_this.notes);
}

@override
String toString() {
  final _this = this as LendingRecordCreate;
  return 'LendingRecordCreate(borrowerName: ${_this.borrowerName}, lentDate: ${_this.lentDate}, expectedReturnDate: ${_this.expectedReturnDate}, notes: ${_this.notes})';
}


}

/// @nodoc
abstract mixin class $LendingRecordCreateCopyWith<$Res>  {
  factory $LendingRecordCreateCopyWith(LendingRecordCreate value, $Res Function(LendingRecordCreate) _then) = _$LendingRecordCreateCopyWithImpl;
@useResult
$Res call({
 String borrowerName,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _lentDateToJson) DateTime? lentDate,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? expectedReturnDate,@JsonKey(includeIfNull: false) String? notes
});




}
/// @nodoc
class _$LendingRecordCreateCopyWithImpl<$Res>
    implements $LendingRecordCreateCopyWith<$Res> {
  _$LendingRecordCreateCopyWithImpl(this._self, this._then);

  final LendingRecordCreate _self;
  final $Res Function(LendingRecordCreate) _then;

/// Create a copy of LendingRecordCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? borrowerName = null,Object? lentDate = freezed,Object? expectedReturnDate = freezed,Object? notes = freezed,}) {
  return _then(LendingRecordCreate(
borrowerName: null == borrowerName ? _self.borrowerName : borrowerName // ignore: cast_nullable_to_non_nullable
as String,lentDate: freezed == lentDate ? _self.lentDate : lentDate // ignore: cast_nullable_to_non_nullable
as DateTime?,expectedReturnDate: freezed == expectedReturnDate ? _self.expectedReturnDate : expectedReturnDate // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LendingRecordCreate].
extension LendingRecordCreatePatterns on LendingRecordCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LendingRecordCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LendingRecordCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LendingRecordCreate value)  $default,){
final _that = this;
switch (_that) {
case _LendingRecordCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LendingRecordCreate value)?  $default,){
final _that = this;
switch (_that) {
case _LendingRecordCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String borrowerName, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _lentDateToJson)  DateTime? lentDate, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? expectedReturnDate, @JsonKey(includeIfNull: false)  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LendingRecordCreate() when $default != null:
return $default(_that.borrowerName,_that.lentDate,_that.expectedReturnDate,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String borrowerName, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _lentDateToJson)  DateTime? lentDate, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? expectedReturnDate, @JsonKey(includeIfNull: false)  String? notes)  $default,) {final _that = this;
switch (_that) {
case _LendingRecordCreate():
return $default(_that.borrowerName,_that.lentDate,_that.expectedReturnDate,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String borrowerName, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _lentDateToJson)  DateTime? lentDate, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? expectedReturnDate, @JsonKey(includeIfNull: false)  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _LendingRecordCreate() when $default != null:
return $default(_that.borrowerName,_that.lentDate,_that.expectedReturnDate,_that.notes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LendingRecordCreate implements LendingRecordCreate {
  const _LendingRecordCreate({required this.borrowerName, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _lentDateToJson) this.lentDate, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) this.expectedReturnDate, @JsonKey(includeIfNull: false) this.notes});
  factory _LendingRecordCreate.fromJson(Map<String, dynamic> json) => _$LendingRecordCreateFromJson(json);

@override final  String borrowerName;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _lentDateToJson) final  DateTime? lentDate;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) final  DateTime? expectedReturnDate;
@override@JsonKey(includeIfNull: false) final  String? notes;

/// Create a copy of LendingRecordCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LendingRecordCreateCopyWith<_LendingRecordCreate> get copyWith => __$LendingRecordCreateCopyWithImpl<_LendingRecordCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LendingRecordCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LendingRecordCreate&&(identical(other.borrowerName, borrowerName) || other.borrowerName == borrowerName)&&(identical(other.lentDate, lentDate) || other.lentDate == lentDate)&&(identical(other.expectedReturnDate, expectedReturnDate) || other.expectedReturnDate == expectedReturnDate)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,borrowerName,lentDate,expectedReturnDate,notes);
}

@override
String toString() {
    return 'LendingRecordCreate(borrowerName: $borrowerName, lentDate: $lentDate, expectedReturnDate: $expectedReturnDate, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$LendingRecordCreateCopyWith<$Res> implements $LendingRecordCreateCopyWith<$Res> {
  factory _$LendingRecordCreateCopyWith(_LendingRecordCreate value, $Res Function(_LendingRecordCreate) _then) = __$LendingRecordCreateCopyWithImpl;
@override @useResult
$Res call({
 String borrowerName,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _lentDateToJson) DateTime? lentDate,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? expectedReturnDate,@JsonKey(includeIfNull: false) String? notes
});




}
/// @nodoc
class __$LendingRecordCreateCopyWithImpl<$Res>
    implements _$LendingRecordCreateCopyWith<$Res> {
  __$LendingRecordCreateCopyWithImpl(this._self, this._then);

  final _LendingRecordCreate _self;
  final $Res Function(_LendingRecordCreate) _then;

/// Create a copy of LendingRecordCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? borrowerName = null,Object? lentDate = freezed,Object? expectedReturnDate = freezed,Object? notes = freezed,}) {
  return _then(_LendingRecordCreate(
borrowerName: null == borrowerName ? _self.borrowerName : borrowerName // ignore: cast_nullable_to_non_nullable
as String,lentDate: freezed == lentDate ? _self.lentDate : lentDate // ignore: cast_nullable_to_non_nullable
as DateTime?,expectedReturnDate: freezed == expectedReturnDate ? _self.expectedReturnDate : expectedReturnDate // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$LendingReturnBody {

@JsonKey(includeIfNull: false) String? get notes;
/// Create a copy of LendingReturnBody
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LendingReturnBodyCopyWith<LendingReturnBody> get copyWith => _$LendingReturnBodyCopyWithImpl<LendingReturnBody>(this as LendingReturnBody, _$identity);

  /// Serializes this LendingReturnBody to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LendingReturnBody;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LendingReturnBody&&(identical(other.notes, _this.notes) || other.notes == _this.notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LendingReturnBody;
  return Object.hash(runtimeType,_this.notes);
}

@override
String toString() {
  final _this = this as LendingReturnBody;
  return 'LendingReturnBody(notes: ${_this.notes})';
}


}

/// @nodoc
abstract mixin class $LendingReturnBodyCopyWith<$Res>  {
  factory $LendingReturnBodyCopyWith(LendingReturnBody value, $Res Function(LendingReturnBody) _then) = _$LendingReturnBodyCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeIfNull: false) String? notes
});




}
/// @nodoc
class _$LendingReturnBodyCopyWithImpl<$Res>
    implements $LendingReturnBodyCopyWith<$Res> {
  _$LendingReturnBodyCopyWithImpl(this._self, this._then);

  final LendingReturnBody _self;
  final $Res Function(LendingReturnBody) _then;

/// Create a copy of LendingReturnBody
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notes = freezed,}) {
  return _then(LendingReturnBody(
notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LendingReturnBody].
extension LendingReturnBodyPatterns on LendingReturnBody {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LendingReturnBody value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LendingReturnBody() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LendingReturnBody value)  $default,){
final _that = this;
switch (_that) {
case _LendingReturnBody():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LendingReturnBody value)?  $default,){
final _that = this;
switch (_that) {
case _LendingReturnBody() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeIfNull: false)  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LendingReturnBody() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeIfNull: false)  String? notes)  $default,) {final _that = this;
switch (_that) {
case _LendingReturnBody():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeIfNull: false)  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _LendingReturnBody() when $default != null:
return $default(_that.notes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LendingReturnBody implements LendingReturnBody {
  const _LendingReturnBody({@JsonKey(includeIfNull: false) this.notes});
  factory _LendingReturnBody.fromJson(Map<String, dynamic> json) => _$LendingReturnBodyFromJson(json);

@override@JsonKey(includeIfNull: false) final  String? notes;

/// Create a copy of LendingReturnBody
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LendingReturnBodyCopyWith<_LendingReturnBody> get copyWith => __$LendingReturnBodyCopyWithImpl<_LendingReturnBody>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LendingReturnBodyToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LendingReturnBody&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,notes);
}

@override
String toString() {
    return 'LendingReturnBody(notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$LendingReturnBodyCopyWith<$Res> implements $LendingReturnBodyCopyWith<$Res> {
  factory _$LendingReturnBodyCopyWith(_LendingReturnBody value, $Res Function(_LendingReturnBody) _then) = __$LendingReturnBodyCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeIfNull: false) String? notes
});




}
/// @nodoc
class __$LendingReturnBodyCopyWithImpl<$Res>
    implements _$LendingReturnBodyCopyWith<$Res> {
  __$LendingReturnBodyCopyWithImpl(this._self, this._then);

  final _LendingReturnBody _self;
  final $Res Function(_LendingReturnBody) _then;

/// Create a copy of LendingReturnBody
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notes = freezed,}) {
  return _then(_LendingReturnBody(
notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ActivityLogEntry {

 String get id; String get itemId; String get eventType; String? get fieldName; String? get oldValue; String? get newValue; String? get userId;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;
/// Create a copy of ActivityLogEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActivityLogEntryCopyWith<ActivityLogEntry> get copyWith => _$ActivityLogEntryCopyWithImpl<ActivityLogEntry>(this as ActivityLogEntry, _$identity);

  /// Serializes this ActivityLogEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ActivityLogEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActivityLogEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.eventType, _this.eventType) || other.eventType == _this.eventType)&&(identical(other.fieldName, _this.fieldName) || other.fieldName == _this.fieldName)&&(identical(other.oldValue, _this.oldValue) || other.oldValue == _this.oldValue)&&(identical(other.newValue, _this.newValue) || other.newValue == _this.newValue)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ActivityLogEntry;
  return Object.hash(runtimeType,_this.id,_this.itemId,_this.eventType,_this.fieldName,_this.oldValue,_this.newValue,_this.userId,_this.createdAt);
}

@override
String toString() {
  final _this = this as ActivityLogEntry;
  return 'ActivityLogEntry(id: ${_this.id}, itemId: ${_this.itemId}, eventType: ${_this.eventType}, fieldName: ${_this.fieldName}, oldValue: ${_this.oldValue}, newValue: ${_this.newValue}, userId: ${_this.userId}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $ActivityLogEntryCopyWith<$Res>  {
  factory $ActivityLogEntryCopyWith(ActivityLogEntry value, $Res Function(ActivityLogEntry) _then) = _$ActivityLogEntryCopyWithImpl;
@useResult
$Res call({
 String id, String itemId, String eventType, String? fieldName, String? oldValue, String? newValue, String? userId,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt
});




}
/// @nodoc
class _$ActivityLogEntryCopyWithImpl<$Res>
    implements $ActivityLogEntryCopyWith<$Res> {
  _$ActivityLogEntryCopyWithImpl(this._self, this._then);

  final ActivityLogEntry _self;
  final $Res Function(ActivityLogEntry) _then;

/// Create a copy of ActivityLogEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? itemId = null,Object? eventType = null,Object? fieldName = freezed,Object? oldValue = freezed,Object? newValue = freezed,Object? userId = freezed,Object? createdAt = freezed,}) {
  return _then(ActivityLogEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,eventType: null == eventType ? _self.eventType : eventType // ignore: cast_nullable_to_non_nullable
as String,fieldName: freezed == fieldName ? _self.fieldName : fieldName // ignore: cast_nullable_to_non_nullable
as String?,oldValue: freezed == oldValue ? _self.oldValue : oldValue // ignore: cast_nullable_to_non_nullable
as String?,newValue: freezed == newValue ? _self.newValue : newValue // ignore: cast_nullable_to_non_nullable
as String?,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ActivityLogEntry].
extension ActivityLogEntryPatterns on ActivityLogEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActivityLogEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActivityLogEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActivityLogEntry value)  $default,){
final _that = this;
switch (_that) {
case _ActivityLogEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActivityLogEntry value)?  $default,){
final _that = this;
switch (_that) {
case _ActivityLogEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String itemId,  String eventType,  String? fieldName,  String? oldValue,  String? newValue,  String? userId, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActivityLogEntry() when $default != null:
return $default(_that.id,_that.itemId,_that.eventType,_that.fieldName,_that.oldValue,_that.newValue,_that.userId,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String itemId,  String eventType,  String? fieldName,  String? oldValue,  String? newValue,  String? userId, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _ActivityLogEntry():
return $default(_that.id,_that.itemId,_that.eventType,_that.fieldName,_that.oldValue,_that.newValue,_that.userId,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String itemId,  String eventType,  String? fieldName,  String? oldValue,  String? newValue,  String? userId, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _ActivityLogEntry() when $default != null:
return $default(_that.id,_that.itemId,_that.eventType,_that.fieldName,_that.oldValue,_that.newValue,_that.userId,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ActivityLogEntry implements ActivityLogEntry {
  const _ActivityLogEntry({required this.id, required this.itemId, required this.eventType, this.fieldName, this.oldValue, this.newValue, this.userId, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt});
  factory _ActivityLogEntry.fromJson(Map<String, dynamic> json) => _$ActivityLogEntryFromJson(json);

@override final  String id;
@override final  String itemId;
@override final  String eventType;
@override final  String? fieldName;
@override final  String? oldValue;
@override final  String? newValue;
@override final  String? userId;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;

/// Create a copy of ActivityLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActivityLogEntryCopyWith<_ActivityLogEntry> get copyWith => __$ActivityLogEntryCopyWithImpl<_ActivityLogEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ActivityLogEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActivityLogEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.eventType, eventType) || other.eventType == eventType)&&(identical(other.fieldName, fieldName) || other.fieldName == fieldName)&&(identical(other.oldValue, oldValue) || other.oldValue == oldValue)&&(identical(other.newValue, newValue) || other.newValue == newValue)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,itemId,eventType,fieldName,oldValue,newValue,userId,createdAt);
}

@override
String toString() {
    return 'ActivityLogEntry(id: $id, itemId: $itemId, eventType: $eventType, fieldName: $fieldName, oldValue: $oldValue, newValue: $newValue, userId: $userId, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$ActivityLogEntryCopyWith<$Res> implements $ActivityLogEntryCopyWith<$Res> {
  factory _$ActivityLogEntryCopyWith(_ActivityLogEntry value, $Res Function(_ActivityLogEntry) _then) = __$ActivityLogEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, String itemId, String eventType, String? fieldName, String? oldValue, String? newValue, String? userId,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt
});




}
/// @nodoc
class __$ActivityLogEntryCopyWithImpl<$Res>
    implements _$ActivityLogEntryCopyWith<$Res> {
  __$ActivityLogEntryCopyWithImpl(this._self, this._then);

  final _ActivityLogEntry _self;
  final $Res Function(_ActivityLogEntry) _then;

/// Create a copy of ActivityLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? itemId = null,Object? eventType = null,Object? fieldName = freezed,Object? oldValue = freezed,Object? newValue = freezed,Object? userId = freezed,Object? createdAt = freezed,}) {
  return _then(_ActivityLogEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,eventType: null == eventType ? _self.eventType : eventType // ignore: cast_nullable_to_non_nullable
as String,fieldName: freezed == fieldName ? _self.fieldName : fieldName // ignore: cast_nullable_to_non_nullable
as String?,oldValue: freezed == oldValue ? _self.oldValue : oldValue // ignore: cast_nullable_to_non_nullable
as String?,newValue: freezed == newValue ? _self.newValue : newValue // ignore: cast_nullable_to_non_nullable
as String?,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$ActivityLogPage {

 int get page; int get pageSize; int get total; List<ActivityLogEntry> get items;
/// Create a copy of ActivityLogPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActivityLogPageCopyWith<ActivityLogPage> get copyWith => _$ActivityLogPageCopyWithImpl<ActivityLogPage>(this as ActivityLogPage, _$identity);

  /// Serializes this ActivityLogPage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ActivityLogPage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActivityLogPage&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.pageSize, _this.pageSize) || other.pageSize == _this.pageSize)&&(identical(other.total, _this.total) || other.total == _this.total)&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ActivityLogPage;
  return Object.hash(runtimeType,_this.page,_this.pageSize,_this.total,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as ActivityLogPage;
  return 'ActivityLogPage(page: ${_this.page}, pageSize: ${_this.pageSize}, total: ${_this.total}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $ActivityLogPageCopyWith<$Res>  {
  factory $ActivityLogPageCopyWith(ActivityLogPage value, $Res Function(ActivityLogPage) _then) = _$ActivityLogPageCopyWithImpl;
@useResult
$Res call({
 int page, int pageSize, int total, List<ActivityLogEntry> items
});




}
/// @nodoc
class _$ActivityLogPageCopyWithImpl<$Res>
    implements $ActivityLogPageCopyWith<$Res> {
  _$ActivityLogPageCopyWithImpl(this._self, this._then);

  final ActivityLogPage _self;
  final $Res Function(ActivityLogPage) _then;

/// Create a copy of ActivityLogPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? page = null,Object? pageSize = null,Object? total = null,Object? items = null,}) {
  return _then(ActivityLogPage(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ActivityLogEntry>,
  ));
}

}


/// Adds pattern-matching-related methods to [ActivityLogPage].
extension ActivityLogPagePatterns on ActivityLogPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActivityLogPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActivityLogPage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActivityLogPage value)  $default,){
final _that = this;
switch (_that) {
case _ActivityLogPage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActivityLogPage value)?  $default,){
final _that = this;
switch (_that) {
case _ActivityLogPage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int page,  int pageSize,  int total,  List<ActivityLogEntry> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActivityLogPage() when $default != null:
return $default(_that.page,_that.pageSize,_that.total,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int page,  int pageSize,  int total,  List<ActivityLogEntry> items)  $default,) {final _that = this;
switch (_that) {
case _ActivityLogPage():
return $default(_that.page,_that.pageSize,_that.total,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int page,  int pageSize,  int total,  List<ActivityLogEntry> items)?  $default,) {final _that = this;
switch (_that) {
case _ActivityLogPage() when $default != null:
return $default(_that.page,_that.pageSize,_that.total,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ActivityLogPage implements ActivityLogPage {
  const _ActivityLogPage({this.page = 1, this.pageSize = 0, this.total = 0,  List<ActivityLogEntry> items = const <ActivityLogEntry>[]}): _items = items;
  factory _ActivityLogPage.fromJson(Map<String, dynamic> json) => _$ActivityLogPageFromJson(json);

@override@JsonKey() final  int page;
@override@JsonKey() final  int pageSize;
@override@JsonKey() final  int total;
 final  List<ActivityLogEntry> _items;
@override@JsonKey() List<ActivityLogEntry> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of ActivityLogPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActivityLogPageCopyWith<_ActivityLogPage> get copyWith => __$ActivityLogPageCopyWithImpl<_ActivityLogPage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ActivityLogPageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActivityLogPage&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,page,pageSize,total,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'ActivityLogPage(page: $page, pageSize: $pageSize, total: $total, items: $items)';
}


}

/// @nodoc
abstract mixin class _$ActivityLogPageCopyWith<$Res> implements $ActivityLogPageCopyWith<$Res> {
  factory _$ActivityLogPageCopyWith(_ActivityLogPage value, $Res Function(_ActivityLogPage) _then) = __$ActivityLogPageCopyWithImpl;
@override @useResult
$Res call({
 int page, int pageSize, int total, List<ActivityLogEntry> items
});




}
/// @nodoc
class __$ActivityLogPageCopyWithImpl<$Res>
    implements _$ActivityLogPageCopyWith<$Res> {
  __$ActivityLogPageCopyWithImpl(this._self, this._then);

  final _ActivityLogPage _self;
  final $Res Function(_ActivityLogPage) _then;

/// Create a copy of ActivityLogPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? page = null,Object? pageSize = null,Object? total = null,Object? items = null,}) {
  return _then(_ActivityLogPage(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ActivityLogEntry>,
  ));
}


}


/// @nodoc
mixin _$ConditionEntry {

 String get id;@JsonKey(readValue: _readConditionItemId) String? get itemId; String get condition; String? get notes; String? get userId; String? get userName;@JsonKey(readValue: _readConditionCreatedAt, fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(readValue: _readConditionUpdatedAt, fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt;
/// Create a copy of ConditionEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConditionEntryCopyWith<ConditionEntry> get copyWith => _$ConditionEntryCopyWithImpl<ConditionEntry>(this as ConditionEntry, _$identity);

  /// Serializes this ConditionEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ConditionEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConditionEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.condition, _this.condition) || other.condition == _this.condition)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.userName, _this.userName) || other.userName == _this.userName)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ConditionEntry;
  return Object.hash(runtimeType,_this.id,_this.itemId,_this.condition,_this.notes,_this.userId,_this.userName,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as ConditionEntry;
  return 'ConditionEntry(id: ${_this.id}, itemId: ${_this.itemId}, condition: ${_this.condition}, notes: ${_this.notes}, userId: ${_this.userId}, userName: ${_this.userName}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $ConditionEntryCopyWith<$Res>  {
  factory $ConditionEntryCopyWith(ConditionEntry value, $Res Function(ConditionEntry) _then) = _$ConditionEntryCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(readValue: _readConditionItemId) String? itemId, String condition, String? notes, String? userId, String? userName,@JsonKey(readValue: _readConditionCreatedAt, fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(readValue: _readConditionUpdatedAt, fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class _$ConditionEntryCopyWithImpl<$Res>
    implements $ConditionEntryCopyWith<$Res> {
  _$ConditionEntryCopyWithImpl(this._self, this._then);

  final ConditionEntry _self;
  final $Res Function(ConditionEntry) _then;

/// Create a copy of ConditionEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? itemId = freezed,Object? condition = null,Object? notes = freezed,Object? userId = freezed,Object? userName = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(ConditionEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,userName: freezed == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ConditionEntry].
extension ConditionEntryPatterns on ConditionEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConditionEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConditionEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConditionEntry value)  $default,){
final _that = this;
switch (_that) {
case _ConditionEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConditionEntry value)?  $default,){
final _that = this;
switch (_that) {
case _ConditionEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(readValue: _readConditionItemId)  String? itemId,  String condition,  String? notes,  String? userId,  String? userName, @JsonKey(readValue: _readConditionCreatedAt, fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(readValue: _readConditionUpdatedAt, fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConditionEntry() when $default != null:
return $default(_that.id,_that.itemId,_that.condition,_that.notes,_that.userId,_that.userName,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(readValue: _readConditionItemId)  String? itemId,  String condition,  String? notes,  String? userId,  String? userName, @JsonKey(readValue: _readConditionCreatedAt, fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(readValue: _readConditionUpdatedAt, fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _ConditionEntry():
return $default(_that.id,_that.itemId,_that.condition,_that.notes,_that.userId,_that.userName,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(readValue: _readConditionItemId)  String? itemId,  String condition,  String? notes,  String? userId,  String? userName, @JsonKey(readValue: _readConditionCreatedAt, fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(readValue: _readConditionUpdatedAt, fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _ConditionEntry() when $default != null:
return $default(_that.id,_that.itemId,_that.condition,_that.notes,_that.userId,_that.userName,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConditionEntry implements ConditionEntry {
  const _ConditionEntry({required this.id, @JsonKey(readValue: _readConditionItemId) this.itemId, required this.condition, this.notes, this.userId, this.userName, @JsonKey(readValue: _readConditionCreatedAt, fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(readValue: _readConditionUpdatedAt, fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt});
  factory _ConditionEntry.fromJson(Map<String, dynamic> json) => _$ConditionEntryFromJson(json);

@override final  String id;
@override@JsonKey(readValue: _readConditionItemId) final  String? itemId;
@override final  String condition;
@override final  String? notes;
@override final  String? userId;
@override final  String? userName;
@override@JsonKey(readValue: _readConditionCreatedAt, fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(readValue: _readConditionUpdatedAt, fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;

/// Create a copy of ConditionEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConditionEntryCopyWith<_ConditionEntry> get copyWith => __$ConditionEntryCopyWithImpl<_ConditionEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConditionEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConditionEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,itemId,condition,notes,userId,userName,createdAt,updatedAt);
}

@override
String toString() {
    return 'ConditionEntry(id: $id, itemId: $itemId, condition: $condition, notes: $notes, userId: $userId, userName: $userName, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$ConditionEntryCopyWith<$Res> implements $ConditionEntryCopyWith<$Res> {
  factory _$ConditionEntryCopyWith(_ConditionEntry value, $Res Function(_ConditionEntry) _then) = __$ConditionEntryCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(readValue: _readConditionItemId) String? itemId, String condition, String? notes, String? userId, String? userName,@JsonKey(readValue: _readConditionCreatedAt, fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(readValue: _readConditionUpdatedAt, fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class __$ConditionEntryCopyWithImpl<$Res>
    implements _$ConditionEntryCopyWith<$Res> {
  __$ConditionEntryCopyWithImpl(this._self, this._then);

  final _ConditionEntry _self;
  final $Res Function(_ConditionEntry) _then;

/// Create a copy of ConditionEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? itemId = freezed,Object? condition = null,Object? notes = freezed,Object? userId = freezed,Object? userName = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_ConditionEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,userName: freezed == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$MaintenanceEntryCreate {

 String get name;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? get scheduledDate;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? get completedDate;@JsonKey(fromJson: _numFromJson, toJson: _numToJsonAsString) num get cost;@JsonKey(includeIfNull: false) String? get description; int get recurringIntervalDays;
/// Create a copy of MaintenanceEntryCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MaintenanceEntryCreateCopyWith<MaintenanceEntryCreate> get copyWith => _$MaintenanceEntryCreateCopyWithImpl<MaintenanceEntryCreate>(this as MaintenanceEntryCreate, _$identity);

  /// Serializes this MaintenanceEntryCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MaintenanceEntryCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MaintenanceEntryCreate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.scheduledDate, _this.scheduledDate) || other.scheduledDate == _this.scheduledDate)&&(identical(other.completedDate, _this.completedDate) || other.completedDate == _this.completedDate)&&(identical(other.cost, _this.cost) || other.cost == _this.cost)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.recurringIntervalDays, _this.recurringIntervalDays) || other.recurringIntervalDays == _this.recurringIntervalDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MaintenanceEntryCreate;
  return Object.hash(runtimeType,_this.name,_this.scheduledDate,_this.completedDate,_this.cost,_this.description,_this.recurringIntervalDays);
}

@override
String toString() {
  final _this = this as MaintenanceEntryCreate;
  return 'MaintenanceEntryCreate(name: ${_this.name}, scheduledDate: ${_this.scheduledDate}, completedDate: ${_this.completedDate}, cost: ${_this.cost}, description: ${_this.description}, recurringIntervalDays: ${_this.recurringIntervalDays})';
}


}

/// @nodoc
abstract mixin class $MaintenanceEntryCreateCopyWith<$Res>  {
  factory $MaintenanceEntryCreateCopyWith(MaintenanceEntryCreate value, $Res Function(MaintenanceEntryCreate) _then) = _$MaintenanceEntryCreateCopyWithImpl;
@useResult
$Res call({
 String name,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? scheduledDate,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? completedDate,@JsonKey(fromJson: _numFromJson, toJson: _numToJsonAsString) num cost,@JsonKey(includeIfNull: false) String? description, int recurringIntervalDays
});




}
/// @nodoc
class _$MaintenanceEntryCreateCopyWithImpl<$Res>
    implements $MaintenanceEntryCreateCopyWith<$Res> {
  _$MaintenanceEntryCreateCopyWithImpl(this._self, this._then);

  final MaintenanceEntryCreate _self;
  final $Res Function(MaintenanceEntryCreate) _then;

/// Create a copy of MaintenanceEntryCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? scheduledDate = freezed,Object? completedDate = freezed,Object? cost = null,Object? description = freezed,Object? recurringIntervalDays = null,}) {
  return _then(MaintenanceEntryCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,scheduledDate: freezed == scheduledDate ? _self.scheduledDate : scheduledDate // ignore: cast_nullable_to_non_nullable
as DateTime?,completedDate: freezed == completedDate ? _self.completedDate : completedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as num,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,recurringIntervalDays: null == recurringIntervalDays ? _self.recurringIntervalDays : recurringIntervalDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MaintenanceEntryCreate].
extension MaintenanceEntryCreatePatterns on MaintenanceEntryCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MaintenanceEntryCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MaintenanceEntryCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MaintenanceEntryCreate value)  $default,){
final _that = this;
switch (_that) {
case _MaintenanceEntryCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MaintenanceEntryCreate value)?  $default,){
final _that = this;
switch (_that) {
case _MaintenanceEntryCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? scheduledDate, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? completedDate, @JsonKey(fromJson: _numFromJson, toJson: _numToJsonAsString)  num cost, @JsonKey(includeIfNull: false)  String? description,  int recurringIntervalDays)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MaintenanceEntryCreate() when $default != null:
return $default(_that.name,_that.scheduledDate,_that.completedDate,_that.cost,_that.description,_that.recurringIntervalDays);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? scheduledDate, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? completedDate, @JsonKey(fromJson: _numFromJson, toJson: _numToJsonAsString)  num cost, @JsonKey(includeIfNull: false)  String? description,  int recurringIntervalDays)  $default,) {final _that = this;
switch (_that) {
case _MaintenanceEntryCreate():
return $default(_that.name,_that.scheduledDate,_that.completedDate,_that.cost,_that.description,_that.recurringIntervalDays);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? scheduledDate, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? completedDate, @JsonKey(fromJson: _numFromJson, toJson: _numToJsonAsString)  num cost, @JsonKey(includeIfNull: false)  String? description,  int recurringIntervalDays)?  $default,) {final _that = this;
switch (_that) {
case _MaintenanceEntryCreate() when $default != null:
return $default(_that.name,_that.scheduledDate,_that.completedDate,_that.cost,_that.description,_that.recurringIntervalDays);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MaintenanceEntryCreate implements MaintenanceEntryCreate {
  const _MaintenanceEntryCreate({required this.name, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) this.scheduledDate, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) this.completedDate, @JsonKey(fromJson: _numFromJson, toJson: _numToJsonAsString) this.cost = 0, @JsonKey(includeIfNull: false) this.description, this.recurringIntervalDays = 0});
  factory _MaintenanceEntryCreate.fromJson(Map<String, dynamic> json) => _$MaintenanceEntryCreateFromJson(json);

@override final  String name;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) final  DateTime? scheduledDate;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) final  DateTime? completedDate;
@override@JsonKey(fromJson: _numFromJson, toJson: _numToJsonAsString) final  num cost;
@override@JsonKey(includeIfNull: false) final  String? description;
@override@JsonKey() final  int recurringIntervalDays;

/// Create a copy of MaintenanceEntryCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MaintenanceEntryCreateCopyWith<_MaintenanceEntryCreate> get copyWith => __$MaintenanceEntryCreateCopyWithImpl<_MaintenanceEntryCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MaintenanceEntryCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MaintenanceEntryCreate&&(identical(other.name, name) || other.name == name)&&(identical(other.scheduledDate, scheduledDate) || other.scheduledDate == scheduledDate)&&(identical(other.completedDate, completedDate) || other.completedDate == completedDate)&&(identical(other.cost, cost) || other.cost == cost)&&(identical(other.description, description) || other.description == description)&&(identical(other.recurringIntervalDays, recurringIntervalDays) || other.recurringIntervalDays == recurringIntervalDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,scheduledDate,completedDate,cost,description,recurringIntervalDays);
}

@override
String toString() {
    return 'MaintenanceEntryCreate(name: $name, scheduledDate: $scheduledDate, completedDate: $completedDate, cost: $cost, description: $description, recurringIntervalDays: $recurringIntervalDays)';
}


}

/// @nodoc
abstract mixin class _$MaintenanceEntryCreateCopyWith<$Res> implements $MaintenanceEntryCreateCopyWith<$Res> {
  factory _$MaintenanceEntryCreateCopyWith(_MaintenanceEntryCreate value, $Res Function(_MaintenanceEntryCreate) _then) = __$MaintenanceEntryCreateCopyWithImpl;
@override @useResult
$Res call({
 String name,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? scheduledDate,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? completedDate,@JsonKey(fromJson: _numFromJson, toJson: _numToJsonAsString) num cost,@JsonKey(includeIfNull: false) String? description, int recurringIntervalDays
});




}
/// @nodoc
class __$MaintenanceEntryCreateCopyWithImpl<$Res>
    implements _$MaintenanceEntryCreateCopyWith<$Res> {
  __$MaintenanceEntryCreateCopyWithImpl(this._self, this._then);

  final _MaintenanceEntryCreate _self;
  final $Res Function(_MaintenanceEntryCreate) _then;

/// Create a copy of MaintenanceEntryCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? scheduledDate = freezed,Object? completedDate = freezed,Object? cost = null,Object? description = freezed,Object? recurringIntervalDays = null,}) {
  return _then(_MaintenanceEntryCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,scheduledDate: freezed == scheduledDate ? _self.scheduledDate : scheduledDate // ignore: cast_nullable_to_non_nullable
as DateTime?,completedDate: freezed == completedDate ? _self.completedDate : completedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as num,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,recurringIntervalDays: null == recurringIntervalDays ? _self.recurringIntervalDays : recurringIntervalDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$MaintenanceEntryUpdate {

 String get name;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? get scheduledDate;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? get completedDate;@JsonKey(fromJson: _numFromJson, toJson: _numToJsonAsString) num get cost;@JsonKey(includeIfNull: false) String? get description; int get recurringIntervalDays;
/// Create a copy of MaintenanceEntryUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MaintenanceEntryUpdateCopyWith<MaintenanceEntryUpdate> get copyWith => _$MaintenanceEntryUpdateCopyWithImpl<MaintenanceEntryUpdate>(this as MaintenanceEntryUpdate, _$identity);

  /// Serializes this MaintenanceEntryUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MaintenanceEntryUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MaintenanceEntryUpdate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.scheduledDate, _this.scheduledDate) || other.scheduledDate == _this.scheduledDate)&&(identical(other.completedDate, _this.completedDate) || other.completedDate == _this.completedDate)&&(identical(other.cost, _this.cost) || other.cost == _this.cost)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.recurringIntervalDays, _this.recurringIntervalDays) || other.recurringIntervalDays == _this.recurringIntervalDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MaintenanceEntryUpdate;
  return Object.hash(runtimeType,_this.name,_this.scheduledDate,_this.completedDate,_this.cost,_this.description,_this.recurringIntervalDays);
}

@override
String toString() {
  final _this = this as MaintenanceEntryUpdate;
  return 'MaintenanceEntryUpdate(name: ${_this.name}, scheduledDate: ${_this.scheduledDate}, completedDate: ${_this.completedDate}, cost: ${_this.cost}, description: ${_this.description}, recurringIntervalDays: ${_this.recurringIntervalDays})';
}


}

/// @nodoc
abstract mixin class $MaintenanceEntryUpdateCopyWith<$Res>  {
  factory $MaintenanceEntryUpdateCopyWith(MaintenanceEntryUpdate value, $Res Function(MaintenanceEntryUpdate) _then) = _$MaintenanceEntryUpdateCopyWithImpl;
@useResult
$Res call({
 String name,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? scheduledDate,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? completedDate,@JsonKey(fromJson: _numFromJson, toJson: _numToJsonAsString) num cost,@JsonKey(includeIfNull: false) String? description, int recurringIntervalDays
});




}
/// @nodoc
class _$MaintenanceEntryUpdateCopyWithImpl<$Res>
    implements $MaintenanceEntryUpdateCopyWith<$Res> {
  _$MaintenanceEntryUpdateCopyWithImpl(this._self, this._then);

  final MaintenanceEntryUpdate _self;
  final $Res Function(MaintenanceEntryUpdate) _then;

/// Create a copy of MaintenanceEntryUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? scheduledDate = freezed,Object? completedDate = freezed,Object? cost = null,Object? description = freezed,Object? recurringIntervalDays = null,}) {
  return _then(MaintenanceEntryUpdate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,scheduledDate: freezed == scheduledDate ? _self.scheduledDate : scheduledDate // ignore: cast_nullable_to_non_nullable
as DateTime?,completedDate: freezed == completedDate ? _self.completedDate : completedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as num,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,recurringIntervalDays: null == recurringIntervalDays ? _self.recurringIntervalDays : recurringIntervalDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MaintenanceEntryUpdate].
extension MaintenanceEntryUpdatePatterns on MaintenanceEntryUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MaintenanceEntryUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MaintenanceEntryUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MaintenanceEntryUpdate value)  $default,){
final _that = this;
switch (_that) {
case _MaintenanceEntryUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MaintenanceEntryUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _MaintenanceEntryUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? scheduledDate, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? completedDate, @JsonKey(fromJson: _numFromJson, toJson: _numToJsonAsString)  num cost, @JsonKey(includeIfNull: false)  String? description,  int recurringIntervalDays)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MaintenanceEntryUpdate() when $default != null:
return $default(_that.name,_that.scheduledDate,_that.completedDate,_that.cost,_that.description,_that.recurringIntervalDays);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? scheduledDate, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? completedDate, @JsonKey(fromJson: _numFromJson, toJson: _numToJsonAsString)  num cost, @JsonKey(includeIfNull: false)  String? description,  int recurringIntervalDays)  $default,) {final _that = this;
switch (_that) {
case _MaintenanceEntryUpdate():
return $default(_that.name,_that.scheduledDate,_that.completedDate,_that.cost,_that.description,_that.recurringIntervalDays);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? scheduledDate, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false)  DateTime? completedDate, @JsonKey(fromJson: _numFromJson, toJson: _numToJsonAsString)  num cost, @JsonKey(includeIfNull: false)  String? description,  int recurringIntervalDays)?  $default,) {final _that = this;
switch (_that) {
case _MaintenanceEntryUpdate() when $default != null:
return $default(_that.name,_that.scheduledDate,_that.completedDate,_that.cost,_that.description,_that.recurringIntervalDays);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MaintenanceEntryUpdate implements MaintenanceEntryUpdate {
  const _MaintenanceEntryUpdate({required this.name, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) this.scheduledDate, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) this.completedDate, @JsonKey(fromJson: _numFromJson, toJson: _numToJsonAsString) this.cost = 0, @JsonKey(includeIfNull: false) this.description, this.recurringIntervalDays = 0});
  factory _MaintenanceEntryUpdate.fromJson(Map<String, dynamic> json) => _$MaintenanceEntryUpdateFromJson(json);

@override final  String name;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) final  DateTime? scheduledDate;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) final  DateTime? completedDate;
@override@JsonKey(fromJson: _numFromJson, toJson: _numToJsonAsString) final  num cost;
@override@JsonKey(includeIfNull: false) final  String? description;
@override@JsonKey() final  int recurringIntervalDays;

/// Create a copy of MaintenanceEntryUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MaintenanceEntryUpdateCopyWith<_MaintenanceEntryUpdate> get copyWith => __$MaintenanceEntryUpdateCopyWithImpl<_MaintenanceEntryUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MaintenanceEntryUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MaintenanceEntryUpdate&&(identical(other.name, name) || other.name == name)&&(identical(other.scheduledDate, scheduledDate) || other.scheduledDate == scheduledDate)&&(identical(other.completedDate, completedDate) || other.completedDate == completedDate)&&(identical(other.cost, cost) || other.cost == cost)&&(identical(other.description, description) || other.description == description)&&(identical(other.recurringIntervalDays, recurringIntervalDays) || other.recurringIntervalDays == recurringIntervalDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,scheduledDate,completedDate,cost,description,recurringIntervalDays);
}

@override
String toString() {
    return 'MaintenanceEntryUpdate(name: $name, scheduledDate: $scheduledDate, completedDate: $completedDate, cost: $cost, description: $description, recurringIntervalDays: $recurringIntervalDays)';
}


}

/// @nodoc
abstract mixin class _$MaintenanceEntryUpdateCopyWith<$Res> implements $MaintenanceEntryUpdateCopyWith<$Res> {
  factory _$MaintenanceEntryUpdateCopyWith(_MaintenanceEntryUpdate value, $Res Function(_MaintenanceEntryUpdate) _then) = __$MaintenanceEntryUpdateCopyWithImpl;
@override @useResult
$Res call({
 String name,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? scheduledDate,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull, includeIfNull: false) DateTime? completedDate,@JsonKey(fromJson: _numFromJson, toJson: _numToJsonAsString) num cost,@JsonKey(includeIfNull: false) String? description, int recurringIntervalDays
});




}
/// @nodoc
class __$MaintenanceEntryUpdateCopyWithImpl<$Res>
    implements _$MaintenanceEntryUpdateCopyWith<$Res> {
  __$MaintenanceEntryUpdateCopyWithImpl(this._self, this._then);

  final _MaintenanceEntryUpdate _self;
  final $Res Function(_MaintenanceEntryUpdate) _then;

/// Create a copy of MaintenanceEntryUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? scheduledDate = freezed,Object? completedDate = freezed,Object? cost = null,Object? description = freezed,Object? recurringIntervalDays = null,}) {
  return _then(_MaintenanceEntryUpdate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,scheduledDate: freezed == scheduledDate ? _self.scheduledDate : scheduledDate // ignore: cast_nullable_to_non_nullable
as DateTime?,completedDate: freezed == completedDate ? _self.completedDate : completedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as num,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,recurringIntervalDays: null == recurringIntervalDays ? _self.recurringIntervalDays : recurringIntervalDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ItemDuplicateRequest {

 bool get copyMaintenance; bool get copyAttachments; bool get copyCustomFields;@JsonKey(includeIfNull: false) String? get copyPrefix;@JsonKey(includeIfNull: false) String? get nameSuffix;/// Overrides the copied quantity (e.g. 1 to reset); null keeps it.
@JsonKey(includeIfNull: false) int? get quantity;
/// Create a copy of ItemDuplicateRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemDuplicateRequestCopyWith<ItemDuplicateRequest> get copyWith => _$ItemDuplicateRequestCopyWithImpl<ItemDuplicateRequest>(this as ItemDuplicateRequest, _$identity);

  /// Serializes this ItemDuplicateRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemDuplicateRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemDuplicateRequest&&(identical(other.copyMaintenance, _this.copyMaintenance) || other.copyMaintenance == _this.copyMaintenance)&&(identical(other.copyAttachments, _this.copyAttachments) || other.copyAttachments == _this.copyAttachments)&&(identical(other.copyCustomFields, _this.copyCustomFields) || other.copyCustomFields == _this.copyCustomFields)&&(identical(other.copyPrefix, _this.copyPrefix) || other.copyPrefix == _this.copyPrefix)&&(identical(other.nameSuffix, _this.nameSuffix) || other.nameSuffix == _this.nameSuffix)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemDuplicateRequest;
  return Object.hash(runtimeType,_this.copyMaintenance,_this.copyAttachments,_this.copyCustomFields,_this.copyPrefix,_this.nameSuffix,_this.quantity);
}

@override
String toString() {
  final _this = this as ItemDuplicateRequest;
  return 'ItemDuplicateRequest(copyMaintenance: ${_this.copyMaintenance}, copyAttachments: ${_this.copyAttachments}, copyCustomFields: ${_this.copyCustomFields}, copyPrefix: ${_this.copyPrefix}, nameSuffix: ${_this.nameSuffix}, quantity: ${_this.quantity})';
}


}

/// @nodoc
abstract mixin class $ItemDuplicateRequestCopyWith<$Res>  {
  factory $ItemDuplicateRequestCopyWith(ItemDuplicateRequest value, $Res Function(ItemDuplicateRequest) _then) = _$ItemDuplicateRequestCopyWithImpl;
@useResult
$Res call({
 bool copyMaintenance, bool copyAttachments, bool copyCustomFields,@JsonKey(includeIfNull: false) String? copyPrefix,@JsonKey(includeIfNull: false) String? nameSuffix,@JsonKey(includeIfNull: false) int? quantity
});




}
/// @nodoc
class _$ItemDuplicateRequestCopyWithImpl<$Res>
    implements $ItemDuplicateRequestCopyWith<$Res> {
  _$ItemDuplicateRequestCopyWithImpl(this._self, this._then);

  final ItemDuplicateRequest _self;
  final $Res Function(ItemDuplicateRequest) _then;

/// Create a copy of ItemDuplicateRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? copyMaintenance = null,Object? copyAttachments = null,Object? copyCustomFields = null,Object? copyPrefix = freezed,Object? nameSuffix = freezed,Object? quantity = freezed,}) {
  return _then(ItemDuplicateRequest(
copyMaintenance: null == copyMaintenance ? _self.copyMaintenance : copyMaintenance // ignore: cast_nullable_to_non_nullable
as bool,copyAttachments: null == copyAttachments ? _self.copyAttachments : copyAttachments // ignore: cast_nullable_to_non_nullable
as bool,copyCustomFields: null == copyCustomFields ? _self.copyCustomFields : copyCustomFields // ignore: cast_nullable_to_non_nullable
as bool,copyPrefix: freezed == copyPrefix ? _self.copyPrefix : copyPrefix // ignore: cast_nullable_to_non_nullable
as String?,nameSuffix: freezed == nameSuffix ? _self.nameSuffix : nameSuffix // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemDuplicateRequest].
extension ItemDuplicateRequestPatterns on ItemDuplicateRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemDuplicateRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemDuplicateRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemDuplicateRequest value)  $default,){
final _that = this;
switch (_that) {
case _ItemDuplicateRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemDuplicateRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ItemDuplicateRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool copyMaintenance,  bool copyAttachments,  bool copyCustomFields, @JsonKey(includeIfNull: false)  String? copyPrefix, @JsonKey(includeIfNull: false)  String? nameSuffix, @JsonKey(includeIfNull: false)  int? quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemDuplicateRequest() when $default != null:
return $default(_that.copyMaintenance,_that.copyAttachments,_that.copyCustomFields,_that.copyPrefix,_that.nameSuffix,_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool copyMaintenance,  bool copyAttachments,  bool copyCustomFields, @JsonKey(includeIfNull: false)  String? copyPrefix, @JsonKey(includeIfNull: false)  String? nameSuffix, @JsonKey(includeIfNull: false)  int? quantity)  $default,) {final _that = this;
switch (_that) {
case _ItemDuplicateRequest():
return $default(_that.copyMaintenance,_that.copyAttachments,_that.copyCustomFields,_that.copyPrefix,_that.nameSuffix,_that.quantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool copyMaintenance,  bool copyAttachments,  bool copyCustomFields, @JsonKey(includeIfNull: false)  String? copyPrefix, @JsonKey(includeIfNull: false)  String? nameSuffix, @JsonKey(includeIfNull: false)  int? quantity)?  $default,) {final _that = this;
switch (_that) {
case _ItemDuplicateRequest() when $default != null:
return $default(_that.copyMaintenance,_that.copyAttachments,_that.copyCustomFields,_that.copyPrefix,_that.nameSuffix,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemDuplicateRequest implements ItemDuplicateRequest {
  const _ItemDuplicateRequest({this.copyMaintenance = true, this.copyAttachments = true, this.copyCustomFields = true, @JsonKey(includeIfNull: false) this.copyPrefix, @JsonKey(includeIfNull: false) this.nameSuffix, @JsonKey(includeIfNull: false) this.quantity});
  factory _ItemDuplicateRequest.fromJson(Map<String, dynamic> json) => _$ItemDuplicateRequestFromJson(json);

@override@JsonKey() final  bool copyMaintenance;
@override@JsonKey() final  bool copyAttachments;
@override@JsonKey() final  bool copyCustomFields;
@override@JsonKey(includeIfNull: false) final  String? copyPrefix;
@override@JsonKey(includeIfNull: false) final  String? nameSuffix;
/// Overrides the copied quantity (e.g. 1 to reset); null keeps it.
@override@JsonKey(includeIfNull: false) final  int? quantity;

/// Create a copy of ItemDuplicateRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemDuplicateRequestCopyWith<_ItemDuplicateRequest> get copyWith => __$ItemDuplicateRequestCopyWithImpl<_ItemDuplicateRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemDuplicateRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemDuplicateRequest&&(identical(other.copyMaintenance, copyMaintenance) || other.copyMaintenance == copyMaintenance)&&(identical(other.copyAttachments, copyAttachments) || other.copyAttachments == copyAttachments)&&(identical(other.copyCustomFields, copyCustomFields) || other.copyCustomFields == copyCustomFields)&&(identical(other.copyPrefix, copyPrefix) || other.copyPrefix == copyPrefix)&&(identical(other.nameSuffix, nameSuffix) || other.nameSuffix == nameSuffix)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,copyMaintenance,copyAttachments,copyCustomFields,copyPrefix,nameSuffix,quantity);
}

@override
String toString() {
    return 'ItemDuplicateRequest(copyMaintenance: $copyMaintenance, copyAttachments: $copyAttachments, copyCustomFields: $copyCustomFields, copyPrefix: $copyPrefix, nameSuffix: $nameSuffix, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$ItemDuplicateRequestCopyWith<$Res> implements $ItemDuplicateRequestCopyWith<$Res> {
  factory _$ItemDuplicateRequestCopyWith(_ItemDuplicateRequest value, $Res Function(_ItemDuplicateRequest) _then) = __$ItemDuplicateRequestCopyWithImpl;
@override @useResult
$Res call({
 bool copyMaintenance, bool copyAttachments, bool copyCustomFields,@JsonKey(includeIfNull: false) String? copyPrefix,@JsonKey(includeIfNull: false) String? nameSuffix,@JsonKey(includeIfNull: false) int? quantity
});




}
/// @nodoc
class __$ItemDuplicateRequestCopyWithImpl<$Res>
    implements _$ItemDuplicateRequestCopyWith<$Res> {
  __$ItemDuplicateRequestCopyWithImpl(this._self, this._then);

  final _ItemDuplicateRequest _self;
  final $Res Function(_ItemDuplicateRequest) _then;

/// Create a copy of ItemDuplicateRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? copyMaintenance = null,Object? copyAttachments = null,Object? copyCustomFields = null,Object? copyPrefix = freezed,Object? nameSuffix = freezed,Object? quantity = freezed,}) {
  return _then(_ItemDuplicateRequest(
copyMaintenance: null == copyMaintenance ? _self.copyMaintenance : copyMaintenance // ignore: cast_nullable_to_non_nullable
as bool,copyAttachments: null == copyAttachments ? _self.copyAttachments : copyAttachments // ignore: cast_nullable_to_non_nullable
as bool,copyCustomFields: null == copyCustomFields ? _self.copyCustomFields : copyCustomFields // ignore: cast_nullable_to_non_nullable
as bool,copyPrefix: freezed == copyPrefix ? _self.copyPrefix : copyPrefix // ignore: cast_nullable_to_non_nullable
as String?,nameSuffix: freezed == nameSuffix ? _self.nameSuffix : nameSuffix // ignore: cast_nullable_to_non_nullable
as String?,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$ItemDuplicateMatch {

 String get id; String get name;
/// Create a copy of ItemDuplicateMatch
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemDuplicateMatchCopyWith<ItemDuplicateMatch> get copyWith => _$ItemDuplicateMatchCopyWithImpl<ItemDuplicateMatch>(this as ItemDuplicateMatch, _$identity);

  /// Serializes this ItemDuplicateMatch to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemDuplicateMatch;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemDuplicateMatch&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemDuplicateMatch;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as ItemDuplicateMatch;
  return 'ItemDuplicateMatch(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $ItemDuplicateMatchCopyWith<$Res>  {
  factory $ItemDuplicateMatchCopyWith(ItemDuplicateMatch value, $Res Function(ItemDuplicateMatch) _then) = _$ItemDuplicateMatchCopyWithImpl;
@useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class _$ItemDuplicateMatchCopyWithImpl<$Res>
    implements $ItemDuplicateMatchCopyWith<$Res> {
  _$ItemDuplicateMatchCopyWithImpl(this._self, this._then);

  final ItemDuplicateMatch _self;
  final $Res Function(ItemDuplicateMatch) _then;

/// Create a copy of ItemDuplicateMatch
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(ItemDuplicateMatch(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemDuplicateMatch].
extension ItemDuplicateMatchPatterns on ItemDuplicateMatch {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemDuplicateMatch value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemDuplicateMatch() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemDuplicateMatch value)  $default,){
final _that = this;
switch (_that) {
case _ItemDuplicateMatch():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemDuplicateMatch value)?  $default,){
final _that = this;
switch (_that) {
case _ItemDuplicateMatch() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemDuplicateMatch() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name)  $default,) {final _that = this;
switch (_that) {
case _ItemDuplicateMatch():
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _ItemDuplicateMatch() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemDuplicateMatch extends ItemDuplicateMatch {
  const _ItemDuplicateMatch({this.id = '', this.name = ''}): super._();
  factory _ItemDuplicateMatch.fromJson(Map<String, dynamic> json) => _$ItemDuplicateMatchFromJson(json);

@override@JsonKey() final  String id;
@override@JsonKey() final  String name;

/// Create a copy of ItemDuplicateMatch
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemDuplicateMatchCopyWith<_ItemDuplicateMatch> get copyWith => __$ItemDuplicateMatchCopyWithImpl<_ItemDuplicateMatch>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemDuplicateMatchToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemDuplicateMatch&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'ItemDuplicateMatch(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$ItemDuplicateMatchCopyWith<$Res> implements $ItemDuplicateMatchCopyWith<$Res> {
  factory _$ItemDuplicateMatchCopyWith(_ItemDuplicateMatch value, $Res Function(_ItemDuplicateMatch) _then) = __$ItemDuplicateMatchCopyWithImpl;
@override @useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class __$ItemDuplicateMatchCopyWithImpl<$Res>
    implements _$ItemDuplicateMatchCopyWith<$Res> {
  __$ItemDuplicateMatchCopyWithImpl(this._self, this._then);

  final _ItemDuplicateMatch _self;
  final $Res Function(_ItemDuplicateMatch) _then;

/// Create a copy of ItemDuplicateMatch
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_ItemDuplicateMatch(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$TemplateCreateRequest {

 String get itemId;
/// Create a copy of TemplateCreateRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TemplateCreateRequestCopyWith<TemplateCreateRequest> get copyWith => _$TemplateCreateRequestCopyWithImpl<TemplateCreateRequest>(this as TemplateCreateRequest, _$identity);

  /// Serializes this TemplateCreateRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TemplateCreateRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TemplateCreateRequest&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TemplateCreateRequest;
  return Object.hash(runtimeType,_this.itemId);
}

@override
String toString() {
  final _this = this as TemplateCreateRequest;
  return 'TemplateCreateRequest(itemId: ${_this.itemId})';
}


}

/// @nodoc
abstract mixin class $TemplateCreateRequestCopyWith<$Res>  {
  factory $TemplateCreateRequestCopyWith(TemplateCreateRequest value, $Res Function(TemplateCreateRequest) _then) = _$TemplateCreateRequestCopyWithImpl;
@useResult
$Res call({
 String itemId
});




}
/// @nodoc
class _$TemplateCreateRequestCopyWithImpl<$Res>
    implements $TemplateCreateRequestCopyWith<$Res> {
  _$TemplateCreateRequestCopyWithImpl(this._self, this._then);

  final TemplateCreateRequest _self;
  final $Res Function(TemplateCreateRequest) _then;

/// Create a copy of TemplateCreateRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,}) {
  return _then(TemplateCreateRequest(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TemplateCreateRequest].
extension TemplateCreateRequestPatterns on TemplateCreateRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TemplateCreateRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TemplateCreateRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TemplateCreateRequest value)  $default,){
final _that = this;
switch (_that) {
case _TemplateCreateRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TemplateCreateRequest value)?  $default,){
final _that = this;
switch (_that) {
case _TemplateCreateRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String itemId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TemplateCreateRequest() when $default != null:
return $default(_that.itemId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String itemId)  $default,) {final _that = this;
switch (_that) {
case _TemplateCreateRequest():
return $default(_that.itemId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String itemId)?  $default,) {final _that = this;
switch (_that) {
case _TemplateCreateRequest() when $default != null:
return $default(_that.itemId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TemplateCreateRequest implements TemplateCreateRequest {
  const _TemplateCreateRequest({required this.itemId});
  factory _TemplateCreateRequest.fromJson(Map<String, dynamic> json) => _$TemplateCreateRequestFromJson(json);

@override final  String itemId;

/// Create a copy of TemplateCreateRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TemplateCreateRequestCopyWith<_TemplateCreateRequest> get copyWith => __$TemplateCreateRequestCopyWithImpl<_TemplateCreateRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TemplateCreateRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TemplateCreateRequest&&(identical(other.itemId, itemId) || other.itemId == itemId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId);
}

@override
String toString() {
    return 'TemplateCreateRequest(itemId: $itemId)';
}


}

/// @nodoc
abstract mixin class _$TemplateCreateRequestCopyWith<$Res> implements $TemplateCreateRequestCopyWith<$Res> {
  factory _$TemplateCreateRequestCopyWith(_TemplateCreateRequest value, $Res Function(_TemplateCreateRequest) _then) = __$TemplateCreateRequestCopyWithImpl;
@override @useResult
$Res call({
 String itemId
});




}
/// @nodoc
class __$TemplateCreateRequestCopyWithImpl<$Res>
    implements _$TemplateCreateRequestCopyWith<$Res> {
  __$TemplateCreateRequestCopyWithImpl(this._self, this._then);

  final _TemplateCreateRequest _self;
  final $Res Function(_TemplateCreateRequest) _then;

/// Create a copy of TemplateCreateRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,}) {
  return _then(_TemplateCreateRequest(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ItemTemplateSummary {

 String get id; String get name; String? get description; DateTime get createdAt; DateTime get updatedAt;/// Live (not trashed) items created from this template (TPL7).
 int get usageCount;
/// Create a copy of ItemTemplateSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemTemplateSummaryCopyWith<ItemTemplateSummary> get copyWith => _$ItemTemplateSummaryCopyWithImpl<ItemTemplateSummary>(this as ItemTemplateSummary, _$identity);

  /// Serializes this ItemTemplateSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemTemplateSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemTemplateSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.usageCount, _this.usageCount) || other.usageCount == _this.usageCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemTemplateSummary;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.createdAt,_this.updatedAt,_this.usageCount);
}

@override
String toString() {
  final _this = this as ItemTemplateSummary;
  return 'ItemTemplateSummary(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, usageCount: ${_this.usageCount})';
}


}

/// @nodoc
abstract mixin class $ItemTemplateSummaryCopyWith<$Res>  {
  factory $ItemTemplateSummaryCopyWith(ItemTemplateSummary value, $Res Function(ItemTemplateSummary) _then) = _$ItemTemplateSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? description, DateTime createdAt, DateTime updatedAt, int usageCount
});




}
/// @nodoc
class _$ItemTemplateSummaryCopyWithImpl<$Res>
    implements $ItemTemplateSummaryCopyWith<$Res> {
  _$ItemTemplateSummaryCopyWithImpl(this._self, this._then);

  final ItemTemplateSummary _self;
  final $Res Function(ItemTemplateSummary) _then;

/// Create a copy of ItemTemplateSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? createdAt = null,Object? updatedAt = null,Object? usageCount = null,}) {
  return _then(ItemTemplateSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,usageCount: null == usageCount ? _self.usageCount : usageCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemTemplateSummary].
extension ItemTemplateSummaryPatterns on ItemTemplateSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemTemplateSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemTemplateSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemTemplateSummary value)  $default,){
final _that = this;
switch (_that) {
case _ItemTemplateSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemTemplateSummary value)?  $default,){
final _that = this;
switch (_that) {
case _ItemTemplateSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  DateTime createdAt,  DateTime updatedAt,  int usageCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemTemplateSummary() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.createdAt,_that.updatedAt,_that.usageCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  DateTime createdAt,  DateTime updatedAt,  int usageCount)  $default,) {final _that = this;
switch (_that) {
case _ItemTemplateSummary():
return $default(_that.id,_that.name,_that.description,_that.createdAt,_that.updatedAt,_that.usageCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? description,  DateTime createdAt,  DateTime updatedAt,  int usageCount)?  $default,) {final _that = this;
switch (_that) {
case _ItemTemplateSummary() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.createdAt,_that.updatedAt,_that.usageCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemTemplateSummary implements ItemTemplateSummary {
  const _ItemTemplateSummary({required this.id, required this.name, this.description, required this.createdAt, required this.updatedAt, this.usageCount = 0});
  factory _ItemTemplateSummary.fromJson(Map<String, dynamic> json) => _$ItemTemplateSummaryFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? description;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
/// Live (not trashed) items created from this template (TPL7).
@override@JsonKey() final  int usageCount;

/// Create a copy of ItemTemplateSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemTemplateSummaryCopyWith<_ItemTemplateSummary> get copyWith => __$ItemTemplateSummaryCopyWithImpl<_ItemTemplateSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemTemplateSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemTemplateSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.usageCount, usageCount) || other.usageCount == usageCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,createdAt,updatedAt,usageCount);
}

@override
String toString() {
    return 'ItemTemplateSummary(id: $id, name: $name, description: $description, createdAt: $createdAt, updatedAt: $updatedAt, usageCount: $usageCount)';
}


}

/// @nodoc
abstract mixin class _$ItemTemplateSummaryCopyWith<$Res> implements $ItemTemplateSummaryCopyWith<$Res> {
  factory _$ItemTemplateSummaryCopyWith(_ItemTemplateSummary value, $Res Function(_ItemTemplateSummary) _then) = __$ItemTemplateSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? description, DateTime createdAt, DateTime updatedAt, int usageCount
});




}
/// @nodoc
class __$ItemTemplateSummaryCopyWithImpl<$Res>
    implements _$ItemTemplateSummaryCopyWith<$Res> {
  __$ItemTemplateSummaryCopyWithImpl(this._self, this._then);

  final _ItemTemplateSummary _self;
  final $Res Function(_ItemTemplateSummary) _then;

/// Create a copy of ItemTemplateSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? createdAt = null,Object? updatedAt = null,Object? usageCount = null,}) {
  return _then(_ItemTemplateSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,usageCount: null == usageCount ? _self.usageCount : usageCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$TemplateRef {

 String get id; String get name;
/// Create a copy of TemplateRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TemplateRefCopyWith<TemplateRef> get copyWith => _$TemplateRefCopyWithImpl<TemplateRef>(this as TemplateRef, _$identity);

  /// Serializes this TemplateRef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TemplateRef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TemplateRef&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TemplateRef;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as TemplateRef;
  return 'TemplateRef(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $TemplateRefCopyWith<$Res>  {
  factory $TemplateRefCopyWith(TemplateRef value, $Res Function(TemplateRef) _then) = _$TemplateRefCopyWithImpl;
@useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class _$TemplateRefCopyWithImpl<$Res>
    implements $TemplateRefCopyWith<$Res> {
  _$TemplateRefCopyWithImpl(this._self, this._then);

  final TemplateRef _self;
  final $Res Function(TemplateRef) _then;

/// Create a copy of TemplateRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(TemplateRef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TemplateRef].
extension TemplateRefPatterns on TemplateRef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TemplateRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TemplateRef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TemplateRef value)  $default,){
final _that = this;
switch (_that) {
case _TemplateRef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TemplateRef value)?  $default,){
final _that = this;
switch (_that) {
case _TemplateRef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TemplateRef() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name)  $default,) {final _that = this;
switch (_that) {
case _TemplateRef():
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _TemplateRef() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TemplateRef implements TemplateRef {
  const _TemplateRef({required this.id, this.name = ''});
  factory _TemplateRef.fromJson(Map<String, dynamic> json) => _$TemplateRefFromJson(json);

@override final  String id;
@override@JsonKey() final  String name;

/// Create a copy of TemplateRef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TemplateRefCopyWith<_TemplateRef> get copyWith => __$TemplateRefCopyWithImpl<_TemplateRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TemplateRefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TemplateRef&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'TemplateRef(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$TemplateRefCopyWith<$Res> implements $TemplateRefCopyWith<$Res> {
  factory _$TemplateRefCopyWith(_TemplateRef value, $Res Function(_TemplateRef) _then) = __$TemplateRefCopyWithImpl;
@override @useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class __$TemplateRefCopyWithImpl<$Res>
    implements _$TemplateRefCopyWith<$Res> {
  __$TemplateRefCopyWithImpl(this._self, this._then);

  final _TemplateRef _self;
  final $Res Function(_TemplateRef) _then;

/// Create a copy of TemplateRef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_TemplateRef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$TemplateField {

@JsonKey(includeIfNull: false) String? get id; String get type; String get name; String get textValue;
/// Create a copy of TemplateField
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TemplateFieldCopyWith<TemplateField> get copyWith => _$TemplateFieldCopyWithImpl<TemplateField>(this as TemplateField, _$identity);

  /// Serializes this TemplateField to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TemplateField;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TemplateField&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.textValue, _this.textValue) || other.textValue == _this.textValue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TemplateField;
  return Object.hash(runtimeType,_this.id,_this.type,_this.name,_this.textValue);
}

@override
String toString() {
  final _this = this as TemplateField;
  return 'TemplateField(id: ${_this.id}, type: ${_this.type}, name: ${_this.name}, textValue: ${_this.textValue})';
}


}

/// @nodoc
abstract mixin class $TemplateFieldCopyWith<$Res>  {
  factory $TemplateFieldCopyWith(TemplateField value, $Res Function(TemplateField) _then) = _$TemplateFieldCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeIfNull: false) String? id, String type, String name, String textValue
});




}
/// @nodoc
class _$TemplateFieldCopyWithImpl<$Res>
    implements $TemplateFieldCopyWith<$Res> {
  _$TemplateFieldCopyWithImpl(this._self, this._then);

  final TemplateField _self;
  final $Res Function(TemplateField) _then;

/// Create a copy of TemplateField
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? type = null,Object? name = null,Object? textValue = null,}) {
  return _then(TemplateField(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,textValue: null == textValue ? _self.textValue : textValue // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TemplateField].
extension TemplateFieldPatterns on TemplateField {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TemplateField value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TemplateField() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TemplateField value)  $default,){
final _that = this;
switch (_that) {
case _TemplateField():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TemplateField value)?  $default,){
final _that = this;
switch (_that) {
case _TemplateField() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeIfNull: false)  String? id,  String type,  String name,  String textValue)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TemplateField() when $default != null:
return $default(_that.id,_that.type,_that.name,_that.textValue);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeIfNull: false)  String? id,  String type,  String name,  String textValue)  $default,) {final _that = this;
switch (_that) {
case _TemplateField():
return $default(_that.id,_that.type,_that.name,_that.textValue);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeIfNull: false)  String? id,  String type,  String name,  String textValue)?  $default,) {final _that = this;
switch (_that) {
case _TemplateField() when $default != null:
return $default(_that.id,_that.type,_that.name,_that.textValue);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TemplateField implements TemplateField {
  const _TemplateField({@JsonKey(includeIfNull: false) this.id, this.type = 'text', this.name = '', this.textValue = ''});
  factory _TemplateField.fromJson(Map<String, dynamic> json) => _$TemplateFieldFromJson(json);

@override@JsonKey(includeIfNull: false) final  String? id;
@override@JsonKey() final  String type;
@override@JsonKey() final  String name;
@override@JsonKey() final  String textValue;

/// Create a copy of TemplateField
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TemplateFieldCopyWith<_TemplateField> get copyWith => __$TemplateFieldCopyWithImpl<_TemplateField>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TemplateFieldToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TemplateField&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.name, name) || other.name == name)&&(identical(other.textValue, textValue) || other.textValue == textValue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,type,name,textValue);
}

@override
String toString() {
    return 'TemplateField(id: $id, type: $type, name: $name, textValue: $textValue)';
}


}

/// @nodoc
abstract mixin class _$TemplateFieldCopyWith<$Res> implements $TemplateFieldCopyWith<$Res> {
  factory _$TemplateFieldCopyWith(_TemplateField value, $Res Function(_TemplateField) _then) = __$TemplateFieldCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeIfNull: false) String? id, String type, String name, String textValue
});




}
/// @nodoc
class __$TemplateFieldCopyWithImpl<$Res>
    implements _$TemplateFieldCopyWith<$Res> {
  __$TemplateFieldCopyWithImpl(this._self, this._then);

  final _TemplateField _self;
  final $Res Function(_TemplateField) _then;

/// Create a copy of TemplateField
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? type = null,Object? name = null,Object? textValue = null,}) {
  return _then(_TemplateField(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,textValue: null == textValue ? _self.textValue : textValue // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ItemTemplateOut {

 String get id; String get name; String? get description; String get notes; DateTime get createdAt; DateTime get updatedAt; int get defaultQuantity; bool get defaultInsured; String get defaultName; String get defaultDescription; String get defaultManufacturer; String get defaultModelNumber; bool get defaultLifetimeWarranty; String get defaultWarrantyDetails; TemplateRef? get defaultLocation; List<TemplateRef> get defaultTags; bool get includeWarrantyFields; bool get includePurchaseFields; bool get includeSoldFields; List<TemplateField> get fields;/// Live (not trashed) items created from this template (TPL7).
 int get usageCount;/// Row version for optimistic concurrency (`If-Match`). Null from a
/// backend that predates versions.
 int? get version;
/// Create a copy of ItemTemplateOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemTemplateOutCopyWith<ItemTemplateOut> get copyWith => _$ItemTemplateOutCopyWithImpl<ItemTemplateOut>(this as ItemTemplateOut, _$identity);

  /// Serializes this ItemTemplateOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemTemplateOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemTemplateOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.defaultQuantity, _this.defaultQuantity) || other.defaultQuantity == _this.defaultQuantity)&&(identical(other.defaultInsured, _this.defaultInsured) || other.defaultInsured == _this.defaultInsured)&&(identical(other.defaultName, _this.defaultName) || other.defaultName == _this.defaultName)&&(identical(other.defaultDescription, _this.defaultDescription) || other.defaultDescription == _this.defaultDescription)&&(identical(other.defaultManufacturer, _this.defaultManufacturer) || other.defaultManufacturer == _this.defaultManufacturer)&&(identical(other.defaultModelNumber, _this.defaultModelNumber) || other.defaultModelNumber == _this.defaultModelNumber)&&(identical(other.defaultLifetimeWarranty, _this.defaultLifetimeWarranty) || other.defaultLifetimeWarranty == _this.defaultLifetimeWarranty)&&(identical(other.defaultWarrantyDetails, _this.defaultWarrantyDetails) || other.defaultWarrantyDetails == _this.defaultWarrantyDetails)&&(identical(other.defaultLocation, _this.defaultLocation) || other.defaultLocation == _this.defaultLocation)&&const DeepCollectionEquality().equals(other.defaultTags, _this.defaultTags)&&(identical(other.includeWarrantyFields, _this.includeWarrantyFields) || other.includeWarrantyFields == _this.includeWarrantyFields)&&(identical(other.includePurchaseFields, _this.includePurchaseFields) || other.includePurchaseFields == _this.includePurchaseFields)&&(identical(other.includeSoldFields, _this.includeSoldFields) || other.includeSoldFields == _this.includeSoldFields)&&const DeepCollectionEquality().equals(other.fields, _this.fields)&&(identical(other.usageCount, _this.usageCount) || other.usageCount == _this.usageCount)&&(identical(other.version, _this.version) || other.version == _this.version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemTemplateOut;
  return Object.hashAll([runtimeType,_this.id,_this.name,_this.description,_this.notes,_this.createdAt,_this.updatedAt,_this.defaultQuantity,_this.defaultInsured,_this.defaultName,_this.defaultDescription,_this.defaultManufacturer,_this.defaultModelNumber,_this.defaultLifetimeWarranty,_this.defaultWarrantyDetails,_this.defaultLocation,const DeepCollectionEquality().hash(_this.defaultTags),_this.includeWarrantyFields,_this.includePurchaseFields,_this.includeSoldFields,const DeepCollectionEquality().hash(_this.fields),_this.usageCount,_this.version]);
}

@override
String toString() {
  final _this = this as ItemTemplateOut;
  return 'ItemTemplateOut(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, notes: ${_this.notes}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, defaultQuantity: ${_this.defaultQuantity}, defaultInsured: ${_this.defaultInsured}, defaultName: ${_this.defaultName}, defaultDescription: ${_this.defaultDescription}, defaultManufacturer: ${_this.defaultManufacturer}, defaultModelNumber: ${_this.defaultModelNumber}, defaultLifetimeWarranty: ${_this.defaultLifetimeWarranty}, defaultWarrantyDetails: ${_this.defaultWarrantyDetails}, defaultLocation: ${_this.defaultLocation}, defaultTags: ${_this.defaultTags}, includeWarrantyFields: ${_this.includeWarrantyFields}, includePurchaseFields: ${_this.includePurchaseFields}, includeSoldFields: ${_this.includeSoldFields}, fields: ${_this.fields}, usageCount: ${_this.usageCount}, version: ${_this.version})';
}


}

/// @nodoc
abstract mixin class $ItemTemplateOutCopyWith<$Res>  {
  factory $ItemTemplateOutCopyWith(ItemTemplateOut value, $Res Function(ItemTemplateOut) _then) = _$ItemTemplateOutCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? description, String notes, DateTime createdAt, DateTime updatedAt, int defaultQuantity, bool defaultInsured, String defaultName, String defaultDescription, String defaultManufacturer, String defaultModelNumber, bool defaultLifetimeWarranty, String defaultWarrantyDetails, TemplateRef? defaultLocation, List<TemplateRef> defaultTags, bool includeWarrantyFields, bool includePurchaseFields, bool includeSoldFields, List<TemplateField> fields, int usageCount, int? version
});


$TemplateRefCopyWith<$Res>? get defaultLocation;

}
/// @nodoc
class _$ItemTemplateOutCopyWithImpl<$Res>
    implements $ItemTemplateOutCopyWith<$Res> {
  _$ItemTemplateOutCopyWithImpl(this._self, this._then);

  final ItemTemplateOut _self;
  final $Res Function(ItemTemplateOut) _then;

/// Create a copy of ItemTemplateOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? notes = null,Object? createdAt = null,Object? updatedAt = null,Object? defaultQuantity = null,Object? defaultInsured = null,Object? defaultName = null,Object? defaultDescription = null,Object? defaultManufacturer = null,Object? defaultModelNumber = null,Object? defaultLifetimeWarranty = null,Object? defaultWarrantyDetails = null,Object? defaultLocation = freezed,Object? defaultTags = null,Object? includeWarrantyFields = null,Object? includePurchaseFields = null,Object? includeSoldFields = null,Object? fields = null,Object? usageCount = null,Object? version = freezed,}) {
  return _then(ItemTemplateOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,defaultQuantity: null == defaultQuantity ? _self.defaultQuantity : defaultQuantity // ignore: cast_nullable_to_non_nullable
as int,defaultInsured: null == defaultInsured ? _self.defaultInsured : defaultInsured // ignore: cast_nullable_to_non_nullable
as bool,defaultName: null == defaultName ? _self.defaultName : defaultName // ignore: cast_nullable_to_non_nullable
as String,defaultDescription: null == defaultDescription ? _self.defaultDescription : defaultDescription // ignore: cast_nullable_to_non_nullable
as String,defaultManufacturer: null == defaultManufacturer ? _self.defaultManufacturer : defaultManufacturer // ignore: cast_nullable_to_non_nullable
as String,defaultModelNumber: null == defaultModelNumber ? _self.defaultModelNumber : defaultModelNumber // ignore: cast_nullable_to_non_nullable
as String,defaultLifetimeWarranty: null == defaultLifetimeWarranty ? _self.defaultLifetimeWarranty : defaultLifetimeWarranty // ignore: cast_nullable_to_non_nullable
as bool,defaultWarrantyDetails: null == defaultWarrantyDetails ? _self.defaultWarrantyDetails : defaultWarrantyDetails // ignore: cast_nullable_to_non_nullable
as String,defaultLocation: freezed == defaultLocation ? _self.defaultLocation : defaultLocation // ignore: cast_nullable_to_non_nullable
as TemplateRef?,defaultTags: null == defaultTags ? _self.defaultTags : defaultTags // ignore: cast_nullable_to_non_nullable
as List<TemplateRef>,includeWarrantyFields: null == includeWarrantyFields ? _self.includeWarrantyFields : includeWarrantyFields // ignore: cast_nullable_to_non_nullable
as bool,includePurchaseFields: null == includePurchaseFields ? _self.includePurchaseFields : includePurchaseFields // ignore: cast_nullable_to_non_nullable
as bool,includeSoldFields: null == includeSoldFields ? _self.includeSoldFields : includeSoldFields // ignore: cast_nullable_to_non_nullable
as bool,fields: null == fields ? _self.fields : fields // ignore: cast_nullable_to_non_nullable
as List<TemplateField>,usageCount: null == usageCount ? _self.usageCount : usageCount // ignore: cast_nullable_to_non_nullable
as int,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of ItemTemplateOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TemplateRefCopyWith<$Res>? get defaultLocation {
    if (_self.defaultLocation == null) {
    return null;
  }

  return $TemplateRefCopyWith<$Res>(_self.defaultLocation!, (value) {
    return _then(_self.copyWith(defaultLocation: value));
  });
}
}


/// Adds pattern-matching-related methods to [ItemTemplateOut].
extension ItemTemplateOutPatterns on ItemTemplateOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemTemplateOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemTemplateOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemTemplateOut value)  $default,){
final _that = this;
switch (_that) {
case _ItemTemplateOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemTemplateOut value)?  $default,){
final _that = this;
switch (_that) {
case _ItemTemplateOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  String notes,  DateTime createdAt,  DateTime updatedAt,  int defaultQuantity,  bool defaultInsured,  String defaultName,  String defaultDescription,  String defaultManufacturer,  String defaultModelNumber,  bool defaultLifetimeWarranty,  String defaultWarrantyDetails,  TemplateRef? defaultLocation,  List<TemplateRef> defaultTags,  bool includeWarrantyFields,  bool includePurchaseFields,  bool includeSoldFields,  List<TemplateField> fields,  int usageCount,  int? version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemTemplateOut() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.notes,_that.createdAt,_that.updatedAt,_that.defaultQuantity,_that.defaultInsured,_that.defaultName,_that.defaultDescription,_that.defaultManufacturer,_that.defaultModelNumber,_that.defaultLifetimeWarranty,_that.defaultWarrantyDetails,_that.defaultLocation,_that.defaultTags,_that.includeWarrantyFields,_that.includePurchaseFields,_that.includeSoldFields,_that.fields,_that.usageCount,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  String notes,  DateTime createdAt,  DateTime updatedAt,  int defaultQuantity,  bool defaultInsured,  String defaultName,  String defaultDescription,  String defaultManufacturer,  String defaultModelNumber,  bool defaultLifetimeWarranty,  String defaultWarrantyDetails,  TemplateRef? defaultLocation,  List<TemplateRef> defaultTags,  bool includeWarrantyFields,  bool includePurchaseFields,  bool includeSoldFields,  List<TemplateField> fields,  int usageCount,  int? version)  $default,) {final _that = this;
switch (_that) {
case _ItemTemplateOut():
return $default(_that.id,_that.name,_that.description,_that.notes,_that.createdAt,_that.updatedAt,_that.defaultQuantity,_that.defaultInsured,_that.defaultName,_that.defaultDescription,_that.defaultManufacturer,_that.defaultModelNumber,_that.defaultLifetimeWarranty,_that.defaultWarrantyDetails,_that.defaultLocation,_that.defaultTags,_that.includeWarrantyFields,_that.includePurchaseFields,_that.includeSoldFields,_that.fields,_that.usageCount,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? description,  String notes,  DateTime createdAt,  DateTime updatedAt,  int defaultQuantity,  bool defaultInsured,  String defaultName,  String defaultDescription,  String defaultManufacturer,  String defaultModelNumber,  bool defaultLifetimeWarranty,  String defaultWarrantyDetails,  TemplateRef? defaultLocation,  List<TemplateRef> defaultTags,  bool includeWarrantyFields,  bool includePurchaseFields,  bool includeSoldFields,  List<TemplateField> fields,  int usageCount,  int? version)?  $default,) {final _that = this;
switch (_that) {
case _ItemTemplateOut() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.notes,_that.createdAt,_that.updatedAt,_that.defaultQuantity,_that.defaultInsured,_that.defaultName,_that.defaultDescription,_that.defaultManufacturer,_that.defaultModelNumber,_that.defaultLifetimeWarranty,_that.defaultWarrantyDetails,_that.defaultLocation,_that.defaultTags,_that.includeWarrantyFields,_that.includePurchaseFields,_that.includeSoldFields,_that.fields,_that.usageCount,_that.version);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ItemTemplateOut implements ItemTemplateOut {
  const _ItemTemplateOut({required this.id, required this.name, this.description, this.notes = '', required this.createdAt, required this.updatedAt, this.defaultQuantity = 1, this.defaultInsured = false, this.defaultName = '', this.defaultDescription = '', this.defaultManufacturer = '', this.defaultModelNumber = '', this.defaultLifetimeWarranty = false, this.defaultWarrantyDetails = '', this.defaultLocation,  List<TemplateRef> defaultTags = const <TemplateRef>[], this.includeWarrantyFields = false, this.includePurchaseFields = false, this.includeSoldFields = false,  List<TemplateField> fields = const <TemplateField>[], this.usageCount = 0, this.version}): _defaultTags = defaultTags,_fields = fields;
  factory _ItemTemplateOut.fromJson(Map<String, dynamic> json) => _$ItemTemplateOutFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? description;
@override@JsonKey() final  String notes;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override@JsonKey() final  int defaultQuantity;
@override@JsonKey() final  bool defaultInsured;
@override@JsonKey() final  String defaultName;
@override@JsonKey() final  String defaultDescription;
@override@JsonKey() final  String defaultManufacturer;
@override@JsonKey() final  String defaultModelNumber;
@override@JsonKey() final  bool defaultLifetimeWarranty;
@override@JsonKey() final  String defaultWarrantyDetails;
@override final  TemplateRef? defaultLocation;
 final  List<TemplateRef> _defaultTags;
@override@JsonKey() List<TemplateRef> get defaultTags {
  if (_defaultTags is EqualUnmodifiableListView) return _defaultTags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_defaultTags);
}

@override@JsonKey() final  bool includeWarrantyFields;
@override@JsonKey() final  bool includePurchaseFields;
@override@JsonKey() final  bool includeSoldFields;
 final  List<TemplateField> _fields;
@override@JsonKey() List<TemplateField> get fields {
  if (_fields is EqualUnmodifiableListView) return _fields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_fields);
}

/// Live (not trashed) items created from this template (TPL7).
@override@JsonKey() final  int usageCount;
/// Row version for optimistic concurrency (`If-Match`). Null from a
/// backend that predates versions.
@override final  int? version;

/// Create a copy of ItemTemplateOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemTemplateOutCopyWith<_ItemTemplateOut> get copyWith => __$ItemTemplateOutCopyWithImpl<_ItemTemplateOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemTemplateOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemTemplateOut&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.defaultQuantity, defaultQuantity) || other.defaultQuantity == defaultQuantity)&&(identical(other.defaultInsured, defaultInsured) || other.defaultInsured == defaultInsured)&&(identical(other.defaultName, defaultName) || other.defaultName == defaultName)&&(identical(other.defaultDescription, defaultDescription) || other.defaultDescription == defaultDescription)&&(identical(other.defaultManufacturer, defaultManufacturer) || other.defaultManufacturer == defaultManufacturer)&&(identical(other.defaultModelNumber, defaultModelNumber) || other.defaultModelNumber == defaultModelNumber)&&(identical(other.defaultLifetimeWarranty, defaultLifetimeWarranty) || other.defaultLifetimeWarranty == defaultLifetimeWarranty)&&(identical(other.defaultWarrantyDetails, defaultWarrantyDetails) || other.defaultWarrantyDetails == defaultWarrantyDetails)&&(identical(other.defaultLocation, defaultLocation) || other.defaultLocation == defaultLocation)&&const DeepCollectionEquality().equals(other.defaultTags, _defaultTags)&&(identical(other.includeWarrantyFields, includeWarrantyFields) || other.includeWarrantyFields == includeWarrantyFields)&&(identical(other.includePurchaseFields, includePurchaseFields) || other.includePurchaseFields == includePurchaseFields)&&(identical(other.includeSoldFields, includeSoldFields) || other.includeSoldFields == includeSoldFields)&&const DeepCollectionEquality().equals(other.fields, _fields)&&(identical(other.usageCount, usageCount) || other.usageCount == usageCount)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,name,description,notes,createdAt,updatedAt,defaultQuantity,defaultInsured,defaultName,defaultDescription,defaultManufacturer,defaultModelNumber,defaultLifetimeWarranty,defaultWarrantyDetails,defaultLocation,const DeepCollectionEquality().hash(_defaultTags),includeWarrantyFields,includePurchaseFields,includeSoldFields,const DeepCollectionEquality().hash(_fields),usageCount,version]);
}

@override
String toString() {
    return 'ItemTemplateOut(id: $id, name: $name, description: $description, notes: $notes, createdAt: $createdAt, updatedAt: $updatedAt, defaultQuantity: $defaultQuantity, defaultInsured: $defaultInsured, defaultName: $defaultName, defaultDescription: $defaultDescription, defaultManufacturer: $defaultManufacturer, defaultModelNumber: $defaultModelNumber, defaultLifetimeWarranty: $defaultLifetimeWarranty, defaultWarrantyDetails: $defaultWarrantyDetails, defaultLocation: $defaultLocation, defaultTags: $defaultTags, includeWarrantyFields: $includeWarrantyFields, includePurchaseFields: $includePurchaseFields, includeSoldFields: $includeSoldFields, fields: $fields, usageCount: $usageCount, version: $version)';
}


}

/// @nodoc
abstract mixin class _$ItemTemplateOutCopyWith<$Res> implements $ItemTemplateOutCopyWith<$Res> {
  factory _$ItemTemplateOutCopyWith(_ItemTemplateOut value, $Res Function(_ItemTemplateOut) _then) = __$ItemTemplateOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? description, String notes, DateTime createdAt, DateTime updatedAt, int defaultQuantity, bool defaultInsured, String defaultName, String defaultDescription, String defaultManufacturer, String defaultModelNumber, bool defaultLifetimeWarranty, String defaultWarrantyDetails, TemplateRef? defaultLocation, List<TemplateRef> defaultTags, bool includeWarrantyFields, bool includePurchaseFields, bool includeSoldFields, List<TemplateField> fields, int usageCount, int? version
});


@override $TemplateRefCopyWith<$Res>? get defaultLocation;

}
/// @nodoc
class __$ItemTemplateOutCopyWithImpl<$Res>
    implements _$ItemTemplateOutCopyWith<$Res> {
  __$ItemTemplateOutCopyWithImpl(this._self, this._then);

  final _ItemTemplateOut _self;
  final $Res Function(_ItemTemplateOut) _then;

/// Create a copy of ItemTemplateOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? notes = null,Object? createdAt = null,Object? updatedAt = null,Object? defaultQuantity = null,Object? defaultInsured = null,Object? defaultName = null,Object? defaultDescription = null,Object? defaultManufacturer = null,Object? defaultModelNumber = null,Object? defaultLifetimeWarranty = null,Object? defaultWarrantyDetails = null,Object? defaultLocation = freezed,Object? defaultTags = null,Object? includeWarrantyFields = null,Object? includePurchaseFields = null,Object? includeSoldFields = null,Object? fields = null,Object? usageCount = null,Object? version = freezed,}) {
  return _then(_ItemTemplateOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,defaultQuantity: null == defaultQuantity ? _self.defaultQuantity : defaultQuantity // ignore: cast_nullable_to_non_nullable
as int,defaultInsured: null == defaultInsured ? _self.defaultInsured : defaultInsured // ignore: cast_nullable_to_non_nullable
as bool,defaultName: null == defaultName ? _self.defaultName : defaultName // ignore: cast_nullable_to_non_nullable
as String,defaultDescription: null == defaultDescription ? _self.defaultDescription : defaultDescription // ignore: cast_nullable_to_non_nullable
as String,defaultManufacturer: null == defaultManufacturer ? _self.defaultManufacturer : defaultManufacturer // ignore: cast_nullable_to_non_nullable
as String,defaultModelNumber: null == defaultModelNumber ? _self.defaultModelNumber : defaultModelNumber // ignore: cast_nullable_to_non_nullable
as String,defaultLifetimeWarranty: null == defaultLifetimeWarranty ? _self.defaultLifetimeWarranty : defaultLifetimeWarranty // ignore: cast_nullable_to_non_nullable
as bool,defaultWarrantyDetails: null == defaultWarrantyDetails ? _self.defaultWarrantyDetails : defaultWarrantyDetails // ignore: cast_nullable_to_non_nullable
as String,defaultLocation: freezed == defaultLocation ? _self.defaultLocation : defaultLocation // ignore: cast_nullable_to_non_nullable
as TemplateRef?,defaultTags: null == defaultTags ? _self._defaultTags : defaultTags // ignore: cast_nullable_to_non_nullable
as List<TemplateRef>,includeWarrantyFields: null == includeWarrantyFields ? _self.includeWarrantyFields : includeWarrantyFields // ignore: cast_nullable_to_non_nullable
as bool,includePurchaseFields: null == includePurchaseFields ? _self.includePurchaseFields : includePurchaseFields // ignore: cast_nullable_to_non_nullable
as bool,includeSoldFields: null == includeSoldFields ? _self.includeSoldFields : includeSoldFields // ignore: cast_nullable_to_non_nullable
as bool,fields: null == fields ? _self._fields : fields // ignore: cast_nullable_to_non_nullable
as List<TemplateField>,usageCount: null == usageCount ? _self.usageCount : usageCount // ignore: cast_nullable_to_non_nullable
as int,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of ItemTemplateOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TemplateRefCopyWith<$Res>? get defaultLocation {
    if (_self.defaultLocation == null) {
    return null;
  }

  return $TemplateRefCopyWith<$Res>(_self.defaultLocation!, (value) {
    return _then(_self.copyWith(defaultLocation: value));
  });
}
}


/// @nodoc
mixin _$TemplatesPage {

 List<ItemTemplateSummary> get items; int get total; int get page; int get pageSize;
/// Create a copy of TemplatesPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TemplatesPageCopyWith<TemplatesPage> get copyWith => _$TemplatesPageCopyWithImpl<TemplatesPage>(this as TemplatesPage, _$identity);

  /// Serializes this TemplatesPage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TemplatesPage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TemplatesPage&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.pageSize, _this.pageSize) || other.pageSize == _this.pageSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TemplatesPage;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.total,_this.page,_this.pageSize);
}

@override
String toString() {
  final _this = this as TemplatesPage;
  return 'TemplatesPage(items: ${_this.items}, total: ${_this.total}, page: ${_this.page}, pageSize: ${_this.pageSize})';
}


}

/// @nodoc
abstract mixin class $TemplatesPageCopyWith<$Res>  {
  factory $TemplatesPageCopyWith(TemplatesPage value, $Res Function(TemplatesPage) _then) = _$TemplatesPageCopyWithImpl;
@useResult
$Res call({
 List<ItemTemplateSummary> items, int total, int page, int pageSize
});




}
/// @nodoc
class _$TemplatesPageCopyWithImpl<$Res>
    implements $TemplatesPageCopyWith<$Res> {
  _$TemplatesPageCopyWithImpl(this._self, this._then);

  final TemplatesPage _self;
  final $Res Function(TemplatesPage) _then;

/// Create a copy of TemplatesPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? total = null,Object? page = null,Object? pageSize = null,}) {
  return _then(TemplatesPage(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ItemTemplateSummary>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TemplatesPage].
extension TemplatesPagePatterns on TemplatesPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TemplatesPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TemplatesPage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TemplatesPage value)  $default,){
final _that = this;
switch (_that) {
case _TemplatesPage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TemplatesPage value)?  $default,){
final _that = this;
switch (_that) {
case _TemplatesPage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ItemTemplateSummary> items,  int total,  int page,  int pageSize)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TemplatesPage() when $default != null:
return $default(_that.items,_that.total,_that.page,_that.pageSize);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ItemTemplateSummary> items,  int total,  int page,  int pageSize)  $default,) {final _that = this;
switch (_that) {
case _TemplatesPage():
return $default(_that.items,_that.total,_that.page,_that.pageSize);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ItemTemplateSummary> items,  int total,  int page,  int pageSize)?  $default,) {final _that = this;
switch (_that) {
case _TemplatesPage() when $default != null:
return $default(_that.items,_that.total,_that.page,_that.pageSize);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TemplatesPage implements TemplatesPage {
  const _TemplatesPage({ List<ItemTemplateSummary> items = const <ItemTemplateSummary>[], this.total = 0, this.page = 1, this.pageSize = 25}): _items = items;
  factory _TemplatesPage.fromJson(Map<String, dynamic> json) => _$TemplatesPageFromJson(json);

 final  List<ItemTemplateSummary> _items;
@override@JsonKey() List<ItemTemplateSummary> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  int total;
@override@JsonKey() final  int page;
@override@JsonKey() final  int pageSize;

/// Create a copy of TemplatesPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TemplatesPageCopyWith<_TemplatesPage> get copyWith => __$TemplatesPageCopyWithImpl<_TemplatesPage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TemplatesPageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TemplatesPage&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),total,page,pageSize);
}

@override
String toString() {
    return 'TemplatesPage(items: $items, total: $total, page: $page, pageSize: $pageSize)';
}


}

/// @nodoc
abstract mixin class _$TemplatesPageCopyWith<$Res> implements $TemplatesPageCopyWith<$Res> {
  factory _$TemplatesPageCopyWith(_TemplatesPage value, $Res Function(_TemplatesPage) _then) = __$TemplatesPageCopyWithImpl;
@override @useResult
$Res call({
 List<ItemTemplateSummary> items, int total, int page, int pageSize
});




}
/// @nodoc
class __$TemplatesPageCopyWithImpl<$Res>
    implements _$TemplatesPageCopyWith<$Res> {
  __$TemplatesPageCopyWithImpl(this._self, this._then);

  final _TemplatesPage _self;
  final $Res Function(_TemplatesPage) _then;

/// Create a copy of TemplatesPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? total = null,Object? page = null,Object? pageSize = null,}) {
  return _then(_TemplatesPage(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ItemTemplateSummary>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$TemplateCreateBody {

 String get name; String get description; String get notes; int get defaultQuantity; bool get defaultInsured; String get defaultName; String get defaultDescription; String get defaultManufacturer; String get defaultModelNumber; bool get defaultLifetimeWarranty; String get defaultWarrantyDetails;@JsonKey(includeIfNull: false) String? get defaultLocationId; List<String> get defaultTagIds; bool get includeWarrantyFields; bool get includePurchaseFields; bool get includeSoldFields; List<TemplateField> get fields;
/// Create a copy of TemplateCreateBody
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TemplateCreateBodyCopyWith<TemplateCreateBody> get copyWith => _$TemplateCreateBodyCopyWithImpl<TemplateCreateBody>(this as TemplateCreateBody, _$identity);

  /// Serializes this TemplateCreateBody to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TemplateCreateBody;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TemplateCreateBody&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.defaultQuantity, _this.defaultQuantity) || other.defaultQuantity == _this.defaultQuantity)&&(identical(other.defaultInsured, _this.defaultInsured) || other.defaultInsured == _this.defaultInsured)&&(identical(other.defaultName, _this.defaultName) || other.defaultName == _this.defaultName)&&(identical(other.defaultDescription, _this.defaultDescription) || other.defaultDescription == _this.defaultDescription)&&(identical(other.defaultManufacturer, _this.defaultManufacturer) || other.defaultManufacturer == _this.defaultManufacturer)&&(identical(other.defaultModelNumber, _this.defaultModelNumber) || other.defaultModelNumber == _this.defaultModelNumber)&&(identical(other.defaultLifetimeWarranty, _this.defaultLifetimeWarranty) || other.defaultLifetimeWarranty == _this.defaultLifetimeWarranty)&&(identical(other.defaultWarrantyDetails, _this.defaultWarrantyDetails) || other.defaultWarrantyDetails == _this.defaultWarrantyDetails)&&(identical(other.defaultLocationId, _this.defaultLocationId) || other.defaultLocationId == _this.defaultLocationId)&&const DeepCollectionEquality().equals(other.defaultTagIds, _this.defaultTagIds)&&(identical(other.includeWarrantyFields, _this.includeWarrantyFields) || other.includeWarrantyFields == _this.includeWarrantyFields)&&(identical(other.includePurchaseFields, _this.includePurchaseFields) || other.includePurchaseFields == _this.includePurchaseFields)&&(identical(other.includeSoldFields, _this.includeSoldFields) || other.includeSoldFields == _this.includeSoldFields)&&const DeepCollectionEquality().equals(other.fields, _this.fields));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TemplateCreateBody;
  return Object.hash(runtimeType,_this.name,_this.description,_this.notes,_this.defaultQuantity,_this.defaultInsured,_this.defaultName,_this.defaultDescription,_this.defaultManufacturer,_this.defaultModelNumber,_this.defaultLifetimeWarranty,_this.defaultWarrantyDetails,_this.defaultLocationId,const DeepCollectionEquality().hash(_this.defaultTagIds),_this.includeWarrantyFields,_this.includePurchaseFields,_this.includeSoldFields,const DeepCollectionEquality().hash(_this.fields));
}

@override
String toString() {
  final _this = this as TemplateCreateBody;
  return 'TemplateCreateBody(name: ${_this.name}, description: ${_this.description}, notes: ${_this.notes}, defaultQuantity: ${_this.defaultQuantity}, defaultInsured: ${_this.defaultInsured}, defaultName: ${_this.defaultName}, defaultDescription: ${_this.defaultDescription}, defaultManufacturer: ${_this.defaultManufacturer}, defaultModelNumber: ${_this.defaultModelNumber}, defaultLifetimeWarranty: ${_this.defaultLifetimeWarranty}, defaultWarrantyDetails: ${_this.defaultWarrantyDetails}, defaultLocationId: ${_this.defaultLocationId}, defaultTagIds: ${_this.defaultTagIds}, includeWarrantyFields: ${_this.includeWarrantyFields}, includePurchaseFields: ${_this.includePurchaseFields}, includeSoldFields: ${_this.includeSoldFields}, fields: ${_this.fields})';
}


}

/// @nodoc
abstract mixin class $TemplateCreateBodyCopyWith<$Res>  {
  factory $TemplateCreateBodyCopyWith(TemplateCreateBody value, $Res Function(TemplateCreateBody) _then) = _$TemplateCreateBodyCopyWithImpl;
@useResult
$Res call({
 String name, String description, String notes, int defaultQuantity, bool defaultInsured, String defaultName, String defaultDescription, String defaultManufacturer, String defaultModelNumber, bool defaultLifetimeWarranty, String defaultWarrantyDetails,@JsonKey(includeIfNull: false) String? defaultLocationId, List<String> defaultTagIds, bool includeWarrantyFields, bool includePurchaseFields, bool includeSoldFields, List<TemplateField> fields
});




}
/// @nodoc
class _$TemplateCreateBodyCopyWithImpl<$Res>
    implements $TemplateCreateBodyCopyWith<$Res> {
  _$TemplateCreateBodyCopyWithImpl(this._self, this._then);

  final TemplateCreateBody _self;
  final $Res Function(TemplateCreateBody) _then;

/// Create a copy of TemplateCreateBody
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = null,Object? notes = null,Object? defaultQuantity = null,Object? defaultInsured = null,Object? defaultName = null,Object? defaultDescription = null,Object? defaultManufacturer = null,Object? defaultModelNumber = null,Object? defaultLifetimeWarranty = null,Object? defaultWarrantyDetails = null,Object? defaultLocationId = freezed,Object? defaultTagIds = null,Object? includeWarrantyFields = null,Object? includePurchaseFields = null,Object? includeSoldFields = null,Object? fields = null,}) {
  return _then(TemplateCreateBody(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,defaultQuantity: null == defaultQuantity ? _self.defaultQuantity : defaultQuantity // ignore: cast_nullable_to_non_nullable
as int,defaultInsured: null == defaultInsured ? _self.defaultInsured : defaultInsured // ignore: cast_nullable_to_non_nullable
as bool,defaultName: null == defaultName ? _self.defaultName : defaultName // ignore: cast_nullable_to_non_nullable
as String,defaultDescription: null == defaultDescription ? _self.defaultDescription : defaultDescription // ignore: cast_nullable_to_non_nullable
as String,defaultManufacturer: null == defaultManufacturer ? _self.defaultManufacturer : defaultManufacturer // ignore: cast_nullable_to_non_nullable
as String,defaultModelNumber: null == defaultModelNumber ? _self.defaultModelNumber : defaultModelNumber // ignore: cast_nullable_to_non_nullable
as String,defaultLifetimeWarranty: null == defaultLifetimeWarranty ? _self.defaultLifetimeWarranty : defaultLifetimeWarranty // ignore: cast_nullable_to_non_nullable
as bool,defaultWarrantyDetails: null == defaultWarrantyDetails ? _self.defaultWarrantyDetails : defaultWarrantyDetails // ignore: cast_nullable_to_non_nullable
as String,defaultLocationId: freezed == defaultLocationId ? _self.defaultLocationId : defaultLocationId // ignore: cast_nullable_to_non_nullable
as String?,defaultTagIds: null == defaultTagIds ? _self.defaultTagIds : defaultTagIds // ignore: cast_nullable_to_non_nullable
as List<String>,includeWarrantyFields: null == includeWarrantyFields ? _self.includeWarrantyFields : includeWarrantyFields // ignore: cast_nullable_to_non_nullable
as bool,includePurchaseFields: null == includePurchaseFields ? _self.includePurchaseFields : includePurchaseFields // ignore: cast_nullable_to_non_nullable
as bool,includeSoldFields: null == includeSoldFields ? _self.includeSoldFields : includeSoldFields // ignore: cast_nullable_to_non_nullable
as bool,fields: null == fields ? _self.fields : fields // ignore: cast_nullable_to_non_nullable
as List<TemplateField>,
  ));
}

}


/// Adds pattern-matching-related methods to [TemplateCreateBody].
extension TemplateCreateBodyPatterns on TemplateCreateBody {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TemplateCreateBody value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TemplateCreateBody() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TemplateCreateBody value)  $default,){
final _that = this;
switch (_that) {
case _TemplateCreateBody():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TemplateCreateBody value)?  $default,){
final _that = this;
switch (_that) {
case _TemplateCreateBody() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String description,  String notes,  int defaultQuantity,  bool defaultInsured,  String defaultName,  String defaultDescription,  String defaultManufacturer,  String defaultModelNumber,  bool defaultLifetimeWarranty,  String defaultWarrantyDetails, @JsonKey(includeIfNull: false)  String? defaultLocationId,  List<String> defaultTagIds,  bool includeWarrantyFields,  bool includePurchaseFields,  bool includeSoldFields,  List<TemplateField> fields)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TemplateCreateBody() when $default != null:
return $default(_that.name,_that.description,_that.notes,_that.defaultQuantity,_that.defaultInsured,_that.defaultName,_that.defaultDescription,_that.defaultManufacturer,_that.defaultModelNumber,_that.defaultLifetimeWarranty,_that.defaultWarrantyDetails,_that.defaultLocationId,_that.defaultTagIds,_that.includeWarrantyFields,_that.includePurchaseFields,_that.includeSoldFields,_that.fields);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String description,  String notes,  int defaultQuantity,  bool defaultInsured,  String defaultName,  String defaultDescription,  String defaultManufacturer,  String defaultModelNumber,  bool defaultLifetimeWarranty,  String defaultWarrantyDetails, @JsonKey(includeIfNull: false)  String? defaultLocationId,  List<String> defaultTagIds,  bool includeWarrantyFields,  bool includePurchaseFields,  bool includeSoldFields,  List<TemplateField> fields)  $default,) {final _that = this;
switch (_that) {
case _TemplateCreateBody():
return $default(_that.name,_that.description,_that.notes,_that.defaultQuantity,_that.defaultInsured,_that.defaultName,_that.defaultDescription,_that.defaultManufacturer,_that.defaultModelNumber,_that.defaultLifetimeWarranty,_that.defaultWarrantyDetails,_that.defaultLocationId,_that.defaultTagIds,_that.includeWarrantyFields,_that.includePurchaseFields,_that.includeSoldFields,_that.fields);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String description,  String notes,  int defaultQuantity,  bool defaultInsured,  String defaultName,  String defaultDescription,  String defaultManufacturer,  String defaultModelNumber,  bool defaultLifetimeWarranty,  String defaultWarrantyDetails, @JsonKey(includeIfNull: false)  String? defaultLocationId,  List<String> defaultTagIds,  bool includeWarrantyFields,  bool includePurchaseFields,  bool includeSoldFields,  List<TemplateField> fields)?  $default,) {final _that = this;
switch (_that) {
case _TemplateCreateBody() when $default != null:
return $default(_that.name,_that.description,_that.notes,_that.defaultQuantity,_that.defaultInsured,_that.defaultName,_that.defaultDescription,_that.defaultManufacturer,_that.defaultModelNumber,_that.defaultLifetimeWarranty,_that.defaultWarrantyDetails,_that.defaultLocationId,_that.defaultTagIds,_that.includeWarrantyFields,_that.includePurchaseFields,_that.includeSoldFields,_that.fields);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _TemplateCreateBody implements TemplateCreateBody {
  const _TemplateCreateBody({required this.name, this.description = '', this.notes = '', this.defaultQuantity = 1, this.defaultInsured = false, this.defaultName = '', this.defaultDescription = '', this.defaultManufacturer = '', this.defaultModelNumber = '', this.defaultLifetimeWarranty = false, this.defaultWarrantyDetails = '', @JsonKey(includeIfNull: false) this.defaultLocationId,  List<String> defaultTagIds = const <String>[], this.includeWarrantyFields = false, this.includePurchaseFields = false, this.includeSoldFields = false,  List<TemplateField> fields = const <TemplateField>[]}): _defaultTagIds = defaultTagIds,_fields = fields;
  factory _TemplateCreateBody.fromJson(Map<String, dynamic> json) => _$TemplateCreateBodyFromJson(json);

@override final  String name;
@override@JsonKey() final  String description;
@override@JsonKey() final  String notes;
@override@JsonKey() final  int defaultQuantity;
@override@JsonKey() final  bool defaultInsured;
@override@JsonKey() final  String defaultName;
@override@JsonKey() final  String defaultDescription;
@override@JsonKey() final  String defaultManufacturer;
@override@JsonKey() final  String defaultModelNumber;
@override@JsonKey() final  bool defaultLifetimeWarranty;
@override@JsonKey() final  String defaultWarrantyDetails;
@override@JsonKey(includeIfNull: false) final  String? defaultLocationId;
 final  List<String> _defaultTagIds;
@override@JsonKey() List<String> get defaultTagIds {
  if (_defaultTagIds is EqualUnmodifiableListView) return _defaultTagIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_defaultTagIds);
}

@override@JsonKey() final  bool includeWarrantyFields;
@override@JsonKey() final  bool includePurchaseFields;
@override@JsonKey() final  bool includeSoldFields;
 final  List<TemplateField> _fields;
@override@JsonKey() List<TemplateField> get fields {
  if (_fields is EqualUnmodifiableListView) return _fields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_fields);
}


/// Create a copy of TemplateCreateBody
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TemplateCreateBodyCopyWith<_TemplateCreateBody> get copyWith => __$TemplateCreateBodyCopyWithImpl<_TemplateCreateBody>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TemplateCreateBodyToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TemplateCreateBody&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.defaultQuantity, defaultQuantity) || other.defaultQuantity == defaultQuantity)&&(identical(other.defaultInsured, defaultInsured) || other.defaultInsured == defaultInsured)&&(identical(other.defaultName, defaultName) || other.defaultName == defaultName)&&(identical(other.defaultDescription, defaultDescription) || other.defaultDescription == defaultDescription)&&(identical(other.defaultManufacturer, defaultManufacturer) || other.defaultManufacturer == defaultManufacturer)&&(identical(other.defaultModelNumber, defaultModelNumber) || other.defaultModelNumber == defaultModelNumber)&&(identical(other.defaultLifetimeWarranty, defaultLifetimeWarranty) || other.defaultLifetimeWarranty == defaultLifetimeWarranty)&&(identical(other.defaultWarrantyDetails, defaultWarrantyDetails) || other.defaultWarrantyDetails == defaultWarrantyDetails)&&(identical(other.defaultLocationId, defaultLocationId) || other.defaultLocationId == defaultLocationId)&&const DeepCollectionEquality().equals(other.defaultTagIds, _defaultTagIds)&&(identical(other.includeWarrantyFields, includeWarrantyFields) || other.includeWarrantyFields == includeWarrantyFields)&&(identical(other.includePurchaseFields, includePurchaseFields) || other.includePurchaseFields == includePurchaseFields)&&(identical(other.includeSoldFields, includeSoldFields) || other.includeSoldFields == includeSoldFields)&&const DeepCollectionEquality().equals(other.fields, _fields));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,description,notes,defaultQuantity,defaultInsured,defaultName,defaultDescription,defaultManufacturer,defaultModelNumber,defaultLifetimeWarranty,defaultWarrantyDetails,defaultLocationId,const DeepCollectionEquality().hash(_defaultTagIds),includeWarrantyFields,includePurchaseFields,includeSoldFields,const DeepCollectionEquality().hash(_fields));
}

@override
String toString() {
    return 'TemplateCreateBody(name: $name, description: $description, notes: $notes, defaultQuantity: $defaultQuantity, defaultInsured: $defaultInsured, defaultName: $defaultName, defaultDescription: $defaultDescription, defaultManufacturer: $defaultManufacturer, defaultModelNumber: $defaultModelNumber, defaultLifetimeWarranty: $defaultLifetimeWarranty, defaultWarrantyDetails: $defaultWarrantyDetails, defaultLocationId: $defaultLocationId, defaultTagIds: $defaultTagIds, includeWarrantyFields: $includeWarrantyFields, includePurchaseFields: $includePurchaseFields, includeSoldFields: $includeSoldFields, fields: $fields)';
}


}

/// @nodoc
abstract mixin class _$TemplateCreateBodyCopyWith<$Res> implements $TemplateCreateBodyCopyWith<$Res> {
  factory _$TemplateCreateBodyCopyWith(_TemplateCreateBody value, $Res Function(_TemplateCreateBody) _then) = __$TemplateCreateBodyCopyWithImpl;
@override @useResult
$Res call({
 String name, String description, String notes, int defaultQuantity, bool defaultInsured, String defaultName, String defaultDescription, String defaultManufacturer, String defaultModelNumber, bool defaultLifetimeWarranty, String defaultWarrantyDetails,@JsonKey(includeIfNull: false) String? defaultLocationId, List<String> defaultTagIds, bool includeWarrantyFields, bool includePurchaseFields, bool includeSoldFields, List<TemplateField> fields
});




}
/// @nodoc
class __$TemplateCreateBodyCopyWithImpl<$Res>
    implements _$TemplateCreateBodyCopyWith<$Res> {
  __$TemplateCreateBodyCopyWithImpl(this._self, this._then);

  final _TemplateCreateBody _self;
  final $Res Function(_TemplateCreateBody) _then;

/// Create a copy of TemplateCreateBody
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = null,Object? notes = null,Object? defaultQuantity = null,Object? defaultInsured = null,Object? defaultName = null,Object? defaultDescription = null,Object? defaultManufacturer = null,Object? defaultModelNumber = null,Object? defaultLifetimeWarranty = null,Object? defaultWarrantyDetails = null,Object? defaultLocationId = freezed,Object? defaultTagIds = null,Object? includeWarrantyFields = null,Object? includePurchaseFields = null,Object? includeSoldFields = null,Object? fields = null,}) {
  return _then(_TemplateCreateBody(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,defaultQuantity: null == defaultQuantity ? _self.defaultQuantity : defaultQuantity // ignore: cast_nullable_to_non_nullable
as int,defaultInsured: null == defaultInsured ? _self.defaultInsured : defaultInsured // ignore: cast_nullable_to_non_nullable
as bool,defaultName: null == defaultName ? _self.defaultName : defaultName // ignore: cast_nullable_to_non_nullable
as String,defaultDescription: null == defaultDescription ? _self.defaultDescription : defaultDescription // ignore: cast_nullable_to_non_nullable
as String,defaultManufacturer: null == defaultManufacturer ? _self.defaultManufacturer : defaultManufacturer // ignore: cast_nullable_to_non_nullable
as String,defaultModelNumber: null == defaultModelNumber ? _self.defaultModelNumber : defaultModelNumber // ignore: cast_nullable_to_non_nullable
as String,defaultLifetimeWarranty: null == defaultLifetimeWarranty ? _self.defaultLifetimeWarranty : defaultLifetimeWarranty // ignore: cast_nullable_to_non_nullable
as bool,defaultWarrantyDetails: null == defaultWarrantyDetails ? _self.defaultWarrantyDetails : defaultWarrantyDetails // ignore: cast_nullable_to_non_nullable
as String,defaultLocationId: freezed == defaultLocationId ? _self.defaultLocationId : defaultLocationId // ignore: cast_nullable_to_non_nullable
as String?,defaultTagIds: null == defaultTagIds ? _self._defaultTagIds : defaultTagIds // ignore: cast_nullable_to_non_nullable
as List<String>,includeWarrantyFields: null == includeWarrantyFields ? _self.includeWarrantyFields : includeWarrantyFields // ignore: cast_nullable_to_non_nullable
as bool,includePurchaseFields: null == includePurchaseFields ? _self.includePurchaseFields : includePurchaseFields // ignore: cast_nullable_to_non_nullable
as bool,includeSoldFields: null == includeSoldFields ? _self.includeSoldFields : includeSoldFields // ignore: cast_nullable_to_non_nullable
as bool,fields: null == fields ? _self._fields : fields // ignore: cast_nullable_to_non_nullable
as List<TemplateField>,
  ));
}


}


/// @nodoc
mixin _$OcrReceiptResult {

@JsonKey(readValue: _readOcrPrice, fromJson: _ocrPriceFromJson) String? get purchasePrice; String? get vendor;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? get purchaseDate;
/// Create a copy of OcrReceiptResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OcrReceiptResultCopyWith<OcrReceiptResult> get copyWith => _$OcrReceiptResultCopyWithImpl<OcrReceiptResult>(this as OcrReceiptResult, _$identity);

  /// Serializes this OcrReceiptResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OcrReceiptResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OcrReceiptResult&&(identical(other.purchasePrice, _this.purchasePrice) || other.purchasePrice == _this.purchasePrice)&&(identical(other.vendor, _this.vendor) || other.vendor == _this.vendor)&&(identical(other.purchaseDate, _this.purchaseDate) || other.purchaseDate == _this.purchaseDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OcrReceiptResult;
  return Object.hash(runtimeType,_this.purchasePrice,_this.vendor,_this.purchaseDate);
}

@override
String toString() {
  final _this = this as OcrReceiptResult;
  return 'OcrReceiptResult(purchasePrice: ${_this.purchasePrice}, vendor: ${_this.vendor}, purchaseDate: ${_this.purchaseDate})';
}


}

/// @nodoc
abstract mixin class $OcrReceiptResultCopyWith<$Res>  {
  factory $OcrReceiptResultCopyWith(OcrReceiptResult value, $Res Function(OcrReceiptResult) _then) = _$OcrReceiptResultCopyWithImpl;
@useResult
$Res call({
@JsonKey(readValue: _readOcrPrice, fromJson: _ocrPriceFromJson) String? purchasePrice, String? vendor,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? purchaseDate
});




}
/// @nodoc
class _$OcrReceiptResultCopyWithImpl<$Res>
    implements $OcrReceiptResultCopyWith<$Res> {
  _$OcrReceiptResultCopyWithImpl(this._self, this._then);

  final OcrReceiptResult _self;
  final $Res Function(OcrReceiptResult) _then;

/// Create a copy of OcrReceiptResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? purchasePrice = freezed,Object? vendor = freezed,Object? purchaseDate = freezed,}) {
  return _then(OcrReceiptResult(
purchasePrice: freezed == purchasePrice ? _self.purchasePrice : purchasePrice // ignore: cast_nullable_to_non_nullable
as String?,vendor: freezed == vendor ? _self.vendor : vendor // ignore: cast_nullable_to_non_nullable
as String?,purchaseDate: freezed == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [OcrReceiptResult].
extension OcrReceiptResultPatterns on OcrReceiptResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OcrReceiptResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OcrReceiptResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OcrReceiptResult value)  $default,){
final _that = this;
switch (_that) {
case _OcrReceiptResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OcrReceiptResult value)?  $default,){
final _that = this;
switch (_that) {
case _OcrReceiptResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(readValue: _readOcrPrice, fromJson: _ocrPriceFromJson)  String? purchasePrice,  String? vendor, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? purchaseDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OcrReceiptResult() when $default != null:
return $default(_that.purchasePrice,_that.vendor,_that.purchaseDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(readValue: _readOcrPrice, fromJson: _ocrPriceFromJson)  String? purchasePrice,  String? vendor, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? purchaseDate)  $default,) {final _that = this;
switch (_that) {
case _OcrReceiptResult():
return $default(_that.purchasePrice,_that.vendor,_that.purchaseDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(readValue: _readOcrPrice, fromJson: _ocrPriceFromJson)  String? purchasePrice,  String? vendor, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? purchaseDate)?  $default,) {final _that = this;
switch (_that) {
case _OcrReceiptResult() when $default != null:
return $default(_that.purchasePrice,_that.vendor,_that.purchaseDate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OcrReceiptResult implements OcrReceiptResult {
  const _OcrReceiptResult({@JsonKey(readValue: _readOcrPrice, fromJson: _ocrPriceFromJson) this.purchasePrice, this.vendor, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) this.purchaseDate});
  factory _OcrReceiptResult.fromJson(Map<String, dynamic> json) => _$OcrReceiptResultFromJson(json);

@override@JsonKey(readValue: _readOcrPrice, fromJson: _ocrPriceFromJson) final  String? purchasePrice;
@override final  String? vendor;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) final  DateTime? purchaseDate;

/// Create a copy of OcrReceiptResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OcrReceiptResultCopyWith<_OcrReceiptResult> get copyWith => __$OcrReceiptResultCopyWithImpl<_OcrReceiptResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OcrReceiptResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OcrReceiptResult&&(identical(other.purchasePrice, purchasePrice) || other.purchasePrice == purchasePrice)&&(identical(other.vendor, vendor) || other.vendor == vendor)&&(identical(other.purchaseDate, purchaseDate) || other.purchaseDate == purchaseDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,purchasePrice,vendor,purchaseDate);
}

@override
String toString() {
    return 'OcrReceiptResult(purchasePrice: $purchasePrice, vendor: $vendor, purchaseDate: $purchaseDate)';
}


}

/// @nodoc
abstract mixin class _$OcrReceiptResultCopyWith<$Res> implements $OcrReceiptResultCopyWith<$Res> {
  factory _$OcrReceiptResultCopyWith(_OcrReceiptResult value, $Res Function(_OcrReceiptResult) _then) = __$OcrReceiptResultCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(readValue: _readOcrPrice, fromJson: _ocrPriceFromJson) String? purchasePrice, String? vendor,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? purchaseDate
});




}
/// @nodoc
class __$OcrReceiptResultCopyWithImpl<$Res>
    implements _$OcrReceiptResultCopyWith<$Res> {
  __$OcrReceiptResultCopyWithImpl(this._self, this._then);

  final _OcrReceiptResult _self;
  final $Res Function(_OcrReceiptResult) _then;

/// Create a copy of OcrReceiptResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? purchasePrice = freezed,Object? vendor = freezed,Object? purchaseDate = freezed,}) {
  return _then(_OcrReceiptResult(
purchasePrice: freezed == purchasePrice ? _self.purchasePrice : purchasePrice // ignore: cast_nullable_to_non_nullable
as String?,vendor: freezed == vendor ? _self.vendor : vendor // ignore: cast_nullable_to_non_nullable
as String?,purchaseDate: freezed == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$ItemTrashOut {

 String get id; String get name; String? get description; int get quantity; String? get condition; bool get archived; String? get assetId; String? get itemType; bool get insured; String? get insuranceProvider; String? get insurancePolicyNumber;@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? get insuranceValue; int get lowStockThreshold; String? get imageId; String? get thumbnailId;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? get warrantyExpires;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? get soldTime;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get deletedAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get expiresAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt;@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? get purchasePrice; ItemLocationSummary? get location; List<ItemTagSummary> get tags;
/// Create a copy of ItemTrashOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemTrashOutCopyWith<ItemTrashOut> get copyWith => _$ItemTrashOutCopyWithImpl<ItemTrashOut>(this as ItemTrashOut, _$identity);

  /// Serializes this ItemTrashOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemTrashOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemTrashOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.condition, _this.condition) || other.condition == _this.condition)&&(identical(other.archived, _this.archived) || other.archived == _this.archived)&&(identical(other.assetId, _this.assetId) || other.assetId == _this.assetId)&&(identical(other.itemType, _this.itemType) || other.itemType == _this.itemType)&&(identical(other.insured, _this.insured) || other.insured == _this.insured)&&(identical(other.insuranceProvider, _this.insuranceProvider) || other.insuranceProvider == _this.insuranceProvider)&&(identical(other.insurancePolicyNumber, _this.insurancePolicyNumber) || other.insurancePolicyNumber == _this.insurancePolicyNumber)&&(identical(other.insuranceValue, _this.insuranceValue) || other.insuranceValue == _this.insuranceValue)&&(identical(other.lowStockThreshold, _this.lowStockThreshold) || other.lowStockThreshold == _this.lowStockThreshold)&&(identical(other.imageId, _this.imageId) || other.imageId == _this.imageId)&&(identical(other.thumbnailId, _this.thumbnailId) || other.thumbnailId == _this.thumbnailId)&&(identical(other.warrantyExpires, _this.warrantyExpires) || other.warrantyExpires == _this.warrantyExpires)&&(identical(other.soldTime, _this.soldTime) || other.soldTime == _this.soldTime)&&(identical(other.deletedAt, _this.deletedAt) || other.deletedAt == _this.deletedAt)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.purchasePrice, _this.purchasePrice) || other.purchasePrice == _this.purchasePrice)&&(identical(other.location, _this.location) || other.location == _this.location)&&const DeepCollectionEquality().equals(other.tags, _this.tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemTrashOut;
  return Object.hashAll([runtimeType,_this.id,_this.name,_this.description,_this.quantity,_this.condition,_this.archived,_this.assetId,_this.itemType,_this.insured,_this.insuranceProvider,_this.insurancePolicyNumber,_this.insuranceValue,_this.lowStockThreshold,_this.imageId,_this.thumbnailId,_this.warrantyExpires,_this.soldTime,_this.deletedAt,_this.expiresAt,_this.createdAt,_this.updatedAt,_this.purchasePrice,_this.location,const DeepCollectionEquality().hash(_this.tags)]);
}

@override
String toString() {
  final _this = this as ItemTrashOut;
  return 'ItemTrashOut(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, quantity: ${_this.quantity}, condition: ${_this.condition}, archived: ${_this.archived}, assetId: ${_this.assetId}, itemType: ${_this.itemType}, insured: ${_this.insured}, insuranceProvider: ${_this.insuranceProvider}, insurancePolicyNumber: ${_this.insurancePolicyNumber}, insuranceValue: ${_this.insuranceValue}, lowStockThreshold: ${_this.lowStockThreshold}, imageId: ${_this.imageId}, thumbnailId: ${_this.thumbnailId}, warrantyExpires: ${_this.warrantyExpires}, soldTime: ${_this.soldTime}, deletedAt: ${_this.deletedAt}, expiresAt: ${_this.expiresAt}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, purchasePrice: ${_this.purchasePrice}, location: ${_this.location}, tags: ${_this.tags})';
}


}

/// @nodoc
abstract mixin class $ItemTrashOutCopyWith<$Res>  {
  factory $ItemTrashOutCopyWith(ItemTrashOut value, $Res Function(ItemTrashOut) _then) = _$ItemTrashOutCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? description, int quantity, String? condition, bool archived, String? assetId, String? itemType, bool insured, String? insuranceProvider, String? insurancePolicyNumber,@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? insuranceValue, int lowStockThreshold, String? imageId, String? thumbnailId,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? warrantyExpires,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? soldTime,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? deletedAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? expiresAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt,@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? purchasePrice, ItemLocationSummary? location, List<ItemTagSummary> tags
});


$ItemLocationSummaryCopyWith<$Res>? get location;

}
/// @nodoc
class _$ItemTrashOutCopyWithImpl<$Res>
    implements $ItemTrashOutCopyWith<$Res> {
  _$ItemTrashOutCopyWithImpl(this._self, this._then);

  final ItemTrashOut _self;
  final $Res Function(ItemTrashOut) _then;

/// Create a copy of ItemTrashOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? quantity = null,Object? condition = freezed,Object? archived = null,Object? assetId = freezed,Object? itemType = freezed,Object? insured = null,Object? insuranceProvider = freezed,Object? insurancePolicyNumber = freezed,Object? insuranceValue = freezed,Object? lowStockThreshold = null,Object? imageId = freezed,Object? thumbnailId = freezed,Object? warrantyExpires = freezed,Object? soldTime = freezed,Object? deletedAt = freezed,Object? expiresAt = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? purchasePrice = freezed,Object? location = freezed,Object? tags = null,}) {
  return _then(ItemTrashOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,condition: freezed == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String?,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,assetId: freezed == assetId ? _self.assetId : assetId // ignore: cast_nullable_to_non_nullable
as String?,itemType: freezed == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as String?,insured: null == insured ? _self.insured : insured // ignore: cast_nullable_to_non_nullable
as bool,insuranceProvider: freezed == insuranceProvider ? _self.insuranceProvider : insuranceProvider // ignore: cast_nullable_to_non_nullable
as String?,insurancePolicyNumber: freezed == insurancePolicyNumber ? _self.insurancePolicyNumber : insurancePolicyNumber // ignore: cast_nullable_to_non_nullable
as String?,insuranceValue: freezed == insuranceValue ? _self.insuranceValue : insuranceValue // ignore: cast_nullable_to_non_nullable
as num?,lowStockThreshold: null == lowStockThreshold ? _self.lowStockThreshold : lowStockThreshold // ignore: cast_nullable_to_non_nullable
as int,imageId: freezed == imageId ? _self.imageId : imageId // ignore: cast_nullable_to_non_nullable
as String?,thumbnailId: freezed == thumbnailId ? _self.thumbnailId : thumbnailId // ignore: cast_nullable_to_non_nullable
as String?,warrantyExpires: freezed == warrantyExpires ? _self.warrantyExpires : warrantyExpires // ignore: cast_nullable_to_non_nullable
as DateTime?,soldTime: freezed == soldTime ? _self.soldTime : soldTime // ignore: cast_nullable_to_non_nullable
as DateTime?,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,purchasePrice: freezed == purchasePrice ? _self.purchasePrice : purchasePrice // ignore: cast_nullable_to_non_nullable
as num?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as ItemLocationSummary?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<ItemTagSummary>,
  ));
}
/// Create a copy of ItemTrashOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemLocationSummaryCopyWith<$Res>? get location {
    if (_self.location == null) {
    return null;
  }

  return $ItemLocationSummaryCopyWith<$Res>(_self.location!, (value) {
    return _then(_self.copyWith(location: value));
  });
}
}


/// Adds pattern-matching-related methods to [ItemTrashOut].
extension ItemTrashOutPatterns on ItemTrashOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemTrashOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemTrashOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemTrashOut value)  $default,){
final _that = this;
switch (_that) {
case _ItemTrashOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemTrashOut value)?  $default,){
final _that = this;
switch (_that) {
case _ItemTrashOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  int quantity,  String? condition,  bool archived,  String? assetId,  String? itemType,  bool insured,  String? insuranceProvider,  String? insurancePolicyNumber, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? insuranceValue,  int lowStockThreshold,  String? imageId,  String? thumbnailId, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? warrantyExpires, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? soldTime, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? deletedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? expiresAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? purchasePrice,  ItemLocationSummary? location,  List<ItemTagSummary> tags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemTrashOut() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.quantity,_that.condition,_that.archived,_that.assetId,_that.itemType,_that.insured,_that.insuranceProvider,_that.insurancePolicyNumber,_that.insuranceValue,_that.lowStockThreshold,_that.imageId,_that.thumbnailId,_that.warrantyExpires,_that.soldTime,_that.deletedAt,_that.expiresAt,_that.createdAt,_that.updatedAt,_that.purchasePrice,_that.location,_that.tags);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  int quantity,  String? condition,  bool archived,  String? assetId,  String? itemType,  bool insured,  String? insuranceProvider,  String? insurancePolicyNumber, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? insuranceValue,  int lowStockThreshold,  String? imageId,  String? thumbnailId, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? warrantyExpires, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? soldTime, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? deletedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? expiresAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? purchasePrice,  ItemLocationSummary? location,  List<ItemTagSummary> tags)  $default,) {final _that = this;
switch (_that) {
case _ItemTrashOut():
return $default(_that.id,_that.name,_that.description,_that.quantity,_that.condition,_that.archived,_that.assetId,_that.itemType,_that.insured,_that.insuranceProvider,_that.insurancePolicyNumber,_that.insuranceValue,_that.lowStockThreshold,_that.imageId,_that.thumbnailId,_that.warrantyExpires,_that.soldTime,_that.deletedAt,_that.expiresAt,_that.createdAt,_that.updatedAt,_that.purchasePrice,_that.location,_that.tags);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? description,  int quantity,  String? condition,  bool archived,  String? assetId,  String? itemType,  bool insured,  String? insuranceProvider,  String? insurancePolicyNumber, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? insuranceValue,  int lowStockThreshold,  String? imageId,  String? thumbnailId, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? warrantyExpires, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? soldTime, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? deletedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? expiresAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)  num? purchasePrice,  ItemLocationSummary? location,  List<ItemTagSummary> tags)?  $default,) {final _that = this;
switch (_that) {
case _ItemTrashOut() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.quantity,_that.condition,_that.archived,_that.assetId,_that.itemType,_that.insured,_that.insuranceProvider,_that.insurancePolicyNumber,_that.insuranceValue,_that.lowStockThreshold,_that.imageId,_that.thumbnailId,_that.warrantyExpires,_that.soldTime,_that.deletedAt,_that.expiresAt,_that.createdAt,_that.updatedAt,_that.purchasePrice,_that.location,_that.tags);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemTrashOut implements ItemTrashOut {
  const _ItemTrashOut({required this.id, required this.name, this.description, this.quantity = 0, this.condition, this.archived = false, this.assetId, this.itemType, this.insured = false, this.insuranceProvider, this.insurancePolicyNumber, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) this.insuranceValue, this.lowStockThreshold = 0, this.imageId, this.thumbnailId, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) this.warrantyExpires, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) this.soldTime, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.deletedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.expiresAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt, @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) this.purchasePrice, this.location,  List<ItemTagSummary> tags = const <ItemTagSummary>[]}): _tags = tags;
  factory _ItemTrashOut.fromJson(Map<String, dynamic> json) => _$ItemTrashOutFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? description;
@override@JsonKey() final  int quantity;
@override final  String? condition;
@override@JsonKey() final  bool archived;
@override final  String? assetId;
@override final  String? itemType;
@override@JsonKey() final  bool insured;
@override final  String? insuranceProvider;
@override final  String? insurancePolicyNumber;
@override@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) final  num? insuranceValue;
@override@JsonKey() final  int lowStockThreshold;
@override final  String? imageId;
@override final  String? thumbnailId;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) final  DateTime? warrantyExpires;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) final  DateTime? soldTime;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? deletedAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? expiresAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;
@override@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) final  num? purchasePrice;
@override final  ItemLocationSummary? location;
 final  List<ItemTagSummary> _tags;
@override@JsonKey() List<ItemTagSummary> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}


/// Create a copy of ItemTrashOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemTrashOutCopyWith<_ItemTrashOut> get copyWith => __$ItemTrashOutCopyWithImpl<_ItemTrashOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemTrashOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemTrashOut&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.archived, archived) || other.archived == archived)&&(identical(other.assetId, assetId) || other.assetId == assetId)&&(identical(other.itemType, itemType) || other.itemType == itemType)&&(identical(other.insured, insured) || other.insured == insured)&&(identical(other.insuranceProvider, insuranceProvider) || other.insuranceProvider == insuranceProvider)&&(identical(other.insurancePolicyNumber, insurancePolicyNumber) || other.insurancePolicyNumber == insurancePolicyNumber)&&(identical(other.insuranceValue, insuranceValue) || other.insuranceValue == insuranceValue)&&(identical(other.lowStockThreshold, lowStockThreshold) || other.lowStockThreshold == lowStockThreshold)&&(identical(other.imageId, imageId) || other.imageId == imageId)&&(identical(other.thumbnailId, thumbnailId) || other.thumbnailId == thumbnailId)&&(identical(other.warrantyExpires, warrantyExpires) || other.warrantyExpires == warrantyExpires)&&(identical(other.soldTime, soldTime) || other.soldTime == soldTime)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.purchasePrice, purchasePrice) || other.purchasePrice == purchasePrice)&&(identical(other.location, location) || other.location == location)&&const DeepCollectionEquality().equals(other.tags, _tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,name,description,quantity,condition,archived,assetId,itemType,insured,insuranceProvider,insurancePolicyNumber,insuranceValue,lowStockThreshold,imageId,thumbnailId,warrantyExpires,soldTime,deletedAt,expiresAt,createdAt,updatedAt,purchasePrice,location,const DeepCollectionEquality().hash(_tags)]);
}

@override
String toString() {
    return 'ItemTrashOut(id: $id, name: $name, description: $description, quantity: $quantity, condition: $condition, archived: $archived, assetId: $assetId, itemType: $itemType, insured: $insured, insuranceProvider: $insuranceProvider, insurancePolicyNumber: $insurancePolicyNumber, insuranceValue: $insuranceValue, lowStockThreshold: $lowStockThreshold, imageId: $imageId, thumbnailId: $thumbnailId, warrantyExpires: $warrantyExpires, soldTime: $soldTime, deletedAt: $deletedAt, expiresAt: $expiresAt, createdAt: $createdAt, updatedAt: $updatedAt, purchasePrice: $purchasePrice, location: $location, tags: $tags)';
}


}

/// @nodoc
abstract mixin class _$ItemTrashOutCopyWith<$Res> implements $ItemTrashOutCopyWith<$Res> {
  factory _$ItemTrashOutCopyWith(_ItemTrashOut value, $Res Function(_ItemTrashOut) _then) = __$ItemTrashOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? description, int quantity, String? condition, bool archived, String? assetId, String? itemType, bool insured, String? insuranceProvider, String? insurancePolicyNumber,@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? insuranceValue, int lowStockThreshold, String? imageId, String? thumbnailId,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? warrantyExpires,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? soldTime,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? deletedAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? expiresAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt,@JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson) num? purchasePrice, ItemLocationSummary? location, List<ItemTagSummary> tags
});


@override $ItemLocationSummaryCopyWith<$Res>? get location;

}
/// @nodoc
class __$ItemTrashOutCopyWithImpl<$Res>
    implements _$ItemTrashOutCopyWith<$Res> {
  __$ItemTrashOutCopyWithImpl(this._self, this._then);

  final _ItemTrashOut _self;
  final $Res Function(_ItemTrashOut) _then;

/// Create a copy of ItemTrashOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? quantity = null,Object? condition = freezed,Object? archived = null,Object? assetId = freezed,Object? itemType = freezed,Object? insured = null,Object? insuranceProvider = freezed,Object? insurancePolicyNumber = freezed,Object? insuranceValue = freezed,Object? lowStockThreshold = null,Object? imageId = freezed,Object? thumbnailId = freezed,Object? warrantyExpires = freezed,Object? soldTime = freezed,Object? deletedAt = freezed,Object? expiresAt = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? purchasePrice = freezed,Object? location = freezed,Object? tags = null,}) {
  return _then(_ItemTrashOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,condition: freezed == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String?,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,assetId: freezed == assetId ? _self.assetId : assetId // ignore: cast_nullable_to_non_nullable
as String?,itemType: freezed == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as String?,insured: null == insured ? _self.insured : insured // ignore: cast_nullable_to_non_nullable
as bool,insuranceProvider: freezed == insuranceProvider ? _self.insuranceProvider : insuranceProvider // ignore: cast_nullable_to_non_nullable
as String?,insurancePolicyNumber: freezed == insurancePolicyNumber ? _self.insurancePolicyNumber : insurancePolicyNumber // ignore: cast_nullable_to_non_nullable
as String?,insuranceValue: freezed == insuranceValue ? _self.insuranceValue : insuranceValue // ignore: cast_nullable_to_non_nullable
as num?,lowStockThreshold: null == lowStockThreshold ? _self.lowStockThreshold : lowStockThreshold // ignore: cast_nullable_to_non_nullable
as int,imageId: freezed == imageId ? _self.imageId : imageId // ignore: cast_nullable_to_non_nullable
as String?,thumbnailId: freezed == thumbnailId ? _self.thumbnailId : thumbnailId // ignore: cast_nullable_to_non_nullable
as String?,warrantyExpires: freezed == warrantyExpires ? _self.warrantyExpires : warrantyExpires // ignore: cast_nullable_to_non_nullable
as DateTime?,soldTime: freezed == soldTime ? _self.soldTime : soldTime // ignore: cast_nullable_to_non_nullable
as DateTime?,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,purchasePrice: freezed == purchasePrice ? _self.purchasePrice : purchasePrice // ignore: cast_nullable_to_non_nullable
as num?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as ItemLocationSummary?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<ItemTagSummary>,
  ));
}

/// Create a copy of ItemTrashOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemLocationSummaryCopyWith<$Res>? get location {
    if (_self.location == null) {
    return null;
  }

  return $ItemLocationSummaryCopyWith<$Res>(_self.location!, (value) {
    return _then(_self.copyWith(location: value));
  });
}
}


/// @nodoc
mixin _$TrashItemsResult {

 List<ItemTrashOut> get items; int get page; int get pageSize; int get total;
/// Create a copy of TrashItemsResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrashItemsResultCopyWith<TrashItemsResult> get copyWith => _$TrashItemsResultCopyWithImpl<TrashItemsResult>(this as TrashItemsResult, _$identity);

  /// Serializes this TrashItemsResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TrashItemsResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrashItemsResult&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.pageSize, _this.pageSize) || other.pageSize == _this.pageSize)&&(identical(other.total, _this.total) || other.total == _this.total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TrashItemsResult;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.page,_this.pageSize,_this.total);
}

@override
String toString() {
  final _this = this as TrashItemsResult;
  return 'TrashItemsResult(items: ${_this.items}, page: ${_this.page}, pageSize: ${_this.pageSize}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $TrashItemsResultCopyWith<$Res>  {
  factory $TrashItemsResultCopyWith(TrashItemsResult value, $Res Function(TrashItemsResult) _then) = _$TrashItemsResultCopyWithImpl;
@useResult
$Res call({
 List<ItemTrashOut> items, int page, int pageSize, int total
});




}
/// @nodoc
class _$TrashItemsResultCopyWithImpl<$Res>
    implements $TrashItemsResultCopyWith<$Res> {
  _$TrashItemsResultCopyWithImpl(this._self, this._then);

  final TrashItemsResult _self;
  final $Res Function(TrashItemsResult) _then;

/// Create a copy of TrashItemsResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? page = null,Object? pageSize = null,Object? total = null,}) {
  return _then(TrashItemsResult(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ItemTrashOut>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TrashItemsResult].
extension TrashItemsResultPatterns on TrashItemsResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrashItemsResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrashItemsResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrashItemsResult value)  $default,){
final _that = this;
switch (_that) {
case _TrashItemsResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrashItemsResult value)?  $default,){
final _that = this;
switch (_that) {
case _TrashItemsResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ItemTrashOut> items,  int page,  int pageSize,  int total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrashItemsResult() when $default != null:
return $default(_that.items,_that.page,_that.pageSize,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ItemTrashOut> items,  int page,  int pageSize,  int total)  $default,) {final _that = this;
switch (_that) {
case _TrashItemsResult():
return $default(_that.items,_that.page,_that.pageSize,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ItemTrashOut> items,  int page,  int pageSize,  int total)?  $default,) {final _that = this;
switch (_that) {
case _TrashItemsResult() when $default != null:
return $default(_that.items,_that.page,_that.pageSize,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TrashItemsResult implements TrashItemsResult {
  const _TrashItemsResult({ List<ItemTrashOut> items = const <ItemTrashOut>[], this.page = 1, this.pageSize = 0, this.total = 0}): _items = items;
  factory _TrashItemsResult.fromJson(Map<String, dynamic> json) => _$TrashItemsResultFromJson(json);

 final  List<ItemTrashOut> _items;
@override@JsonKey() List<ItemTrashOut> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  int page;
@override@JsonKey() final  int pageSize;
@override@JsonKey() final  int total;

/// Create a copy of TrashItemsResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrashItemsResultCopyWith<_TrashItemsResult> get copyWith => __$TrashItemsResultCopyWithImpl<_TrashItemsResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrashItemsResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrashItemsResult&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),page,pageSize,total);
}

@override
String toString() {
    return 'TrashItemsResult(items: $items, page: $page, pageSize: $pageSize, total: $total)';
}


}

/// @nodoc
abstract mixin class _$TrashItemsResultCopyWith<$Res> implements $TrashItemsResultCopyWith<$Res> {
  factory _$TrashItemsResultCopyWith(_TrashItemsResult value, $Res Function(_TrashItemsResult) _then) = __$TrashItemsResultCopyWithImpl;
@override @useResult
$Res call({
 List<ItemTrashOut> items, int page, int pageSize, int total
});




}
/// @nodoc
class __$TrashItemsResultCopyWithImpl<$Res>
    implements _$TrashItemsResultCopyWith<$Res> {
  __$TrashItemsResultCopyWithImpl(this._self, this._then);

  final _TrashItemsResult _self;
  final $Res Function(_TrashItemsResult) _then;

/// Create a copy of TrashItemsResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? page = null,Object? pageSize = null,Object? total = null,}) {
  return _then(_TrashItemsResult(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ItemTrashOut>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$BarcodeProduct {

 String? get barcode; String? get imageBase64;@JsonKey(name: 'imageURL') String? get imageUrl; String? get manufacturer; String? get modelNumber; String? get notes;@JsonKey(name: 'search_engine_name') String? get searchEngineName;@JsonKey(includeIfNull: false) Map<String, dynamic>? get item;
/// Create a copy of BarcodeProduct
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BarcodeProductCopyWith<BarcodeProduct> get copyWith => _$BarcodeProductCopyWithImpl<BarcodeProduct>(this as BarcodeProduct, _$identity);

  /// Serializes this BarcodeProduct to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BarcodeProduct;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BarcodeProduct&&(identical(other.barcode, _this.barcode) || other.barcode == _this.barcode)&&(identical(other.imageBase64, _this.imageBase64) || other.imageBase64 == _this.imageBase64)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.manufacturer, _this.manufacturer) || other.manufacturer == _this.manufacturer)&&(identical(other.modelNumber, _this.modelNumber) || other.modelNumber == _this.modelNumber)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.searchEngineName, _this.searchEngineName) || other.searchEngineName == _this.searchEngineName)&&const DeepCollectionEquality().equals(other.item, _this.item));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BarcodeProduct;
  return Object.hash(runtimeType,_this.barcode,_this.imageBase64,_this.imageUrl,_this.manufacturer,_this.modelNumber,_this.notes,_this.searchEngineName,const DeepCollectionEquality().hash(_this.item));
}

@override
String toString() {
  final _this = this as BarcodeProduct;
  return 'BarcodeProduct(barcode: ${_this.barcode}, imageBase64: ${_this.imageBase64}, imageUrl: ${_this.imageUrl}, manufacturer: ${_this.manufacturer}, modelNumber: ${_this.modelNumber}, notes: ${_this.notes}, searchEngineName: ${_this.searchEngineName}, item: ${_this.item})';
}


}

/// @nodoc
abstract mixin class $BarcodeProductCopyWith<$Res>  {
  factory $BarcodeProductCopyWith(BarcodeProduct value, $Res Function(BarcodeProduct) _then) = _$BarcodeProductCopyWithImpl;
@useResult
$Res call({
 String? barcode, String? imageBase64,@JsonKey(name: 'imageURL') String? imageUrl, String? manufacturer, String? modelNumber, String? notes,@JsonKey(name: 'search_engine_name') String? searchEngineName,@JsonKey(includeIfNull: false) Map<String, dynamic>? item
});




}
/// @nodoc
class _$BarcodeProductCopyWithImpl<$Res>
    implements $BarcodeProductCopyWith<$Res> {
  _$BarcodeProductCopyWithImpl(this._self, this._then);

  final BarcodeProduct _self;
  final $Res Function(BarcodeProduct) _then;

/// Create a copy of BarcodeProduct
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? barcode = freezed,Object? imageBase64 = freezed,Object? imageUrl = freezed,Object? manufacturer = freezed,Object? modelNumber = freezed,Object? notes = freezed,Object? searchEngineName = freezed,Object? item = freezed,}) {
  return _then(BarcodeProduct(
barcode: freezed == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String?,imageBase64: freezed == imageBase64 ? _self.imageBase64 : imageBase64 // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,manufacturer: freezed == manufacturer ? _self.manufacturer : manufacturer // ignore: cast_nullable_to_non_nullable
as String?,modelNumber: freezed == modelNumber ? _self.modelNumber : modelNumber // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,searchEngineName: freezed == searchEngineName ? _self.searchEngineName : searchEngineName // ignore: cast_nullable_to_non_nullable
as String?,item: freezed == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [BarcodeProduct].
extension BarcodeProductPatterns on BarcodeProduct {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BarcodeProduct value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BarcodeProduct() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BarcodeProduct value)  $default,){
final _that = this;
switch (_that) {
case _BarcodeProduct():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BarcodeProduct value)?  $default,){
final _that = this;
switch (_that) {
case _BarcodeProduct() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? barcode,  String? imageBase64, @JsonKey(name: 'imageURL')  String? imageUrl,  String? manufacturer,  String? modelNumber,  String? notes, @JsonKey(name: 'search_engine_name')  String? searchEngineName, @JsonKey(includeIfNull: false)  Map<String, dynamic>? item)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BarcodeProduct() when $default != null:
return $default(_that.barcode,_that.imageBase64,_that.imageUrl,_that.manufacturer,_that.modelNumber,_that.notes,_that.searchEngineName,_that.item);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? barcode,  String? imageBase64, @JsonKey(name: 'imageURL')  String? imageUrl,  String? manufacturer,  String? modelNumber,  String? notes, @JsonKey(name: 'search_engine_name')  String? searchEngineName, @JsonKey(includeIfNull: false)  Map<String, dynamic>? item)  $default,) {final _that = this;
switch (_that) {
case _BarcodeProduct():
return $default(_that.barcode,_that.imageBase64,_that.imageUrl,_that.manufacturer,_that.modelNumber,_that.notes,_that.searchEngineName,_that.item);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? barcode,  String? imageBase64, @JsonKey(name: 'imageURL')  String? imageUrl,  String? manufacturer,  String? modelNumber,  String? notes, @JsonKey(name: 'search_engine_name')  String? searchEngineName, @JsonKey(includeIfNull: false)  Map<String, dynamic>? item)?  $default,) {final _that = this;
switch (_that) {
case _BarcodeProduct() when $default != null:
return $default(_that.barcode,_that.imageBase64,_that.imageUrl,_that.manufacturer,_that.modelNumber,_that.notes,_that.searchEngineName,_that.item);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BarcodeProduct implements BarcodeProduct {
  const _BarcodeProduct({this.barcode, this.imageBase64, @JsonKey(name: 'imageURL') this.imageUrl, this.manufacturer, this.modelNumber, this.notes, @JsonKey(name: 'search_engine_name') this.searchEngineName, @JsonKey(includeIfNull: false)  Map<String, dynamic>? item}): _item = item;
  factory _BarcodeProduct.fromJson(Map<String, dynamic> json) => _$BarcodeProductFromJson(json);

@override final  String? barcode;
@override final  String? imageBase64;
@override@JsonKey(name: 'imageURL') final  String? imageUrl;
@override final  String? manufacturer;
@override final  String? modelNumber;
@override final  String? notes;
@override@JsonKey(name: 'search_engine_name') final  String? searchEngineName;
 final  Map<String, dynamic>? _item;
@override@JsonKey(includeIfNull: false) Map<String, dynamic>? get item {
  final value = _item;
  if (value == null) return null;
  if (_item is EqualUnmodifiableMapView) return _item;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of BarcodeProduct
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BarcodeProductCopyWith<_BarcodeProduct> get copyWith => __$BarcodeProductCopyWithImpl<_BarcodeProduct>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BarcodeProductToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BarcodeProduct&&(identical(other.barcode, barcode) || other.barcode == barcode)&&(identical(other.imageBase64, imageBase64) || other.imageBase64 == imageBase64)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.manufacturer, manufacturer) || other.manufacturer == manufacturer)&&(identical(other.modelNumber, modelNumber) || other.modelNumber == modelNumber)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.searchEngineName, searchEngineName) || other.searchEngineName == searchEngineName)&&const DeepCollectionEquality().equals(other.item, _item));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,barcode,imageBase64,imageUrl,manufacturer,modelNumber,notes,searchEngineName,const DeepCollectionEquality().hash(_item));
}

@override
String toString() {
    return 'BarcodeProduct(barcode: $barcode, imageBase64: $imageBase64, imageUrl: $imageUrl, manufacturer: $manufacturer, modelNumber: $modelNumber, notes: $notes, searchEngineName: $searchEngineName, item: $item)';
}


}

/// @nodoc
abstract mixin class _$BarcodeProductCopyWith<$Res> implements $BarcodeProductCopyWith<$Res> {
  factory _$BarcodeProductCopyWith(_BarcodeProduct value, $Res Function(_BarcodeProduct) _then) = __$BarcodeProductCopyWithImpl;
@override @useResult
$Res call({
 String? barcode, String? imageBase64,@JsonKey(name: 'imageURL') String? imageUrl, String? manufacturer, String? modelNumber, String? notes,@JsonKey(name: 'search_engine_name') String? searchEngineName,@JsonKey(includeIfNull: false) Map<String, dynamic>? item
});




}
/// @nodoc
class __$BarcodeProductCopyWithImpl<$Res>
    implements _$BarcodeProductCopyWith<$Res> {
  __$BarcodeProductCopyWithImpl(this._self, this._then);

  final _BarcodeProduct _self;
  final $Res Function(_BarcodeProduct) _then;

/// Create a copy of BarcodeProduct
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? barcode = freezed,Object? imageBase64 = freezed,Object? imageUrl = freezed,Object? manufacturer = freezed,Object? modelNumber = freezed,Object? notes = freezed,Object? searchEngineName = freezed,Object? item = freezed,}) {
  return _then(_BarcodeProduct(
barcode: freezed == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as String?,imageBase64: freezed == imageBase64 ? _self.imageBase64 : imageBase64 // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,manufacturer: freezed == manufacturer ? _self.manufacturer : manufacturer // ignore: cast_nullable_to_non_nullable
as String?,modelNumber: freezed == modelNumber ? _self.modelNumber : modelNumber // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,searchEngineName: freezed == searchEngineName ? _self.searchEngineName : searchEngineName // ignore: cast_nullable_to_non_nullable
as String?,item: freezed == item ? _self._item : item // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}


/// @nodoc
mixin _$ActiveLendingResponse {

 int get count; List<LendingRecord> get items;
/// Create a copy of ActiveLendingResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActiveLendingResponseCopyWith<ActiveLendingResponse> get copyWith => _$ActiveLendingResponseCopyWithImpl<ActiveLendingResponse>(this as ActiveLendingResponse, _$identity);

  /// Serializes this ActiveLendingResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ActiveLendingResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActiveLendingResponse&&(identical(other.count, _this.count) || other.count == _this.count)&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ActiveLendingResponse;
  return Object.hash(runtimeType,_this.count,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as ActiveLendingResponse;
  return 'ActiveLendingResponse(count: ${_this.count}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $ActiveLendingResponseCopyWith<$Res>  {
  factory $ActiveLendingResponseCopyWith(ActiveLendingResponse value, $Res Function(ActiveLendingResponse) _then) = _$ActiveLendingResponseCopyWithImpl;
@useResult
$Res call({
 int count, List<LendingRecord> items
});




}
/// @nodoc
class _$ActiveLendingResponseCopyWithImpl<$Res>
    implements $ActiveLendingResponseCopyWith<$Res> {
  _$ActiveLendingResponseCopyWithImpl(this._self, this._then);

  final ActiveLendingResponse _self;
  final $Res Function(ActiveLendingResponse) _then;

/// Create a copy of ActiveLendingResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,Object? items = null,}) {
  return _then(ActiveLendingResponse(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<LendingRecord>,
  ));
}

}


/// Adds pattern-matching-related methods to [ActiveLendingResponse].
extension ActiveLendingResponsePatterns on ActiveLendingResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActiveLendingResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActiveLendingResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActiveLendingResponse value)  $default,){
final _that = this;
switch (_that) {
case _ActiveLendingResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActiveLendingResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ActiveLendingResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count,  List<LendingRecord> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActiveLendingResponse() when $default != null:
return $default(_that.count,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count,  List<LendingRecord> items)  $default,) {final _that = this;
switch (_that) {
case _ActiveLendingResponse():
return $default(_that.count,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count,  List<LendingRecord> items)?  $default,) {final _that = this;
switch (_that) {
case _ActiveLendingResponse() when $default != null:
return $default(_that.count,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ActiveLendingResponse implements ActiveLendingResponse {
  const _ActiveLendingResponse({this.count = 0,  List<LendingRecord> items = const <LendingRecord>[]}): _items = items;
  factory _ActiveLendingResponse.fromJson(Map<String, dynamic> json) => _$ActiveLendingResponseFromJson(json);

@override@JsonKey() final  int count;
 final  List<LendingRecord> _items;
@override@JsonKey() List<LendingRecord> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of ActiveLendingResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActiveLendingResponseCopyWith<_ActiveLendingResponse> get copyWith => __$ActiveLendingResponseCopyWithImpl<_ActiveLendingResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ActiveLendingResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActiveLendingResponse&&(identical(other.count, count) || other.count == count)&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,count,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'ActiveLendingResponse(count: $count, items: $items)';
}


}

/// @nodoc
abstract mixin class _$ActiveLendingResponseCopyWith<$Res> implements $ActiveLendingResponseCopyWith<$Res> {
  factory _$ActiveLendingResponseCopyWith(_ActiveLendingResponse value, $Res Function(_ActiveLendingResponse) _then) = __$ActiveLendingResponseCopyWithImpl;
@override @useResult
$Res call({
 int count, List<LendingRecord> items
});




}
/// @nodoc
class __$ActiveLendingResponseCopyWithImpl<$Res>
    implements _$ActiveLendingResponseCopyWith<$Res> {
  __$ActiveLendingResponseCopyWithImpl(this._self, this._then);

  final _ActiveLendingResponse _self;
  final $Res Function(_ActiveLendingResponse) _then;

/// Create a copy of ActiveLendingResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,Object? items = null,}) {
  return _then(_ActiveLendingResponse(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<LendingRecord>,
  ));
}


}

// dart format on
