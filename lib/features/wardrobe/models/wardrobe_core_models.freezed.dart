// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wardrobe_core_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WardrobeItemAttributes {

 String get wardrobeType; String? get category; String? get categoryOther; String? get primaryColor; List<String> get secondaryColors; String? get pattern; String? get patternOther; List<String> get materials; String? get sizeLabel; String? get sizeSystem; String? get fit; String? get fitOther; String? get usageFrequency;@JsonKey(name: 'usage_other') String? get usageFrequencyOther; List<String> get seasons; List<String> get occasions; List<String> get styleTags;
/// Create a copy of WardrobeItemAttributes
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeItemAttributesCopyWith<WardrobeItemAttributes> get copyWith => _$WardrobeItemAttributesCopyWithImpl<WardrobeItemAttributes>(this as WardrobeItemAttributes, _$identity);

  /// Serializes this WardrobeItemAttributes to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeItemAttributes;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeItemAttributes&&(identical(other.wardrobeType, _this.wardrobeType) || other.wardrobeType == _this.wardrobeType)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.categoryOther, _this.categoryOther) || other.categoryOther == _this.categoryOther)&&(identical(other.primaryColor, _this.primaryColor) || other.primaryColor == _this.primaryColor)&&const DeepCollectionEquality().equals(other.secondaryColors, _this.secondaryColors)&&(identical(other.pattern, _this.pattern) || other.pattern == _this.pattern)&&(identical(other.patternOther, _this.patternOther) || other.patternOther == _this.patternOther)&&const DeepCollectionEquality().equals(other.materials, _this.materials)&&(identical(other.sizeLabel, _this.sizeLabel) || other.sizeLabel == _this.sizeLabel)&&(identical(other.sizeSystem, _this.sizeSystem) || other.sizeSystem == _this.sizeSystem)&&(identical(other.fit, _this.fit) || other.fit == _this.fit)&&(identical(other.fitOther, _this.fitOther) || other.fitOther == _this.fitOther)&&(identical(other.usageFrequency, _this.usageFrequency) || other.usageFrequency == _this.usageFrequency)&&(identical(other.usageFrequencyOther, _this.usageFrequencyOther) || other.usageFrequencyOther == _this.usageFrequencyOther)&&const DeepCollectionEquality().equals(other.seasons, _this.seasons)&&const DeepCollectionEquality().equals(other.occasions, _this.occasions)&&const DeepCollectionEquality().equals(other.styleTags, _this.styleTags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeItemAttributes;
  return Object.hash(runtimeType,_this.wardrobeType,_this.category,_this.categoryOther,_this.primaryColor,const DeepCollectionEquality().hash(_this.secondaryColors),_this.pattern,_this.patternOther,const DeepCollectionEquality().hash(_this.materials),_this.sizeLabel,_this.sizeSystem,_this.fit,_this.fitOther,_this.usageFrequency,_this.usageFrequencyOther,const DeepCollectionEquality().hash(_this.seasons),const DeepCollectionEquality().hash(_this.occasions),const DeepCollectionEquality().hash(_this.styleTags));
}

@override
String toString() {
  final _this = this as WardrobeItemAttributes;
  return 'WardrobeItemAttributes(wardrobeType: ${_this.wardrobeType}, category: ${_this.category}, categoryOther: ${_this.categoryOther}, primaryColor: ${_this.primaryColor}, secondaryColors: ${_this.secondaryColors}, pattern: ${_this.pattern}, patternOther: ${_this.patternOther}, materials: ${_this.materials}, sizeLabel: ${_this.sizeLabel}, sizeSystem: ${_this.sizeSystem}, fit: ${_this.fit}, fitOther: ${_this.fitOther}, usageFrequency: ${_this.usageFrequency}, usageFrequencyOther: ${_this.usageFrequencyOther}, seasons: ${_this.seasons}, occasions: ${_this.occasions}, styleTags: ${_this.styleTags})';
}


}

/// @nodoc
abstract mixin class $WardrobeItemAttributesCopyWith<$Res>  {
  factory $WardrobeItemAttributesCopyWith(WardrobeItemAttributes value, $Res Function(WardrobeItemAttributes) _then) = _$WardrobeItemAttributesCopyWithImpl;
@useResult
$Res call({
 String wardrobeType, String? category, String? categoryOther, String? primaryColor, List<String> secondaryColors, String? pattern, String? patternOther, List<String> materials, String? sizeLabel, String? sizeSystem, String? fit, String? fitOther, String? usageFrequency,@JsonKey(name: 'usage_other') String? usageFrequencyOther, List<String> seasons, List<String> occasions, List<String> styleTags
});




}
/// @nodoc
class _$WardrobeItemAttributesCopyWithImpl<$Res>
    implements $WardrobeItemAttributesCopyWith<$Res> {
  _$WardrobeItemAttributesCopyWithImpl(this._self, this._then);

  final WardrobeItemAttributes _self;
  final $Res Function(WardrobeItemAttributes) _then;

/// Create a copy of WardrobeItemAttributes
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? wardrobeType = null,Object? category = freezed,Object? categoryOther = freezed,Object? primaryColor = freezed,Object? secondaryColors = null,Object? pattern = freezed,Object? patternOther = freezed,Object? materials = null,Object? sizeLabel = freezed,Object? sizeSystem = freezed,Object? fit = freezed,Object? fitOther = freezed,Object? usageFrequency = freezed,Object? usageFrequencyOther = freezed,Object? seasons = null,Object? occasions = null,Object? styleTags = null,}) {
  return _then(WardrobeItemAttributes(
wardrobeType: null == wardrobeType ? _self.wardrobeType : wardrobeType // ignore: cast_nullable_to_non_nullable
as String,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,categoryOther: freezed == categoryOther ? _self.categoryOther : categoryOther // ignore: cast_nullable_to_non_nullable
as String?,primaryColor: freezed == primaryColor ? _self.primaryColor : primaryColor // ignore: cast_nullable_to_non_nullable
as String?,secondaryColors: null == secondaryColors ? _self.secondaryColors : secondaryColors // ignore: cast_nullable_to_non_nullable
as List<String>,pattern: freezed == pattern ? _self.pattern : pattern // ignore: cast_nullable_to_non_nullable
as String?,patternOther: freezed == patternOther ? _self.patternOther : patternOther // ignore: cast_nullable_to_non_nullable
as String?,materials: null == materials ? _self.materials : materials // ignore: cast_nullable_to_non_nullable
as List<String>,sizeLabel: freezed == sizeLabel ? _self.sizeLabel : sizeLabel // ignore: cast_nullable_to_non_nullable
as String?,sizeSystem: freezed == sizeSystem ? _self.sizeSystem : sizeSystem // ignore: cast_nullable_to_non_nullable
as String?,fit: freezed == fit ? _self.fit : fit // ignore: cast_nullable_to_non_nullable
as String?,fitOther: freezed == fitOther ? _self.fitOther : fitOther // ignore: cast_nullable_to_non_nullable
as String?,usageFrequency: freezed == usageFrequency ? _self.usageFrequency : usageFrequency // ignore: cast_nullable_to_non_nullable
as String?,usageFrequencyOther: freezed == usageFrequencyOther ? _self.usageFrequencyOther : usageFrequencyOther // ignore: cast_nullable_to_non_nullable
as String?,seasons: null == seasons ? _self.seasons : seasons // ignore: cast_nullable_to_non_nullable
as List<String>,occasions: null == occasions ? _self.occasions : occasions // ignore: cast_nullable_to_non_nullable
as List<String>,styleTags: null == styleTags ? _self.styleTags : styleTags // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeItemAttributes].
extension WardrobeItemAttributesPatterns on WardrobeItemAttributes {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeItemAttributes value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeItemAttributes() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeItemAttributes value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeItemAttributes():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeItemAttributes value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeItemAttributes() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String wardrobeType,  String? category,  String? categoryOther,  String? primaryColor,  List<String> secondaryColors,  String? pattern,  String? patternOther,  List<String> materials,  String? sizeLabel,  String? sizeSystem,  String? fit,  String? fitOther,  String? usageFrequency, @JsonKey(name: 'usage_other')  String? usageFrequencyOther,  List<String> seasons,  List<String> occasions,  List<String> styleTags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeItemAttributes() when $default != null:
return $default(_that.wardrobeType,_that.category,_that.categoryOther,_that.primaryColor,_that.secondaryColors,_that.pattern,_that.patternOther,_that.materials,_that.sizeLabel,_that.sizeSystem,_that.fit,_that.fitOther,_that.usageFrequency,_that.usageFrequencyOther,_that.seasons,_that.occasions,_that.styleTags);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String wardrobeType,  String? category,  String? categoryOther,  String? primaryColor,  List<String> secondaryColors,  String? pattern,  String? patternOther,  List<String> materials,  String? sizeLabel,  String? sizeSystem,  String? fit,  String? fitOther,  String? usageFrequency, @JsonKey(name: 'usage_other')  String? usageFrequencyOther,  List<String> seasons,  List<String> occasions,  List<String> styleTags)  $default,) {final _that = this;
switch (_that) {
case _WardrobeItemAttributes():
return $default(_that.wardrobeType,_that.category,_that.categoryOther,_that.primaryColor,_that.secondaryColors,_that.pattern,_that.patternOther,_that.materials,_that.sizeLabel,_that.sizeSystem,_that.fit,_that.fitOther,_that.usageFrequency,_that.usageFrequencyOther,_that.seasons,_that.occasions,_that.styleTags);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String wardrobeType,  String? category,  String? categoryOther,  String? primaryColor,  List<String> secondaryColors,  String? pattern,  String? patternOther,  List<String> materials,  String? sizeLabel,  String? sizeSystem,  String? fit,  String? fitOther,  String? usageFrequency, @JsonKey(name: 'usage_other')  String? usageFrequencyOther,  List<String> seasons,  List<String> occasions,  List<String> styleTags)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeItemAttributes() when $default != null:
return $default(_that.wardrobeType,_that.category,_that.categoryOther,_that.primaryColor,_that.secondaryColors,_that.pattern,_that.patternOther,_that.materials,_that.sizeLabel,_that.sizeSystem,_that.fit,_that.fitOther,_that.usageFrequency,_that.usageFrequencyOther,_that.seasons,_that.occasions,_that.styleTags);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeItemAttributes implements WardrobeItemAttributes {
  const _WardrobeItemAttributes({required this.wardrobeType, this.category, this.categoryOther, this.primaryColor,  List<String> secondaryColors = const <String>[], this.pattern, this.patternOther,  List<String> materials = const <String>[], this.sizeLabel, this.sizeSystem, this.fit, this.fitOther, this.usageFrequency, @JsonKey(name: 'usage_other') this.usageFrequencyOther,  List<String> seasons = const <String>[],  List<String> occasions = const <String>[],  List<String> styleTags = const <String>[]}): _secondaryColors = secondaryColors,_materials = materials,_seasons = seasons,_occasions = occasions,_styleTags = styleTags;
  factory _WardrobeItemAttributes.fromJson(Map<String, dynamic> json) => _$WardrobeItemAttributesFromJson(json);

@override final  String wardrobeType;
@override final  String? category;
@override final  String? categoryOther;
@override final  String? primaryColor;
 final  List<String> _secondaryColors;
@override@JsonKey() List<String> get secondaryColors {
  if (_secondaryColors is EqualUnmodifiableListView) return _secondaryColors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_secondaryColors);
}

@override final  String? pattern;
@override final  String? patternOther;
 final  List<String> _materials;
@override@JsonKey() List<String> get materials {
  if (_materials is EqualUnmodifiableListView) return _materials;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_materials);
}

@override final  String? sizeLabel;
@override final  String? sizeSystem;
@override final  String? fit;
@override final  String? fitOther;
@override final  String? usageFrequency;
@override@JsonKey(name: 'usage_other') final  String? usageFrequencyOther;
 final  List<String> _seasons;
@override@JsonKey() List<String> get seasons {
  if (_seasons is EqualUnmodifiableListView) return _seasons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_seasons);
}

 final  List<String> _occasions;
@override@JsonKey() List<String> get occasions {
  if (_occasions is EqualUnmodifiableListView) return _occasions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_occasions);
}

 final  List<String> _styleTags;
@override@JsonKey() List<String> get styleTags {
  if (_styleTags is EqualUnmodifiableListView) return _styleTags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_styleTags);
}


/// Create a copy of WardrobeItemAttributes
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeItemAttributesCopyWith<_WardrobeItemAttributes> get copyWith => __$WardrobeItemAttributesCopyWithImpl<_WardrobeItemAttributes>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeItemAttributesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeItemAttributes&&(identical(other.wardrobeType, wardrobeType) || other.wardrobeType == wardrobeType)&&(identical(other.category, category) || other.category == category)&&(identical(other.categoryOther, categoryOther) || other.categoryOther == categoryOther)&&(identical(other.primaryColor, primaryColor) || other.primaryColor == primaryColor)&&const DeepCollectionEquality().equals(other.secondaryColors, _secondaryColors)&&(identical(other.pattern, pattern) || other.pattern == pattern)&&(identical(other.patternOther, patternOther) || other.patternOther == patternOther)&&const DeepCollectionEquality().equals(other.materials, _materials)&&(identical(other.sizeLabel, sizeLabel) || other.sizeLabel == sizeLabel)&&(identical(other.sizeSystem, sizeSystem) || other.sizeSystem == sizeSystem)&&(identical(other.fit, fit) || other.fit == fit)&&(identical(other.fitOther, fitOther) || other.fitOther == fitOther)&&(identical(other.usageFrequency, usageFrequency) || other.usageFrequency == usageFrequency)&&(identical(other.usageFrequencyOther, usageFrequencyOther) || other.usageFrequencyOther == usageFrequencyOther)&&const DeepCollectionEquality().equals(other.seasons, _seasons)&&const DeepCollectionEquality().equals(other.occasions, _occasions)&&const DeepCollectionEquality().equals(other.styleTags, _styleTags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,wardrobeType,category,categoryOther,primaryColor,const DeepCollectionEquality().hash(_secondaryColors),pattern,patternOther,const DeepCollectionEquality().hash(_materials),sizeLabel,sizeSystem,fit,fitOther,usageFrequency,usageFrequencyOther,const DeepCollectionEquality().hash(_seasons),const DeepCollectionEquality().hash(_occasions),const DeepCollectionEquality().hash(_styleTags));
}

@override
String toString() {
    return 'WardrobeItemAttributes(wardrobeType: $wardrobeType, category: $category, categoryOther: $categoryOther, primaryColor: $primaryColor, secondaryColors: $secondaryColors, pattern: $pattern, patternOther: $patternOther, materials: $materials, sizeLabel: $sizeLabel, sizeSystem: $sizeSystem, fit: $fit, fitOther: $fitOther, usageFrequency: $usageFrequency, usageFrequencyOther: $usageFrequencyOther, seasons: $seasons, occasions: $occasions, styleTags: $styleTags)';
}


}

/// @nodoc
abstract mixin class _$WardrobeItemAttributesCopyWith<$Res> implements $WardrobeItemAttributesCopyWith<$Res> {
  factory _$WardrobeItemAttributesCopyWith(_WardrobeItemAttributes value, $Res Function(_WardrobeItemAttributes) _then) = __$WardrobeItemAttributesCopyWithImpl;
@override @useResult
$Res call({
 String wardrobeType, String? category, String? categoryOther, String? primaryColor, List<String> secondaryColors, String? pattern, String? patternOther, List<String> materials, String? sizeLabel, String? sizeSystem, String? fit, String? fitOther, String? usageFrequency,@JsonKey(name: 'usage_other') String? usageFrequencyOther, List<String> seasons, List<String> occasions, List<String> styleTags
});




}
/// @nodoc
class __$WardrobeItemAttributesCopyWithImpl<$Res>
    implements _$WardrobeItemAttributesCopyWith<$Res> {
  __$WardrobeItemAttributesCopyWithImpl(this._self, this._then);

  final _WardrobeItemAttributes _self;
  final $Res Function(_WardrobeItemAttributes) _then;

/// Create a copy of WardrobeItemAttributes
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? wardrobeType = null,Object? category = freezed,Object? categoryOther = freezed,Object? primaryColor = freezed,Object? secondaryColors = null,Object? pattern = freezed,Object? patternOther = freezed,Object? materials = null,Object? sizeLabel = freezed,Object? sizeSystem = freezed,Object? fit = freezed,Object? fitOther = freezed,Object? usageFrequency = freezed,Object? usageFrequencyOther = freezed,Object? seasons = null,Object? occasions = null,Object? styleTags = null,}) {
  return _then(_WardrobeItemAttributes(
wardrobeType: null == wardrobeType ? _self.wardrobeType : wardrobeType // ignore: cast_nullable_to_non_nullable
as String,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,categoryOther: freezed == categoryOther ? _self.categoryOther : categoryOther // ignore: cast_nullable_to_non_nullable
as String?,primaryColor: freezed == primaryColor ? _self.primaryColor : primaryColor // ignore: cast_nullable_to_non_nullable
as String?,secondaryColors: null == secondaryColors ? _self._secondaryColors : secondaryColors // ignore: cast_nullable_to_non_nullable
as List<String>,pattern: freezed == pattern ? _self.pattern : pattern // ignore: cast_nullable_to_non_nullable
as String?,patternOther: freezed == patternOther ? _self.patternOther : patternOther // ignore: cast_nullable_to_non_nullable
as String?,materials: null == materials ? _self._materials : materials // ignore: cast_nullable_to_non_nullable
as List<String>,sizeLabel: freezed == sizeLabel ? _self.sizeLabel : sizeLabel // ignore: cast_nullable_to_non_nullable
as String?,sizeSystem: freezed == sizeSystem ? _self.sizeSystem : sizeSystem // ignore: cast_nullable_to_non_nullable
as String?,fit: freezed == fit ? _self.fit : fit // ignore: cast_nullable_to_non_nullable
as String?,fitOther: freezed == fitOther ? _self.fitOther : fitOther // ignore: cast_nullable_to_non_nullable
as String?,usageFrequency: freezed == usageFrequency ? _self.usageFrequency : usageFrequency // ignore: cast_nullable_to_non_nullable
as String?,usageFrequencyOther: freezed == usageFrequencyOther ? _self.usageFrequencyOther : usageFrequencyOther // ignore: cast_nullable_to_non_nullable
as String?,seasons: null == seasons ? _self._seasons : seasons // ignore: cast_nullable_to_non_nullable
as List<String>,occasions: null == occasions ? _self._occasions : occasions // ignore: cast_nullable_to_non_nullable
as List<String>,styleTags: null == styleTags ? _self._styleTags : styleTags // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$WardrobeItemAttributesInput {

 String? get category; String? get categoryOther; String? get primaryColor; List<String>? get secondaryColors; String? get pattern; String? get patternOther; List<String>? get materials; String? get sizeLabel; String? get sizeSystem; String? get fit; String? get fitOther; String? get usageFrequency;@JsonKey(name: 'usage_other') String? get usageFrequencyOther; List<String>? get seasons; List<String>? get occasions; List<String>? get styleTags;
/// Create a copy of WardrobeItemAttributesInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeItemAttributesInputCopyWith<WardrobeItemAttributesInput> get copyWith => _$WardrobeItemAttributesInputCopyWithImpl<WardrobeItemAttributesInput>(this as WardrobeItemAttributesInput, _$identity);

  /// Serializes this WardrobeItemAttributesInput to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeItemAttributesInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeItemAttributesInput&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.categoryOther, _this.categoryOther) || other.categoryOther == _this.categoryOther)&&(identical(other.primaryColor, _this.primaryColor) || other.primaryColor == _this.primaryColor)&&const DeepCollectionEquality().equals(other.secondaryColors, _this.secondaryColors)&&(identical(other.pattern, _this.pattern) || other.pattern == _this.pattern)&&(identical(other.patternOther, _this.patternOther) || other.patternOther == _this.patternOther)&&const DeepCollectionEquality().equals(other.materials, _this.materials)&&(identical(other.sizeLabel, _this.sizeLabel) || other.sizeLabel == _this.sizeLabel)&&(identical(other.sizeSystem, _this.sizeSystem) || other.sizeSystem == _this.sizeSystem)&&(identical(other.fit, _this.fit) || other.fit == _this.fit)&&(identical(other.fitOther, _this.fitOther) || other.fitOther == _this.fitOther)&&(identical(other.usageFrequency, _this.usageFrequency) || other.usageFrequency == _this.usageFrequency)&&(identical(other.usageFrequencyOther, _this.usageFrequencyOther) || other.usageFrequencyOther == _this.usageFrequencyOther)&&const DeepCollectionEquality().equals(other.seasons, _this.seasons)&&const DeepCollectionEquality().equals(other.occasions, _this.occasions)&&const DeepCollectionEquality().equals(other.styleTags, _this.styleTags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeItemAttributesInput;
  return Object.hash(runtimeType,_this.category,_this.categoryOther,_this.primaryColor,const DeepCollectionEquality().hash(_this.secondaryColors),_this.pattern,_this.patternOther,const DeepCollectionEquality().hash(_this.materials),_this.sizeLabel,_this.sizeSystem,_this.fit,_this.fitOther,_this.usageFrequency,_this.usageFrequencyOther,const DeepCollectionEquality().hash(_this.seasons),const DeepCollectionEquality().hash(_this.occasions),const DeepCollectionEquality().hash(_this.styleTags));
}

@override
String toString() {
  final _this = this as WardrobeItemAttributesInput;
  return 'WardrobeItemAttributesInput(category: ${_this.category}, categoryOther: ${_this.categoryOther}, primaryColor: ${_this.primaryColor}, secondaryColors: ${_this.secondaryColors}, pattern: ${_this.pattern}, patternOther: ${_this.patternOther}, materials: ${_this.materials}, sizeLabel: ${_this.sizeLabel}, sizeSystem: ${_this.sizeSystem}, fit: ${_this.fit}, fitOther: ${_this.fitOther}, usageFrequency: ${_this.usageFrequency}, usageFrequencyOther: ${_this.usageFrequencyOther}, seasons: ${_this.seasons}, occasions: ${_this.occasions}, styleTags: ${_this.styleTags})';
}


}

/// @nodoc
abstract mixin class $WardrobeItemAttributesInputCopyWith<$Res>  {
  factory $WardrobeItemAttributesInputCopyWith(WardrobeItemAttributesInput value, $Res Function(WardrobeItemAttributesInput) _then) = _$WardrobeItemAttributesInputCopyWithImpl;
@useResult
$Res call({
 String? category, String? categoryOther, String? primaryColor, List<String>? secondaryColors, String? pattern, String? patternOther, List<String>? materials, String? sizeLabel, String? sizeSystem, String? fit, String? fitOther, String? usageFrequency,@JsonKey(name: 'usage_other') String? usageFrequencyOther, List<String>? seasons, List<String>? occasions, List<String>? styleTags
});




}
/// @nodoc
class _$WardrobeItemAttributesInputCopyWithImpl<$Res>
    implements $WardrobeItemAttributesInputCopyWith<$Res> {
  _$WardrobeItemAttributesInputCopyWithImpl(this._self, this._then);

  final WardrobeItemAttributesInput _self;
  final $Res Function(WardrobeItemAttributesInput) _then;

/// Create a copy of WardrobeItemAttributesInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? category = freezed,Object? categoryOther = freezed,Object? primaryColor = freezed,Object? secondaryColors = freezed,Object? pattern = freezed,Object? patternOther = freezed,Object? materials = freezed,Object? sizeLabel = freezed,Object? sizeSystem = freezed,Object? fit = freezed,Object? fitOther = freezed,Object? usageFrequency = freezed,Object? usageFrequencyOther = freezed,Object? seasons = freezed,Object? occasions = freezed,Object? styleTags = freezed,}) {
  return _then(WardrobeItemAttributesInput(
category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,categoryOther: freezed == categoryOther ? _self.categoryOther : categoryOther // ignore: cast_nullable_to_non_nullable
as String?,primaryColor: freezed == primaryColor ? _self.primaryColor : primaryColor // ignore: cast_nullable_to_non_nullable
as String?,secondaryColors: freezed == secondaryColors ? _self.secondaryColors : secondaryColors // ignore: cast_nullable_to_non_nullable
as List<String>?,pattern: freezed == pattern ? _self.pattern : pattern // ignore: cast_nullable_to_non_nullable
as String?,patternOther: freezed == patternOther ? _self.patternOther : patternOther // ignore: cast_nullable_to_non_nullable
as String?,materials: freezed == materials ? _self.materials : materials // ignore: cast_nullable_to_non_nullable
as List<String>?,sizeLabel: freezed == sizeLabel ? _self.sizeLabel : sizeLabel // ignore: cast_nullable_to_non_nullable
as String?,sizeSystem: freezed == sizeSystem ? _self.sizeSystem : sizeSystem // ignore: cast_nullable_to_non_nullable
as String?,fit: freezed == fit ? _self.fit : fit // ignore: cast_nullable_to_non_nullable
as String?,fitOther: freezed == fitOther ? _self.fitOther : fitOther // ignore: cast_nullable_to_non_nullable
as String?,usageFrequency: freezed == usageFrequency ? _self.usageFrequency : usageFrequency // ignore: cast_nullable_to_non_nullable
as String?,usageFrequencyOther: freezed == usageFrequencyOther ? _self.usageFrequencyOther : usageFrequencyOther // ignore: cast_nullable_to_non_nullable
as String?,seasons: freezed == seasons ? _self.seasons : seasons // ignore: cast_nullable_to_non_nullable
as List<String>?,occasions: freezed == occasions ? _self.occasions : occasions // ignore: cast_nullable_to_non_nullable
as List<String>?,styleTags: freezed == styleTags ? _self.styleTags : styleTags // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeItemAttributesInput].
extension WardrobeItemAttributesInputPatterns on WardrobeItemAttributesInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeItemAttributesInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeItemAttributesInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeItemAttributesInput value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeItemAttributesInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeItemAttributesInput value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeItemAttributesInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? category,  String? categoryOther,  String? primaryColor,  List<String>? secondaryColors,  String? pattern,  String? patternOther,  List<String>? materials,  String? sizeLabel,  String? sizeSystem,  String? fit,  String? fitOther,  String? usageFrequency, @JsonKey(name: 'usage_other')  String? usageFrequencyOther,  List<String>? seasons,  List<String>? occasions,  List<String>? styleTags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeItemAttributesInput() when $default != null:
return $default(_that.category,_that.categoryOther,_that.primaryColor,_that.secondaryColors,_that.pattern,_that.patternOther,_that.materials,_that.sizeLabel,_that.sizeSystem,_that.fit,_that.fitOther,_that.usageFrequency,_that.usageFrequencyOther,_that.seasons,_that.occasions,_that.styleTags);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? category,  String? categoryOther,  String? primaryColor,  List<String>? secondaryColors,  String? pattern,  String? patternOther,  List<String>? materials,  String? sizeLabel,  String? sizeSystem,  String? fit,  String? fitOther,  String? usageFrequency, @JsonKey(name: 'usage_other')  String? usageFrequencyOther,  List<String>? seasons,  List<String>? occasions,  List<String>? styleTags)  $default,) {final _that = this;
switch (_that) {
case _WardrobeItemAttributesInput():
return $default(_that.category,_that.categoryOther,_that.primaryColor,_that.secondaryColors,_that.pattern,_that.patternOther,_that.materials,_that.sizeLabel,_that.sizeSystem,_that.fit,_that.fitOther,_that.usageFrequency,_that.usageFrequencyOther,_that.seasons,_that.occasions,_that.styleTags);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? category,  String? categoryOther,  String? primaryColor,  List<String>? secondaryColors,  String? pattern,  String? patternOther,  List<String>? materials,  String? sizeLabel,  String? sizeSystem,  String? fit,  String? fitOther,  String? usageFrequency, @JsonKey(name: 'usage_other')  String? usageFrequencyOther,  List<String>? seasons,  List<String>? occasions,  List<String>? styleTags)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeItemAttributesInput() when $default != null:
return $default(_that.category,_that.categoryOther,_that.primaryColor,_that.secondaryColors,_that.pattern,_that.patternOther,_that.materials,_that.sizeLabel,_that.sizeSystem,_that.fit,_that.fitOther,_that.usageFrequency,_that.usageFrequencyOther,_that.seasons,_that.occasions,_that.styleTags);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeItemAttributesInput implements WardrobeItemAttributesInput {
  const _WardrobeItemAttributesInput({this.category, this.categoryOther, this.primaryColor,  List<String>? secondaryColors, this.pattern, this.patternOther,  List<String>? materials, this.sizeLabel, this.sizeSystem, this.fit, this.fitOther, this.usageFrequency, @JsonKey(name: 'usage_other') this.usageFrequencyOther,  List<String>? seasons,  List<String>? occasions,  List<String>? styleTags}): _secondaryColors = secondaryColors,_materials = materials,_seasons = seasons,_occasions = occasions,_styleTags = styleTags;
  factory _WardrobeItemAttributesInput.fromJson(Map<String, dynamic> json) => _$WardrobeItemAttributesInputFromJson(json);

@override final  String? category;
@override final  String? categoryOther;
@override final  String? primaryColor;
 final  List<String>? _secondaryColors;
@override List<String>? get secondaryColors {
  final value = _secondaryColors;
  if (value == null) return null;
  if (_secondaryColors is EqualUnmodifiableListView) return _secondaryColors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? pattern;
@override final  String? patternOther;
 final  List<String>? _materials;
@override List<String>? get materials {
  final value = _materials;
  if (value == null) return null;
  if (_materials is EqualUnmodifiableListView) return _materials;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? sizeLabel;
@override final  String? sizeSystem;
@override final  String? fit;
@override final  String? fitOther;
@override final  String? usageFrequency;
@override@JsonKey(name: 'usage_other') final  String? usageFrequencyOther;
 final  List<String>? _seasons;
@override List<String>? get seasons {
  final value = _seasons;
  if (value == null) return null;
  if (_seasons is EqualUnmodifiableListView) return _seasons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _occasions;
@override List<String>? get occasions {
  final value = _occasions;
  if (value == null) return null;
  if (_occasions is EqualUnmodifiableListView) return _occasions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _styleTags;
@override List<String>? get styleTags {
  final value = _styleTags;
  if (value == null) return null;
  if (_styleTags is EqualUnmodifiableListView) return _styleTags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of WardrobeItemAttributesInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeItemAttributesInputCopyWith<_WardrobeItemAttributesInput> get copyWith => __$WardrobeItemAttributesInputCopyWithImpl<_WardrobeItemAttributesInput>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeItemAttributesInputToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeItemAttributesInput&&(identical(other.category, category) || other.category == category)&&(identical(other.categoryOther, categoryOther) || other.categoryOther == categoryOther)&&(identical(other.primaryColor, primaryColor) || other.primaryColor == primaryColor)&&const DeepCollectionEquality().equals(other.secondaryColors, _secondaryColors)&&(identical(other.pattern, pattern) || other.pattern == pattern)&&(identical(other.patternOther, patternOther) || other.patternOther == patternOther)&&const DeepCollectionEquality().equals(other.materials, _materials)&&(identical(other.sizeLabel, sizeLabel) || other.sizeLabel == sizeLabel)&&(identical(other.sizeSystem, sizeSystem) || other.sizeSystem == sizeSystem)&&(identical(other.fit, fit) || other.fit == fit)&&(identical(other.fitOther, fitOther) || other.fitOther == fitOther)&&(identical(other.usageFrequency, usageFrequency) || other.usageFrequency == usageFrequency)&&(identical(other.usageFrequencyOther, usageFrequencyOther) || other.usageFrequencyOther == usageFrequencyOther)&&const DeepCollectionEquality().equals(other.seasons, _seasons)&&const DeepCollectionEquality().equals(other.occasions, _occasions)&&const DeepCollectionEquality().equals(other.styleTags, _styleTags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,category,categoryOther,primaryColor,const DeepCollectionEquality().hash(_secondaryColors),pattern,patternOther,const DeepCollectionEquality().hash(_materials),sizeLabel,sizeSystem,fit,fitOther,usageFrequency,usageFrequencyOther,const DeepCollectionEquality().hash(_seasons),const DeepCollectionEquality().hash(_occasions),const DeepCollectionEquality().hash(_styleTags));
}

@override
String toString() {
    return 'WardrobeItemAttributesInput(category: $category, categoryOther: $categoryOther, primaryColor: $primaryColor, secondaryColors: $secondaryColors, pattern: $pattern, patternOther: $patternOther, materials: $materials, sizeLabel: $sizeLabel, sizeSystem: $sizeSystem, fit: $fit, fitOther: $fitOther, usageFrequency: $usageFrequency, usageFrequencyOther: $usageFrequencyOther, seasons: $seasons, occasions: $occasions, styleTags: $styleTags)';
}


}

/// @nodoc
abstract mixin class _$WardrobeItemAttributesInputCopyWith<$Res> implements $WardrobeItemAttributesInputCopyWith<$Res> {
  factory _$WardrobeItemAttributesInputCopyWith(_WardrobeItemAttributesInput value, $Res Function(_WardrobeItemAttributesInput) _then) = __$WardrobeItemAttributesInputCopyWithImpl;
@override @useResult
$Res call({
 String? category, String? categoryOther, String? primaryColor, List<String>? secondaryColors, String? pattern, String? patternOther, List<String>? materials, String? sizeLabel, String? sizeSystem, String? fit, String? fitOther, String? usageFrequency,@JsonKey(name: 'usage_other') String? usageFrequencyOther, List<String>? seasons, List<String>? occasions, List<String>? styleTags
});




}
/// @nodoc
class __$WardrobeItemAttributesInputCopyWithImpl<$Res>
    implements _$WardrobeItemAttributesInputCopyWith<$Res> {
  __$WardrobeItemAttributesInputCopyWithImpl(this._self, this._then);

  final _WardrobeItemAttributesInput _self;
  final $Res Function(_WardrobeItemAttributesInput) _then;

/// Create a copy of WardrobeItemAttributesInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? category = freezed,Object? categoryOther = freezed,Object? primaryColor = freezed,Object? secondaryColors = freezed,Object? pattern = freezed,Object? patternOther = freezed,Object? materials = freezed,Object? sizeLabel = freezed,Object? sizeSystem = freezed,Object? fit = freezed,Object? fitOther = freezed,Object? usageFrequency = freezed,Object? usageFrequencyOther = freezed,Object? seasons = freezed,Object? occasions = freezed,Object? styleTags = freezed,}) {
  return _then(_WardrobeItemAttributesInput(
category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,categoryOther: freezed == categoryOther ? _self.categoryOther : categoryOther // ignore: cast_nullable_to_non_nullable
as String?,primaryColor: freezed == primaryColor ? _self.primaryColor : primaryColor // ignore: cast_nullable_to_non_nullable
as String?,secondaryColors: freezed == secondaryColors ? _self._secondaryColors : secondaryColors // ignore: cast_nullable_to_non_nullable
as List<String>?,pattern: freezed == pattern ? _self.pattern : pattern // ignore: cast_nullable_to_non_nullable
as String?,patternOther: freezed == patternOther ? _self.patternOther : patternOther // ignore: cast_nullable_to_non_nullable
as String?,materials: freezed == materials ? _self._materials : materials // ignore: cast_nullable_to_non_nullable
as List<String>?,sizeLabel: freezed == sizeLabel ? _self.sizeLabel : sizeLabel // ignore: cast_nullable_to_non_nullable
as String?,sizeSystem: freezed == sizeSystem ? _self.sizeSystem : sizeSystem // ignore: cast_nullable_to_non_nullable
as String?,fit: freezed == fit ? _self.fit : fit // ignore: cast_nullable_to_non_nullable
as String?,fitOther: freezed == fitOther ? _self.fitOther : fitOther // ignore: cast_nullable_to_non_nullable
as String?,usageFrequency: freezed == usageFrequency ? _self.usageFrequency : usageFrequency // ignore: cast_nullable_to_non_nullable
as String?,usageFrequencyOther: freezed == usageFrequencyOther ? _self.usageFrequencyOther : usageFrequencyOther // ignore: cast_nullable_to_non_nullable
as String?,seasons: freezed == seasons ? _self._seasons : seasons // ignore: cast_nullable_to_non_nullable
as List<String>?,occasions: freezed == occasions ? _self._occasions : occasions // ignore: cast_nullable_to_non_nullable
as List<String>?,styleTags: freezed == styleTags ? _self._styleTags : styleTags // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}


}


/// @nodoc
mixin _$WardrobeItemPurchase {

@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) DateTime? get purchaseDate; int? get priceMinor; String get currency; int? get discountMinor; int? get taxMinor; int? get shippingMinor; String? get store; String? get paymentMethod; String? get orderNumber;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) DateTime? get returnDeadline;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) DateTime? get warrantyExpires; String get returnStatus; int? get refundMinor;
/// Create a copy of WardrobeItemPurchase
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeItemPurchaseCopyWith<WardrobeItemPurchase> get copyWith => _$WardrobeItemPurchaseCopyWithImpl<WardrobeItemPurchase>(this as WardrobeItemPurchase, _$identity);

  /// Serializes this WardrobeItemPurchase to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeItemPurchase;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeItemPurchase&&(identical(other.purchaseDate, _this.purchaseDate) || other.purchaseDate == _this.purchaseDate)&&(identical(other.priceMinor, _this.priceMinor) || other.priceMinor == _this.priceMinor)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.discountMinor, _this.discountMinor) || other.discountMinor == _this.discountMinor)&&(identical(other.taxMinor, _this.taxMinor) || other.taxMinor == _this.taxMinor)&&(identical(other.shippingMinor, _this.shippingMinor) || other.shippingMinor == _this.shippingMinor)&&(identical(other.store, _this.store) || other.store == _this.store)&&(identical(other.paymentMethod, _this.paymentMethod) || other.paymentMethod == _this.paymentMethod)&&(identical(other.orderNumber, _this.orderNumber) || other.orderNumber == _this.orderNumber)&&(identical(other.returnDeadline, _this.returnDeadline) || other.returnDeadline == _this.returnDeadline)&&(identical(other.warrantyExpires, _this.warrantyExpires) || other.warrantyExpires == _this.warrantyExpires)&&(identical(other.returnStatus, _this.returnStatus) || other.returnStatus == _this.returnStatus)&&(identical(other.refundMinor, _this.refundMinor) || other.refundMinor == _this.refundMinor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeItemPurchase;
  return Object.hash(runtimeType,_this.purchaseDate,_this.priceMinor,_this.currency,_this.discountMinor,_this.taxMinor,_this.shippingMinor,_this.store,_this.paymentMethod,_this.orderNumber,_this.returnDeadline,_this.warrantyExpires,_this.returnStatus,_this.refundMinor);
}

@override
String toString() {
  final _this = this as WardrobeItemPurchase;
  return 'WardrobeItemPurchase(purchaseDate: ${_this.purchaseDate}, priceMinor: ${_this.priceMinor}, currency: ${_this.currency}, discountMinor: ${_this.discountMinor}, taxMinor: ${_this.taxMinor}, shippingMinor: ${_this.shippingMinor}, store: ${_this.store}, paymentMethod: ${_this.paymentMethod}, orderNumber: ${_this.orderNumber}, returnDeadline: ${_this.returnDeadline}, warrantyExpires: ${_this.warrantyExpires}, returnStatus: ${_this.returnStatus}, refundMinor: ${_this.refundMinor})';
}


}

/// @nodoc
abstract mixin class $WardrobeItemPurchaseCopyWith<$Res>  {
  factory $WardrobeItemPurchaseCopyWith(WardrobeItemPurchase value, $Res Function(WardrobeItemPurchase) _then) = _$WardrobeItemPurchaseCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) DateTime? purchaseDate, int? priceMinor, String currency, int? discountMinor, int? taxMinor, int? shippingMinor, String? store, String? paymentMethod, String? orderNumber,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) DateTime? returnDeadline,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) DateTime? warrantyExpires, String returnStatus, int? refundMinor
});




}
/// @nodoc
class _$WardrobeItemPurchaseCopyWithImpl<$Res>
    implements $WardrobeItemPurchaseCopyWith<$Res> {
  _$WardrobeItemPurchaseCopyWithImpl(this._self, this._then);

  final WardrobeItemPurchase _self;
  final $Res Function(WardrobeItemPurchase) _then;

/// Create a copy of WardrobeItemPurchase
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? purchaseDate = freezed,Object? priceMinor = freezed,Object? currency = null,Object? discountMinor = freezed,Object? taxMinor = freezed,Object? shippingMinor = freezed,Object? store = freezed,Object? paymentMethod = freezed,Object? orderNumber = freezed,Object? returnDeadline = freezed,Object? warrantyExpires = freezed,Object? returnStatus = null,Object? refundMinor = freezed,}) {
  return _then(WardrobeItemPurchase(
purchaseDate: freezed == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,priceMinor: freezed == priceMinor ? _self.priceMinor : priceMinor // ignore: cast_nullable_to_non_nullable
as int?,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,discountMinor: freezed == discountMinor ? _self.discountMinor : discountMinor // ignore: cast_nullable_to_non_nullable
as int?,taxMinor: freezed == taxMinor ? _self.taxMinor : taxMinor // ignore: cast_nullable_to_non_nullable
as int?,shippingMinor: freezed == shippingMinor ? _self.shippingMinor : shippingMinor // ignore: cast_nullable_to_non_nullable
as int?,store: freezed == store ? _self.store : store // ignore: cast_nullable_to_non_nullable
as String?,paymentMethod: freezed == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String?,orderNumber: freezed == orderNumber ? _self.orderNumber : orderNumber // ignore: cast_nullable_to_non_nullable
as String?,returnDeadline: freezed == returnDeadline ? _self.returnDeadline : returnDeadline // ignore: cast_nullable_to_non_nullable
as DateTime?,warrantyExpires: freezed == warrantyExpires ? _self.warrantyExpires : warrantyExpires // ignore: cast_nullable_to_non_nullable
as DateTime?,returnStatus: null == returnStatus ? _self.returnStatus : returnStatus // ignore: cast_nullable_to_non_nullable
as String,refundMinor: freezed == refundMinor ? _self.refundMinor : refundMinor // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeItemPurchase].
extension WardrobeItemPurchasePatterns on WardrobeItemPurchase {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeItemPurchase value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeItemPurchase() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeItemPurchase value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeItemPurchase():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeItemPurchase value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeItemPurchase() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)  DateTime? purchaseDate,  int? priceMinor,  String currency,  int? discountMinor,  int? taxMinor,  int? shippingMinor,  String? store,  String? paymentMethod,  String? orderNumber, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)  DateTime? returnDeadline, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)  DateTime? warrantyExpires,  String returnStatus,  int? refundMinor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeItemPurchase() when $default != null:
return $default(_that.purchaseDate,_that.priceMinor,_that.currency,_that.discountMinor,_that.taxMinor,_that.shippingMinor,_that.store,_that.paymentMethod,_that.orderNumber,_that.returnDeadline,_that.warrantyExpires,_that.returnStatus,_that.refundMinor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)  DateTime? purchaseDate,  int? priceMinor,  String currency,  int? discountMinor,  int? taxMinor,  int? shippingMinor,  String? store,  String? paymentMethod,  String? orderNumber, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)  DateTime? returnDeadline, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)  DateTime? warrantyExpires,  String returnStatus,  int? refundMinor)  $default,) {final _that = this;
switch (_that) {
case _WardrobeItemPurchase():
return $default(_that.purchaseDate,_that.priceMinor,_that.currency,_that.discountMinor,_that.taxMinor,_that.shippingMinor,_that.store,_that.paymentMethod,_that.orderNumber,_that.returnDeadline,_that.warrantyExpires,_that.returnStatus,_that.refundMinor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)  DateTime? purchaseDate,  int? priceMinor,  String currency,  int? discountMinor,  int? taxMinor,  int? shippingMinor,  String? store,  String? paymentMethod,  String? orderNumber, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)  DateTime? returnDeadline, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)  DateTime? warrantyExpires,  String returnStatus,  int? refundMinor)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeItemPurchase() when $default != null:
return $default(_that.purchaseDate,_that.priceMinor,_that.currency,_that.discountMinor,_that.taxMinor,_that.shippingMinor,_that.store,_that.paymentMethod,_that.orderNumber,_that.returnDeadline,_that.warrantyExpires,_that.returnStatus,_that.refundMinor);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeItemPurchase implements WardrobeItemPurchase {
  const _WardrobeItemPurchase({@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) this.purchaseDate, this.priceMinor, required this.currency, this.discountMinor, this.taxMinor, this.shippingMinor, this.store, this.paymentMethod, this.orderNumber, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) this.returnDeadline, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) this.warrantyExpires, required this.returnStatus, this.refundMinor});
  factory _WardrobeItemPurchase.fromJson(Map<String, dynamic> json) => _$WardrobeItemPurchaseFromJson(json);

@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) final  DateTime? purchaseDate;
@override final  int? priceMinor;
@override final  String currency;
@override final  int? discountMinor;
@override final  int? taxMinor;
@override final  int? shippingMinor;
@override final  String? store;
@override final  String? paymentMethod;
@override final  String? orderNumber;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) final  DateTime? returnDeadline;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) final  DateTime? warrantyExpires;
@override final  String returnStatus;
@override final  int? refundMinor;

/// Create a copy of WardrobeItemPurchase
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeItemPurchaseCopyWith<_WardrobeItemPurchase> get copyWith => __$WardrobeItemPurchaseCopyWithImpl<_WardrobeItemPurchase>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeItemPurchaseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeItemPurchase&&(identical(other.purchaseDate, purchaseDate) || other.purchaseDate == purchaseDate)&&(identical(other.priceMinor, priceMinor) || other.priceMinor == priceMinor)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.discountMinor, discountMinor) || other.discountMinor == discountMinor)&&(identical(other.taxMinor, taxMinor) || other.taxMinor == taxMinor)&&(identical(other.shippingMinor, shippingMinor) || other.shippingMinor == shippingMinor)&&(identical(other.store, store) || other.store == store)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.orderNumber, orderNumber) || other.orderNumber == orderNumber)&&(identical(other.returnDeadline, returnDeadline) || other.returnDeadline == returnDeadline)&&(identical(other.warrantyExpires, warrantyExpires) || other.warrantyExpires == warrantyExpires)&&(identical(other.returnStatus, returnStatus) || other.returnStatus == returnStatus)&&(identical(other.refundMinor, refundMinor) || other.refundMinor == refundMinor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,purchaseDate,priceMinor,currency,discountMinor,taxMinor,shippingMinor,store,paymentMethod,orderNumber,returnDeadline,warrantyExpires,returnStatus,refundMinor);
}

@override
String toString() {
    return 'WardrobeItemPurchase(purchaseDate: $purchaseDate, priceMinor: $priceMinor, currency: $currency, discountMinor: $discountMinor, taxMinor: $taxMinor, shippingMinor: $shippingMinor, store: $store, paymentMethod: $paymentMethod, orderNumber: $orderNumber, returnDeadline: $returnDeadline, warrantyExpires: $warrantyExpires, returnStatus: $returnStatus, refundMinor: $refundMinor)';
}


}

/// @nodoc
abstract mixin class _$WardrobeItemPurchaseCopyWith<$Res> implements $WardrobeItemPurchaseCopyWith<$Res> {
  factory _$WardrobeItemPurchaseCopyWith(_WardrobeItemPurchase value, $Res Function(_WardrobeItemPurchase) _then) = __$WardrobeItemPurchaseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) DateTime? purchaseDate, int? priceMinor, String currency, int? discountMinor, int? taxMinor, int? shippingMinor, String? store, String? paymentMethod, String? orderNumber,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) DateTime? returnDeadline,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) DateTime? warrantyExpires, String returnStatus, int? refundMinor
});




}
/// @nodoc
class __$WardrobeItemPurchaseCopyWithImpl<$Res>
    implements _$WardrobeItemPurchaseCopyWith<$Res> {
  __$WardrobeItemPurchaseCopyWithImpl(this._self, this._then);

  final _WardrobeItemPurchase _self;
  final $Res Function(_WardrobeItemPurchase) _then;

/// Create a copy of WardrobeItemPurchase
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? purchaseDate = freezed,Object? priceMinor = freezed,Object? currency = null,Object? discountMinor = freezed,Object? taxMinor = freezed,Object? shippingMinor = freezed,Object? store = freezed,Object? paymentMethod = freezed,Object? orderNumber = freezed,Object? returnDeadline = freezed,Object? warrantyExpires = freezed,Object? returnStatus = null,Object? refundMinor = freezed,}) {
  return _then(_WardrobeItemPurchase(
purchaseDate: freezed == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,priceMinor: freezed == priceMinor ? _self.priceMinor : priceMinor // ignore: cast_nullable_to_non_nullable
as int?,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,discountMinor: freezed == discountMinor ? _self.discountMinor : discountMinor // ignore: cast_nullable_to_non_nullable
as int?,taxMinor: freezed == taxMinor ? _self.taxMinor : taxMinor // ignore: cast_nullable_to_non_nullable
as int?,shippingMinor: freezed == shippingMinor ? _self.shippingMinor : shippingMinor // ignore: cast_nullable_to_non_nullable
as int?,store: freezed == store ? _self.store : store // ignore: cast_nullable_to_non_nullable
as String?,paymentMethod: freezed == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String?,orderNumber: freezed == orderNumber ? _self.orderNumber : orderNumber // ignore: cast_nullable_to_non_nullable
as String?,returnDeadline: freezed == returnDeadline ? _self.returnDeadline : returnDeadline // ignore: cast_nullable_to_non_nullable
as DateTime?,warrantyExpires: freezed == warrantyExpires ? _self.warrantyExpires : warrantyExpires // ignore: cast_nullable_to_non_nullable
as DateTime?,returnStatus: null == returnStatus ? _self.returnStatus : returnStatus // ignore: cast_nullable_to_non_nullable
as String,refundMinor: freezed == refundMinor ? _self.refundMinor : refundMinor // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$WardrobeItemPurchaseInput {

@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) DateTime? get purchaseDate; int? get priceMinor; String? get currency; int? get discountMinor; int? get taxMinor; int? get shippingMinor; String? get store; String? get paymentMethod; String? get orderNumber;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) DateTime? get returnDeadline;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) DateTime? get warrantyExpires; String? get returnStatus; int? get refundMinor;
/// Create a copy of WardrobeItemPurchaseInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeItemPurchaseInputCopyWith<WardrobeItemPurchaseInput> get copyWith => _$WardrobeItemPurchaseInputCopyWithImpl<WardrobeItemPurchaseInput>(this as WardrobeItemPurchaseInput, _$identity);

  /// Serializes this WardrobeItemPurchaseInput to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeItemPurchaseInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeItemPurchaseInput&&(identical(other.purchaseDate, _this.purchaseDate) || other.purchaseDate == _this.purchaseDate)&&(identical(other.priceMinor, _this.priceMinor) || other.priceMinor == _this.priceMinor)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.discountMinor, _this.discountMinor) || other.discountMinor == _this.discountMinor)&&(identical(other.taxMinor, _this.taxMinor) || other.taxMinor == _this.taxMinor)&&(identical(other.shippingMinor, _this.shippingMinor) || other.shippingMinor == _this.shippingMinor)&&(identical(other.store, _this.store) || other.store == _this.store)&&(identical(other.paymentMethod, _this.paymentMethod) || other.paymentMethod == _this.paymentMethod)&&(identical(other.orderNumber, _this.orderNumber) || other.orderNumber == _this.orderNumber)&&(identical(other.returnDeadline, _this.returnDeadline) || other.returnDeadline == _this.returnDeadline)&&(identical(other.warrantyExpires, _this.warrantyExpires) || other.warrantyExpires == _this.warrantyExpires)&&(identical(other.returnStatus, _this.returnStatus) || other.returnStatus == _this.returnStatus)&&(identical(other.refundMinor, _this.refundMinor) || other.refundMinor == _this.refundMinor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeItemPurchaseInput;
  return Object.hash(runtimeType,_this.purchaseDate,_this.priceMinor,_this.currency,_this.discountMinor,_this.taxMinor,_this.shippingMinor,_this.store,_this.paymentMethod,_this.orderNumber,_this.returnDeadline,_this.warrantyExpires,_this.returnStatus,_this.refundMinor);
}

@override
String toString() {
  final _this = this as WardrobeItemPurchaseInput;
  return 'WardrobeItemPurchaseInput(purchaseDate: ${_this.purchaseDate}, priceMinor: ${_this.priceMinor}, currency: ${_this.currency}, discountMinor: ${_this.discountMinor}, taxMinor: ${_this.taxMinor}, shippingMinor: ${_this.shippingMinor}, store: ${_this.store}, paymentMethod: ${_this.paymentMethod}, orderNumber: ${_this.orderNumber}, returnDeadline: ${_this.returnDeadline}, warrantyExpires: ${_this.warrantyExpires}, returnStatus: ${_this.returnStatus}, refundMinor: ${_this.refundMinor})';
}


}

/// @nodoc
abstract mixin class $WardrobeItemPurchaseInputCopyWith<$Res>  {
  factory $WardrobeItemPurchaseInputCopyWith(WardrobeItemPurchaseInput value, $Res Function(WardrobeItemPurchaseInput) _then) = _$WardrobeItemPurchaseInputCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) DateTime? purchaseDate, int? priceMinor, String? currency, int? discountMinor, int? taxMinor, int? shippingMinor, String? store, String? paymentMethod, String? orderNumber,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) DateTime? returnDeadline,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) DateTime? warrantyExpires, String? returnStatus, int? refundMinor
});




}
/// @nodoc
class _$WardrobeItemPurchaseInputCopyWithImpl<$Res>
    implements $WardrobeItemPurchaseInputCopyWith<$Res> {
  _$WardrobeItemPurchaseInputCopyWithImpl(this._self, this._then);

  final WardrobeItemPurchaseInput _self;
  final $Res Function(WardrobeItemPurchaseInput) _then;

/// Create a copy of WardrobeItemPurchaseInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? purchaseDate = freezed,Object? priceMinor = freezed,Object? currency = freezed,Object? discountMinor = freezed,Object? taxMinor = freezed,Object? shippingMinor = freezed,Object? store = freezed,Object? paymentMethod = freezed,Object? orderNumber = freezed,Object? returnDeadline = freezed,Object? warrantyExpires = freezed,Object? returnStatus = freezed,Object? refundMinor = freezed,}) {
  return _then(WardrobeItemPurchaseInput(
purchaseDate: freezed == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,priceMinor: freezed == priceMinor ? _self.priceMinor : priceMinor // ignore: cast_nullable_to_non_nullable
as int?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,discountMinor: freezed == discountMinor ? _self.discountMinor : discountMinor // ignore: cast_nullable_to_non_nullable
as int?,taxMinor: freezed == taxMinor ? _self.taxMinor : taxMinor // ignore: cast_nullable_to_non_nullable
as int?,shippingMinor: freezed == shippingMinor ? _self.shippingMinor : shippingMinor // ignore: cast_nullable_to_non_nullable
as int?,store: freezed == store ? _self.store : store // ignore: cast_nullable_to_non_nullable
as String?,paymentMethod: freezed == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String?,orderNumber: freezed == orderNumber ? _self.orderNumber : orderNumber // ignore: cast_nullable_to_non_nullable
as String?,returnDeadline: freezed == returnDeadline ? _self.returnDeadline : returnDeadline // ignore: cast_nullable_to_non_nullable
as DateTime?,warrantyExpires: freezed == warrantyExpires ? _self.warrantyExpires : warrantyExpires // ignore: cast_nullable_to_non_nullable
as DateTime?,returnStatus: freezed == returnStatus ? _self.returnStatus : returnStatus // ignore: cast_nullable_to_non_nullable
as String?,refundMinor: freezed == refundMinor ? _self.refundMinor : refundMinor // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeItemPurchaseInput].
extension WardrobeItemPurchaseInputPatterns on WardrobeItemPurchaseInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeItemPurchaseInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeItemPurchaseInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeItemPurchaseInput value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeItemPurchaseInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeItemPurchaseInput value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeItemPurchaseInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)  DateTime? purchaseDate,  int? priceMinor,  String? currency,  int? discountMinor,  int? taxMinor,  int? shippingMinor,  String? store,  String? paymentMethod,  String? orderNumber, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)  DateTime? returnDeadline, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)  DateTime? warrantyExpires,  String? returnStatus,  int? refundMinor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeItemPurchaseInput() when $default != null:
return $default(_that.purchaseDate,_that.priceMinor,_that.currency,_that.discountMinor,_that.taxMinor,_that.shippingMinor,_that.store,_that.paymentMethod,_that.orderNumber,_that.returnDeadline,_that.warrantyExpires,_that.returnStatus,_that.refundMinor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)  DateTime? purchaseDate,  int? priceMinor,  String? currency,  int? discountMinor,  int? taxMinor,  int? shippingMinor,  String? store,  String? paymentMethod,  String? orderNumber, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)  DateTime? returnDeadline, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)  DateTime? warrantyExpires,  String? returnStatus,  int? refundMinor)  $default,) {final _that = this;
switch (_that) {
case _WardrobeItemPurchaseInput():
return $default(_that.purchaseDate,_that.priceMinor,_that.currency,_that.discountMinor,_that.taxMinor,_that.shippingMinor,_that.store,_that.paymentMethod,_that.orderNumber,_that.returnDeadline,_that.warrantyExpires,_that.returnStatus,_that.refundMinor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)  DateTime? purchaseDate,  int? priceMinor,  String? currency,  int? discountMinor,  int? taxMinor,  int? shippingMinor,  String? store,  String? paymentMethod,  String? orderNumber, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)  DateTime? returnDeadline, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)  DateTime? warrantyExpires,  String? returnStatus,  int? refundMinor)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeItemPurchaseInput() when $default != null:
return $default(_that.purchaseDate,_that.priceMinor,_that.currency,_that.discountMinor,_that.taxMinor,_that.shippingMinor,_that.store,_that.paymentMethod,_that.orderNumber,_that.returnDeadline,_that.warrantyExpires,_that.returnStatus,_that.refundMinor);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeItemPurchaseInput implements WardrobeItemPurchaseInput {
  const _WardrobeItemPurchaseInput({@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) this.purchaseDate, this.priceMinor, this.currency, this.discountMinor, this.taxMinor, this.shippingMinor, this.store, this.paymentMethod, this.orderNumber, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) this.returnDeadline, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) this.warrantyExpires, this.returnStatus, this.refundMinor});
  factory _WardrobeItemPurchaseInput.fromJson(Map<String, dynamic> json) => _$WardrobeItemPurchaseInputFromJson(json);

@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) final  DateTime? purchaseDate;
@override final  int? priceMinor;
@override final  String? currency;
@override final  int? discountMinor;
@override final  int? taxMinor;
@override final  int? shippingMinor;
@override final  String? store;
@override final  String? paymentMethod;
@override final  String? orderNumber;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) final  DateTime? returnDeadline;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) final  DateTime? warrantyExpires;
@override final  String? returnStatus;
@override final  int? refundMinor;

/// Create a copy of WardrobeItemPurchaseInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeItemPurchaseInputCopyWith<_WardrobeItemPurchaseInput> get copyWith => __$WardrobeItemPurchaseInputCopyWithImpl<_WardrobeItemPurchaseInput>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeItemPurchaseInputToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeItemPurchaseInput&&(identical(other.purchaseDate, purchaseDate) || other.purchaseDate == purchaseDate)&&(identical(other.priceMinor, priceMinor) || other.priceMinor == priceMinor)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.discountMinor, discountMinor) || other.discountMinor == discountMinor)&&(identical(other.taxMinor, taxMinor) || other.taxMinor == taxMinor)&&(identical(other.shippingMinor, shippingMinor) || other.shippingMinor == shippingMinor)&&(identical(other.store, store) || other.store == store)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.orderNumber, orderNumber) || other.orderNumber == orderNumber)&&(identical(other.returnDeadline, returnDeadline) || other.returnDeadline == returnDeadline)&&(identical(other.warrantyExpires, warrantyExpires) || other.warrantyExpires == warrantyExpires)&&(identical(other.returnStatus, returnStatus) || other.returnStatus == returnStatus)&&(identical(other.refundMinor, refundMinor) || other.refundMinor == refundMinor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,purchaseDate,priceMinor,currency,discountMinor,taxMinor,shippingMinor,store,paymentMethod,orderNumber,returnDeadline,warrantyExpires,returnStatus,refundMinor);
}

@override
String toString() {
    return 'WardrobeItemPurchaseInput(purchaseDate: $purchaseDate, priceMinor: $priceMinor, currency: $currency, discountMinor: $discountMinor, taxMinor: $taxMinor, shippingMinor: $shippingMinor, store: $store, paymentMethod: $paymentMethod, orderNumber: $orderNumber, returnDeadline: $returnDeadline, warrantyExpires: $warrantyExpires, returnStatus: $returnStatus, refundMinor: $refundMinor)';
}


}

/// @nodoc
abstract mixin class _$WardrobeItemPurchaseInputCopyWith<$Res> implements $WardrobeItemPurchaseInputCopyWith<$Res> {
  factory _$WardrobeItemPurchaseInputCopyWith(_WardrobeItemPurchaseInput value, $Res Function(_WardrobeItemPurchaseInput) _then) = __$WardrobeItemPurchaseInputCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) DateTime? purchaseDate, int? priceMinor, String? currency, int? discountMinor, int? taxMinor, int? shippingMinor, String? store, String? paymentMethod, String? orderNumber,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) DateTime? returnDeadline,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson) DateTime? warrantyExpires, String? returnStatus, int? refundMinor
});




}
/// @nodoc
class __$WardrobeItemPurchaseInputCopyWithImpl<$Res>
    implements _$WardrobeItemPurchaseInputCopyWith<$Res> {
  __$WardrobeItemPurchaseInputCopyWithImpl(this._self, this._then);

  final _WardrobeItemPurchaseInput _self;
  final $Res Function(_WardrobeItemPurchaseInput) _then;

/// Create a copy of WardrobeItemPurchaseInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? purchaseDate = freezed,Object? priceMinor = freezed,Object? currency = freezed,Object? discountMinor = freezed,Object? taxMinor = freezed,Object? shippingMinor = freezed,Object? store = freezed,Object? paymentMethod = freezed,Object? orderNumber = freezed,Object? returnDeadline = freezed,Object? warrantyExpires = freezed,Object? returnStatus = freezed,Object? refundMinor = freezed,}) {
  return _then(_WardrobeItemPurchaseInput(
purchaseDate: freezed == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,priceMinor: freezed == priceMinor ? _self.priceMinor : priceMinor // ignore: cast_nullable_to_non_nullable
as int?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,discountMinor: freezed == discountMinor ? _self.discountMinor : discountMinor // ignore: cast_nullable_to_non_nullable
as int?,taxMinor: freezed == taxMinor ? _self.taxMinor : taxMinor // ignore: cast_nullable_to_non_nullable
as int?,shippingMinor: freezed == shippingMinor ? _self.shippingMinor : shippingMinor // ignore: cast_nullable_to_non_nullable
as int?,store: freezed == store ? _self.store : store // ignore: cast_nullable_to_non_nullable
as String?,paymentMethod: freezed == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String?,orderNumber: freezed == orderNumber ? _self.orderNumber : orderNumber // ignore: cast_nullable_to_non_nullable
as String?,returnDeadline: freezed == returnDeadline ? _self.returnDeadline : returnDeadline // ignore: cast_nullable_to_non_nullable
as DateTime?,warrantyExpires: freezed == warrantyExpires ? _self.warrantyExpires : warrantyExpires // ignore: cast_nullable_to_non_nullable
as DateTime?,returnStatus: freezed == returnStatus ? _self.returnStatus : returnStatus // ignore: cast_nullable_to_non_nullable
as String?,refundMinor: freezed == refundMinor ? _self.refundMinor : refundMinor // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$WardrobeItem {

 String get id; String get groupId; String get name; String? get description;/// Read-only host item manufacturer (written by import apply, WR57).
 String? get brand; WardrobeItemAttributes get attributes; Map<String, dynamic> get longTail; WardrobeItemPurchase? get purchase;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get updatedAt;/// Row version for optimistic concurrency (`If-Match`). Null from a
/// backend that predates versions.
 int? get version;
/// Create a copy of WardrobeItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeItemCopyWith<WardrobeItem> get copyWith => _$WardrobeItemCopyWithImpl<WardrobeItem>(this as WardrobeItem, _$identity);

  /// Serializes this WardrobeItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.brand, _this.brand) || other.brand == _this.brand)&&(identical(other.attributes, _this.attributes) || other.attributes == _this.attributes)&&const DeepCollectionEquality().equals(other.longTail, _this.longTail)&&(identical(other.purchase, _this.purchase) || other.purchase == _this.purchase)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.version, _this.version) || other.version == _this.version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeItem;
  return Object.hash(runtimeType,_this.id,_this.groupId,_this.name,_this.description,_this.brand,_this.attributes,const DeepCollectionEquality().hash(_this.longTail),_this.purchase,_this.createdAt,_this.updatedAt,_this.version);
}

@override
String toString() {
  final _this = this as WardrobeItem;
  return 'WardrobeItem(id: ${_this.id}, groupId: ${_this.groupId}, name: ${_this.name}, description: ${_this.description}, brand: ${_this.brand}, attributes: ${_this.attributes}, longTail: ${_this.longTail}, purchase: ${_this.purchase}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, version: ${_this.version})';
}


}

/// @nodoc
abstract mixin class $WardrobeItemCopyWith<$Res>  {
  factory $WardrobeItemCopyWith(WardrobeItem value, $Res Function(WardrobeItem) _then) = _$WardrobeItemCopyWithImpl;
@useResult
$Res call({
 String id, String groupId, String name, String? description, String? brand, WardrobeItemAttributes attributes, Map<String, dynamic> longTail, WardrobeItemPurchase? purchase,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? updatedAt, int? version
});


$WardrobeItemAttributesCopyWith<$Res> get attributes;$WardrobeItemPurchaseCopyWith<$Res>? get purchase;

}
/// @nodoc
class _$WardrobeItemCopyWithImpl<$Res>
    implements $WardrobeItemCopyWith<$Res> {
  _$WardrobeItemCopyWithImpl(this._self, this._then);

  final WardrobeItem _self;
  final $Res Function(WardrobeItem) _then;

/// Create a copy of WardrobeItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? groupId = null,Object? name = null,Object? description = freezed,Object? brand = freezed,Object? attributes = null,Object? longTail = null,Object? purchase = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? version = freezed,}) {
  return _then(WardrobeItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String?,attributes: null == attributes ? _self.attributes : attributes // ignore: cast_nullable_to_non_nullable
as WardrobeItemAttributes,longTail: null == longTail ? _self.longTail : longTail // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,purchase: freezed == purchase ? _self.purchase : purchase // ignore: cast_nullable_to_non_nullable
as WardrobeItemPurchase?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of WardrobeItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeItemAttributesCopyWith<$Res> get attributes {
  
  return $WardrobeItemAttributesCopyWith<$Res>(_self.attributes, (value) {
    return _then(_self.copyWith(attributes: value));
  });
}/// Create a copy of WardrobeItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeItemPurchaseCopyWith<$Res>? get purchase {
    if (_self.purchase == null) {
    return null;
  }

  return $WardrobeItemPurchaseCopyWith<$Res>(_self.purchase!, (value) {
    return _then(_self.copyWith(purchase: value));
  });
}
}


/// Adds pattern-matching-related methods to [WardrobeItem].
extension WardrobeItemPatterns on WardrobeItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeItem value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeItem value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String groupId,  String name,  String? description,  String? brand,  WardrobeItemAttributes attributes,  Map<String, dynamic> longTail,  WardrobeItemPurchase? purchase, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? updatedAt,  int? version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeItem() when $default != null:
return $default(_that.id,_that.groupId,_that.name,_that.description,_that.brand,_that.attributes,_that.longTail,_that.purchase,_that.createdAt,_that.updatedAt,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String groupId,  String name,  String? description,  String? brand,  WardrobeItemAttributes attributes,  Map<String, dynamic> longTail,  WardrobeItemPurchase? purchase, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? updatedAt,  int? version)  $default,) {final _that = this;
switch (_that) {
case _WardrobeItem():
return $default(_that.id,_that.groupId,_that.name,_that.description,_that.brand,_that.attributes,_that.longTail,_that.purchase,_that.createdAt,_that.updatedAt,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String groupId,  String name,  String? description,  String? brand,  WardrobeItemAttributes attributes,  Map<String, dynamic> longTail,  WardrobeItemPurchase? purchase, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? updatedAt,  int? version)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeItem() when $default != null:
return $default(_that.id,_that.groupId,_that.name,_that.description,_that.brand,_that.attributes,_that.longTail,_that.purchase,_that.createdAt,_that.updatedAt,_that.version);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeItem implements WardrobeItem {
  const _WardrobeItem({required this.id, required this.groupId, required this.name, this.description, this.brand, required this.attributes,  Map<String, dynamic> longTail = const <String, dynamic>{}, this.purchase, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.updatedAt, this.version}): _longTail = longTail;
  factory _WardrobeItem.fromJson(Map<String, dynamic> json) => _$WardrobeItemFromJson(json);

@override final  String id;
@override final  String groupId;
@override final  String name;
@override final  String? description;
/// Read-only host item manufacturer (written by import apply, WR57).
@override final  String? brand;
@override final  WardrobeItemAttributes attributes;
 final  Map<String, dynamic> _longTail;
@override@JsonKey() Map<String, dynamic> get longTail {
  if (_longTail is EqualUnmodifiableMapView) return _longTail;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_longTail);
}

@override final  WardrobeItemPurchase? purchase;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? updatedAt;
/// Row version for optimistic concurrency (`If-Match`). Null from a
/// backend that predates versions.
@override final  int? version;

/// Create a copy of WardrobeItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeItemCopyWith<_WardrobeItem> get copyWith => __$WardrobeItemCopyWithImpl<_WardrobeItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeItem&&(identical(other.id, id) || other.id == id)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.attributes, attributes) || other.attributes == attributes)&&const DeepCollectionEquality().equals(other.longTail, _longTail)&&(identical(other.purchase, purchase) || other.purchase == purchase)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,groupId,name,description,brand,attributes,const DeepCollectionEquality().hash(_longTail),purchase,createdAt,updatedAt,version);
}

@override
String toString() {
    return 'WardrobeItem(id: $id, groupId: $groupId, name: $name, description: $description, brand: $brand, attributes: $attributes, longTail: $longTail, purchase: $purchase, createdAt: $createdAt, updatedAt: $updatedAt, version: $version)';
}


}

/// @nodoc
abstract mixin class _$WardrobeItemCopyWith<$Res> implements $WardrobeItemCopyWith<$Res> {
  factory _$WardrobeItemCopyWith(_WardrobeItem value, $Res Function(_WardrobeItem) _then) = __$WardrobeItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String groupId, String name, String? description, String? brand, WardrobeItemAttributes attributes, Map<String, dynamic> longTail, WardrobeItemPurchase? purchase,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? updatedAt, int? version
});


@override $WardrobeItemAttributesCopyWith<$Res> get attributes;@override $WardrobeItemPurchaseCopyWith<$Res>? get purchase;

}
/// @nodoc
class __$WardrobeItemCopyWithImpl<$Res>
    implements _$WardrobeItemCopyWith<$Res> {
  __$WardrobeItemCopyWithImpl(this._self, this._then);

  final _WardrobeItem _self;
  final $Res Function(_WardrobeItem) _then;

/// Create a copy of WardrobeItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? groupId = null,Object? name = null,Object? description = freezed,Object? brand = freezed,Object? attributes = null,Object? longTail = null,Object? purchase = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? version = freezed,}) {
  return _then(_WardrobeItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String?,attributes: null == attributes ? _self.attributes : attributes // ignore: cast_nullable_to_non_nullable
as WardrobeItemAttributes,longTail: null == longTail ? _self._longTail : longTail // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,purchase: freezed == purchase ? _self.purchase : purchase // ignore: cast_nullable_to_non_nullable
as WardrobeItemPurchase?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of WardrobeItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeItemAttributesCopyWith<$Res> get attributes {
  
  return $WardrobeItemAttributesCopyWith<$Res>(_self.attributes, (value) {
    return _then(_self.copyWith(attributes: value));
  });
}/// Create a copy of WardrobeItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeItemPurchaseCopyWith<$Res>? get purchase {
    if (_self.purchase == null) {
    return null;
  }

  return $WardrobeItemPurchaseCopyWith<$Res>(_self.purchase!, (value) {
    return _then(_self.copyWith(purchase: value));
  });
}
}


/// @nodoc
mixin _$WardrobeItemWriteRequest {

 String get name; String? get description; String get wardrobeType; WardrobeItemAttributesInput? get attributes; Map<String, dynamic>? get longTail;/// PUT: a sent `purchase` fully replaces the stored one (null amounts and
/// dates clear them); omitted leaves it unchanged.
 WardrobeItemPurchaseInput? get purchase;/// PUT only: `true` deletes the purchase record (WR15).
@JsonKey(includeIfNull: false) bool? get clearPurchase;
/// Create a copy of WardrobeItemWriteRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeItemWriteRequestCopyWith<WardrobeItemWriteRequest> get copyWith => _$WardrobeItemWriteRequestCopyWithImpl<WardrobeItemWriteRequest>(this as WardrobeItemWriteRequest, _$identity);

  /// Serializes this WardrobeItemWriteRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeItemWriteRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeItemWriteRequest&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.wardrobeType, _this.wardrobeType) || other.wardrobeType == _this.wardrobeType)&&(identical(other.attributes, _this.attributes) || other.attributes == _this.attributes)&&const DeepCollectionEquality().equals(other.longTail, _this.longTail)&&(identical(other.purchase, _this.purchase) || other.purchase == _this.purchase)&&(identical(other.clearPurchase, _this.clearPurchase) || other.clearPurchase == _this.clearPurchase));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeItemWriteRequest;
  return Object.hash(runtimeType,_this.name,_this.description,_this.wardrobeType,_this.attributes,const DeepCollectionEquality().hash(_this.longTail),_this.purchase,_this.clearPurchase);
}

@override
String toString() {
  final _this = this as WardrobeItemWriteRequest;
  return 'WardrobeItemWriteRequest(name: ${_this.name}, description: ${_this.description}, wardrobeType: ${_this.wardrobeType}, attributes: ${_this.attributes}, longTail: ${_this.longTail}, purchase: ${_this.purchase}, clearPurchase: ${_this.clearPurchase})';
}


}

/// @nodoc
abstract mixin class $WardrobeItemWriteRequestCopyWith<$Res>  {
  factory $WardrobeItemWriteRequestCopyWith(WardrobeItemWriteRequest value, $Res Function(WardrobeItemWriteRequest) _then) = _$WardrobeItemWriteRequestCopyWithImpl;
@useResult
$Res call({
 String name, String? description, String wardrobeType, WardrobeItemAttributesInput? attributes, Map<String, dynamic>? longTail, WardrobeItemPurchaseInput? purchase,@JsonKey(includeIfNull: false) bool? clearPurchase
});


$WardrobeItemAttributesInputCopyWith<$Res>? get attributes;$WardrobeItemPurchaseInputCopyWith<$Res>? get purchase;

}
/// @nodoc
class _$WardrobeItemWriteRequestCopyWithImpl<$Res>
    implements $WardrobeItemWriteRequestCopyWith<$Res> {
  _$WardrobeItemWriteRequestCopyWithImpl(this._self, this._then);

  final WardrobeItemWriteRequest _self;
  final $Res Function(WardrobeItemWriteRequest) _then;

/// Create a copy of WardrobeItemWriteRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = freezed,Object? wardrobeType = null,Object? attributes = freezed,Object? longTail = freezed,Object? purchase = freezed,Object? clearPurchase = freezed,}) {
  return _then(WardrobeItemWriteRequest(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,wardrobeType: null == wardrobeType ? _self.wardrobeType : wardrobeType // ignore: cast_nullable_to_non_nullable
as String,attributes: freezed == attributes ? _self.attributes : attributes // ignore: cast_nullable_to_non_nullable
as WardrobeItemAttributesInput?,longTail: freezed == longTail ? _self.longTail : longTail // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,purchase: freezed == purchase ? _self.purchase : purchase // ignore: cast_nullable_to_non_nullable
as WardrobeItemPurchaseInput?,clearPurchase: freezed == clearPurchase ? _self.clearPurchase : clearPurchase // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}
/// Create a copy of WardrobeItemWriteRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeItemAttributesInputCopyWith<$Res>? get attributes {
    if (_self.attributes == null) {
    return null;
  }

  return $WardrobeItemAttributesInputCopyWith<$Res>(_self.attributes!, (value) {
    return _then(_self.copyWith(attributes: value));
  });
}/// Create a copy of WardrobeItemWriteRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeItemPurchaseInputCopyWith<$Res>? get purchase {
    if (_self.purchase == null) {
    return null;
  }

  return $WardrobeItemPurchaseInputCopyWith<$Res>(_self.purchase!, (value) {
    return _then(_self.copyWith(purchase: value));
  });
}
}


/// Adds pattern-matching-related methods to [WardrobeItemWriteRequest].
extension WardrobeItemWriteRequestPatterns on WardrobeItemWriteRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeItemWriteRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeItemWriteRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeItemWriteRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeItemWriteRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeItemWriteRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeItemWriteRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String? description,  String wardrobeType,  WardrobeItemAttributesInput? attributes,  Map<String, dynamic>? longTail,  WardrobeItemPurchaseInput? purchase, @JsonKey(includeIfNull: false)  bool? clearPurchase)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeItemWriteRequest() when $default != null:
return $default(_that.name,_that.description,_that.wardrobeType,_that.attributes,_that.longTail,_that.purchase,_that.clearPurchase);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String? description,  String wardrobeType,  WardrobeItemAttributesInput? attributes,  Map<String, dynamic>? longTail,  WardrobeItemPurchaseInput? purchase, @JsonKey(includeIfNull: false)  bool? clearPurchase)  $default,) {final _that = this;
switch (_that) {
case _WardrobeItemWriteRequest():
return $default(_that.name,_that.description,_that.wardrobeType,_that.attributes,_that.longTail,_that.purchase,_that.clearPurchase);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String? description,  String wardrobeType,  WardrobeItemAttributesInput? attributes,  Map<String, dynamic>? longTail,  WardrobeItemPurchaseInput? purchase, @JsonKey(includeIfNull: false)  bool? clearPurchase)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeItemWriteRequest() when $default != null:
return $default(_that.name,_that.description,_that.wardrobeType,_that.attributes,_that.longTail,_that.purchase,_that.clearPurchase);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeItemWriteRequest implements WardrobeItemWriteRequest {
  const _WardrobeItemWriteRequest({required this.name, this.description, required this.wardrobeType, this.attributes,  Map<String, dynamic>? longTail, this.purchase, @JsonKey(includeIfNull: false) this.clearPurchase}): _longTail = longTail;
  factory _WardrobeItemWriteRequest.fromJson(Map<String, dynamic> json) => _$WardrobeItemWriteRequestFromJson(json);

@override final  String name;
@override final  String? description;
@override final  String wardrobeType;
@override final  WardrobeItemAttributesInput? attributes;
 final  Map<String, dynamic>? _longTail;
@override Map<String, dynamic>? get longTail {
  final value = _longTail;
  if (value == null) return null;
  if (_longTail is EqualUnmodifiableMapView) return _longTail;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

/// PUT: a sent `purchase` fully replaces the stored one (null amounts and
/// dates clear them); omitted leaves it unchanged.
@override final  WardrobeItemPurchaseInput? purchase;
/// PUT only: `true` deletes the purchase record (WR15).
@override@JsonKey(includeIfNull: false) final  bool? clearPurchase;

/// Create a copy of WardrobeItemWriteRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeItemWriteRequestCopyWith<_WardrobeItemWriteRequest> get copyWith => __$WardrobeItemWriteRequestCopyWithImpl<_WardrobeItemWriteRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeItemWriteRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeItemWriteRequest&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.wardrobeType, wardrobeType) || other.wardrobeType == wardrobeType)&&(identical(other.attributes, attributes) || other.attributes == attributes)&&const DeepCollectionEquality().equals(other.longTail, _longTail)&&(identical(other.purchase, purchase) || other.purchase == purchase)&&(identical(other.clearPurchase, clearPurchase) || other.clearPurchase == clearPurchase));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,description,wardrobeType,attributes,const DeepCollectionEquality().hash(_longTail),purchase,clearPurchase);
}

@override
String toString() {
    return 'WardrobeItemWriteRequest(name: $name, description: $description, wardrobeType: $wardrobeType, attributes: $attributes, longTail: $longTail, purchase: $purchase, clearPurchase: $clearPurchase)';
}


}

/// @nodoc
abstract mixin class _$WardrobeItemWriteRequestCopyWith<$Res> implements $WardrobeItemWriteRequestCopyWith<$Res> {
  factory _$WardrobeItemWriteRequestCopyWith(_WardrobeItemWriteRequest value, $Res Function(_WardrobeItemWriteRequest) _then) = __$WardrobeItemWriteRequestCopyWithImpl;
@override @useResult
$Res call({
 String name, String? description, String wardrobeType, WardrobeItemAttributesInput? attributes, Map<String, dynamic>? longTail, WardrobeItemPurchaseInput? purchase,@JsonKey(includeIfNull: false) bool? clearPurchase
});


@override $WardrobeItemAttributesInputCopyWith<$Res>? get attributes;@override $WardrobeItemPurchaseInputCopyWith<$Res>? get purchase;

}
/// @nodoc
class __$WardrobeItemWriteRequestCopyWithImpl<$Res>
    implements _$WardrobeItemWriteRequestCopyWith<$Res> {
  __$WardrobeItemWriteRequestCopyWithImpl(this._self, this._then);

  final _WardrobeItemWriteRequest _self;
  final $Res Function(_WardrobeItemWriteRequest) _then;

/// Create a copy of WardrobeItemWriteRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = freezed,Object? wardrobeType = null,Object? attributes = freezed,Object? longTail = freezed,Object? purchase = freezed,Object? clearPurchase = freezed,}) {
  return _then(_WardrobeItemWriteRequest(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,wardrobeType: null == wardrobeType ? _self.wardrobeType : wardrobeType // ignore: cast_nullable_to_non_nullable
as String,attributes: freezed == attributes ? _self.attributes : attributes // ignore: cast_nullable_to_non_nullable
as WardrobeItemAttributesInput?,longTail: freezed == longTail ? _self._longTail : longTail // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,purchase: freezed == purchase ? _self.purchase : purchase // ignore: cast_nullable_to_non_nullable
as WardrobeItemPurchaseInput?,clearPurchase: freezed == clearPurchase ? _self.clearPurchase : clearPurchase // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

/// Create a copy of WardrobeItemWriteRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeItemAttributesInputCopyWith<$Res>? get attributes {
    if (_self.attributes == null) {
    return null;
  }

  return $WardrobeItemAttributesInputCopyWith<$Res>(_self.attributes!, (value) {
    return _then(_self.copyWith(attributes: value));
  });
}/// Create a copy of WardrobeItemWriteRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeItemPurchaseInputCopyWith<$Res>? get purchase {
    if (_self.purchase == null) {
    return null;
  }

  return $WardrobeItemPurchaseInputCopyWith<$Res>(_self.purchase!, (value) {
    return _then(_self.copyWith(purchase: value));
  });
}
}


/// @nodoc
mixin _$WardrobePhoto {

 String get id; String get attachmentId; String get photoType; bool get aiShareable; bool get private; bool get exportable; bool get isCover; int get sortOrder; bool get hasCutout; bool get cutoutDiscarded;
/// Create a copy of WardrobePhoto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobePhotoCopyWith<WardrobePhoto> get copyWith => _$WardrobePhotoCopyWithImpl<WardrobePhoto>(this as WardrobePhoto, _$identity);

  /// Serializes this WardrobePhoto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobePhoto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobePhoto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.attachmentId, _this.attachmentId) || other.attachmentId == _this.attachmentId)&&(identical(other.photoType, _this.photoType) || other.photoType == _this.photoType)&&(identical(other.aiShareable, _this.aiShareable) || other.aiShareable == _this.aiShareable)&&(identical(other.private, _this.private) || other.private == _this.private)&&(identical(other.exportable, _this.exportable) || other.exportable == _this.exportable)&&(identical(other.isCover, _this.isCover) || other.isCover == _this.isCover)&&(identical(other.sortOrder, _this.sortOrder) || other.sortOrder == _this.sortOrder)&&(identical(other.hasCutout, _this.hasCutout) || other.hasCutout == _this.hasCutout)&&(identical(other.cutoutDiscarded, _this.cutoutDiscarded) || other.cutoutDiscarded == _this.cutoutDiscarded));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobePhoto;
  return Object.hash(runtimeType,_this.id,_this.attachmentId,_this.photoType,_this.aiShareable,_this.private,_this.exportable,_this.isCover,_this.sortOrder,_this.hasCutout,_this.cutoutDiscarded);
}

@override
String toString() {
  final _this = this as WardrobePhoto;
  return 'WardrobePhoto(id: ${_this.id}, attachmentId: ${_this.attachmentId}, photoType: ${_this.photoType}, aiShareable: ${_this.aiShareable}, private: ${_this.private}, exportable: ${_this.exportable}, isCover: ${_this.isCover}, sortOrder: ${_this.sortOrder}, hasCutout: ${_this.hasCutout}, cutoutDiscarded: ${_this.cutoutDiscarded})';
}


}

/// @nodoc
abstract mixin class $WardrobePhotoCopyWith<$Res>  {
  factory $WardrobePhotoCopyWith(WardrobePhoto value, $Res Function(WardrobePhoto) _then) = _$WardrobePhotoCopyWithImpl;
@useResult
$Res call({
 String id, String attachmentId, String photoType, bool aiShareable, bool private, bool exportable, bool isCover, int sortOrder, bool hasCutout, bool cutoutDiscarded
});




}
/// @nodoc
class _$WardrobePhotoCopyWithImpl<$Res>
    implements $WardrobePhotoCopyWith<$Res> {
  _$WardrobePhotoCopyWithImpl(this._self, this._then);

  final WardrobePhoto _self;
  final $Res Function(WardrobePhoto) _then;

/// Create a copy of WardrobePhoto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? attachmentId = null,Object? photoType = null,Object? aiShareable = null,Object? private = null,Object? exportable = null,Object? isCover = null,Object? sortOrder = null,Object? hasCutout = null,Object? cutoutDiscarded = null,}) {
  return _then(WardrobePhoto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,attachmentId: null == attachmentId ? _self.attachmentId : attachmentId // ignore: cast_nullable_to_non_nullable
as String,photoType: null == photoType ? _self.photoType : photoType // ignore: cast_nullable_to_non_nullable
as String,aiShareable: null == aiShareable ? _self.aiShareable : aiShareable // ignore: cast_nullable_to_non_nullable
as bool,private: null == private ? _self.private : private // ignore: cast_nullable_to_non_nullable
as bool,exportable: null == exportable ? _self.exportable : exportable // ignore: cast_nullable_to_non_nullable
as bool,isCover: null == isCover ? _self.isCover : isCover // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,hasCutout: null == hasCutout ? _self.hasCutout : hasCutout // ignore: cast_nullable_to_non_nullable
as bool,cutoutDiscarded: null == cutoutDiscarded ? _self.cutoutDiscarded : cutoutDiscarded // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobePhoto].
extension WardrobePhotoPatterns on WardrobePhoto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobePhoto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobePhoto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobePhoto value)  $default,){
final _that = this;
switch (_that) {
case _WardrobePhoto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobePhoto value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobePhoto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String attachmentId,  String photoType,  bool aiShareable,  bool private,  bool exportable,  bool isCover,  int sortOrder,  bool hasCutout,  bool cutoutDiscarded)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobePhoto() when $default != null:
return $default(_that.id,_that.attachmentId,_that.photoType,_that.aiShareable,_that.private,_that.exportable,_that.isCover,_that.sortOrder,_that.hasCutout,_that.cutoutDiscarded);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String attachmentId,  String photoType,  bool aiShareable,  bool private,  bool exportable,  bool isCover,  int sortOrder,  bool hasCutout,  bool cutoutDiscarded)  $default,) {final _that = this;
switch (_that) {
case _WardrobePhoto():
return $default(_that.id,_that.attachmentId,_that.photoType,_that.aiShareable,_that.private,_that.exportable,_that.isCover,_that.sortOrder,_that.hasCutout,_that.cutoutDiscarded);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String attachmentId,  String photoType,  bool aiShareable,  bool private,  bool exportable,  bool isCover,  int sortOrder,  bool hasCutout,  bool cutoutDiscarded)?  $default,) {final _that = this;
switch (_that) {
case _WardrobePhoto() when $default != null:
return $default(_that.id,_that.attachmentId,_that.photoType,_that.aiShareable,_that.private,_that.exportable,_that.isCover,_that.sortOrder,_that.hasCutout,_that.cutoutDiscarded);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobePhoto implements WardrobePhoto {
  const _WardrobePhoto({required this.id, required this.attachmentId, required this.photoType, this.aiShareable = false, this.private = false, this.exportable = true, this.isCover = false, this.sortOrder = 0, this.hasCutout = false, this.cutoutDiscarded = false});
  factory _WardrobePhoto.fromJson(Map<String, dynamic> json) => _$WardrobePhotoFromJson(json);

@override final  String id;
@override final  String attachmentId;
@override final  String photoType;
@override@JsonKey() final  bool aiShareable;
@override@JsonKey() final  bool private;
@override@JsonKey() final  bool exportable;
@override@JsonKey() final  bool isCover;
@override@JsonKey() final  int sortOrder;
@override@JsonKey() final  bool hasCutout;
@override@JsonKey() final  bool cutoutDiscarded;

/// Create a copy of WardrobePhoto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobePhotoCopyWith<_WardrobePhoto> get copyWith => __$WardrobePhotoCopyWithImpl<_WardrobePhoto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobePhotoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobePhoto&&(identical(other.id, id) || other.id == id)&&(identical(other.attachmentId, attachmentId) || other.attachmentId == attachmentId)&&(identical(other.photoType, photoType) || other.photoType == photoType)&&(identical(other.aiShareable, aiShareable) || other.aiShareable == aiShareable)&&(identical(other.private, private) || other.private == private)&&(identical(other.exportable, exportable) || other.exportable == exportable)&&(identical(other.isCover, isCover) || other.isCover == isCover)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.hasCutout, hasCutout) || other.hasCutout == hasCutout)&&(identical(other.cutoutDiscarded, cutoutDiscarded) || other.cutoutDiscarded == cutoutDiscarded));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,attachmentId,photoType,aiShareable,private,exportable,isCover,sortOrder,hasCutout,cutoutDiscarded);
}

@override
String toString() {
    return 'WardrobePhoto(id: $id, attachmentId: $attachmentId, photoType: $photoType, aiShareable: $aiShareable, private: $private, exportable: $exportable, isCover: $isCover, sortOrder: $sortOrder, hasCutout: $hasCutout, cutoutDiscarded: $cutoutDiscarded)';
}


}

/// @nodoc
abstract mixin class _$WardrobePhotoCopyWith<$Res> implements $WardrobePhotoCopyWith<$Res> {
  factory _$WardrobePhotoCopyWith(_WardrobePhoto value, $Res Function(_WardrobePhoto) _then) = __$WardrobePhotoCopyWithImpl;
@override @useResult
$Res call({
 String id, String attachmentId, String photoType, bool aiShareable, bool private, bool exportable, bool isCover, int sortOrder, bool hasCutout, bool cutoutDiscarded
});




}
/// @nodoc
class __$WardrobePhotoCopyWithImpl<$Res>
    implements _$WardrobePhotoCopyWith<$Res> {
  __$WardrobePhotoCopyWithImpl(this._self, this._then);

  final _WardrobePhoto _self;
  final $Res Function(_WardrobePhoto) _then;

/// Create a copy of WardrobePhoto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? attachmentId = null,Object? photoType = null,Object? aiShareable = null,Object? private = null,Object? exportable = null,Object? isCover = null,Object? sortOrder = null,Object? hasCutout = null,Object? cutoutDiscarded = null,}) {
  return _then(_WardrobePhoto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,attachmentId: null == attachmentId ? _self.attachmentId : attachmentId // ignore: cast_nullable_to_non_nullable
as String,photoType: null == photoType ? _self.photoType : photoType // ignore: cast_nullable_to_non_nullable
as String,aiShareable: null == aiShareable ? _self.aiShareable : aiShareable // ignore: cast_nullable_to_non_nullable
as bool,private: null == private ? _self.private : private // ignore: cast_nullable_to_non_nullable
as bool,exportable: null == exportable ? _self.exportable : exportable // ignore: cast_nullable_to_non_nullable
as bool,isCover: null == isCover ? _self.isCover : isCover // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,hasCutout: null == hasCutout ? _self.hasCutout : hasCutout // ignore: cast_nullable_to_non_nullable
as bool,cutoutDiscarded: null == cutoutDiscarded ? _self.cutoutDiscarded : cutoutDiscarded // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$WardrobePhotosResponse {

 List<WardrobePhoto> get photos;
/// Create a copy of WardrobePhotosResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobePhotosResponseCopyWith<WardrobePhotosResponse> get copyWith => _$WardrobePhotosResponseCopyWithImpl<WardrobePhotosResponse>(this as WardrobePhotosResponse, _$identity);

  /// Serializes this WardrobePhotosResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobePhotosResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobePhotosResponse&&const DeepCollectionEquality().equals(other.photos, _this.photos));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobePhotosResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.photos));
}

@override
String toString() {
  final _this = this as WardrobePhotosResponse;
  return 'WardrobePhotosResponse(photos: ${_this.photos})';
}


}

/// @nodoc
abstract mixin class $WardrobePhotosResponseCopyWith<$Res>  {
  factory $WardrobePhotosResponseCopyWith(WardrobePhotosResponse value, $Res Function(WardrobePhotosResponse) _then) = _$WardrobePhotosResponseCopyWithImpl;
@useResult
$Res call({
 List<WardrobePhoto> photos
});




}
/// @nodoc
class _$WardrobePhotosResponseCopyWithImpl<$Res>
    implements $WardrobePhotosResponseCopyWith<$Res> {
  _$WardrobePhotosResponseCopyWithImpl(this._self, this._then);

  final WardrobePhotosResponse _self;
  final $Res Function(WardrobePhotosResponse) _then;

/// Create a copy of WardrobePhotosResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? photos = null,}) {
  return _then(WardrobePhotosResponse(
photos: null == photos ? _self.photos : photos // ignore: cast_nullable_to_non_nullable
as List<WardrobePhoto>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobePhotosResponse].
extension WardrobePhotosResponsePatterns on WardrobePhotosResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobePhotosResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobePhotosResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobePhotosResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobePhotosResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobePhotosResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobePhotosResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WardrobePhoto> photos)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobePhotosResponse() when $default != null:
return $default(_that.photos);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WardrobePhoto> photos)  $default,) {final _that = this;
switch (_that) {
case _WardrobePhotosResponse():
return $default(_that.photos);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WardrobePhoto> photos)?  $default,) {final _that = this;
switch (_that) {
case _WardrobePhotosResponse() when $default != null:
return $default(_that.photos);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobePhotosResponse implements WardrobePhotosResponse {
  const _WardrobePhotosResponse({ List<WardrobePhoto> photos = const <WardrobePhoto>[]}): _photos = photos;
  factory _WardrobePhotosResponse.fromJson(Map<String, dynamic> json) => _$WardrobePhotosResponseFromJson(json);

 final  List<WardrobePhoto> _photos;
@override@JsonKey() List<WardrobePhoto> get photos {
  if (_photos is EqualUnmodifiableListView) return _photos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photos);
}


/// Create a copy of WardrobePhotosResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobePhotosResponseCopyWith<_WardrobePhotosResponse> get copyWith => __$WardrobePhotosResponseCopyWithImpl<_WardrobePhotosResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobePhotosResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobePhotosResponse&&const DeepCollectionEquality().equals(other.photos, _photos));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_photos));
}

@override
String toString() {
    return 'WardrobePhotosResponse(photos: $photos)';
}


}

/// @nodoc
abstract mixin class _$WardrobePhotosResponseCopyWith<$Res> implements $WardrobePhotosResponseCopyWith<$Res> {
  factory _$WardrobePhotosResponseCopyWith(_WardrobePhotosResponse value, $Res Function(_WardrobePhotosResponse) _then) = __$WardrobePhotosResponseCopyWithImpl;
@override @useResult
$Res call({
 List<WardrobePhoto> photos
});




}
/// @nodoc
class __$WardrobePhotosResponseCopyWithImpl<$Res>
    implements _$WardrobePhotosResponseCopyWith<$Res> {
  __$WardrobePhotosResponseCopyWithImpl(this._self, this._then);

  final _WardrobePhotosResponse _self;
  final $Res Function(_WardrobePhotosResponse) _then;

/// Create a copy of WardrobePhotosResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? photos = null,}) {
  return _then(_WardrobePhotosResponse(
photos: null == photos ? _self._photos : photos // ignore: cast_nullable_to_non_nullable
as List<WardrobePhoto>,
  ));
}


}


/// @nodoc
mixin _$WardrobePhotoPatchRequest {

 bool? get cover; String? get photoType; bool? get private; bool? get exportable; bool? get aiShareable;
/// Create a copy of WardrobePhotoPatchRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobePhotoPatchRequestCopyWith<WardrobePhotoPatchRequest> get copyWith => _$WardrobePhotoPatchRequestCopyWithImpl<WardrobePhotoPatchRequest>(this as WardrobePhotoPatchRequest, _$identity);

  /// Serializes this WardrobePhotoPatchRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobePhotoPatchRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobePhotoPatchRequest&&(identical(other.cover, _this.cover) || other.cover == _this.cover)&&(identical(other.photoType, _this.photoType) || other.photoType == _this.photoType)&&(identical(other.private, _this.private) || other.private == _this.private)&&(identical(other.exportable, _this.exportable) || other.exportable == _this.exportable)&&(identical(other.aiShareable, _this.aiShareable) || other.aiShareable == _this.aiShareable));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobePhotoPatchRequest;
  return Object.hash(runtimeType,_this.cover,_this.photoType,_this.private,_this.exportable,_this.aiShareable);
}

@override
String toString() {
  final _this = this as WardrobePhotoPatchRequest;
  return 'WardrobePhotoPatchRequest(cover: ${_this.cover}, photoType: ${_this.photoType}, private: ${_this.private}, exportable: ${_this.exportable}, aiShareable: ${_this.aiShareable})';
}


}

/// @nodoc
abstract mixin class $WardrobePhotoPatchRequestCopyWith<$Res>  {
  factory $WardrobePhotoPatchRequestCopyWith(WardrobePhotoPatchRequest value, $Res Function(WardrobePhotoPatchRequest) _then) = _$WardrobePhotoPatchRequestCopyWithImpl;
@useResult
$Res call({
 bool? cover, String? photoType, bool? private, bool? exportable, bool? aiShareable
});




}
/// @nodoc
class _$WardrobePhotoPatchRequestCopyWithImpl<$Res>
    implements $WardrobePhotoPatchRequestCopyWith<$Res> {
  _$WardrobePhotoPatchRequestCopyWithImpl(this._self, this._then);

  final WardrobePhotoPatchRequest _self;
  final $Res Function(WardrobePhotoPatchRequest) _then;

/// Create a copy of WardrobePhotoPatchRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cover = freezed,Object? photoType = freezed,Object? private = freezed,Object? exportable = freezed,Object? aiShareable = freezed,}) {
  return _then(WardrobePhotoPatchRequest(
cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as bool?,photoType: freezed == photoType ? _self.photoType : photoType // ignore: cast_nullable_to_non_nullable
as String?,private: freezed == private ? _self.private : private // ignore: cast_nullable_to_non_nullable
as bool?,exportable: freezed == exportable ? _self.exportable : exportable // ignore: cast_nullable_to_non_nullable
as bool?,aiShareable: freezed == aiShareable ? _self.aiShareable : aiShareable // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobePhotoPatchRequest].
extension WardrobePhotoPatchRequestPatterns on WardrobePhotoPatchRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobePhotoPatchRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobePhotoPatchRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobePhotoPatchRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobePhotoPatchRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobePhotoPatchRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobePhotoPatchRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? cover,  String? photoType,  bool? private,  bool? exportable,  bool? aiShareable)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobePhotoPatchRequest() when $default != null:
return $default(_that.cover,_that.photoType,_that.private,_that.exportable,_that.aiShareable);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? cover,  String? photoType,  bool? private,  bool? exportable,  bool? aiShareable)  $default,) {final _that = this;
switch (_that) {
case _WardrobePhotoPatchRequest():
return $default(_that.cover,_that.photoType,_that.private,_that.exportable,_that.aiShareable);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? cover,  String? photoType,  bool? private,  bool? exportable,  bool? aiShareable)?  $default,) {final _that = this;
switch (_that) {
case _WardrobePhotoPatchRequest() when $default != null:
return $default(_that.cover,_that.photoType,_that.private,_that.exportable,_that.aiShareable);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobePhotoPatchRequest implements WardrobePhotoPatchRequest {
  const _WardrobePhotoPatchRequest({this.cover, this.photoType, this.private, this.exportable, this.aiShareable});
  factory _WardrobePhotoPatchRequest.fromJson(Map<String, dynamic> json) => _$WardrobePhotoPatchRequestFromJson(json);

@override final  bool? cover;
@override final  String? photoType;
@override final  bool? private;
@override final  bool? exportable;
@override final  bool? aiShareable;

/// Create a copy of WardrobePhotoPatchRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobePhotoPatchRequestCopyWith<_WardrobePhotoPatchRequest> get copyWith => __$WardrobePhotoPatchRequestCopyWithImpl<_WardrobePhotoPatchRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobePhotoPatchRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobePhotoPatchRequest&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.photoType, photoType) || other.photoType == photoType)&&(identical(other.private, private) || other.private == private)&&(identical(other.exportable, exportable) || other.exportable == exportable)&&(identical(other.aiShareable, aiShareable) || other.aiShareable == aiShareable));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,cover,photoType,private,exportable,aiShareable);
}

@override
String toString() {
    return 'WardrobePhotoPatchRequest(cover: $cover, photoType: $photoType, private: $private, exportable: $exportable, aiShareable: $aiShareable)';
}


}

/// @nodoc
abstract mixin class _$WardrobePhotoPatchRequestCopyWith<$Res> implements $WardrobePhotoPatchRequestCopyWith<$Res> {
  factory _$WardrobePhotoPatchRequestCopyWith(_WardrobePhotoPatchRequest value, $Res Function(_WardrobePhotoPatchRequest) _then) = __$WardrobePhotoPatchRequestCopyWithImpl;
@override @useResult
$Res call({
 bool? cover, String? photoType, bool? private, bool? exportable, bool? aiShareable
});




}
/// @nodoc
class __$WardrobePhotoPatchRequestCopyWithImpl<$Res>
    implements _$WardrobePhotoPatchRequestCopyWith<$Res> {
  __$WardrobePhotoPatchRequestCopyWithImpl(this._self, this._then);

  final _WardrobePhotoPatchRequest _self;
  final $Res Function(_WardrobePhotoPatchRequest) _then;

/// Create a copy of WardrobePhotoPatchRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cover = freezed,Object? photoType = freezed,Object? private = freezed,Object? exportable = freezed,Object? aiShareable = freezed,}) {
  return _then(_WardrobePhotoPatchRequest(
cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as bool?,photoType: freezed == photoType ? _self.photoType : photoType // ignore: cast_nullable_to_non_nullable
as String?,private: freezed == private ? _self.private : private // ignore: cast_nullable_to_non_nullable
as bool?,exportable: freezed == exportable ? _self.exportable : exportable // ignore: cast_nullable_to_non_nullable
as bool?,aiShareable: freezed == aiShareable ? _self.aiShareable : aiShareable // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$WardrobeLocationCurrent {

 String get wardrobeProfileId; bool get placed; String? get locationId; String? get pseudoLocation; String? get note;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get movedAt;
/// Create a copy of WardrobeLocationCurrent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeLocationCurrentCopyWith<WardrobeLocationCurrent> get copyWith => _$WardrobeLocationCurrentCopyWithImpl<WardrobeLocationCurrent>(this as WardrobeLocationCurrent, _$identity);

  /// Serializes this WardrobeLocationCurrent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeLocationCurrent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeLocationCurrent&&(identical(other.wardrobeProfileId, _this.wardrobeProfileId) || other.wardrobeProfileId == _this.wardrobeProfileId)&&(identical(other.placed, _this.placed) || other.placed == _this.placed)&&(identical(other.locationId, _this.locationId) || other.locationId == _this.locationId)&&(identical(other.pseudoLocation, _this.pseudoLocation) || other.pseudoLocation == _this.pseudoLocation)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.movedAt, _this.movedAt) || other.movedAt == _this.movedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeLocationCurrent;
  return Object.hash(runtimeType,_this.wardrobeProfileId,_this.placed,_this.locationId,_this.pseudoLocation,_this.note,_this.movedAt);
}

@override
String toString() {
  final _this = this as WardrobeLocationCurrent;
  return 'WardrobeLocationCurrent(wardrobeProfileId: ${_this.wardrobeProfileId}, placed: ${_this.placed}, locationId: ${_this.locationId}, pseudoLocation: ${_this.pseudoLocation}, note: ${_this.note}, movedAt: ${_this.movedAt})';
}


}

/// @nodoc
abstract mixin class $WardrobeLocationCurrentCopyWith<$Res>  {
  factory $WardrobeLocationCurrentCopyWith(WardrobeLocationCurrent value, $Res Function(WardrobeLocationCurrent) _then) = _$WardrobeLocationCurrentCopyWithImpl;
@useResult
$Res call({
 String wardrobeProfileId, bool placed, String? locationId, String? pseudoLocation, String? note,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? movedAt
});




}
/// @nodoc
class _$WardrobeLocationCurrentCopyWithImpl<$Res>
    implements $WardrobeLocationCurrentCopyWith<$Res> {
  _$WardrobeLocationCurrentCopyWithImpl(this._self, this._then);

  final WardrobeLocationCurrent _self;
  final $Res Function(WardrobeLocationCurrent) _then;

/// Create a copy of WardrobeLocationCurrent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? wardrobeProfileId = null,Object? placed = null,Object? locationId = freezed,Object? pseudoLocation = freezed,Object? note = freezed,Object? movedAt = freezed,}) {
  return _then(WardrobeLocationCurrent(
wardrobeProfileId: null == wardrobeProfileId ? _self.wardrobeProfileId : wardrobeProfileId // ignore: cast_nullable_to_non_nullable
as String,placed: null == placed ? _self.placed : placed // ignore: cast_nullable_to_non_nullable
as bool,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,pseudoLocation: freezed == pseudoLocation ? _self.pseudoLocation : pseudoLocation // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,movedAt: freezed == movedAt ? _self.movedAt : movedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeLocationCurrent].
extension WardrobeLocationCurrentPatterns on WardrobeLocationCurrent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeLocationCurrent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeLocationCurrent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeLocationCurrent value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeLocationCurrent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeLocationCurrent value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeLocationCurrent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String wardrobeProfileId,  bool placed,  String? locationId,  String? pseudoLocation,  String? note, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? movedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeLocationCurrent() when $default != null:
return $default(_that.wardrobeProfileId,_that.placed,_that.locationId,_that.pseudoLocation,_that.note,_that.movedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String wardrobeProfileId,  bool placed,  String? locationId,  String? pseudoLocation,  String? note, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? movedAt)  $default,) {final _that = this;
switch (_that) {
case _WardrobeLocationCurrent():
return $default(_that.wardrobeProfileId,_that.placed,_that.locationId,_that.pseudoLocation,_that.note,_that.movedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String wardrobeProfileId,  bool placed,  String? locationId,  String? pseudoLocation,  String? note, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? movedAt)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeLocationCurrent() when $default != null:
return $default(_that.wardrobeProfileId,_that.placed,_that.locationId,_that.pseudoLocation,_that.note,_that.movedAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeLocationCurrent implements WardrobeLocationCurrent {
  const _WardrobeLocationCurrent({required this.wardrobeProfileId, this.placed = true, this.locationId, this.pseudoLocation, this.note, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.movedAt});
  factory _WardrobeLocationCurrent.fromJson(Map<String, dynamic> json) => _$WardrobeLocationCurrentFromJson(json);

@override final  String wardrobeProfileId;
@override@JsonKey() final  bool placed;
@override final  String? locationId;
@override final  String? pseudoLocation;
@override final  String? note;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? movedAt;

/// Create a copy of WardrobeLocationCurrent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeLocationCurrentCopyWith<_WardrobeLocationCurrent> get copyWith => __$WardrobeLocationCurrentCopyWithImpl<_WardrobeLocationCurrent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeLocationCurrentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeLocationCurrent&&(identical(other.wardrobeProfileId, wardrobeProfileId) || other.wardrobeProfileId == wardrobeProfileId)&&(identical(other.placed, placed) || other.placed == placed)&&(identical(other.locationId, locationId) || other.locationId == locationId)&&(identical(other.pseudoLocation, pseudoLocation) || other.pseudoLocation == pseudoLocation)&&(identical(other.note, note) || other.note == note)&&(identical(other.movedAt, movedAt) || other.movedAt == movedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,wardrobeProfileId,placed,locationId,pseudoLocation,note,movedAt);
}

@override
String toString() {
    return 'WardrobeLocationCurrent(wardrobeProfileId: $wardrobeProfileId, placed: $placed, locationId: $locationId, pseudoLocation: $pseudoLocation, note: $note, movedAt: $movedAt)';
}


}

/// @nodoc
abstract mixin class _$WardrobeLocationCurrentCopyWith<$Res> implements $WardrobeLocationCurrentCopyWith<$Res> {
  factory _$WardrobeLocationCurrentCopyWith(_WardrobeLocationCurrent value, $Res Function(_WardrobeLocationCurrent) _then) = __$WardrobeLocationCurrentCopyWithImpl;
@override @useResult
$Res call({
 String wardrobeProfileId, bool placed, String? locationId, String? pseudoLocation, String? note,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? movedAt
});




}
/// @nodoc
class __$WardrobeLocationCurrentCopyWithImpl<$Res>
    implements _$WardrobeLocationCurrentCopyWith<$Res> {
  __$WardrobeLocationCurrentCopyWithImpl(this._self, this._then);

  final _WardrobeLocationCurrent _self;
  final $Res Function(_WardrobeLocationCurrent) _then;

/// Create a copy of WardrobeLocationCurrent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? wardrobeProfileId = null,Object? placed = null,Object? locationId = freezed,Object? pseudoLocation = freezed,Object? note = freezed,Object? movedAt = freezed,}) {
  return _then(_WardrobeLocationCurrent(
wardrobeProfileId: null == wardrobeProfileId ? _self.wardrobeProfileId : wardrobeProfileId // ignore: cast_nullable_to_non_nullable
as String,placed: null == placed ? _self.placed : placed // ignore: cast_nullable_to_non_nullable
as bool,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,pseudoLocation: freezed == pseudoLocation ? _self.pseudoLocation : pseudoLocation // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,movedAt: freezed == movedAt ? _self.movedAt : movedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$WardrobeMoveRequest {

 String? get locationId; String get pseudoLocation; String? get note;
/// Create a copy of WardrobeMoveRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeMoveRequestCopyWith<WardrobeMoveRequest> get copyWith => _$WardrobeMoveRequestCopyWithImpl<WardrobeMoveRequest>(this as WardrobeMoveRequest, _$identity);

  /// Serializes this WardrobeMoveRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeMoveRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeMoveRequest&&(identical(other.locationId, _this.locationId) || other.locationId == _this.locationId)&&(identical(other.pseudoLocation, _this.pseudoLocation) || other.pseudoLocation == _this.pseudoLocation)&&(identical(other.note, _this.note) || other.note == _this.note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeMoveRequest;
  return Object.hash(runtimeType,_this.locationId,_this.pseudoLocation,_this.note);
}

@override
String toString() {
  final _this = this as WardrobeMoveRequest;
  return 'WardrobeMoveRequest(locationId: ${_this.locationId}, pseudoLocation: ${_this.pseudoLocation}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $WardrobeMoveRequestCopyWith<$Res>  {
  factory $WardrobeMoveRequestCopyWith(WardrobeMoveRequest value, $Res Function(WardrobeMoveRequest) _then) = _$WardrobeMoveRequestCopyWithImpl;
@useResult
$Res call({
 String? locationId, String pseudoLocation, String? note
});




}
/// @nodoc
class _$WardrobeMoveRequestCopyWithImpl<$Res>
    implements $WardrobeMoveRequestCopyWith<$Res> {
  _$WardrobeMoveRequestCopyWithImpl(this._self, this._then);

  final WardrobeMoveRequest _self;
  final $Res Function(WardrobeMoveRequest) _then;

/// Create a copy of WardrobeMoveRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? locationId = freezed,Object? pseudoLocation = null,Object? note = freezed,}) {
  return _then(WardrobeMoveRequest(
locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,pseudoLocation: null == pseudoLocation ? _self.pseudoLocation : pseudoLocation // ignore: cast_nullable_to_non_nullable
as String,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeMoveRequest].
extension WardrobeMoveRequestPatterns on WardrobeMoveRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeMoveRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeMoveRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeMoveRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeMoveRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeMoveRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeMoveRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? locationId,  String pseudoLocation,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeMoveRequest() when $default != null:
return $default(_that.locationId,_that.pseudoLocation,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? locationId,  String pseudoLocation,  String? note)  $default,) {final _that = this;
switch (_that) {
case _WardrobeMoveRequest():
return $default(_that.locationId,_that.pseudoLocation,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? locationId,  String pseudoLocation,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeMoveRequest() when $default != null:
return $default(_that.locationId,_that.pseudoLocation,_that.note);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeMoveRequest implements WardrobeMoveRequest {
  const _WardrobeMoveRequest({this.locationId, required this.pseudoLocation, this.note});
  factory _WardrobeMoveRequest.fromJson(Map<String, dynamic> json) => _$WardrobeMoveRequestFromJson(json);

@override final  String? locationId;
@override final  String pseudoLocation;
@override final  String? note;

/// Create a copy of WardrobeMoveRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeMoveRequestCopyWith<_WardrobeMoveRequest> get copyWith => __$WardrobeMoveRequestCopyWithImpl<_WardrobeMoveRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeMoveRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeMoveRequest&&(identical(other.locationId, locationId) || other.locationId == locationId)&&(identical(other.pseudoLocation, pseudoLocation) || other.pseudoLocation == pseudoLocation)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,locationId,pseudoLocation,note);
}

@override
String toString() {
    return 'WardrobeMoveRequest(locationId: $locationId, pseudoLocation: $pseudoLocation, note: $note)';
}


}

/// @nodoc
abstract mixin class _$WardrobeMoveRequestCopyWith<$Res> implements $WardrobeMoveRequestCopyWith<$Res> {
  factory _$WardrobeMoveRequestCopyWith(_WardrobeMoveRequest value, $Res Function(_WardrobeMoveRequest) _then) = __$WardrobeMoveRequestCopyWithImpl;
@override @useResult
$Res call({
 String? locationId, String pseudoLocation, String? note
});




}
/// @nodoc
class __$WardrobeMoveRequestCopyWithImpl<$Res>
    implements _$WardrobeMoveRequestCopyWith<$Res> {
  __$WardrobeMoveRequestCopyWithImpl(this._self, this._then);

  final _WardrobeMoveRequest _self;
  final $Res Function(_WardrobeMoveRequest) _then;

/// Create a copy of WardrobeMoveRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? locationId = freezed,Object? pseudoLocation = null,Object? note = freezed,}) {
  return _then(_WardrobeMoveRequest(
locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,pseudoLocation: null == pseudoLocation ? _self.pseudoLocation : pseudoLocation // ignore: cast_nullable_to_non_nullable
as String,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WardrobeUnknownLocationItem {

 String get itemId; String? get profileId; String get name; String? get wardrobeType;
/// Create a copy of WardrobeUnknownLocationItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeUnknownLocationItemCopyWith<WardrobeUnknownLocationItem> get copyWith => _$WardrobeUnknownLocationItemCopyWithImpl<WardrobeUnknownLocationItem>(this as WardrobeUnknownLocationItem, _$identity);

  /// Serializes this WardrobeUnknownLocationItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeUnknownLocationItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeUnknownLocationItem&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.profileId, _this.profileId) || other.profileId == _this.profileId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.wardrobeType, _this.wardrobeType) || other.wardrobeType == _this.wardrobeType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeUnknownLocationItem;
  return Object.hash(runtimeType,_this.itemId,_this.profileId,_this.name,_this.wardrobeType);
}

@override
String toString() {
  final _this = this as WardrobeUnknownLocationItem;
  return 'WardrobeUnknownLocationItem(itemId: ${_this.itemId}, profileId: ${_this.profileId}, name: ${_this.name}, wardrobeType: ${_this.wardrobeType})';
}


}

/// @nodoc
abstract mixin class $WardrobeUnknownLocationItemCopyWith<$Res>  {
  factory $WardrobeUnknownLocationItemCopyWith(WardrobeUnknownLocationItem value, $Res Function(WardrobeUnknownLocationItem) _then) = _$WardrobeUnknownLocationItemCopyWithImpl;
@useResult
$Res call({
 String itemId, String? profileId, String name, String? wardrobeType
});




}
/// @nodoc
class _$WardrobeUnknownLocationItemCopyWithImpl<$Res>
    implements $WardrobeUnknownLocationItemCopyWith<$Res> {
  _$WardrobeUnknownLocationItemCopyWithImpl(this._self, this._then);

  final WardrobeUnknownLocationItem _self;
  final $Res Function(WardrobeUnknownLocationItem) _then;

/// Create a copy of WardrobeUnknownLocationItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? profileId = freezed,Object? name = null,Object? wardrobeType = freezed,}) {
  return _then(WardrobeUnknownLocationItem(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,profileId: freezed == profileId ? _self.profileId : profileId // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,wardrobeType: freezed == wardrobeType ? _self.wardrobeType : wardrobeType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeUnknownLocationItem].
extension WardrobeUnknownLocationItemPatterns on WardrobeUnknownLocationItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeUnknownLocationItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeUnknownLocationItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeUnknownLocationItem value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeUnknownLocationItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeUnknownLocationItem value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeUnknownLocationItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String itemId,  String? profileId,  String name,  String? wardrobeType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeUnknownLocationItem() when $default != null:
return $default(_that.itemId,_that.profileId,_that.name,_that.wardrobeType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String itemId,  String? profileId,  String name,  String? wardrobeType)  $default,) {final _that = this;
switch (_that) {
case _WardrobeUnknownLocationItem():
return $default(_that.itemId,_that.profileId,_that.name,_that.wardrobeType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String itemId,  String? profileId,  String name,  String? wardrobeType)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeUnknownLocationItem() when $default != null:
return $default(_that.itemId,_that.profileId,_that.name,_that.wardrobeType);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeUnknownLocationItem implements WardrobeUnknownLocationItem {
  const _WardrobeUnknownLocationItem({required this.itemId, this.profileId, required this.name, this.wardrobeType});
  factory _WardrobeUnknownLocationItem.fromJson(Map<String, dynamic> json) => _$WardrobeUnknownLocationItemFromJson(json);

@override final  String itemId;
@override final  String? profileId;
@override final  String name;
@override final  String? wardrobeType;

/// Create a copy of WardrobeUnknownLocationItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeUnknownLocationItemCopyWith<_WardrobeUnknownLocationItem> get copyWith => __$WardrobeUnknownLocationItemCopyWithImpl<_WardrobeUnknownLocationItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeUnknownLocationItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeUnknownLocationItem&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.profileId, profileId) || other.profileId == profileId)&&(identical(other.name, name) || other.name == name)&&(identical(other.wardrobeType, wardrobeType) || other.wardrobeType == wardrobeType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId,profileId,name,wardrobeType);
}

@override
String toString() {
    return 'WardrobeUnknownLocationItem(itemId: $itemId, profileId: $profileId, name: $name, wardrobeType: $wardrobeType)';
}


}

/// @nodoc
abstract mixin class _$WardrobeUnknownLocationItemCopyWith<$Res> implements $WardrobeUnknownLocationItemCopyWith<$Res> {
  factory _$WardrobeUnknownLocationItemCopyWith(_WardrobeUnknownLocationItem value, $Res Function(_WardrobeUnknownLocationItem) _then) = __$WardrobeUnknownLocationItemCopyWithImpl;
@override @useResult
$Res call({
 String itemId, String? profileId, String name, String? wardrobeType
});




}
/// @nodoc
class __$WardrobeUnknownLocationItemCopyWithImpl<$Res>
    implements _$WardrobeUnknownLocationItemCopyWith<$Res> {
  __$WardrobeUnknownLocationItemCopyWithImpl(this._self, this._then);

  final _WardrobeUnknownLocationItem _self;
  final $Res Function(_WardrobeUnknownLocationItem) _then;

/// Create a copy of WardrobeUnknownLocationItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? profileId = freezed,Object? name = null,Object? wardrobeType = freezed,}) {
  return _then(_WardrobeUnknownLocationItem(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,profileId: freezed == profileId ? _self.profileId : profileId // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,wardrobeType: freezed == wardrobeType ? _self.wardrobeType : wardrobeType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WardrobeUnknownLocationsResponse {

 List<WardrobeUnknownLocationItem> get items; List<String> get itemIds; List<String> get profileIds;
/// Create a copy of WardrobeUnknownLocationsResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeUnknownLocationsResponseCopyWith<WardrobeUnknownLocationsResponse> get copyWith => _$WardrobeUnknownLocationsResponseCopyWithImpl<WardrobeUnknownLocationsResponse>(this as WardrobeUnknownLocationsResponse, _$identity);

  /// Serializes this WardrobeUnknownLocationsResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeUnknownLocationsResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeUnknownLocationsResponse&&const DeepCollectionEquality().equals(other.items, _this.items)&&const DeepCollectionEquality().equals(other.itemIds, _this.itemIds)&&const DeepCollectionEquality().equals(other.profileIds, _this.profileIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeUnknownLocationsResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),const DeepCollectionEquality().hash(_this.itemIds),const DeepCollectionEquality().hash(_this.profileIds));
}

@override
String toString() {
  final _this = this as WardrobeUnknownLocationsResponse;
  return 'WardrobeUnknownLocationsResponse(items: ${_this.items}, itemIds: ${_this.itemIds}, profileIds: ${_this.profileIds})';
}


}

/// @nodoc
abstract mixin class $WardrobeUnknownLocationsResponseCopyWith<$Res>  {
  factory $WardrobeUnknownLocationsResponseCopyWith(WardrobeUnknownLocationsResponse value, $Res Function(WardrobeUnknownLocationsResponse) _then) = _$WardrobeUnknownLocationsResponseCopyWithImpl;
@useResult
$Res call({
 List<WardrobeUnknownLocationItem> items, List<String> itemIds, List<String> profileIds
});




}
/// @nodoc
class _$WardrobeUnknownLocationsResponseCopyWithImpl<$Res>
    implements $WardrobeUnknownLocationsResponseCopyWith<$Res> {
  _$WardrobeUnknownLocationsResponseCopyWithImpl(this._self, this._then);

  final WardrobeUnknownLocationsResponse _self;
  final $Res Function(WardrobeUnknownLocationsResponse) _then;

/// Create a copy of WardrobeUnknownLocationsResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? itemIds = null,Object? profileIds = null,}) {
  return _then(WardrobeUnknownLocationsResponse(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<WardrobeUnknownLocationItem>,itemIds: null == itemIds ? _self.itemIds : itemIds // ignore: cast_nullable_to_non_nullable
as List<String>,profileIds: null == profileIds ? _self.profileIds : profileIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeUnknownLocationsResponse].
extension WardrobeUnknownLocationsResponsePatterns on WardrobeUnknownLocationsResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeUnknownLocationsResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeUnknownLocationsResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeUnknownLocationsResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeUnknownLocationsResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeUnknownLocationsResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeUnknownLocationsResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WardrobeUnknownLocationItem> items,  List<String> itemIds,  List<String> profileIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeUnknownLocationsResponse() when $default != null:
return $default(_that.items,_that.itemIds,_that.profileIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WardrobeUnknownLocationItem> items,  List<String> itemIds,  List<String> profileIds)  $default,) {final _that = this;
switch (_that) {
case _WardrobeUnknownLocationsResponse():
return $default(_that.items,_that.itemIds,_that.profileIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WardrobeUnknownLocationItem> items,  List<String> itemIds,  List<String> profileIds)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeUnknownLocationsResponse() when $default != null:
return $default(_that.items,_that.itemIds,_that.profileIds);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeUnknownLocationsResponse implements WardrobeUnknownLocationsResponse {
  const _WardrobeUnknownLocationsResponse({ List<WardrobeUnknownLocationItem> items = const <WardrobeUnknownLocationItem>[],  List<String> itemIds = const <String>[],  List<String> profileIds = const <String>[]}): _items = items,_itemIds = itemIds,_profileIds = profileIds;
  factory _WardrobeUnknownLocationsResponse.fromJson(Map<String, dynamic> json) => _$WardrobeUnknownLocationsResponseFromJson(json);

 final  List<WardrobeUnknownLocationItem> _items;
@override@JsonKey() List<WardrobeUnknownLocationItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  List<String> _itemIds;
@override@JsonKey() List<String> get itemIds {
  if (_itemIds is EqualUnmodifiableListView) return _itemIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_itemIds);
}

 final  List<String> _profileIds;
@override@JsonKey() List<String> get profileIds {
  if (_profileIds is EqualUnmodifiableListView) return _profileIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_profileIds);
}


/// Create a copy of WardrobeUnknownLocationsResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeUnknownLocationsResponseCopyWith<_WardrobeUnknownLocationsResponse> get copyWith => __$WardrobeUnknownLocationsResponseCopyWithImpl<_WardrobeUnknownLocationsResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeUnknownLocationsResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeUnknownLocationsResponse&&const DeepCollectionEquality().equals(other.items, _items)&&const DeepCollectionEquality().equals(other.itemIds, _itemIds)&&const DeepCollectionEquality().equals(other.profileIds, _profileIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_itemIds),const DeepCollectionEquality().hash(_profileIds));
}

@override
String toString() {
    return 'WardrobeUnknownLocationsResponse(items: $items, itemIds: $itemIds, profileIds: $profileIds)';
}


}

/// @nodoc
abstract mixin class _$WardrobeUnknownLocationsResponseCopyWith<$Res> implements $WardrobeUnknownLocationsResponseCopyWith<$Res> {
  factory _$WardrobeUnknownLocationsResponseCopyWith(_WardrobeUnknownLocationsResponse value, $Res Function(_WardrobeUnknownLocationsResponse) _then) = __$WardrobeUnknownLocationsResponseCopyWithImpl;
@override @useResult
$Res call({
 List<WardrobeUnknownLocationItem> items, List<String> itemIds, List<String> profileIds
});




}
/// @nodoc
class __$WardrobeUnknownLocationsResponseCopyWithImpl<$Res>
    implements _$WardrobeUnknownLocationsResponseCopyWith<$Res> {
  __$WardrobeUnknownLocationsResponseCopyWithImpl(this._self, this._then);

  final _WardrobeUnknownLocationsResponse _self;
  final $Res Function(_WardrobeUnknownLocationsResponse) _then;

/// Create a copy of WardrobeUnknownLocationsResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? itemIds = null,Object? profileIds = null,}) {
  return _then(_WardrobeUnknownLocationsResponse(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<WardrobeUnknownLocationItem>,itemIds: null == itemIds ? _self._itemIds : itemIds // ignore: cast_nullable_to_non_nullable
as List<String>,profileIds: null == profileIds ? _self._profileIds : profileIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$WardrobeBulkRequest {

 String get op; List<String> get itemIds; Map<String, dynamic>? get args;
/// Create a copy of WardrobeBulkRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeBulkRequestCopyWith<WardrobeBulkRequest> get copyWith => _$WardrobeBulkRequestCopyWithImpl<WardrobeBulkRequest>(this as WardrobeBulkRequest, _$identity);

  /// Serializes this WardrobeBulkRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeBulkRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeBulkRequest&&(identical(other.op, _this.op) || other.op == _this.op)&&const DeepCollectionEquality().equals(other.itemIds, _this.itemIds)&&const DeepCollectionEquality().equals(other.args, _this.args));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeBulkRequest;
  return Object.hash(runtimeType,_this.op,const DeepCollectionEquality().hash(_this.itemIds),const DeepCollectionEquality().hash(_this.args));
}

@override
String toString() {
  final _this = this as WardrobeBulkRequest;
  return 'WardrobeBulkRequest(op: ${_this.op}, itemIds: ${_this.itemIds}, args: ${_this.args})';
}


}

/// @nodoc
abstract mixin class $WardrobeBulkRequestCopyWith<$Res>  {
  factory $WardrobeBulkRequestCopyWith(WardrobeBulkRequest value, $Res Function(WardrobeBulkRequest) _then) = _$WardrobeBulkRequestCopyWithImpl;
@useResult
$Res call({
 String op, List<String> itemIds, Map<String, dynamic>? args
});




}
/// @nodoc
class _$WardrobeBulkRequestCopyWithImpl<$Res>
    implements $WardrobeBulkRequestCopyWith<$Res> {
  _$WardrobeBulkRequestCopyWithImpl(this._self, this._then);

  final WardrobeBulkRequest _self;
  final $Res Function(WardrobeBulkRequest) _then;

/// Create a copy of WardrobeBulkRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? op = null,Object? itemIds = null,Object? args = freezed,}) {
  return _then(WardrobeBulkRequest(
op: null == op ? _self.op : op // ignore: cast_nullable_to_non_nullable
as String,itemIds: null == itemIds ? _self.itemIds : itemIds // ignore: cast_nullable_to_non_nullable
as List<String>,args: freezed == args ? _self.args : args // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeBulkRequest].
extension WardrobeBulkRequestPatterns on WardrobeBulkRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeBulkRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeBulkRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeBulkRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeBulkRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeBulkRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeBulkRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String op,  List<String> itemIds,  Map<String, dynamic>? args)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeBulkRequest() when $default != null:
return $default(_that.op,_that.itemIds,_that.args);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String op,  List<String> itemIds,  Map<String, dynamic>? args)  $default,) {final _that = this;
switch (_that) {
case _WardrobeBulkRequest():
return $default(_that.op,_that.itemIds,_that.args);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String op,  List<String> itemIds,  Map<String, dynamic>? args)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeBulkRequest() when $default != null:
return $default(_that.op,_that.itemIds,_that.args);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeBulkRequest implements WardrobeBulkRequest {
  const _WardrobeBulkRequest({required this.op, required  List<String> itemIds,  Map<String, dynamic>? args}): _itemIds = itemIds,_args = args;
  factory _WardrobeBulkRequest.fromJson(Map<String, dynamic> json) => _$WardrobeBulkRequestFromJson(json);

@override final  String op;
 final  List<String> _itemIds;
@override List<String> get itemIds {
  if (_itemIds is EqualUnmodifiableListView) return _itemIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_itemIds);
}

 final  Map<String, dynamic>? _args;
@override Map<String, dynamic>? get args {
  final value = _args;
  if (value == null) return null;
  if (_args is EqualUnmodifiableMapView) return _args;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of WardrobeBulkRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeBulkRequestCopyWith<_WardrobeBulkRequest> get copyWith => __$WardrobeBulkRequestCopyWithImpl<_WardrobeBulkRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeBulkRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeBulkRequest&&(identical(other.op, op) || other.op == op)&&const DeepCollectionEquality().equals(other.itemIds, _itemIds)&&const DeepCollectionEquality().equals(other.args, _args));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,op,const DeepCollectionEquality().hash(_itemIds),const DeepCollectionEquality().hash(_args));
}

@override
String toString() {
    return 'WardrobeBulkRequest(op: $op, itemIds: $itemIds, args: $args)';
}


}

/// @nodoc
abstract mixin class _$WardrobeBulkRequestCopyWith<$Res> implements $WardrobeBulkRequestCopyWith<$Res> {
  factory _$WardrobeBulkRequestCopyWith(_WardrobeBulkRequest value, $Res Function(_WardrobeBulkRequest) _then) = __$WardrobeBulkRequestCopyWithImpl;
@override @useResult
$Res call({
 String op, List<String> itemIds, Map<String, dynamic>? args
});




}
/// @nodoc
class __$WardrobeBulkRequestCopyWithImpl<$Res>
    implements _$WardrobeBulkRequestCopyWith<$Res> {
  __$WardrobeBulkRequestCopyWithImpl(this._self, this._then);

  final _WardrobeBulkRequest _self;
  final $Res Function(_WardrobeBulkRequest) _then;

/// Create a copy of WardrobeBulkRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? op = null,Object? itemIds = null,Object? args = freezed,}) {
  return _then(_WardrobeBulkRequest(
op: null == op ? _self.op : op // ignore: cast_nullable_to_non_nullable
as String,itemIds: null == itemIds ? _self._itemIds : itemIds // ignore: cast_nullable_to_non_nullable
as List<String>,args: freezed == args ? _self._args : args // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}


/// @nodoc
mixin _$WardrobeBulkIssue {

 String get itemId; String get reason;
/// Create a copy of WardrobeBulkIssue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeBulkIssueCopyWith<WardrobeBulkIssue> get copyWith => _$WardrobeBulkIssueCopyWithImpl<WardrobeBulkIssue>(this as WardrobeBulkIssue, _$identity);

  /// Serializes this WardrobeBulkIssue to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeBulkIssue;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeBulkIssue&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeBulkIssue;
  return Object.hash(runtimeType,_this.itemId,_this.reason);
}

@override
String toString() {
  final _this = this as WardrobeBulkIssue;
  return 'WardrobeBulkIssue(itemId: ${_this.itemId}, reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $WardrobeBulkIssueCopyWith<$Res>  {
  factory $WardrobeBulkIssueCopyWith(WardrobeBulkIssue value, $Res Function(WardrobeBulkIssue) _then) = _$WardrobeBulkIssueCopyWithImpl;
@useResult
$Res call({
 String itemId, String reason
});




}
/// @nodoc
class _$WardrobeBulkIssueCopyWithImpl<$Res>
    implements $WardrobeBulkIssueCopyWith<$Res> {
  _$WardrobeBulkIssueCopyWithImpl(this._self, this._then);

  final WardrobeBulkIssue _self;
  final $Res Function(WardrobeBulkIssue) _then;

/// Create a copy of WardrobeBulkIssue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? reason = null,}) {
  return _then(WardrobeBulkIssue(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeBulkIssue].
extension WardrobeBulkIssuePatterns on WardrobeBulkIssue {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeBulkIssue value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeBulkIssue() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeBulkIssue value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeBulkIssue():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeBulkIssue value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeBulkIssue() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String itemId,  String reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeBulkIssue() when $default != null:
return $default(_that.itemId,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String itemId,  String reason)  $default,) {final _that = this;
switch (_that) {
case _WardrobeBulkIssue():
return $default(_that.itemId,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String itemId,  String reason)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeBulkIssue() when $default != null:
return $default(_that.itemId,_that.reason);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeBulkIssue implements WardrobeBulkIssue {
  const _WardrobeBulkIssue({required this.itemId, required this.reason});
  factory _WardrobeBulkIssue.fromJson(Map<String, dynamic> json) => _$WardrobeBulkIssueFromJson(json);

@override final  String itemId;
@override final  String reason;

/// Create a copy of WardrobeBulkIssue
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeBulkIssueCopyWith<_WardrobeBulkIssue> get copyWith => __$WardrobeBulkIssueCopyWithImpl<_WardrobeBulkIssue>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeBulkIssueToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeBulkIssue&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId,reason);
}

@override
String toString() {
    return 'WardrobeBulkIssue(itemId: $itemId, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$WardrobeBulkIssueCopyWith<$Res> implements $WardrobeBulkIssueCopyWith<$Res> {
  factory _$WardrobeBulkIssueCopyWith(_WardrobeBulkIssue value, $Res Function(_WardrobeBulkIssue) _then) = __$WardrobeBulkIssueCopyWithImpl;
@override @useResult
$Res call({
 String itemId, String reason
});




}
/// @nodoc
class __$WardrobeBulkIssueCopyWithImpl<$Res>
    implements _$WardrobeBulkIssueCopyWith<$Res> {
  __$WardrobeBulkIssueCopyWithImpl(this._self, this._then);

  final _WardrobeBulkIssue _self;
  final $Res Function(_WardrobeBulkIssue) _then;

/// Create a copy of WardrobeBulkIssue
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? reason = null,}) {
  return _then(_WardrobeBulkIssue(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardrobeBulkResult {

 List<String> get applied; List<WardrobeBulkIssue> get skipped; List<WardrobeBulkIssue> get errors; String? get undoId;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get undoExpiresAt;
/// Create a copy of WardrobeBulkResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeBulkResultCopyWith<WardrobeBulkResult> get copyWith => _$WardrobeBulkResultCopyWithImpl<WardrobeBulkResult>(this as WardrobeBulkResult, _$identity);

  /// Serializes this WardrobeBulkResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeBulkResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeBulkResult&&const DeepCollectionEquality().equals(other.applied, _this.applied)&&const DeepCollectionEquality().equals(other.skipped, _this.skipped)&&const DeepCollectionEquality().equals(other.errors, _this.errors)&&(identical(other.undoId, _this.undoId) || other.undoId == _this.undoId)&&(identical(other.undoExpiresAt, _this.undoExpiresAt) || other.undoExpiresAt == _this.undoExpiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeBulkResult;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.applied),const DeepCollectionEquality().hash(_this.skipped),const DeepCollectionEquality().hash(_this.errors),_this.undoId,_this.undoExpiresAt);
}

@override
String toString() {
  final _this = this as WardrobeBulkResult;
  return 'WardrobeBulkResult(applied: ${_this.applied}, skipped: ${_this.skipped}, errors: ${_this.errors}, undoId: ${_this.undoId}, undoExpiresAt: ${_this.undoExpiresAt})';
}


}

/// @nodoc
abstract mixin class $WardrobeBulkResultCopyWith<$Res>  {
  factory $WardrobeBulkResultCopyWith(WardrobeBulkResult value, $Res Function(WardrobeBulkResult) _then) = _$WardrobeBulkResultCopyWithImpl;
@useResult
$Res call({
 List<String> applied, List<WardrobeBulkIssue> skipped, List<WardrobeBulkIssue> errors, String? undoId,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? undoExpiresAt
});




}
/// @nodoc
class _$WardrobeBulkResultCopyWithImpl<$Res>
    implements $WardrobeBulkResultCopyWith<$Res> {
  _$WardrobeBulkResultCopyWithImpl(this._self, this._then);

  final WardrobeBulkResult _self;
  final $Res Function(WardrobeBulkResult) _then;

/// Create a copy of WardrobeBulkResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? applied = null,Object? skipped = null,Object? errors = null,Object? undoId = freezed,Object? undoExpiresAt = freezed,}) {
  return _then(WardrobeBulkResult(
applied: null == applied ? _self.applied : applied // ignore: cast_nullable_to_non_nullable
as List<String>,skipped: null == skipped ? _self.skipped : skipped // ignore: cast_nullable_to_non_nullable
as List<WardrobeBulkIssue>,errors: null == errors ? _self.errors : errors // ignore: cast_nullable_to_non_nullable
as List<WardrobeBulkIssue>,undoId: freezed == undoId ? _self.undoId : undoId // ignore: cast_nullable_to_non_nullable
as String?,undoExpiresAt: freezed == undoExpiresAt ? _self.undoExpiresAt : undoExpiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeBulkResult].
extension WardrobeBulkResultPatterns on WardrobeBulkResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeBulkResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeBulkResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeBulkResult value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeBulkResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeBulkResult value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeBulkResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> applied,  List<WardrobeBulkIssue> skipped,  List<WardrobeBulkIssue> errors,  String? undoId, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? undoExpiresAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeBulkResult() when $default != null:
return $default(_that.applied,_that.skipped,_that.errors,_that.undoId,_that.undoExpiresAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> applied,  List<WardrobeBulkIssue> skipped,  List<WardrobeBulkIssue> errors,  String? undoId, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? undoExpiresAt)  $default,) {final _that = this;
switch (_that) {
case _WardrobeBulkResult():
return $default(_that.applied,_that.skipped,_that.errors,_that.undoId,_that.undoExpiresAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> applied,  List<WardrobeBulkIssue> skipped,  List<WardrobeBulkIssue> errors,  String? undoId, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? undoExpiresAt)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeBulkResult() when $default != null:
return $default(_that.applied,_that.skipped,_that.errors,_that.undoId,_that.undoExpiresAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeBulkResult extends WardrobeBulkResult {
  const _WardrobeBulkResult({ List<String> applied = const <String>[],  List<WardrobeBulkIssue> skipped = const <WardrobeBulkIssue>[],  List<WardrobeBulkIssue> errors = const <WardrobeBulkIssue>[], this.undoId, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.undoExpiresAt}): _applied = applied,_skipped = skipped,_errors = errors,super._();
  factory _WardrobeBulkResult.fromJson(Map<String, dynamic> json) => _$WardrobeBulkResultFromJson(json);

 final  List<String> _applied;
@override@JsonKey() List<String> get applied {
  if (_applied is EqualUnmodifiableListView) return _applied;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_applied);
}

 final  List<WardrobeBulkIssue> _skipped;
@override@JsonKey() List<WardrobeBulkIssue> get skipped {
  if (_skipped is EqualUnmodifiableListView) return _skipped;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_skipped);
}

 final  List<WardrobeBulkIssue> _errors;
@override@JsonKey() List<WardrobeBulkIssue> get errors {
  if (_errors is EqualUnmodifiableListView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_errors);
}

@override final  String? undoId;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? undoExpiresAt;

/// Create a copy of WardrobeBulkResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeBulkResultCopyWith<_WardrobeBulkResult> get copyWith => __$WardrobeBulkResultCopyWithImpl<_WardrobeBulkResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeBulkResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeBulkResult&&const DeepCollectionEquality().equals(other.applied, _applied)&&const DeepCollectionEquality().equals(other.skipped, _skipped)&&const DeepCollectionEquality().equals(other.errors, _errors)&&(identical(other.undoId, undoId) || other.undoId == undoId)&&(identical(other.undoExpiresAt, undoExpiresAt) || other.undoExpiresAt == undoExpiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_applied),const DeepCollectionEquality().hash(_skipped),const DeepCollectionEquality().hash(_errors),undoId,undoExpiresAt);
}

@override
String toString() {
    return 'WardrobeBulkResult(applied: $applied, skipped: $skipped, errors: $errors, undoId: $undoId, undoExpiresAt: $undoExpiresAt)';
}


}

/// @nodoc
abstract mixin class _$WardrobeBulkResultCopyWith<$Res> implements $WardrobeBulkResultCopyWith<$Res> {
  factory _$WardrobeBulkResultCopyWith(_WardrobeBulkResult value, $Res Function(_WardrobeBulkResult) _then) = __$WardrobeBulkResultCopyWithImpl;
@override @useResult
$Res call({
 List<String> applied, List<WardrobeBulkIssue> skipped, List<WardrobeBulkIssue> errors, String? undoId,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? undoExpiresAt
});




}
/// @nodoc
class __$WardrobeBulkResultCopyWithImpl<$Res>
    implements _$WardrobeBulkResultCopyWith<$Res> {
  __$WardrobeBulkResultCopyWithImpl(this._self, this._then);

  final _WardrobeBulkResult _self;
  final $Res Function(_WardrobeBulkResult) _then;

/// Create a copy of WardrobeBulkResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? applied = null,Object? skipped = null,Object? errors = null,Object? undoId = freezed,Object? undoExpiresAt = freezed,}) {
  return _then(_WardrobeBulkResult(
applied: null == applied ? _self._applied : applied // ignore: cast_nullable_to_non_nullable
as List<String>,skipped: null == skipped ? _self._skipped : skipped // ignore: cast_nullable_to_non_nullable
as List<WardrobeBulkIssue>,errors: null == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as List<WardrobeBulkIssue>,undoId: freezed == undoId ? _self.undoId : undoId // ignore: cast_nullable_to_non_nullable
as String?,undoExpiresAt: freezed == undoExpiresAt ? _self.undoExpiresAt : undoExpiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$WardrobeSearchFilterValue {

 String get op; Object? get value; List<Object?>? get values;
/// Create a copy of WardrobeSearchFilterValue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeSearchFilterValueCopyWith<WardrobeSearchFilterValue> get copyWith => _$WardrobeSearchFilterValueCopyWithImpl<WardrobeSearchFilterValue>(this as WardrobeSearchFilterValue, _$identity);

  /// Serializes this WardrobeSearchFilterValue to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeSearchFilterValue;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeSearchFilterValue&&(identical(other.op, _this.op) || other.op == _this.op)&&const DeepCollectionEquality().equals(other.value, _this.value)&&const DeepCollectionEquality().equals(other.values, _this.values));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeSearchFilterValue;
  return Object.hash(runtimeType,_this.op,const DeepCollectionEquality().hash(_this.value),const DeepCollectionEquality().hash(_this.values));
}

@override
String toString() {
  final _this = this as WardrobeSearchFilterValue;
  return 'WardrobeSearchFilterValue(op: ${_this.op}, value: ${_this.value}, values: ${_this.values})';
}


}

/// @nodoc
abstract mixin class $WardrobeSearchFilterValueCopyWith<$Res>  {
  factory $WardrobeSearchFilterValueCopyWith(WardrobeSearchFilterValue value, $Res Function(WardrobeSearchFilterValue) _then) = _$WardrobeSearchFilterValueCopyWithImpl;
@useResult
$Res call({
 String op, Object? value, List<Object?>? values
});




}
/// @nodoc
class _$WardrobeSearchFilterValueCopyWithImpl<$Res>
    implements $WardrobeSearchFilterValueCopyWith<$Res> {
  _$WardrobeSearchFilterValueCopyWithImpl(this._self, this._then);

  final WardrobeSearchFilterValue _self;
  final $Res Function(WardrobeSearchFilterValue) _then;

/// Create a copy of WardrobeSearchFilterValue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? op = null,Object? value = freezed,Object? values = freezed,}) {
  return _then(WardrobeSearchFilterValue(
op: null == op ? _self.op : op // ignore: cast_nullable_to_non_nullable
as String,value: freezed == value ? _self.value : value ,values: freezed == values ? _self.values : values // ignore: cast_nullable_to_non_nullable
as List<Object?>?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeSearchFilterValue].
extension WardrobeSearchFilterValuePatterns on WardrobeSearchFilterValue {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeSearchFilterValue value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeSearchFilterValue() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeSearchFilterValue value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeSearchFilterValue():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeSearchFilterValue value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeSearchFilterValue() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String op,  Object? value,  List<Object?>? values)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeSearchFilterValue() when $default != null:
return $default(_that.op,_that.value,_that.values);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String op,  Object? value,  List<Object?>? values)  $default,) {final _that = this;
switch (_that) {
case _WardrobeSearchFilterValue():
return $default(_that.op,_that.value,_that.values);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String op,  Object? value,  List<Object?>? values)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeSearchFilterValue() when $default != null:
return $default(_that.op,_that.value,_that.values);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeSearchFilterValue implements WardrobeSearchFilterValue {
  const _WardrobeSearchFilterValue({required this.op, this.value,  List<Object?>? values}): _values = values;
  factory _WardrobeSearchFilterValue.fromJson(Map<String, dynamic> json) => _$WardrobeSearchFilterValueFromJson(json);

@override final  String op;
@override final  Object? value;
 final  List<Object?>? _values;
@override List<Object?>? get values {
  final value = _values;
  if (value == null) return null;
  if (_values is EqualUnmodifiableListView) return _values;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of WardrobeSearchFilterValue
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeSearchFilterValueCopyWith<_WardrobeSearchFilterValue> get copyWith => __$WardrobeSearchFilterValueCopyWithImpl<_WardrobeSearchFilterValue>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeSearchFilterValueToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeSearchFilterValue&&(identical(other.op, op) || other.op == op)&&const DeepCollectionEquality().equals(other.value, value)&&const DeepCollectionEquality().equals(other.values, _values));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,op,const DeepCollectionEquality().hash(value),const DeepCollectionEquality().hash(_values));
}

@override
String toString() {
    return 'WardrobeSearchFilterValue(op: $op, value: $value, values: $values)';
}


}

/// @nodoc
abstract mixin class _$WardrobeSearchFilterValueCopyWith<$Res> implements $WardrobeSearchFilterValueCopyWith<$Res> {
  factory _$WardrobeSearchFilterValueCopyWith(_WardrobeSearchFilterValue value, $Res Function(_WardrobeSearchFilterValue) _then) = __$WardrobeSearchFilterValueCopyWithImpl;
@override @useResult
$Res call({
 String op, Object? value, List<Object?>? values
});




}
/// @nodoc
class __$WardrobeSearchFilterValueCopyWithImpl<$Res>
    implements _$WardrobeSearchFilterValueCopyWith<$Res> {
  __$WardrobeSearchFilterValueCopyWithImpl(this._self, this._then);

  final _WardrobeSearchFilterValue _self;
  final $Res Function(_WardrobeSearchFilterValue) _then;

/// Create a copy of WardrobeSearchFilterValue
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? op = null,Object? value = freezed,Object? values = freezed,}) {
  return _then(_WardrobeSearchFilterValue(
op: null == op ? _self.op : op // ignore: cast_nullable_to_non_nullable
as String,value: freezed == value ? _self.value : value ,values: freezed == values ? _self._values : values // ignore: cast_nullable_to_non_nullable
as List<Object?>?,
  ));
}


}


/// @nodoc
mixin _$WardrobeSearchSort {

 String? get field; String? get direction;
/// Create a copy of WardrobeSearchSort
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeSearchSortCopyWith<WardrobeSearchSort> get copyWith => _$WardrobeSearchSortCopyWithImpl<WardrobeSearchSort>(this as WardrobeSearchSort, _$identity);

  /// Serializes this WardrobeSearchSort to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeSearchSort;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeSearchSort&&(identical(other.field, _this.field) || other.field == _this.field)&&(identical(other.direction, _this.direction) || other.direction == _this.direction));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeSearchSort;
  return Object.hash(runtimeType,_this.field,_this.direction);
}

@override
String toString() {
  final _this = this as WardrobeSearchSort;
  return 'WardrobeSearchSort(field: ${_this.field}, direction: ${_this.direction})';
}


}

/// @nodoc
abstract mixin class $WardrobeSearchSortCopyWith<$Res>  {
  factory $WardrobeSearchSortCopyWith(WardrobeSearchSort value, $Res Function(WardrobeSearchSort) _then) = _$WardrobeSearchSortCopyWithImpl;
@useResult
$Res call({
 String? field, String? direction
});




}
/// @nodoc
class _$WardrobeSearchSortCopyWithImpl<$Res>
    implements $WardrobeSearchSortCopyWith<$Res> {
  _$WardrobeSearchSortCopyWithImpl(this._self, this._then);

  final WardrobeSearchSort _self;
  final $Res Function(WardrobeSearchSort) _then;

/// Create a copy of WardrobeSearchSort
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? field = freezed,Object? direction = freezed,}) {
  return _then(WardrobeSearchSort(
field: freezed == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String?,direction: freezed == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeSearchSort].
extension WardrobeSearchSortPatterns on WardrobeSearchSort {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeSearchSort value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeSearchSort() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeSearchSort value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeSearchSort():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeSearchSort value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeSearchSort() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? field,  String? direction)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeSearchSort() when $default != null:
return $default(_that.field,_that.direction);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? field,  String? direction)  $default,) {final _that = this;
switch (_that) {
case _WardrobeSearchSort():
return $default(_that.field,_that.direction);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? field,  String? direction)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeSearchSort() when $default != null:
return $default(_that.field,_that.direction);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeSearchSort implements WardrobeSearchSort {
  const _WardrobeSearchSort({this.field, this.direction});
  factory _WardrobeSearchSort.fromJson(Map<String, dynamic> json) => _$WardrobeSearchSortFromJson(json);

@override final  String? field;
@override final  String? direction;

/// Create a copy of WardrobeSearchSort
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeSearchSortCopyWith<_WardrobeSearchSort> get copyWith => __$WardrobeSearchSortCopyWithImpl<_WardrobeSearchSort>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeSearchSortToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeSearchSort&&(identical(other.field, field) || other.field == field)&&(identical(other.direction, direction) || other.direction == direction));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,field,direction);
}

@override
String toString() {
    return 'WardrobeSearchSort(field: $field, direction: $direction)';
}


}

/// @nodoc
abstract mixin class _$WardrobeSearchSortCopyWith<$Res> implements $WardrobeSearchSortCopyWith<$Res> {
  factory _$WardrobeSearchSortCopyWith(_WardrobeSearchSort value, $Res Function(_WardrobeSearchSort) _then) = __$WardrobeSearchSortCopyWithImpl;
@override @useResult
$Res call({
 String? field, String? direction
});




}
/// @nodoc
class __$WardrobeSearchSortCopyWithImpl<$Res>
    implements _$WardrobeSearchSortCopyWith<$Res> {
  __$WardrobeSearchSortCopyWithImpl(this._self, this._then);

  final _WardrobeSearchSort _self;
  final $Res Function(_WardrobeSearchSort) _then;

/// Create a copy of WardrobeSearchSort
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? field = freezed,Object? direction = freezed,}) {
  return _then(_WardrobeSearchSort(
field: freezed == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String?,direction: freezed == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WardrobeSearchRequest {

 String? get query; Map<String, WardrobeSearchFilterValue>? get filters; WardrobeSearchSort? get sort; int? get limit; String? get cursor;
/// Create a copy of WardrobeSearchRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeSearchRequestCopyWith<WardrobeSearchRequest> get copyWith => _$WardrobeSearchRequestCopyWithImpl<WardrobeSearchRequest>(this as WardrobeSearchRequest, _$identity);

  /// Serializes this WardrobeSearchRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeSearchRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeSearchRequest&&(identical(other.query, _this.query) || other.query == _this.query)&&const DeepCollectionEquality().equals(other.filters, _this.filters)&&(identical(other.sort, _this.sort) || other.sort == _this.sort)&&(identical(other.limit, _this.limit) || other.limit == _this.limit)&&(identical(other.cursor, _this.cursor) || other.cursor == _this.cursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeSearchRequest;
  return Object.hash(runtimeType,_this.query,const DeepCollectionEquality().hash(_this.filters),_this.sort,_this.limit,_this.cursor);
}

@override
String toString() {
  final _this = this as WardrobeSearchRequest;
  return 'WardrobeSearchRequest(query: ${_this.query}, filters: ${_this.filters}, sort: ${_this.sort}, limit: ${_this.limit}, cursor: ${_this.cursor})';
}


}

/// @nodoc
abstract mixin class $WardrobeSearchRequestCopyWith<$Res>  {
  factory $WardrobeSearchRequestCopyWith(WardrobeSearchRequest value, $Res Function(WardrobeSearchRequest) _then) = _$WardrobeSearchRequestCopyWithImpl;
@useResult
$Res call({
 String? query, Map<String, WardrobeSearchFilterValue>? filters, WardrobeSearchSort? sort, int? limit, String? cursor
});


$WardrobeSearchSortCopyWith<$Res>? get sort;

}
/// @nodoc
class _$WardrobeSearchRequestCopyWithImpl<$Res>
    implements $WardrobeSearchRequestCopyWith<$Res> {
  _$WardrobeSearchRequestCopyWithImpl(this._self, this._then);

  final WardrobeSearchRequest _self;
  final $Res Function(WardrobeSearchRequest) _then;

/// Create a copy of WardrobeSearchRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? query = freezed,Object? filters = freezed,Object? sort = freezed,Object? limit = freezed,Object? cursor = freezed,}) {
  return _then(WardrobeSearchRequest(
query: freezed == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String?,filters: freezed == filters ? _self.filters : filters // ignore: cast_nullable_to_non_nullable
as Map<String, WardrobeSearchFilterValue>?,sort: freezed == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as WardrobeSearchSort?,limit: freezed == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int?,cursor: freezed == cursor ? _self.cursor : cursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of WardrobeSearchRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeSearchSortCopyWith<$Res>? get sort {
    if (_self.sort == null) {
    return null;
  }

  return $WardrobeSearchSortCopyWith<$Res>(_self.sort!, (value) {
    return _then(_self.copyWith(sort: value));
  });
}
}


/// Adds pattern-matching-related methods to [WardrobeSearchRequest].
extension WardrobeSearchRequestPatterns on WardrobeSearchRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeSearchRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeSearchRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeSearchRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeSearchRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeSearchRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeSearchRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? query,  Map<String, WardrobeSearchFilterValue>? filters,  WardrobeSearchSort? sort,  int? limit,  String? cursor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeSearchRequest() when $default != null:
return $default(_that.query,_that.filters,_that.sort,_that.limit,_that.cursor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? query,  Map<String, WardrobeSearchFilterValue>? filters,  WardrobeSearchSort? sort,  int? limit,  String? cursor)  $default,) {final _that = this;
switch (_that) {
case _WardrobeSearchRequest():
return $default(_that.query,_that.filters,_that.sort,_that.limit,_that.cursor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? query,  Map<String, WardrobeSearchFilterValue>? filters,  WardrobeSearchSort? sort,  int? limit,  String? cursor)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeSearchRequest() when $default != null:
return $default(_that.query,_that.filters,_that.sort,_that.limit,_that.cursor);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeSearchRequest implements WardrobeSearchRequest {
  const _WardrobeSearchRequest({this.query,  Map<String, WardrobeSearchFilterValue>? filters, this.sort, this.limit, this.cursor}): _filters = filters;
  factory _WardrobeSearchRequest.fromJson(Map<String, dynamic> json) => _$WardrobeSearchRequestFromJson(json);

@override final  String? query;
 final  Map<String, WardrobeSearchFilterValue>? _filters;
@override Map<String, WardrobeSearchFilterValue>? get filters {
  final value = _filters;
  if (value == null) return null;
  if (_filters is EqualUnmodifiableMapView) return _filters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override final  WardrobeSearchSort? sort;
@override final  int? limit;
@override final  String? cursor;

/// Create a copy of WardrobeSearchRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeSearchRequestCopyWith<_WardrobeSearchRequest> get copyWith => __$WardrobeSearchRequestCopyWithImpl<_WardrobeSearchRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeSearchRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeSearchRequest&&(identical(other.query, query) || other.query == query)&&const DeepCollectionEquality().equals(other.filters, _filters)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.cursor, cursor) || other.cursor == cursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,query,const DeepCollectionEquality().hash(_filters),sort,limit,cursor);
}

@override
String toString() {
    return 'WardrobeSearchRequest(query: $query, filters: $filters, sort: $sort, limit: $limit, cursor: $cursor)';
}


}

/// @nodoc
abstract mixin class _$WardrobeSearchRequestCopyWith<$Res> implements $WardrobeSearchRequestCopyWith<$Res> {
  factory _$WardrobeSearchRequestCopyWith(_WardrobeSearchRequest value, $Res Function(_WardrobeSearchRequest) _then) = __$WardrobeSearchRequestCopyWithImpl;
@override @useResult
$Res call({
 String? query, Map<String, WardrobeSearchFilterValue>? filters, WardrobeSearchSort? sort, int? limit, String? cursor
});


@override $WardrobeSearchSortCopyWith<$Res>? get sort;

}
/// @nodoc
class __$WardrobeSearchRequestCopyWithImpl<$Res>
    implements _$WardrobeSearchRequestCopyWith<$Res> {
  __$WardrobeSearchRequestCopyWithImpl(this._self, this._then);

  final _WardrobeSearchRequest _self;
  final $Res Function(_WardrobeSearchRequest) _then;

/// Create a copy of WardrobeSearchRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = freezed,Object? filters = freezed,Object? sort = freezed,Object? limit = freezed,Object? cursor = freezed,}) {
  return _then(_WardrobeSearchRequest(
query: freezed == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String?,filters: freezed == filters ? _self._filters : filters // ignore: cast_nullable_to_non_nullable
as Map<String, WardrobeSearchFilterValue>?,sort: freezed == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as WardrobeSearchSort?,limit: freezed == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int?,cursor: freezed == cursor ? _self.cursor : cursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of WardrobeSearchRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeSearchSortCopyWith<$Res>? get sort {
    if (_self.sort == null) {
    return null;
  }

  return $WardrobeSearchSortCopyWith<$Res>(_self.sort!, (value) {
    return _then(_self.copyWith(sort: value));
  });
}
}


/// @nodoc
mixin _$WardrobeSearchHit {

 String get itemId; String get name; String? get wardrobeType; String? get category; String? get primaryColor; double get score; String? get highlight;
/// Create a copy of WardrobeSearchHit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeSearchHitCopyWith<WardrobeSearchHit> get copyWith => _$WardrobeSearchHitCopyWithImpl<WardrobeSearchHit>(this as WardrobeSearchHit, _$identity);

  /// Serializes this WardrobeSearchHit to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeSearchHit;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeSearchHit&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.wardrobeType, _this.wardrobeType) || other.wardrobeType == _this.wardrobeType)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.primaryColor, _this.primaryColor) || other.primaryColor == _this.primaryColor)&&(identical(other.score, _this.score) || other.score == _this.score)&&(identical(other.highlight, _this.highlight) || other.highlight == _this.highlight));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeSearchHit;
  return Object.hash(runtimeType,_this.itemId,_this.name,_this.wardrobeType,_this.category,_this.primaryColor,_this.score,_this.highlight);
}

@override
String toString() {
  final _this = this as WardrobeSearchHit;
  return 'WardrobeSearchHit(itemId: ${_this.itemId}, name: ${_this.name}, wardrobeType: ${_this.wardrobeType}, category: ${_this.category}, primaryColor: ${_this.primaryColor}, score: ${_this.score}, highlight: ${_this.highlight})';
}


}

/// @nodoc
abstract mixin class $WardrobeSearchHitCopyWith<$Res>  {
  factory $WardrobeSearchHitCopyWith(WardrobeSearchHit value, $Res Function(WardrobeSearchHit) _then) = _$WardrobeSearchHitCopyWithImpl;
@useResult
$Res call({
 String itemId, String name, String? wardrobeType, String? category, String? primaryColor, double score, String? highlight
});




}
/// @nodoc
class _$WardrobeSearchHitCopyWithImpl<$Res>
    implements $WardrobeSearchHitCopyWith<$Res> {
  _$WardrobeSearchHitCopyWithImpl(this._self, this._then);

  final WardrobeSearchHit _self;
  final $Res Function(WardrobeSearchHit) _then;

/// Create a copy of WardrobeSearchHit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? name = null,Object? wardrobeType = freezed,Object? category = freezed,Object? primaryColor = freezed,Object? score = null,Object? highlight = freezed,}) {
  return _then(WardrobeSearchHit(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,wardrobeType: freezed == wardrobeType ? _self.wardrobeType : wardrobeType // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,primaryColor: freezed == primaryColor ? _self.primaryColor : primaryColor // ignore: cast_nullable_to_non_nullable
as String?,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,highlight: freezed == highlight ? _self.highlight : highlight // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeSearchHit].
extension WardrobeSearchHitPatterns on WardrobeSearchHit {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeSearchHit value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeSearchHit() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeSearchHit value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeSearchHit():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeSearchHit value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeSearchHit() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String itemId,  String name,  String? wardrobeType,  String? category,  String? primaryColor,  double score,  String? highlight)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeSearchHit() when $default != null:
return $default(_that.itemId,_that.name,_that.wardrobeType,_that.category,_that.primaryColor,_that.score,_that.highlight);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String itemId,  String name,  String? wardrobeType,  String? category,  String? primaryColor,  double score,  String? highlight)  $default,) {final _that = this;
switch (_that) {
case _WardrobeSearchHit():
return $default(_that.itemId,_that.name,_that.wardrobeType,_that.category,_that.primaryColor,_that.score,_that.highlight);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String itemId,  String name,  String? wardrobeType,  String? category,  String? primaryColor,  double score,  String? highlight)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeSearchHit() when $default != null:
return $default(_that.itemId,_that.name,_that.wardrobeType,_that.category,_that.primaryColor,_that.score,_that.highlight);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeSearchHit implements WardrobeSearchHit {
  const _WardrobeSearchHit({required this.itemId, required this.name, this.wardrobeType, this.category, this.primaryColor, this.score = 0, this.highlight});
  factory _WardrobeSearchHit.fromJson(Map<String, dynamic> json) => _$WardrobeSearchHitFromJson(json);

@override final  String itemId;
@override final  String name;
@override final  String? wardrobeType;
@override final  String? category;
@override final  String? primaryColor;
@override@JsonKey() final  double score;
@override final  String? highlight;

/// Create a copy of WardrobeSearchHit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeSearchHitCopyWith<_WardrobeSearchHit> get copyWith => __$WardrobeSearchHitCopyWithImpl<_WardrobeSearchHit>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeSearchHitToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeSearchHit&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.name, name) || other.name == name)&&(identical(other.wardrobeType, wardrobeType) || other.wardrobeType == wardrobeType)&&(identical(other.category, category) || other.category == category)&&(identical(other.primaryColor, primaryColor) || other.primaryColor == primaryColor)&&(identical(other.score, score) || other.score == score)&&(identical(other.highlight, highlight) || other.highlight == highlight));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId,name,wardrobeType,category,primaryColor,score,highlight);
}

@override
String toString() {
    return 'WardrobeSearchHit(itemId: $itemId, name: $name, wardrobeType: $wardrobeType, category: $category, primaryColor: $primaryColor, score: $score, highlight: $highlight)';
}


}

/// @nodoc
abstract mixin class _$WardrobeSearchHitCopyWith<$Res> implements $WardrobeSearchHitCopyWith<$Res> {
  factory _$WardrobeSearchHitCopyWith(_WardrobeSearchHit value, $Res Function(_WardrobeSearchHit) _then) = __$WardrobeSearchHitCopyWithImpl;
@override @useResult
$Res call({
 String itemId, String name, String? wardrobeType, String? category, String? primaryColor, double score, String? highlight
});




}
/// @nodoc
class __$WardrobeSearchHitCopyWithImpl<$Res>
    implements _$WardrobeSearchHitCopyWith<$Res> {
  __$WardrobeSearchHitCopyWithImpl(this._self, this._then);

  final _WardrobeSearchHit _self;
  final $Res Function(_WardrobeSearchHit) _then;

/// Create a copy of WardrobeSearchHit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? name = null,Object? wardrobeType = freezed,Object? category = freezed,Object? primaryColor = freezed,Object? score = null,Object? highlight = freezed,}) {
  return _then(_WardrobeSearchHit(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,wardrobeType: freezed == wardrobeType ? _self.wardrobeType : wardrobeType // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,primaryColor: freezed == primaryColor ? _self.primaryColor : primaryColor // ignore: cast_nullable_to_non_nullable
as String?,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,highlight: freezed == highlight ? _self.highlight : highlight // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WardrobeSearchResponse {

 List<WardrobeSearchHit> get hits; String? get nextCursor;
/// Create a copy of WardrobeSearchResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeSearchResponseCopyWith<WardrobeSearchResponse> get copyWith => _$WardrobeSearchResponseCopyWithImpl<WardrobeSearchResponse>(this as WardrobeSearchResponse, _$identity);

  /// Serializes this WardrobeSearchResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeSearchResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeSearchResponse&&const DeepCollectionEquality().equals(other.hits, _this.hits)&&(identical(other.nextCursor, _this.nextCursor) || other.nextCursor == _this.nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeSearchResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.hits),_this.nextCursor);
}

@override
String toString() {
  final _this = this as WardrobeSearchResponse;
  return 'WardrobeSearchResponse(hits: ${_this.hits}, nextCursor: ${_this.nextCursor})';
}


}

/// @nodoc
abstract mixin class $WardrobeSearchResponseCopyWith<$Res>  {
  factory $WardrobeSearchResponseCopyWith(WardrobeSearchResponse value, $Res Function(WardrobeSearchResponse) _then) = _$WardrobeSearchResponseCopyWithImpl;
@useResult
$Res call({
 List<WardrobeSearchHit> hits, String? nextCursor
});




}
/// @nodoc
class _$WardrobeSearchResponseCopyWithImpl<$Res>
    implements $WardrobeSearchResponseCopyWith<$Res> {
  _$WardrobeSearchResponseCopyWithImpl(this._self, this._then);

  final WardrobeSearchResponse _self;
  final $Res Function(WardrobeSearchResponse) _then;

/// Create a copy of WardrobeSearchResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? hits = null,Object? nextCursor = freezed,}) {
  return _then(WardrobeSearchResponse(
hits: null == hits ? _self.hits : hits // ignore: cast_nullable_to_non_nullable
as List<WardrobeSearchHit>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeSearchResponse].
extension WardrobeSearchResponsePatterns on WardrobeSearchResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeSearchResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeSearchResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeSearchResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeSearchResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeSearchResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeSearchResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WardrobeSearchHit> hits,  String? nextCursor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeSearchResponse() when $default != null:
return $default(_that.hits,_that.nextCursor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WardrobeSearchHit> hits,  String? nextCursor)  $default,) {final _that = this;
switch (_that) {
case _WardrobeSearchResponse():
return $default(_that.hits,_that.nextCursor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WardrobeSearchHit> hits,  String? nextCursor)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeSearchResponse() when $default != null:
return $default(_that.hits,_that.nextCursor);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeSearchResponse implements WardrobeSearchResponse {
  const _WardrobeSearchResponse({ List<WardrobeSearchHit> hits = const <WardrobeSearchHit>[], this.nextCursor}): _hits = hits;
  factory _WardrobeSearchResponse.fromJson(Map<String, dynamic> json) => _$WardrobeSearchResponseFromJson(json);

 final  List<WardrobeSearchHit> _hits;
@override@JsonKey() List<WardrobeSearchHit> get hits {
  if (_hits is EqualUnmodifiableListView) return _hits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_hits);
}

@override final  String? nextCursor;

/// Create a copy of WardrobeSearchResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeSearchResponseCopyWith<_WardrobeSearchResponse> get copyWith => __$WardrobeSearchResponseCopyWithImpl<_WardrobeSearchResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeSearchResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeSearchResponse&&const DeepCollectionEquality().equals(other.hits, _hits)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_hits),nextCursor);
}

@override
String toString() {
    return 'WardrobeSearchResponse(hits: $hits, nextCursor: $nextCursor)';
}


}

/// @nodoc
abstract mixin class _$WardrobeSearchResponseCopyWith<$Res> implements $WardrobeSearchResponseCopyWith<$Res> {
  factory _$WardrobeSearchResponseCopyWith(_WardrobeSearchResponse value, $Res Function(_WardrobeSearchResponse) _then) = __$WardrobeSearchResponseCopyWithImpl;
@override @useResult
$Res call({
 List<WardrobeSearchHit> hits, String? nextCursor
});




}
/// @nodoc
class __$WardrobeSearchResponseCopyWithImpl<$Res>
    implements _$WardrobeSearchResponseCopyWith<$Res> {
  __$WardrobeSearchResponseCopyWithImpl(this._self, this._then);

  final _WardrobeSearchResponse _self;
  final $Res Function(_WardrobeSearchResponse) _then;

/// Create a copy of WardrobeSearchResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hits = null,Object? nextCursor = freezed,}) {
  return _then(_WardrobeSearchResponse(
hits: null == hits ? _self._hits : hits // ignore: cast_nullable_to_non_nullable
as List<WardrobeSearchHit>,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WardrobeSavedView {

 String get id; String get userId; String get groupId; String get name; String? get icon; int get position; bool get pinned; Map<String, dynamic> get filterSpec; bool get isBuiltin;
/// Create a copy of WardrobeSavedView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeSavedViewCopyWith<WardrobeSavedView> get copyWith => _$WardrobeSavedViewCopyWithImpl<WardrobeSavedView>(this as WardrobeSavedView, _$identity);

  /// Serializes this WardrobeSavedView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeSavedView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeSavedView&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.pinned, _this.pinned) || other.pinned == _this.pinned)&&const DeepCollectionEquality().equals(other.filterSpec, _this.filterSpec)&&(identical(other.isBuiltin, _this.isBuiltin) || other.isBuiltin == _this.isBuiltin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeSavedView;
  return Object.hash(runtimeType,_this.id,_this.userId,_this.groupId,_this.name,_this.icon,_this.position,_this.pinned,const DeepCollectionEquality().hash(_this.filterSpec),_this.isBuiltin);
}

@override
String toString() {
  final _this = this as WardrobeSavedView;
  return 'WardrobeSavedView(id: ${_this.id}, userId: ${_this.userId}, groupId: ${_this.groupId}, name: ${_this.name}, icon: ${_this.icon}, position: ${_this.position}, pinned: ${_this.pinned}, filterSpec: ${_this.filterSpec}, isBuiltin: ${_this.isBuiltin})';
}


}

/// @nodoc
abstract mixin class $WardrobeSavedViewCopyWith<$Res>  {
  factory $WardrobeSavedViewCopyWith(WardrobeSavedView value, $Res Function(WardrobeSavedView) _then) = _$WardrobeSavedViewCopyWithImpl;
@useResult
$Res call({
 String id, String userId, String groupId, String name, String? icon, int position, bool pinned, Map<String, dynamic> filterSpec, bool isBuiltin
});




}
/// @nodoc
class _$WardrobeSavedViewCopyWithImpl<$Res>
    implements $WardrobeSavedViewCopyWith<$Res> {
  _$WardrobeSavedViewCopyWithImpl(this._self, this._then);

  final WardrobeSavedView _self;
  final $Res Function(WardrobeSavedView) _then;

/// Create a copy of WardrobeSavedView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? groupId = null,Object? name = null,Object? icon = freezed,Object? position = null,Object? pinned = null,Object? filterSpec = null,Object? isBuiltin = null,}) {
  return _then(WardrobeSavedView(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,pinned: null == pinned ? _self.pinned : pinned // ignore: cast_nullable_to_non_nullable
as bool,filterSpec: null == filterSpec ? _self.filterSpec : filterSpec // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,isBuiltin: null == isBuiltin ? _self.isBuiltin : isBuiltin // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeSavedView].
extension WardrobeSavedViewPatterns on WardrobeSavedView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeSavedView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeSavedView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeSavedView value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeSavedView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeSavedView value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeSavedView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String userId,  String groupId,  String name,  String? icon,  int position,  bool pinned,  Map<String, dynamic> filterSpec,  bool isBuiltin)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeSavedView() when $default != null:
return $default(_that.id,_that.userId,_that.groupId,_that.name,_that.icon,_that.position,_that.pinned,_that.filterSpec,_that.isBuiltin);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String userId,  String groupId,  String name,  String? icon,  int position,  bool pinned,  Map<String, dynamic> filterSpec,  bool isBuiltin)  $default,) {final _that = this;
switch (_that) {
case _WardrobeSavedView():
return $default(_that.id,_that.userId,_that.groupId,_that.name,_that.icon,_that.position,_that.pinned,_that.filterSpec,_that.isBuiltin);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String userId,  String groupId,  String name,  String? icon,  int position,  bool pinned,  Map<String, dynamic> filterSpec,  bool isBuiltin)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeSavedView() when $default != null:
return $default(_that.id,_that.userId,_that.groupId,_that.name,_that.icon,_that.position,_that.pinned,_that.filterSpec,_that.isBuiltin);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeSavedView implements WardrobeSavedView {
  const _WardrobeSavedView({required this.id, required this.userId, required this.groupId, required this.name, this.icon, this.position = 0, this.pinned = false,  Map<String, dynamic> filterSpec = const <String, dynamic>{}, this.isBuiltin = false}): _filterSpec = filterSpec;
  factory _WardrobeSavedView.fromJson(Map<String, dynamic> json) => _$WardrobeSavedViewFromJson(json);

@override final  String id;
@override final  String userId;
@override final  String groupId;
@override final  String name;
@override final  String? icon;
@override@JsonKey() final  int position;
@override@JsonKey() final  bool pinned;
 final  Map<String, dynamic> _filterSpec;
@override@JsonKey() Map<String, dynamic> get filterSpec {
  if (_filterSpec is EqualUnmodifiableMapView) return _filterSpec;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_filterSpec);
}

@override@JsonKey() final  bool isBuiltin;

/// Create a copy of WardrobeSavedView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeSavedViewCopyWith<_WardrobeSavedView> get copyWith => __$WardrobeSavedViewCopyWithImpl<_WardrobeSavedView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeSavedViewToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeSavedView&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.name, name) || other.name == name)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.position, position) || other.position == position)&&(identical(other.pinned, pinned) || other.pinned == pinned)&&const DeepCollectionEquality().equals(other.filterSpec, _filterSpec)&&(identical(other.isBuiltin, isBuiltin) || other.isBuiltin == isBuiltin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,userId,groupId,name,icon,position,pinned,const DeepCollectionEquality().hash(_filterSpec),isBuiltin);
}

@override
String toString() {
    return 'WardrobeSavedView(id: $id, userId: $userId, groupId: $groupId, name: $name, icon: $icon, position: $position, pinned: $pinned, filterSpec: $filterSpec, isBuiltin: $isBuiltin)';
}


}

/// @nodoc
abstract mixin class _$WardrobeSavedViewCopyWith<$Res> implements $WardrobeSavedViewCopyWith<$Res> {
  factory _$WardrobeSavedViewCopyWith(_WardrobeSavedView value, $Res Function(_WardrobeSavedView) _then) = __$WardrobeSavedViewCopyWithImpl;
@override @useResult
$Res call({
 String id, String userId, String groupId, String name, String? icon, int position, bool pinned, Map<String, dynamic> filterSpec, bool isBuiltin
});




}
/// @nodoc
class __$WardrobeSavedViewCopyWithImpl<$Res>
    implements _$WardrobeSavedViewCopyWith<$Res> {
  __$WardrobeSavedViewCopyWithImpl(this._self, this._then);

  final _WardrobeSavedView _self;
  final $Res Function(_WardrobeSavedView) _then;

/// Create a copy of WardrobeSavedView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? groupId = null,Object? name = null,Object? icon = freezed,Object? position = null,Object? pinned = null,Object? filterSpec = null,Object? isBuiltin = null,}) {
  return _then(_WardrobeSavedView(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,pinned: null == pinned ? _self.pinned : pinned // ignore: cast_nullable_to_non_nullable
as bool,filterSpec: null == filterSpec ? _self._filterSpec : filterSpec // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,isBuiltin: null == isBuiltin ? _self.isBuiltin : isBuiltin // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$WardrobeSavedViewCreateRequest {

 String get name; String? get icon; bool? get pinned; Map<String, dynamic>? get filterSpec;
/// Create a copy of WardrobeSavedViewCreateRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeSavedViewCreateRequestCopyWith<WardrobeSavedViewCreateRequest> get copyWith => _$WardrobeSavedViewCreateRequestCopyWithImpl<WardrobeSavedViewCreateRequest>(this as WardrobeSavedViewCreateRequest, _$identity);

  /// Serializes this WardrobeSavedViewCreateRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeSavedViewCreateRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeSavedViewCreateRequest&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.pinned, _this.pinned) || other.pinned == _this.pinned)&&const DeepCollectionEquality().equals(other.filterSpec, _this.filterSpec));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeSavedViewCreateRequest;
  return Object.hash(runtimeType,_this.name,_this.icon,_this.pinned,const DeepCollectionEquality().hash(_this.filterSpec));
}

@override
String toString() {
  final _this = this as WardrobeSavedViewCreateRequest;
  return 'WardrobeSavedViewCreateRequest(name: ${_this.name}, icon: ${_this.icon}, pinned: ${_this.pinned}, filterSpec: ${_this.filterSpec})';
}


}

/// @nodoc
abstract mixin class $WardrobeSavedViewCreateRequestCopyWith<$Res>  {
  factory $WardrobeSavedViewCreateRequestCopyWith(WardrobeSavedViewCreateRequest value, $Res Function(WardrobeSavedViewCreateRequest) _then) = _$WardrobeSavedViewCreateRequestCopyWithImpl;
@useResult
$Res call({
 String name, String? icon, bool? pinned, Map<String, dynamic>? filterSpec
});




}
/// @nodoc
class _$WardrobeSavedViewCreateRequestCopyWithImpl<$Res>
    implements $WardrobeSavedViewCreateRequestCopyWith<$Res> {
  _$WardrobeSavedViewCreateRequestCopyWithImpl(this._self, this._then);

  final WardrobeSavedViewCreateRequest _self;
  final $Res Function(WardrobeSavedViewCreateRequest) _then;

/// Create a copy of WardrobeSavedViewCreateRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? icon = freezed,Object? pinned = freezed,Object? filterSpec = freezed,}) {
  return _then(WardrobeSavedViewCreateRequest(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,pinned: freezed == pinned ? _self.pinned : pinned // ignore: cast_nullable_to_non_nullable
as bool?,filterSpec: freezed == filterSpec ? _self.filterSpec : filterSpec // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeSavedViewCreateRequest].
extension WardrobeSavedViewCreateRequestPatterns on WardrobeSavedViewCreateRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeSavedViewCreateRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeSavedViewCreateRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeSavedViewCreateRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeSavedViewCreateRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeSavedViewCreateRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeSavedViewCreateRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String? icon,  bool? pinned,  Map<String, dynamic>? filterSpec)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeSavedViewCreateRequest() when $default != null:
return $default(_that.name,_that.icon,_that.pinned,_that.filterSpec);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String? icon,  bool? pinned,  Map<String, dynamic>? filterSpec)  $default,) {final _that = this;
switch (_that) {
case _WardrobeSavedViewCreateRequest():
return $default(_that.name,_that.icon,_that.pinned,_that.filterSpec);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String? icon,  bool? pinned,  Map<String, dynamic>? filterSpec)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeSavedViewCreateRequest() when $default != null:
return $default(_that.name,_that.icon,_that.pinned,_that.filterSpec);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeSavedViewCreateRequest implements WardrobeSavedViewCreateRequest {
  const _WardrobeSavedViewCreateRequest({required this.name, this.icon, this.pinned,  Map<String, dynamic>? filterSpec}): _filterSpec = filterSpec;
  factory _WardrobeSavedViewCreateRequest.fromJson(Map<String, dynamic> json) => _$WardrobeSavedViewCreateRequestFromJson(json);

@override final  String name;
@override final  String? icon;
@override final  bool? pinned;
 final  Map<String, dynamic>? _filterSpec;
@override Map<String, dynamic>? get filterSpec {
  final value = _filterSpec;
  if (value == null) return null;
  if (_filterSpec is EqualUnmodifiableMapView) return _filterSpec;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of WardrobeSavedViewCreateRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeSavedViewCreateRequestCopyWith<_WardrobeSavedViewCreateRequest> get copyWith => __$WardrobeSavedViewCreateRequestCopyWithImpl<_WardrobeSavedViewCreateRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeSavedViewCreateRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeSavedViewCreateRequest&&(identical(other.name, name) || other.name == name)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.pinned, pinned) || other.pinned == pinned)&&const DeepCollectionEquality().equals(other.filterSpec, _filterSpec));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,icon,pinned,const DeepCollectionEquality().hash(_filterSpec));
}

@override
String toString() {
    return 'WardrobeSavedViewCreateRequest(name: $name, icon: $icon, pinned: $pinned, filterSpec: $filterSpec)';
}


}

/// @nodoc
abstract mixin class _$WardrobeSavedViewCreateRequestCopyWith<$Res> implements $WardrobeSavedViewCreateRequestCopyWith<$Res> {
  factory _$WardrobeSavedViewCreateRequestCopyWith(_WardrobeSavedViewCreateRequest value, $Res Function(_WardrobeSavedViewCreateRequest) _then) = __$WardrobeSavedViewCreateRequestCopyWithImpl;
@override @useResult
$Res call({
 String name, String? icon, bool? pinned, Map<String, dynamic>? filterSpec
});




}
/// @nodoc
class __$WardrobeSavedViewCreateRequestCopyWithImpl<$Res>
    implements _$WardrobeSavedViewCreateRequestCopyWith<$Res> {
  __$WardrobeSavedViewCreateRequestCopyWithImpl(this._self, this._then);

  final _WardrobeSavedViewCreateRequest _self;
  final $Res Function(_WardrobeSavedViewCreateRequest) _then;

/// Create a copy of WardrobeSavedViewCreateRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? icon = freezed,Object? pinned = freezed,Object? filterSpec = freezed,}) {
  return _then(_WardrobeSavedViewCreateRequest(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,pinned: freezed == pinned ? _self.pinned : pinned // ignore: cast_nullable_to_non_nullable
as bool?,filterSpec: freezed == filterSpec ? _self._filterSpec : filterSpec // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}


/// @nodoc
mixin _$WardrobeSavedViewUpdateRequest {

 String? get name; String? get icon; bool? get pinned; Map<String, dynamic>? get filterSpec;
/// Create a copy of WardrobeSavedViewUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeSavedViewUpdateRequestCopyWith<WardrobeSavedViewUpdateRequest> get copyWith => _$WardrobeSavedViewUpdateRequestCopyWithImpl<WardrobeSavedViewUpdateRequest>(this as WardrobeSavedViewUpdateRequest, _$identity);

  /// Serializes this WardrobeSavedViewUpdateRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeSavedViewUpdateRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeSavedViewUpdateRequest&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.pinned, _this.pinned) || other.pinned == _this.pinned)&&const DeepCollectionEquality().equals(other.filterSpec, _this.filterSpec));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeSavedViewUpdateRequest;
  return Object.hash(runtimeType,_this.name,_this.icon,_this.pinned,const DeepCollectionEquality().hash(_this.filterSpec));
}

@override
String toString() {
  final _this = this as WardrobeSavedViewUpdateRequest;
  return 'WardrobeSavedViewUpdateRequest(name: ${_this.name}, icon: ${_this.icon}, pinned: ${_this.pinned}, filterSpec: ${_this.filterSpec})';
}


}

/// @nodoc
abstract mixin class $WardrobeSavedViewUpdateRequestCopyWith<$Res>  {
  factory $WardrobeSavedViewUpdateRequestCopyWith(WardrobeSavedViewUpdateRequest value, $Res Function(WardrobeSavedViewUpdateRequest) _then) = _$WardrobeSavedViewUpdateRequestCopyWithImpl;
@useResult
$Res call({
 String? name, String? icon, bool? pinned, Map<String, dynamic>? filterSpec
});




}
/// @nodoc
class _$WardrobeSavedViewUpdateRequestCopyWithImpl<$Res>
    implements $WardrobeSavedViewUpdateRequestCopyWith<$Res> {
  _$WardrobeSavedViewUpdateRequestCopyWithImpl(this._self, this._then);

  final WardrobeSavedViewUpdateRequest _self;
  final $Res Function(WardrobeSavedViewUpdateRequest) _then;

/// Create a copy of WardrobeSavedViewUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? icon = freezed,Object? pinned = freezed,Object? filterSpec = freezed,}) {
  return _then(WardrobeSavedViewUpdateRequest(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,pinned: freezed == pinned ? _self.pinned : pinned // ignore: cast_nullable_to_non_nullable
as bool?,filterSpec: freezed == filterSpec ? _self.filterSpec : filterSpec // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeSavedViewUpdateRequest].
extension WardrobeSavedViewUpdateRequestPatterns on WardrobeSavedViewUpdateRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeSavedViewUpdateRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeSavedViewUpdateRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeSavedViewUpdateRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeSavedViewUpdateRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeSavedViewUpdateRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeSavedViewUpdateRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  String? icon,  bool? pinned,  Map<String, dynamic>? filterSpec)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeSavedViewUpdateRequest() when $default != null:
return $default(_that.name,_that.icon,_that.pinned,_that.filterSpec);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  String? icon,  bool? pinned,  Map<String, dynamic>? filterSpec)  $default,) {final _that = this;
switch (_that) {
case _WardrobeSavedViewUpdateRequest():
return $default(_that.name,_that.icon,_that.pinned,_that.filterSpec);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  String? icon,  bool? pinned,  Map<String, dynamic>? filterSpec)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeSavedViewUpdateRequest() when $default != null:
return $default(_that.name,_that.icon,_that.pinned,_that.filterSpec);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeSavedViewUpdateRequest implements WardrobeSavedViewUpdateRequest {
  const _WardrobeSavedViewUpdateRequest({this.name, this.icon, this.pinned,  Map<String, dynamic>? filterSpec}): _filterSpec = filterSpec;
  factory _WardrobeSavedViewUpdateRequest.fromJson(Map<String, dynamic> json) => _$WardrobeSavedViewUpdateRequestFromJson(json);

@override final  String? name;
@override final  String? icon;
@override final  bool? pinned;
 final  Map<String, dynamic>? _filterSpec;
@override Map<String, dynamic>? get filterSpec {
  final value = _filterSpec;
  if (value == null) return null;
  if (_filterSpec is EqualUnmodifiableMapView) return _filterSpec;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of WardrobeSavedViewUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeSavedViewUpdateRequestCopyWith<_WardrobeSavedViewUpdateRequest> get copyWith => __$WardrobeSavedViewUpdateRequestCopyWithImpl<_WardrobeSavedViewUpdateRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeSavedViewUpdateRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeSavedViewUpdateRequest&&(identical(other.name, name) || other.name == name)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.pinned, pinned) || other.pinned == pinned)&&const DeepCollectionEquality().equals(other.filterSpec, _filterSpec));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,icon,pinned,const DeepCollectionEquality().hash(_filterSpec));
}

@override
String toString() {
    return 'WardrobeSavedViewUpdateRequest(name: $name, icon: $icon, pinned: $pinned, filterSpec: $filterSpec)';
}


}

/// @nodoc
abstract mixin class _$WardrobeSavedViewUpdateRequestCopyWith<$Res> implements $WardrobeSavedViewUpdateRequestCopyWith<$Res> {
  factory _$WardrobeSavedViewUpdateRequestCopyWith(_WardrobeSavedViewUpdateRequest value, $Res Function(_WardrobeSavedViewUpdateRequest) _then) = __$WardrobeSavedViewUpdateRequestCopyWithImpl;
@override @useResult
$Res call({
 String? name, String? icon, bool? pinned, Map<String, dynamic>? filterSpec
});




}
/// @nodoc
class __$WardrobeSavedViewUpdateRequestCopyWithImpl<$Res>
    implements _$WardrobeSavedViewUpdateRequestCopyWith<$Res> {
  __$WardrobeSavedViewUpdateRequestCopyWithImpl(this._self, this._then);

  final _WardrobeSavedViewUpdateRequest _self;
  final $Res Function(_WardrobeSavedViewUpdateRequest) _then;

/// Create a copy of WardrobeSavedViewUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? icon = freezed,Object? pinned = freezed,Object? filterSpec = freezed,}) {
  return _then(_WardrobeSavedViewUpdateRequest(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,pinned: freezed == pinned ? _self.pinned : pinned // ignore: cast_nullable_to_non_nullable
as bool?,filterSpec: freezed == filterSpec ? _self._filterSpec : filterSpec // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}


/// @nodoc
mixin _$WardrobeSavedViewReorderRequest {

 List<String> get ids;
/// Create a copy of WardrobeSavedViewReorderRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeSavedViewReorderRequestCopyWith<WardrobeSavedViewReorderRequest> get copyWith => _$WardrobeSavedViewReorderRequestCopyWithImpl<WardrobeSavedViewReorderRequest>(this as WardrobeSavedViewReorderRequest, _$identity);

  /// Serializes this WardrobeSavedViewReorderRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeSavedViewReorderRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeSavedViewReorderRequest&&const DeepCollectionEquality().equals(other.ids, _this.ids));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeSavedViewReorderRequest;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.ids));
}

@override
String toString() {
  final _this = this as WardrobeSavedViewReorderRequest;
  return 'WardrobeSavedViewReorderRequest(ids: ${_this.ids})';
}


}

/// @nodoc
abstract mixin class $WardrobeSavedViewReorderRequestCopyWith<$Res>  {
  factory $WardrobeSavedViewReorderRequestCopyWith(WardrobeSavedViewReorderRequest value, $Res Function(WardrobeSavedViewReorderRequest) _then) = _$WardrobeSavedViewReorderRequestCopyWithImpl;
@useResult
$Res call({
 List<String> ids
});




}
/// @nodoc
class _$WardrobeSavedViewReorderRequestCopyWithImpl<$Res>
    implements $WardrobeSavedViewReorderRequestCopyWith<$Res> {
  _$WardrobeSavedViewReorderRequestCopyWithImpl(this._self, this._then);

  final WardrobeSavedViewReorderRequest _self;
  final $Res Function(WardrobeSavedViewReorderRequest) _then;

/// Create a copy of WardrobeSavedViewReorderRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ids = null,}) {
  return _then(WardrobeSavedViewReorderRequest(
ids: null == ids ? _self.ids : ids // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeSavedViewReorderRequest].
extension WardrobeSavedViewReorderRequestPatterns on WardrobeSavedViewReorderRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeSavedViewReorderRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeSavedViewReorderRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeSavedViewReorderRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeSavedViewReorderRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeSavedViewReorderRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeSavedViewReorderRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> ids)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeSavedViewReorderRequest() when $default != null:
return $default(_that.ids);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> ids)  $default,) {final _that = this;
switch (_that) {
case _WardrobeSavedViewReorderRequest():
return $default(_that.ids);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> ids)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeSavedViewReorderRequest() when $default != null:
return $default(_that.ids);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeSavedViewReorderRequest implements WardrobeSavedViewReorderRequest {
  const _WardrobeSavedViewReorderRequest({ List<String> ids = const <String>[]}): _ids = ids;
  factory _WardrobeSavedViewReorderRequest.fromJson(Map<String, dynamic> json) => _$WardrobeSavedViewReorderRequestFromJson(json);

 final  List<String> _ids;
@override@JsonKey() List<String> get ids {
  if (_ids is EqualUnmodifiableListView) return _ids;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ids);
}


/// Create a copy of WardrobeSavedViewReorderRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeSavedViewReorderRequestCopyWith<_WardrobeSavedViewReorderRequest> get copyWith => __$WardrobeSavedViewReorderRequestCopyWithImpl<_WardrobeSavedViewReorderRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeSavedViewReorderRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeSavedViewReorderRequest&&const DeepCollectionEquality().equals(other.ids, _ids));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_ids));
}

@override
String toString() {
    return 'WardrobeSavedViewReorderRequest(ids: $ids)';
}


}

/// @nodoc
abstract mixin class _$WardrobeSavedViewReorderRequestCopyWith<$Res> implements $WardrobeSavedViewReorderRequestCopyWith<$Res> {
  factory _$WardrobeSavedViewReorderRequestCopyWith(_WardrobeSavedViewReorderRequest value, $Res Function(_WardrobeSavedViewReorderRequest) _then) = __$WardrobeSavedViewReorderRequestCopyWithImpl;
@override @useResult
$Res call({
 List<String> ids
});




}
/// @nodoc
class __$WardrobeSavedViewReorderRequestCopyWithImpl<$Res>
    implements _$WardrobeSavedViewReorderRequestCopyWith<$Res> {
  __$WardrobeSavedViewReorderRequestCopyWithImpl(this._self, this._then);

  final _WardrobeSavedViewReorderRequest _self;
  final $Res Function(_WardrobeSavedViewReorderRequest) _then;

/// Create a copy of WardrobeSavedViewReorderRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ids = null,}) {
  return _then(_WardrobeSavedViewReorderRequest(
ids: null == ids ? _self._ids : ids // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$WardrobeSavedViewPinRequest {

 bool get pinned;
/// Create a copy of WardrobeSavedViewPinRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeSavedViewPinRequestCopyWith<WardrobeSavedViewPinRequest> get copyWith => _$WardrobeSavedViewPinRequestCopyWithImpl<WardrobeSavedViewPinRequest>(this as WardrobeSavedViewPinRequest, _$identity);

  /// Serializes this WardrobeSavedViewPinRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeSavedViewPinRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeSavedViewPinRequest&&(identical(other.pinned, _this.pinned) || other.pinned == _this.pinned));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeSavedViewPinRequest;
  return Object.hash(runtimeType,_this.pinned);
}

@override
String toString() {
  final _this = this as WardrobeSavedViewPinRequest;
  return 'WardrobeSavedViewPinRequest(pinned: ${_this.pinned})';
}


}

/// @nodoc
abstract mixin class $WardrobeSavedViewPinRequestCopyWith<$Res>  {
  factory $WardrobeSavedViewPinRequestCopyWith(WardrobeSavedViewPinRequest value, $Res Function(WardrobeSavedViewPinRequest) _then) = _$WardrobeSavedViewPinRequestCopyWithImpl;
@useResult
$Res call({
 bool pinned
});




}
/// @nodoc
class _$WardrobeSavedViewPinRequestCopyWithImpl<$Res>
    implements $WardrobeSavedViewPinRequestCopyWith<$Res> {
  _$WardrobeSavedViewPinRequestCopyWithImpl(this._self, this._then);

  final WardrobeSavedViewPinRequest _self;
  final $Res Function(WardrobeSavedViewPinRequest) _then;

/// Create a copy of WardrobeSavedViewPinRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pinned = null,}) {
  return _then(WardrobeSavedViewPinRequest(
pinned: null == pinned ? _self.pinned : pinned // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeSavedViewPinRequest].
extension WardrobeSavedViewPinRequestPatterns on WardrobeSavedViewPinRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeSavedViewPinRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeSavedViewPinRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeSavedViewPinRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeSavedViewPinRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeSavedViewPinRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeSavedViewPinRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool pinned)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeSavedViewPinRequest() when $default != null:
return $default(_that.pinned);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool pinned)  $default,) {final _that = this;
switch (_that) {
case _WardrobeSavedViewPinRequest():
return $default(_that.pinned);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool pinned)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeSavedViewPinRequest() when $default != null:
return $default(_that.pinned);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeSavedViewPinRequest implements WardrobeSavedViewPinRequest {
  const _WardrobeSavedViewPinRequest({required this.pinned});
  factory _WardrobeSavedViewPinRequest.fromJson(Map<String, dynamic> json) => _$WardrobeSavedViewPinRequestFromJson(json);

@override final  bool pinned;

/// Create a copy of WardrobeSavedViewPinRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeSavedViewPinRequestCopyWith<_WardrobeSavedViewPinRequest> get copyWith => __$WardrobeSavedViewPinRequestCopyWithImpl<_WardrobeSavedViewPinRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeSavedViewPinRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeSavedViewPinRequest&&(identical(other.pinned, pinned) || other.pinned == pinned));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,pinned);
}

@override
String toString() {
    return 'WardrobeSavedViewPinRequest(pinned: $pinned)';
}


}

/// @nodoc
abstract mixin class _$WardrobeSavedViewPinRequestCopyWith<$Res> implements $WardrobeSavedViewPinRequestCopyWith<$Res> {
  factory _$WardrobeSavedViewPinRequestCopyWith(_WardrobeSavedViewPinRequest value, $Res Function(_WardrobeSavedViewPinRequest) _then) = __$WardrobeSavedViewPinRequestCopyWithImpl;
@override @useResult
$Res call({
 bool pinned
});




}
/// @nodoc
class __$WardrobeSavedViewPinRequestCopyWithImpl<$Res>
    implements _$WardrobeSavedViewPinRequestCopyWith<$Res> {
  __$WardrobeSavedViewPinRequestCopyWithImpl(this._self, this._then);

  final _WardrobeSavedViewPinRequest _self;
  final $Res Function(_WardrobeSavedViewPinRequest) _then;

/// Create a copy of WardrobeSavedViewPinRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pinned = null,}) {
  return _then(_WardrobeSavedViewPinRequest(
pinned: null == pinned ? _self.pinned : pinned // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$WardrobeStatusEvent {

 String get id; String get groupId; String get itemId; String get wardrobeProfileId; String get status; String? get previousStatus; String get source; String? get reason; String? get actorId;@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime get transitionedAt;
/// Create a copy of WardrobeStatusEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeStatusEventCopyWith<WardrobeStatusEvent> get copyWith => _$WardrobeStatusEventCopyWithImpl<WardrobeStatusEvent>(this as WardrobeStatusEvent, _$identity);

  /// Serializes this WardrobeStatusEvent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeStatusEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeStatusEvent&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.wardrobeProfileId, _this.wardrobeProfileId) || other.wardrobeProfileId == _this.wardrobeProfileId)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.previousStatus, _this.previousStatus) || other.previousStatus == _this.previousStatus)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.actorId, _this.actorId) || other.actorId == _this.actorId)&&(identical(other.transitionedAt, _this.transitionedAt) || other.transitionedAt == _this.transitionedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeStatusEvent;
  return Object.hash(runtimeType,_this.id,_this.groupId,_this.itemId,_this.wardrobeProfileId,_this.status,_this.previousStatus,_this.source,_this.reason,_this.actorId,_this.transitionedAt);
}

@override
String toString() {
  final _this = this as WardrobeStatusEvent;
  return 'WardrobeStatusEvent(id: ${_this.id}, groupId: ${_this.groupId}, itemId: ${_this.itemId}, wardrobeProfileId: ${_this.wardrobeProfileId}, status: ${_this.status}, previousStatus: ${_this.previousStatus}, source: ${_this.source}, reason: ${_this.reason}, actorId: ${_this.actorId}, transitionedAt: ${_this.transitionedAt})';
}


}

/// @nodoc
abstract mixin class $WardrobeStatusEventCopyWith<$Res>  {
  factory $WardrobeStatusEventCopyWith(WardrobeStatusEvent value, $Res Function(WardrobeStatusEvent) _then) = _$WardrobeStatusEventCopyWithImpl;
@useResult
$Res call({
 String id, String groupId, String itemId, String wardrobeProfileId, String status, String? previousStatus, String source, String? reason, String? actorId,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime transitionedAt
});




}
/// @nodoc
class _$WardrobeStatusEventCopyWithImpl<$Res>
    implements $WardrobeStatusEventCopyWith<$Res> {
  _$WardrobeStatusEventCopyWithImpl(this._self, this._then);

  final WardrobeStatusEvent _self;
  final $Res Function(WardrobeStatusEvent) _then;

/// Create a copy of WardrobeStatusEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? groupId = null,Object? itemId = null,Object? wardrobeProfileId = null,Object? status = null,Object? previousStatus = freezed,Object? source = null,Object? reason = freezed,Object? actorId = freezed,Object? transitionedAt = null,}) {
  return _then(WardrobeStatusEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,wardrobeProfileId: null == wardrobeProfileId ? _self.wardrobeProfileId : wardrobeProfileId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,previousStatus: freezed == previousStatus ? _self.previousStatus : previousStatus // ignore: cast_nullable_to_non_nullable
as String?,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,actorId: freezed == actorId ? _self.actorId : actorId // ignore: cast_nullable_to_non_nullable
as String?,transitionedAt: null == transitionedAt ? _self.transitionedAt : transitionedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeStatusEvent].
extension WardrobeStatusEventPatterns on WardrobeStatusEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeStatusEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeStatusEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeStatusEvent value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeStatusEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeStatusEvent value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeStatusEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String groupId,  String itemId,  String wardrobeProfileId,  String status,  String? previousStatus,  String source,  String? reason,  String? actorId, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime transitionedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeStatusEvent() when $default != null:
return $default(_that.id,_that.groupId,_that.itemId,_that.wardrobeProfileId,_that.status,_that.previousStatus,_that.source,_that.reason,_that.actorId,_that.transitionedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String groupId,  String itemId,  String wardrobeProfileId,  String status,  String? previousStatus,  String source,  String? reason,  String? actorId, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime transitionedAt)  $default,) {final _that = this;
switch (_that) {
case _WardrobeStatusEvent():
return $default(_that.id,_that.groupId,_that.itemId,_that.wardrobeProfileId,_that.status,_that.previousStatus,_that.source,_that.reason,_that.actorId,_that.transitionedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String groupId,  String itemId,  String wardrobeProfileId,  String status,  String? previousStatus,  String source,  String? reason,  String? actorId, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime transitionedAt)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeStatusEvent() when $default != null:
return $default(_that.id,_that.groupId,_that.itemId,_that.wardrobeProfileId,_that.status,_that.previousStatus,_that.source,_that.reason,_that.actorId,_that.transitionedAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeStatusEvent implements WardrobeStatusEvent {
  const _WardrobeStatusEvent({required this.id, required this.groupId, required this.itemId, required this.wardrobeProfileId, required this.status, this.previousStatus, required this.source, this.reason, this.actorId, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required this.transitionedAt});
  factory _WardrobeStatusEvent.fromJson(Map<String, dynamic> json) => _$WardrobeStatusEventFromJson(json);

@override final  String id;
@override final  String groupId;
@override final  String itemId;
@override final  String wardrobeProfileId;
@override final  String status;
@override final  String? previousStatus;
@override final  String source;
@override final  String? reason;
@override final  String? actorId;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) final  DateTime transitionedAt;

/// Create a copy of WardrobeStatusEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeStatusEventCopyWith<_WardrobeStatusEvent> get copyWith => __$WardrobeStatusEventCopyWithImpl<_WardrobeStatusEvent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeStatusEventToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeStatusEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.wardrobeProfileId, wardrobeProfileId) || other.wardrobeProfileId == wardrobeProfileId)&&(identical(other.status, status) || other.status == status)&&(identical(other.previousStatus, previousStatus) || other.previousStatus == previousStatus)&&(identical(other.source, source) || other.source == source)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.actorId, actorId) || other.actorId == actorId)&&(identical(other.transitionedAt, transitionedAt) || other.transitionedAt == transitionedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,groupId,itemId,wardrobeProfileId,status,previousStatus,source,reason,actorId,transitionedAt);
}

@override
String toString() {
    return 'WardrobeStatusEvent(id: $id, groupId: $groupId, itemId: $itemId, wardrobeProfileId: $wardrobeProfileId, status: $status, previousStatus: $previousStatus, source: $source, reason: $reason, actorId: $actorId, transitionedAt: $transitionedAt)';
}


}

/// @nodoc
abstract mixin class _$WardrobeStatusEventCopyWith<$Res> implements $WardrobeStatusEventCopyWith<$Res> {
  factory _$WardrobeStatusEventCopyWith(_WardrobeStatusEvent value, $Res Function(_WardrobeStatusEvent) _then) = __$WardrobeStatusEventCopyWithImpl;
@override @useResult
$Res call({
 String id, String groupId, String itemId, String wardrobeProfileId, String status, String? previousStatus, String source, String? reason, String? actorId,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime transitionedAt
});




}
/// @nodoc
class __$WardrobeStatusEventCopyWithImpl<$Res>
    implements _$WardrobeStatusEventCopyWith<$Res> {
  __$WardrobeStatusEventCopyWithImpl(this._self, this._then);

  final _WardrobeStatusEvent _self;
  final $Res Function(_WardrobeStatusEvent) _then;

/// Create a copy of WardrobeStatusEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? groupId = null,Object? itemId = null,Object? wardrobeProfileId = null,Object? status = null,Object? previousStatus = freezed,Object? source = null,Object? reason = freezed,Object? actorId = freezed,Object? transitionedAt = null,}) {
  return _then(_WardrobeStatusEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,wardrobeProfileId: null == wardrobeProfileId ? _self.wardrobeProfileId : wardrobeProfileId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,previousStatus: freezed == previousStatus ? _self.previousStatus : previousStatus // ignore: cast_nullable_to_non_nullable
as String?,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,actorId: freezed == actorId ? _self.actorId : actorId // ignore: cast_nullable_to_non_nullable
as String?,transitionedAt: null == transitionedAt ? _self.transitionedAt : transitionedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$WardrobeTimeline {

 List<WardrobeStatusEvent> get events; String get currentStatus; List<String> get validNextStatuses;
/// Create a copy of WardrobeTimeline
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeTimelineCopyWith<WardrobeTimeline> get copyWith => _$WardrobeTimelineCopyWithImpl<WardrobeTimeline>(this as WardrobeTimeline, _$identity);

  /// Serializes this WardrobeTimeline to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeTimeline;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeTimeline&&const DeepCollectionEquality().equals(other.events, _this.events)&&(identical(other.currentStatus, _this.currentStatus) || other.currentStatus == _this.currentStatus)&&const DeepCollectionEquality().equals(other.validNextStatuses, _this.validNextStatuses));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeTimeline;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.events),_this.currentStatus,const DeepCollectionEquality().hash(_this.validNextStatuses));
}

@override
String toString() {
  final _this = this as WardrobeTimeline;
  return 'WardrobeTimeline(events: ${_this.events}, currentStatus: ${_this.currentStatus}, validNextStatuses: ${_this.validNextStatuses})';
}


}

/// @nodoc
abstract mixin class $WardrobeTimelineCopyWith<$Res>  {
  factory $WardrobeTimelineCopyWith(WardrobeTimeline value, $Res Function(WardrobeTimeline) _then) = _$WardrobeTimelineCopyWithImpl;
@useResult
$Res call({
 List<WardrobeStatusEvent> events, String currentStatus, List<String> validNextStatuses
});




}
/// @nodoc
class _$WardrobeTimelineCopyWithImpl<$Res>
    implements $WardrobeTimelineCopyWith<$Res> {
  _$WardrobeTimelineCopyWithImpl(this._self, this._then);

  final WardrobeTimeline _self;
  final $Res Function(WardrobeTimeline) _then;

/// Create a copy of WardrobeTimeline
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? events = null,Object? currentStatus = null,Object? validNextStatuses = null,}) {
  return _then(WardrobeTimeline(
events: null == events ? _self.events : events // ignore: cast_nullable_to_non_nullable
as List<WardrobeStatusEvent>,currentStatus: null == currentStatus ? _self.currentStatus : currentStatus // ignore: cast_nullable_to_non_nullable
as String,validNextStatuses: null == validNextStatuses ? _self.validNextStatuses : validNextStatuses // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeTimeline].
extension WardrobeTimelinePatterns on WardrobeTimeline {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeTimeline value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeTimeline() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeTimeline value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeTimeline():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeTimeline value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeTimeline() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WardrobeStatusEvent> events,  String currentStatus,  List<String> validNextStatuses)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeTimeline() when $default != null:
return $default(_that.events,_that.currentStatus,_that.validNextStatuses);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WardrobeStatusEvent> events,  String currentStatus,  List<String> validNextStatuses)  $default,) {final _that = this;
switch (_that) {
case _WardrobeTimeline():
return $default(_that.events,_that.currentStatus,_that.validNextStatuses);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WardrobeStatusEvent> events,  String currentStatus,  List<String> validNextStatuses)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeTimeline() when $default != null:
return $default(_that.events,_that.currentStatus,_that.validNextStatuses);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeTimeline implements WardrobeTimeline {
  const _WardrobeTimeline({ List<WardrobeStatusEvent> events = const <WardrobeStatusEvent>[], required this.currentStatus,  List<String> validNextStatuses = const <String>[]}): _events = events,_validNextStatuses = validNextStatuses;
  factory _WardrobeTimeline.fromJson(Map<String, dynamic> json) => _$WardrobeTimelineFromJson(json);

 final  List<WardrobeStatusEvent> _events;
@override@JsonKey() List<WardrobeStatusEvent> get events {
  if (_events is EqualUnmodifiableListView) return _events;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_events);
}

@override final  String currentStatus;
 final  List<String> _validNextStatuses;
@override@JsonKey() List<String> get validNextStatuses {
  if (_validNextStatuses is EqualUnmodifiableListView) return _validNextStatuses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_validNextStatuses);
}


/// Create a copy of WardrobeTimeline
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeTimelineCopyWith<_WardrobeTimeline> get copyWith => __$WardrobeTimelineCopyWithImpl<_WardrobeTimeline>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeTimelineToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeTimeline&&const DeepCollectionEquality().equals(other.events, _events)&&(identical(other.currentStatus, currentStatus) || other.currentStatus == currentStatus)&&const DeepCollectionEquality().equals(other.validNextStatuses, _validNextStatuses));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_events),currentStatus,const DeepCollectionEquality().hash(_validNextStatuses));
}

@override
String toString() {
    return 'WardrobeTimeline(events: $events, currentStatus: $currentStatus, validNextStatuses: $validNextStatuses)';
}


}

/// @nodoc
abstract mixin class _$WardrobeTimelineCopyWith<$Res> implements $WardrobeTimelineCopyWith<$Res> {
  factory _$WardrobeTimelineCopyWith(_WardrobeTimeline value, $Res Function(_WardrobeTimeline) _then) = __$WardrobeTimelineCopyWithImpl;
@override @useResult
$Res call({
 List<WardrobeStatusEvent> events, String currentStatus, List<String> validNextStatuses
});




}
/// @nodoc
class __$WardrobeTimelineCopyWithImpl<$Res>
    implements _$WardrobeTimelineCopyWith<$Res> {
  __$WardrobeTimelineCopyWithImpl(this._self, this._then);

  final _WardrobeTimeline _self;
  final $Res Function(_WardrobeTimeline) _then;

/// Create a copy of WardrobeTimeline
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? events = null,Object? currentStatus = null,Object? validNextStatuses = null,}) {
  return _then(_WardrobeTimeline(
events: null == events ? _self._events : events // ignore: cast_nullable_to_non_nullable
as List<WardrobeStatusEvent>,currentStatus: null == currentStatus ? _self.currentStatus : currentStatus // ignore: cast_nullable_to_non_nullable
as String,validNextStatuses: null == validNextStatuses ? _self._validNextStatuses : validNextStatuses // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$WardrobeStatusChangeRequest {

 String get newStatus; String? get reason;
/// Create a copy of WardrobeStatusChangeRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeStatusChangeRequestCopyWith<WardrobeStatusChangeRequest> get copyWith => _$WardrobeStatusChangeRequestCopyWithImpl<WardrobeStatusChangeRequest>(this as WardrobeStatusChangeRequest, _$identity);

  /// Serializes this WardrobeStatusChangeRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeStatusChangeRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeStatusChangeRequest&&(identical(other.newStatus, _this.newStatus) || other.newStatus == _this.newStatus)&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeStatusChangeRequest;
  return Object.hash(runtimeType,_this.newStatus,_this.reason);
}

@override
String toString() {
  final _this = this as WardrobeStatusChangeRequest;
  return 'WardrobeStatusChangeRequest(newStatus: ${_this.newStatus}, reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $WardrobeStatusChangeRequestCopyWith<$Res>  {
  factory $WardrobeStatusChangeRequestCopyWith(WardrobeStatusChangeRequest value, $Res Function(WardrobeStatusChangeRequest) _then) = _$WardrobeStatusChangeRequestCopyWithImpl;
@useResult
$Res call({
 String newStatus, String? reason
});




}
/// @nodoc
class _$WardrobeStatusChangeRequestCopyWithImpl<$Res>
    implements $WardrobeStatusChangeRequestCopyWith<$Res> {
  _$WardrobeStatusChangeRequestCopyWithImpl(this._self, this._then);

  final WardrobeStatusChangeRequest _self;
  final $Res Function(WardrobeStatusChangeRequest) _then;

/// Create a copy of WardrobeStatusChangeRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? newStatus = null,Object? reason = freezed,}) {
  return _then(WardrobeStatusChangeRequest(
newStatus: null == newStatus ? _self.newStatus : newStatus // ignore: cast_nullable_to_non_nullable
as String,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeStatusChangeRequest].
extension WardrobeStatusChangeRequestPatterns on WardrobeStatusChangeRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeStatusChangeRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeStatusChangeRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeStatusChangeRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeStatusChangeRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeStatusChangeRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeStatusChangeRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String newStatus,  String? reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeStatusChangeRequest() when $default != null:
return $default(_that.newStatus,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String newStatus,  String? reason)  $default,) {final _that = this;
switch (_that) {
case _WardrobeStatusChangeRequest():
return $default(_that.newStatus,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String newStatus,  String? reason)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeStatusChangeRequest() when $default != null:
return $default(_that.newStatus,_that.reason);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeStatusChangeRequest implements WardrobeStatusChangeRequest {
  const _WardrobeStatusChangeRequest({required this.newStatus, this.reason});
  factory _WardrobeStatusChangeRequest.fromJson(Map<String, dynamic> json) => _$WardrobeStatusChangeRequestFromJson(json);

@override final  String newStatus;
@override final  String? reason;

/// Create a copy of WardrobeStatusChangeRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeStatusChangeRequestCopyWith<_WardrobeStatusChangeRequest> get copyWith => __$WardrobeStatusChangeRequestCopyWithImpl<_WardrobeStatusChangeRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeStatusChangeRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeStatusChangeRequest&&(identical(other.newStatus, newStatus) || other.newStatus == newStatus)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,newStatus,reason);
}

@override
String toString() {
    return 'WardrobeStatusChangeRequest(newStatus: $newStatus, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$WardrobeStatusChangeRequestCopyWith<$Res> implements $WardrobeStatusChangeRequestCopyWith<$Res> {
  factory _$WardrobeStatusChangeRequestCopyWith(_WardrobeStatusChangeRequest value, $Res Function(_WardrobeStatusChangeRequest) _then) = __$WardrobeStatusChangeRequestCopyWithImpl;
@override @useResult
$Res call({
 String newStatus, String? reason
});




}
/// @nodoc
class __$WardrobeStatusChangeRequestCopyWithImpl<$Res>
    implements _$WardrobeStatusChangeRequestCopyWith<$Res> {
  __$WardrobeStatusChangeRequestCopyWithImpl(this._self, this._then);

  final _WardrobeStatusChangeRequest _self;
  final $Res Function(_WardrobeStatusChangeRequest) _then;

/// Create a copy of WardrobeStatusChangeRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? newStatus = null,Object? reason = freezed,}) {
  return _then(_WardrobeStatusChangeRequest(
newStatus: null == newStatus ? _self.newStatus : newStatus // ignore: cast_nullable_to_non_nullable
as String,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WardrobeStatusChangeResponse {

 WardrobeStatusEvent get event; String? get previousStatus; WardrobeTimeline get timeline;
/// Create a copy of WardrobeStatusChangeResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeStatusChangeResponseCopyWith<WardrobeStatusChangeResponse> get copyWith => _$WardrobeStatusChangeResponseCopyWithImpl<WardrobeStatusChangeResponse>(this as WardrobeStatusChangeResponse, _$identity);

  /// Serializes this WardrobeStatusChangeResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeStatusChangeResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeStatusChangeResponse&&(identical(other.event, _this.event) || other.event == _this.event)&&(identical(other.previousStatus, _this.previousStatus) || other.previousStatus == _this.previousStatus)&&(identical(other.timeline, _this.timeline) || other.timeline == _this.timeline));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeStatusChangeResponse;
  return Object.hash(runtimeType,_this.event,_this.previousStatus,_this.timeline);
}

@override
String toString() {
  final _this = this as WardrobeStatusChangeResponse;
  return 'WardrobeStatusChangeResponse(event: ${_this.event}, previousStatus: ${_this.previousStatus}, timeline: ${_this.timeline})';
}


}

/// @nodoc
abstract mixin class $WardrobeStatusChangeResponseCopyWith<$Res>  {
  factory $WardrobeStatusChangeResponseCopyWith(WardrobeStatusChangeResponse value, $Res Function(WardrobeStatusChangeResponse) _then) = _$WardrobeStatusChangeResponseCopyWithImpl;
@useResult
$Res call({
 WardrobeStatusEvent event, String? previousStatus, WardrobeTimeline timeline
});


$WardrobeStatusEventCopyWith<$Res> get event;$WardrobeTimelineCopyWith<$Res> get timeline;

}
/// @nodoc
class _$WardrobeStatusChangeResponseCopyWithImpl<$Res>
    implements $WardrobeStatusChangeResponseCopyWith<$Res> {
  _$WardrobeStatusChangeResponseCopyWithImpl(this._self, this._then);

  final WardrobeStatusChangeResponse _self;
  final $Res Function(WardrobeStatusChangeResponse) _then;

/// Create a copy of WardrobeStatusChangeResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? event = null,Object? previousStatus = freezed,Object? timeline = null,}) {
  return _then(WardrobeStatusChangeResponse(
event: null == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as WardrobeStatusEvent,previousStatus: freezed == previousStatus ? _self.previousStatus : previousStatus // ignore: cast_nullable_to_non_nullable
as String?,timeline: null == timeline ? _self.timeline : timeline // ignore: cast_nullable_to_non_nullable
as WardrobeTimeline,
  ));
}
/// Create a copy of WardrobeStatusChangeResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeStatusEventCopyWith<$Res> get event {
  
  return $WardrobeStatusEventCopyWith<$Res>(_self.event, (value) {
    return _then(_self.copyWith(event: value));
  });
}/// Create a copy of WardrobeStatusChangeResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeTimelineCopyWith<$Res> get timeline {
  
  return $WardrobeTimelineCopyWith<$Res>(_self.timeline, (value) {
    return _then(_self.copyWith(timeline: value));
  });
}
}


/// Adds pattern-matching-related methods to [WardrobeStatusChangeResponse].
extension WardrobeStatusChangeResponsePatterns on WardrobeStatusChangeResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeStatusChangeResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeStatusChangeResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeStatusChangeResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeStatusChangeResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeStatusChangeResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeStatusChangeResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WardrobeStatusEvent event,  String? previousStatus,  WardrobeTimeline timeline)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeStatusChangeResponse() when $default != null:
return $default(_that.event,_that.previousStatus,_that.timeline);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WardrobeStatusEvent event,  String? previousStatus,  WardrobeTimeline timeline)  $default,) {final _that = this;
switch (_that) {
case _WardrobeStatusChangeResponse():
return $default(_that.event,_that.previousStatus,_that.timeline);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WardrobeStatusEvent event,  String? previousStatus,  WardrobeTimeline timeline)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeStatusChangeResponse() when $default != null:
return $default(_that.event,_that.previousStatus,_that.timeline);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeStatusChangeResponse implements WardrobeStatusChangeResponse {
  const _WardrobeStatusChangeResponse({required this.event, this.previousStatus, required this.timeline});
  factory _WardrobeStatusChangeResponse.fromJson(Map<String, dynamic> json) => _$WardrobeStatusChangeResponseFromJson(json);

@override final  WardrobeStatusEvent event;
@override final  String? previousStatus;
@override final  WardrobeTimeline timeline;

/// Create a copy of WardrobeStatusChangeResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeStatusChangeResponseCopyWith<_WardrobeStatusChangeResponse> get copyWith => __$WardrobeStatusChangeResponseCopyWithImpl<_WardrobeStatusChangeResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeStatusChangeResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeStatusChangeResponse&&(identical(other.event, event) || other.event == event)&&(identical(other.previousStatus, previousStatus) || other.previousStatus == previousStatus)&&(identical(other.timeline, timeline) || other.timeline == timeline));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,event,previousStatus,timeline);
}

@override
String toString() {
    return 'WardrobeStatusChangeResponse(event: $event, previousStatus: $previousStatus, timeline: $timeline)';
}


}

/// @nodoc
abstract mixin class _$WardrobeStatusChangeResponseCopyWith<$Res> implements $WardrobeStatusChangeResponseCopyWith<$Res> {
  factory _$WardrobeStatusChangeResponseCopyWith(_WardrobeStatusChangeResponse value, $Res Function(_WardrobeStatusChangeResponse) _then) = __$WardrobeStatusChangeResponseCopyWithImpl;
@override @useResult
$Res call({
 WardrobeStatusEvent event, String? previousStatus, WardrobeTimeline timeline
});


@override $WardrobeStatusEventCopyWith<$Res> get event;@override $WardrobeTimelineCopyWith<$Res> get timeline;

}
/// @nodoc
class __$WardrobeStatusChangeResponseCopyWithImpl<$Res>
    implements _$WardrobeStatusChangeResponseCopyWith<$Res> {
  __$WardrobeStatusChangeResponseCopyWithImpl(this._self, this._then);

  final _WardrobeStatusChangeResponse _self;
  final $Res Function(_WardrobeStatusChangeResponse) _then;

/// Create a copy of WardrobeStatusChangeResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? event = null,Object? previousStatus = freezed,Object? timeline = null,}) {
  return _then(_WardrobeStatusChangeResponse(
event: null == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as WardrobeStatusEvent,previousStatus: freezed == previousStatus ? _self.previousStatus : previousStatus // ignore: cast_nullable_to_non_nullable
as String?,timeline: null == timeline ? _self.timeline : timeline // ignore: cast_nullable_to_non_nullable
as WardrobeTimeline,
  ));
}

/// Create a copy of WardrobeStatusChangeResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeStatusEventCopyWith<$Res> get event {
  
  return $WardrobeStatusEventCopyWith<$Res>(_self.event, (value) {
    return _then(_self.copyWith(event: value));
  });
}/// Create a copy of WardrobeStatusChangeResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeTimelineCopyWith<$Res> get timeline {
  
  return $WardrobeTimelineCopyWith<$Res>(_self.timeline, (value) {
    return _then(_self.copyWith(timeline: value));
  });
}
}


/// @nodoc
mixin _$WardrobeWearItemRef {

 String get itemId; String? get itemName; String? get itemType;
/// Create a copy of WardrobeWearItemRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeWearItemRefCopyWith<WardrobeWearItemRef> get copyWith => _$WardrobeWearItemRefCopyWithImpl<WardrobeWearItemRef>(this as WardrobeWearItemRef, _$identity);

  /// Serializes this WardrobeWearItemRef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeWearItemRef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeWearItemRef&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.itemName, _this.itemName) || other.itemName == _this.itemName)&&(identical(other.itemType, _this.itemType) || other.itemType == _this.itemType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeWearItemRef;
  return Object.hash(runtimeType,_this.itemId,_this.itemName,_this.itemType);
}

@override
String toString() {
  final _this = this as WardrobeWearItemRef;
  return 'WardrobeWearItemRef(itemId: ${_this.itemId}, itemName: ${_this.itemName}, itemType: ${_this.itemType})';
}


}

/// @nodoc
abstract mixin class $WardrobeWearItemRefCopyWith<$Res>  {
  factory $WardrobeWearItemRefCopyWith(WardrobeWearItemRef value, $Res Function(WardrobeWearItemRef) _then) = _$WardrobeWearItemRefCopyWithImpl;
@useResult
$Res call({
 String itemId, String? itemName, String? itemType
});




}
/// @nodoc
class _$WardrobeWearItemRefCopyWithImpl<$Res>
    implements $WardrobeWearItemRefCopyWith<$Res> {
  _$WardrobeWearItemRefCopyWithImpl(this._self, this._then);

  final WardrobeWearItemRef _self;
  final $Res Function(WardrobeWearItemRef) _then;

/// Create a copy of WardrobeWearItemRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? itemName = freezed,Object? itemType = freezed,}) {
  return _then(WardrobeWearItemRef(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,itemName: freezed == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String?,itemType: freezed == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeWearItemRef].
extension WardrobeWearItemRefPatterns on WardrobeWearItemRef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeWearItemRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeWearItemRef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeWearItemRef value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeWearItemRef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeWearItemRef value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeWearItemRef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String itemId,  String? itemName,  String? itemType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeWearItemRef() when $default != null:
return $default(_that.itemId,_that.itemName,_that.itemType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String itemId,  String? itemName,  String? itemType)  $default,) {final _that = this;
switch (_that) {
case _WardrobeWearItemRef():
return $default(_that.itemId,_that.itemName,_that.itemType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String itemId,  String? itemName,  String? itemType)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeWearItemRef() when $default != null:
return $default(_that.itemId,_that.itemName,_that.itemType);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeWearItemRef implements WardrobeWearItemRef {
  const _WardrobeWearItemRef({required this.itemId, this.itemName, this.itemType});
  factory _WardrobeWearItemRef.fromJson(Map<String, dynamic> json) => _$WardrobeWearItemRefFromJson(json);

@override final  String itemId;
@override final  String? itemName;
@override final  String? itemType;

/// Create a copy of WardrobeWearItemRef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeWearItemRefCopyWith<_WardrobeWearItemRef> get copyWith => __$WardrobeWearItemRefCopyWithImpl<_WardrobeWearItemRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeWearItemRefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeWearItemRef&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.itemType, itemType) || other.itemType == itemType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId,itemName,itemType);
}

@override
String toString() {
    return 'WardrobeWearItemRef(itemId: $itemId, itemName: $itemName, itemType: $itemType)';
}


}

/// @nodoc
abstract mixin class _$WardrobeWearItemRefCopyWith<$Res> implements $WardrobeWearItemRefCopyWith<$Res> {
  factory _$WardrobeWearItemRefCopyWith(_WardrobeWearItemRef value, $Res Function(_WardrobeWearItemRef) _then) = __$WardrobeWearItemRefCopyWithImpl;
@override @useResult
$Res call({
 String itemId, String? itemName, String? itemType
});




}
/// @nodoc
class __$WardrobeWearItemRefCopyWithImpl<$Res>
    implements _$WardrobeWearItemRefCopyWith<$Res> {
  __$WardrobeWearItemRefCopyWithImpl(this._self, this._then);

  final _WardrobeWearItemRef _self;
  final $Res Function(_WardrobeWearItemRef) _then;

/// Create a copy of WardrobeWearItemRef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? itemName = freezed,Object? itemType = freezed,}) {
  return _then(_WardrobeWearItemRef(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,itemName: freezed == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String?,itemType: freezed == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WardrobeWearEvent {

 String get id; String get wardrobeProfileId;@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime get wornOn; String? get occasion; String? get location; String? get weather; int? get rating; String? get notes; bool? get laundryRequired; String get kind; List<WardrobeWearItemRef> get items;
/// Create a copy of WardrobeWearEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeWearEventCopyWith<WardrobeWearEvent> get copyWith => _$WardrobeWearEventCopyWithImpl<WardrobeWearEvent>(this as WardrobeWearEvent, _$identity);

  /// Serializes this WardrobeWearEvent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeWearEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeWearEvent&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.wardrobeProfileId, _this.wardrobeProfileId) || other.wardrobeProfileId == _this.wardrobeProfileId)&&(identical(other.wornOn, _this.wornOn) || other.wornOn == _this.wornOn)&&(identical(other.occasion, _this.occasion) || other.occasion == _this.occasion)&&(identical(other.location, _this.location) || other.location == _this.location)&&(identical(other.weather, _this.weather) || other.weather == _this.weather)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.laundryRequired, _this.laundryRequired) || other.laundryRequired == _this.laundryRequired)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeWearEvent;
  return Object.hash(runtimeType,_this.id,_this.wardrobeProfileId,_this.wornOn,_this.occasion,_this.location,_this.weather,_this.rating,_this.notes,_this.laundryRequired,_this.kind,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as WardrobeWearEvent;
  return 'WardrobeWearEvent(id: ${_this.id}, wardrobeProfileId: ${_this.wardrobeProfileId}, wornOn: ${_this.wornOn}, occasion: ${_this.occasion}, location: ${_this.location}, weather: ${_this.weather}, rating: ${_this.rating}, notes: ${_this.notes}, laundryRequired: ${_this.laundryRequired}, kind: ${_this.kind}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $WardrobeWearEventCopyWith<$Res>  {
  factory $WardrobeWearEventCopyWith(WardrobeWearEvent value, $Res Function(WardrobeWearEvent) _then) = _$WardrobeWearEventCopyWithImpl;
@useResult
$Res call({
 String id, String wardrobeProfileId,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime wornOn, String? occasion, String? location, String? weather, int? rating, String? notes, bool? laundryRequired, String kind, List<WardrobeWearItemRef> items
});




}
/// @nodoc
class _$WardrobeWearEventCopyWithImpl<$Res>
    implements $WardrobeWearEventCopyWith<$Res> {
  _$WardrobeWearEventCopyWithImpl(this._self, this._then);

  final WardrobeWearEvent _self;
  final $Res Function(WardrobeWearEvent) _then;

/// Create a copy of WardrobeWearEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? wardrobeProfileId = null,Object? wornOn = null,Object? occasion = freezed,Object? location = freezed,Object? weather = freezed,Object? rating = freezed,Object? notes = freezed,Object? laundryRequired = freezed,Object? kind = null,Object? items = null,}) {
  return _then(WardrobeWearEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,wardrobeProfileId: null == wardrobeProfileId ? _self.wardrobeProfileId : wardrobeProfileId // ignore: cast_nullable_to_non_nullable
as String,wornOn: null == wornOn ? _self.wornOn : wornOn // ignore: cast_nullable_to_non_nullable
as DateTime,occasion: freezed == occasion ? _self.occasion : occasion // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,weather: freezed == weather ? _self.weather : weather // ignore: cast_nullable_to_non_nullable
as String?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,laundryRequired: freezed == laundryRequired ? _self.laundryRequired : laundryRequired // ignore: cast_nullable_to_non_nullable
as bool?,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<WardrobeWearItemRef>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeWearEvent].
extension WardrobeWearEventPatterns on WardrobeWearEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeWearEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeWearEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeWearEvent value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeWearEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeWearEvent value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeWearEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String wardrobeProfileId, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime wornOn,  String? occasion,  String? location,  String? weather,  int? rating,  String? notes,  bool? laundryRequired,  String kind,  List<WardrobeWearItemRef> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeWearEvent() when $default != null:
return $default(_that.id,_that.wardrobeProfileId,_that.wornOn,_that.occasion,_that.location,_that.weather,_that.rating,_that.notes,_that.laundryRequired,_that.kind,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String wardrobeProfileId, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime wornOn,  String? occasion,  String? location,  String? weather,  int? rating,  String? notes,  bool? laundryRequired,  String kind,  List<WardrobeWearItemRef> items)  $default,) {final _that = this;
switch (_that) {
case _WardrobeWearEvent():
return $default(_that.id,_that.wardrobeProfileId,_that.wornOn,_that.occasion,_that.location,_that.weather,_that.rating,_that.notes,_that.laundryRequired,_that.kind,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String wardrobeProfileId, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)  DateTime wornOn,  String? occasion,  String? location,  String? weather,  int? rating,  String? notes,  bool? laundryRequired,  String kind,  List<WardrobeWearItemRef> items)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeWearEvent() when $default != null:
return $default(_that.id,_that.wardrobeProfileId,_that.wornOn,_that.occasion,_that.location,_that.weather,_that.rating,_that.notes,_that.laundryRequired,_that.kind,_that.items);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeWearEvent implements WardrobeWearEvent {
  const _WardrobeWearEvent({required this.id, required this.wardrobeProfileId, @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required this.wornOn, this.occasion, this.location, this.weather, this.rating, this.notes, this.laundryRequired, required this.kind,  List<WardrobeWearItemRef> items = const <WardrobeWearItemRef>[]}): _items = items;
  factory _WardrobeWearEvent.fromJson(Map<String, dynamic> json) => _$WardrobeWearEventFromJson(json);

@override final  String id;
@override final  String wardrobeProfileId;
@override@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) final  DateTime wornOn;
@override final  String? occasion;
@override final  String? location;
@override final  String? weather;
@override final  int? rating;
@override final  String? notes;
@override final  bool? laundryRequired;
@override final  String kind;
 final  List<WardrobeWearItemRef> _items;
@override@JsonKey() List<WardrobeWearItemRef> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of WardrobeWearEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeWearEventCopyWith<_WardrobeWearEvent> get copyWith => __$WardrobeWearEventCopyWithImpl<_WardrobeWearEvent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeWearEventToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeWearEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.wardrobeProfileId, wardrobeProfileId) || other.wardrobeProfileId == wardrobeProfileId)&&(identical(other.wornOn, wornOn) || other.wornOn == wornOn)&&(identical(other.occasion, occasion) || other.occasion == occasion)&&(identical(other.location, location) || other.location == location)&&(identical(other.weather, weather) || other.weather == weather)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.laundryRequired, laundryRequired) || other.laundryRequired == laundryRequired)&&(identical(other.kind, kind) || other.kind == kind)&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,wardrobeProfileId,wornOn,occasion,location,weather,rating,notes,laundryRequired,kind,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'WardrobeWearEvent(id: $id, wardrobeProfileId: $wardrobeProfileId, wornOn: $wornOn, occasion: $occasion, location: $location, weather: $weather, rating: $rating, notes: $notes, laundryRequired: $laundryRequired, kind: $kind, items: $items)';
}


}

/// @nodoc
abstract mixin class _$WardrobeWearEventCopyWith<$Res> implements $WardrobeWearEventCopyWith<$Res> {
  factory _$WardrobeWearEventCopyWith(_WardrobeWearEvent value, $Res Function(_WardrobeWearEvent) _then) = __$WardrobeWearEventCopyWithImpl;
@override @useResult
$Res call({
 String id, String wardrobeProfileId,@JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) DateTime wornOn, String? occasion, String? location, String? weather, int? rating, String? notes, bool? laundryRequired, String kind, List<WardrobeWearItemRef> items
});




}
/// @nodoc
class __$WardrobeWearEventCopyWithImpl<$Res>
    implements _$WardrobeWearEventCopyWith<$Res> {
  __$WardrobeWearEventCopyWithImpl(this._self, this._then);

  final _WardrobeWearEvent _self;
  final $Res Function(_WardrobeWearEvent) _then;

/// Create a copy of WardrobeWearEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? wardrobeProfileId = null,Object? wornOn = null,Object? occasion = freezed,Object? location = freezed,Object? weather = freezed,Object? rating = freezed,Object? notes = freezed,Object? laundryRequired = freezed,Object? kind = null,Object? items = null,}) {
  return _then(_WardrobeWearEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,wardrobeProfileId: null == wardrobeProfileId ? _self.wardrobeProfileId : wardrobeProfileId // ignore: cast_nullable_to_non_nullable
as String,wornOn: null == wornOn ? _self.wornOn : wornOn // ignore: cast_nullable_to_non_nullable
as DateTime,occasion: freezed == occasion ? _self.occasion : occasion // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,weather: freezed == weather ? _self.weather : weather // ignore: cast_nullable_to_non_nullable
as String?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,laundryRequired: freezed == laundryRequired ? _self.laundryRequired : laundryRequired // ignore: cast_nullable_to_non_nullable
as bool?,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<WardrobeWearItemRef>,
  ));
}


}


/// @nodoc
mixin _$WardrobeWearRequest {

@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get wornOn; String? get occasion; String? get location; String? get weather; String? get notes; int? get rating; bool? get laundryRequired;
/// Create a copy of WardrobeWearRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeWearRequestCopyWith<WardrobeWearRequest> get copyWith => _$WardrobeWearRequestCopyWithImpl<WardrobeWearRequest>(this as WardrobeWearRequest, _$identity);

  /// Serializes this WardrobeWearRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeWearRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeWearRequest&&(identical(other.wornOn, _this.wornOn) || other.wornOn == _this.wornOn)&&(identical(other.occasion, _this.occasion) || other.occasion == _this.occasion)&&(identical(other.location, _this.location) || other.location == _this.location)&&(identical(other.weather, _this.weather) || other.weather == _this.weather)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.laundryRequired, _this.laundryRequired) || other.laundryRequired == _this.laundryRequired));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeWearRequest;
  return Object.hash(runtimeType,_this.wornOn,_this.occasion,_this.location,_this.weather,_this.notes,_this.rating,_this.laundryRequired);
}

@override
String toString() {
  final _this = this as WardrobeWearRequest;
  return 'WardrobeWearRequest(wornOn: ${_this.wornOn}, occasion: ${_this.occasion}, location: ${_this.location}, weather: ${_this.weather}, notes: ${_this.notes}, rating: ${_this.rating}, laundryRequired: ${_this.laundryRequired})';
}


}

/// @nodoc
abstract mixin class $WardrobeWearRequestCopyWith<$Res>  {
  factory $WardrobeWearRequestCopyWith(WardrobeWearRequest value, $Res Function(WardrobeWearRequest) _then) = _$WardrobeWearRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? wornOn, String? occasion, String? location, String? weather, String? notes, int? rating, bool? laundryRequired
});




}
/// @nodoc
class _$WardrobeWearRequestCopyWithImpl<$Res>
    implements $WardrobeWearRequestCopyWith<$Res> {
  _$WardrobeWearRequestCopyWithImpl(this._self, this._then);

  final WardrobeWearRequest _self;
  final $Res Function(WardrobeWearRequest) _then;

/// Create a copy of WardrobeWearRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? wornOn = freezed,Object? occasion = freezed,Object? location = freezed,Object? weather = freezed,Object? notes = freezed,Object? rating = freezed,Object? laundryRequired = freezed,}) {
  return _then(WardrobeWearRequest(
wornOn: freezed == wornOn ? _self.wornOn : wornOn // ignore: cast_nullable_to_non_nullable
as DateTime?,occasion: freezed == occasion ? _self.occasion : occasion // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,weather: freezed == weather ? _self.weather : weather // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int?,laundryRequired: freezed == laundryRequired ? _self.laundryRequired : laundryRequired // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeWearRequest].
extension WardrobeWearRequestPatterns on WardrobeWearRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeWearRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeWearRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeWearRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeWearRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeWearRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeWearRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? wornOn,  String? occasion,  String? location,  String? weather,  String? notes,  int? rating,  bool? laundryRequired)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeWearRequest() when $default != null:
return $default(_that.wornOn,_that.occasion,_that.location,_that.weather,_that.notes,_that.rating,_that.laundryRequired);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? wornOn,  String? occasion,  String? location,  String? weather,  String? notes,  int? rating,  bool? laundryRequired)  $default,) {final _that = this;
switch (_that) {
case _WardrobeWearRequest():
return $default(_that.wornOn,_that.occasion,_that.location,_that.weather,_that.notes,_that.rating,_that.laundryRequired);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? wornOn,  String? occasion,  String? location,  String? weather,  String? notes,  int? rating,  bool? laundryRequired)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeWearRequest() when $default != null:
return $default(_that.wornOn,_that.occasion,_that.location,_that.weather,_that.notes,_that.rating,_that.laundryRequired);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeWearRequest implements WardrobeWearRequest {
  const _WardrobeWearRequest({@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.wornOn, this.occasion, this.location, this.weather, this.notes, this.rating, this.laundryRequired});
  factory _WardrobeWearRequest.fromJson(Map<String, dynamic> json) => _$WardrobeWearRequestFromJson(json);

@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? wornOn;
@override final  String? occasion;
@override final  String? location;
@override final  String? weather;
@override final  String? notes;
@override final  int? rating;
@override final  bool? laundryRequired;

/// Create a copy of WardrobeWearRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeWearRequestCopyWith<_WardrobeWearRequest> get copyWith => __$WardrobeWearRequestCopyWithImpl<_WardrobeWearRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeWearRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeWearRequest&&(identical(other.wornOn, wornOn) || other.wornOn == wornOn)&&(identical(other.occasion, occasion) || other.occasion == occasion)&&(identical(other.location, location) || other.location == location)&&(identical(other.weather, weather) || other.weather == weather)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.laundryRequired, laundryRequired) || other.laundryRequired == laundryRequired));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,wornOn,occasion,location,weather,notes,rating,laundryRequired);
}

@override
String toString() {
    return 'WardrobeWearRequest(wornOn: $wornOn, occasion: $occasion, location: $location, weather: $weather, notes: $notes, rating: $rating, laundryRequired: $laundryRequired)';
}


}

/// @nodoc
abstract mixin class _$WardrobeWearRequestCopyWith<$Res> implements $WardrobeWearRequestCopyWith<$Res> {
  factory _$WardrobeWearRequestCopyWith(_WardrobeWearRequest value, $Res Function(_WardrobeWearRequest) _then) = __$WardrobeWearRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? wornOn, String? occasion, String? location, String? weather, String? notes, int? rating, bool? laundryRequired
});




}
/// @nodoc
class __$WardrobeWearRequestCopyWithImpl<$Res>
    implements _$WardrobeWearRequestCopyWith<$Res> {
  __$WardrobeWearRequestCopyWithImpl(this._self, this._then);

  final _WardrobeWearRequest _self;
  final $Res Function(_WardrobeWearRequest) _then;

/// Create a copy of WardrobeWearRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? wornOn = freezed,Object? occasion = freezed,Object? location = freezed,Object? weather = freezed,Object? notes = freezed,Object? rating = freezed,Object? laundryRequired = freezed,}) {
  return _then(_WardrobeWearRequest(
wornOn: freezed == wornOn ? _self.wornOn : wornOn // ignore: cast_nullable_to_non_nullable
as DateTime?,occasion: freezed == occasion ? _self.occasion : occasion // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,weather: freezed == weather ? _self.weather : weather // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int?,laundryRequired: freezed == laundryRequired ? _self.laundryRequired : laundryRequired // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$WardrobeTodayCountResponse {

 int get count;
/// Create a copy of WardrobeTodayCountResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeTodayCountResponseCopyWith<WardrobeTodayCountResponse> get copyWith => _$WardrobeTodayCountResponseCopyWithImpl<WardrobeTodayCountResponse>(this as WardrobeTodayCountResponse, _$identity);

  /// Serializes this WardrobeTodayCountResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeTodayCountResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeTodayCountResponse&&(identical(other.count, _this.count) || other.count == _this.count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeTodayCountResponse;
  return Object.hash(runtimeType,_this.count);
}

@override
String toString() {
  final _this = this as WardrobeTodayCountResponse;
  return 'WardrobeTodayCountResponse(count: ${_this.count})';
}


}

/// @nodoc
abstract mixin class $WardrobeTodayCountResponseCopyWith<$Res>  {
  factory $WardrobeTodayCountResponseCopyWith(WardrobeTodayCountResponse value, $Res Function(WardrobeTodayCountResponse) _then) = _$WardrobeTodayCountResponseCopyWithImpl;
@useResult
$Res call({
 int count
});




}
/// @nodoc
class _$WardrobeTodayCountResponseCopyWithImpl<$Res>
    implements $WardrobeTodayCountResponseCopyWith<$Res> {
  _$WardrobeTodayCountResponseCopyWithImpl(this._self, this._then);

  final WardrobeTodayCountResponse _self;
  final $Res Function(WardrobeTodayCountResponse) _then;

/// Create a copy of WardrobeTodayCountResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,}) {
  return _then(WardrobeTodayCountResponse(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeTodayCountResponse].
extension WardrobeTodayCountResponsePatterns on WardrobeTodayCountResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeTodayCountResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeTodayCountResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeTodayCountResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeTodayCountResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeTodayCountResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeTodayCountResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeTodayCountResponse() when $default != null:
return $default(_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count)  $default,) {final _that = this;
switch (_that) {
case _WardrobeTodayCountResponse():
return $default(_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeTodayCountResponse() when $default != null:
return $default(_that.count);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeTodayCountResponse implements WardrobeTodayCountResponse {
  const _WardrobeTodayCountResponse({required this.count});
  factory _WardrobeTodayCountResponse.fromJson(Map<String, dynamic> json) => _$WardrobeTodayCountResponseFromJson(json);

@override final  int count;

/// Create a copy of WardrobeTodayCountResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeTodayCountResponseCopyWith<_WardrobeTodayCountResponse> get copyWith => __$WardrobeTodayCountResponseCopyWithImpl<_WardrobeTodayCountResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeTodayCountResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeTodayCountResponse&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,count);
}

@override
String toString() {
    return 'WardrobeTodayCountResponse(count: $count)';
}


}

/// @nodoc
abstract mixin class _$WardrobeTodayCountResponseCopyWith<$Res> implements $WardrobeTodayCountResponseCopyWith<$Res> {
  factory _$WardrobeTodayCountResponseCopyWith(_WardrobeTodayCountResponse value, $Res Function(_WardrobeTodayCountResponse) _then) = __$WardrobeTodayCountResponseCopyWithImpl;
@override @useResult
$Res call({
 int count
});




}
/// @nodoc
class __$WardrobeTodayCountResponseCopyWithImpl<$Res>
    implements _$WardrobeTodayCountResponseCopyWith<$Res> {
  __$WardrobeTodayCountResponseCopyWithImpl(this._self, this._then);

  final _WardrobeTodayCountResponse _self;
  final $Res Function(_WardrobeTodayCountResponse) _then;

/// Create a copy of WardrobeTodayCountResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,}) {
  return _then(_WardrobeTodayCountResponse(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$WardrobeTodayItem {

 String get profileId; String get itemId; String get name; int get timesWorn;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get lastWorn; int get wornTodayCount;
/// Create a copy of WardrobeTodayItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeTodayItemCopyWith<WardrobeTodayItem> get copyWith => _$WardrobeTodayItemCopyWithImpl<WardrobeTodayItem>(this as WardrobeTodayItem, _$identity);

  /// Serializes this WardrobeTodayItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeTodayItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeTodayItem&&(identical(other.profileId, _this.profileId) || other.profileId == _this.profileId)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.timesWorn, _this.timesWorn) || other.timesWorn == _this.timesWorn)&&(identical(other.lastWorn, _this.lastWorn) || other.lastWorn == _this.lastWorn)&&(identical(other.wornTodayCount, _this.wornTodayCount) || other.wornTodayCount == _this.wornTodayCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeTodayItem;
  return Object.hash(runtimeType,_this.profileId,_this.itemId,_this.name,_this.timesWorn,_this.lastWorn,_this.wornTodayCount);
}

@override
String toString() {
  final _this = this as WardrobeTodayItem;
  return 'WardrobeTodayItem(profileId: ${_this.profileId}, itemId: ${_this.itemId}, name: ${_this.name}, timesWorn: ${_this.timesWorn}, lastWorn: ${_this.lastWorn}, wornTodayCount: ${_this.wornTodayCount})';
}


}

/// @nodoc
abstract mixin class $WardrobeTodayItemCopyWith<$Res>  {
  factory $WardrobeTodayItemCopyWith(WardrobeTodayItem value, $Res Function(WardrobeTodayItem) _then) = _$WardrobeTodayItemCopyWithImpl;
@useResult
$Res call({
 String profileId, String itemId, String name, int timesWorn,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? lastWorn, int wornTodayCount
});




}
/// @nodoc
class _$WardrobeTodayItemCopyWithImpl<$Res>
    implements $WardrobeTodayItemCopyWith<$Res> {
  _$WardrobeTodayItemCopyWithImpl(this._self, this._then);

  final WardrobeTodayItem _self;
  final $Res Function(WardrobeTodayItem) _then;

/// Create a copy of WardrobeTodayItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? profileId = null,Object? itemId = null,Object? name = null,Object? timesWorn = null,Object? lastWorn = freezed,Object? wornTodayCount = null,}) {
  return _then(WardrobeTodayItem(
profileId: null == profileId ? _self.profileId : profileId // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,timesWorn: null == timesWorn ? _self.timesWorn : timesWorn // ignore: cast_nullable_to_non_nullable
as int,lastWorn: freezed == lastWorn ? _self.lastWorn : lastWorn // ignore: cast_nullable_to_non_nullable
as DateTime?,wornTodayCount: null == wornTodayCount ? _self.wornTodayCount : wornTodayCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeTodayItem].
extension WardrobeTodayItemPatterns on WardrobeTodayItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeTodayItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeTodayItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeTodayItem value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeTodayItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeTodayItem value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeTodayItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String profileId,  String itemId,  String name,  int timesWorn, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? lastWorn,  int wornTodayCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeTodayItem() when $default != null:
return $default(_that.profileId,_that.itemId,_that.name,_that.timesWorn,_that.lastWorn,_that.wornTodayCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String profileId,  String itemId,  String name,  int timesWorn, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? lastWorn,  int wornTodayCount)  $default,) {final _that = this;
switch (_that) {
case _WardrobeTodayItem():
return $default(_that.profileId,_that.itemId,_that.name,_that.timesWorn,_that.lastWorn,_that.wornTodayCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String profileId,  String itemId,  String name,  int timesWorn, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? lastWorn,  int wornTodayCount)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeTodayItem() when $default != null:
return $default(_that.profileId,_that.itemId,_that.name,_that.timesWorn,_that.lastWorn,_that.wornTodayCount);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeTodayItem implements WardrobeTodayItem {
  const _WardrobeTodayItem({required this.profileId, required this.itemId, required this.name, this.timesWorn = 0, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.lastWorn, this.wornTodayCount = 0});
  factory _WardrobeTodayItem.fromJson(Map<String, dynamic> json) => _$WardrobeTodayItemFromJson(json);

@override final  String profileId;
@override final  String itemId;
@override final  String name;
@override@JsonKey() final  int timesWorn;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? lastWorn;
@override@JsonKey() final  int wornTodayCount;

/// Create a copy of WardrobeTodayItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeTodayItemCopyWith<_WardrobeTodayItem> get copyWith => __$WardrobeTodayItemCopyWithImpl<_WardrobeTodayItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeTodayItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeTodayItem&&(identical(other.profileId, profileId) || other.profileId == profileId)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.name, name) || other.name == name)&&(identical(other.timesWorn, timesWorn) || other.timesWorn == timesWorn)&&(identical(other.lastWorn, lastWorn) || other.lastWorn == lastWorn)&&(identical(other.wornTodayCount, wornTodayCount) || other.wornTodayCount == wornTodayCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,profileId,itemId,name,timesWorn,lastWorn,wornTodayCount);
}

@override
String toString() {
    return 'WardrobeTodayItem(profileId: $profileId, itemId: $itemId, name: $name, timesWorn: $timesWorn, lastWorn: $lastWorn, wornTodayCount: $wornTodayCount)';
}


}

/// @nodoc
abstract mixin class _$WardrobeTodayItemCopyWith<$Res> implements $WardrobeTodayItemCopyWith<$Res> {
  factory _$WardrobeTodayItemCopyWith(_WardrobeTodayItem value, $Res Function(_WardrobeTodayItem) _then) = __$WardrobeTodayItemCopyWithImpl;
@override @useResult
$Res call({
 String profileId, String itemId, String name, int timesWorn,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? lastWorn, int wornTodayCount
});




}
/// @nodoc
class __$WardrobeTodayItemCopyWithImpl<$Res>
    implements _$WardrobeTodayItemCopyWith<$Res> {
  __$WardrobeTodayItemCopyWithImpl(this._self, this._then);

  final _WardrobeTodayItem _self;
  final $Res Function(_WardrobeTodayItem) _then;

/// Create a copy of WardrobeTodayItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? profileId = null,Object? itemId = null,Object? name = null,Object? timesWorn = null,Object? lastWorn = freezed,Object? wornTodayCount = null,}) {
  return _then(_WardrobeTodayItem(
profileId: null == profileId ? _self.profileId : profileId // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,timesWorn: null == timesWorn ? _self.timesWorn : timesWorn // ignore: cast_nullable_to_non_nullable
as int,lastWorn: freezed == lastWorn ? _self.lastWorn : lastWorn // ignore: cast_nullable_to_non_nullable
as DateTime?,wornTodayCount: null == wornTodayCount ? _self.wornTodayCount : wornTodayCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$WardrobeTodayResponse {

 List<WardrobeTodayItem> get items; int? get itemsTotal;/// Items with at least one wear today (server-computed).
 int? get wornToday;
/// Create a copy of WardrobeTodayResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeTodayResponseCopyWith<WardrobeTodayResponse> get copyWith => _$WardrobeTodayResponseCopyWithImpl<WardrobeTodayResponse>(this as WardrobeTodayResponse, _$identity);

  /// Serializes this WardrobeTodayResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeTodayResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeTodayResponse&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.itemsTotal, _this.itemsTotal) || other.itemsTotal == _this.itemsTotal)&&(identical(other.wornToday, _this.wornToday) || other.wornToday == _this.wornToday));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeTodayResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.itemsTotal,_this.wornToday);
}

@override
String toString() {
  final _this = this as WardrobeTodayResponse;
  return 'WardrobeTodayResponse(items: ${_this.items}, itemsTotal: ${_this.itemsTotal}, wornToday: ${_this.wornToday})';
}


}

/// @nodoc
abstract mixin class $WardrobeTodayResponseCopyWith<$Res>  {
  factory $WardrobeTodayResponseCopyWith(WardrobeTodayResponse value, $Res Function(WardrobeTodayResponse) _then) = _$WardrobeTodayResponseCopyWithImpl;
@useResult
$Res call({
 List<WardrobeTodayItem> items, int? itemsTotal, int? wornToday
});




}
/// @nodoc
class _$WardrobeTodayResponseCopyWithImpl<$Res>
    implements $WardrobeTodayResponseCopyWith<$Res> {
  _$WardrobeTodayResponseCopyWithImpl(this._self, this._then);

  final WardrobeTodayResponse _self;
  final $Res Function(WardrobeTodayResponse) _then;

/// Create a copy of WardrobeTodayResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? itemsTotal = freezed,Object? wornToday = freezed,}) {
  return _then(WardrobeTodayResponse(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<WardrobeTodayItem>,itemsTotal: freezed == itemsTotal ? _self.itemsTotal : itemsTotal // ignore: cast_nullable_to_non_nullable
as int?,wornToday: freezed == wornToday ? _self.wornToday : wornToday // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeTodayResponse].
extension WardrobeTodayResponsePatterns on WardrobeTodayResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeTodayResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeTodayResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeTodayResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeTodayResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeTodayResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeTodayResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WardrobeTodayItem> items,  int? itemsTotal,  int? wornToday)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeTodayResponse() when $default != null:
return $default(_that.items,_that.itemsTotal,_that.wornToday);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WardrobeTodayItem> items,  int? itemsTotal,  int? wornToday)  $default,) {final _that = this;
switch (_that) {
case _WardrobeTodayResponse():
return $default(_that.items,_that.itemsTotal,_that.wornToday);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WardrobeTodayItem> items,  int? itemsTotal,  int? wornToday)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeTodayResponse() when $default != null:
return $default(_that.items,_that.itemsTotal,_that.wornToday);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeTodayResponse implements WardrobeTodayResponse {
  const _WardrobeTodayResponse({ List<WardrobeTodayItem> items = const <WardrobeTodayItem>[], this.itemsTotal, this.wornToday}): _items = items;
  factory _WardrobeTodayResponse.fromJson(Map<String, dynamic> json) => _$WardrobeTodayResponseFromJson(json);

 final  List<WardrobeTodayItem> _items;
@override@JsonKey() List<WardrobeTodayItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int? itemsTotal;
/// Items with at least one wear today (server-computed).
@override final  int? wornToday;

/// Create a copy of WardrobeTodayResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeTodayResponseCopyWith<_WardrobeTodayResponse> get copyWith => __$WardrobeTodayResponseCopyWithImpl<_WardrobeTodayResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeTodayResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeTodayResponse&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.itemsTotal, itemsTotal) || other.itemsTotal == itemsTotal)&&(identical(other.wornToday, wornToday) || other.wornToday == wornToday));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),itemsTotal,wornToday);
}

@override
String toString() {
    return 'WardrobeTodayResponse(items: $items, itemsTotal: $itemsTotal, wornToday: $wornToday)';
}


}

/// @nodoc
abstract mixin class _$WardrobeTodayResponseCopyWith<$Res> implements $WardrobeTodayResponseCopyWith<$Res> {
  factory _$WardrobeTodayResponseCopyWith(_WardrobeTodayResponse value, $Res Function(_WardrobeTodayResponse) _then) = __$WardrobeTodayResponseCopyWithImpl;
@override @useResult
$Res call({
 List<WardrobeTodayItem> items, int? itemsTotal, int? wornToday
});




}
/// @nodoc
class __$WardrobeTodayResponseCopyWithImpl<$Res>
    implements _$WardrobeTodayResponseCopyWith<$Res> {
  __$WardrobeTodayResponseCopyWithImpl(this._self, this._then);

  final _WardrobeTodayResponse _self;
  final $Res Function(_WardrobeTodayResponse) _then;

/// Create a copy of WardrobeTodayResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? itemsTotal = freezed,Object? wornToday = freezed,}) {
  return _then(_WardrobeTodayResponse(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<WardrobeTodayItem>,itemsTotal: freezed == itemsTotal ? _self.itemsTotal : itemsTotal // ignore: cast_nullable_to_non_nullable
as int?,wornToday: freezed == wornToday ? _self.wornToday : wornToday // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$WardrobeProfileStats {

 String get profileId; int get timesWorn;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get lastWorn; int? get costPerWearMinor;
/// Create a copy of WardrobeProfileStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeProfileStatsCopyWith<WardrobeProfileStats> get copyWith => _$WardrobeProfileStatsCopyWithImpl<WardrobeProfileStats>(this as WardrobeProfileStats, _$identity);

  /// Serializes this WardrobeProfileStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeProfileStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeProfileStats&&(identical(other.profileId, _this.profileId) || other.profileId == _this.profileId)&&(identical(other.timesWorn, _this.timesWorn) || other.timesWorn == _this.timesWorn)&&(identical(other.lastWorn, _this.lastWorn) || other.lastWorn == _this.lastWorn)&&(identical(other.costPerWearMinor, _this.costPerWearMinor) || other.costPerWearMinor == _this.costPerWearMinor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeProfileStats;
  return Object.hash(runtimeType,_this.profileId,_this.timesWorn,_this.lastWorn,_this.costPerWearMinor);
}

@override
String toString() {
  final _this = this as WardrobeProfileStats;
  return 'WardrobeProfileStats(profileId: ${_this.profileId}, timesWorn: ${_this.timesWorn}, lastWorn: ${_this.lastWorn}, costPerWearMinor: ${_this.costPerWearMinor})';
}


}

/// @nodoc
abstract mixin class $WardrobeProfileStatsCopyWith<$Res>  {
  factory $WardrobeProfileStatsCopyWith(WardrobeProfileStats value, $Res Function(WardrobeProfileStats) _then) = _$WardrobeProfileStatsCopyWithImpl;
@useResult
$Res call({
 String profileId, int timesWorn,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? lastWorn, int? costPerWearMinor
});




}
/// @nodoc
class _$WardrobeProfileStatsCopyWithImpl<$Res>
    implements $WardrobeProfileStatsCopyWith<$Res> {
  _$WardrobeProfileStatsCopyWithImpl(this._self, this._then);

  final WardrobeProfileStats _self;
  final $Res Function(WardrobeProfileStats) _then;

/// Create a copy of WardrobeProfileStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? profileId = null,Object? timesWorn = null,Object? lastWorn = freezed,Object? costPerWearMinor = freezed,}) {
  return _then(WardrobeProfileStats(
profileId: null == profileId ? _self.profileId : profileId // ignore: cast_nullable_to_non_nullable
as String,timesWorn: null == timesWorn ? _self.timesWorn : timesWorn // ignore: cast_nullable_to_non_nullable
as int,lastWorn: freezed == lastWorn ? _self.lastWorn : lastWorn // ignore: cast_nullable_to_non_nullable
as DateTime?,costPerWearMinor: freezed == costPerWearMinor ? _self.costPerWearMinor : costPerWearMinor // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeProfileStats].
extension WardrobeProfileStatsPatterns on WardrobeProfileStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeProfileStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeProfileStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeProfileStats value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeProfileStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeProfileStats value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeProfileStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String profileId,  int timesWorn, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? lastWorn,  int? costPerWearMinor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeProfileStats() when $default != null:
return $default(_that.profileId,_that.timesWorn,_that.lastWorn,_that.costPerWearMinor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String profileId,  int timesWorn, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? lastWorn,  int? costPerWearMinor)  $default,) {final _that = this;
switch (_that) {
case _WardrobeProfileStats():
return $default(_that.profileId,_that.timesWorn,_that.lastWorn,_that.costPerWearMinor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String profileId,  int timesWorn, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? lastWorn,  int? costPerWearMinor)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeProfileStats() when $default != null:
return $default(_that.profileId,_that.timesWorn,_that.lastWorn,_that.costPerWearMinor);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeProfileStats implements WardrobeProfileStats {
  const _WardrobeProfileStats({required this.profileId, this.timesWorn = 0, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.lastWorn, this.costPerWearMinor});
  factory _WardrobeProfileStats.fromJson(Map<String, dynamic> json) => _$WardrobeProfileStatsFromJson(json);

@override final  String profileId;
@override@JsonKey() final  int timesWorn;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? lastWorn;
@override final  int? costPerWearMinor;

/// Create a copy of WardrobeProfileStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeProfileStatsCopyWith<_WardrobeProfileStats> get copyWith => __$WardrobeProfileStatsCopyWithImpl<_WardrobeProfileStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeProfileStatsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeProfileStats&&(identical(other.profileId, profileId) || other.profileId == profileId)&&(identical(other.timesWorn, timesWorn) || other.timesWorn == timesWorn)&&(identical(other.lastWorn, lastWorn) || other.lastWorn == lastWorn)&&(identical(other.costPerWearMinor, costPerWearMinor) || other.costPerWearMinor == costPerWearMinor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,profileId,timesWorn,lastWorn,costPerWearMinor);
}

@override
String toString() {
    return 'WardrobeProfileStats(profileId: $profileId, timesWorn: $timesWorn, lastWorn: $lastWorn, costPerWearMinor: $costPerWearMinor)';
}


}

/// @nodoc
abstract mixin class _$WardrobeProfileStatsCopyWith<$Res> implements $WardrobeProfileStatsCopyWith<$Res> {
  factory _$WardrobeProfileStatsCopyWith(_WardrobeProfileStats value, $Res Function(_WardrobeProfileStats) _then) = __$WardrobeProfileStatsCopyWithImpl;
@override @useResult
$Res call({
 String profileId, int timesWorn,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? lastWorn, int? costPerWearMinor
});




}
/// @nodoc
class __$WardrobeProfileStatsCopyWithImpl<$Res>
    implements _$WardrobeProfileStatsCopyWith<$Res> {
  __$WardrobeProfileStatsCopyWithImpl(this._self, this._then);

  final _WardrobeProfileStats _self;
  final $Res Function(_WardrobeProfileStats) _then;

/// Create a copy of WardrobeProfileStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? profileId = null,Object? timesWorn = null,Object? lastWorn = freezed,Object? costPerWearMinor = freezed,}) {
  return _then(_WardrobeProfileStats(
profileId: null == profileId ? _self.profileId : profileId // ignore: cast_nullable_to_non_nullable
as String,timesWorn: null == timesWorn ? _self.timesWorn : timesWorn // ignore: cast_nullable_to_non_nullable
as int,lastWorn: freezed == lastWorn ? _self.lastWorn : lastWorn // ignore: cast_nullable_to_non_nullable
as DateTime?,costPerWearMinor: freezed == costPerWearMinor ? _self.costPerWearMinor : costPerWearMinor // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$WardrobeRebuildStatsResponse {

 List<WardrobeProfileStats> get stats;
/// Create a copy of WardrobeRebuildStatsResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeRebuildStatsResponseCopyWith<WardrobeRebuildStatsResponse> get copyWith => _$WardrobeRebuildStatsResponseCopyWithImpl<WardrobeRebuildStatsResponse>(this as WardrobeRebuildStatsResponse, _$identity);

  /// Serializes this WardrobeRebuildStatsResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeRebuildStatsResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeRebuildStatsResponse&&const DeepCollectionEquality().equals(other.stats, _this.stats));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeRebuildStatsResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.stats));
}

@override
String toString() {
  final _this = this as WardrobeRebuildStatsResponse;
  return 'WardrobeRebuildStatsResponse(stats: ${_this.stats})';
}


}

/// @nodoc
abstract mixin class $WardrobeRebuildStatsResponseCopyWith<$Res>  {
  factory $WardrobeRebuildStatsResponseCopyWith(WardrobeRebuildStatsResponse value, $Res Function(WardrobeRebuildStatsResponse) _then) = _$WardrobeRebuildStatsResponseCopyWithImpl;
@useResult
$Res call({
 List<WardrobeProfileStats> stats
});




}
/// @nodoc
class _$WardrobeRebuildStatsResponseCopyWithImpl<$Res>
    implements $WardrobeRebuildStatsResponseCopyWith<$Res> {
  _$WardrobeRebuildStatsResponseCopyWithImpl(this._self, this._then);

  final WardrobeRebuildStatsResponse _self;
  final $Res Function(WardrobeRebuildStatsResponse) _then;

/// Create a copy of WardrobeRebuildStatsResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stats = null,}) {
  return _then(WardrobeRebuildStatsResponse(
stats: null == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as List<WardrobeProfileStats>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeRebuildStatsResponse].
extension WardrobeRebuildStatsResponsePatterns on WardrobeRebuildStatsResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeRebuildStatsResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeRebuildStatsResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeRebuildStatsResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeRebuildStatsResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeRebuildStatsResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeRebuildStatsResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WardrobeProfileStats> stats)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeRebuildStatsResponse() when $default != null:
return $default(_that.stats);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WardrobeProfileStats> stats)  $default,) {final _that = this;
switch (_that) {
case _WardrobeRebuildStatsResponse():
return $default(_that.stats);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WardrobeProfileStats> stats)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeRebuildStatsResponse() when $default != null:
return $default(_that.stats);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeRebuildStatsResponse implements WardrobeRebuildStatsResponse {
  const _WardrobeRebuildStatsResponse({ List<WardrobeProfileStats> stats = const <WardrobeProfileStats>[]}): _stats = stats;
  factory _WardrobeRebuildStatsResponse.fromJson(Map<String, dynamic> json) => _$WardrobeRebuildStatsResponseFromJson(json);

 final  List<WardrobeProfileStats> _stats;
@override@JsonKey() List<WardrobeProfileStats> get stats {
  if (_stats is EqualUnmodifiableListView) return _stats;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stats);
}


/// Create a copy of WardrobeRebuildStatsResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeRebuildStatsResponseCopyWith<_WardrobeRebuildStatsResponse> get copyWith => __$WardrobeRebuildStatsResponseCopyWithImpl<_WardrobeRebuildStatsResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeRebuildStatsResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeRebuildStatsResponse&&const DeepCollectionEquality().equals(other.stats, _stats));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_stats));
}

@override
String toString() {
    return 'WardrobeRebuildStatsResponse(stats: $stats)';
}


}

/// @nodoc
abstract mixin class _$WardrobeRebuildStatsResponseCopyWith<$Res> implements $WardrobeRebuildStatsResponseCopyWith<$Res> {
  factory _$WardrobeRebuildStatsResponseCopyWith(_WardrobeRebuildStatsResponse value, $Res Function(_WardrobeRebuildStatsResponse) _then) = __$WardrobeRebuildStatsResponseCopyWithImpl;
@override @useResult
$Res call({
 List<WardrobeProfileStats> stats
});




}
/// @nodoc
class __$WardrobeRebuildStatsResponseCopyWithImpl<$Res>
    implements _$WardrobeRebuildStatsResponseCopyWith<$Res> {
  __$WardrobeRebuildStatsResponseCopyWithImpl(this._self, this._then);

  final _WardrobeRebuildStatsResponse _self;
  final $Res Function(_WardrobeRebuildStatsResponse) _then;

/// Create a copy of WardrobeRebuildStatsResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stats = null,}) {
  return _then(_WardrobeRebuildStatsResponse(
stats: null == stats ? _self._stats : stats // ignore: cast_nullable_to_non_nullable
as List<WardrobeProfileStats>,
  ));
}


}


/// @nodoc
mixin _$WardrobeCoverage {

 int get wornAtLeastOnce; int get neverWorn; int get daysSinceFirstLog;@JsonKey(name: 'wears_last_30_days') int get wearsLast30Days;@JsonKey(name: 'gaps_in_last_90') int get gapsInLast90; bool get stale; double get loggedFraction;
/// Create a copy of WardrobeCoverage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeCoverageCopyWith<WardrobeCoverage> get copyWith => _$WardrobeCoverageCopyWithImpl<WardrobeCoverage>(this as WardrobeCoverage, _$identity);

  /// Serializes this WardrobeCoverage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeCoverage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeCoverage&&(identical(other.wornAtLeastOnce, _this.wornAtLeastOnce) || other.wornAtLeastOnce == _this.wornAtLeastOnce)&&(identical(other.neverWorn, _this.neverWorn) || other.neverWorn == _this.neverWorn)&&(identical(other.daysSinceFirstLog, _this.daysSinceFirstLog) || other.daysSinceFirstLog == _this.daysSinceFirstLog)&&(identical(other.wearsLast30Days, _this.wearsLast30Days) || other.wearsLast30Days == _this.wearsLast30Days)&&(identical(other.gapsInLast90, _this.gapsInLast90) || other.gapsInLast90 == _this.gapsInLast90)&&(identical(other.stale, _this.stale) || other.stale == _this.stale)&&(identical(other.loggedFraction, _this.loggedFraction) || other.loggedFraction == _this.loggedFraction));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeCoverage;
  return Object.hash(runtimeType,_this.wornAtLeastOnce,_this.neverWorn,_this.daysSinceFirstLog,_this.wearsLast30Days,_this.gapsInLast90,_this.stale,_this.loggedFraction);
}

@override
String toString() {
  final _this = this as WardrobeCoverage;
  return 'WardrobeCoverage(wornAtLeastOnce: ${_this.wornAtLeastOnce}, neverWorn: ${_this.neverWorn}, daysSinceFirstLog: ${_this.daysSinceFirstLog}, wearsLast30Days: ${_this.wearsLast30Days}, gapsInLast90: ${_this.gapsInLast90}, stale: ${_this.stale}, loggedFraction: ${_this.loggedFraction})';
}


}

/// @nodoc
abstract mixin class $WardrobeCoverageCopyWith<$Res>  {
  factory $WardrobeCoverageCopyWith(WardrobeCoverage value, $Res Function(WardrobeCoverage) _then) = _$WardrobeCoverageCopyWithImpl;
@useResult
$Res call({
 int wornAtLeastOnce, int neverWorn, int daysSinceFirstLog,@JsonKey(name: 'wears_last_30_days') int wearsLast30Days,@JsonKey(name: 'gaps_in_last_90') int gapsInLast90, bool stale, double loggedFraction
});




}
/// @nodoc
class _$WardrobeCoverageCopyWithImpl<$Res>
    implements $WardrobeCoverageCopyWith<$Res> {
  _$WardrobeCoverageCopyWithImpl(this._self, this._then);

  final WardrobeCoverage _self;
  final $Res Function(WardrobeCoverage) _then;

/// Create a copy of WardrobeCoverage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? wornAtLeastOnce = null,Object? neverWorn = null,Object? daysSinceFirstLog = null,Object? wearsLast30Days = null,Object? gapsInLast90 = null,Object? stale = null,Object? loggedFraction = null,}) {
  return _then(WardrobeCoverage(
wornAtLeastOnce: null == wornAtLeastOnce ? _self.wornAtLeastOnce : wornAtLeastOnce // ignore: cast_nullable_to_non_nullable
as int,neverWorn: null == neverWorn ? _self.neverWorn : neverWorn // ignore: cast_nullable_to_non_nullable
as int,daysSinceFirstLog: null == daysSinceFirstLog ? _self.daysSinceFirstLog : daysSinceFirstLog // ignore: cast_nullable_to_non_nullable
as int,wearsLast30Days: null == wearsLast30Days ? _self.wearsLast30Days : wearsLast30Days // ignore: cast_nullable_to_non_nullable
as int,gapsInLast90: null == gapsInLast90 ? _self.gapsInLast90 : gapsInLast90 // ignore: cast_nullable_to_non_nullable
as int,stale: null == stale ? _self.stale : stale // ignore: cast_nullable_to_non_nullable
as bool,loggedFraction: null == loggedFraction ? _self.loggedFraction : loggedFraction // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeCoverage].
extension WardrobeCoveragePatterns on WardrobeCoverage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeCoverage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeCoverage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeCoverage value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeCoverage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeCoverage value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeCoverage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int wornAtLeastOnce,  int neverWorn,  int daysSinceFirstLog, @JsonKey(name: 'wears_last_30_days')  int wearsLast30Days, @JsonKey(name: 'gaps_in_last_90')  int gapsInLast90,  bool stale,  double loggedFraction)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeCoverage() when $default != null:
return $default(_that.wornAtLeastOnce,_that.neverWorn,_that.daysSinceFirstLog,_that.wearsLast30Days,_that.gapsInLast90,_that.stale,_that.loggedFraction);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int wornAtLeastOnce,  int neverWorn,  int daysSinceFirstLog, @JsonKey(name: 'wears_last_30_days')  int wearsLast30Days, @JsonKey(name: 'gaps_in_last_90')  int gapsInLast90,  bool stale,  double loggedFraction)  $default,) {final _that = this;
switch (_that) {
case _WardrobeCoverage():
return $default(_that.wornAtLeastOnce,_that.neverWorn,_that.daysSinceFirstLog,_that.wearsLast30Days,_that.gapsInLast90,_that.stale,_that.loggedFraction);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int wornAtLeastOnce,  int neverWorn,  int daysSinceFirstLog, @JsonKey(name: 'wears_last_30_days')  int wearsLast30Days, @JsonKey(name: 'gaps_in_last_90')  int gapsInLast90,  bool stale,  double loggedFraction)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeCoverage() when $default != null:
return $default(_that.wornAtLeastOnce,_that.neverWorn,_that.daysSinceFirstLog,_that.wearsLast30Days,_that.gapsInLast90,_that.stale,_that.loggedFraction);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeCoverage implements WardrobeCoverage {
  const _WardrobeCoverage({this.wornAtLeastOnce = 0, this.neverWorn = 0, this.daysSinceFirstLog = 0, @JsonKey(name: 'wears_last_30_days') this.wearsLast30Days = 0, @JsonKey(name: 'gaps_in_last_90') this.gapsInLast90 = 0, this.stale = false, this.loggedFraction = 0.0});
  factory _WardrobeCoverage.fromJson(Map<String, dynamic> json) => _$WardrobeCoverageFromJson(json);

@override@JsonKey() final  int wornAtLeastOnce;
@override@JsonKey() final  int neverWorn;
@override@JsonKey() final  int daysSinceFirstLog;
@override@JsonKey(name: 'wears_last_30_days') final  int wearsLast30Days;
@override@JsonKey(name: 'gaps_in_last_90') final  int gapsInLast90;
@override@JsonKey() final  bool stale;
@override@JsonKey() final  double loggedFraction;

/// Create a copy of WardrobeCoverage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeCoverageCopyWith<_WardrobeCoverage> get copyWith => __$WardrobeCoverageCopyWithImpl<_WardrobeCoverage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeCoverageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeCoverage&&(identical(other.wornAtLeastOnce, wornAtLeastOnce) || other.wornAtLeastOnce == wornAtLeastOnce)&&(identical(other.neverWorn, neverWorn) || other.neverWorn == neverWorn)&&(identical(other.daysSinceFirstLog, daysSinceFirstLog) || other.daysSinceFirstLog == daysSinceFirstLog)&&(identical(other.wearsLast30Days, wearsLast30Days) || other.wearsLast30Days == wearsLast30Days)&&(identical(other.gapsInLast90, gapsInLast90) || other.gapsInLast90 == gapsInLast90)&&(identical(other.stale, stale) || other.stale == stale)&&(identical(other.loggedFraction, loggedFraction) || other.loggedFraction == loggedFraction));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,wornAtLeastOnce,neverWorn,daysSinceFirstLog,wearsLast30Days,gapsInLast90,stale,loggedFraction);
}

@override
String toString() {
    return 'WardrobeCoverage(wornAtLeastOnce: $wornAtLeastOnce, neverWorn: $neverWorn, daysSinceFirstLog: $daysSinceFirstLog, wearsLast30Days: $wearsLast30Days, gapsInLast90: $gapsInLast90, stale: $stale, loggedFraction: $loggedFraction)';
}


}

/// @nodoc
abstract mixin class _$WardrobeCoverageCopyWith<$Res> implements $WardrobeCoverageCopyWith<$Res> {
  factory _$WardrobeCoverageCopyWith(_WardrobeCoverage value, $Res Function(_WardrobeCoverage) _then) = __$WardrobeCoverageCopyWithImpl;
@override @useResult
$Res call({
 int wornAtLeastOnce, int neverWorn, int daysSinceFirstLog,@JsonKey(name: 'wears_last_30_days') int wearsLast30Days,@JsonKey(name: 'gaps_in_last_90') int gapsInLast90, bool stale, double loggedFraction
});




}
/// @nodoc
class __$WardrobeCoverageCopyWithImpl<$Res>
    implements _$WardrobeCoverageCopyWith<$Res> {
  __$WardrobeCoverageCopyWithImpl(this._self, this._then);

  final _WardrobeCoverage _self;
  final $Res Function(_WardrobeCoverage) _then;

/// Create a copy of WardrobeCoverage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? wornAtLeastOnce = null,Object? neverWorn = null,Object? daysSinceFirstLog = null,Object? wearsLast30Days = null,Object? gapsInLast90 = null,Object? stale = null,Object? loggedFraction = null,}) {
  return _then(_WardrobeCoverage(
wornAtLeastOnce: null == wornAtLeastOnce ? _self.wornAtLeastOnce : wornAtLeastOnce // ignore: cast_nullable_to_non_nullable
as int,neverWorn: null == neverWorn ? _self.neverWorn : neverWorn // ignore: cast_nullable_to_non_nullable
as int,daysSinceFirstLog: null == daysSinceFirstLog ? _self.daysSinceFirstLog : daysSinceFirstLog // ignore: cast_nullable_to_non_nullable
as int,wearsLast30Days: null == wearsLast30Days ? _self.wearsLast30Days : wearsLast30Days // ignore: cast_nullable_to_non_nullable
as int,gapsInLast90: null == gapsInLast90 ? _self.gapsInLast90 : gapsInLast90 // ignore: cast_nullable_to_non_nullable
as int,stale: null == stale ? _self.stale : stale // ignore: cast_nullable_to_non_nullable
as bool,loggedFraction: null == loggedFraction ? _self.loggedFraction : loggedFraction // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$WardrobeCostPerWearHeadline {

 int? get avgCostPerWearMinor; int get totalItems; int get totalWears;
/// Create a copy of WardrobeCostPerWearHeadline
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeCostPerWearHeadlineCopyWith<WardrobeCostPerWearHeadline> get copyWith => _$WardrobeCostPerWearHeadlineCopyWithImpl<WardrobeCostPerWearHeadline>(this as WardrobeCostPerWearHeadline, _$identity);

  /// Serializes this WardrobeCostPerWearHeadline to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeCostPerWearHeadline;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeCostPerWearHeadline&&(identical(other.avgCostPerWearMinor, _this.avgCostPerWearMinor) || other.avgCostPerWearMinor == _this.avgCostPerWearMinor)&&(identical(other.totalItems, _this.totalItems) || other.totalItems == _this.totalItems)&&(identical(other.totalWears, _this.totalWears) || other.totalWears == _this.totalWears));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeCostPerWearHeadline;
  return Object.hash(runtimeType,_this.avgCostPerWearMinor,_this.totalItems,_this.totalWears);
}

@override
String toString() {
  final _this = this as WardrobeCostPerWearHeadline;
  return 'WardrobeCostPerWearHeadline(avgCostPerWearMinor: ${_this.avgCostPerWearMinor}, totalItems: ${_this.totalItems}, totalWears: ${_this.totalWears})';
}


}

/// @nodoc
abstract mixin class $WardrobeCostPerWearHeadlineCopyWith<$Res>  {
  factory $WardrobeCostPerWearHeadlineCopyWith(WardrobeCostPerWearHeadline value, $Res Function(WardrobeCostPerWearHeadline) _then) = _$WardrobeCostPerWearHeadlineCopyWithImpl;
@useResult
$Res call({
 int? avgCostPerWearMinor, int totalItems, int totalWears
});




}
/// @nodoc
class _$WardrobeCostPerWearHeadlineCopyWithImpl<$Res>
    implements $WardrobeCostPerWearHeadlineCopyWith<$Res> {
  _$WardrobeCostPerWearHeadlineCopyWithImpl(this._self, this._then);

  final WardrobeCostPerWearHeadline _self;
  final $Res Function(WardrobeCostPerWearHeadline) _then;

/// Create a copy of WardrobeCostPerWearHeadline
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? avgCostPerWearMinor = freezed,Object? totalItems = null,Object? totalWears = null,}) {
  return _then(WardrobeCostPerWearHeadline(
avgCostPerWearMinor: freezed == avgCostPerWearMinor ? _self.avgCostPerWearMinor : avgCostPerWearMinor // ignore: cast_nullable_to_non_nullable
as int?,totalItems: null == totalItems ? _self.totalItems : totalItems // ignore: cast_nullable_to_non_nullable
as int,totalWears: null == totalWears ? _self.totalWears : totalWears // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeCostPerWearHeadline].
extension WardrobeCostPerWearHeadlinePatterns on WardrobeCostPerWearHeadline {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeCostPerWearHeadline value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeCostPerWearHeadline() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeCostPerWearHeadline value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeCostPerWearHeadline():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeCostPerWearHeadline value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeCostPerWearHeadline() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? avgCostPerWearMinor,  int totalItems,  int totalWears)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeCostPerWearHeadline() when $default != null:
return $default(_that.avgCostPerWearMinor,_that.totalItems,_that.totalWears);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? avgCostPerWearMinor,  int totalItems,  int totalWears)  $default,) {final _that = this;
switch (_that) {
case _WardrobeCostPerWearHeadline():
return $default(_that.avgCostPerWearMinor,_that.totalItems,_that.totalWears);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? avgCostPerWearMinor,  int totalItems,  int totalWears)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeCostPerWearHeadline() when $default != null:
return $default(_that.avgCostPerWearMinor,_that.totalItems,_that.totalWears);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeCostPerWearHeadline implements WardrobeCostPerWearHeadline {
  const _WardrobeCostPerWearHeadline({this.avgCostPerWearMinor, this.totalItems = 0, this.totalWears = 0});
  factory _WardrobeCostPerWearHeadline.fromJson(Map<String, dynamic> json) => _$WardrobeCostPerWearHeadlineFromJson(json);

@override final  int? avgCostPerWearMinor;
@override@JsonKey() final  int totalItems;
@override@JsonKey() final  int totalWears;

/// Create a copy of WardrobeCostPerWearHeadline
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeCostPerWearHeadlineCopyWith<_WardrobeCostPerWearHeadline> get copyWith => __$WardrobeCostPerWearHeadlineCopyWithImpl<_WardrobeCostPerWearHeadline>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeCostPerWearHeadlineToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeCostPerWearHeadline&&(identical(other.avgCostPerWearMinor, avgCostPerWearMinor) || other.avgCostPerWearMinor == avgCostPerWearMinor)&&(identical(other.totalItems, totalItems) || other.totalItems == totalItems)&&(identical(other.totalWears, totalWears) || other.totalWears == totalWears));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,avgCostPerWearMinor,totalItems,totalWears);
}

@override
String toString() {
    return 'WardrobeCostPerWearHeadline(avgCostPerWearMinor: $avgCostPerWearMinor, totalItems: $totalItems, totalWears: $totalWears)';
}


}

/// @nodoc
abstract mixin class _$WardrobeCostPerWearHeadlineCopyWith<$Res> implements $WardrobeCostPerWearHeadlineCopyWith<$Res> {
  factory _$WardrobeCostPerWearHeadlineCopyWith(_WardrobeCostPerWearHeadline value, $Res Function(_WardrobeCostPerWearHeadline) _then) = __$WardrobeCostPerWearHeadlineCopyWithImpl;
@override @useResult
$Res call({
 int? avgCostPerWearMinor, int totalItems, int totalWears
});




}
/// @nodoc
class __$WardrobeCostPerWearHeadlineCopyWithImpl<$Res>
    implements _$WardrobeCostPerWearHeadlineCopyWith<$Res> {
  __$WardrobeCostPerWearHeadlineCopyWithImpl(this._self, this._then);

  final _WardrobeCostPerWearHeadline _self;
  final $Res Function(_WardrobeCostPerWearHeadline) _then;

/// Create a copy of WardrobeCostPerWearHeadline
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? avgCostPerWearMinor = freezed,Object? totalItems = null,Object? totalWears = null,}) {
  return _then(_WardrobeCostPerWearHeadline(
avgCostPerWearMinor: freezed == avgCostPerWearMinor ? _self.avgCostPerWearMinor : avgCostPerWearMinor // ignore: cast_nullable_to_non_nullable
as int?,totalItems: null == totalItems ? _self.totalItems : totalItems // ignore: cast_nullable_to_non_nullable
as int,totalWears: null == totalWears ? _self.totalWears : totalWears // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$WardrobeCostPerWearRow {

 String get profileId; String get itemId; String get name; int? get priceMinor; String? get currency; int get timesWorn;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? get lastWorn; int? get costPerWearMinor;
/// Create a copy of WardrobeCostPerWearRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeCostPerWearRowCopyWith<WardrobeCostPerWearRow> get copyWith => _$WardrobeCostPerWearRowCopyWithImpl<WardrobeCostPerWearRow>(this as WardrobeCostPerWearRow, _$identity);

  /// Serializes this WardrobeCostPerWearRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeCostPerWearRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeCostPerWearRow&&(identical(other.profileId, _this.profileId) || other.profileId == _this.profileId)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.priceMinor, _this.priceMinor) || other.priceMinor == _this.priceMinor)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.timesWorn, _this.timesWorn) || other.timesWorn == _this.timesWorn)&&(identical(other.lastWorn, _this.lastWorn) || other.lastWorn == _this.lastWorn)&&(identical(other.costPerWearMinor, _this.costPerWearMinor) || other.costPerWearMinor == _this.costPerWearMinor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeCostPerWearRow;
  return Object.hash(runtimeType,_this.profileId,_this.itemId,_this.name,_this.priceMinor,_this.currency,_this.timesWorn,_this.lastWorn,_this.costPerWearMinor);
}

@override
String toString() {
  final _this = this as WardrobeCostPerWearRow;
  return 'WardrobeCostPerWearRow(profileId: ${_this.profileId}, itemId: ${_this.itemId}, name: ${_this.name}, priceMinor: ${_this.priceMinor}, currency: ${_this.currency}, timesWorn: ${_this.timesWorn}, lastWorn: ${_this.lastWorn}, costPerWearMinor: ${_this.costPerWearMinor})';
}


}

/// @nodoc
abstract mixin class $WardrobeCostPerWearRowCopyWith<$Res>  {
  factory $WardrobeCostPerWearRowCopyWith(WardrobeCostPerWearRow value, $Res Function(WardrobeCostPerWearRow) _then) = _$WardrobeCostPerWearRowCopyWithImpl;
@useResult
$Res call({
 String profileId, String itemId, String name, int? priceMinor, String? currency, int timesWorn,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? lastWorn, int? costPerWearMinor
});




}
/// @nodoc
class _$WardrobeCostPerWearRowCopyWithImpl<$Res>
    implements $WardrobeCostPerWearRowCopyWith<$Res> {
  _$WardrobeCostPerWearRowCopyWithImpl(this._self, this._then);

  final WardrobeCostPerWearRow _self;
  final $Res Function(WardrobeCostPerWearRow) _then;

/// Create a copy of WardrobeCostPerWearRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? profileId = null,Object? itemId = null,Object? name = null,Object? priceMinor = freezed,Object? currency = freezed,Object? timesWorn = null,Object? lastWorn = freezed,Object? costPerWearMinor = freezed,}) {
  return _then(WardrobeCostPerWearRow(
profileId: null == profileId ? _self.profileId : profileId // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,priceMinor: freezed == priceMinor ? _self.priceMinor : priceMinor // ignore: cast_nullable_to_non_nullable
as int?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,timesWorn: null == timesWorn ? _self.timesWorn : timesWorn // ignore: cast_nullable_to_non_nullable
as int,lastWorn: freezed == lastWorn ? _self.lastWorn : lastWorn // ignore: cast_nullable_to_non_nullable
as DateTime?,costPerWearMinor: freezed == costPerWearMinor ? _self.costPerWearMinor : costPerWearMinor // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeCostPerWearRow].
extension WardrobeCostPerWearRowPatterns on WardrobeCostPerWearRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeCostPerWearRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeCostPerWearRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeCostPerWearRow value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeCostPerWearRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeCostPerWearRow value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeCostPerWearRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String profileId,  String itemId,  String name,  int? priceMinor,  String? currency,  int timesWorn, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? lastWorn,  int? costPerWearMinor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeCostPerWearRow() when $default != null:
return $default(_that.profileId,_that.itemId,_that.name,_that.priceMinor,_that.currency,_that.timesWorn,_that.lastWorn,_that.costPerWearMinor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String profileId,  String itemId,  String name,  int? priceMinor,  String? currency,  int timesWorn, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? lastWorn,  int? costPerWearMinor)  $default,) {final _that = this;
switch (_that) {
case _WardrobeCostPerWearRow():
return $default(_that.profileId,_that.itemId,_that.name,_that.priceMinor,_that.currency,_that.timesWorn,_that.lastWorn,_that.costPerWearMinor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String profileId,  String itemId,  String name,  int? priceMinor,  String? currency,  int timesWorn, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)  DateTime? lastWorn,  int? costPerWearMinor)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeCostPerWearRow() when $default != null:
return $default(_that.profileId,_that.itemId,_that.name,_that.priceMinor,_that.currency,_that.timesWorn,_that.lastWorn,_that.costPerWearMinor);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeCostPerWearRow implements WardrobeCostPerWearRow {
  const _WardrobeCostPerWearRow({required this.profileId, required this.itemId, required this.name, this.priceMinor, this.currency, this.timesWorn = 0, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) this.lastWorn, this.costPerWearMinor});
  factory _WardrobeCostPerWearRow.fromJson(Map<String, dynamic> json) => _$WardrobeCostPerWearRowFromJson(json);

@override final  String profileId;
@override final  String itemId;
@override final  String name;
@override final  int? priceMinor;
@override final  String? currency;
@override@JsonKey() final  int timesWorn;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) final  DateTime? lastWorn;
@override final  int? costPerWearMinor;

/// Create a copy of WardrobeCostPerWearRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeCostPerWearRowCopyWith<_WardrobeCostPerWearRow> get copyWith => __$WardrobeCostPerWearRowCopyWithImpl<_WardrobeCostPerWearRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeCostPerWearRowToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeCostPerWearRow&&(identical(other.profileId, profileId) || other.profileId == profileId)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.name, name) || other.name == name)&&(identical(other.priceMinor, priceMinor) || other.priceMinor == priceMinor)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.timesWorn, timesWorn) || other.timesWorn == timesWorn)&&(identical(other.lastWorn, lastWorn) || other.lastWorn == lastWorn)&&(identical(other.costPerWearMinor, costPerWearMinor) || other.costPerWearMinor == costPerWearMinor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,profileId,itemId,name,priceMinor,currency,timesWorn,lastWorn,costPerWearMinor);
}

@override
String toString() {
    return 'WardrobeCostPerWearRow(profileId: $profileId, itemId: $itemId, name: $name, priceMinor: $priceMinor, currency: $currency, timesWorn: $timesWorn, lastWorn: $lastWorn, costPerWearMinor: $costPerWearMinor)';
}


}

/// @nodoc
abstract mixin class _$WardrobeCostPerWearRowCopyWith<$Res> implements $WardrobeCostPerWearRowCopyWith<$Res> {
  factory _$WardrobeCostPerWearRowCopyWith(_WardrobeCostPerWearRow value, $Res Function(_WardrobeCostPerWearRow) _then) = __$WardrobeCostPerWearRowCopyWithImpl;
@override @useResult
$Res call({
 String profileId, String itemId, String name, int? priceMinor, String? currency, int timesWorn,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) DateTime? lastWorn, int? costPerWearMinor
});




}
/// @nodoc
class __$WardrobeCostPerWearRowCopyWithImpl<$Res>
    implements _$WardrobeCostPerWearRowCopyWith<$Res> {
  __$WardrobeCostPerWearRowCopyWithImpl(this._self, this._then);

  final _WardrobeCostPerWearRow _self;
  final $Res Function(_WardrobeCostPerWearRow) _then;

/// Create a copy of WardrobeCostPerWearRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? profileId = null,Object? itemId = null,Object? name = null,Object? priceMinor = freezed,Object? currency = freezed,Object? timesWorn = null,Object? lastWorn = freezed,Object? costPerWearMinor = freezed,}) {
  return _then(_WardrobeCostPerWearRow(
profileId: null == profileId ? _self.profileId : profileId // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,priceMinor: freezed == priceMinor ? _self.priceMinor : priceMinor // ignore: cast_nullable_to_non_nullable
as int?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,timesWorn: null == timesWorn ? _self.timesWorn : timesWorn // ignore: cast_nullable_to_non_nullable
as int,lastWorn: freezed == lastWorn ? _self.lastWorn : lastWorn // ignore: cast_nullable_to_non_nullable
as DateTime?,costPerWearMinor: freezed == costPerWearMinor ? _self.costPerWearMinor : costPerWearMinor // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$WardrobeCostPerWearDashboard {

 WardrobeCostPerWearHeadline get headline; List<WardrobeCostPerWearRow> get rows; WardrobeCoverage get coverage;
/// Create a copy of WardrobeCostPerWearDashboard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeCostPerWearDashboardCopyWith<WardrobeCostPerWearDashboard> get copyWith => _$WardrobeCostPerWearDashboardCopyWithImpl<WardrobeCostPerWearDashboard>(this as WardrobeCostPerWearDashboard, _$identity);

  /// Serializes this WardrobeCostPerWearDashboard to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeCostPerWearDashboard;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeCostPerWearDashboard&&(identical(other.headline, _this.headline) || other.headline == _this.headline)&&const DeepCollectionEquality().equals(other.rows, _this.rows)&&(identical(other.coverage, _this.coverage) || other.coverage == _this.coverage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeCostPerWearDashboard;
  return Object.hash(runtimeType,_this.headline,const DeepCollectionEquality().hash(_this.rows),_this.coverage);
}

@override
String toString() {
  final _this = this as WardrobeCostPerWearDashboard;
  return 'WardrobeCostPerWearDashboard(headline: ${_this.headline}, rows: ${_this.rows}, coverage: ${_this.coverage})';
}


}

/// @nodoc
abstract mixin class $WardrobeCostPerWearDashboardCopyWith<$Res>  {
  factory $WardrobeCostPerWearDashboardCopyWith(WardrobeCostPerWearDashboard value, $Res Function(WardrobeCostPerWearDashboard) _then) = _$WardrobeCostPerWearDashboardCopyWithImpl;
@useResult
$Res call({
 WardrobeCostPerWearHeadline headline, List<WardrobeCostPerWearRow> rows, WardrobeCoverage coverage
});


$WardrobeCostPerWearHeadlineCopyWith<$Res> get headline;$WardrobeCoverageCopyWith<$Res> get coverage;

}
/// @nodoc
class _$WardrobeCostPerWearDashboardCopyWithImpl<$Res>
    implements $WardrobeCostPerWearDashboardCopyWith<$Res> {
  _$WardrobeCostPerWearDashboardCopyWithImpl(this._self, this._then);

  final WardrobeCostPerWearDashboard _self;
  final $Res Function(WardrobeCostPerWearDashboard) _then;

/// Create a copy of WardrobeCostPerWearDashboard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? headline = null,Object? rows = null,Object? coverage = null,}) {
  return _then(WardrobeCostPerWearDashboard(
headline: null == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as WardrobeCostPerWearHeadline,rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<WardrobeCostPerWearRow>,coverage: null == coverage ? _self.coverage : coverage // ignore: cast_nullable_to_non_nullable
as WardrobeCoverage,
  ));
}
/// Create a copy of WardrobeCostPerWearDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeCostPerWearHeadlineCopyWith<$Res> get headline {
  
  return $WardrobeCostPerWearHeadlineCopyWith<$Res>(_self.headline, (value) {
    return _then(_self.copyWith(headline: value));
  });
}/// Create a copy of WardrobeCostPerWearDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeCoverageCopyWith<$Res> get coverage {
  
  return $WardrobeCoverageCopyWith<$Res>(_self.coverage, (value) {
    return _then(_self.copyWith(coverage: value));
  });
}
}


/// Adds pattern-matching-related methods to [WardrobeCostPerWearDashboard].
extension WardrobeCostPerWearDashboardPatterns on WardrobeCostPerWearDashboard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeCostPerWearDashboard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeCostPerWearDashboard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeCostPerWearDashboard value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeCostPerWearDashboard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeCostPerWearDashboard value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeCostPerWearDashboard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WardrobeCostPerWearHeadline headline,  List<WardrobeCostPerWearRow> rows,  WardrobeCoverage coverage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeCostPerWearDashboard() when $default != null:
return $default(_that.headline,_that.rows,_that.coverage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WardrobeCostPerWearHeadline headline,  List<WardrobeCostPerWearRow> rows,  WardrobeCoverage coverage)  $default,) {final _that = this;
switch (_that) {
case _WardrobeCostPerWearDashboard():
return $default(_that.headline,_that.rows,_that.coverage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WardrobeCostPerWearHeadline headline,  List<WardrobeCostPerWearRow> rows,  WardrobeCoverage coverage)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeCostPerWearDashboard() when $default != null:
return $default(_that.headline,_that.rows,_that.coverage);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeCostPerWearDashboard implements WardrobeCostPerWearDashboard {
  const _WardrobeCostPerWearDashboard({required this.headline,  List<WardrobeCostPerWearRow> rows = const <WardrobeCostPerWearRow>[], required this.coverage}): _rows = rows;
  factory _WardrobeCostPerWearDashboard.fromJson(Map<String, dynamic> json) => _$WardrobeCostPerWearDashboardFromJson(json);

@override final  WardrobeCostPerWearHeadline headline;
 final  List<WardrobeCostPerWearRow> _rows;
@override@JsonKey() List<WardrobeCostPerWearRow> get rows {
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rows);
}

@override final  WardrobeCoverage coverage;

/// Create a copy of WardrobeCostPerWearDashboard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeCostPerWearDashboardCopyWith<_WardrobeCostPerWearDashboard> get copyWith => __$WardrobeCostPerWearDashboardCopyWithImpl<_WardrobeCostPerWearDashboard>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeCostPerWearDashboardToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeCostPerWearDashboard&&(identical(other.headline, headline) || other.headline == headline)&&const DeepCollectionEquality().equals(other.rows, _rows)&&(identical(other.coverage, coverage) || other.coverage == coverage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,headline,const DeepCollectionEquality().hash(_rows),coverage);
}

@override
String toString() {
    return 'WardrobeCostPerWearDashboard(headline: $headline, rows: $rows, coverage: $coverage)';
}


}

/// @nodoc
abstract mixin class _$WardrobeCostPerWearDashboardCopyWith<$Res> implements $WardrobeCostPerWearDashboardCopyWith<$Res> {
  factory _$WardrobeCostPerWearDashboardCopyWith(_WardrobeCostPerWearDashboard value, $Res Function(_WardrobeCostPerWearDashboard) _then) = __$WardrobeCostPerWearDashboardCopyWithImpl;
@override @useResult
$Res call({
 WardrobeCostPerWearHeadline headline, List<WardrobeCostPerWearRow> rows, WardrobeCoverage coverage
});


@override $WardrobeCostPerWearHeadlineCopyWith<$Res> get headline;@override $WardrobeCoverageCopyWith<$Res> get coverage;

}
/// @nodoc
class __$WardrobeCostPerWearDashboardCopyWithImpl<$Res>
    implements _$WardrobeCostPerWearDashboardCopyWith<$Res> {
  __$WardrobeCostPerWearDashboardCopyWithImpl(this._self, this._then);

  final _WardrobeCostPerWearDashboard _self;
  final $Res Function(_WardrobeCostPerWearDashboard) _then;

/// Create a copy of WardrobeCostPerWearDashboard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? headline = null,Object? rows = null,Object? coverage = null,}) {
  return _then(_WardrobeCostPerWearDashboard(
headline: null == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as WardrobeCostPerWearHeadline,rows: null == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<WardrobeCostPerWearRow>,coverage: null == coverage ? _self.coverage : coverage // ignore: cast_nullable_to_non_nullable
as WardrobeCoverage,
  ));
}

/// Create a copy of WardrobeCostPerWearDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeCostPerWearHeadlineCopyWith<$Res> get headline {
  
  return $WardrobeCostPerWearHeadlineCopyWith<$Res>(_self.headline, (value) {
    return _then(_self.copyWith(headline: value));
  });
}/// Create a copy of WardrobeCostPerWearDashboard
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
mixin _$WardrobeStyleProfileUnusedItem {

 String get itemId; String get name;
/// Create a copy of WardrobeStyleProfileUnusedItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeStyleProfileUnusedItemCopyWith<WardrobeStyleProfileUnusedItem> get copyWith => _$WardrobeStyleProfileUnusedItemCopyWithImpl<WardrobeStyleProfileUnusedItem>(this as WardrobeStyleProfileUnusedItem, _$identity);

  /// Serializes this WardrobeStyleProfileUnusedItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeStyleProfileUnusedItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeStyleProfileUnusedItem&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeStyleProfileUnusedItem;
  return Object.hash(runtimeType,_this.itemId,_this.name);
}

@override
String toString() {
  final _this = this as WardrobeStyleProfileUnusedItem;
  return 'WardrobeStyleProfileUnusedItem(itemId: ${_this.itemId}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $WardrobeStyleProfileUnusedItemCopyWith<$Res>  {
  factory $WardrobeStyleProfileUnusedItemCopyWith(WardrobeStyleProfileUnusedItem value, $Res Function(WardrobeStyleProfileUnusedItem) _then) = _$WardrobeStyleProfileUnusedItemCopyWithImpl;
@useResult
$Res call({
 String itemId, String name
});




}
/// @nodoc
class _$WardrobeStyleProfileUnusedItemCopyWithImpl<$Res>
    implements $WardrobeStyleProfileUnusedItemCopyWith<$Res> {
  _$WardrobeStyleProfileUnusedItemCopyWithImpl(this._self, this._then);

  final WardrobeStyleProfileUnusedItem _self;
  final $Res Function(WardrobeStyleProfileUnusedItem) _then;

/// Create a copy of WardrobeStyleProfileUnusedItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? name = null,}) {
  return _then(WardrobeStyleProfileUnusedItem(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeStyleProfileUnusedItem].
extension WardrobeStyleProfileUnusedItemPatterns on WardrobeStyleProfileUnusedItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeStyleProfileUnusedItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeStyleProfileUnusedItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeStyleProfileUnusedItem value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeStyleProfileUnusedItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeStyleProfileUnusedItem value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeStyleProfileUnusedItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String itemId,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeStyleProfileUnusedItem() when $default != null:
return $default(_that.itemId,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String itemId,  String name)  $default,) {final _that = this;
switch (_that) {
case _WardrobeStyleProfileUnusedItem():
return $default(_that.itemId,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String itemId,  String name)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeStyleProfileUnusedItem() when $default != null:
return $default(_that.itemId,_that.name);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeStyleProfileUnusedItem implements WardrobeStyleProfileUnusedItem {
  const _WardrobeStyleProfileUnusedItem({required this.itemId, required this.name});
  factory _WardrobeStyleProfileUnusedItem.fromJson(Map<String, dynamic> json) => _$WardrobeStyleProfileUnusedItemFromJson(json);

@override final  String itemId;
@override final  String name;

/// Create a copy of WardrobeStyleProfileUnusedItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeStyleProfileUnusedItemCopyWith<_WardrobeStyleProfileUnusedItem> get copyWith => __$WardrobeStyleProfileUnusedItemCopyWithImpl<_WardrobeStyleProfileUnusedItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeStyleProfileUnusedItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeStyleProfileUnusedItem&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId,name);
}

@override
String toString() {
    return 'WardrobeStyleProfileUnusedItem(itemId: $itemId, name: $name)';
}


}

/// @nodoc
abstract mixin class _$WardrobeStyleProfileUnusedItemCopyWith<$Res> implements $WardrobeStyleProfileUnusedItemCopyWith<$Res> {
  factory _$WardrobeStyleProfileUnusedItemCopyWith(_WardrobeStyleProfileUnusedItem value, $Res Function(_WardrobeStyleProfileUnusedItem) _then) = __$WardrobeStyleProfileUnusedItemCopyWithImpl;
@override @useResult
$Res call({
 String itemId, String name
});




}
/// @nodoc
class __$WardrobeStyleProfileUnusedItemCopyWithImpl<$Res>
    implements _$WardrobeStyleProfileUnusedItemCopyWith<$Res> {
  __$WardrobeStyleProfileUnusedItemCopyWithImpl(this._self, this._then);

  final _WardrobeStyleProfileUnusedItem _self;
  final $Res Function(_WardrobeStyleProfileUnusedItem) _then;

/// Create a copy of WardrobeStyleProfileUnusedItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? name = null,}) {
  return _then(_WardrobeStyleProfileUnusedItem(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardrobeStyleProfileDisplay {

 int get totalItems;@JsonKey(name: 'unused_30d') List<WardrobeStyleProfileUnusedItem> get unused30d;@JsonKey(name: 'unused_90d') List<WardrobeStyleProfileUnusedItem> get unused90d;
/// Create a copy of WardrobeStyleProfileDisplay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeStyleProfileDisplayCopyWith<WardrobeStyleProfileDisplay> get copyWith => _$WardrobeStyleProfileDisplayCopyWithImpl<WardrobeStyleProfileDisplay>(this as WardrobeStyleProfileDisplay, _$identity);

  /// Serializes this WardrobeStyleProfileDisplay to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeStyleProfileDisplay;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeStyleProfileDisplay&&(identical(other.totalItems, _this.totalItems) || other.totalItems == _this.totalItems)&&const DeepCollectionEquality().equals(other.unused30d, _this.unused30d)&&const DeepCollectionEquality().equals(other.unused90d, _this.unused90d));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeStyleProfileDisplay;
  return Object.hash(runtimeType,_this.totalItems,const DeepCollectionEquality().hash(_this.unused30d),const DeepCollectionEquality().hash(_this.unused90d));
}

@override
String toString() {
  final _this = this as WardrobeStyleProfileDisplay;
  return 'WardrobeStyleProfileDisplay(totalItems: ${_this.totalItems}, unused30d: ${_this.unused30d}, unused90d: ${_this.unused90d})';
}


}

/// @nodoc
abstract mixin class $WardrobeStyleProfileDisplayCopyWith<$Res>  {
  factory $WardrobeStyleProfileDisplayCopyWith(WardrobeStyleProfileDisplay value, $Res Function(WardrobeStyleProfileDisplay) _then) = _$WardrobeStyleProfileDisplayCopyWithImpl;
@useResult
$Res call({
 int totalItems,@JsonKey(name: 'unused_30d') List<WardrobeStyleProfileUnusedItem> unused30d,@JsonKey(name: 'unused_90d') List<WardrobeStyleProfileUnusedItem> unused90d
});




}
/// @nodoc
class _$WardrobeStyleProfileDisplayCopyWithImpl<$Res>
    implements $WardrobeStyleProfileDisplayCopyWith<$Res> {
  _$WardrobeStyleProfileDisplayCopyWithImpl(this._self, this._then);

  final WardrobeStyleProfileDisplay _self;
  final $Res Function(WardrobeStyleProfileDisplay) _then;

/// Create a copy of WardrobeStyleProfileDisplay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalItems = null,Object? unused30d = null,Object? unused90d = null,}) {
  return _then(WardrobeStyleProfileDisplay(
totalItems: null == totalItems ? _self.totalItems : totalItems // ignore: cast_nullable_to_non_nullable
as int,unused30d: null == unused30d ? _self.unused30d : unused30d // ignore: cast_nullable_to_non_nullable
as List<WardrobeStyleProfileUnusedItem>,unused90d: null == unused90d ? _self.unused90d : unused90d // ignore: cast_nullable_to_non_nullable
as List<WardrobeStyleProfileUnusedItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeStyleProfileDisplay].
extension WardrobeStyleProfileDisplayPatterns on WardrobeStyleProfileDisplay {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeStyleProfileDisplay value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeStyleProfileDisplay() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeStyleProfileDisplay value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeStyleProfileDisplay():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeStyleProfileDisplay value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeStyleProfileDisplay() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int totalItems, @JsonKey(name: 'unused_30d')  List<WardrobeStyleProfileUnusedItem> unused30d, @JsonKey(name: 'unused_90d')  List<WardrobeStyleProfileUnusedItem> unused90d)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeStyleProfileDisplay() when $default != null:
return $default(_that.totalItems,_that.unused30d,_that.unused90d);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int totalItems, @JsonKey(name: 'unused_30d')  List<WardrobeStyleProfileUnusedItem> unused30d, @JsonKey(name: 'unused_90d')  List<WardrobeStyleProfileUnusedItem> unused90d)  $default,) {final _that = this;
switch (_that) {
case _WardrobeStyleProfileDisplay():
return $default(_that.totalItems,_that.unused30d,_that.unused90d);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int totalItems, @JsonKey(name: 'unused_30d')  List<WardrobeStyleProfileUnusedItem> unused30d, @JsonKey(name: 'unused_90d')  List<WardrobeStyleProfileUnusedItem> unused90d)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeStyleProfileDisplay() when $default != null:
return $default(_that.totalItems,_that.unused30d,_that.unused90d);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeStyleProfileDisplay implements WardrobeStyleProfileDisplay {
  const _WardrobeStyleProfileDisplay({this.totalItems = 0, @JsonKey(name: 'unused_30d')  List<WardrobeStyleProfileUnusedItem> unused30d = const <WardrobeStyleProfileUnusedItem>[], @JsonKey(name: 'unused_90d')  List<WardrobeStyleProfileUnusedItem> unused90d = const <WardrobeStyleProfileUnusedItem>[]}): _unused30d = unused30d,_unused90d = unused90d;
  factory _WardrobeStyleProfileDisplay.fromJson(Map<String, dynamic> json) => _$WardrobeStyleProfileDisplayFromJson(json);

@override@JsonKey() final  int totalItems;
 final  List<WardrobeStyleProfileUnusedItem> _unused30d;
@override@JsonKey(name: 'unused_30d') List<WardrobeStyleProfileUnusedItem> get unused30d {
  if (_unused30d is EqualUnmodifiableListView) return _unused30d;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_unused30d);
}

 final  List<WardrobeStyleProfileUnusedItem> _unused90d;
@override@JsonKey(name: 'unused_90d') List<WardrobeStyleProfileUnusedItem> get unused90d {
  if (_unused90d is EqualUnmodifiableListView) return _unused90d;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_unused90d);
}


/// Create a copy of WardrobeStyleProfileDisplay
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeStyleProfileDisplayCopyWith<_WardrobeStyleProfileDisplay> get copyWith => __$WardrobeStyleProfileDisplayCopyWithImpl<_WardrobeStyleProfileDisplay>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeStyleProfileDisplayToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeStyleProfileDisplay&&(identical(other.totalItems, totalItems) || other.totalItems == totalItems)&&const DeepCollectionEquality().equals(other.unused30d, _unused30d)&&const DeepCollectionEquality().equals(other.unused90d, _unused90d));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,totalItems,const DeepCollectionEquality().hash(_unused30d),const DeepCollectionEquality().hash(_unused90d));
}

@override
String toString() {
    return 'WardrobeStyleProfileDisplay(totalItems: $totalItems, unused30d: $unused30d, unused90d: $unused90d)';
}


}

/// @nodoc
abstract mixin class _$WardrobeStyleProfileDisplayCopyWith<$Res> implements $WardrobeStyleProfileDisplayCopyWith<$Res> {
  factory _$WardrobeStyleProfileDisplayCopyWith(_WardrobeStyleProfileDisplay value, $Res Function(_WardrobeStyleProfileDisplay) _then) = __$WardrobeStyleProfileDisplayCopyWithImpl;
@override @useResult
$Res call({
 int totalItems,@JsonKey(name: 'unused_30d') List<WardrobeStyleProfileUnusedItem> unused30d,@JsonKey(name: 'unused_90d') List<WardrobeStyleProfileUnusedItem> unused90d
});




}
/// @nodoc
class __$WardrobeStyleProfileDisplayCopyWithImpl<$Res>
    implements _$WardrobeStyleProfileDisplayCopyWith<$Res> {
  __$WardrobeStyleProfileDisplayCopyWithImpl(this._self, this._then);

  final _WardrobeStyleProfileDisplay _self;
  final $Res Function(_WardrobeStyleProfileDisplay) _then;

/// Create a copy of WardrobeStyleProfileDisplay
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalItems = null,Object? unused30d = null,Object? unused90d = null,}) {
  return _then(_WardrobeStyleProfileDisplay(
totalItems: null == totalItems ? _self.totalItems : totalItems // ignore: cast_nullable_to_non_nullable
as int,unused30d: null == unused30d ? _self._unused30d : unused30d // ignore: cast_nullable_to_non_nullable
as List<WardrobeStyleProfileUnusedItem>,unused90d: null == unused90d ? _self._unused90d : unused90d // ignore: cast_nullable_to_non_nullable
as List<WardrobeStyleProfileUnusedItem>,
  ));
}


}


/// @nodoc
mixin _$WardrobeStyleProfileResponse {

 Map<String, dynamic> get profile; String? get schemaVersion; bool get empty; WardrobeStyleProfileDisplay? get display;
/// Create a copy of WardrobeStyleProfileResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeStyleProfileResponseCopyWith<WardrobeStyleProfileResponse> get copyWith => _$WardrobeStyleProfileResponseCopyWithImpl<WardrobeStyleProfileResponse>(this as WardrobeStyleProfileResponse, _$identity);

  /// Serializes this WardrobeStyleProfileResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeStyleProfileResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeStyleProfileResponse&&const DeepCollectionEquality().equals(other.profile, _this.profile)&&(identical(other.schemaVersion, _this.schemaVersion) || other.schemaVersion == _this.schemaVersion)&&(identical(other.empty, _this.empty) || other.empty == _this.empty)&&(identical(other.display, _this.display) || other.display == _this.display));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeStyleProfileResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.profile),_this.schemaVersion,_this.empty,_this.display);
}

@override
String toString() {
  final _this = this as WardrobeStyleProfileResponse;
  return 'WardrobeStyleProfileResponse(profile: ${_this.profile}, schemaVersion: ${_this.schemaVersion}, empty: ${_this.empty}, display: ${_this.display})';
}


}

/// @nodoc
abstract mixin class $WardrobeStyleProfileResponseCopyWith<$Res>  {
  factory $WardrobeStyleProfileResponseCopyWith(WardrobeStyleProfileResponse value, $Res Function(WardrobeStyleProfileResponse) _then) = _$WardrobeStyleProfileResponseCopyWithImpl;
@useResult
$Res call({
 Map<String, dynamic> profile, String? schemaVersion, bool empty, WardrobeStyleProfileDisplay? display
});


$WardrobeStyleProfileDisplayCopyWith<$Res>? get display;

}
/// @nodoc
class _$WardrobeStyleProfileResponseCopyWithImpl<$Res>
    implements $WardrobeStyleProfileResponseCopyWith<$Res> {
  _$WardrobeStyleProfileResponseCopyWithImpl(this._self, this._then);

  final WardrobeStyleProfileResponse _self;
  final $Res Function(WardrobeStyleProfileResponse) _then;

/// Create a copy of WardrobeStyleProfileResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? profile = null,Object? schemaVersion = freezed,Object? empty = null,Object? display = freezed,}) {
  return _then(WardrobeStyleProfileResponse(
profile: null == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,schemaVersion: freezed == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as String?,empty: null == empty ? _self.empty : empty // ignore: cast_nullable_to_non_nullable
as bool,display: freezed == display ? _self.display : display // ignore: cast_nullable_to_non_nullable
as WardrobeStyleProfileDisplay?,
  ));
}
/// Create a copy of WardrobeStyleProfileResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeStyleProfileDisplayCopyWith<$Res>? get display {
    if (_self.display == null) {
    return null;
  }

  return $WardrobeStyleProfileDisplayCopyWith<$Res>(_self.display!, (value) {
    return _then(_self.copyWith(display: value));
  });
}
}


/// Adds pattern-matching-related methods to [WardrobeStyleProfileResponse].
extension WardrobeStyleProfileResponsePatterns on WardrobeStyleProfileResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeStyleProfileResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeStyleProfileResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeStyleProfileResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeStyleProfileResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeStyleProfileResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeStyleProfileResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, dynamic> profile,  String? schemaVersion,  bool empty,  WardrobeStyleProfileDisplay? display)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeStyleProfileResponse() when $default != null:
return $default(_that.profile,_that.schemaVersion,_that.empty,_that.display);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, dynamic> profile,  String? schemaVersion,  bool empty,  WardrobeStyleProfileDisplay? display)  $default,) {final _that = this;
switch (_that) {
case _WardrobeStyleProfileResponse():
return $default(_that.profile,_that.schemaVersion,_that.empty,_that.display);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, dynamic> profile,  String? schemaVersion,  bool empty,  WardrobeStyleProfileDisplay? display)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeStyleProfileResponse() when $default != null:
return $default(_that.profile,_that.schemaVersion,_that.empty,_that.display);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeStyleProfileResponse implements WardrobeStyleProfileResponse {
  const _WardrobeStyleProfileResponse({ Map<String, dynamic> profile = const <String, dynamic>{}, this.schemaVersion, this.empty = false, this.display}): _profile = profile;
  factory _WardrobeStyleProfileResponse.fromJson(Map<String, dynamic> json) => _$WardrobeStyleProfileResponseFromJson(json);

 final  Map<String, dynamic> _profile;
@override@JsonKey() Map<String, dynamic> get profile {
  if (_profile is EqualUnmodifiableMapView) return _profile;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_profile);
}

@override final  String? schemaVersion;
@override@JsonKey() final  bool empty;
@override final  WardrobeStyleProfileDisplay? display;

/// Create a copy of WardrobeStyleProfileResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeStyleProfileResponseCopyWith<_WardrobeStyleProfileResponse> get copyWith => __$WardrobeStyleProfileResponseCopyWithImpl<_WardrobeStyleProfileResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeStyleProfileResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeStyleProfileResponse&&const DeepCollectionEquality().equals(other.profile, _profile)&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.empty, empty) || other.empty == empty)&&(identical(other.display, display) || other.display == display));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_profile),schemaVersion,empty,display);
}

@override
String toString() {
    return 'WardrobeStyleProfileResponse(profile: $profile, schemaVersion: $schemaVersion, empty: $empty, display: $display)';
}


}

/// @nodoc
abstract mixin class _$WardrobeStyleProfileResponseCopyWith<$Res> implements $WardrobeStyleProfileResponseCopyWith<$Res> {
  factory _$WardrobeStyleProfileResponseCopyWith(_WardrobeStyleProfileResponse value, $Res Function(_WardrobeStyleProfileResponse) _then) = __$WardrobeStyleProfileResponseCopyWithImpl;
@override @useResult
$Res call({
 Map<String, dynamic> profile, String? schemaVersion, bool empty, WardrobeStyleProfileDisplay? display
});


@override $WardrobeStyleProfileDisplayCopyWith<$Res>? get display;

}
/// @nodoc
class __$WardrobeStyleProfileResponseCopyWithImpl<$Res>
    implements _$WardrobeStyleProfileResponseCopyWith<$Res> {
  __$WardrobeStyleProfileResponseCopyWithImpl(this._self, this._then);

  final _WardrobeStyleProfileResponse _self;
  final $Res Function(_WardrobeStyleProfileResponse) _then;

/// Create a copy of WardrobeStyleProfileResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? profile = null,Object? schemaVersion = freezed,Object? empty = null,Object? display = freezed,}) {
  return _then(_WardrobeStyleProfileResponse(
profile: null == profile ? _self._profile : profile // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,schemaVersion: freezed == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as String?,empty: null == empty ? _self.empty : empty // ignore: cast_nullable_to_non_nullable
as bool,display: freezed == display ? _self.display : display // ignore: cast_nullable_to_non_nullable
as WardrobeStyleProfileDisplay?,
  ));
}

/// Create a copy of WardrobeStyleProfileResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeStyleProfileDisplayCopyWith<$Res>? get display {
    if (_self.display == null) {
    return null;
  }

  return $WardrobeStyleProfileDisplayCopyWith<$Res>(_self.display!, (value) {
    return _then(_self.copyWith(display: value));
  });
}
}

// dart format on
