// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'location_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LocationRelationSummary {

 String get id; String get name;
/// Create a copy of LocationRelationSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocationRelationSummaryCopyWith<LocationRelationSummary> get copyWith => _$LocationRelationSummaryCopyWithImpl<LocationRelationSummary>(this as LocationRelationSummary, _$identity);

  /// Serializes this LocationRelationSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LocationRelationSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationRelationSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LocationRelationSummary;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as LocationRelationSummary;
  return 'LocationRelationSummary(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $LocationRelationSummaryCopyWith<$Res>  {
  factory $LocationRelationSummaryCopyWith(LocationRelationSummary value, $Res Function(LocationRelationSummary) _then) = _$LocationRelationSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class _$LocationRelationSummaryCopyWithImpl<$Res>
    implements $LocationRelationSummaryCopyWith<$Res> {
  _$LocationRelationSummaryCopyWithImpl(this._self, this._then);

  final LocationRelationSummary _self;
  final $Res Function(LocationRelationSummary) _then;

/// Create a copy of LocationRelationSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(LocationRelationSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LocationRelationSummary].
extension LocationRelationSummaryPatterns on LocationRelationSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocationRelationSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocationRelationSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocationRelationSummary value)  $default,){
final _that = this;
switch (_that) {
case _LocationRelationSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocationRelationSummary value)?  $default,){
final _that = this;
switch (_that) {
case _LocationRelationSummary() when $default != null:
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
case _LocationRelationSummary() when $default != null:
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
case _LocationRelationSummary():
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
case _LocationRelationSummary() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LocationRelationSummary implements LocationRelationSummary {
  const _LocationRelationSummary({required this.id, required this.name});
  factory _LocationRelationSummary.fromJson(Map<String, dynamic> json) => _$LocationRelationSummaryFromJson(json);

@override final  String id;
@override final  String name;

/// Create a copy of LocationRelationSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocationRelationSummaryCopyWith<_LocationRelationSummary> get copyWith => __$LocationRelationSummaryCopyWithImpl<_LocationRelationSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LocationRelationSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocationRelationSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'LocationRelationSummary(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$LocationRelationSummaryCopyWith<$Res> implements $LocationRelationSummaryCopyWith<$Res> {
  factory _$LocationRelationSummaryCopyWith(_LocationRelationSummary value, $Res Function(_LocationRelationSummary) _then) = __$LocationRelationSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class __$LocationRelationSummaryCopyWithImpl<$Res>
    implements _$LocationRelationSummaryCopyWith<$Res> {
  __$LocationRelationSummaryCopyWithImpl(this._self, this._then);

  final _LocationRelationSummary _self;
  final $Res Function(_LocationRelationSummary) _then;

/// Create a copy of LocationRelationSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_LocationRelationSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$LocationSummary {

 String get id; String get name; String? get description; DateTime get createdAt; DateTime get updatedAt; LocationRelationSummary? get parent; List<LocationRelationSummary> get children;/// Live (not trashed/archived) items stored directly here.
 int get itemCount;/// [itemCount] plus the items in every sub-location.
 int get itemCountRecursive;/// Sum of the direct items' quantities.
 int get totalQuantity; num? get totalPrice; List<String> get itemTypes; List<String> get assignedModules;
/// Create a copy of LocationSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocationSummaryCopyWith<LocationSummary> get copyWith => _$LocationSummaryCopyWithImpl<LocationSummary>(this as LocationSummary, _$identity);

  /// Serializes this LocationSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LocationSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.parent, _this.parent) || other.parent == _this.parent)&&const DeepCollectionEquality().equals(other.children, _this.children)&&(identical(other.itemCount, _this.itemCount) || other.itemCount == _this.itemCount)&&(identical(other.itemCountRecursive, _this.itemCountRecursive) || other.itemCountRecursive == _this.itemCountRecursive)&&(identical(other.totalQuantity, _this.totalQuantity) || other.totalQuantity == _this.totalQuantity)&&(identical(other.totalPrice, _this.totalPrice) || other.totalPrice == _this.totalPrice)&&const DeepCollectionEquality().equals(other.itemTypes, _this.itemTypes)&&const DeepCollectionEquality().equals(other.assignedModules, _this.assignedModules));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LocationSummary;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.createdAt,_this.updatedAt,_this.parent,const DeepCollectionEquality().hash(_this.children),_this.itemCount,_this.itemCountRecursive,_this.totalQuantity,_this.totalPrice,const DeepCollectionEquality().hash(_this.itemTypes),const DeepCollectionEquality().hash(_this.assignedModules));
}

@override
String toString() {
  final _this = this as LocationSummary;
  return 'LocationSummary(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, parent: ${_this.parent}, children: ${_this.children}, itemCount: ${_this.itemCount}, itemCountRecursive: ${_this.itemCountRecursive}, totalQuantity: ${_this.totalQuantity}, totalPrice: ${_this.totalPrice}, itemTypes: ${_this.itemTypes}, assignedModules: ${_this.assignedModules})';
}


}

/// @nodoc
abstract mixin class $LocationSummaryCopyWith<$Res>  {
  factory $LocationSummaryCopyWith(LocationSummary value, $Res Function(LocationSummary) _then) = _$LocationSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? description, DateTime createdAt, DateTime updatedAt, LocationRelationSummary? parent, List<LocationRelationSummary> children, int itemCount, int itemCountRecursive, int totalQuantity, num? totalPrice, List<String> itemTypes, List<String> assignedModules
});


$LocationRelationSummaryCopyWith<$Res>? get parent;

}
/// @nodoc
class _$LocationSummaryCopyWithImpl<$Res>
    implements $LocationSummaryCopyWith<$Res> {
  _$LocationSummaryCopyWithImpl(this._self, this._then);

  final LocationSummary _self;
  final $Res Function(LocationSummary) _then;

/// Create a copy of LocationSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? createdAt = null,Object? updatedAt = null,Object? parent = freezed,Object? children = null,Object? itemCount = null,Object? itemCountRecursive = null,Object? totalQuantity = null,Object? totalPrice = freezed,Object? itemTypes = null,Object? assignedModules = null,}) {
  return _then(LocationSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,parent: freezed == parent ? _self.parent : parent // ignore: cast_nullable_to_non_nullable
as LocationRelationSummary?,children: null == children ? _self.children : children // ignore: cast_nullable_to_non_nullable
as List<LocationRelationSummary>,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,itemCountRecursive: null == itemCountRecursive ? _self.itemCountRecursive : itemCountRecursive // ignore: cast_nullable_to_non_nullable
as int,totalQuantity: null == totalQuantity ? _self.totalQuantity : totalQuantity // ignore: cast_nullable_to_non_nullable
as int,totalPrice: freezed == totalPrice ? _self.totalPrice : totalPrice // ignore: cast_nullable_to_non_nullable
as num?,itemTypes: null == itemTypes ? _self.itemTypes : itemTypes // ignore: cast_nullable_to_non_nullable
as List<String>,assignedModules: null == assignedModules ? _self.assignedModules : assignedModules // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}
/// Create a copy of LocationSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocationRelationSummaryCopyWith<$Res>? get parent {
    if (_self.parent == null) {
    return null;
  }

  return $LocationRelationSummaryCopyWith<$Res>(_self.parent!, (value) {
    return _then(_self.copyWith(parent: value));
  });
}
}


/// Adds pattern-matching-related methods to [LocationSummary].
extension LocationSummaryPatterns on LocationSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocationSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocationSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocationSummary value)  $default,){
final _that = this;
switch (_that) {
case _LocationSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocationSummary value)?  $default,){
final _that = this;
switch (_that) {
case _LocationSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  DateTime createdAt,  DateTime updatedAt,  LocationRelationSummary? parent,  List<LocationRelationSummary> children,  int itemCount,  int itemCountRecursive,  int totalQuantity,  num? totalPrice,  List<String> itemTypes,  List<String> assignedModules)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocationSummary() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.createdAt,_that.updatedAt,_that.parent,_that.children,_that.itemCount,_that.itemCountRecursive,_that.totalQuantity,_that.totalPrice,_that.itemTypes,_that.assignedModules);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  DateTime createdAt,  DateTime updatedAt,  LocationRelationSummary? parent,  List<LocationRelationSummary> children,  int itemCount,  int itemCountRecursive,  int totalQuantity,  num? totalPrice,  List<String> itemTypes,  List<String> assignedModules)  $default,) {final _that = this;
switch (_that) {
case _LocationSummary():
return $default(_that.id,_that.name,_that.description,_that.createdAt,_that.updatedAt,_that.parent,_that.children,_that.itemCount,_that.itemCountRecursive,_that.totalQuantity,_that.totalPrice,_that.itemTypes,_that.assignedModules);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? description,  DateTime createdAt,  DateTime updatedAt,  LocationRelationSummary? parent,  List<LocationRelationSummary> children,  int itemCount,  int itemCountRecursive,  int totalQuantity,  num? totalPrice,  List<String> itemTypes,  List<String> assignedModules)?  $default,) {final _that = this;
switch (_that) {
case _LocationSummary() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.createdAt,_that.updatedAt,_that.parent,_that.children,_that.itemCount,_that.itemCountRecursive,_that.totalQuantity,_that.totalPrice,_that.itemTypes,_that.assignedModules);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LocationSummary implements LocationSummary {
  const _LocationSummary({required this.id, required this.name, this.description, required this.createdAt, required this.updatedAt, this.parent,  List<LocationRelationSummary> children = const <LocationRelationSummary>[], this.itemCount = 0, this.itemCountRecursive = 0, this.totalQuantity = 0, this.totalPrice,  List<String> itemTypes = const <String>[],  List<String> assignedModules = const <String>[]}): _children = children,_itemTypes = itemTypes,_assignedModules = assignedModules;
  factory _LocationSummary.fromJson(Map<String, dynamic> json) => _$LocationSummaryFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? description;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  LocationRelationSummary? parent;
 final  List<LocationRelationSummary> _children;
@override@JsonKey() List<LocationRelationSummary> get children {
  if (_children is EqualUnmodifiableListView) return _children;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_children);
}

/// Live (not trashed/archived) items stored directly here.
@override@JsonKey() final  int itemCount;
/// [itemCount] plus the items in every sub-location.
@override@JsonKey() final  int itemCountRecursive;
/// Sum of the direct items' quantities.
@override@JsonKey() final  int totalQuantity;
@override final  num? totalPrice;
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


/// Create a copy of LocationSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocationSummaryCopyWith<_LocationSummary> get copyWith => __$LocationSummaryCopyWithImpl<_LocationSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LocationSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocationSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.parent, parent) || other.parent == parent)&&const DeepCollectionEquality().equals(other.children, _children)&&(identical(other.itemCount, itemCount) || other.itemCount == itemCount)&&(identical(other.itemCountRecursive, itemCountRecursive) || other.itemCountRecursive == itemCountRecursive)&&(identical(other.totalQuantity, totalQuantity) || other.totalQuantity == totalQuantity)&&(identical(other.totalPrice, totalPrice) || other.totalPrice == totalPrice)&&const DeepCollectionEquality().equals(other.itemTypes, _itemTypes)&&const DeepCollectionEquality().equals(other.assignedModules, _assignedModules));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,createdAt,updatedAt,parent,const DeepCollectionEquality().hash(_children),itemCount,itemCountRecursive,totalQuantity,totalPrice,const DeepCollectionEquality().hash(_itemTypes),const DeepCollectionEquality().hash(_assignedModules));
}

@override
String toString() {
    return 'LocationSummary(id: $id, name: $name, description: $description, createdAt: $createdAt, updatedAt: $updatedAt, parent: $parent, children: $children, itemCount: $itemCount, itemCountRecursive: $itemCountRecursive, totalQuantity: $totalQuantity, totalPrice: $totalPrice, itemTypes: $itemTypes, assignedModules: $assignedModules)';
}


}

/// @nodoc
abstract mixin class _$LocationSummaryCopyWith<$Res> implements $LocationSummaryCopyWith<$Res> {
  factory _$LocationSummaryCopyWith(_LocationSummary value, $Res Function(_LocationSummary) _then) = __$LocationSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? description, DateTime createdAt, DateTime updatedAt, LocationRelationSummary? parent, List<LocationRelationSummary> children, int itemCount, int itemCountRecursive, int totalQuantity, num? totalPrice, List<String> itemTypes, List<String> assignedModules
});


@override $LocationRelationSummaryCopyWith<$Res>? get parent;

}
/// @nodoc
class __$LocationSummaryCopyWithImpl<$Res>
    implements _$LocationSummaryCopyWith<$Res> {
  __$LocationSummaryCopyWithImpl(this._self, this._then);

  final _LocationSummary _self;
  final $Res Function(_LocationSummary) _then;

/// Create a copy of LocationSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? createdAt = null,Object? updatedAt = null,Object? parent = freezed,Object? children = null,Object? itemCount = null,Object? itemCountRecursive = null,Object? totalQuantity = null,Object? totalPrice = freezed,Object? itemTypes = null,Object? assignedModules = null,}) {
  return _then(_LocationSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,parent: freezed == parent ? _self.parent : parent // ignore: cast_nullable_to_non_nullable
as LocationRelationSummary?,children: null == children ? _self._children : children // ignore: cast_nullable_to_non_nullable
as List<LocationRelationSummary>,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,itemCountRecursive: null == itemCountRecursive ? _self.itemCountRecursive : itemCountRecursive // ignore: cast_nullable_to_non_nullable
as int,totalQuantity: null == totalQuantity ? _self.totalQuantity : totalQuantity // ignore: cast_nullable_to_non_nullable
as int,totalPrice: freezed == totalPrice ? _self.totalPrice : totalPrice // ignore: cast_nullable_to_non_nullable
as num?,itemTypes: null == itemTypes ? _self._itemTypes : itemTypes // ignore: cast_nullable_to_non_nullable
as List<String>,assignedModules: null == assignedModules ? _self._assignedModules : assignedModules // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of LocationSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocationRelationSummaryCopyWith<$Res>? get parent {
    if (_self.parent == null) {
    return null;
  }

  return $LocationRelationSummaryCopyWith<$Res>(_self.parent!, (value) {
    return _then(_self.copyWith(parent: value));
  });
}
}


/// @nodoc
mixin _$LocationTreeApiNode {

 String get id; String get name; String? get description; String get type; List<LocationTreeApiNode> get children; List<String> get itemTypes; List<String> get assignedModules;
/// Create a copy of LocationTreeApiNode
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocationTreeApiNodeCopyWith<LocationTreeApiNode> get copyWith => _$LocationTreeApiNodeCopyWithImpl<LocationTreeApiNode>(this as LocationTreeApiNode, _$identity);

  /// Serializes this LocationTreeApiNode to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LocationTreeApiNode;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationTreeApiNode&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.type, _this.type) || other.type == _this.type)&&const DeepCollectionEquality().equals(other.children, _this.children)&&const DeepCollectionEquality().equals(other.itemTypes, _this.itemTypes)&&const DeepCollectionEquality().equals(other.assignedModules, _this.assignedModules));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LocationTreeApiNode;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.type,const DeepCollectionEquality().hash(_this.children),const DeepCollectionEquality().hash(_this.itemTypes),const DeepCollectionEquality().hash(_this.assignedModules));
}

@override
String toString() {
  final _this = this as LocationTreeApiNode;
  return 'LocationTreeApiNode(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, type: ${_this.type}, children: ${_this.children}, itemTypes: ${_this.itemTypes}, assignedModules: ${_this.assignedModules})';
}


}

/// @nodoc
abstract mixin class $LocationTreeApiNodeCopyWith<$Res>  {
  factory $LocationTreeApiNodeCopyWith(LocationTreeApiNode value, $Res Function(LocationTreeApiNode) _then) = _$LocationTreeApiNodeCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? description, String type, List<LocationTreeApiNode> children, List<String> itemTypes, List<String> assignedModules
});




}
/// @nodoc
class _$LocationTreeApiNodeCopyWithImpl<$Res>
    implements $LocationTreeApiNodeCopyWith<$Res> {
  _$LocationTreeApiNodeCopyWithImpl(this._self, this._then);

  final LocationTreeApiNode _self;
  final $Res Function(LocationTreeApiNode) _then;

/// Create a copy of LocationTreeApiNode
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? type = null,Object? children = null,Object? itemTypes = null,Object? assignedModules = null,}) {
  return _then(LocationTreeApiNode(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,children: null == children ? _self.children : children // ignore: cast_nullable_to_non_nullable
as List<LocationTreeApiNode>,itemTypes: null == itemTypes ? _self.itemTypes : itemTypes // ignore: cast_nullable_to_non_nullable
as List<String>,assignedModules: null == assignedModules ? _self.assignedModules : assignedModules // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [LocationTreeApiNode].
extension LocationTreeApiNodePatterns on LocationTreeApiNode {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocationTreeApiNode value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocationTreeApiNode() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocationTreeApiNode value)  $default,){
final _that = this;
switch (_that) {
case _LocationTreeApiNode():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocationTreeApiNode value)?  $default,){
final _that = this;
switch (_that) {
case _LocationTreeApiNode() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  String type,  List<LocationTreeApiNode> children,  List<String> itemTypes,  List<String> assignedModules)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocationTreeApiNode() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.type,_that.children,_that.itemTypes,_that.assignedModules);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  String type,  List<LocationTreeApiNode> children,  List<String> itemTypes,  List<String> assignedModules)  $default,) {final _that = this;
switch (_that) {
case _LocationTreeApiNode():
return $default(_that.id,_that.name,_that.description,_that.type,_that.children,_that.itemTypes,_that.assignedModules);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? description,  String type,  List<LocationTreeApiNode> children,  List<String> itemTypes,  List<String> assignedModules)?  $default,) {final _that = this;
switch (_that) {
case _LocationTreeApiNode() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.type,_that.children,_that.itemTypes,_that.assignedModules);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LocationTreeApiNode implements LocationTreeApiNode {
  const _LocationTreeApiNode({required this.id, required this.name, this.description, required this.type,  List<LocationTreeApiNode> children = const <LocationTreeApiNode>[],  List<String> itemTypes = const <String>[],  List<String> assignedModules = const <String>[]}): _children = children,_itemTypes = itemTypes,_assignedModules = assignedModules;
  factory _LocationTreeApiNode.fromJson(Map<String, dynamic> json) => _$LocationTreeApiNodeFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? description;
@override final  String type;
 final  List<LocationTreeApiNode> _children;
@override@JsonKey() List<LocationTreeApiNode> get children {
  if (_children is EqualUnmodifiableListView) return _children;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_children);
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


/// Create a copy of LocationTreeApiNode
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocationTreeApiNodeCopyWith<_LocationTreeApiNode> get copyWith => __$LocationTreeApiNodeCopyWithImpl<_LocationTreeApiNode>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LocationTreeApiNodeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocationTreeApiNode&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.children, _children)&&const DeepCollectionEquality().equals(other.itemTypes, _itemTypes)&&const DeepCollectionEquality().equals(other.assignedModules, _assignedModules));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,type,const DeepCollectionEquality().hash(_children),const DeepCollectionEquality().hash(_itemTypes),const DeepCollectionEquality().hash(_assignedModules));
}

@override
String toString() {
    return 'LocationTreeApiNode(id: $id, name: $name, description: $description, type: $type, children: $children, itemTypes: $itemTypes, assignedModules: $assignedModules)';
}


}

/// @nodoc
abstract mixin class _$LocationTreeApiNodeCopyWith<$Res> implements $LocationTreeApiNodeCopyWith<$Res> {
  factory _$LocationTreeApiNodeCopyWith(_LocationTreeApiNode value, $Res Function(_LocationTreeApiNode) _then) = __$LocationTreeApiNodeCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? description, String type, List<LocationTreeApiNode> children, List<String> itemTypes, List<String> assignedModules
});




}
/// @nodoc
class __$LocationTreeApiNodeCopyWithImpl<$Res>
    implements _$LocationTreeApiNodeCopyWith<$Res> {
  __$LocationTreeApiNodeCopyWithImpl(this._self, this._then);

  final _LocationTreeApiNode _self;
  final $Res Function(_LocationTreeApiNode) _then;

/// Create a copy of LocationTreeApiNode
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? type = null,Object? children = null,Object? itemTypes = null,Object? assignedModules = null,}) {
  return _then(_LocationTreeApiNode(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,children: null == children ? _self._children : children // ignore: cast_nullable_to_non_nullable
as List<LocationTreeApiNode>,itemTypes: null == itemTypes ? _self._itemTypes : itemTypes // ignore: cast_nullable_to_non_nullable
as List<String>,assignedModules: null == assignedModules ? _self._assignedModules : assignedModules // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$LocationTreeNode {

 String get id; String get name; String? get description; List<LocationTreeNode> get children; List<ItemTreeNode> get items; int get directItemCount; int get recursiveItemCount; List<String> get itemTypes; List<String> get assignedModules;
/// Create a copy of LocationTreeNode
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocationTreeNodeCopyWith<LocationTreeNode> get copyWith => _$LocationTreeNodeCopyWithImpl<LocationTreeNode>(this as LocationTreeNode, _$identity);

  /// Serializes this LocationTreeNode to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LocationTreeNode;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationTreeNode&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&const DeepCollectionEquality().equals(other.children, _this.children)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.directItemCount, _this.directItemCount) || other.directItemCount == _this.directItemCount)&&(identical(other.recursiveItemCount, _this.recursiveItemCount) || other.recursiveItemCount == _this.recursiveItemCount)&&const DeepCollectionEquality().equals(other.itemTypes, _this.itemTypes)&&const DeepCollectionEquality().equals(other.assignedModules, _this.assignedModules));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LocationTreeNode;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,const DeepCollectionEquality().hash(_this.children),const DeepCollectionEquality().hash(_this.items),_this.directItemCount,_this.recursiveItemCount,const DeepCollectionEquality().hash(_this.itemTypes),const DeepCollectionEquality().hash(_this.assignedModules));
}

@override
String toString() {
  final _this = this as LocationTreeNode;
  return 'LocationTreeNode(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, children: ${_this.children}, items: ${_this.items}, directItemCount: ${_this.directItemCount}, recursiveItemCount: ${_this.recursiveItemCount}, itemTypes: ${_this.itemTypes}, assignedModules: ${_this.assignedModules})';
}


}

/// @nodoc
abstract mixin class $LocationTreeNodeCopyWith<$Res>  {
  factory $LocationTreeNodeCopyWith(LocationTreeNode value, $Res Function(LocationTreeNode) _then) = _$LocationTreeNodeCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? description, List<LocationTreeNode> children, List<ItemTreeNode> items, int directItemCount, int recursiveItemCount, List<String> itemTypes, List<String> assignedModules
});




}
/// @nodoc
class _$LocationTreeNodeCopyWithImpl<$Res>
    implements $LocationTreeNodeCopyWith<$Res> {
  _$LocationTreeNodeCopyWithImpl(this._self, this._then);

  final LocationTreeNode _self;
  final $Res Function(LocationTreeNode) _then;

/// Create a copy of LocationTreeNode
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? children = null,Object? items = null,Object? directItemCount = null,Object? recursiveItemCount = null,Object? itemTypes = null,Object? assignedModules = null,}) {
  return _then(LocationTreeNode(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,children: null == children ? _self.children : children // ignore: cast_nullable_to_non_nullable
as List<LocationTreeNode>,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ItemTreeNode>,directItemCount: null == directItemCount ? _self.directItemCount : directItemCount // ignore: cast_nullable_to_non_nullable
as int,recursiveItemCount: null == recursiveItemCount ? _self.recursiveItemCount : recursiveItemCount // ignore: cast_nullable_to_non_nullable
as int,itemTypes: null == itemTypes ? _self.itemTypes : itemTypes // ignore: cast_nullable_to_non_nullable
as List<String>,assignedModules: null == assignedModules ? _self.assignedModules : assignedModules // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [LocationTreeNode].
extension LocationTreeNodePatterns on LocationTreeNode {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocationTreeNode value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocationTreeNode() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocationTreeNode value)  $default,){
final _that = this;
switch (_that) {
case _LocationTreeNode():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocationTreeNode value)?  $default,){
final _that = this;
switch (_that) {
case _LocationTreeNode() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  List<LocationTreeNode> children,  List<ItemTreeNode> items,  int directItemCount,  int recursiveItemCount,  List<String> itemTypes,  List<String> assignedModules)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocationTreeNode() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.children,_that.items,_that.directItemCount,_that.recursiveItemCount,_that.itemTypes,_that.assignedModules);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  List<LocationTreeNode> children,  List<ItemTreeNode> items,  int directItemCount,  int recursiveItemCount,  List<String> itemTypes,  List<String> assignedModules)  $default,) {final _that = this;
switch (_that) {
case _LocationTreeNode():
return $default(_that.id,_that.name,_that.description,_that.children,_that.items,_that.directItemCount,_that.recursiveItemCount,_that.itemTypes,_that.assignedModules);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? description,  List<LocationTreeNode> children,  List<ItemTreeNode> items,  int directItemCount,  int recursiveItemCount,  List<String> itemTypes,  List<String> assignedModules)?  $default,) {final _that = this;
switch (_that) {
case _LocationTreeNode() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.children,_that.items,_that.directItemCount,_that.recursiveItemCount,_that.itemTypes,_that.assignedModules);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LocationTreeNode implements LocationTreeNode {
  const _LocationTreeNode({required this.id, required this.name, this.description,  List<LocationTreeNode> children = const <LocationTreeNode>[],  List<ItemTreeNode> items = const <ItemTreeNode>[], this.directItemCount = 0, this.recursiveItemCount = 0,  List<String> itemTypes = const <String>[],  List<String> assignedModules = const <String>[]}): _children = children,_items = items,_itemTypes = itemTypes,_assignedModules = assignedModules;
  factory _LocationTreeNode.fromJson(Map<String, dynamic> json) => _$LocationTreeNodeFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? description;
 final  List<LocationTreeNode> _children;
@override@JsonKey() List<LocationTreeNode> get children {
  if (_children is EqualUnmodifiableListView) return _children;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_children);
}

 final  List<ItemTreeNode> _items;
@override@JsonKey() List<ItemTreeNode> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  int directItemCount;
@override@JsonKey() final  int recursiveItemCount;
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


/// Create a copy of LocationTreeNode
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocationTreeNodeCopyWith<_LocationTreeNode> get copyWith => __$LocationTreeNodeCopyWithImpl<_LocationTreeNode>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LocationTreeNodeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocationTreeNode&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.children, _children)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.directItemCount, directItemCount) || other.directItemCount == directItemCount)&&(identical(other.recursiveItemCount, recursiveItemCount) || other.recursiveItemCount == recursiveItemCount)&&const DeepCollectionEquality().equals(other.itemTypes, _itemTypes)&&const DeepCollectionEquality().equals(other.assignedModules, _assignedModules));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,const DeepCollectionEquality().hash(_children),const DeepCollectionEquality().hash(_items),directItemCount,recursiveItemCount,const DeepCollectionEquality().hash(_itemTypes),const DeepCollectionEquality().hash(_assignedModules));
}

@override
String toString() {
    return 'LocationTreeNode(id: $id, name: $name, description: $description, children: $children, items: $items, directItemCount: $directItemCount, recursiveItemCount: $recursiveItemCount, itemTypes: $itemTypes, assignedModules: $assignedModules)';
}


}

/// @nodoc
abstract mixin class _$LocationTreeNodeCopyWith<$Res> implements $LocationTreeNodeCopyWith<$Res> {
  factory _$LocationTreeNodeCopyWith(_LocationTreeNode value, $Res Function(_LocationTreeNode) _then) = __$LocationTreeNodeCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? description, List<LocationTreeNode> children, List<ItemTreeNode> items, int directItemCount, int recursiveItemCount, List<String> itemTypes, List<String> assignedModules
});




}
/// @nodoc
class __$LocationTreeNodeCopyWithImpl<$Res>
    implements _$LocationTreeNodeCopyWith<$Res> {
  __$LocationTreeNodeCopyWithImpl(this._self, this._then);

  final _LocationTreeNode _self;
  final $Res Function(_LocationTreeNode) _then;

/// Create a copy of LocationTreeNode
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? children = null,Object? items = null,Object? directItemCount = null,Object? recursiveItemCount = null,Object? itemTypes = null,Object? assignedModules = null,}) {
  return _then(_LocationTreeNode(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,children: null == children ? _self._children : children // ignore: cast_nullable_to_non_nullable
as List<LocationTreeNode>,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ItemTreeNode>,directItemCount: null == directItemCount ? _self.directItemCount : directItemCount // ignore: cast_nullable_to_non_nullable
as int,recursiveItemCount: null == recursiveItemCount ? _self.recursiveItemCount : recursiveItemCount // ignore: cast_nullable_to_non_nullable
as int,itemTypes: null == itemTypes ? _self._itemTypes : itemTypes // ignore: cast_nullable_to_non_nullable
as List<String>,assignedModules: null == assignedModules ? _self._assignedModules : assignedModules // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$LocationCreateInput {

 String get name; String get description; String? get parentId; List<String> get itemTypes; List<String> get assignedModules;
/// Create a copy of LocationCreateInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocationCreateInputCopyWith<LocationCreateInput> get copyWith => _$LocationCreateInputCopyWithImpl<LocationCreateInput>(this as LocationCreateInput, _$identity);

  /// Serializes this LocationCreateInput to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LocationCreateInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationCreateInput&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.parentId, _this.parentId) || other.parentId == _this.parentId)&&const DeepCollectionEquality().equals(other.itemTypes, _this.itemTypes)&&const DeepCollectionEquality().equals(other.assignedModules, _this.assignedModules));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LocationCreateInput;
  return Object.hash(runtimeType,_this.name,_this.description,_this.parentId,const DeepCollectionEquality().hash(_this.itemTypes),const DeepCollectionEquality().hash(_this.assignedModules));
}

@override
String toString() {
  final _this = this as LocationCreateInput;
  return 'LocationCreateInput(name: ${_this.name}, description: ${_this.description}, parentId: ${_this.parentId}, itemTypes: ${_this.itemTypes}, assignedModules: ${_this.assignedModules})';
}


}

/// @nodoc
abstract mixin class $LocationCreateInputCopyWith<$Res>  {
  factory $LocationCreateInputCopyWith(LocationCreateInput value, $Res Function(LocationCreateInput) _then) = _$LocationCreateInputCopyWithImpl;
@useResult
$Res call({
 String name, String description, String? parentId, List<String> itemTypes, List<String> assignedModules
});




}
/// @nodoc
class _$LocationCreateInputCopyWithImpl<$Res>
    implements $LocationCreateInputCopyWith<$Res> {
  _$LocationCreateInputCopyWithImpl(this._self, this._then);

  final LocationCreateInput _self;
  final $Res Function(LocationCreateInput) _then;

/// Create a copy of LocationCreateInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = null,Object? parentId = freezed,Object? itemTypes = null,Object? assignedModules = null,}) {
  return _then(LocationCreateInput(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String?,itemTypes: null == itemTypes ? _self.itemTypes : itemTypes // ignore: cast_nullable_to_non_nullable
as List<String>,assignedModules: null == assignedModules ? _self.assignedModules : assignedModules // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [LocationCreateInput].
extension LocationCreateInputPatterns on LocationCreateInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocationCreateInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocationCreateInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocationCreateInput value)  $default,){
final _that = this;
switch (_that) {
case _LocationCreateInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocationCreateInput value)?  $default,){
final _that = this;
switch (_that) {
case _LocationCreateInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String description,  String? parentId,  List<String> itemTypes,  List<String> assignedModules)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocationCreateInput() when $default != null:
return $default(_that.name,_that.description,_that.parentId,_that.itemTypes,_that.assignedModules);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String description,  String? parentId,  List<String> itemTypes,  List<String> assignedModules)  $default,) {final _that = this;
switch (_that) {
case _LocationCreateInput():
return $default(_that.name,_that.description,_that.parentId,_that.itemTypes,_that.assignedModules);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String description,  String? parentId,  List<String> itemTypes,  List<String> assignedModules)?  $default,) {final _that = this;
switch (_that) {
case _LocationCreateInput() when $default != null:
return $default(_that.name,_that.description,_that.parentId,_that.itemTypes,_that.assignedModules);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LocationCreateInput implements LocationCreateInput {
  const _LocationCreateInput({required this.name, this.description = '', this.parentId,  List<String> itemTypes = const <String>[],  List<String> assignedModules = const <String>[]}): _itemTypes = itemTypes,_assignedModules = assignedModules;
  factory _LocationCreateInput.fromJson(Map<String, dynamic> json) => _$LocationCreateInputFromJson(json);

@override final  String name;
@override@JsonKey() final  String description;
@override final  String? parentId;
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


/// Create a copy of LocationCreateInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocationCreateInputCopyWith<_LocationCreateInput> get copyWith => __$LocationCreateInputCopyWithImpl<_LocationCreateInput>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LocationCreateInputToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocationCreateInput&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.parentId, parentId) || other.parentId == parentId)&&const DeepCollectionEquality().equals(other.itemTypes, _itemTypes)&&const DeepCollectionEquality().equals(other.assignedModules, _assignedModules));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,description,parentId,const DeepCollectionEquality().hash(_itemTypes),const DeepCollectionEquality().hash(_assignedModules));
}

@override
String toString() {
    return 'LocationCreateInput(name: $name, description: $description, parentId: $parentId, itemTypes: $itemTypes, assignedModules: $assignedModules)';
}


}

/// @nodoc
abstract mixin class _$LocationCreateInputCopyWith<$Res> implements $LocationCreateInputCopyWith<$Res> {
  factory _$LocationCreateInputCopyWith(_LocationCreateInput value, $Res Function(_LocationCreateInput) _then) = __$LocationCreateInputCopyWithImpl;
@override @useResult
$Res call({
 String name, String description, String? parentId, List<String> itemTypes, List<String> assignedModules
});




}
/// @nodoc
class __$LocationCreateInputCopyWithImpl<$Res>
    implements _$LocationCreateInputCopyWith<$Res> {
  __$LocationCreateInputCopyWithImpl(this._self, this._then);

  final _LocationCreateInput _self;
  final $Res Function(_LocationCreateInput) _then;

/// Create a copy of LocationCreateInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = null,Object? parentId = freezed,Object? itemTypes = null,Object? assignedModules = null,}) {
  return _then(_LocationCreateInput(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String?,itemTypes: null == itemTypes ? _self._itemTypes : itemTypes // ignore: cast_nullable_to_non_nullable
as List<String>,assignedModules: null == assignedModules ? _self._assignedModules : assignedModules // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$LocationUpdateInput {

 String get name;/// Null leaves the stored description untouched (the PUT omits it).
 String? get description; String? get parentId; List<String> get itemTypes; List<String> get assignedModules;
/// Create a copy of LocationUpdateInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocationUpdateInputCopyWith<LocationUpdateInput> get copyWith => _$LocationUpdateInputCopyWithImpl<LocationUpdateInput>(this as LocationUpdateInput, _$identity);

  /// Serializes this LocationUpdateInput to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LocationUpdateInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationUpdateInput&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.parentId, _this.parentId) || other.parentId == _this.parentId)&&const DeepCollectionEquality().equals(other.itemTypes, _this.itemTypes)&&const DeepCollectionEquality().equals(other.assignedModules, _this.assignedModules));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LocationUpdateInput;
  return Object.hash(runtimeType,_this.name,_this.description,_this.parentId,const DeepCollectionEquality().hash(_this.itemTypes),const DeepCollectionEquality().hash(_this.assignedModules));
}

@override
String toString() {
  final _this = this as LocationUpdateInput;
  return 'LocationUpdateInput(name: ${_this.name}, description: ${_this.description}, parentId: ${_this.parentId}, itemTypes: ${_this.itemTypes}, assignedModules: ${_this.assignedModules})';
}


}

/// @nodoc
abstract mixin class $LocationUpdateInputCopyWith<$Res>  {
  factory $LocationUpdateInputCopyWith(LocationUpdateInput value, $Res Function(LocationUpdateInput) _then) = _$LocationUpdateInputCopyWithImpl;
@useResult
$Res call({
 String name, String? description, String? parentId, List<String> itemTypes, List<String> assignedModules
});




}
/// @nodoc
class _$LocationUpdateInputCopyWithImpl<$Res>
    implements $LocationUpdateInputCopyWith<$Res> {
  _$LocationUpdateInputCopyWithImpl(this._self, this._then);

  final LocationUpdateInput _self;
  final $Res Function(LocationUpdateInput) _then;

/// Create a copy of LocationUpdateInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = freezed,Object? parentId = freezed,Object? itemTypes = null,Object? assignedModules = null,}) {
  return _then(LocationUpdateInput(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String?,itemTypes: null == itemTypes ? _self.itemTypes : itemTypes // ignore: cast_nullable_to_non_nullable
as List<String>,assignedModules: null == assignedModules ? _self.assignedModules : assignedModules // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [LocationUpdateInput].
extension LocationUpdateInputPatterns on LocationUpdateInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocationUpdateInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocationUpdateInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocationUpdateInput value)  $default,){
final _that = this;
switch (_that) {
case _LocationUpdateInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocationUpdateInput value)?  $default,){
final _that = this;
switch (_that) {
case _LocationUpdateInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String? description,  String? parentId,  List<String> itemTypes,  List<String> assignedModules)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocationUpdateInput() when $default != null:
return $default(_that.name,_that.description,_that.parentId,_that.itemTypes,_that.assignedModules);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String? description,  String? parentId,  List<String> itemTypes,  List<String> assignedModules)  $default,) {final _that = this;
switch (_that) {
case _LocationUpdateInput():
return $default(_that.name,_that.description,_that.parentId,_that.itemTypes,_that.assignedModules);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String? description,  String? parentId,  List<String> itemTypes,  List<String> assignedModules)?  $default,) {final _that = this;
switch (_that) {
case _LocationUpdateInput() when $default != null:
return $default(_that.name,_that.description,_that.parentId,_that.itemTypes,_that.assignedModules);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LocationUpdateInput implements LocationUpdateInput {
  const _LocationUpdateInput({required this.name, this.description, this.parentId,  List<String> itemTypes = const <String>[],  List<String> assignedModules = const <String>[]}): _itemTypes = itemTypes,_assignedModules = assignedModules;
  factory _LocationUpdateInput.fromJson(Map<String, dynamic> json) => _$LocationUpdateInputFromJson(json);

@override final  String name;
/// Null leaves the stored description untouched (the PUT omits it).
@override final  String? description;
@override final  String? parentId;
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


/// Create a copy of LocationUpdateInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocationUpdateInputCopyWith<_LocationUpdateInput> get copyWith => __$LocationUpdateInputCopyWithImpl<_LocationUpdateInput>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LocationUpdateInputToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocationUpdateInput&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.parentId, parentId) || other.parentId == parentId)&&const DeepCollectionEquality().equals(other.itemTypes, _itemTypes)&&const DeepCollectionEquality().equals(other.assignedModules, _assignedModules));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,description,parentId,const DeepCollectionEquality().hash(_itemTypes),const DeepCollectionEquality().hash(_assignedModules));
}

@override
String toString() {
    return 'LocationUpdateInput(name: $name, description: $description, parentId: $parentId, itemTypes: $itemTypes, assignedModules: $assignedModules)';
}


}

/// @nodoc
abstract mixin class _$LocationUpdateInputCopyWith<$Res> implements $LocationUpdateInputCopyWith<$Res> {
  factory _$LocationUpdateInputCopyWith(_LocationUpdateInput value, $Res Function(_LocationUpdateInput) _then) = __$LocationUpdateInputCopyWithImpl;
@override @useResult
$Res call({
 String name, String? description, String? parentId, List<String> itemTypes, List<String> assignedModules
});




}
/// @nodoc
class __$LocationUpdateInputCopyWithImpl<$Res>
    implements _$LocationUpdateInputCopyWith<$Res> {
  __$LocationUpdateInputCopyWithImpl(this._self, this._then);

  final _LocationUpdateInput _self;
  final $Res Function(_LocationUpdateInput) _then;

/// Create a copy of LocationUpdateInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = freezed,Object? parentId = freezed,Object? itemTypes = null,Object? assignedModules = null,}) {
  return _then(_LocationUpdateInput(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String?,itemTypes: null == itemTypes ? _self._itemTypes : itemTypes // ignore: cast_nullable_to_non_nullable
as List<String>,assignedModules: null == assignedModules ? _self._assignedModules : assignedModules // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$ItemTreeNode {

 String get id; String get name;
/// Create a copy of ItemTreeNode
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemTreeNodeCopyWith<ItemTreeNode> get copyWith => _$ItemTreeNodeCopyWithImpl<ItemTreeNode>(this as ItemTreeNode, _$identity);

  /// Serializes this ItemTreeNode to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemTreeNode;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemTreeNode&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemTreeNode;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as ItemTreeNode;
  return 'ItemTreeNode(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $ItemTreeNodeCopyWith<$Res>  {
  factory $ItemTreeNodeCopyWith(ItemTreeNode value, $Res Function(ItemTreeNode) _then) = _$ItemTreeNodeCopyWithImpl;
@useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class _$ItemTreeNodeCopyWithImpl<$Res>
    implements $ItemTreeNodeCopyWith<$Res> {
  _$ItemTreeNodeCopyWithImpl(this._self, this._then);

  final ItemTreeNode _self;
  final $Res Function(ItemTreeNode) _then;

/// Create a copy of ItemTreeNode
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(ItemTreeNode(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemTreeNode].
extension ItemTreeNodePatterns on ItemTreeNode {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemTreeNode value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemTreeNode() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemTreeNode value)  $default,){
final _that = this;
switch (_that) {
case _ItemTreeNode():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemTreeNode value)?  $default,){
final _that = this;
switch (_that) {
case _ItemTreeNode() when $default != null:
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
case _ItemTreeNode() when $default != null:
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
case _ItemTreeNode():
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
case _ItemTreeNode() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemTreeNode implements ItemTreeNode {
  const _ItemTreeNode({required this.id, required this.name});
  factory _ItemTreeNode.fromJson(Map<String, dynamic> json) => _$ItemTreeNodeFromJson(json);

@override final  String id;
@override final  String name;

/// Create a copy of ItemTreeNode
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemTreeNodeCopyWith<_ItemTreeNode> get copyWith => __$ItemTreeNodeCopyWithImpl<_ItemTreeNode>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemTreeNodeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemTreeNode&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'ItemTreeNode(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$ItemTreeNodeCopyWith<$Res> implements $ItemTreeNodeCopyWith<$Res> {
  factory _$ItemTreeNodeCopyWith(_ItemTreeNode value, $Res Function(_ItemTreeNode) _then) = __$ItemTreeNodeCopyWithImpl;
@override @useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class __$ItemTreeNodeCopyWithImpl<$Res>
    implements _$ItemTreeNodeCopyWith<$Res> {
  __$ItemTreeNodeCopyWithImpl(this._self, this._then);

  final _ItemTreeNode _self;
  final $Res Function(_ItemTreeNode) _then;

/// Create a copy of ItemTreeNode
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_ItemTreeNode(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ItemTypeSpec {

 String get key; String get label;
/// Create a copy of ItemTypeSpec
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemTypeSpecCopyWith<ItemTypeSpec> get copyWith => _$ItemTypeSpecCopyWithImpl<ItemTypeSpec>(this as ItemTypeSpec, _$identity);

  /// Serializes this ItemTypeSpec to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemTypeSpec;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemTypeSpec&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.label, _this.label) || other.label == _this.label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemTypeSpec;
  return Object.hash(runtimeType,_this.key,_this.label);
}

@override
String toString() {
  final _this = this as ItemTypeSpec;
  return 'ItemTypeSpec(key: ${_this.key}, label: ${_this.label})';
}


}

/// @nodoc
abstract mixin class $ItemTypeSpecCopyWith<$Res>  {
  factory $ItemTypeSpecCopyWith(ItemTypeSpec value, $Res Function(ItemTypeSpec) _then) = _$ItemTypeSpecCopyWithImpl;
@useResult
$Res call({
 String key, String label
});




}
/// @nodoc
class _$ItemTypeSpecCopyWithImpl<$Res>
    implements $ItemTypeSpecCopyWith<$Res> {
  _$ItemTypeSpecCopyWithImpl(this._self, this._then);

  final ItemTypeSpec _self;
  final $Res Function(ItemTypeSpec) _then;

/// Create a copy of ItemTypeSpec
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? label = null,}) {
  return _then(ItemTypeSpec(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemTypeSpec].
extension ItemTypeSpecPatterns on ItemTypeSpec {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemTypeSpec value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemTypeSpec() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemTypeSpec value)  $default,){
final _that = this;
switch (_that) {
case _ItemTypeSpec():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemTypeSpec value)?  $default,){
final _that = this;
switch (_that) {
case _ItemTypeSpec() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String label)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemTypeSpec() when $default != null:
return $default(_that.key,_that.label);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String label)  $default,) {final _that = this;
switch (_that) {
case _ItemTypeSpec():
return $default(_that.key,_that.label);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String label)?  $default,) {final _that = this;
switch (_that) {
case _ItemTypeSpec() when $default != null:
return $default(_that.key,_that.label);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemTypeSpec implements ItemTypeSpec {
  const _ItemTypeSpec({required this.key, required this.label});
  factory _ItemTypeSpec.fromJson(Map<String, dynamic> json) => _$ItemTypeSpecFromJson(json);

@override final  String key;
@override final  String label;

/// Create a copy of ItemTypeSpec
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemTypeSpecCopyWith<_ItemTypeSpec> get copyWith => __$ItemTypeSpecCopyWithImpl<_ItemTypeSpec>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemTypeSpecToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemTypeSpec&&(identical(other.key, key) || other.key == key)&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,key,label);
}

@override
String toString() {
    return 'ItemTypeSpec(key: $key, label: $label)';
}


}

/// @nodoc
abstract mixin class _$ItemTypeSpecCopyWith<$Res> implements $ItemTypeSpecCopyWith<$Res> {
  factory _$ItemTypeSpecCopyWith(_ItemTypeSpec value, $Res Function(_ItemTypeSpec) _then) = __$ItemTypeSpecCopyWithImpl;
@override @useResult
$Res call({
 String key, String label
});




}
/// @nodoc
class __$ItemTypeSpecCopyWithImpl<$Res>
    implements _$ItemTypeSpecCopyWith<$Res> {
  __$ItemTypeSpecCopyWithImpl(this._self, this._then);

  final _ItemTypeSpec _self;
  final $Res Function(_ItemTypeSpec) _then;

/// Create a copy of ItemTypeSpec
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? label = null,}) {
  return _then(_ItemTypeSpec(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ItemTypeSpecGroup {

 String get moduleId; String get name; List<ItemTypeSpec> get types;
/// Create a copy of ItemTypeSpecGroup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemTypeSpecGroupCopyWith<ItemTypeSpecGroup> get copyWith => _$ItemTypeSpecGroupCopyWithImpl<ItemTypeSpecGroup>(this as ItemTypeSpecGroup, _$identity);

  /// Serializes this ItemTypeSpecGroup to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemTypeSpecGroup;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemTypeSpecGroup&&(identical(other.moduleId, _this.moduleId) || other.moduleId == _this.moduleId)&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.types, _this.types));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemTypeSpecGroup;
  return Object.hash(runtimeType,_this.moduleId,_this.name,const DeepCollectionEquality().hash(_this.types));
}

@override
String toString() {
  final _this = this as ItemTypeSpecGroup;
  return 'ItemTypeSpecGroup(moduleId: ${_this.moduleId}, name: ${_this.name}, types: ${_this.types})';
}


}

/// @nodoc
abstract mixin class $ItemTypeSpecGroupCopyWith<$Res>  {
  factory $ItemTypeSpecGroupCopyWith(ItemTypeSpecGroup value, $Res Function(ItemTypeSpecGroup) _then) = _$ItemTypeSpecGroupCopyWithImpl;
@useResult
$Res call({
 String moduleId, String name, List<ItemTypeSpec> types
});




}
/// @nodoc
class _$ItemTypeSpecGroupCopyWithImpl<$Res>
    implements $ItemTypeSpecGroupCopyWith<$Res> {
  _$ItemTypeSpecGroupCopyWithImpl(this._self, this._then);

  final ItemTypeSpecGroup _self;
  final $Res Function(ItemTypeSpecGroup) _then;

/// Create a copy of ItemTypeSpecGroup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? moduleId = null,Object? name = null,Object? types = null,}) {
  return _then(ItemTypeSpecGroup(
moduleId: null == moduleId ? _self.moduleId : moduleId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,types: null == types ? _self.types : types // ignore: cast_nullable_to_non_nullable
as List<ItemTypeSpec>,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemTypeSpecGroup].
extension ItemTypeSpecGroupPatterns on ItemTypeSpecGroup {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemTypeSpecGroup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemTypeSpecGroup() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemTypeSpecGroup value)  $default,){
final _that = this;
switch (_that) {
case _ItemTypeSpecGroup():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemTypeSpecGroup value)?  $default,){
final _that = this;
switch (_that) {
case _ItemTypeSpecGroup() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String moduleId,  String name,  List<ItemTypeSpec> types)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemTypeSpecGroup() when $default != null:
return $default(_that.moduleId,_that.name,_that.types);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String moduleId,  String name,  List<ItemTypeSpec> types)  $default,) {final _that = this;
switch (_that) {
case _ItemTypeSpecGroup():
return $default(_that.moduleId,_that.name,_that.types);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String moduleId,  String name,  List<ItemTypeSpec> types)?  $default,) {final _that = this;
switch (_that) {
case _ItemTypeSpecGroup() when $default != null:
return $default(_that.moduleId,_that.name,_that.types);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemTypeSpecGroup implements ItemTypeSpecGroup {
  const _ItemTypeSpecGroup({required this.moduleId, required this.name,  List<ItemTypeSpec> types = const <ItemTypeSpec>[]}): _types = types;
  factory _ItemTypeSpecGroup.fromJson(Map<String, dynamic> json) => _$ItemTypeSpecGroupFromJson(json);

@override final  String moduleId;
@override final  String name;
 final  List<ItemTypeSpec> _types;
@override@JsonKey() List<ItemTypeSpec> get types {
  if (_types is EqualUnmodifiableListView) return _types;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_types);
}


/// Create a copy of ItemTypeSpecGroup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemTypeSpecGroupCopyWith<_ItemTypeSpecGroup> get copyWith => __$ItemTypeSpecGroupCopyWithImpl<_ItemTypeSpecGroup>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemTypeSpecGroupToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemTypeSpecGroup&&(identical(other.moduleId, moduleId) || other.moduleId == moduleId)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.types, _types));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,moduleId,name,const DeepCollectionEquality().hash(_types));
}

@override
String toString() {
    return 'ItemTypeSpecGroup(moduleId: $moduleId, name: $name, types: $types)';
}


}

/// @nodoc
abstract mixin class _$ItemTypeSpecGroupCopyWith<$Res> implements $ItemTypeSpecGroupCopyWith<$Res> {
  factory _$ItemTypeSpecGroupCopyWith(_ItemTypeSpecGroup value, $Res Function(_ItemTypeSpecGroup) _then) = __$ItemTypeSpecGroupCopyWithImpl;
@override @useResult
$Res call({
 String moduleId, String name, List<ItemTypeSpec> types
});




}
/// @nodoc
class __$ItemTypeSpecGroupCopyWithImpl<$Res>
    implements _$ItemTypeSpecGroupCopyWith<$Res> {
  __$ItemTypeSpecGroupCopyWithImpl(this._self, this._then);

  final _ItemTypeSpecGroup _self;
  final $Res Function(_ItemTypeSpecGroup) _then;

/// Create a copy of ItemTypeSpecGroup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? moduleId = null,Object? name = null,Object? types = null,}) {
  return _then(_ItemTypeSpecGroup(
moduleId: null == moduleId ? _self.moduleId : moduleId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,types: null == types ? _self._types : types // ignore: cast_nullable_to_non_nullable
as List<ItemTypeSpec>,
  ));
}


}


/// @nodoc
mixin _$LocationCatalog {

 List<ItemTypeSpec> get core; List<ItemTypeSpecGroup> get modules;
/// Create a copy of LocationCatalog
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocationCatalogCopyWith<LocationCatalog> get copyWith => _$LocationCatalogCopyWithImpl<LocationCatalog>(this as LocationCatalog, _$identity);

  /// Serializes this LocationCatalog to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LocationCatalog;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationCatalog&&const DeepCollectionEquality().equals(other.core, _this.core)&&const DeepCollectionEquality().equals(other.modules, _this.modules));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LocationCatalog;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.core),const DeepCollectionEquality().hash(_this.modules));
}

@override
String toString() {
  final _this = this as LocationCatalog;
  return 'LocationCatalog(core: ${_this.core}, modules: ${_this.modules})';
}


}

/// @nodoc
abstract mixin class $LocationCatalogCopyWith<$Res>  {
  factory $LocationCatalogCopyWith(LocationCatalog value, $Res Function(LocationCatalog) _then) = _$LocationCatalogCopyWithImpl;
@useResult
$Res call({
 List<ItemTypeSpec> core, List<ItemTypeSpecGroup> modules
});




}
/// @nodoc
class _$LocationCatalogCopyWithImpl<$Res>
    implements $LocationCatalogCopyWith<$Res> {
  _$LocationCatalogCopyWithImpl(this._self, this._then);

  final LocationCatalog _self;
  final $Res Function(LocationCatalog) _then;

/// Create a copy of LocationCatalog
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? core = null,Object? modules = null,}) {
  return _then(LocationCatalog(
core: null == core ? _self.core : core // ignore: cast_nullable_to_non_nullable
as List<ItemTypeSpec>,modules: null == modules ? _self.modules : modules // ignore: cast_nullable_to_non_nullable
as List<ItemTypeSpecGroup>,
  ));
}

}


/// Adds pattern-matching-related methods to [LocationCatalog].
extension LocationCatalogPatterns on LocationCatalog {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocationCatalog value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocationCatalog() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocationCatalog value)  $default,){
final _that = this;
switch (_that) {
case _LocationCatalog():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocationCatalog value)?  $default,){
final _that = this;
switch (_that) {
case _LocationCatalog() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ItemTypeSpec> core,  List<ItemTypeSpecGroup> modules)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocationCatalog() when $default != null:
return $default(_that.core,_that.modules);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ItemTypeSpec> core,  List<ItemTypeSpecGroup> modules)  $default,) {final _that = this;
switch (_that) {
case _LocationCatalog():
return $default(_that.core,_that.modules);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ItemTypeSpec> core,  List<ItemTypeSpecGroup> modules)?  $default,) {final _that = this;
switch (_that) {
case _LocationCatalog() when $default != null:
return $default(_that.core,_that.modules);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LocationCatalog implements LocationCatalog {
  const _LocationCatalog({ List<ItemTypeSpec> core = const <ItemTypeSpec>[],  List<ItemTypeSpecGroup> modules = const <ItemTypeSpecGroup>[]}): _core = core,_modules = modules;
  factory _LocationCatalog.fromJson(Map<String, dynamic> json) => _$LocationCatalogFromJson(json);

 final  List<ItemTypeSpec> _core;
@override@JsonKey() List<ItemTypeSpec> get core {
  if (_core is EqualUnmodifiableListView) return _core;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_core);
}

 final  List<ItemTypeSpecGroup> _modules;
@override@JsonKey() List<ItemTypeSpecGroup> get modules {
  if (_modules is EqualUnmodifiableListView) return _modules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_modules);
}


/// Create a copy of LocationCatalog
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocationCatalogCopyWith<_LocationCatalog> get copyWith => __$LocationCatalogCopyWithImpl<_LocationCatalog>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LocationCatalogToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocationCatalog&&const DeepCollectionEquality().equals(other.core, _core)&&const DeepCollectionEquality().equals(other.modules, _modules));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_core),const DeepCollectionEquality().hash(_modules));
}

@override
String toString() {
    return 'LocationCatalog(core: $core, modules: $modules)';
}


}

/// @nodoc
abstract mixin class _$LocationCatalogCopyWith<$Res> implements $LocationCatalogCopyWith<$Res> {
  factory _$LocationCatalogCopyWith(_LocationCatalog value, $Res Function(_LocationCatalog) _then) = __$LocationCatalogCopyWithImpl;
@override @useResult
$Res call({
 List<ItemTypeSpec> core, List<ItemTypeSpecGroup> modules
});




}
/// @nodoc
class __$LocationCatalogCopyWithImpl<$Res>
    implements _$LocationCatalogCopyWith<$Res> {
  __$LocationCatalogCopyWithImpl(this._self, this._then);

  final _LocationCatalog _self;
  final $Res Function(_LocationCatalog) _then;

/// Create a copy of LocationCatalog
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? core = null,Object? modules = null,}) {
  return _then(_LocationCatalog(
core: null == core ? _self._core : core // ignore: cast_nullable_to_non_nullable
as List<ItemTypeSpec>,modules: null == modules ? _self._modules : modules // ignore: cast_nullable_to_non_nullable
as List<ItemTypeSpecGroup>,
  ));
}


}


/// @nodoc
mixin _$FloorPlanMarker {

 String get id; double get x; double get y; String get itemId; String? get itemName;
/// Create a copy of FloorPlanMarker
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FloorPlanMarkerCopyWith<FloorPlanMarker> get copyWith => _$FloorPlanMarkerCopyWithImpl<FloorPlanMarker>(this as FloorPlanMarker, _$identity);

  /// Serializes this FloorPlanMarker to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FloorPlanMarker;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FloorPlanMarker&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.x, _this.x) || other.x == _this.x)&&(identical(other.y, _this.y) || other.y == _this.y)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.itemName, _this.itemName) || other.itemName == _this.itemName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FloorPlanMarker;
  return Object.hash(runtimeType,_this.id,_this.x,_this.y,_this.itemId,_this.itemName);
}

@override
String toString() {
  final _this = this as FloorPlanMarker;
  return 'FloorPlanMarker(id: ${_this.id}, x: ${_this.x}, y: ${_this.y}, itemId: ${_this.itemId}, itemName: ${_this.itemName})';
}


}

/// @nodoc
abstract mixin class $FloorPlanMarkerCopyWith<$Res>  {
  factory $FloorPlanMarkerCopyWith(FloorPlanMarker value, $Res Function(FloorPlanMarker) _then) = _$FloorPlanMarkerCopyWithImpl;
@useResult
$Res call({
 String id, double x, double y, String itemId, String? itemName
});




}
/// @nodoc
class _$FloorPlanMarkerCopyWithImpl<$Res>
    implements $FloorPlanMarkerCopyWith<$Res> {
  _$FloorPlanMarkerCopyWithImpl(this._self, this._then);

  final FloorPlanMarker _self;
  final $Res Function(FloorPlanMarker) _then;

/// Create a copy of FloorPlanMarker
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? x = null,Object? y = null,Object? itemId = null,Object? itemName = freezed,}) {
  return _then(FloorPlanMarker(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,x: null == x ? _self.x : x // ignore: cast_nullable_to_non_nullable
as double,y: null == y ? _self.y : y // ignore: cast_nullable_to_non_nullable
as double,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,itemName: freezed == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FloorPlanMarker].
extension FloorPlanMarkerPatterns on FloorPlanMarker {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FloorPlanMarker value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FloorPlanMarker() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FloorPlanMarker value)  $default,){
final _that = this;
switch (_that) {
case _FloorPlanMarker():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FloorPlanMarker value)?  $default,){
final _that = this;
switch (_that) {
case _FloorPlanMarker() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  double x,  double y,  String itemId,  String? itemName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FloorPlanMarker() when $default != null:
return $default(_that.id,_that.x,_that.y,_that.itemId,_that.itemName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  double x,  double y,  String itemId,  String? itemName)  $default,) {final _that = this;
switch (_that) {
case _FloorPlanMarker():
return $default(_that.id,_that.x,_that.y,_that.itemId,_that.itemName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  double x,  double y,  String itemId,  String? itemName)?  $default,) {final _that = this;
switch (_that) {
case _FloorPlanMarker() when $default != null:
return $default(_that.id,_that.x,_that.y,_that.itemId,_that.itemName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FloorPlanMarker implements FloorPlanMarker {
  const _FloorPlanMarker({required this.id, required this.x, required this.y, required this.itemId, this.itemName});
  factory _FloorPlanMarker.fromJson(Map<String, dynamic> json) => _$FloorPlanMarkerFromJson(json);

@override final  String id;
@override final  double x;
@override final  double y;
@override final  String itemId;
@override final  String? itemName;

/// Create a copy of FloorPlanMarker
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FloorPlanMarkerCopyWith<_FloorPlanMarker> get copyWith => __$FloorPlanMarkerCopyWithImpl<_FloorPlanMarker>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FloorPlanMarkerToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FloorPlanMarker&&(identical(other.id, id) || other.id == id)&&(identical(other.x, x) || other.x == x)&&(identical(other.y, y) || other.y == y)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.itemName, itemName) || other.itemName == itemName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,x,y,itemId,itemName);
}

@override
String toString() {
    return 'FloorPlanMarker(id: $id, x: $x, y: $y, itemId: $itemId, itemName: $itemName)';
}


}

/// @nodoc
abstract mixin class _$FloorPlanMarkerCopyWith<$Res> implements $FloorPlanMarkerCopyWith<$Res> {
  factory _$FloorPlanMarkerCopyWith(_FloorPlanMarker value, $Res Function(_FloorPlanMarker) _then) = __$FloorPlanMarkerCopyWithImpl;
@override @useResult
$Res call({
 String id, double x, double y, String itemId, String? itemName
});




}
/// @nodoc
class __$FloorPlanMarkerCopyWithImpl<$Res>
    implements _$FloorPlanMarkerCopyWith<$Res> {
  __$FloorPlanMarkerCopyWithImpl(this._self, this._then);

  final _FloorPlanMarker _self;
  final $Res Function(_FloorPlanMarker) _then;

/// Create a copy of FloorPlanMarker
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? x = null,Object? y = null,Object? itemId = null,Object? itemName = freezed,}) {
  return _then(_FloorPlanMarker(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,x: null == x ? _self.x : x // ignore: cast_nullable_to_non_nullable
as double,y: null == y ? _self.y : y // ignore: cast_nullable_to_non_nullable
as double,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,itemName: freezed == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$FloorPlan {

 String? get id; String? get locationId;@JsonKey(name: 'imagePath') String? get imageUrl;/// [floorPlanMarkersFractions]: marker x/y are 0..1 fractions of the
/// image. 0: legacy web stage pixels (server could not read the image
/// size, or an older server/cache entry); see [FloorPlanMarkersX].
@JsonKey(readValue: _readMarkersVersion) int get markersVersion;@JsonKey(readValue: _readMarkers, fromJson: _markersFromJson) List<FloorPlanMarker> get markers;/// Row version for optimistic concurrency (`If-Match`). Null from a
/// backend that predates versions.
 int? get version;
/// Create a copy of FloorPlan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FloorPlanCopyWith<FloorPlan> get copyWith => _$FloorPlanCopyWithImpl<FloorPlan>(this as FloorPlan, _$identity);

  /// Serializes this FloorPlan to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FloorPlan;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FloorPlan&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.locationId, _this.locationId) || other.locationId == _this.locationId)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.markersVersion, _this.markersVersion) || other.markersVersion == _this.markersVersion)&&const DeepCollectionEquality().equals(other.markers, _this.markers)&&(identical(other.version, _this.version) || other.version == _this.version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FloorPlan;
  return Object.hash(runtimeType,_this.id,_this.locationId,_this.imageUrl,_this.markersVersion,const DeepCollectionEquality().hash(_this.markers),_this.version);
}

@override
String toString() {
  final _this = this as FloorPlan;
  return 'FloorPlan(id: ${_this.id}, locationId: ${_this.locationId}, imageUrl: ${_this.imageUrl}, markersVersion: ${_this.markersVersion}, markers: ${_this.markers}, version: ${_this.version})';
}


}

/// @nodoc
abstract mixin class $FloorPlanCopyWith<$Res>  {
  factory $FloorPlanCopyWith(FloorPlan value, $Res Function(FloorPlan) _then) = _$FloorPlanCopyWithImpl;
@useResult
$Res call({
 String? id, String? locationId,@JsonKey(name: 'imagePath') String? imageUrl,@JsonKey(readValue: _readMarkersVersion) int markersVersion,@JsonKey(readValue: _readMarkers, fromJson: _markersFromJson) List<FloorPlanMarker> markers, int? version
});




}
/// @nodoc
class _$FloorPlanCopyWithImpl<$Res>
    implements $FloorPlanCopyWith<$Res> {
  _$FloorPlanCopyWithImpl(this._self, this._then);

  final FloorPlan _self;
  final $Res Function(FloorPlan) _then;

/// Create a copy of FloorPlan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? locationId = freezed,Object? imageUrl = freezed,Object? markersVersion = null,Object? markers = null,Object? version = freezed,}) {
  return _then(FloorPlan(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,markersVersion: null == markersVersion ? _self.markersVersion : markersVersion // ignore: cast_nullable_to_non_nullable
as int,markers: null == markers ? _self.markers : markers // ignore: cast_nullable_to_non_nullable
as List<FloorPlanMarker>,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [FloorPlan].
extension FloorPlanPatterns on FloorPlan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FloorPlan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FloorPlan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FloorPlan value)  $default,){
final _that = this;
switch (_that) {
case _FloorPlan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FloorPlan value)?  $default,){
final _that = this;
switch (_that) {
case _FloorPlan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? locationId, @JsonKey(name: 'imagePath')  String? imageUrl, @JsonKey(readValue: _readMarkersVersion)  int markersVersion, @JsonKey(readValue: _readMarkers, fromJson: _markersFromJson)  List<FloorPlanMarker> markers,  int? version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FloorPlan() when $default != null:
return $default(_that.id,_that.locationId,_that.imageUrl,_that.markersVersion,_that.markers,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? locationId, @JsonKey(name: 'imagePath')  String? imageUrl, @JsonKey(readValue: _readMarkersVersion)  int markersVersion, @JsonKey(readValue: _readMarkers, fromJson: _markersFromJson)  List<FloorPlanMarker> markers,  int? version)  $default,) {final _that = this;
switch (_that) {
case _FloorPlan():
return $default(_that.id,_that.locationId,_that.imageUrl,_that.markersVersion,_that.markers,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? locationId, @JsonKey(name: 'imagePath')  String? imageUrl, @JsonKey(readValue: _readMarkersVersion)  int markersVersion, @JsonKey(readValue: _readMarkers, fromJson: _markersFromJson)  List<FloorPlanMarker> markers,  int? version)?  $default,) {final _that = this;
switch (_that) {
case _FloorPlan() when $default != null:
return $default(_that.id,_that.locationId,_that.imageUrl,_that.markersVersion,_that.markers,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FloorPlan implements FloorPlan {
  const _FloorPlan({this.id, this.locationId, @JsonKey(name: 'imagePath') this.imageUrl, @JsonKey(readValue: _readMarkersVersion) this.markersVersion = floorPlanMarkersFractions, @JsonKey(readValue: _readMarkers, fromJson: _markersFromJson)  List<FloorPlanMarker> markers = const <FloorPlanMarker>[], this.version}): _markers = markers;
  factory _FloorPlan.fromJson(Map<String, dynamic> json) => _$FloorPlanFromJson(json);

@override final  String? id;
@override final  String? locationId;
@override@JsonKey(name: 'imagePath') final  String? imageUrl;
/// [floorPlanMarkersFractions]: marker x/y are 0..1 fractions of the
/// image. 0: legacy web stage pixels (server could not read the image
/// size, or an older server/cache entry); see [FloorPlanMarkersX].
@override@JsonKey(readValue: _readMarkersVersion) final  int markersVersion;
 final  List<FloorPlanMarker> _markers;
@override@JsonKey(readValue: _readMarkers, fromJson: _markersFromJson) List<FloorPlanMarker> get markers {
  if (_markers is EqualUnmodifiableListView) return _markers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_markers);
}

/// Row version for optimistic concurrency (`If-Match`). Null from a
/// backend that predates versions.
@override final  int? version;

/// Create a copy of FloorPlan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FloorPlanCopyWith<_FloorPlan> get copyWith => __$FloorPlanCopyWithImpl<_FloorPlan>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FloorPlanToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FloorPlan&&(identical(other.id, id) || other.id == id)&&(identical(other.locationId, locationId) || other.locationId == locationId)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.markersVersion, markersVersion) || other.markersVersion == markersVersion)&&const DeepCollectionEquality().equals(other.markers, _markers)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,locationId,imageUrl,markersVersion,const DeepCollectionEquality().hash(_markers),version);
}

@override
String toString() {
    return 'FloorPlan(id: $id, locationId: $locationId, imageUrl: $imageUrl, markersVersion: $markersVersion, markers: $markers, version: $version)';
}


}

/// @nodoc
abstract mixin class _$FloorPlanCopyWith<$Res> implements $FloorPlanCopyWith<$Res> {
  factory _$FloorPlanCopyWith(_FloorPlan value, $Res Function(_FloorPlan) _then) = __$FloorPlanCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? locationId,@JsonKey(name: 'imagePath') String? imageUrl,@JsonKey(readValue: _readMarkersVersion) int markersVersion,@JsonKey(readValue: _readMarkers, fromJson: _markersFromJson) List<FloorPlanMarker> markers, int? version
});




}
/// @nodoc
class __$FloorPlanCopyWithImpl<$Res>
    implements _$FloorPlanCopyWith<$Res> {
  __$FloorPlanCopyWithImpl(this._self, this._then);

  final _FloorPlan _self;
  final $Res Function(_FloorPlan) _then;

/// Create a copy of FloorPlan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? locationId = freezed,Object? imageUrl = freezed,Object? markersVersion = null,Object? markers = null,Object? version = freezed,}) {
  return _then(_FloorPlan(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,markersVersion: null == markersVersion ? _self.markersVersion : markersVersion // ignore: cast_nullable_to_non_nullable
as int,markers: null == markers ? _self._markers : markers // ignore: cast_nullable_to_non_nullable
as List<FloorPlanMarker>,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
