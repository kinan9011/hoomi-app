// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wardrobe_planning_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WardrobeLookItem {

 String get itemId; String get role; String? get slot; int get position;@JsonKey(name: 'required') bool get isRequired; bool? get available;
/// Create a copy of WardrobeLookItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeLookItemCopyWith<WardrobeLookItem> get copyWith => _$WardrobeLookItemCopyWithImpl<WardrobeLookItem>(this as WardrobeLookItem, _$identity);

  /// Serializes this WardrobeLookItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeLookItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeLookItem&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.slot, _this.slot) || other.slot == _this.slot)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.isRequired, _this.isRequired) || other.isRequired == _this.isRequired)&&(identical(other.available, _this.available) || other.available == _this.available));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeLookItem;
  return Object.hash(runtimeType,_this.itemId,_this.role,_this.slot,_this.position,_this.isRequired,_this.available);
}

@override
String toString() {
  final _this = this as WardrobeLookItem;
  return 'WardrobeLookItem(itemId: ${_this.itemId}, role: ${_this.role}, slot: ${_this.slot}, position: ${_this.position}, isRequired: ${_this.isRequired}, available: ${_this.available})';
}


}

/// @nodoc
abstract mixin class $WardrobeLookItemCopyWith<$Res>  {
  factory $WardrobeLookItemCopyWith(WardrobeLookItem value, $Res Function(WardrobeLookItem) _then) = _$WardrobeLookItemCopyWithImpl;
@useResult
$Res call({
 String itemId, String role, String? slot, int position,@JsonKey(name: 'required') bool isRequired, bool? available
});




}
/// @nodoc
class _$WardrobeLookItemCopyWithImpl<$Res>
    implements $WardrobeLookItemCopyWith<$Res> {
  _$WardrobeLookItemCopyWithImpl(this._self, this._then);

  final WardrobeLookItem _self;
  final $Res Function(WardrobeLookItem) _then;

/// Create a copy of WardrobeLookItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? role = null,Object? slot = freezed,Object? position = null,Object? isRequired = null,Object? available = freezed,}) {
  return _then(WardrobeLookItem(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,slot: freezed == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as String?,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,isRequired: null == isRequired ? _self.isRequired : isRequired // ignore: cast_nullable_to_non_nullable
as bool,available: freezed == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeLookItem].
extension WardrobeLookItemPatterns on WardrobeLookItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeLookItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeLookItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeLookItem value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeLookItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeLookItem value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeLookItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String itemId,  String role,  String? slot,  int position, @JsonKey(name: 'required')  bool isRequired,  bool? available)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeLookItem() when $default != null:
return $default(_that.itemId,_that.role,_that.slot,_that.position,_that.isRequired,_that.available);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String itemId,  String role,  String? slot,  int position, @JsonKey(name: 'required')  bool isRequired,  bool? available)  $default,) {final _that = this;
switch (_that) {
case _WardrobeLookItem():
return $default(_that.itemId,_that.role,_that.slot,_that.position,_that.isRequired,_that.available);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String itemId,  String role,  String? slot,  int position, @JsonKey(name: 'required')  bool isRequired,  bool? available)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeLookItem() when $default != null:
return $default(_that.itemId,_that.role,_that.slot,_that.position,_that.isRequired,_that.available);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeLookItem implements WardrobeLookItem {
  const _WardrobeLookItem({required this.itemId, required this.role, this.slot, this.position = 0, @JsonKey(name: 'required') this.isRequired = false, this.available});
  factory _WardrobeLookItem.fromJson(Map<String, dynamic> json) => _$WardrobeLookItemFromJson(json);

@override final  String itemId;
@override final  String role;
@override final  String? slot;
@override@JsonKey() final  int position;
@override@JsonKey(name: 'required') final  bool isRequired;
@override final  bool? available;

/// Create a copy of WardrobeLookItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeLookItemCopyWith<_WardrobeLookItem> get copyWith => __$WardrobeLookItemCopyWithImpl<_WardrobeLookItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeLookItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeLookItem&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.role, role) || other.role == role)&&(identical(other.slot, slot) || other.slot == slot)&&(identical(other.position, position) || other.position == position)&&(identical(other.isRequired, isRequired) || other.isRequired == isRequired)&&(identical(other.available, available) || other.available == available));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId,role,slot,position,isRequired,available);
}

@override
String toString() {
    return 'WardrobeLookItem(itemId: $itemId, role: $role, slot: $slot, position: $position, isRequired: $isRequired, available: $available)';
}


}

/// @nodoc
abstract mixin class _$WardrobeLookItemCopyWith<$Res> implements $WardrobeLookItemCopyWith<$Res> {
  factory _$WardrobeLookItemCopyWith(_WardrobeLookItem value, $Res Function(_WardrobeLookItem) _then) = __$WardrobeLookItemCopyWithImpl;
@override @useResult
$Res call({
 String itemId, String role, String? slot, int position,@JsonKey(name: 'required') bool isRequired, bool? available
});




}
/// @nodoc
class __$WardrobeLookItemCopyWithImpl<$Res>
    implements _$WardrobeLookItemCopyWith<$Res> {
  __$WardrobeLookItemCopyWithImpl(this._self, this._then);

  final _WardrobeLookItem _self;
  final $Res Function(_WardrobeLookItem) _then;

/// Create a copy of WardrobeLookItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? role = null,Object? slot = freezed,Object? position = null,Object? isRequired = null,Object? available = freezed,}) {
  return _then(_WardrobeLookItem(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,slot: freezed == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as String?,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,isRequired: null == isRequired ? _self.isRequired : isRequired // ignore: cast_nullable_to_non_nullable
as bool,available: freezed == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$WardrobeLookItemInput {

 String get itemId; String? get role; String? get slot; int? get position;@JsonKey(name: 'required') bool? get isRequired;
/// Create a copy of WardrobeLookItemInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeLookItemInputCopyWith<WardrobeLookItemInput> get copyWith => _$WardrobeLookItemInputCopyWithImpl<WardrobeLookItemInput>(this as WardrobeLookItemInput, _$identity);

  /// Serializes this WardrobeLookItemInput to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeLookItemInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeLookItemInput&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.slot, _this.slot) || other.slot == _this.slot)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.isRequired, _this.isRequired) || other.isRequired == _this.isRequired));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeLookItemInput;
  return Object.hash(runtimeType,_this.itemId,_this.role,_this.slot,_this.position,_this.isRequired);
}

@override
String toString() {
  final _this = this as WardrobeLookItemInput;
  return 'WardrobeLookItemInput(itemId: ${_this.itemId}, role: ${_this.role}, slot: ${_this.slot}, position: ${_this.position}, isRequired: ${_this.isRequired})';
}


}

/// @nodoc
abstract mixin class $WardrobeLookItemInputCopyWith<$Res>  {
  factory $WardrobeLookItemInputCopyWith(WardrobeLookItemInput value, $Res Function(WardrobeLookItemInput) _then) = _$WardrobeLookItemInputCopyWithImpl;
@useResult
$Res call({
 String itemId, String? role, String? slot, int? position,@JsonKey(name: 'required') bool? isRequired
});




}
/// @nodoc
class _$WardrobeLookItemInputCopyWithImpl<$Res>
    implements $WardrobeLookItemInputCopyWith<$Res> {
  _$WardrobeLookItemInputCopyWithImpl(this._self, this._then);

  final WardrobeLookItemInput _self;
  final $Res Function(WardrobeLookItemInput) _then;

/// Create a copy of WardrobeLookItemInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? role = freezed,Object? slot = freezed,Object? position = freezed,Object? isRequired = freezed,}) {
  return _then(WardrobeLookItemInput(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,slot: freezed == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as String?,position: freezed == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int?,isRequired: freezed == isRequired ? _self.isRequired : isRequired // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeLookItemInput].
extension WardrobeLookItemInputPatterns on WardrobeLookItemInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeLookItemInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeLookItemInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeLookItemInput value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeLookItemInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeLookItemInput value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeLookItemInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String itemId,  String? role,  String? slot,  int? position, @JsonKey(name: 'required')  bool? isRequired)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeLookItemInput() when $default != null:
return $default(_that.itemId,_that.role,_that.slot,_that.position,_that.isRequired);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String itemId,  String? role,  String? slot,  int? position, @JsonKey(name: 'required')  bool? isRequired)  $default,) {final _that = this;
switch (_that) {
case _WardrobeLookItemInput():
return $default(_that.itemId,_that.role,_that.slot,_that.position,_that.isRequired);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String itemId,  String? role,  String? slot,  int? position, @JsonKey(name: 'required')  bool? isRequired)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeLookItemInput() when $default != null:
return $default(_that.itemId,_that.role,_that.slot,_that.position,_that.isRequired);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeLookItemInput implements WardrobeLookItemInput {
  const _WardrobeLookItemInput({required this.itemId, this.role, this.slot, this.position, @JsonKey(name: 'required') this.isRequired});
  factory _WardrobeLookItemInput.fromJson(Map<String, dynamic> json) => _$WardrobeLookItemInputFromJson(json);

@override final  String itemId;
@override final  String? role;
@override final  String? slot;
@override final  int? position;
@override@JsonKey(name: 'required') final  bool? isRequired;

/// Create a copy of WardrobeLookItemInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeLookItemInputCopyWith<_WardrobeLookItemInput> get copyWith => __$WardrobeLookItemInputCopyWithImpl<_WardrobeLookItemInput>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeLookItemInputToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeLookItemInput&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.role, role) || other.role == role)&&(identical(other.slot, slot) || other.slot == slot)&&(identical(other.position, position) || other.position == position)&&(identical(other.isRequired, isRequired) || other.isRequired == isRequired));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId,role,slot,position,isRequired);
}

@override
String toString() {
    return 'WardrobeLookItemInput(itemId: $itemId, role: $role, slot: $slot, position: $position, isRequired: $isRequired)';
}


}

/// @nodoc
abstract mixin class _$WardrobeLookItemInputCopyWith<$Res> implements $WardrobeLookItemInputCopyWith<$Res> {
  factory _$WardrobeLookItemInputCopyWith(_WardrobeLookItemInput value, $Res Function(_WardrobeLookItemInput) _then) = __$WardrobeLookItemInputCopyWithImpl;
@override @useResult
$Res call({
 String itemId, String? role, String? slot, int? position,@JsonKey(name: 'required') bool? isRequired
});




}
/// @nodoc
class __$WardrobeLookItemInputCopyWithImpl<$Res>
    implements _$WardrobeLookItemInputCopyWith<$Res> {
  __$WardrobeLookItemInputCopyWithImpl(this._self, this._then);

  final _WardrobeLookItemInput _self;
  final $Res Function(_WardrobeLookItemInput) _then;

/// Create a copy of WardrobeLookItemInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? role = freezed,Object? slot = freezed,Object? position = freezed,Object? isRequired = freezed,}) {
  return _then(_WardrobeLookItemInput(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,slot: freezed == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as String?,position: freezed == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int?,isRequired: freezed == isRequired ? _self.isRequired : isRequired // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$WardrobeRuleFinding {

 String get severity; String? get ruleId; String? get subjectSummary; String? get explanation; bool get forced; String? get code; Map<String, dynamic> get params;
/// Create a copy of WardrobeRuleFinding
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeRuleFindingCopyWith<WardrobeRuleFinding> get copyWith => _$WardrobeRuleFindingCopyWithImpl<WardrobeRuleFinding>(this as WardrobeRuleFinding, _$identity);

  /// Serializes this WardrobeRuleFinding to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeRuleFinding;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeRuleFinding&&(identical(other.severity, _this.severity) || other.severity == _this.severity)&&(identical(other.ruleId, _this.ruleId) || other.ruleId == _this.ruleId)&&(identical(other.subjectSummary, _this.subjectSummary) || other.subjectSummary == _this.subjectSummary)&&(identical(other.explanation, _this.explanation) || other.explanation == _this.explanation)&&(identical(other.forced, _this.forced) || other.forced == _this.forced)&&(identical(other.code, _this.code) || other.code == _this.code)&&const DeepCollectionEquality().equals(other.params, _this.params));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeRuleFinding;
  return Object.hash(runtimeType,_this.severity,_this.ruleId,_this.subjectSummary,_this.explanation,_this.forced,_this.code,const DeepCollectionEquality().hash(_this.params));
}

@override
String toString() {
  final _this = this as WardrobeRuleFinding;
  return 'WardrobeRuleFinding(severity: ${_this.severity}, ruleId: ${_this.ruleId}, subjectSummary: ${_this.subjectSummary}, explanation: ${_this.explanation}, forced: ${_this.forced}, code: ${_this.code}, params: ${_this.params})';
}


}

/// @nodoc
abstract mixin class $WardrobeRuleFindingCopyWith<$Res>  {
  factory $WardrobeRuleFindingCopyWith(WardrobeRuleFinding value, $Res Function(WardrobeRuleFinding) _then) = _$WardrobeRuleFindingCopyWithImpl;
@useResult
$Res call({
 String severity, String? ruleId, String? subjectSummary, String? explanation, bool forced, String? code, Map<String, dynamic> params
});




}
/// @nodoc
class _$WardrobeRuleFindingCopyWithImpl<$Res>
    implements $WardrobeRuleFindingCopyWith<$Res> {
  _$WardrobeRuleFindingCopyWithImpl(this._self, this._then);

  final WardrobeRuleFinding _self;
  final $Res Function(WardrobeRuleFinding) _then;

/// Create a copy of WardrobeRuleFinding
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? severity = null,Object? ruleId = freezed,Object? subjectSummary = freezed,Object? explanation = freezed,Object? forced = null,Object? code = freezed,Object? params = null,}) {
  return _then(WardrobeRuleFinding(
severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as String,ruleId: freezed == ruleId ? _self.ruleId : ruleId // ignore: cast_nullable_to_non_nullable
as String?,subjectSummary: freezed == subjectSummary ? _self.subjectSummary : subjectSummary // ignore: cast_nullable_to_non_nullable
as String?,explanation: freezed == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String?,forced: null == forced ? _self.forced : forced // ignore: cast_nullable_to_non_nullable
as bool,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,params: null == params ? _self.params : params // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeRuleFinding].
extension WardrobeRuleFindingPatterns on WardrobeRuleFinding {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeRuleFinding value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeRuleFinding() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeRuleFinding value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeRuleFinding():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeRuleFinding value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeRuleFinding() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String severity,  String? ruleId,  String? subjectSummary,  String? explanation,  bool forced,  String? code,  Map<String, dynamic> params)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeRuleFinding() when $default != null:
return $default(_that.severity,_that.ruleId,_that.subjectSummary,_that.explanation,_that.forced,_that.code,_that.params);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String severity,  String? ruleId,  String? subjectSummary,  String? explanation,  bool forced,  String? code,  Map<String, dynamic> params)  $default,) {final _that = this;
switch (_that) {
case _WardrobeRuleFinding():
return $default(_that.severity,_that.ruleId,_that.subjectSummary,_that.explanation,_that.forced,_that.code,_that.params);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String severity,  String? ruleId,  String? subjectSummary,  String? explanation,  bool forced,  String? code,  Map<String, dynamic> params)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeRuleFinding() when $default != null:
return $default(_that.severity,_that.ruleId,_that.subjectSummary,_that.explanation,_that.forced,_that.code,_that.params);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeRuleFinding implements WardrobeRuleFinding {
  const _WardrobeRuleFinding({required this.severity, this.ruleId, this.subjectSummary, this.explanation, this.forced = false, this.code,  Map<String, dynamic> params = const <String, dynamic>{}}): _params = params;
  factory _WardrobeRuleFinding.fromJson(Map<String, dynamic> json) => _$WardrobeRuleFindingFromJson(json);

@override final  String severity;
@override final  String? ruleId;
@override final  String? subjectSummary;
@override final  String? explanation;
@override@JsonKey() final  bool forced;
@override final  String? code;
 final  Map<String, dynamic> _params;
@override@JsonKey() Map<String, dynamic> get params {
  if (_params is EqualUnmodifiableMapView) return _params;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_params);
}


/// Create a copy of WardrobeRuleFinding
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeRuleFindingCopyWith<_WardrobeRuleFinding> get copyWith => __$WardrobeRuleFindingCopyWithImpl<_WardrobeRuleFinding>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeRuleFindingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeRuleFinding&&(identical(other.severity, severity) || other.severity == severity)&&(identical(other.ruleId, ruleId) || other.ruleId == ruleId)&&(identical(other.subjectSummary, subjectSummary) || other.subjectSummary == subjectSummary)&&(identical(other.explanation, explanation) || other.explanation == explanation)&&(identical(other.forced, forced) || other.forced == forced)&&(identical(other.code, code) || other.code == code)&&const DeepCollectionEquality().equals(other.params, _params));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,severity,ruleId,subjectSummary,explanation,forced,code,const DeepCollectionEquality().hash(_params));
}

@override
String toString() {
    return 'WardrobeRuleFinding(severity: $severity, ruleId: $ruleId, subjectSummary: $subjectSummary, explanation: $explanation, forced: $forced, code: $code, params: $params)';
}


}

/// @nodoc
abstract mixin class _$WardrobeRuleFindingCopyWith<$Res> implements $WardrobeRuleFindingCopyWith<$Res> {
  factory _$WardrobeRuleFindingCopyWith(_WardrobeRuleFinding value, $Res Function(_WardrobeRuleFinding) _then) = __$WardrobeRuleFindingCopyWithImpl;
@override @useResult
$Res call({
 String severity, String? ruleId, String? subjectSummary, String? explanation, bool forced, String? code, Map<String, dynamic> params
});




}
/// @nodoc
class __$WardrobeRuleFindingCopyWithImpl<$Res>
    implements _$WardrobeRuleFindingCopyWith<$Res> {
  __$WardrobeRuleFindingCopyWithImpl(this._self, this._then);

  final _WardrobeRuleFinding _self;
  final $Res Function(_WardrobeRuleFinding) _then;

/// Create a copy of WardrobeRuleFinding
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? severity = null,Object? ruleId = freezed,Object? subjectSummary = freezed,Object? explanation = freezed,Object? forced = null,Object? code = freezed,Object? params = null,}) {
  return _then(_WardrobeRuleFinding(
severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as String,ruleId: freezed == ruleId ? _self.ruleId : ruleId // ignore: cast_nullable_to_non_nullable
as String?,subjectSummary: freezed == subjectSummary ? _self.subjectSummary : subjectSummary // ignore: cast_nullable_to_non_nullable
as String?,explanation: freezed == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String?,forced: null == forced ? _self.forced : forced // ignore: cast_nullable_to_non_nullable
as bool,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,params: null == params ? _self._params : params // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$WardrobeLookWriteRequest {

 String get name; String? get occasion; String? get season; String? get weather; String? get dressCode; String? get notes; int? get rating; String? get coverPhotoMetaId;@JsonKey(includeIfNull: false) List<WardrobeLookItemInput>? get items; bool? get forceSave;
/// Create a copy of WardrobeLookWriteRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeLookWriteRequestCopyWith<WardrobeLookWriteRequest> get copyWith => _$WardrobeLookWriteRequestCopyWithImpl<WardrobeLookWriteRequest>(this as WardrobeLookWriteRequest, _$identity);

  /// Serializes this WardrobeLookWriteRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeLookWriteRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeLookWriteRequest&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.occasion, _this.occasion) || other.occasion == _this.occasion)&&(identical(other.season, _this.season) || other.season == _this.season)&&(identical(other.weather, _this.weather) || other.weather == _this.weather)&&(identical(other.dressCode, _this.dressCode) || other.dressCode == _this.dressCode)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.coverPhotoMetaId, _this.coverPhotoMetaId) || other.coverPhotoMetaId == _this.coverPhotoMetaId)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.forceSave, _this.forceSave) || other.forceSave == _this.forceSave));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeLookWriteRequest;
  return Object.hash(runtimeType,_this.name,_this.occasion,_this.season,_this.weather,_this.dressCode,_this.notes,_this.rating,_this.coverPhotoMetaId,const DeepCollectionEquality().hash(_this.items),_this.forceSave);
}

@override
String toString() {
  final _this = this as WardrobeLookWriteRequest;
  return 'WardrobeLookWriteRequest(name: ${_this.name}, occasion: ${_this.occasion}, season: ${_this.season}, weather: ${_this.weather}, dressCode: ${_this.dressCode}, notes: ${_this.notes}, rating: ${_this.rating}, coverPhotoMetaId: ${_this.coverPhotoMetaId}, items: ${_this.items}, forceSave: ${_this.forceSave})';
}


}

/// @nodoc
abstract mixin class $WardrobeLookWriteRequestCopyWith<$Res>  {
  factory $WardrobeLookWriteRequestCopyWith(WardrobeLookWriteRequest value, $Res Function(WardrobeLookWriteRequest) _then) = _$WardrobeLookWriteRequestCopyWithImpl;
@useResult
$Res call({
 String name, String? occasion, String? season, String? weather, String? dressCode, String? notes, int? rating, String? coverPhotoMetaId,@JsonKey(includeIfNull: false) List<WardrobeLookItemInput>? items, bool? forceSave
});




}
/// @nodoc
class _$WardrobeLookWriteRequestCopyWithImpl<$Res>
    implements $WardrobeLookWriteRequestCopyWith<$Res> {
  _$WardrobeLookWriteRequestCopyWithImpl(this._self, this._then);

  final WardrobeLookWriteRequest _self;
  final $Res Function(WardrobeLookWriteRequest) _then;

/// Create a copy of WardrobeLookWriteRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? occasion = freezed,Object? season = freezed,Object? weather = freezed,Object? dressCode = freezed,Object? notes = freezed,Object? rating = freezed,Object? coverPhotoMetaId = freezed,Object? items = freezed,Object? forceSave = freezed,}) {
  return _then(WardrobeLookWriteRequest(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,occasion: freezed == occasion ? _self.occasion : occasion // ignore: cast_nullable_to_non_nullable
as String?,season: freezed == season ? _self.season : season // ignore: cast_nullable_to_non_nullable
as String?,weather: freezed == weather ? _self.weather : weather // ignore: cast_nullable_to_non_nullable
as String?,dressCode: freezed == dressCode ? _self.dressCode : dressCode // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int?,coverPhotoMetaId: freezed == coverPhotoMetaId ? _self.coverPhotoMetaId : coverPhotoMetaId // ignore: cast_nullable_to_non_nullable
as String?,items: freezed == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<WardrobeLookItemInput>?,forceSave: freezed == forceSave ? _self.forceSave : forceSave // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeLookWriteRequest].
extension WardrobeLookWriteRequestPatterns on WardrobeLookWriteRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeLookWriteRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeLookWriteRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeLookWriteRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeLookWriteRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeLookWriteRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeLookWriteRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String? occasion,  String? season,  String? weather,  String? dressCode,  String? notes,  int? rating,  String? coverPhotoMetaId, @JsonKey(includeIfNull: false)  List<WardrobeLookItemInput>? items,  bool? forceSave)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeLookWriteRequest() when $default != null:
return $default(_that.name,_that.occasion,_that.season,_that.weather,_that.dressCode,_that.notes,_that.rating,_that.coverPhotoMetaId,_that.items,_that.forceSave);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String? occasion,  String? season,  String? weather,  String? dressCode,  String? notes,  int? rating,  String? coverPhotoMetaId, @JsonKey(includeIfNull: false)  List<WardrobeLookItemInput>? items,  bool? forceSave)  $default,) {final _that = this;
switch (_that) {
case _WardrobeLookWriteRequest():
return $default(_that.name,_that.occasion,_that.season,_that.weather,_that.dressCode,_that.notes,_that.rating,_that.coverPhotoMetaId,_that.items,_that.forceSave);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String? occasion,  String? season,  String? weather,  String? dressCode,  String? notes,  int? rating,  String? coverPhotoMetaId, @JsonKey(includeIfNull: false)  List<WardrobeLookItemInput>? items,  bool? forceSave)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeLookWriteRequest() when $default != null:
return $default(_that.name,_that.occasion,_that.season,_that.weather,_that.dressCode,_that.notes,_that.rating,_that.coverPhotoMetaId,_that.items,_that.forceSave);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeLookWriteRequest implements WardrobeLookWriteRequest {
  const _WardrobeLookWriteRequest({required this.name, this.occasion, this.season, this.weather, this.dressCode, this.notes, this.rating, this.coverPhotoMetaId, @JsonKey(includeIfNull: false)  List<WardrobeLookItemInput>? items, this.forceSave}): _items = items;
  factory _WardrobeLookWriteRequest.fromJson(Map<String, dynamic> json) => _$WardrobeLookWriteRequestFromJson(json);

@override final  String name;
@override final  String? occasion;
@override final  String? season;
@override final  String? weather;
@override final  String? dressCode;
@override final  String? notes;
@override final  int? rating;
@override final  String? coverPhotoMetaId;
 final  List<WardrobeLookItemInput>? _items;
@override@JsonKey(includeIfNull: false) List<WardrobeLookItemInput>? get items {
  final value = _items;
  if (value == null) return null;
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  bool? forceSave;

/// Create a copy of WardrobeLookWriteRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeLookWriteRequestCopyWith<_WardrobeLookWriteRequest> get copyWith => __$WardrobeLookWriteRequestCopyWithImpl<_WardrobeLookWriteRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeLookWriteRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeLookWriteRequest&&(identical(other.name, name) || other.name == name)&&(identical(other.occasion, occasion) || other.occasion == occasion)&&(identical(other.season, season) || other.season == season)&&(identical(other.weather, weather) || other.weather == weather)&&(identical(other.dressCode, dressCode) || other.dressCode == dressCode)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.coverPhotoMetaId, coverPhotoMetaId) || other.coverPhotoMetaId == coverPhotoMetaId)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.forceSave, forceSave) || other.forceSave == forceSave));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,occasion,season,weather,dressCode,notes,rating,coverPhotoMetaId,const DeepCollectionEquality().hash(_items),forceSave);
}

@override
String toString() {
    return 'WardrobeLookWriteRequest(name: $name, occasion: $occasion, season: $season, weather: $weather, dressCode: $dressCode, notes: $notes, rating: $rating, coverPhotoMetaId: $coverPhotoMetaId, items: $items, forceSave: $forceSave)';
}


}

/// @nodoc
abstract mixin class _$WardrobeLookWriteRequestCopyWith<$Res> implements $WardrobeLookWriteRequestCopyWith<$Res> {
  factory _$WardrobeLookWriteRequestCopyWith(_WardrobeLookWriteRequest value, $Res Function(_WardrobeLookWriteRequest) _then) = __$WardrobeLookWriteRequestCopyWithImpl;
@override @useResult
$Res call({
 String name, String? occasion, String? season, String? weather, String? dressCode, String? notes, int? rating, String? coverPhotoMetaId,@JsonKey(includeIfNull: false) List<WardrobeLookItemInput>? items, bool? forceSave
});




}
/// @nodoc
class __$WardrobeLookWriteRequestCopyWithImpl<$Res>
    implements _$WardrobeLookWriteRequestCopyWith<$Res> {
  __$WardrobeLookWriteRequestCopyWithImpl(this._self, this._then);

  final _WardrobeLookWriteRequest _self;
  final $Res Function(_WardrobeLookWriteRequest) _then;

/// Create a copy of WardrobeLookWriteRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? occasion = freezed,Object? season = freezed,Object? weather = freezed,Object? dressCode = freezed,Object? notes = freezed,Object? rating = freezed,Object? coverPhotoMetaId = freezed,Object? items = freezed,Object? forceSave = freezed,}) {
  return _then(_WardrobeLookWriteRequest(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,occasion: freezed == occasion ? _self.occasion : occasion // ignore: cast_nullable_to_non_nullable
as String?,season: freezed == season ? _self.season : season // ignore: cast_nullable_to_non_nullable
as String?,weather: freezed == weather ? _self.weather : weather // ignore: cast_nullable_to_non_nullable
as String?,dressCode: freezed == dressCode ? _self.dressCode : dressCode // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int?,coverPhotoMetaId: freezed == coverPhotoMetaId ? _self.coverPhotoMetaId : coverPhotoMetaId // ignore: cast_nullable_to_non_nullable
as String?,items: freezed == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<WardrobeLookItemInput>?,forceSave: freezed == forceSave ? _self.forceSave : forceSave // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$WardrobeLookSaveResult {

 Object? get look; List<WardrobeLookItem> get items; List<WardrobeRuleFinding> get warnings; List<WardrobeRuleFinding> get blocks;
/// Create a copy of WardrobeLookSaveResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeLookSaveResultCopyWith<WardrobeLookSaveResult> get copyWith => _$WardrobeLookSaveResultCopyWithImpl<WardrobeLookSaveResult>(this as WardrobeLookSaveResult, _$identity);

  /// Serializes this WardrobeLookSaveResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeLookSaveResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeLookSaveResult&&const DeepCollectionEquality().equals(other.look, _this.look)&&const DeepCollectionEquality().equals(other.items, _this.items)&&const DeepCollectionEquality().equals(other.warnings, _this.warnings)&&const DeepCollectionEquality().equals(other.blocks, _this.blocks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeLookSaveResult;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.look),const DeepCollectionEquality().hash(_this.items),const DeepCollectionEquality().hash(_this.warnings),const DeepCollectionEquality().hash(_this.blocks));
}

@override
String toString() {
  final _this = this as WardrobeLookSaveResult;
  return 'WardrobeLookSaveResult(look: ${_this.look}, items: ${_this.items}, warnings: ${_this.warnings}, blocks: ${_this.blocks})';
}


}

/// @nodoc
abstract mixin class $WardrobeLookSaveResultCopyWith<$Res>  {
  factory $WardrobeLookSaveResultCopyWith(WardrobeLookSaveResult value, $Res Function(WardrobeLookSaveResult) _then) = _$WardrobeLookSaveResultCopyWithImpl;
@useResult
$Res call({
 Object? look, List<WardrobeLookItem> items, List<WardrobeRuleFinding> warnings, List<WardrobeRuleFinding> blocks
});




}
/// @nodoc
class _$WardrobeLookSaveResultCopyWithImpl<$Res>
    implements $WardrobeLookSaveResultCopyWith<$Res> {
  _$WardrobeLookSaveResultCopyWithImpl(this._self, this._then);

  final WardrobeLookSaveResult _self;
  final $Res Function(WardrobeLookSaveResult) _then;

/// Create a copy of WardrobeLookSaveResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? look = freezed,Object? items = null,Object? warnings = null,Object? blocks = null,}) {
  return _then(WardrobeLookSaveResult(
look: freezed == look ? _self.look : look ,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<WardrobeLookItem>,warnings: null == warnings ? _self.warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<WardrobeRuleFinding>,blocks: null == blocks ? _self.blocks : blocks // ignore: cast_nullable_to_non_nullable
as List<WardrobeRuleFinding>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeLookSaveResult].
extension WardrobeLookSaveResultPatterns on WardrobeLookSaveResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeLookSaveResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeLookSaveResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeLookSaveResult value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeLookSaveResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeLookSaveResult value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeLookSaveResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Object? look,  List<WardrobeLookItem> items,  List<WardrobeRuleFinding> warnings,  List<WardrobeRuleFinding> blocks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeLookSaveResult() when $default != null:
return $default(_that.look,_that.items,_that.warnings,_that.blocks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Object? look,  List<WardrobeLookItem> items,  List<WardrobeRuleFinding> warnings,  List<WardrobeRuleFinding> blocks)  $default,) {final _that = this;
switch (_that) {
case _WardrobeLookSaveResult():
return $default(_that.look,_that.items,_that.warnings,_that.blocks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Object? look,  List<WardrobeLookItem> items,  List<WardrobeRuleFinding> warnings,  List<WardrobeRuleFinding> blocks)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeLookSaveResult() when $default != null:
return $default(_that.look,_that.items,_that.warnings,_that.blocks);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeLookSaveResult implements WardrobeLookSaveResult {
  const _WardrobeLookSaveResult({this.look,  List<WardrobeLookItem> items = const <WardrobeLookItem>[],  List<WardrobeRuleFinding> warnings = const <WardrobeRuleFinding>[],  List<WardrobeRuleFinding> blocks = const <WardrobeRuleFinding>[]}): _items = items,_warnings = warnings,_blocks = blocks;
  factory _WardrobeLookSaveResult.fromJson(Map<String, dynamic> json) => _$WardrobeLookSaveResultFromJson(json);

@override final  Object? look;
 final  List<WardrobeLookItem> _items;
@override@JsonKey() List<WardrobeLookItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  List<WardrobeRuleFinding> _warnings;
@override@JsonKey() List<WardrobeRuleFinding> get warnings {
  if (_warnings is EqualUnmodifiableListView) return _warnings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_warnings);
}

 final  List<WardrobeRuleFinding> _blocks;
@override@JsonKey() List<WardrobeRuleFinding> get blocks {
  if (_blocks is EqualUnmodifiableListView) return _blocks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_blocks);
}


/// Create a copy of WardrobeLookSaveResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeLookSaveResultCopyWith<_WardrobeLookSaveResult> get copyWith => __$WardrobeLookSaveResultCopyWithImpl<_WardrobeLookSaveResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeLookSaveResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeLookSaveResult&&const DeepCollectionEquality().equals(other.look, look)&&const DeepCollectionEquality().equals(other.items, _items)&&const DeepCollectionEquality().equals(other.warnings, _warnings)&&const DeepCollectionEquality().equals(other.blocks, _blocks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(look),const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_warnings),const DeepCollectionEquality().hash(_blocks));
}

@override
String toString() {
    return 'WardrobeLookSaveResult(look: $look, items: $items, warnings: $warnings, blocks: $blocks)';
}


}

/// @nodoc
abstract mixin class _$WardrobeLookSaveResultCopyWith<$Res> implements $WardrobeLookSaveResultCopyWith<$Res> {
  factory _$WardrobeLookSaveResultCopyWith(_WardrobeLookSaveResult value, $Res Function(_WardrobeLookSaveResult) _then) = __$WardrobeLookSaveResultCopyWithImpl;
@override @useResult
$Res call({
 Object? look, List<WardrobeLookItem> items, List<WardrobeRuleFinding> warnings, List<WardrobeRuleFinding> blocks
});




}
/// @nodoc
class __$WardrobeLookSaveResultCopyWithImpl<$Res>
    implements _$WardrobeLookSaveResultCopyWith<$Res> {
  __$WardrobeLookSaveResultCopyWithImpl(this._self, this._then);

  final _WardrobeLookSaveResult _self;
  final $Res Function(_WardrobeLookSaveResult) _then;

/// Create a copy of WardrobeLookSaveResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? look = freezed,Object? items = null,Object? warnings = null,Object? blocks = null,}) {
  return _then(_WardrobeLookSaveResult(
look: freezed == look ? _self.look : look ,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<WardrobeLookItem>,warnings: null == warnings ? _self._warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<WardrobeRuleFinding>,blocks: null == blocks ? _self._blocks : blocks // ignore: cast_nullable_to_non_nullable
as List<WardrobeRuleFinding>,
  ));
}


}


/// @nodoc
mixin _$WardrobeLookBlockedBody {

 String get error; String? get message; List<WardrobeRuleFinding> get blocks;
/// Create a copy of WardrobeLookBlockedBody
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeLookBlockedBodyCopyWith<WardrobeLookBlockedBody> get copyWith => _$WardrobeLookBlockedBodyCopyWithImpl<WardrobeLookBlockedBody>(this as WardrobeLookBlockedBody, _$identity);

  /// Serializes this WardrobeLookBlockedBody to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeLookBlockedBody;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeLookBlockedBody&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.message, _this.message) || other.message == _this.message)&&const DeepCollectionEquality().equals(other.blocks, _this.blocks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeLookBlockedBody;
  return Object.hash(runtimeType,_this.error,_this.message,const DeepCollectionEquality().hash(_this.blocks));
}

@override
String toString() {
  final _this = this as WardrobeLookBlockedBody;
  return 'WardrobeLookBlockedBody(error: ${_this.error}, message: ${_this.message}, blocks: ${_this.blocks})';
}


}

/// @nodoc
abstract mixin class $WardrobeLookBlockedBodyCopyWith<$Res>  {
  factory $WardrobeLookBlockedBodyCopyWith(WardrobeLookBlockedBody value, $Res Function(WardrobeLookBlockedBody) _then) = _$WardrobeLookBlockedBodyCopyWithImpl;
@useResult
$Res call({
 String error, String? message, List<WardrobeRuleFinding> blocks
});




}
/// @nodoc
class _$WardrobeLookBlockedBodyCopyWithImpl<$Res>
    implements $WardrobeLookBlockedBodyCopyWith<$Res> {
  _$WardrobeLookBlockedBodyCopyWithImpl(this._self, this._then);

  final WardrobeLookBlockedBody _self;
  final $Res Function(WardrobeLookBlockedBody) _then;

/// Create a copy of WardrobeLookBlockedBody
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? error = null,Object? message = freezed,Object? blocks = null,}) {
  return _then(WardrobeLookBlockedBody(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,blocks: null == blocks ? _self.blocks : blocks // ignore: cast_nullable_to_non_nullable
as List<WardrobeRuleFinding>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeLookBlockedBody].
extension WardrobeLookBlockedBodyPatterns on WardrobeLookBlockedBody {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeLookBlockedBody value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeLookBlockedBody() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeLookBlockedBody value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeLookBlockedBody():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeLookBlockedBody value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeLookBlockedBody() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String error,  String? message,  List<WardrobeRuleFinding> blocks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeLookBlockedBody() when $default != null:
return $default(_that.error,_that.message,_that.blocks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String error,  String? message,  List<WardrobeRuleFinding> blocks)  $default,) {final _that = this;
switch (_that) {
case _WardrobeLookBlockedBody():
return $default(_that.error,_that.message,_that.blocks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String error,  String? message,  List<WardrobeRuleFinding> blocks)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeLookBlockedBody() when $default != null:
return $default(_that.error,_that.message,_that.blocks);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeLookBlockedBody implements WardrobeLookBlockedBody {
  const _WardrobeLookBlockedBody({required this.error, this.message,  List<WardrobeRuleFinding> blocks = const <WardrobeRuleFinding>[]}): _blocks = blocks;
  factory _WardrobeLookBlockedBody.fromJson(Map<String, dynamic> json) => _$WardrobeLookBlockedBodyFromJson(json);

@override final  String error;
@override final  String? message;
 final  List<WardrobeRuleFinding> _blocks;
@override@JsonKey() List<WardrobeRuleFinding> get blocks {
  if (_blocks is EqualUnmodifiableListView) return _blocks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_blocks);
}


/// Create a copy of WardrobeLookBlockedBody
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeLookBlockedBodyCopyWith<_WardrobeLookBlockedBody> get copyWith => __$WardrobeLookBlockedBodyCopyWithImpl<_WardrobeLookBlockedBody>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeLookBlockedBodyToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeLookBlockedBody&&(identical(other.error, error) || other.error == error)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.blocks, _blocks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,error,message,const DeepCollectionEquality().hash(_blocks));
}

@override
String toString() {
    return 'WardrobeLookBlockedBody(error: $error, message: $message, blocks: $blocks)';
}


}

/// @nodoc
abstract mixin class _$WardrobeLookBlockedBodyCopyWith<$Res> implements $WardrobeLookBlockedBodyCopyWith<$Res> {
  factory _$WardrobeLookBlockedBodyCopyWith(_WardrobeLookBlockedBody value, $Res Function(_WardrobeLookBlockedBody) _then) = __$WardrobeLookBlockedBodyCopyWithImpl;
@override @useResult
$Res call({
 String error, String? message, List<WardrobeRuleFinding> blocks
});




}
/// @nodoc
class __$WardrobeLookBlockedBodyCopyWithImpl<$Res>
    implements _$WardrobeLookBlockedBodyCopyWith<$Res> {
  __$WardrobeLookBlockedBodyCopyWithImpl(this._self, this._then);

  final _WardrobeLookBlockedBody _self;
  final $Res Function(_WardrobeLookBlockedBody) _then;

/// Create a copy of WardrobeLookBlockedBody
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? error = null,Object? message = freezed,Object? blocks = null,}) {
  return _then(_WardrobeLookBlockedBody(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,blocks: null == blocks ? _self._blocks : blocks // ignore: cast_nullable_to_non_nullable
as List<WardrobeRuleFinding>,
  ));
}


}


/// @nodoc
mixin _$WardrobeLookDetail {

 Object? get look; List<WardrobeLookItem> get items;
/// Create a copy of WardrobeLookDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeLookDetailCopyWith<WardrobeLookDetail> get copyWith => _$WardrobeLookDetailCopyWithImpl<WardrobeLookDetail>(this as WardrobeLookDetail, _$identity);

  /// Serializes this WardrobeLookDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeLookDetail;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeLookDetail&&const DeepCollectionEquality().equals(other.look, _this.look)&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeLookDetail;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.look),const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as WardrobeLookDetail;
  return 'WardrobeLookDetail(look: ${_this.look}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $WardrobeLookDetailCopyWith<$Res>  {
  factory $WardrobeLookDetailCopyWith(WardrobeLookDetail value, $Res Function(WardrobeLookDetail) _then) = _$WardrobeLookDetailCopyWithImpl;
@useResult
$Res call({
 Object? look, List<WardrobeLookItem> items
});




}
/// @nodoc
class _$WardrobeLookDetailCopyWithImpl<$Res>
    implements $WardrobeLookDetailCopyWith<$Res> {
  _$WardrobeLookDetailCopyWithImpl(this._self, this._then);

  final WardrobeLookDetail _self;
  final $Res Function(WardrobeLookDetail) _then;

/// Create a copy of WardrobeLookDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? look = freezed,Object? items = null,}) {
  return _then(WardrobeLookDetail(
look: freezed == look ? _self.look : look ,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<WardrobeLookItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeLookDetail].
extension WardrobeLookDetailPatterns on WardrobeLookDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeLookDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeLookDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeLookDetail value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeLookDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeLookDetail value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeLookDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Object? look,  List<WardrobeLookItem> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeLookDetail() when $default != null:
return $default(_that.look,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Object? look,  List<WardrobeLookItem> items)  $default,) {final _that = this;
switch (_that) {
case _WardrobeLookDetail():
return $default(_that.look,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Object? look,  List<WardrobeLookItem> items)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeLookDetail() when $default != null:
return $default(_that.look,_that.items);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _WardrobeLookDetail implements WardrobeLookDetail {
  const _WardrobeLookDetail({this.look,  List<WardrobeLookItem> items = const <WardrobeLookItem>[]}): _items = items;
  factory _WardrobeLookDetail.fromJson(Map<String, dynamic> json) => _$WardrobeLookDetailFromJson(json);

@override final  Object? look;
 final  List<WardrobeLookItem> _items;
@override@JsonKey() List<WardrobeLookItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of WardrobeLookDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeLookDetailCopyWith<_WardrobeLookDetail> get copyWith => __$WardrobeLookDetailCopyWithImpl<_WardrobeLookDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeLookDetailToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeLookDetail&&const DeepCollectionEquality().equals(other.look, look)&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(look),const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'WardrobeLookDetail(look: $look, items: $items)';
}


}

/// @nodoc
abstract mixin class _$WardrobeLookDetailCopyWith<$Res> implements $WardrobeLookDetailCopyWith<$Res> {
  factory _$WardrobeLookDetailCopyWith(_WardrobeLookDetail value, $Res Function(_WardrobeLookDetail) _then) = __$WardrobeLookDetailCopyWithImpl;
@override @useResult
$Res call({
 Object? look, List<WardrobeLookItem> items
});




}
/// @nodoc
class __$WardrobeLookDetailCopyWithImpl<$Res>
    implements _$WardrobeLookDetailCopyWith<$Res> {
  __$WardrobeLookDetailCopyWithImpl(this._self, this._then);

  final _WardrobeLookDetail _self;
  final $Res Function(_WardrobeLookDetail) _then;

/// Create a copy of WardrobeLookDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? look = freezed,Object? items = null,}) {
  return _then(_WardrobeLookDetail(
look: freezed == look ? _self.look : look ,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<WardrobeLookItem>,
  ));
}


}


/// @nodoc
mixin _$WardrobeLookListResponse {

 List<WardrobeRawRow> get looks;
/// Create a copy of WardrobeLookListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeLookListResponseCopyWith<WardrobeLookListResponse> get copyWith => _$WardrobeLookListResponseCopyWithImpl<WardrobeLookListResponse>(this as WardrobeLookListResponse, _$identity);

  /// Serializes this WardrobeLookListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeLookListResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeLookListResponse&&const DeepCollectionEquality().equals(other.looks, _this.looks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeLookListResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.looks));
}

@override
String toString() {
  final _this = this as WardrobeLookListResponse;
  return 'WardrobeLookListResponse(looks: ${_this.looks})';
}


}

/// @nodoc
abstract mixin class $WardrobeLookListResponseCopyWith<$Res>  {
  factory $WardrobeLookListResponseCopyWith(WardrobeLookListResponse value, $Res Function(WardrobeLookListResponse) _then) = _$WardrobeLookListResponseCopyWithImpl;
@useResult
$Res call({
 List<WardrobeRawRow> looks
});




}
/// @nodoc
class _$WardrobeLookListResponseCopyWithImpl<$Res>
    implements $WardrobeLookListResponseCopyWith<$Res> {
  _$WardrobeLookListResponseCopyWithImpl(this._self, this._then);

  final WardrobeLookListResponse _self;
  final $Res Function(WardrobeLookListResponse) _then;

/// Create a copy of WardrobeLookListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? looks = null,}) {
  return _then(WardrobeLookListResponse(
looks: null == looks ? _self.looks : looks // ignore: cast_nullable_to_non_nullable
as List<WardrobeRawRow>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeLookListResponse].
extension WardrobeLookListResponsePatterns on WardrobeLookListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeLookListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeLookListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeLookListResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeLookListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeLookListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeLookListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WardrobeRawRow> looks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeLookListResponse() when $default != null:
return $default(_that.looks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WardrobeRawRow> looks)  $default,) {final _that = this;
switch (_that) {
case _WardrobeLookListResponse():
return $default(_that.looks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WardrobeRawRow> looks)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeLookListResponse() when $default != null:
return $default(_that.looks);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeLookListResponse implements WardrobeLookListResponse {
  const _WardrobeLookListResponse({ List<WardrobeRawRow> looks = const <WardrobeRawRow>[]}): _looks = looks;
  factory _WardrobeLookListResponse.fromJson(Map<String, dynamic> json) => _$WardrobeLookListResponseFromJson(json);

 final  List<WardrobeRawRow> _looks;
@override@JsonKey() List<WardrobeRawRow> get looks {
  if (_looks is EqualUnmodifiableListView) return _looks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_looks);
}


/// Create a copy of WardrobeLookListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeLookListResponseCopyWith<_WardrobeLookListResponse> get copyWith => __$WardrobeLookListResponseCopyWithImpl<_WardrobeLookListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeLookListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeLookListResponse&&const DeepCollectionEquality().equals(other.looks, _looks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_looks));
}

@override
String toString() {
    return 'WardrobeLookListResponse(looks: $looks)';
}


}

/// @nodoc
abstract mixin class _$WardrobeLookListResponseCopyWith<$Res> implements $WardrobeLookListResponseCopyWith<$Res> {
  factory _$WardrobeLookListResponseCopyWith(_WardrobeLookListResponse value, $Res Function(_WardrobeLookListResponse) _then) = __$WardrobeLookListResponseCopyWithImpl;
@override @useResult
$Res call({
 List<WardrobeRawRow> looks
});




}
/// @nodoc
class __$WardrobeLookListResponseCopyWithImpl<$Res>
    implements _$WardrobeLookListResponseCopyWith<$Res> {
  __$WardrobeLookListResponseCopyWithImpl(this._self, this._then);

  final _WardrobeLookListResponse _self;
  final $Res Function(_WardrobeLookListResponse) _then;

/// Create a copy of WardrobeLookListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? looks = null,}) {
  return _then(_WardrobeLookListResponse(
looks: null == looks ? _self._looks : looks // ignore: cast_nullable_to_non_nullable
as List<WardrobeRawRow>,
  ));
}


}


/// @nodoc
mixin _$WardrobeLookDeleteResponse {

 bool get deleted; String get id;
/// Create a copy of WardrobeLookDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeLookDeleteResponseCopyWith<WardrobeLookDeleteResponse> get copyWith => _$WardrobeLookDeleteResponseCopyWithImpl<WardrobeLookDeleteResponse>(this as WardrobeLookDeleteResponse, _$identity);

  /// Serializes this WardrobeLookDeleteResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeLookDeleteResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeLookDeleteResponse&&(identical(other.deleted, _this.deleted) || other.deleted == _this.deleted)&&(identical(other.id, _this.id) || other.id == _this.id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeLookDeleteResponse;
  return Object.hash(runtimeType,_this.deleted,_this.id);
}

@override
String toString() {
  final _this = this as WardrobeLookDeleteResponse;
  return 'WardrobeLookDeleteResponse(deleted: ${_this.deleted}, id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $WardrobeLookDeleteResponseCopyWith<$Res>  {
  factory $WardrobeLookDeleteResponseCopyWith(WardrobeLookDeleteResponse value, $Res Function(WardrobeLookDeleteResponse) _then) = _$WardrobeLookDeleteResponseCopyWithImpl;
@useResult
$Res call({
 bool deleted, String id
});




}
/// @nodoc
class _$WardrobeLookDeleteResponseCopyWithImpl<$Res>
    implements $WardrobeLookDeleteResponseCopyWith<$Res> {
  _$WardrobeLookDeleteResponseCopyWithImpl(this._self, this._then);

  final WardrobeLookDeleteResponse _self;
  final $Res Function(WardrobeLookDeleteResponse) _then;

/// Create a copy of WardrobeLookDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? deleted = null,Object? id = null,}) {
  return _then(WardrobeLookDeleteResponse(
deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as bool,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeLookDeleteResponse].
extension WardrobeLookDeleteResponsePatterns on WardrobeLookDeleteResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeLookDeleteResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeLookDeleteResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeLookDeleteResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeLookDeleteResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeLookDeleteResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeLookDeleteResponse() when $default != null:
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
case _WardrobeLookDeleteResponse() when $default != null:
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
case _WardrobeLookDeleteResponse():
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
case _WardrobeLookDeleteResponse() when $default != null:
return $default(_that.deleted,_that.id);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeLookDeleteResponse implements WardrobeLookDeleteResponse {
  const _WardrobeLookDeleteResponse({required this.deleted, required this.id});
  factory _WardrobeLookDeleteResponse.fromJson(Map<String, dynamic> json) => _$WardrobeLookDeleteResponseFromJson(json);

@override final  bool deleted;
@override final  String id;

/// Create a copy of WardrobeLookDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeLookDeleteResponseCopyWith<_WardrobeLookDeleteResponse> get copyWith => __$WardrobeLookDeleteResponseCopyWithImpl<_WardrobeLookDeleteResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeLookDeleteResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeLookDeleteResponse&&(identical(other.deleted, deleted) || other.deleted == deleted)&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,deleted,id);
}

@override
String toString() {
    return 'WardrobeLookDeleteResponse(deleted: $deleted, id: $id)';
}


}

/// @nodoc
abstract mixin class _$WardrobeLookDeleteResponseCopyWith<$Res> implements $WardrobeLookDeleteResponseCopyWith<$Res> {
  factory _$WardrobeLookDeleteResponseCopyWith(_WardrobeLookDeleteResponse value, $Res Function(_WardrobeLookDeleteResponse) _then) = __$WardrobeLookDeleteResponseCopyWithImpl;
@override @useResult
$Res call({
 bool deleted, String id
});




}
/// @nodoc
class __$WardrobeLookDeleteResponseCopyWithImpl<$Res>
    implements _$WardrobeLookDeleteResponseCopyWith<$Res> {
  __$WardrobeLookDeleteResponseCopyWithImpl(this._self, this._then);

  final _WardrobeLookDeleteResponse _self;
  final $Res Function(_WardrobeLookDeleteResponse) _then;

/// Create a copy of WardrobeLookDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? deleted = null,Object? id = null,}) {
  return _then(_WardrobeLookDeleteResponse(
deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as bool,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardrobeLookCloneResult {

 String get newLookId; List<WardrobeLookItem> get items;
/// Create a copy of WardrobeLookCloneResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeLookCloneResultCopyWith<WardrobeLookCloneResult> get copyWith => _$WardrobeLookCloneResultCopyWithImpl<WardrobeLookCloneResult>(this as WardrobeLookCloneResult, _$identity);

  /// Serializes this WardrobeLookCloneResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeLookCloneResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeLookCloneResult&&(identical(other.newLookId, _this.newLookId) || other.newLookId == _this.newLookId)&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeLookCloneResult;
  return Object.hash(runtimeType,_this.newLookId,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as WardrobeLookCloneResult;
  return 'WardrobeLookCloneResult(newLookId: ${_this.newLookId}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $WardrobeLookCloneResultCopyWith<$Res>  {
  factory $WardrobeLookCloneResultCopyWith(WardrobeLookCloneResult value, $Res Function(WardrobeLookCloneResult) _then) = _$WardrobeLookCloneResultCopyWithImpl;
@useResult
$Res call({
 String newLookId, List<WardrobeLookItem> items
});




}
/// @nodoc
class _$WardrobeLookCloneResultCopyWithImpl<$Res>
    implements $WardrobeLookCloneResultCopyWith<$Res> {
  _$WardrobeLookCloneResultCopyWithImpl(this._self, this._then);

  final WardrobeLookCloneResult _self;
  final $Res Function(WardrobeLookCloneResult) _then;

/// Create a copy of WardrobeLookCloneResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? newLookId = null,Object? items = null,}) {
  return _then(WardrobeLookCloneResult(
newLookId: null == newLookId ? _self.newLookId : newLookId // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<WardrobeLookItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeLookCloneResult].
extension WardrobeLookCloneResultPatterns on WardrobeLookCloneResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeLookCloneResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeLookCloneResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeLookCloneResult value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeLookCloneResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeLookCloneResult value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeLookCloneResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String newLookId,  List<WardrobeLookItem> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeLookCloneResult() when $default != null:
return $default(_that.newLookId,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String newLookId,  List<WardrobeLookItem> items)  $default,) {final _that = this;
switch (_that) {
case _WardrobeLookCloneResult():
return $default(_that.newLookId,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String newLookId,  List<WardrobeLookItem> items)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeLookCloneResult() when $default != null:
return $default(_that.newLookId,_that.items);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeLookCloneResult implements WardrobeLookCloneResult {
  const _WardrobeLookCloneResult({required this.newLookId,  List<WardrobeLookItem> items = const <WardrobeLookItem>[]}): _items = items;
  factory _WardrobeLookCloneResult.fromJson(Map<String, dynamic> json) => _$WardrobeLookCloneResultFromJson(json);

@override final  String newLookId;
 final  List<WardrobeLookItem> _items;
@override@JsonKey() List<WardrobeLookItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of WardrobeLookCloneResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeLookCloneResultCopyWith<_WardrobeLookCloneResult> get copyWith => __$WardrobeLookCloneResultCopyWithImpl<_WardrobeLookCloneResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeLookCloneResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeLookCloneResult&&(identical(other.newLookId, newLookId) || other.newLookId == newLookId)&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,newLookId,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'WardrobeLookCloneResult(newLookId: $newLookId, items: $items)';
}


}

/// @nodoc
abstract mixin class _$WardrobeLookCloneResultCopyWith<$Res> implements $WardrobeLookCloneResultCopyWith<$Res> {
  factory _$WardrobeLookCloneResultCopyWith(_WardrobeLookCloneResult value, $Res Function(_WardrobeLookCloneResult) _then) = __$WardrobeLookCloneResultCopyWithImpl;
@override @useResult
$Res call({
 String newLookId, List<WardrobeLookItem> items
});




}
/// @nodoc
class __$WardrobeLookCloneResultCopyWithImpl<$Res>
    implements _$WardrobeLookCloneResultCopyWith<$Res> {
  __$WardrobeLookCloneResultCopyWithImpl(this._self, this._then);

  final _WardrobeLookCloneResult _self;
  final $Res Function(_WardrobeLookCloneResult) _then;

/// Create a copy of WardrobeLookCloneResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? newLookId = null,Object? items = null,}) {
  return _then(_WardrobeLookCloneResult(
newLookId: null == newLookId ? _self.newLookId : newLookId // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<WardrobeLookItem>,
  ));
}


}


/// @nodoc
mixin _$WardrobeLookSwapResponse {

 bool get swapped; String get lookId; String get oldItemId; String get newItemId;
/// Create a copy of WardrobeLookSwapResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeLookSwapResponseCopyWith<WardrobeLookSwapResponse> get copyWith => _$WardrobeLookSwapResponseCopyWithImpl<WardrobeLookSwapResponse>(this as WardrobeLookSwapResponse, _$identity);

  /// Serializes this WardrobeLookSwapResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeLookSwapResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeLookSwapResponse&&(identical(other.swapped, _this.swapped) || other.swapped == _this.swapped)&&(identical(other.lookId, _this.lookId) || other.lookId == _this.lookId)&&(identical(other.oldItemId, _this.oldItemId) || other.oldItemId == _this.oldItemId)&&(identical(other.newItemId, _this.newItemId) || other.newItemId == _this.newItemId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeLookSwapResponse;
  return Object.hash(runtimeType,_this.swapped,_this.lookId,_this.oldItemId,_this.newItemId);
}

@override
String toString() {
  final _this = this as WardrobeLookSwapResponse;
  return 'WardrobeLookSwapResponse(swapped: ${_this.swapped}, lookId: ${_this.lookId}, oldItemId: ${_this.oldItemId}, newItemId: ${_this.newItemId})';
}


}

/// @nodoc
abstract mixin class $WardrobeLookSwapResponseCopyWith<$Res>  {
  factory $WardrobeLookSwapResponseCopyWith(WardrobeLookSwapResponse value, $Res Function(WardrobeLookSwapResponse) _then) = _$WardrobeLookSwapResponseCopyWithImpl;
@useResult
$Res call({
 bool swapped, String lookId, String oldItemId, String newItemId
});




}
/// @nodoc
class _$WardrobeLookSwapResponseCopyWithImpl<$Res>
    implements $WardrobeLookSwapResponseCopyWith<$Res> {
  _$WardrobeLookSwapResponseCopyWithImpl(this._self, this._then);

  final WardrobeLookSwapResponse _self;
  final $Res Function(WardrobeLookSwapResponse) _then;

/// Create a copy of WardrobeLookSwapResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? swapped = null,Object? lookId = null,Object? oldItemId = null,Object? newItemId = null,}) {
  return _then(WardrobeLookSwapResponse(
swapped: null == swapped ? _self.swapped : swapped // ignore: cast_nullable_to_non_nullable
as bool,lookId: null == lookId ? _self.lookId : lookId // ignore: cast_nullable_to_non_nullable
as String,oldItemId: null == oldItemId ? _self.oldItemId : oldItemId // ignore: cast_nullable_to_non_nullable
as String,newItemId: null == newItemId ? _self.newItemId : newItemId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeLookSwapResponse].
extension WardrobeLookSwapResponsePatterns on WardrobeLookSwapResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeLookSwapResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeLookSwapResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeLookSwapResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeLookSwapResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeLookSwapResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeLookSwapResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool swapped,  String lookId,  String oldItemId,  String newItemId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeLookSwapResponse() when $default != null:
return $default(_that.swapped,_that.lookId,_that.oldItemId,_that.newItemId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool swapped,  String lookId,  String oldItemId,  String newItemId)  $default,) {final _that = this;
switch (_that) {
case _WardrobeLookSwapResponse():
return $default(_that.swapped,_that.lookId,_that.oldItemId,_that.newItemId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool swapped,  String lookId,  String oldItemId,  String newItemId)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeLookSwapResponse() when $default != null:
return $default(_that.swapped,_that.lookId,_that.oldItemId,_that.newItemId);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeLookSwapResponse implements WardrobeLookSwapResponse {
  const _WardrobeLookSwapResponse({required this.swapped, required this.lookId, required this.oldItemId, required this.newItemId});
  factory _WardrobeLookSwapResponse.fromJson(Map<String, dynamic> json) => _$WardrobeLookSwapResponseFromJson(json);

@override final  bool swapped;
@override final  String lookId;
@override final  String oldItemId;
@override final  String newItemId;

/// Create a copy of WardrobeLookSwapResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeLookSwapResponseCopyWith<_WardrobeLookSwapResponse> get copyWith => __$WardrobeLookSwapResponseCopyWithImpl<_WardrobeLookSwapResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeLookSwapResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeLookSwapResponse&&(identical(other.swapped, swapped) || other.swapped == swapped)&&(identical(other.lookId, lookId) || other.lookId == lookId)&&(identical(other.oldItemId, oldItemId) || other.oldItemId == oldItemId)&&(identical(other.newItemId, newItemId) || other.newItemId == newItemId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,swapped,lookId,oldItemId,newItemId);
}

@override
String toString() {
    return 'WardrobeLookSwapResponse(swapped: $swapped, lookId: $lookId, oldItemId: $oldItemId, newItemId: $newItemId)';
}


}

/// @nodoc
abstract mixin class _$WardrobeLookSwapResponseCopyWith<$Res> implements $WardrobeLookSwapResponseCopyWith<$Res> {
  factory _$WardrobeLookSwapResponseCopyWith(_WardrobeLookSwapResponse value, $Res Function(_WardrobeLookSwapResponse) _then) = __$WardrobeLookSwapResponseCopyWithImpl;
@override @useResult
$Res call({
 bool swapped, String lookId, String oldItemId, String newItemId
});




}
/// @nodoc
class __$WardrobeLookSwapResponseCopyWithImpl<$Res>
    implements _$WardrobeLookSwapResponseCopyWith<$Res> {
  __$WardrobeLookSwapResponseCopyWithImpl(this._self, this._then);

  final _WardrobeLookSwapResponse _self;
  final $Res Function(_WardrobeLookSwapResponse) _then;

/// Create a copy of WardrobeLookSwapResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? swapped = null,Object? lookId = null,Object? oldItemId = null,Object? newItemId = null,}) {
  return _then(_WardrobeLookSwapResponse(
swapped: null == swapped ? _self.swapped : swapped // ignore: cast_nullable_to_non_nullable
as bool,lookId: null == lookId ? _self.lookId : lookId // ignore: cast_nullable_to_non_nullable
as String,oldItemId: null == oldItemId ? _self.oldItemId : oldItemId // ignore: cast_nullable_to_non_nullable
as String,newItemId: null == newItemId ? _self.newItemId : newItemId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardrobeLookRemoveItemResponse {

 bool get removed; String get lookId; String get itemId;
/// Create a copy of WardrobeLookRemoveItemResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeLookRemoveItemResponseCopyWith<WardrobeLookRemoveItemResponse> get copyWith => _$WardrobeLookRemoveItemResponseCopyWithImpl<WardrobeLookRemoveItemResponse>(this as WardrobeLookRemoveItemResponse, _$identity);

  /// Serializes this WardrobeLookRemoveItemResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeLookRemoveItemResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeLookRemoveItemResponse&&(identical(other.removed, _this.removed) || other.removed == _this.removed)&&(identical(other.lookId, _this.lookId) || other.lookId == _this.lookId)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeLookRemoveItemResponse;
  return Object.hash(runtimeType,_this.removed,_this.lookId,_this.itemId);
}

@override
String toString() {
  final _this = this as WardrobeLookRemoveItemResponse;
  return 'WardrobeLookRemoveItemResponse(removed: ${_this.removed}, lookId: ${_this.lookId}, itemId: ${_this.itemId})';
}


}

/// @nodoc
abstract mixin class $WardrobeLookRemoveItemResponseCopyWith<$Res>  {
  factory $WardrobeLookRemoveItemResponseCopyWith(WardrobeLookRemoveItemResponse value, $Res Function(WardrobeLookRemoveItemResponse) _then) = _$WardrobeLookRemoveItemResponseCopyWithImpl;
@useResult
$Res call({
 bool removed, String lookId, String itemId
});




}
/// @nodoc
class _$WardrobeLookRemoveItemResponseCopyWithImpl<$Res>
    implements $WardrobeLookRemoveItemResponseCopyWith<$Res> {
  _$WardrobeLookRemoveItemResponseCopyWithImpl(this._self, this._then);

  final WardrobeLookRemoveItemResponse _self;
  final $Res Function(WardrobeLookRemoveItemResponse) _then;

/// Create a copy of WardrobeLookRemoveItemResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? removed = null,Object? lookId = null,Object? itemId = null,}) {
  return _then(WardrobeLookRemoveItemResponse(
removed: null == removed ? _self.removed : removed // ignore: cast_nullable_to_non_nullable
as bool,lookId: null == lookId ? _self.lookId : lookId // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeLookRemoveItemResponse].
extension WardrobeLookRemoveItemResponsePatterns on WardrobeLookRemoveItemResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeLookRemoveItemResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeLookRemoveItemResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeLookRemoveItemResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeLookRemoveItemResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeLookRemoveItemResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeLookRemoveItemResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool removed,  String lookId,  String itemId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeLookRemoveItemResponse() when $default != null:
return $default(_that.removed,_that.lookId,_that.itemId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool removed,  String lookId,  String itemId)  $default,) {final _that = this;
switch (_that) {
case _WardrobeLookRemoveItemResponse():
return $default(_that.removed,_that.lookId,_that.itemId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool removed,  String lookId,  String itemId)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeLookRemoveItemResponse() when $default != null:
return $default(_that.removed,_that.lookId,_that.itemId);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeLookRemoveItemResponse implements WardrobeLookRemoveItemResponse {
  const _WardrobeLookRemoveItemResponse({required this.removed, required this.lookId, required this.itemId});
  factory _WardrobeLookRemoveItemResponse.fromJson(Map<String, dynamic> json) => _$WardrobeLookRemoveItemResponseFromJson(json);

@override final  bool removed;
@override final  String lookId;
@override final  String itemId;

/// Create a copy of WardrobeLookRemoveItemResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeLookRemoveItemResponseCopyWith<_WardrobeLookRemoveItemResponse> get copyWith => __$WardrobeLookRemoveItemResponseCopyWithImpl<_WardrobeLookRemoveItemResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeLookRemoveItemResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeLookRemoveItemResponse&&(identical(other.removed, removed) || other.removed == removed)&&(identical(other.lookId, lookId) || other.lookId == lookId)&&(identical(other.itemId, itemId) || other.itemId == itemId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,removed,lookId,itemId);
}

@override
String toString() {
    return 'WardrobeLookRemoveItemResponse(removed: $removed, lookId: $lookId, itemId: $itemId)';
}


}

/// @nodoc
abstract mixin class _$WardrobeLookRemoveItemResponseCopyWith<$Res> implements $WardrobeLookRemoveItemResponseCopyWith<$Res> {
  factory _$WardrobeLookRemoveItemResponseCopyWith(_WardrobeLookRemoveItemResponse value, $Res Function(_WardrobeLookRemoveItemResponse) _then) = __$WardrobeLookRemoveItemResponseCopyWithImpl;
@override @useResult
$Res call({
 bool removed, String lookId, String itemId
});




}
/// @nodoc
class __$WardrobeLookRemoveItemResponseCopyWithImpl<$Res>
    implements _$WardrobeLookRemoveItemResponseCopyWith<$Res> {
  __$WardrobeLookRemoveItemResponseCopyWithImpl(this._self, this._then);

  final _WardrobeLookRemoveItemResponse _self;
  final $Res Function(_WardrobeLookRemoveItemResponse) _then;

/// Create a copy of WardrobeLookRemoveItemResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? removed = null,Object? lookId = null,Object? itemId = null,}) {
  return _then(_WardrobeLookRemoveItemResponse(
removed: null == removed ? _self.removed : removed // ignore: cast_nullable_to_non_nullable
as bool,lookId: null == lookId ? _self.lookId : lookId // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardrobeRule {

 String get id; String get groupId; String get kind; String get subjectKind; String get subjectValue; String get targetKind; String get targetValue; String get severity; String get reason; bool get enabled;
/// Create a copy of WardrobeRule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeRuleCopyWith<WardrobeRule> get copyWith => _$WardrobeRuleCopyWithImpl<WardrobeRule>(this as WardrobeRule, _$identity);

  /// Serializes this WardrobeRule to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeRule;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeRule&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.subjectKind, _this.subjectKind) || other.subjectKind == _this.subjectKind)&&(identical(other.subjectValue, _this.subjectValue) || other.subjectValue == _this.subjectValue)&&(identical(other.targetKind, _this.targetKind) || other.targetKind == _this.targetKind)&&(identical(other.targetValue, _this.targetValue) || other.targetValue == _this.targetValue)&&(identical(other.severity, _this.severity) || other.severity == _this.severity)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeRule;
  return Object.hash(runtimeType,_this.id,_this.groupId,_this.kind,_this.subjectKind,_this.subjectValue,_this.targetKind,_this.targetValue,_this.severity,_this.reason,_this.enabled);
}

@override
String toString() {
  final _this = this as WardrobeRule;
  return 'WardrobeRule(id: ${_this.id}, groupId: ${_this.groupId}, kind: ${_this.kind}, subjectKind: ${_this.subjectKind}, subjectValue: ${_this.subjectValue}, targetKind: ${_this.targetKind}, targetValue: ${_this.targetValue}, severity: ${_this.severity}, reason: ${_this.reason}, enabled: ${_this.enabled})';
}


}

/// @nodoc
abstract mixin class $WardrobeRuleCopyWith<$Res>  {
  factory $WardrobeRuleCopyWith(WardrobeRule value, $Res Function(WardrobeRule) _then) = _$WardrobeRuleCopyWithImpl;
@useResult
$Res call({
 String id, String groupId, String kind, String subjectKind, String subjectValue, String targetKind, String targetValue, String severity, String reason, bool enabled
});




}
/// @nodoc
class _$WardrobeRuleCopyWithImpl<$Res>
    implements $WardrobeRuleCopyWith<$Res> {
  _$WardrobeRuleCopyWithImpl(this._self, this._then);

  final WardrobeRule _self;
  final $Res Function(WardrobeRule) _then;

/// Create a copy of WardrobeRule
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? groupId = null,Object? kind = null,Object? subjectKind = null,Object? subjectValue = null,Object? targetKind = null,Object? targetValue = null,Object? severity = null,Object? reason = null,Object? enabled = null,}) {
  return _then(WardrobeRule(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,subjectKind: null == subjectKind ? _self.subjectKind : subjectKind // ignore: cast_nullable_to_non_nullable
as String,subjectValue: null == subjectValue ? _self.subjectValue : subjectValue // ignore: cast_nullable_to_non_nullable
as String,targetKind: null == targetKind ? _self.targetKind : targetKind // ignore: cast_nullable_to_non_nullable
as String,targetValue: null == targetValue ? _self.targetValue : targetValue // ignore: cast_nullable_to_non_nullable
as String,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeRule].
extension WardrobeRulePatterns on WardrobeRule {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeRule value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeRule() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeRule value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeRule():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeRule value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeRule() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String groupId,  String kind,  String subjectKind,  String subjectValue,  String targetKind,  String targetValue,  String severity,  String reason,  bool enabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeRule() when $default != null:
return $default(_that.id,_that.groupId,_that.kind,_that.subjectKind,_that.subjectValue,_that.targetKind,_that.targetValue,_that.severity,_that.reason,_that.enabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String groupId,  String kind,  String subjectKind,  String subjectValue,  String targetKind,  String targetValue,  String severity,  String reason,  bool enabled)  $default,) {final _that = this;
switch (_that) {
case _WardrobeRule():
return $default(_that.id,_that.groupId,_that.kind,_that.subjectKind,_that.subjectValue,_that.targetKind,_that.targetValue,_that.severity,_that.reason,_that.enabled);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String groupId,  String kind,  String subjectKind,  String subjectValue,  String targetKind,  String targetValue,  String severity,  String reason,  bool enabled)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeRule() when $default != null:
return $default(_that.id,_that.groupId,_that.kind,_that.subjectKind,_that.subjectValue,_that.targetKind,_that.targetValue,_that.severity,_that.reason,_that.enabled);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeRule implements WardrobeRule {
  const _WardrobeRule({required this.id, this.groupId = '', required this.kind, required this.subjectKind, required this.subjectValue, required this.targetKind, required this.targetValue, required this.severity, this.reason = '', this.enabled = false});
  factory _WardrobeRule.fromJson(Map<String, dynamic> json) => _$WardrobeRuleFromJson(json);

@override final  String id;
@override@JsonKey() final  String groupId;
@override final  String kind;
@override final  String subjectKind;
@override final  String subjectValue;
@override final  String targetKind;
@override final  String targetValue;
@override final  String severity;
@override@JsonKey() final  String reason;
@override@JsonKey() final  bool enabled;

/// Create a copy of WardrobeRule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeRuleCopyWith<_WardrobeRule> get copyWith => __$WardrobeRuleCopyWithImpl<_WardrobeRule>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeRuleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeRule&&(identical(other.id, id) || other.id == id)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.subjectKind, subjectKind) || other.subjectKind == subjectKind)&&(identical(other.subjectValue, subjectValue) || other.subjectValue == subjectValue)&&(identical(other.targetKind, targetKind) || other.targetKind == targetKind)&&(identical(other.targetValue, targetValue) || other.targetValue == targetValue)&&(identical(other.severity, severity) || other.severity == severity)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.enabled, enabled) || other.enabled == enabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,groupId,kind,subjectKind,subjectValue,targetKind,targetValue,severity,reason,enabled);
}

@override
String toString() {
    return 'WardrobeRule(id: $id, groupId: $groupId, kind: $kind, subjectKind: $subjectKind, subjectValue: $subjectValue, targetKind: $targetKind, targetValue: $targetValue, severity: $severity, reason: $reason, enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class _$WardrobeRuleCopyWith<$Res> implements $WardrobeRuleCopyWith<$Res> {
  factory _$WardrobeRuleCopyWith(_WardrobeRule value, $Res Function(_WardrobeRule) _then) = __$WardrobeRuleCopyWithImpl;
@override @useResult
$Res call({
 String id, String groupId, String kind, String subjectKind, String subjectValue, String targetKind, String targetValue, String severity, String reason, bool enabled
});




}
/// @nodoc
class __$WardrobeRuleCopyWithImpl<$Res>
    implements _$WardrobeRuleCopyWith<$Res> {
  __$WardrobeRuleCopyWithImpl(this._self, this._then);

  final _WardrobeRule _self;
  final $Res Function(_WardrobeRule) _then;

/// Create a copy of WardrobeRule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? groupId = null,Object? kind = null,Object? subjectKind = null,Object? subjectValue = null,Object? targetKind = null,Object? targetValue = null,Object? severity = null,Object? reason = null,Object? enabled = null,}) {
  return _then(_WardrobeRule(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,subjectKind: null == subjectKind ? _self.subjectKind : subjectKind // ignore: cast_nullable_to_non_nullable
as String,subjectValue: null == subjectValue ? _self.subjectValue : subjectValue // ignore: cast_nullable_to_non_nullable
as String,targetKind: null == targetKind ? _self.targetKind : targetKind // ignore: cast_nullable_to_non_nullable
as String,targetValue: null == targetValue ? _self.targetValue : targetValue // ignore: cast_nullable_to_non_nullable
as String,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$WardrobeRuleWriteRequest {

 String get kind; String get subjectKind; String get subjectValue; String get targetKind; String get targetValue; String get severity; String get reason; bool? get enabled;
/// Create a copy of WardrobeRuleWriteRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeRuleWriteRequestCopyWith<WardrobeRuleWriteRequest> get copyWith => _$WardrobeRuleWriteRequestCopyWithImpl<WardrobeRuleWriteRequest>(this as WardrobeRuleWriteRequest, _$identity);

  /// Serializes this WardrobeRuleWriteRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeRuleWriteRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeRuleWriteRequest&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.subjectKind, _this.subjectKind) || other.subjectKind == _this.subjectKind)&&(identical(other.subjectValue, _this.subjectValue) || other.subjectValue == _this.subjectValue)&&(identical(other.targetKind, _this.targetKind) || other.targetKind == _this.targetKind)&&(identical(other.targetValue, _this.targetValue) || other.targetValue == _this.targetValue)&&(identical(other.severity, _this.severity) || other.severity == _this.severity)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeRuleWriteRequest;
  return Object.hash(runtimeType,_this.kind,_this.subjectKind,_this.subjectValue,_this.targetKind,_this.targetValue,_this.severity,_this.reason,_this.enabled);
}

@override
String toString() {
  final _this = this as WardrobeRuleWriteRequest;
  return 'WardrobeRuleWriteRequest(kind: ${_this.kind}, subjectKind: ${_this.subjectKind}, subjectValue: ${_this.subjectValue}, targetKind: ${_this.targetKind}, targetValue: ${_this.targetValue}, severity: ${_this.severity}, reason: ${_this.reason}, enabled: ${_this.enabled})';
}


}

/// @nodoc
abstract mixin class $WardrobeRuleWriteRequestCopyWith<$Res>  {
  factory $WardrobeRuleWriteRequestCopyWith(WardrobeRuleWriteRequest value, $Res Function(WardrobeRuleWriteRequest) _then) = _$WardrobeRuleWriteRequestCopyWithImpl;
@useResult
$Res call({
 String kind, String subjectKind, String subjectValue, String targetKind, String targetValue, String severity, String reason, bool? enabled
});




}
/// @nodoc
class _$WardrobeRuleWriteRequestCopyWithImpl<$Res>
    implements $WardrobeRuleWriteRequestCopyWith<$Res> {
  _$WardrobeRuleWriteRequestCopyWithImpl(this._self, this._then);

  final WardrobeRuleWriteRequest _self;
  final $Res Function(WardrobeRuleWriteRequest) _then;

/// Create a copy of WardrobeRuleWriteRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? subjectKind = null,Object? subjectValue = null,Object? targetKind = null,Object? targetValue = null,Object? severity = null,Object? reason = null,Object? enabled = freezed,}) {
  return _then(WardrobeRuleWriteRequest(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,subjectKind: null == subjectKind ? _self.subjectKind : subjectKind // ignore: cast_nullable_to_non_nullable
as String,subjectValue: null == subjectValue ? _self.subjectValue : subjectValue // ignore: cast_nullable_to_non_nullable
as String,targetKind: null == targetKind ? _self.targetKind : targetKind // ignore: cast_nullable_to_non_nullable
as String,targetValue: null == targetValue ? _self.targetValue : targetValue // ignore: cast_nullable_to_non_nullable
as String,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,enabled: freezed == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeRuleWriteRequest].
extension WardrobeRuleWriteRequestPatterns on WardrobeRuleWriteRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeRuleWriteRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeRuleWriteRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeRuleWriteRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeRuleWriteRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeRuleWriteRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeRuleWriteRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kind,  String subjectKind,  String subjectValue,  String targetKind,  String targetValue,  String severity,  String reason,  bool? enabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeRuleWriteRequest() when $default != null:
return $default(_that.kind,_that.subjectKind,_that.subjectValue,_that.targetKind,_that.targetValue,_that.severity,_that.reason,_that.enabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kind,  String subjectKind,  String subjectValue,  String targetKind,  String targetValue,  String severity,  String reason,  bool? enabled)  $default,) {final _that = this;
switch (_that) {
case _WardrobeRuleWriteRequest():
return $default(_that.kind,_that.subjectKind,_that.subjectValue,_that.targetKind,_that.targetValue,_that.severity,_that.reason,_that.enabled);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kind,  String subjectKind,  String subjectValue,  String targetKind,  String targetValue,  String severity,  String reason,  bool? enabled)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeRuleWriteRequest() when $default != null:
return $default(_that.kind,_that.subjectKind,_that.subjectValue,_that.targetKind,_that.targetValue,_that.severity,_that.reason,_that.enabled);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeRuleWriteRequest implements WardrobeRuleWriteRequest {
  const _WardrobeRuleWriteRequest({required this.kind, required this.subjectKind, required this.subjectValue, required this.targetKind, required this.targetValue, required this.severity, required this.reason, this.enabled});
  factory _WardrobeRuleWriteRequest.fromJson(Map<String, dynamic> json) => _$WardrobeRuleWriteRequestFromJson(json);

@override final  String kind;
@override final  String subjectKind;
@override final  String subjectValue;
@override final  String targetKind;
@override final  String targetValue;
@override final  String severity;
@override final  String reason;
@override final  bool? enabled;

/// Create a copy of WardrobeRuleWriteRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeRuleWriteRequestCopyWith<_WardrobeRuleWriteRequest> get copyWith => __$WardrobeRuleWriteRequestCopyWithImpl<_WardrobeRuleWriteRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeRuleWriteRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeRuleWriteRequest&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.subjectKind, subjectKind) || other.subjectKind == subjectKind)&&(identical(other.subjectValue, subjectValue) || other.subjectValue == subjectValue)&&(identical(other.targetKind, targetKind) || other.targetKind == targetKind)&&(identical(other.targetValue, targetValue) || other.targetValue == targetValue)&&(identical(other.severity, severity) || other.severity == severity)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.enabled, enabled) || other.enabled == enabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kind,subjectKind,subjectValue,targetKind,targetValue,severity,reason,enabled);
}

@override
String toString() {
    return 'WardrobeRuleWriteRequest(kind: $kind, subjectKind: $subjectKind, subjectValue: $subjectValue, targetKind: $targetKind, targetValue: $targetValue, severity: $severity, reason: $reason, enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class _$WardrobeRuleWriteRequestCopyWith<$Res> implements $WardrobeRuleWriteRequestCopyWith<$Res> {
  factory _$WardrobeRuleWriteRequestCopyWith(_WardrobeRuleWriteRequest value, $Res Function(_WardrobeRuleWriteRequest) _then) = __$WardrobeRuleWriteRequestCopyWithImpl;
@override @useResult
$Res call({
 String kind, String subjectKind, String subjectValue, String targetKind, String targetValue, String severity, String reason, bool? enabled
});




}
/// @nodoc
class __$WardrobeRuleWriteRequestCopyWithImpl<$Res>
    implements _$WardrobeRuleWriteRequestCopyWith<$Res> {
  __$WardrobeRuleWriteRequestCopyWithImpl(this._self, this._then);

  final _WardrobeRuleWriteRequest _self;
  final $Res Function(_WardrobeRuleWriteRequest) _then;

/// Create a copy of WardrobeRuleWriteRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? subjectKind = null,Object? subjectValue = null,Object? targetKind = null,Object? targetValue = null,Object? severity = null,Object? reason = null,Object? enabled = freezed,}) {
  return _then(_WardrobeRuleWriteRequest(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,subjectKind: null == subjectKind ? _self.subjectKind : subjectKind // ignore: cast_nullable_to_non_nullable
as String,subjectValue: null == subjectValue ? _self.subjectValue : subjectValue // ignore: cast_nullable_to_non_nullable
as String,targetKind: null == targetKind ? _self.targetKind : targetKind // ignore: cast_nullable_to_non_nullable
as String,targetValue: null == targetValue ? _self.targetValue : targetValue // ignore: cast_nullable_to_non_nullable
as String,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,enabled: freezed == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$WardrobeRulesListResponse {

 List<WardrobeRule> get rules;
/// Create a copy of WardrobeRulesListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeRulesListResponseCopyWith<WardrobeRulesListResponse> get copyWith => _$WardrobeRulesListResponseCopyWithImpl<WardrobeRulesListResponse>(this as WardrobeRulesListResponse, _$identity);

  /// Serializes this WardrobeRulesListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeRulesListResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeRulesListResponse&&const DeepCollectionEquality().equals(other.rules, _this.rules));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeRulesListResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.rules));
}

@override
String toString() {
  final _this = this as WardrobeRulesListResponse;
  return 'WardrobeRulesListResponse(rules: ${_this.rules})';
}


}

/// @nodoc
abstract mixin class $WardrobeRulesListResponseCopyWith<$Res>  {
  factory $WardrobeRulesListResponseCopyWith(WardrobeRulesListResponse value, $Res Function(WardrobeRulesListResponse) _then) = _$WardrobeRulesListResponseCopyWithImpl;
@useResult
$Res call({
 List<WardrobeRule> rules
});




}
/// @nodoc
class _$WardrobeRulesListResponseCopyWithImpl<$Res>
    implements $WardrobeRulesListResponseCopyWith<$Res> {
  _$WardrobeRulesListResponseCopyWithImpl(this._self, this._then);

  final WardrobeRulesListResponse _self;
  final $Res Function(WardrobeRulesListResponse) _then;

/// Create a copy of WardrobeRulesListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rules = null,}) {
  return _then(WardrobeRulesListResponse(
rules: null == rules ? _self.rules : rules // ignore: cast_nullable_to_non_nullable
as List<WardrobeRule>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeRulesListResponse].
extension WardrobeRulesListResponsePatterns on WardrobeRulesListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeRulesListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeRulesListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeRulesListResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeRulesListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeRulesListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeRulesListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WardrobeRule> rules)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeRulesListResponse() when $default != null:
return $default(_that.rules);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WardrobeRule> rules)  $default,) {final _that = this;
switch (_that) {
case _WardrobeRulesListResponse():
return $default(_that.rules);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WardrobeRule> rules)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeRulesListResponse() when $default != null:
return $default(_that.rules);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeRulesListResponse implements WardrobeRulesListResponse {
  const _WardrobeRulesListResponse({ List<WardrobeRule> rules = const <WardrobeRule>[]}): _rules = rules;
  factory _WardrobeRulesListResponse.fromJson(Map<String, dynamic> json) => _$WardrobeRulesListResponseFromJson(json);

 final  List<WardrobeRule> _rules;
@override@JsonKey() List<WardrobeRule> get rules {
  if (_rules is EqualUnmodifiableListView) return _rules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rules);
}


/// Create a copy of WardrobeRulesListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeRulesListResponseCopyWith<_WardrobeRulesListResponse> get copyWith => __$WardrobeRulesListResponseCopyWithImpl<_WardrobeRulesListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeRulesListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeRulesListResponse&&const DeepCollectionEquality().equals(other.rules, _rules));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_rules));
}

@override
String toString() {
    return 'WardrobeRulesListResponse(rules: $rules)';
}


}

/// @nodoc
abstract mixin class _$WardrobeRulesListResponseCopyWith<$Res> implements $WardrobeRulesListResponseCopyWith<$Res> {
  factory _$WardrobeRulesListResponseCopyWith(_WardrobeRulesListResponse value, $Res Function(_WardrobeRulesListResponse) _then) = __$WardrobeRulesListResponseCopyWithImpl;
@override @useResult
$Res call({
 List<WardrobeRule> rules
});




}
/// @nodoc
class __$WardrobeRulesListResponseCopyWithImpl<$Res>
    implements _$WardrobeRulesListResponseCopyWith<$Res> {
  __$WardrobeRulesListResponseCopyWithImpl(this._self, this._then);

  final _WardrobeRulesListResponse _self;
  final $Res Function(_WardrobeRulesListResponse) _then;

/// Create a copy of WardrobeRulesListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rules = null,}) {
  return _then(_WardrobeRulesListResponse(
rules: null == rules ? _self._rules : rules // ignore: cast_nullable_to_non_nullable
as List<WardrobeRule>,
  ));
}


}


/// @nodoc
mixin _$WardrobeRuleDeleteResponse {

 bool get deleted; String get id;
/// Create a copy of WardrobeRuleDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeRuleDeleteResponseCopyWith<WardrobeRuleDeleteResponse> get copyWith => _$WardrobeRuleDeleteResponseCopyWithImpl<WardrobeRuleDeleteResponse>(this as WardrobeRuleDeleteResponse, _$identity);

  /// Serializes this WardrobeRuleDeleteResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeRuleDeleteResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeRuleDeleteResponse&&(identical(other.deleted, _this.deleted) || other.deleted == _this.deleted)&&(identical(other.id, _this.id) || other.id == _this.id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeRuleDeleteResponse;
  return Object.hash(runtimeType,_this.deleted,_this.id);
}

@override
String toString() {
  final _this = this as WardrobeRuleDeleteResponse;
  return 'WardrobeRuleDeleteResponse(deleted: ${_this.deleted}, id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $WardrobeRuleDeleteResponseCopyWith<$Res>  {
  factory $WardrobeRuleDeleteResponseCopyWith(WardrobeRuleDeleteResponse value, $Res Function(WardrobeRuleDeleteResponse) _then) = _$WardrobeRuleDeleteResponseCopyWithImpl;
@useResult
$Res call({
 bool deleted, String id
});




}
/// @nodoc
class _$WardrobeRuleDeleteResponseCopyWithImpl<$Res>
    implements $WardrobeRuleDeleteResponseCopyWith<$Res> {
  _$WardrobeRuleDeleteResponseCopyWithImpl(this._self, this._then);

  final WardrobeRuleDeleteResponse _self;
  final $Res Function(WardrobeRuleDeleteResponse) _then;

/// Create a copy of WardrobeRuleDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? deleted = null,Object? id = null,}) {
  return _then(WardrobeRuleDeleteResponse(
deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as bool,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeRuleDeleteResponse].
extension WardrobeRuleDeleteResponsePatterns on WardrobeRuleDeleteResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeRuleDeleteResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeRuleDeleteResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeRuleDeleteResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeRuleDeleteResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeRuleDeleteResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeRuleDeleteResponse() when $default != null:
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
case _WardrobeRuleDeleteResponse() when $default != null:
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
case _WardrobeRuleDeleteResponse():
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
case _WardrobeRuleDeleteResponse() when $default != null:
return $default(_that.deleted,_that.id);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeRuleDeleteResponse implements WardrobeRuleDeleteResponse {
  const _WardrobeRuleDeleteResponse({required this.deleted, required this.id});
  factory _WardrobeRuleDeleteResponse.fromJson(Map<String, dynamic> json) => _$WardrobeRuleDeleteResponseFromJson(json);

@override final  bool deleted;
@override final  String id;

/// Create a copy of WardrobeRuleDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeRuleDeleteResponseCopyWith<_WardrobeRuleDeleteResponse> get copyWith => __$WardrobeRuleDeleteResponseCopyWithImpl<_WardrobeRuleDeleteResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeRuleDeleteResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeRuleDeleteResponse&&(identical(other.deleted, deleted) || other.deleted == deleted)&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,deleted,id);
}

@override
String toString() {
    return 'WardrobeRuleDeleteResponse(deleted: $deleted, id: $id)';
}


}

/// @nodoc
abstract mixin class _$WardrobeRuleDeleteResponseCopyWith<$Res> implements $WardrobeRuleDeleteResponseCopyWith<$Res> {
  factory _$WardrobeRuleDeleteResponseCopyWith(_WardrobeRuleDeleteResponse value, $Res Function(_WardrobeRuleDeleteResponse) _then) = __$WardrobeRuleDeleteResponseCopyWithImpl;
@override @useResult
$Res call({
 bool deleted, String id
});




}
/// @nodoc
class __$WardrobeRuleDeleteResponseCopyWithImpl<$Res>
    implements _$WardrobeRuleDeleteResponseCopyWith<$Res> {
  __$WardrobeRuleDeleteResponseCopyWithImpl(this._self, this._then);

  final _WardrobeRuleDeleteResponse _self;
  final $Res Function(_WardrobeRuleDeleteResponse) _then;

/// Create a copy of WardrobeRuleDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? deleted = null,Object? id = null,}) {
  return _then(_WardrobeRuleDeleteResponse(
deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as bool,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardrobeSetsListResponse {

 List<Object?> get sets; String? get note;
/// Create a copy of WardrobeSetsListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeSetsListResponseCopyWith<WardrobeSetsListResponse> get copyWith => _$WardrobeSetsListResponseCopyWithImpl<WardrobeSetsListResponse>(this as WardrobeSetsListResponse, _$identity);

  /// Serializes this WardrobeSetsListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeSetsListResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeSetsListResponse&&const DeepCollectionEquality().equals(other.sets, _this.sets)&&(identical(other.note, _this.note) || other.note == _this.note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeSetsListResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.sets),_this.note);
}

@override
String toString() {
  final _this = this as WardrobeSetsListResponse;
  return 'WardrobeSetsListResponse(sets: ${_this.sets}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $WardrobeSetsListResponseCopyWith<$Res>  {
  factory $WardrobeSetsListResponseCopyWith(WardrobeSetsListResponse value, $Res Function(WardrobeSetsListResponse) _then) = _$WardrobeSetsListResponseCopyWithImpl;
@useResult
$Res call({
 List<Object?> sets, String? note
});




}
/// @nodoc
class _$WardrobeSetsListResponseCopyWithImpl<$Res>
    implements $WardrobeSetsListResponseCopyWith<$Res> {
  _$WardrobeSetsListResponseCopyWithImpl(this._self, this._then);

  final WardrobeSetsListResponse _self;
  final $Res Function(WardrobeSetsListResponse) _then;

/// Create a copy of WardrobeSetsListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sets = null,Object? note = freezed,}) {
  return _then(WardrobeSetsListResponse(
sets: null == sets ? _self.sets : sets // ignore: cast_nullable_to_non_nullable
as List<Object?>,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeSetsListResponse].
extension WardrobeSetsListResponsePatterns on WardrobeSetsListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeSetsListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeSetsListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeSetsListResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeSetsListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeSetsListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeSetsListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Object?> sets,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeSetsListResponse() when $default != null:
return $default(_that.sets,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Object?> sets,  String? note)  $default,) {final _that = this;
switch (_that) {
case _WardrobeSetsListResponse():
return $default(_that.sets,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Object?> sets,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeSetsListResponse() when $default != null:
return $default(_that.sets,_that.note);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeSetsListResponse implements WardrobeSetsListResponse {
  const _WardrobeSetsListResponse({ List<Object?> sets = const <Object?>[], this.note}): _sets = sets;
  factory _WardrobeSetsListResponse.fromJson(Map<String, dynamic> json) => _$WardrobeSetsListResponseFromJson(json);

 final  List<Object?> _sets;
@override@JsonKey() List<Object?> get sets {
  if (_sets is EqualUnmodifiableListView) return _sets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sets);
}

@override final  String? note;

/// Create a copy of WardrobeSetsListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeSetsListResponseCopyWith<_WardrobeSetsListResponse> get copyWith => __$WardrobeSetsListResponseCopyWithImpl<_WardrobeSetsListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeSetsListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeSetsListResponse&&const DeepCollectionEquality().equals(other.sets, _sets)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_sets),note);
}

@override
String toString() {
    return 'WardrobeSetsListResponse(sets: $sets, note: $note)';
}


}

/// @nodoc
abstract mixin class _$WardrobeSetsListResponseCopyWith<$Res> implements $WardrobeSetsListResponseCopyWith<$Res> {
  factory _$WardrobeSetsListResponseCopyWith(_WardrobeSetsListResponse value, $Res Function(_WardrobeSetsListResponse) _then) = __$WardrobeSetsListResponseCopyWithImpl;
@override @useResult
$Res call({
 List<Object?> sets, String? note
});




}
/// @nodoc
class __$WardrobeSetsListResponseCopyWithImpl<$Res>
    implements _$WardrobeSetsListResponseCopyWith<$Res> {
  __$WardrobeSetsListResponseCopyWithImpl(this._self, this._then);

  final _WardrobeSetsListResponse _self;
  final $Res Function(_WardrobeSetsListResponse) _then;

/// Create a copy of WardrobeSetsListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sets = null,Object? note = freezed,}) {
  return _then(_WardrobeSetsListResponse(
sets: null == sets ? _self._sets : sets // ignore: cast_nullable_to_non_nullable
as List<Object?>,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WardrobeSetMoveResponse {

 bool get accepted; String get parentId; String? get pendingHost;
/// Create a copy of WardrobeSetMoveResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeSetMoveResponseCopyWith<WardrobeSetMoveResponse> get copyWith => _$WardrobeSetMoveResponseCopyWithImpl<WardrobeSetMoveResponse>(this as WardrobeSetMoveResponse, _$identity);

  /// Serializes this WardrobeSetMoveResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeSetMoveResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeSetMoveResponse&&(identical(other.accepted, _this.accepted) || other.accepted == _this.accepted)&&(identical(other.parentId, _this.parentId) || other.parentId == _this.parentId)&&(identical(other.pendingHost, _this.pendingHost) || other.pendingHost == _this.pendingHost));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeSetMoveResponse;
  return Object.hash(runtimeType,_this.accepted,_this.parentId,_this.pendingHost);
}

@override
String toString() {
  final _this = this as WardrobeSetMoveResponse;
  return 'WardrobeSetMoveResponse(accepted: ${_this.accepted}, parentId: ${_this.parentId}, pendingHost: ${_this.pendingHost})';
}


}

/// @nodoc
abstract mixin class $WardrobeSetMoveResponseCopyWith<$Res>  {
  factory $WardrobeSetMoveResponseCopyWith(WardrobeSetMoveResponse value, $Res Function(WardrobeSetMoveResponse) _then) = _$WardrobeSetMoveResponseCopyWithImpl;
@useResult
$Res call({
 bool accepted, String parentId, String? pendingHost
});




}
/// @nodoc
class _$WardrobeSetMoveResponseCopyWithImpl<$Res>
    implements $WardrobeSetMoveResponseCopyWith<$Res> {
  _$WardrobeSetMoveResponseCopyWithImpl(this._self, this._then);

  final WardrobeSetMoveResponse _self;
  final $Res Function(WardrobeSetMoveResponse) _then;

/// Create a copy of WardrobeSetMoveResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accepted = null,Object? parentId = null,Object? pendingHost = freezed,}) {
  return _then(WardrobeSetMoveResponse(
accepted: null == accepted ? _self.accepted : accepted // ignore: cast_nullable_to_non_nullable
as bool,parentId: null == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String,pendingHost: freezed == pendingHost ? _self.pendingHost : pendingHost // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeSetMoveResponse].
extension WardrobeSetMoveResponsePatterns on WardrobeSetMoveResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeSetMoveResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeSetMoveResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeSetMoveResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeSetMoveResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeSetMoveResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeSetMoveResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool accepted,  String parentId,  String? pendingHost)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeSetMoveResponse() when $default != null:
return $default(_that.accepted,_that.parentId,_that.pendingHost);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool accepted,  String parentId,  String? pendingHost)  $default,) {final _that = this;
switch (_that) {
case _WardrobeSetMoveResponse():
return $default(_that.accepted,_that.parentId,_that.pendingHost);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool accepted,  String parentId,  String? pendingHost)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeSetMoveResponse() when $default != null:
return $default(_that.accepted,_that.parentId,_that.pendingHost);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeSetMoveResponse implements WardrobeSetMoveResponse {
  const _WardrobeSetMoveResponse({required this.accepted, required this.parentId, this.pendingHost});
  factory _WardrobeSetMoveResponse.fromJson(Map<String, dynamic> json) => _$WardrobeSetMoveResponseFromJson(json);

@override final  bool accepted;
@override final  String parentId;
@override final  String? pendingHost;

/// Create a copy of WardrobeSetMoveResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeSetMoveResponseCopyWith<_WardrobeSetMoveResponse> get copyWith => __$WardrobeSetMoveResponseCopyWithImpl<_WardrobeSetMoveResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeSetMoveResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeSetMoveResponse&&(identical(other.accepted, accepted) || other.accepted == accepted)&&(identical(other.parentId, parentId) || other.parentId == parentId)&&(identical(other.pendingHost, pendingHost) || other.pendingHost == pendingHost));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,accepted,parentId,pendingHost);
}

@override
String toString() {
    return 'WardrobeSetMoveResponse(accepted: $accepted, parentId: $parentId, pendingHost: $pendingHost)';
}


}

/// @nodoc
abstract mixin class _$WardrobeSetMoveResponseCopyWith<$Res> implements $WardrobeSetMoveResponseCopyWith<$Res> {
  factory _$WardrobeSetMoveResponseCopyWith(_WardrobeSetMoveResponse value, $Res Function(_WardrobeSetMoveResponse) _then) = __$WardrobeSetMoveResponseCopyWithImpl;
@override @useResult
$Res call({
 bool accepted, String parentId, String? pendingHost
});




}
/// @nodoc
class __$WardrobeSetMoveResponseCopyWithImpl<$Res>
    implements _$WardrobeSetMoveResponseCopyWith<$Res> {
  __$WardrobeSetMoveResponseCopyWithImpl(this._self, this._then);

  final _WardrobeSetMoveResponse _self;
  final $Res Function(_WardrobeSetMoveResponse) _then;

/// Create a copy of WardrobeSetMoveResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accepted = null,Object? parentId = null,Object? pendingHost = freezed,}) {
  return _then(_WardrobeSetMoveResponse(
accepted: null == accepted ? _self.accepted : accepted // ignore: cast_nullable_to_non_nullable
as bool,parentId: null == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String,pendingHost: freezed == pendingHost ? _self.pendingHost : pendingHost // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WardrobeSetWearResponse {

 bool get accepted; String get parentId; String? get pendingHost;
/// Create a copy of WardrobeSetWearResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeSetWearResponseCopyWith<WardrobeSetWearResponse> get copyWith => _$WardrobeSetWearResponseCopyWithImpl<WardrobeSetWearResponse>(this as WardrobeSetWearResponse, _$identity);

  /// Serializes this WardrobeSetWearResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeSetWearResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeSetWearResponse&&(identical(other.accepted, _this.accepted) || other.accepted == _this.accepted)&&(identical(other.parentId, _this.parentId) || other.parentId == _this.parentId)&&(identical(other.pendingHost, _this.pendingHost) || other.pendingHost == _this.pendingHost));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeSetWearResponse;
  return Object.hash(runtimeType,_this.accepted,_this.parentId,_this.pendingHost);
}

@override
String toString() {
  final _this = this as WardrobeSetWearResponse;
  return 'WardrobeSetWearResponse(accepted: ${_this.accepted}, parentId: ${_this.parentId}, pendingHost: ${_this.pendingHost})';
}


}

/// @nodoc
abstract mixin class $WardrobeSetWearResponseCopyWith<$Res>  {
  factory $WardrobeSetWearResponseCopyWith(WardrobeSetWearResponse value, $Res Function(WardrobeSetWearResponse) _then) = _$WardrobeSetWearResponseCopyWithImpl;
@useResult
$Res call({
 bool accepted, String parentId, String? pendingHost
});




}
/// @nodoc
class _$WardrobeSetWearResponseCopyWithImpl<$Res>
    implements $WardrobeSetWearResponseCopyWith<$Res> {
  _$WardrobeSetWearResponseCopyWithImpl(this._self, this._then);

  final WardrobeSetWearResponse _self;
  final $Res Function(WardrobeSetWearResponse) _then;

/// Create a copy of WardrobeSetWearResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accepted = null,Object? parentId = null,Object? pendingHost = freezed,}) {
  return _then(WardrobeSetWearResponse(
accepted: null == accepted ? _self.accepted : accepted // ignore: cast_nullable_to_non_nullable
as bool,parentId: null == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String,pendingHost: freezed == pendingHost ? _self.pendingHost : pendingHost // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeSetWearResponse].
extension WardrobeSetWearResponsePatterns on WardrobeSetWearResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeSetWearResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeSetWearResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeSetWearResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeSetWearResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeSetWearResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeSetWearResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool accepted,  String parentId,  String? pendingHost)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeSetWearResponse() when $default != null:
return $default(_that.accepted,_that.parentId,_that.pendingHost);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool accepted,  String parentId,  String? pendingHost)  $default,) {final _that = this;
switch (_that) {
case _WardrobeSetWearResponse():
return $default(_that.accepted,_that.parentId,_that.pendingHost);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool accepted,  String parentId,  String? pendingHost)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeSetWearResponse() when $default != null:
return $default(_that.accepted,_that.parentId,_that.pendingHost);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeSetWearResponse implements WardrobeSetWearResponse {
  const _WardrobeSetWearResponse({required this.accepted, required this.parentId, this.pendingHost});
  factory _WardrobeSetWearResponse.fromJson(Map<String, dynamic> json) => _$WardrobeSetWearResponseFromJson(json);

@override final  bool accepted;
@override final  String parentId;
@override final  String? pendingHost;

/// Create a copy of WardrobeSetWearResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeSetWearResponseCopyWith<_WardrobeSetWearResponse> get copyWith => __$WardrobeSetWearResponseCopyWithImpl<_WardrobeSetWearResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeSetWearResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeSetWearResponse&&(identical(other.accepted, accepted) || other.accepted == accepted)&&(identical(other.parentId, parentId) || other.parentId == parentId)&&(identical(other.pendingHost, pendingHost) || other.pendingHost == pendingHost));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,accepted,parentId,pendingHost);
}

@override
String toString() {
    return 'WardrobeSetWearResponse(accepted: $accepted, parentId: $parentId, pendingHost: $pendingHost)';
}


}

/// @nodoc
abstract mixin class _$WardrobeSetWearResponseCopyWith<$Res> implements $WardrobeSetWearResponseCopyWith<$Res> {
  factory _$WardrobeSetWearResponseCopyWith(_WardrobeSetWearResponse value, $Res Function(_WardrobeSetWearResponse) _then) = __$WardrobeSetWearResponseCopyWithImpl;
@override @useResult
$Res call({
 bool accepted, String parentId, String? pendingHost
});




}
/// @nodoc
class __$WardrobeSetWearResponseCopyWithImpl<$Res>
    implements _$WardrobeSetWearResponseCopyWith<$Res> {
  __$WardrobeSetWearResponseCopyWithImpl(this._self, this._then);

  final _WardrobeSetWearResponse _self;
  final $Res Function(_WardrobeSetWearResponse) _then;

/// Create a copy of WardrobeSetWearResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accepted = null,Object? parentId = null,Object? pendingHost = freezed,}) {
  return _then(_WardrobeSetWearResponse(
accepted: null == accepted ? _self.accepted : accepted // ignore: cast_nullable_to_non_nullable
as bool,parentId: null == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String,pendingHost: freezed == pendingHost ? _self.pendingHost : pendingHost // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WardrobePlanEntry {

 String get id; String? get lookId; String? get lookName; String? get note;@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime get createdAt;
/// Create a copy of WardrobePlanEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobePlanEntryCopyWith<WardrobePlanEntry> get copyWith => _$WardrobePlanEntryCopyWithImpl<WardrobePlanEntry>(this as WardrobePlanEntry, _$identity);

  /// Serializes this WardrobePlanEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobePlanEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobePlanEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.lookId, _this.lookId) || other.lookId == _this.lookId)&&(identical(other.lookName, _this.lookName) || other.lookName == _this.lookName)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobePlanEntry;
  return Object.hash(runtimeType,_this.id,_this.lookId,_this.lookName,_this.note,_this.createdAt);
}

@override
String toString() {
  final _this = this as WardrobePlanEntry;
  return 'WardrobePlanEntry(id: ${_this.id}, lookId: ${_this.lookId}, lookName: ${_this.lookName}, note: ${_this.note}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $WardrobePlanEntryCopyWith<$Res>  {
  factory $WardrobePlanEntryCopyWith(WardrobePlanEntry value, $Res Function(WardrobePlanEntry) _then) = _$WardrobePlanEntryCopyWithImpl;
@useResult
$Res call({
 String id, String? lookId, String? lookName, String? note,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime createdAt
});




}
/// @nodoc
class _$WardrobePlanEntryCopyWithImpl<$Res>
    implements $WardrobePlanEntryCopyWith<$Res> {
  _$WardrobePlanEntryCopyWithImpl(this._self, this._then);

  final WardrobePlanEntry _self;
  final $Res Function(WardrobePlanEntry) _then;

/// Create a copy of WardrobePlanEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? lookId = freezed,Object? lookName = freezed,Object? note = freezed,Object? createdAt = null,}) {
  return _then(WardrobePlanEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,lookId: freezed == lookId ? _self.lookId : lookId // ignore: cast_nullable_to_non_nullable
as String?,lookName: freezed == lookName ? _self.lookName : lookName // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobePlanEntry].
extension WardrobePlanEntryPatterns on WardrobePlanEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobePlanEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobePlanEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobePlanEntry value)  $default,){
final _that = this;
switch (_that) {
case _WardrobePlanEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobePlanEntry value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobePlanEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? lookId,  String? lookName,  String? note, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobePlanEntry() when $default != null:
return $default(_that.id,_that.lookId,_that.lookName,_that.note,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? lookId,  String? lookName,  String? note, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _WardrobePlanEntry():
return $default(_that.id,_that.lookId,_that.lookName,_that.note,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? lookId,  String? lookName,  String? note, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _WardrobePlanEntry() when $default != null:
return $default(_that.id,_that.lookId,_that.lookName,_that.note,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobePlanEntry implements WardrobePlanEntry {
  const _WardrobePlanEntry({required this.id, this.lookId, this.lookName, this.note, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required this.createdAt});
  factory _WardrobePlanEntry.fromJson(Map<String, dynamic> json) => _$WardrobePlanEntryFromJson(json);

@override final  String id;
@override final  String? lookId;
@override final  String? lookName;
@override final  String? note;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) final  DateTime createdAt;

/// Create a copy of WardrobePlanEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobePlanEntryCopyWith<_WardrobePlanEntry> get copyWith => __$WardrobePlanEntryCopyWithImpl<_WardrobePlanEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobePlanEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobePlanEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.lookId, lookId) || other.lookId == lookId)&&(identical(other.lookName, lookName) || other.lookName == lookName)&&(identical(other.note, note) || other.note == note)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,lookId,lookName,note,createdAt);
}

@override
String toString() {
    return 'WardrobePlanEntry(id: $id, lookId: $lookId, lookName: $lookName, note: $note, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$WardrobePlanEntryCopyWith<$Res> implements $WardrobePlanEntryCopyWith<$Res> {
  factory _$WardrobePlanEntryCopyWith(_WardrobePlanEntry value, $Res Function(_WardrobePlanEntry) _then) = __$WardrobePlanEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, String? lookId, String? lookName, String? note,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime createdAt
});




}
/// @nodoc
class __$WardrobePlanEntryCopyWithImpl<$Res>
    implements _$WardrobePlanEntryCopyWith<$Res> {
  __$WardrobePlanEntryCopyWithImpl(this._self, this._then);

  final _WardrobePlanEntry _self;
  final $Res Function(_WardrobePlanEntry) _then;

/// Create a copy of WardrobePlanEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? lookId = freezed,Object? lookName = freezed,Object? note = freezed,Object? createdAt = null,}) {
  return _then(_WardrobePlanEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,lookId: freezed == lookId ? _self.lookId : lookId // ignore: cast_nullable_to_non_nullable
as String?,lookName: freezed == lookName ? _self.lookName : lookName // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$WardrobeCalendarActual {

 String get eventId; String get profileId; String get itemId; String? get itemName; String? get itemType; String get kind;
/// Create a copy of WardrobeCalendarActual
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeCalendarActualCopyWith<WardrobeCalendarActual> get copyWith => _$WardrobeCalendarActualCopyWithImpl<WardrobeCalendarActual>(this as WardrobeCalendarActual, _$identity);

  /// Serializes this WardrobeCalendarActual to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeCalendarActual;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeCalendarActual&&(identical(other.eventId, _this.eventId) || other.eventId == _this.eventId)&&(identical(other.profileId, _this.profileId) || other.profileId == _this.profileId)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.itemName, _this.itemName) || other.itemName == _this.itemName)&&(identical(other.itemType, _this.itemType) || other.itemType == _this.itemType)&&(identical(other.kind, _this.kind) || other.kind == _this.kind));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeCalendarActual;
  return Object.hash(runtimeType,_this.eventId,_this.profileId,_this.itemId,_this.itemName,_this.itemType,_this.kind);
}

@override
String toString() {
  final _this = this as WardrobeCalendarActual;
  return 'WardrobeCalendarActual(eventId: ${_this.eventId}, profileId: ${_this.profileId}, itemId: ${_this.itemId}, itemName: ${_this.itemName}, itemType: ${_this.itemType}, kind: ${_this.kind})';
}


}

/// @nodoc
abstract mixin class $WardrobeCalendarActualCopyWith<$Res>  {
  factory $WardrobeCalendarActualCopyWith(WardrobeCalendarActual value, $Res Function(WardrobeCalendarActual) _then) = _$WardrobeCalendarActualCopyWithImpl;
@useResult
$Res call({
 String eventId, String profileId, String itemId, String? itemName, String? itemType, String kind
});




}
/// @nodoc
class _$WardrobeCalendarActualCopyWithImpl<$Res>
    implements $WardrobeCalendarActualCopyWith<$Res> {
  _$WardrobeCalendarActualCopyWithImpl(this._self, this._then);

  final WardrobeCalendarActual _self;
  final $Res Function(WardrobeCalendarActual) _then;

/// Create a copy of WardrobeCalendarActual
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? eventId = null,Object? profileId = null,Object? itemId = null,Object? itemName = freezed,Object? itemType = freezed,Object? kind = null,}) {
  return _then(WardrobeCalendarActual(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String,profileId: null == profileId ? _self.profileId : profileId // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,itemName: freezed == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String?,itemType: freezed == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as String?,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeCalendarActual].
extension WardrobeCalendarActualPatterns on WardrobeCalendarActual {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeCalendarActual value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeCalendarActual() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeCalendarActual value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeCalendarActual():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeCalendarActual value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeCalendarActual() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String eventId,  String profileId,  String itemId,  String? itemName,  String? itemType,  String kind)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeCalendarActual() when $default != null:
return $default(_that.eventId,_that.profileId,_that.itemId,_that.itemName,_that.itemType,_that.kind);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String eventId,  String profileId,  String itemId,  String? itemName,  String? itemType,  String kind)  $default,) {final _that = this;
switch (_that) {
case _WardrobeCalendarActual():
return $default(_that.eventId,_that.profileId,_that.itemId,_that.itemName,_that.itemType,_that.kind);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String eventId,  String profileId,  String itemId,  String? itemName,  String? itemType,  String kind)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeCalendarActual() when $default != null:
return $default(_that.eventId,_that.profileId,_that.itemId,_that.itemName,_that.itemType,_that.kind);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeCalendarActual implements WardrobeCalendarActual {
  const _WardrobeCalendarActual({required this.eventId, required this.profileId, required this.itemId, this.itemName, this.itemType, required this.kind});
  factory _WardrobeCalendarActual.fromJson(Map<String, dynamic> json) => _$WardrobeCalendarActualFromJson(json);

@override final  String eventId;
@override final  String profileId;
@override final  String itemId;
@override final  String? itemName;
@override final  String? itemType;
@override final  String kind;

/// Create a copy of WardrobeCalendarActual
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeCalendarActualCopyWith<_WardrobeCalendarActual> get copyWith => __$WardrobeCalendarActualCopyWithImpl<_WardrobeCalendarActual>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeCalendarActualToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeCalendarActual&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.profileId, profileId) || other.profileId == profileId)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.itemType, itemType) || other.itemType == itemType)&&(identical(other.kind, kind) || other.kind == kind));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,eventId,profileId,itemId,itemName,itemType,kind);
}

@override
String toString() {
    return 'WardrobeCalendarActual(eventId: $eventId, profileId: $profileId, itemId: $itemId, itemName: $itemName, itemType: $itemType, kind: $kind)';
}


}

/// @nodoc
abstract mixin class _$WardrobeCalendarActualCopyWith<$Res> implements $WardrobeCalendarActualCopyWith<$Res> {
  factory _$WardrobeCalendarActualCopyWith(_WardrobeCalendarActual value, $Res Function(_WardrobeCalendarActual) _then) = __$WardrobeCalendarActualCopyWithImpl;
@override @useResult
$Res call({
 String eventId, String profileId, String itemId, String? itemName, String? itemType, String kind
});




}
/// @nodoc
class __$WardrobeCalendarActualCopyWithImpl<$Res>
    implements _$WardrobeCalendarActualCopyWith<$Res> {
  __$WardrobeCalendarActualCopyWithImpl(this._self, this._then);

  final _WardrobeCalendarActual _self;
  final $Res Function(_WardrobeCalendarActual) _then;

/// Create a copy of WardrobeCalendarActual
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? profileId = null,Object? itemId = null,Object? itemName = freezed,Object? itemType = freezed,Object? kind = null,}) {
  return _then(_WardrobeCalendarActual(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String,profileId: null == profileId ? _self.profileId : profileId // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,itemName: freezed == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String?,itemType: freezed == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as String?,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardrobeCalendarPlanState {

 String get planId; String get state;
/// Create a copy of WardrobeCalendarPlanState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeCalendarPlanStateCopyWith<WardrobeCalendarPlanState> get copyWith => _$WardrobeCalendarPlanStateCopyWithImpl<WardrobeCalendarPlanState>(this as WardrobeCalendarPlanState, _$identity);

  /// Serializes this WardrobeCalendarPlanState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeCalendarPlanState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeCalendarPlanState&&(identical(other.planId, _this.planId) || other.planId == _this.planId)&&(identical(other.state, _this.state) || other.state == _this.state));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeCalendarPlanState;
  return Object.hash(runtimeType,_this.planId,_this.state);
}

@override
String toString() {
  final _this = this as WardrobeCalendarPlanState;
  return 'WardrobeCalendarPlanState(planId: ${_this.planId}, state: ${_this.state})';
}


}

/// @nodoc
abstract mixin class $WardrobeCalendarPlanStateCopyWith<$Res>  {
  factory $WardrobeCalendarPlanStateCopyWith(WardrobeCalendarPlanState value, $Res Function(WardrobeCalendarPlanState) _then) = _$WardrobeCalendarPlanStateCopyWithImpl;
@useResult
$Res call({
 String planId, String state
});




}
/// @nodoc
class _$WardrobeCalendarPlanStateCopyWithImpl<$Res>
    implements $WardrobeCalendarPlanStateCopyWith<$Res> {
  _$WardrobeCalendarPlanStateCopyWithImpl(this._self, this._then);

  final WardrobeCalendarPlanState _self;
  final $Res Function(WardrobeCalendarPlanState) _then;

/// Create a copy of WardrobeCalendarPlanState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? planId = null,Object? state = null,}) {
  return _then(WardrobeCalendarPlanState(
planId: null == planId ? _self.planId : planId // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeCalendarPlanState].
extension WardrobeCalendarPlanStatePatterns on WardrobeCalendarPlanState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeCalendarPlanState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeCalendarPlanState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeCalendarPlanState value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeCalendarPlanState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeCalendarPlanState value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeCalendarPlanState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String planId,  String state)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeCalendarPlanState() when $default != null:
return $default(_that.planId,_that.state);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String planId,  String state)  $default,) {final _that = this;
switch (_that) {
case _WardrobeCalendarPlanState():
return $default(_that.planId,_that.state);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String planId,  String state)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeCalendarPlanState() when $default != null:
return $default(_that.planId,_that.state);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeCalendarPlanState implements WardrobeCalendarPlanState {
  const _WardrobeCalendarPlanState({required this.planId, this.state = ''});
  factory _WardrobeCalendarPlanState.fromJson(Map<String, dynamic> json) => _$WardrobeCalendarPlanStateFromJson(json);

@override final  String planId;
@override@JsonKey() final  String state;

/// Create a copy of WardrobeCalendarPlanState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeCalendarPlanStateCopyWith<_WardrobeCalendarPlanState> get copyWith => __$WardrobeCalendarPlanStateCopyWithImpl<_WardrobeCalendarPlanState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeCalendarPlanStateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeCalendarPlanState&&(identical(other.planId, planId) || other.planId == planId)&&(identical(other.state, state) || other.state == state));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,planId,state);
}

@override
String toString() {
    return 'WardrobeCalendarPlanState(planId: $planId, state: $state)';
}


}

/// @nodoc
abstract mixin class _$WardrobeCalendarPlanStateCopyWith<$Res> implements $WardrobeCalendarPlanStateCopyWith<$Res> {
  factory _$WardrobeCalendarPlanStateCopyWith(_WardrobeCalendarPlanState value, $Res Function(_WardrobeCalendarPlanState) _then) = __$WardrobeCalendarPlanStateCopyWithImpl;
@override @useResult
$Res call({
 String planId, String state
});




}
/// @nodoc
class __$WardrobeCalendarPlanStateCopyWithImpl<$Res>
    implements _$WardrobeCalendarPlanStateCopyWith<$Res> {
  __$WardrobeCalendarPlanStateCopyWithImpl(this._self, this._then);

  final _WardrobeCalendarPlanState _self;
  final $Res Function(_WardrobeCalendarPlanState) _then;

/// Create a copy of WardrobeCalendarPlanState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? planId = null,Object? state = null,}) {
  return _then(_WardrobeCalendarPlanState(
planId: null == planId ? _self.planId : planId // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardrobeCalendarDay {

@JsonKey(fromJson: _dateOnlyFromJson, toJson: _requiredDateOnlyToJson) DateTime get date; List<WardrobePlanEntry> get plans; List<WardrobeCalendarActual> get actuals; List<WardrobeCalendarPlanState> get planStates;
/// Create a copy of WardrobeCalendarDay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeCalendarDayCopyWith<WardrobeCalendarDay> get copyWith => _$WardrobeCalendarDayCopyWithImpl<WardrobeCalendarDay>(this as WardrobeCalendarDay, _$identity);

  /// Serializes this WardrobeCalendarDay to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeCalendarDay;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeCalendarDay&&(identical(other.date, _this.date) || other.date == _this.date)&&const DeepCollectionEquality().equals(other.plans, _this.plans)&&const DeepCollectionEquality().equals(other.actuals, _this.actuals)&&const DeepCollectionEquality().equals(other.planStates, _this.planStates));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeCalendarDay;
  return Object.hash(runtimeType,_this.date,const DeepCollectionEquality().hash(_this.plans),const DeepCollectionEquality().hash(_this.actuals),const DeepCollectionEquality().hash(_this.planStates));
}

@override
String toString() {
  final _this = this as WardrobeCalendarDay;
  return 'WardrobeCalendarDay(date: ${_this.date}, plans: ${_this.plans}, actuals: ${_this.actuals}, planStates: ${_this.planStates})';
}


}

/// @nodoc
abstract mixin class $WardrobeCalendarDayCopyWith<$Res>  {
  factory $WardrobeCalendarDayCopyWith(WardrobeCalendarDay value, $Res Function(WardrobeCalendarDay) _then) = _$WardrobeCalendarDayCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _dateOnlyFromJson, toJson: _requiredDateOnlyToJson) DateTime date, List<WardrobePlanEntry> plans, List<WardrobeCalendarActual> actuals, List<WardrobeCalendarPlanState> planStates
});




}
/// @nodoc
class _$WardrobeCalendarDayCopyWithImpl<$Res>
    implements $WardrobeCalendarDayCopyWith<$Res> {
  _$WardrobeCalendarDayCopyWithImpl(this._self, this._then);

  final WardrobeCalendarDay _self;
  final $Res Function(WardrobeCalendarDay) _then;

/// Create a copy of WardrobeCalendarDay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? plans = null,Object? actuals = null,Object? planStates = null,}) {
  return _then(WardrobeCalendarDay(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,plans: null == plans ? _self.plans : plans // ignore: cast_nullable_to_non_nullable
as List<WardrobePlanEntry>,actuals: null == actuals ? _self.actuals : actuals // ignore: cast_nullable_to_non_nullable
as List<WardrobeCalendarActual>,planStates: null == planStates ? _self.planStates : planStates // ignore: cast_nullable_to_non_nullable
as List<WardrobeCalendarPlanState>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeCalendarDay].
extension WardrobeCalendarDayPatterns on WardrobeCalendarDay {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeCalendarDay value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeCalendarDay() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeCalendarDay value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeCalendarDay():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeCalendarDay value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeCalendarDay() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _dateOnlyFromJson, toJson: _requiredDateOnlyToJson)  DateTime date,  List<WardrobePlanEntry> plans,  List<WardrobeCalendarActual> actuals,  List<WardrobeCalendarPlanState> planStates)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeCalendarDay() when $default != null:
return $default(_that.date,_that.plans,_that.actuals,_that.planStates);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _dateOnlyFromJson, toJson: _requiredDateOnlyToJson)  DateTime date,  List<WardrobePlanEntry> plans,  List<WardrobeCalendarActual> actuals,  List<WardrobeCalendarPlanState> planStates)  $default,) {final _that = this;
switch (_that) {
case _WardrobeCalendarDay():
return $default(_that.date,_that.plans,_that.actuals,_that.planStates);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _dateOnlyFromJson, toJson: _requiredDateOnlyToJson)  DateTime date,  List<WardrobePlanEntry> plans,  List<WardrobeCalendarActual> actuals,  List<WardrobeCalendarPlanState> planStates)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeCalendarDay() when $default != null:
return $default(_that.date,_that.plans,_that.actuals,_that.planStates);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeCalendarDay implements WardrobeCalendarDay {
  const _WardrobeCalendarDay({@JsonKey(fromJson: _dateOnlyFromJson, toJson: _requiredDateOnlyToJson) required this.date,  List<WardrobePlanEntry> plans = const <WardrobePlanEntry>[],  List<WardrobeCalendarActual> actuals = const <WardrobeCalendarActual>[],  List<WardrobeCalendarPlanState> planStates = const <WardrobeCalendarPlanState>[]}): _plans = plans,_actuals = actuals,_planStates = planStates;
  factory _WardrobeCalendarDay.fromJson(Map<String, dynamic> json) => _$WardrobeCalendarDayFromJson(json);

@override@JsonKey(fromJson: _dateOnlyFromJson, toJson: _requiredDateOnlyToJson) final  DateTime date;
 final  List<WardrobePlanEntry> _plans;
@override@JsonKey() List<WardrobePlanEntry> get plans {
  if (_plans is EqualUnmodifiableListView) return _plans;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_plans);
}

 final  List<WardrobeCalendarActual> _actuals;
@override@JsonKey() List<WardrobeCalendarActual> get actuals {
  if (_actuals is EqualUnmodifiableListView) return _actuals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_actuals);
}

 final  List<WardrobeCalendarPlanState> _planStates;
@override@JsonKey() List<WardrobeCalendarPlanState> get planStates {
  if (_planStates is EqualUnmodifiableListView) return _planStates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_planStates);
}


/// Create a copy of WardrobeCalendarDay
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeCalendarDayCopyWith<_WardrobeCalendarDay> get copyWith => __$WardrobeCalendarDayCopyWithImpl<_WardrobeCalendarDay>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeCalendarDayToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeCalendarDay&&(identical(other.date, date) || other.date == date)&&const DeepCollectionEquality().equals(other.plans, _plans)&&const DeepCollectionEquality().equals(other.actuals, _actuals)&&const DeepCollectionEquality().equals(other.planStates, _planStates));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,const DeepCollectionEquality().hash(_plans),const DeepCollectionEquality().hash(_actuals),const DeepCollectionEquality().hash(_planStates));
}

@override
String toString() {
    return 'WardrobeCalendarDay(date: $date, plans: $plans, actuals: $actuals, planStates: $planStates)';
}


}

/// @nodoc
abstract mixin class _$WardrobeCalendarDayCopyWith<$Res> implements $WardrobeCalendarDayCopyWith<$Res> {
  factory _$WardrobeCalendarDayCopyWith(_WardrobeCalendarDay value, $Res Function(_WardrobeCalendarDay) _then) = __$WardrobeCalendarDayCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _dateOnlyFromJson, toJson: _requiredDateOnlyToJson) DateTime date, List<WardrobePlanEntry> plans, List<WardrobeCalendarActual> actuals, List<WardrobeCalendarPlanState> planStates
});




}
/// @nodoc
class __$WardrobeCalendarDayCopyWithImpl<$Res>
    implements _$WardrobeCalendarDayCopyWith<$Res> {
  __$WardrobeCalendarDayCopyWithImpl(this._self, this._then);

  final _WardrobeCalendarDay _self;
  final $Res Function(_WardrobeCalendarDay) _then;

/// Create a copy of WardrobeCalendarDay
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? plans = null,Object? actuals = null,Object? planStates = null,}) {
  return _then(_WardrobeCalendarDay(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,plans: null == plans ? _self._plans : plans // ignore: cast_nullable_to_non_nullable
as List<WardrobePlanEntry>,actuals: null == actuals ? _self._actuals : actuals // ignore: cast_nullable_to_non_nullable
as List<WardrobeCalendarActual>,planStates: null == planStates ? _self._planStates : planStates // ignore: cast_nullable_to_non_nullable
as List<WardrobeCalendarPlanState>,
  ));
}


}


/// @nodoc
mixin _$WardrobeCalendarMonthResponse {

 String get month; WardrobeCoverage get coverage; List<WardrobeCalendarDay> get days;
/// Create a copy of WardrobeCalendarMonthResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeCalendarMonthResponseCopyWith<WardrobeCalendarMonthResponse> get copyWith => _$WardrobeCalendarMonthResponseCopyWithImpl<WardrobeCalendarMonthResponse>(this as WardrobeCalendarMonthResponse, _$identity);

  /// Serializes this WardrobeCalendarMonthResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeCalendarMonthResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeCalendarMonthResponse&&(identical(other.month, _this.month) || other.month == _this.month)&&(identical(other.coverage, _this.coverage) || other.coverage == _this.coverage)&&const DeepCollectionEquality().equals(other.days, _this.days));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeCalendarMonthResponse;
  return Object.hash(runtimeType,_this.month,_this.coverage,const DeepCollectionEquality().hash(_this.days));
}

@override
String toString() {
  final _this = this as WardrobeCalendarMonthResponse;
  return 'WardrobeCalendarMonthResponse(month: ${_this.month}, coverage: ${_this.coverage}, days: ${_this.days})';
}


}

/// @nodoc
abstract mixin class $WardrobeCalendarMonthResponseCopyWith<$Res>  {
  factory $WardrobeCalendarMonthResponseCopyWith(WardrobeCalendarMonthResponse value, $Res Function(WardrobeCalendarMonthResponse) _then) = _$WardrobeCalendarMonthResponseCopyWithImpl;
@useResult
$Res call({
 String month, WardrobeCoverage coverage, List<WardrobeCalendarDay> days
});


$WardrobeCoverageCopyWith<$Res> get coverage;

}
/// @nodoc
class _$WardrobeCalendarMonthResponseCopyWithImpl<$Res>
    implements $WardrobeCalendarMonthResponseCopyWith<$Res> {
  _$WardrobeCalendarMonthResponseCopyWithImpl(this._self, this._then);

  final WardrobeCalendarMonthResponse _self;
  final $Res Function(WardrobeCalendarMonthResponse) _then;

/// Create a copy of WardrobeCalendarMonthResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? month = null,Object? coverage = null,Object? days = null,}) {
  return _then(WardrobeCalendarMonthResponse(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,coverage: null == coverage ? _self.coverage : coverage // ignore: cast_nullable_to_non_nullable
as WardrobeCoverage,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<WardrobeCalendarDay>,
  ));
}
/// Create a copy of WardrobeCalendarMonthResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeCoverageCopyWith<$Res> get coverage {
  
  return $WardrobeCoverageCopyWith<$Res>(_self.coverage, (value) {
    return _then(_self.copyWith(coverage: value));
  });
}
}


/// Adds pattern-matching-related methods to [WardrobeCalendarMonthResponse].
extension WardrobeCalendarMonthResponsePatterns on WardrobeCalendarMonthResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeCalendarMonthResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeCalendarMonthResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeCalendarMonthResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeCalendarMonthResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeCalendarMonthResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeCalendarMonthResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String month,  WardrobeCoverage coverage,  List<WardrobeCalendarDay> days)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeCalendarMonthResponse() when $default != null:
return $default(_that.month,_that.coverage,_that.days);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String month,  WardrobeCoverage coverage,  List<WardrobeCalendarDay> days)  $default,) {final _that = this;
switch (_that) {
case _WardrobeCalendarMonthResponse():
return $default(_that.month,_that.coverage,_that.days);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String month,  WardrobeCoverage coverage,  List<WardrobeCalendarDay> days)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeCalendarMonthResponse() when $default != null:
return $default(_that.month,_that.coverage,_that.days);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeCalendarMonthResponse implements WardrobeCalendarMonthResponse {
  const _WardrobeCalendarMonthResponse({required this.month, required this.coverage,  List<WardrobeCalendarDay> days = const <WardrobeCalendarDay>[]}): _days = days;
  factory _WardrobeCalendarMonthResponse.fromJson(Map<String, dynamic> json) => _$WardrobeCalendarMonthResponseFromJson(json);

@override final  String month;
@override final  WardrobeCoverage coverage;
 final  List<WardrobeCalendarDay> _days;
@override@JsonKey() List<WardrobeCalendarDay> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}


/// Create a copy of WardrobeCalendarMonthResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeCalendarMonthResponseCopyWith<_WardrobeCalendarMonthResponse> get copyWith => __$WardrobeCalendarMonthResponseCopyWithImpl<_WardrobeCalendarMonthResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeCalendarMonthResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeCalendarMonthResponse&&(identical(other.month, month) || other.month == month)&&(identical(other.coverage, coverage) || other.coverage == coverage)&&const DeepCollectionEquality().equals(other.days, _days));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,month,coverage,const DeepCollectionEquality().hash(_days));
}

@override
String toString() {
    return 'WardrobeCalendarMonthResponse(month: $month, coverage: $coverage, days: $days)';
}


}

/// @nodoc
abstract mixin class _$WardrobeCalendarMonthResponseCopyWith<$Res> implements $WardrobeCalendarMonthResponseCopyWith<$Res> {
  factory _$WardrobeCalendarMonthResponseCopyWith(_WardrobeCalendarMonthResponse value, $Res Function(_WardrobeCalendarMonthResponse) _then) = __$WardrobeCalendarMonthResponseCopyWithImpl;
@override @useResult
$Res call({
 String month, WardrobeCoverage coverage, List<WardrobeCalendarDay> days
});


@override $WardrobeCoverageCopyWith<$Res> get coverage;

}
/// @nodoc
class __$WardrobeCalendarMonthResponseCopyWithImpl<$Res>
    implements _$WardrobeCalendarMonthResponseCopyWith<$Res> {
  __$WardrobeCalendarMonthResponseCopyWithImpl(this._self, this._then);

  final _WardrobeCalendarMonthResponse _self;
  final $Res Function(_WardrobeCalendarMonthResponse) _then;

/// Create a copy of WardrobeCalendarMonthResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? month = null,Object? coverage = null,Object? days = null,}) {
  return _then(_WardrobeCalendarMonthResponse(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,coverage: null == coverage ? _self.coverage : coverage // ignore: cast_nullable_to_non_nullable
as WardrobeCoverage,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<WardrobeCalendarDay>,
  ));
}

/// Create a copy of WardrobeCalendarMonthResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeCoverageCopyWith<$Res> get coverage {
  
  return $WardrobeCoverageCopyWith<$Res>(_self.coverage, (value) {
    return _then(_self.copyWith(coverage: value));
  });
}
}


/// @nodoc
mixin _$WardrobePlanCreateRequest {

 String get lookId;@JsonKey(fromJson: _dateOnlyFromJson, toJson: _requiredDateOnlyToJson) DateTime get plannedOn; String? get note;
/// Create a copy of WardrobePlanCreateRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobePlanCreateRequestCopyWith<WardrobePlanCreateRequest> get copyWith => _$WardrobePlanCreateRequestCopyWithImpl<WardrobePlanCreateRequest>(this as WardrobePlanCreateRequest, _$identity);

  /// Serializes this WardrobePlanCreateRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobePlanCreateRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobePlanCreateRequest&&(identical(other.lookId, _this.lookId) || other.lookId == _this.lookId)&&(identical(other.plannedOn, _this.plannedOn) || other.plannedOn == _this.plannedOn)&&(identical(other.note, _this.note) || other.note == _this.note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobePlanCreateRequest;
  return Object.hash(runtimeType,_this.lookId,_this.plannedOn,_this.note);
}

@override
String toString() {
  final _this = this as WardrobePlanCreateRequest;
  return 'WardrobePlanCreateRequest(lookId: ${_this.lookId}, plannedOn: ${_this.plannedOn}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $WardrobePlanCreateRequestCopyWith<$Res>  {
  factory $WardrobePlanCreateRequestCopyWith(WardrobePlanCreateRequest value, $Res Function(WardrobePlanCreateRequest) _then) = _$WardrobePlanCreateRequestCopyWithImpl;
@useResult
$Res call({
 String lookId,@JsonKey(fromJson: _dateOnlyFromJson, toJson: _requiredDateOnlyToJson) DateTime plannedOn, String? note
});




}
/// @nodoc
class _$WardrobePlanCreateRequestCopyWithImpl<$Res>
    implements $WardrobePlanCreateRequestCopyWith<$Res> {
  _$WardrobePlanCreateRequestCopyWithImpl(this._self, this._then);

  final WardrobePlanCreateRequest _self;
  final $Res Function(WardrobePlanCreateRequest) _then;

/// Create a copy of WardrobePlanCreateRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lookId = null,Object? plannedOn = null,Object? note = freezed,}) {
  return _then(WardrobePlanCreateRequest(
lookId: null == lookId ? _self.lookId : lookId // ignore: cast_nullable_to_non_nullable
as String,plannedOn: null == plannedOn ? _self.plannedOn : plannedOn // ignore: cast_nullable_to_non_nullable
as DateTime,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobePlanCreateRequest].
extension WardrobePlanCreateRequestPatterns on WardrobePlanCreateRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobePlanCreateRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobePlanCreateRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobePlanCreateRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobePlanCreateRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobePlanCreateRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobePlanCreateRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String lookId, @JsonKey(fromJson: _dateOnlyFromJson, toJson: _requiredDateOnlyToJson)  DateTime plannedOn,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobePlanCreateRequest() when $default != null:
return $default(_that.lookId,_that.plannedOn,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String lookId, @JsonKey(fromJson: _dateOnlyFromJson, toJson: _requiredDateOnlyToJson)  DateTime plannedOn,  String? note)  $default,) {final _that = this;
switch (_that) {
case _WardrobePlanCreateRequest():
return $default(_that.lookId,_that.plannedOn,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String lookId, @JsonKey(fromJson: _dateOnlyFromJson, toJson: _requiredDateOnlyToJson)  DateTime plannedOn,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _WardrobePlanCreateRequest() when $default != null:
return $default(_that.lookId,_that.plannedOn,_that.note);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobePlanCreateRequest implements WardrobePlanCreateRequest {
  const _WardrobePlanCreateRequest({required this.lookId, @JsonKey(fromJson: _dateOnlyFromJson, toJson: _requiredDateOnlyToJson) required this.plannedOn, this.note});
  factory _WardrobePlanCreateRequest.fromJson(Map<String, dynamic> json) => _$WardrobePlanCreateRequestFromJson(json);

@override final  String lookId;
@override@JsonKey(fromJson: _dateOnlyFromJson, toJson: _requiredDateOnlyToJson) final  DateTime plannedOn;
@override final  String? note;

/// Create a copy of WardrobePlanCreateRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobePlanCreateRequestCopyWith<_WardrobePlanCreateRequest> get copyWith => __$WardrobePlanCreateRequestCopyWithImpl<_WardrobePlanCreateRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobePlanCreateRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobePlanCreateRequest&&(identical(other.lookId, lookId) || other.lookId == lookId)&&(identical(other.plannedOn, plannedOn) || other.plannedOn == plannedOn)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lookId,plannedOn,note);
}

@override
String toString() {
    return 'WardrobePlanCreateRequest(lookId: $lookId, plannedOn: $plannedOn, note: $note)';
}


}

/// @nodoc
abstract mixin class _$WardrobePlanCreateRequestCopyWith<$Res> implements $WardrobePlanCreateRequestCopyWith<$Res> {
  factory _$WardrobePlanCreateRequestCopyWith(_WardrobePlanCreateRequest value, $Res Function(_WardrobePlanCreateRequest) _then) = __$WardrobePlanCreateRequestCopyWithImpl;
@override @useResult
$Res call({
 String lookId,@JsonKey(fromJson: _dateOnlyFromJson, toJson: _requiredDateOnlyToJson) DateTime plannedOn, String? note
});




}
/// @nodoc
class __$WardrobePlanCreateRequestCopyWithImpl<$Res>
    implements _$WardrobePlanCreateRequestCopyWith<$Res> {
  __$WardrobePlanCreateRequestCopyWithImpl(this._self, this._then);

  final _WardrobePlanCreateRequest _self;
  final $Res Function(_WardrobePlanCreateRequest) _then;

/// Create a copy of WardrobePlanCreateRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lookId = null,Object? plannedOn = null,Object? note = freezed,}) {
  return _then(_WardrobePlanCreateRequest(
lookId: null == lookId ? _self.lookId : lookId // ignore: cast_nullable_to_non_nullable
as String,plannedOn: null == plannedOn ? _self.plannedOn : plannedOn // ignore: cast_nullable_to_non_nullable
as DateTime,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WardrobePlanUpdateRequest {

 String? get lookId;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) DateTime? get plannedOn; String? get note;
/// Create a copy of WardrobePlanUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobePlanUpdateRequestCopyWith<WardrobePlanUpdateRequest> get copyWith => _$WardrobePlanUpdateRequestCopyWithImpl<WardrobePlanUpdateRequest>(this as WardrobePlanUpdateRequest, _$identity);

  /// Serializes this WardrobePlanUpdateRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobePlanUpdateRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobePlanUpdateRequest&&(identical(other.lookId, _this.lookId) || other.lookId == _this.lookId)&&(identical(other.plannedOn, _this.plannedOn) || other.plannedOn == _this.plannedOn)&&(identical(other.note, _this.note) || other.note == _this.note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobePlanUpdateRequest;
  return Object.hash(runtimeType,_this.lookId,_this.plannedOn,_this.note);
}

@override
String toString() {
  final _this = this as WardrobePlanUpdateRequest;
  return 'WardrobePlanUpdateRequest(lookId: ${_this.lookId}, plannedOn: ${_this.plannedOn}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $WardrobePlanUpdateRequestCopyWith<$Res>  {
  factory $WardrobePlanUpdateRequestCopyWith(WardrobePlanUpdateRequest value, $Res Function(WardrobePlanUpdateRequest) _then) = _$WardrobePlanUpdateRequestCopyWithImpl;
@useResult
$Res call({
 String? lookId,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) DateTime? plannedOn, String? note
});




}
/// @nodoc
class _$WardrobePlanUpdateRequestCopyWithImpl<$Res>
    implements $WardrobePlanUpdateRequestCopyWith<$Res> {
  _$WardrobePlanUpdateRequestCopyWithImpl(this._self, this._then);

  final WardrobePlanUpdateRequest _self;
  final $Res Function(WardrobePlanUpdateRequest) _then;

/// Create a copy of WardrobePlanUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lookId = freezed,Object? plannedOn = freezed,Object? note = freezed,}) {
  return _then(WardrobePlanUpdateRequest(
lookId: freezed == lookId ? _self.lookId : lookId // ignore: cast_nullable_to_non_nullable
as String?,plannedOn: freezed == plannedOn ? _self.plannedOn : plannedOn // ignore: cast_nullable_to_non_nullable
as DateTime?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobePlanUpdateRequest].
extension WardrobePlanUpdateRequestPatterns on WardrobePlanUpdateRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobePlanUpdateRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobePlanUpdateRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobePlanUpdateRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobePlanUpdateRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobePlanUpdateRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobePlanUpdateRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? lookId, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)  DateTime? plannedOn,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobePlanUpdateRequest() when $default != null:
return $default(_that.lookId,_that.plannedOn,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? lookId, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)  DateTime? plannedOn,  String? note)  $default,) {final _that = this;
switch (_that) {
case _WardrobePlanUpdateRequest():
return $default(_that.lookId,_that.plannedOn,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? lookId, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)  DateTime? plannedOn,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _WardrobePlanUpdateRequest() when $default != null:
return $default(_that.lookId,_that.plannedOn,_that.note);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true, includeIfNull: false)
class _WardrobePlanUpdateRequest implements WardrobePlanUpdateRequest {
  const _WardrobePlanUpdateRequest({this.lookId, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) this.plannedOn, this.note});
  factory _WardrobePlanUpdateRequest.fromJson(Map<String, dynamic> json) => _$WardrobePlanUpdateRequestFromJson(json);

@override final  String? lookId;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) final  DateTime? plannedOn;
@override final  String? note;

/// Create a copy of WardrobePlanUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobePlanUpdateRequestCopyWith<_WardrobePlanUpdateRequest> get copyWith => __$WardrobePlanUpdateRequestCopyWithImpl<_WardrobePlanUpdateRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobePlanUpdateRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobePlanUpdateRequest&&(identical(other.lookId, lookId) || other.lookId == lookId)&&(identical(other.plannedOn, plannedOn) || other.plannedOn == plannedOn)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lookId,plannedOn,note);
}

@override
String toString() {
    return 'WardrobePlanUpdateRequest(lookId: $lookId, plannedOn: $plannedOn, note: $note)';
}


}

/// @nodoc
abstract mixin class _$WardrobePlanUpdateRequestCopyWith<$Res> implements $WardrobePlanUpdateRequestCopyWith<$Res> {
  factory _$WardrobePlanUpdateRequestCopyWith(_WardrobePlanUpdateRequest value, $Res Function(_WardrobePlanUpdateRequest) _then) = __$WardrobePlanUpdateRequestCopyWithImpl;
@override @useResult
$Res call({
 String? lookId,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) DateTime? plannedOn, String? note
});




}
/// @nodoc
class __$WardrobePlanUpdateRequestCopyWithImpl<$Res>
    implements _$WardrobePlanUpdateRequestCopyWith<$Res> {
  __$WardrobePlanUpdateRequestCopyWithImpl(this._self, this._then);

  final _WardrobePlanUpdateRequest _self;
  final $Res Function(_WardrobePlanUpdateRequest) _then;

/// Create a copy of WardrobePlanUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lookId = freezed,Object? plannedOn = freezed,Object? note = freezed,}) {
  return _then(_WardrobePlanUpdateRequest(
lookId: freezed == lookId ? _self.lookId : lookId // ignore: cast_nullable_to_non_nullable
as String?,plannedOn: freezed == plannedOn ? _self.plannedOn : plannedOn // ignore: cast_nullable_to_non_nullable
as DateTime?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WardrobePlanDeleteResponse {

 bool get deleted; String get id;
/// Create a copy of WardrobePlanDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobePlanDeleteResponseCopyWith<WardrobePlanDeleteResponse> get copyWith => _$WardrobePlanDeleteResponseCopyWithImpl<WardrobePlanDeleteResponse>(this as WardrobePlanDeleteResponse, _$identity);

  /// Serializes this WardrobePlanDeleteResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobePlanDeleteResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobePlanDeleteResponse&&(identical(other.deleted, _this.deleted) || other.deleted == _this.deleted)&&(identical(other.id, _this.id) || other.id == _this.id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobePlanDeleteResponse;
  return Object.hash(runtimeType,_this.deleted,_this.id);
}

@override
String toString() {
  final _this = this as WardrobePlanDeleteResponse;
  return 'WardrobePlanDeleteResponse(deleted: ${_this.deleted}, id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $WardrobePlanDeleteResponseCopyWith<$Res>  {
  factory $WardrobePlanDeleteResponseCopyWith(WardrobePlanDeleteResponse value, $Res Function(WardrobePlanDeleteResponse) _then) = _$WardrobePlanDeleteResponseCopyWithImpl;
@useResult
$Res call({
 bool deleted, String id
});




}
/// @nodoc
class _$WardrobePlanDeleteResponseCopyWithImpl<$Res>
    implements $WardrobePlanDeleteResponseCopyWith<$Res> {
  _$WardrobePlanDeleteResponseCopyWithImpl(this._self, this._then);

  final WardrobePlanDeleteResponse _self;
  final $Res Function(WardrobePlanDeleteResponse) _then;

/// Create a copy of WardrobePlanDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? deleted = null,Object? id = null,}) {
  return _then(WardrobePlanDeleteResponse(
deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as bool,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobePlanDeleteResponse].
extension WardrobePlanDeleteResponsePatterns on WardrobePlanDeleteResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobePlanDeleteResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobePlanDeleteResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobePlanDeleteResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobePlanDeleteResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobePlanDeleteResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobePlanDeleteResponse() when $default != null:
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
case _WardrobePlanDeleteResponse() when $default != null:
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
case _WardrobePlanDeleteResponse():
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
case _WardrobePlanDeleteResponse() when $default != null:
return $default(_that.deleted,_that.id);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobePlanDeleteResponse implements WardrobePlanDeleteResponse {
  const _WardrobePlanDeleteResponse({required this.deleted, required this.id});
  factory _WardrobePlanDeleteResponse.fromJson(Map<String, dynamic> json) => _$WardrobePlanDeleteResponseFromJson(json);

@override final  bool deleted;
@override final  String id;

/// Create a copy of WardrobePlanDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobePlanDeleteResponseCopyWith<_WardrobePlanDeleteResponse> get copyWith => __$WardrobePlanDeleteResponseCopyWithImpl<_WardrobePlanDeleteResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobePlanDeleteResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobePlanDeleteResponse&&(identical(other.deleted, deleted) || other.deleted == deleted)&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,deleted,id);
}

@override
String toString() {
    return 'WardrobePlanDeleteResponse(deleted: $deleted, id: $id)';
}


}

/// @nodoc
abstract mixin class _$WardrobePlanDeleteResponseCopyWith<$Res> implements $WardrobePlanDeleteResponseCopyWith<$Res> {
  factory _$WardrobePlanDeleteResponseCopyWith(_WardrobePlanDeleteResponse value, $Res Function(_WardrobePlanDeleteResponse) _then) = __$WardrobePlanDeleteResponseCopyWithImpl;
@override @useResult
$Res call({
 bool deleted, String id
});




}
/// @nodoc
class __$WardrobePlanDeleteResponseCopyWithImpl<$Res>
    implements _$WardrobePlanDeleteResponseCopyWith<$Res> {
  __$WardrobePlanDeleteResponseCopyWithImpl(this._self, this._then);

  final _WardrobePlanDeleteResponse _self;
  final $Res Function(_WardrobePlanDeleteResponse) _then;

/// Create a copy of WardrobePlanDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? deleted = null,Object? id = null,}) {
  return _then(_WardrobePlanDeleteResponse(
deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as bool,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardrobeReportCandidate {

 String get itemId; String get name; String get reason; String? get metric; int get daysOwned; int get wears; int? get costPerWearMinor; String? get sourceRuleId; String? get currency; String? get code; Map<String, dynamic> get params;
/// Create a copy of WardrobeReportCandidate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeReportCandidateCopyWith<WardrobeReportCandidate> get copyWith => _$WardrobeReportCandidateCopyWithImpl<WardrobeReportCandidate>(this as WardrobeReportCandidate, _$identity);

  /// Serializes this WardrobeReportCandidate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeReportCandidate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeReportCandidate&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.metric, _this.metric) || other.metric == _this.metric)&&(identical(other.daysOwned, _this.daysOwned) || other.daysOwned == _this.daysOwned)&&(identical(other.wears, _this.wears) || other.wears == _this.wears)&&(identical(other.costPerWearMinor, _this.costPerWearMinor) || other.costPerWearMinor == _this.costPerWearMinor)&&(identical(other.sourceRuleId, _this.sourceRuleId) || other.sourceRuleId == _this.sourceRuleId)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.code, _this.code) || other.code == _this.code)&&const DeepCollectionEquality().equals(other.params, _this.params));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeReportCandidate;
  return Object.hash(runtimeType,_this.itemId,_this.name,_this.reason,_this.metric,_this.daysOwned,_this.wears,_this.costPerWearMinor,_this.sourceRuleId,_this.currency,_this.code,const DeepCollectionEquality().hash(_this.params));
}

@override
String toString() {
  final _this = this as WardrobeReportCandidate;
  return 'WardrobeReportCandidate(itemId: ${_this.itemId}, name: ${_this.name}, reason: ${_this.reason}, metric: ${_this.metric}, daysOwned: ${_this.daysOwned}, wears: ${_this.wears}, costPerWearMinor: ${_this.costPerWearMinor}, sourceRuleId: ${_this.sourceRuleId}, currency: ${_this.currency}, code: ${_this.code}, params: ${_this.params})';
}


}

/// @nodoc
abstract mixin class $WardrobeReportCandidateCopyWith<$Res>  {
  factory $WardrobeReportCandidateCopyWith(WardrobeReportCandidate value, $Res Function(WardrobeReportCandidate) _then) = _$WardrobeReportCandidateCopyWithImpl;
@useResult
$Res call({
 String itemId, String name, String reason, String? metric, int daysOwned, int wears, int? costPerWearMinor, String? sourceRuleId, String? currency, String? code, Map<String, dynamic> params
});




}
/// @nodoc
class _$WardrobeReportCandidateCopyWithImpl<$Res>
    implements $WardrobeReportCandidateCopyWith<$Res> {
  _$WardrobeReportCandidateCopyWithImpl(this._self, this._then);

  final WardrobeReportCandidate _self;
  final $Res Function(WardrobeReportCandidate) _then;

/// Create a copy of WardrobeReportCandidate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? name = null,Object? reason = null,Object? metric = freezed,Object? daysOwned = null,Object? wears = null,Object? costPerWearMinor = freezed,Object? sourceRuleId = freezed,Object? currency = freezed,Object? code = freezed,Object? params = null,}) {
  return _then(WardrobeReportCandidate(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,metric: freezed == metric ? _self.metric : metric // ignore: cast_nullable_to_non_nullable
as String?,daysOwned: null == daysOwned ? _self.daysOwned : daysOwned // ignore: cast_nullable_to_non_nullable
as int,wears: null == wears ? _self.wears : wears // ignore: cast_nullable_to_non_nullable
as int,costPerWearMinor: freezed == costPerWearMinor ? _self.costPerWearMinor : costPerWearMinor // ignore: cast_nullable_to_non_nullable
as int?,sourceRuleId: freezed == sourceRuleId ? _self.sourceRuleId : sourceRuleId // ignore: cast_nullable_to_non_nullable
as String?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,params: null == params ? _self.params : params // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeReportCandidate].
extension WardrobeReportCandidatePatterns on WardrobeReportCandidate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeReportCandidate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeReportCandidate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeReportCandidate value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeReportCandidate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeReportCandidate value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeReportCandidate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String itemId,  String name,  String reason,  String? metric,  int daysOwned,  int wears,  int? costPerWearMinor,  String? sourceRuleId,  String? currency,  String? code,  Map<String, dynamic> params)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeReportCandidate() when $default != null:
return $default(_that.itemId,_that.name,_that.reason,_that.metric,_that.daysOwned,_that.wears,_that.costPerWearMinor,_that.sourceRuleId,_that.currency,_that.code,_that.params);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String itemId,  String name,  String reason,  String? metric,  int daysOwned,  int wears,  int? costPerWearMinor,  String? sourceRuleId,  String? currency,  String? code,  Map<String, dynamic> params)  $default,) {final _that = this;
switch (_that) {
case _WardrobeReportCandidate():
return $default(_that.itemId,_that.name,_that.reason,_that.metric,_that.daysOwned,_that.wears,_that.costPerWearMinor,_that.sourceRuleId,_that.currency,_that.code,_that.params);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String itemId,  String name,  String reason,  String? metric,  int daysOwned,  int wears,  int? costPerWearMinor,  String? sourceRuleId,  String? currency,  String? code,  Map<String, dynamic> params)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeReportCandidate() when $default != null:
return $default(_that.itemId,_that.name,_that.reason,_that.metric,_that.daysOwned,_that.wears,_that.costPerWearMinor,_that.sourceRuleId,_that.currency,_that.code,_that.params);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeReportCandidate implements WardrobeReportCandidate {
  const _WardrobeReportCandidate({required this.itemId, required this.name, required this.reason, this.metric, this.daysOwned = 0, this.wears = 0, this.costPerWearMinor, this.sourceRuleId, this.currency, this.code,  Map<String, dynamic> params = const <String, dynamic>{}}): _params = params;
  factory _WardrobeReportCandidate.fromJson(Map<String, dynamic> json) => _$WardrobeReportCandidateFromJson(json);

@override final  String itemId;
@override final  String name;
@override final  String reason;
@override final  String? metric;
@override@JsonKey() final  int daysOwned;
@override@JsonKey() final  int wears;
@override final  int? costPerWearMinor;
@override final  String? sourceRuleId;
@override final  String? currency;
@override final  String? code;
 final  Map<String, dynamic> _params;
@override@JsonKey() Map<String, dynamic> get params {
  if (_params is EqualUnmodifiableMapView) return _params;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_params);
}


/// Create a copy of WardrobeReportCandidate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeReportCandidateCopyWith<_WardrobeReportCandidate> get copyWith => __$WardrobeReportCandidateCopyWithImpl<_WardrobeReportCandidate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeReportCandidateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeReportCandidate&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.name, name) || other.name == name)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.metric, metric) || other.metric == metric)&&(identical(other.daysOwned, daysOwned) || other.daysOwned == daysOwned)&&(identical(other.wears, wears) || other.wears == wears)&&(identical(other.costPerWearMinor, costPerWearMinor) || other.costPerWearMinor == costPerWearMinor)&&(identical(other.sourceRuleId, sourceRuleId) || other.sourceRuleId == sourceRuleId)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.code, code) || other.code == code)&&const DeepCollectionEquality().equals(other.params, _params));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId,name,reason,metric,daysOwned,wears,costPerWearMinor,sourceRuleId,currency,code,const DeepCollectionEquality().hash(_params));
}

@override
String toString() {
    return 'WardrobeReportCandidate(itemId: $itemId, name: $name, reason: $reason, metric: $metric, daysOwned: $daysOwned, wears: $wears, costPerWearMinor: $costPerWearMinor, sourceRuleId: $sourceRuleId, currency: $currency, code: $code, params: $params)';
}


}

/// @nodoc
abstract mixin class _$WardrobeReportCandidateCopyWith<$Res> implements $WardrobeReportCandidateCopyWith<$Res> {
  factory _$WardrobeReportCandidateCopyWith(_WardrobeReportCandidate value, $Res Function(_WardrobeReportCandidate) _then) = __$WardrobeReportCandidateCopyWithImpl;
@override @useResult
$Res call({
 String itemId, String name, String reason, String? metric, int daysOwned, int wears, int? costPerWearMinor, String? sourceRuleId, String? currency, String? code, Map<String, dynamic> params
});




}
/// @nodoc
class __$WardrobeReportCandidateCopyWithImpl<$Res>
    implements _$WardrobeReportCandidateCopyWith<$Res> {
  __$WardrobeReportCandidateCopyWithImpl(this._self, this._then);

  final _WardrobeReportCandidate _self;
  final $Res Function(_WardrobeReportCandidate) _then;

/// Create a copy of WardrobeReportCandidate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? name = null,Object? reason = null,Object? metric = freezed,Object? daysOwned = null,Object? wears = null,Object? costPerWearMinor = freezed,Object? sourceRuleId = freezed,Object? currency = freezed,Object? code = freezed,Object? params = null,}) {
  return _then(_WardrobeReportCandidate(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,metric: freezed == metric ? _self.metric : metric // ignore: cast_nullable_to_non_nullable
as String?,daysOwned: null == daysOwned ? _self.daysOwned : daysOwned // ignore: cast_nullable_to_non_nullable
as int,wears: null == wears ? _self.wears : wears // ignore: cast_nullable_to_non_nullable
as int,costPerWearMinor: freezed == costPerWearMinor ? _self.costPerWearMinor : costPerWearMinor // ignore: cast_nullable_to_non_nullable
as int?,sourceRuleId: freezed == sourceRuleId ? _self.sourceRuleId : sourceRuleId // ignore: cast_nullable_to_non_nullable
as String?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,params: null == params ? _self._params : params // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$WardrobeReport {

 String get verb; String get reason; WardrobeCoverage get coverage; List<WardrobeReportCandidate> get candidates;
/// Create a copy of WardrobeReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeReportCopyWith<WardrobeReport> get copyWith => _$WardrobeReportCopyWithImpl<WardrobeReport>(this as WardrobeReport, _$identity);

  /// Serializes this WardrobeReport to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeReport;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeReport&&(identical(other.verb, _this.verb) || other.verb == _this.verb)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.coverage, _this.coverage) || other.coverage == _this.coverage)&&const DeepCollectionEquality().equals(other.candidates, _this.candidates));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeReport;
  return Object.hash(runtimeType,_this.verb,_this.reason,_this.coverage,const DeepCollectionEquality().hash(_this.candidates));
}

@override
String toString() {
  final _this = this as WardrobeReport;
  return 'WardrobeReport(verb: ${_this.verb}, reason: ${_this.reason}, coverage: ${_this.coverage}, candidates: ${_this.candidates})';
}


}

/// @nodoc
abstract mixin class $WardrobeReportCopyWith<$Res>  {
  factory $WardrobeReportCopyWith(WardrobeReport value, $Res Function(WardrobeReport) _then) = _$WardrobeReportCopyWithImpl;
@useResult
$Res call({
 String verb, String reason, WardrobeCoverage coverage, List<WardrobeReportCandidate> candidates
});


$WardrobeCoverageCopyWith<$Res> get coverage;

}
/// @nodoc
class _$WardrobeReportCopyWithImpl<$Res>
    implements $WardrobeReportCopyWith<$Res> {
  _$WardrobeReportCopyWithImpl(this._self, this._then);

  final WardrobeReport _self;
  final $Res Function(WardrobeReport) _then;

/// Create a copy of WardrobeReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? verb = null,Object? reason = null,Object? coverage = null,Object? candidates = null,}) {
  return _then(WardrobeReport(
verb: null == verb ? _self.verb : verb // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,coverage: null == coverage ? _self.coverage : coverage // ignore: cast_nullable_to_non_nullable
as WardrobeCoverage,candidates: null == candidates ? _self.candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<WardrobeReportCandidate>,
  ));
}
/// Create a copy of WardrobeReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeCoverageCopyWith<$Res> get coverage {
  
  return $WardrobeCoverageCopyWith<$Res>(_self.coverage, (value) {
    return _then(_self.copyWith(coverage: value));
  });
}
}


/// Adds pattern-matching-related methods to [WardrobeReport].
extension WardrobeReportPatterns on WardrobeReport {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeReport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeReport() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeReport value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeReport():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeReport value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeReport() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String verb,  String reason,  WardrobeCoverage coverage,  List<WardrobeReportCandidate> candidates)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeReport() when $default != null:
return $default(_that.verb,_that.reason,_that.coverage,_that.candidates);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String verb,  String reason,  WardrobeCoverage coverage,  List<WardrobeReportCandidate> candidates)  $default,) {final _that = this;
switch (_that) {
case _WardrobeReport():
return $default(_that.verb,_that.reason,_that.coverage,_that.candidates);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String verb,  String reason,  WardrobeCoverage coverage,  List<WardrobeReportCandidate> candidates)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeReport() when $default != null:
return $default(_that.verb,_that.reason,_that.coverage,_that.candidates);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeReport implements WardrobeReport {
  const _WardrobeReport({required this.verb, this.reason = '', required this.coverage,  List<WardrobeReportCandidate> candidates = const <WardrobeReportCandidate>[]}): _candidates = candidates;
  factory _WardrobeReport.fromJson(Map<String, dynamic> json) => _$WardrobeReportFromJson(json);

@override final  String verb;
@override@JsonKey() final  String reason;
@override final  WardrobeCoverage coverage;
 final  List<WardrobeReportCandidate> _candidates;
@override@JsonKey() List<WardrobeReportCandidate> get candidates {
  if (_candidates is EqualUnmodifiableListView) return _candidates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_candidates);
}


/// Create a copy of WardrobeReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeReportCopyWith<_WardrobeReport> get copyWith => __$WardrobeReportCopyWithImpl<_WardrobeReport>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeReportToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeReport&&(identical(other.verb, verb) || other.verb == verb)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.coverage, coverage) || other.coverage == coverage)&&const DeepCollectionEquality().equals(other.candidates, _candidates));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,verb,reason,coverage,const DeepCollectionEquality().hash(_candidates));
}

@override
String toString() {
    return 'WardrobeReport(verb: $verb, reason: $reason, coverage: $coverage, candidates: $candidates)';
}


}

/// @nodoc
abstract mixin class _$WardrobeReportCopyWith<$Res> implements $WardrobeReportCopyWith<$Res> {
  factory _$WardrobeReportCopyWith(_WardrobeReport value, $Res Function(_WardrobeReport) _then) = __$WardrobeReportCopyWithImpl;
@override @useResult
$Res call({
 String verb, String reason, WardrobeCoverage coverage, List<WardrobeReportCandidate> candidates
});


@override $WardrobeCoverageCopyWith<$Res> get coverage;

}
/// @nodoc
class __$WardrobeReportCopyWithImpl<$Res>
    implements _$WardrobeReportCopyWith<$Res> {
  __$WardrobeReportCopyWithImpl(this._self, this._then);

  final _WardrobeReport _self;
  final $Res Function(_WardrobeReport) _then;

/// Create a copy of WardrobeReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? verb = null,Object? reason = null,Object? coverage = null,Object? candidates = null,}) {
  return _then(_WardrobeReport(
verb: null == verb ? _self.verb : verb // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,coverage: null == coverage ? _self.coverage : coverage // ignore: cast_nullable_to_non_nullable
as WardrobeCoverage,candidates: null == candidates ? _self._candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<WardrobeReportCandidate>,
  ));
}

/// Create a copy of WardrobeReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeCoverageCopyWith<$Res> get coverage {
  
  return $WardrobeCoverageCopyWith<$Res>(_self.coverage, (value) {
    return _then(_self.copyWith(coverage: value));
  });
}
}

// dart format on
