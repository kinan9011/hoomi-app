// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tag_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InventoryTag {

 String get id; String get name; String get description; String get color; DateTime get createdAt; DateTime get updatedAt; int? get itemCount;
/// Create a copy of InventoryTag
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventoryTagCopyWith<InventoryTag> get copyWith => _$InventoryTagCopyWithImpl<InventoryTag>(this as InventoryTag, _$identity);

  /// Serializes this InventoryTag to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InventoryTag;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventoryTag&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.itemCount, _this.itemCount) || other.itemCount == _this.itemCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InventoryTag;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.color,_this.createdAt,_this.updatedAt,_this.itemCount);
}

@override
String toString() {
  final _this = this as InventoryTag;
  return 'InventoryTag(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, color: ${_this.color}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, itemCount: ${_this.itemCount})';
}


}

/// @nodoc
abstract mixin class $InventoryTagCopyWith<$Res>  {
  factory $InventoryTagCopyWith(InventoryTag value, $Res Function(InventoryTag) _then) = _$InventoryTagCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, String color, DateTime createdAt, DateTime updatedAt, int? itemCount
});




}
/// @nodoc
class _$InventoryTagCopyWithImpl<$Res>
    implements $InventoryTagCopyWith<$Res> {
  _$InventoryTagCopyWithImpl(this._self, this._then);

  final InventoryTag _self;
  final $Res Function(InventoryTag) _then;

/// Create a copy of InventoryTag
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? color = null,Object? createdAt = null,Object? updatedAt = null,Object? itemCount = freezed,}) {
  return _then(InventoryTag(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,itemCount: freezed == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [InventoryTag].
extension InventoryTagPatterns on InventoryTag {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InventoryTag value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InventoryTag() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InventoryTag value)  $default,){
final _that = this;
switch (_that) {
case _InventoryTag():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InventoryTag value)?  $default,){
final _that = this;
switch (_that) {
case _InventoryTag() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String color,  DateTime createdAt,  DateTime updatedAt,  int? itemCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InventoryTag() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.color,_that.createdAt,_that.updatedAt,_that.itemCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String color,  DateTime createdAt,  DateTime updatedAt,  int? itemCount)  $default,) {final _that = this;
switch (_that) {
case _InventoryTag():
return $default(_that.id,_that.name,_that.description,_that.color,_that.createdAt,_that.updatedAt,_that.itemCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  String color,  DateTime createdAt,  DateTime updatedAt,  int? itemCount)?  $default,) {final _that = this;
switch (_that) {
case _InventoryTag() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.color,_that.createdAt,_that.updatedAt,_that.itemCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InventoryTag implements InventoryTag {
  const _InventoryTag({required this.id, required this.name, this.description = '', this.color = '', required this.createdAt, required this.updatedAt, this.itemCount});
  factory _InventoryTag.fromJson(Map<String, dynamic> json) => _$InventoryTagFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey() final  String description;
@override@JsonKey() final  String color;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  int? itemCount;

/// Create a copy of InventoryTag
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InventoryTagCopyWith<_InventoryTag> get copyWith => __$InventoryTagCopyWithImpl<_InventoryTag>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InventoryTagToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InventoryTag&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.color, color) || other.color == color)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.itemCount, itemCount) || other.itemCount == itemCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,color,createdAt,updatedAt,itemCount);
}

@override
String toString() {
    return 'InventoryTag(id: $id, name: $name, description: $description, color: $color, createdAt: $createdAt, updatedAt: $updatedAt, itemCount: $itemCount)';
}


}

/// @nodoc
abstract mixin class _$InventoryTagCopyWith<$Res> implements $InventoryTagCopyWith<$Res> {
  factory _$InventoryTagCopyWith(_InventoryTag value, $Res Function(_InventoryTag) _then) = __$InventoryTagCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, String color, DateTime createdAt, DateTime updatedAt, int? itemCount
});




}
/// @nodoc
class __$InventoryTagCopyWithImpl<$Res>
    implements _$InventoryTagCopyWith<$Res> {
  __$InventoryTagCopyWithImpl(this._self, this._then);

  final _InventoryTag _self;
  final $Res Function(_InventoryTag) _then;

/// Create a copy of InventoryTag
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? color = null,Object? createdAt = null,Object? updatedAt = null,Object? itemCount = freezed,}) {
  return _then(_InventoryTag(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,itemCount: freezed == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$TagCreateInput {

 String get name; String get description; String get color;
/// Create a copy of TagCreateInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TagCreateInputCopyWith<TagCreateInput> get copyWith => _$TagCreateInputCopyWithImpl<TagCreateInput>(this as TagCreateInput, _$identity);

  /// Serializes this TagCreateInput to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TagCreateInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TagCreateInput&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.color, _this.color) || other.color == _this.color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TagCreateInput;
  return Object.hash(runtimeType,_this.name,_this.description,_this.color);
}

@override
String toString() {
  final _this = this as TagCreateInput;
  return 'TagCreateInput(name: ${_this.name}, description: ${_this.description}, color: ${_this.color})';
}


}

/// @nodoc
abstract mixin class $TagCreateInputCopyWith<$Res>  {
  factory $TagCreateInputCopyWith(TagCreateInput value, $Res Function(TagCreateInput) _then) = _$TagCreateInputCopyWithImpl;
@useResult
$Res call({
 String name, String description, String color
});




}
/// @nodoc
class _$TagCreateInputCopyWithImpl<$Res>
    implements $TagCreateInputCopyWith<$Res> {
  _$TagCreateInputCopyWithImpl(this._self, this._then);

  final TagCreateInput _self;
  final $Res Function(TagCreateInput) _then;

/// Create a copy of TagCreateInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = null,Object? color = null,}) {
  return _then(TagCreateInput(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TagCreateInput].
extension TagCreateInputPatterns on TagCreateInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TagCreateInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TagCreateInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TagCreateInput value)  $default,){
final _that = this;
switch (_that) {
case _TagCreateInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TagCreateInput value)?  $default,){
final _that = this;
switch (_that) {
case _TagCreateInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String description,  String color)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TagCreateInput() when $default != null:
return $default(_that.name,_that.description,_that.color);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String description,  String color)  $default,) {final _that = this;
switch (_that) {
case _TagCreateInput():
return $default(_that.name,_that.description,_that.color);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String description,  String color)?  $default,) {final _that = this;
switch (_that) {
case _TagCreateInput() when $default != null:
return $default(_that.name,_that.description,_that.color);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TagCreateInput implements TagCreateInput {
  const _TagCreateInput({required this.name, this.description = '', this.color = ''});
  factory _TagCreateInput.fromJson(Map<String, dynamic> json) => _$TagCreateInputFromJson(json);

@override final  String name;
@override@JsonKey() final  String description;
@override@JsonKey() final  String color;

/// Create a copy of TagCreateInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TagCreateInputCopyWith<_TagCreateInput> get copyWith => __$TagCreateInputCopyWithImpl<_TagCreateInput>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TagCreateInputToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TagCreateInput&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.color, color) || other.color == color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,description,color);
}

@override
String toString() {
    return 'TagCreateInput(name: $name, description: $description, color: $color)';
}


}

/// @nodoc
abstract mixin class _$TagCreateInputCopyWith<$Res> implements $TagCreateInputCopyWith<$Res> {
  factory _$TagCreateInputCopyWith(_TagCreateInput value, $Res Function(_TagCreateInput) _then) = __$TagCreateInputCopyWithImpl;
@override @useResult
$Res call({
 String name, String description, String color
});




}
/// @nodoc
class __$TagCreateInputCopyWithImpl<$Res>
    implements _$TagCreateInputCopyWith<$Res> {
  __$TagCreateInputCopyWithImpl(this._self, this._then);

  final _TagCreateInput _self;
  final $Res Function(_TagCreateInput) _then;

/// Create a copy of TagCreateInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = null,Object? color = null,}) {
  return _then(_TagCreateInput(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$TagUpdateInput {

 String get name; String get description; String get color;
/// Create a copy of TagUpdateInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TagUpdateInputCopyWith<TagUpdateInput> get copyWith => _$TagUpdateInputCopyWithImpl<TagUpdateInput>(this as TagUpdateInput, _$identity);

  /// Serializes this TagUpdateInput to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TagUpdateInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TagUpdateInput&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.color, _this.color) || other.color == _this.color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TagUpdateInput;
  return Object.hash(runtimeType,_this.name,_this.description,_this.color);
}

@override
String toString() {
  final _this = this as TagUpdateInput;
  return 'TagUpdateInput(name: ${_this.name}, description: ${_this.description}, color: ${_this.color})';
}


}

/// @nodoc
abstract mixin class $TagUpdateInputCopyWith<$Res>  {
  factory $TagUpdateInputCopyWith(TagUpdateInput value, $Res Function(TagUpdateInput) _then) = _$TagUpdateInputCopyWithImpl;
@useResult
$Res call({
 String name, String description, String color
});




}
/// @nodoc
class _$TagUpdateInputCopyWithImpl<$Res>
    implements $TagUpdateInputCopyWith<$Res> {
  _$TagUpdateInputCopyWithImpl(this._self, this._then);

  final TagUpdateInput _self;
  final $Res Function(TagUpdateInput) _then;

/// Create a copy of TagUpdateInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = null,Object? color = null,}) {
  return _then(TagUpdateInput(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TagUpdateInput].
extension TagUpdateInputPatterns on TagUpdateInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TagUpdateInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TagUpdateInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TagUpdateInput value)  $default,){
final _that = this;
switch (_that) {
case _TagUpdateInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TagUpdateInput value)?  $default,){
final _that = this;
switch (_that) {
case _TagUpdateInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String description,  String color)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TagUpdateInput() when $default != null:
return $default(_that.name,_that.description,_that.color);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String description,  String color)  $default,) {final _that = this;
switch (_that) {
case _TagUpdateInput():
return $default(_that.name,_that.description,_that.color);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String description,  String color)?  $default,) {final _that = this;
switch (_that) {
case _TagUpdateInput() when $default != null:
return $default(_that.name,_that.description,_that.color);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TagUpdateInput implements TagUpdateInput {
  const _TagUpdateInput({required this.name, this.description = '', this.color = ''});
  factory _TagUpdateInput.fromJson(Map<String, dynamic> json) => _$TagUpdateInputFromJson(json);

@override final  String name;
@override@JsonKey() final  String description;
@override@JsonKey() final  String color;

/// Create a copy of TagUpdateInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TagUpdateInputCopyWith<_TagUpdateInput> get copyWith => __$TagUpdateInputCopyWithImpl<_TagUpdateInput>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TagUpdateInputToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TagUpdateInput&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.color, color) || other.color == color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,description,color);
}

@override
String toString() {
    return 'TagUpdateInput(name: $name, description: $description, color: $color)';
}


}

/// @nodoc
abstract mixin class _$TagUpdateInputCopyWith<$Res> implements $TagUpdateInputCopyWith<$Res> {
  factory _$TagUpdateInputCopyWith(_TagUpdateInput value, $Res Function(_TagUpdateInput) _then) = __$TagUpdateInputCopyWithImpl;
@override @useResult
$Res call({
 String name, String description, String color
});




}
/// @nodoc
class __$TagUpdateInputCopyWithImpl<$Res>
    implements _$TagUpdateInputCopyWith<$Res> {
  __$TagUpdateInputCopyWithImpl(this._self, this._then);

  final _TagUpdateInput _self;
  final $Res Function(_TagUpdateInput) _then;

/// Create a copy of TagUpdateInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = null,Object? color = null,}) {
  return _then(_TagUpdateInput(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
