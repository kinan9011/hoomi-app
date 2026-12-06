// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'printing_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FilamentCreate {

 String get name; String get material; String? get manufacturerId; String get colorName; List<String> get colors; double? get diameter; int? get printTempMin; int? get printTempMax; int? get bedTempMin; int? get bedTempMax;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get density; String get type; int? get wavelength; double? get exposureTime; double? get bottomExposureTime; double? get viscosity; double? get price; double? get netWeight; double? get spoolWeight; String? get articleNumber; String get comment; Map<String, dynamic> get extraFields;@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) MultiColorDirection? get multiColorDirection;@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) Finish? get finish;@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) Pattern? get pattern; bool? get translucent; bool? get glow; String? get externalId;
/// Create a copy of FilamentCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FilamentCreateCopyWith<FilamentCreate> get copyWith => _$FilamentCreateCopyWithImpl<FilamentCreate>(this as FilamentCreate, _$identity);

  /// Serializes this FilamentCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FilamentCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FilamentCreate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.material, _this.material) || other.material == _this.material)&&(identical(other.manufacturerId, _this.manufacturerId) || other.manufacturerId == _this.manufacturerId)&&(identical(other.colorName, _this.colorName) || other.colorName == _this.colorName)&&const DeepCollectionEquality().equals(other.colors, _this.colors)&&(identical(other.diameter, _this.diameter) || other.diameter == _this.diameter)&&(identical(other.printTempMin, _this.printTempMin) || other.printTempMin == _this.printTempMin)&&(identical(other.printTempMax, _this.printTempMax) || other.printTempMax == _this.printTempMax)&&(identical(other.bedTempMin, _this.bedTempMin) || other.bedTempMin == _this.bedTempMin)&&(identical(other.bedTempMax, _this.bedTempMax) || other.bedTempMax == _this.bedTempMax)&&(identical(other.density, _this.density) || other.density == _this.density)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.wavelength, _this.wavelength) || other.wavelength == _this.wavelength)&&(identical(other.exposureTime, _this.exposureTime) || other.exposureTime == _this.exposureTime)&&(identical(other.bottomExposureTime, _this.bottomExposureTime) || other.bottomExposureTime == _this.bottomExposureTime)&&(identical(other.viscosity, _this.viscosity) || other.viscosity == _this.viscosity)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.netWeight, _this.netWeight) || other.netWeight == _this.netWeight)&&(identical(other.spoolWeight, _this.spoolWeight) || other.spoolWeight == _this.spoolWeight)&&(identical(other.articleNumber, _this.articleNumber) || other.articleNumber == _this.articleNumber)&&(identical(other.comment, _this.comment) || other.comment == _this.comment)&&const DeepCollectionEquality().equals(other.extraFields, _this.extraFields)&&(identical(other.multiColorDirection, _this.multiColorDirection) || other.multiColorDirection == _this.multiColorDirection)&&(identical(other.finish, _this.finish) || other.finish == _this.finish)&&(identical(other.pattern, _this.pattern) || other.pattern == _this.pattern)&&(identical(other.translucent, _this.translucent) || other.translucent == _this.translucent)&&(identical(other.glow, _this.glow) || other.glow == _this.glow)&&(identical(other.externalId, _this.externalId) || other.externalId == _this.externalId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FilamentCreate;
  return Object.hashAll([runtimeType,_this.name,_this.material,_this.manufacturerId,_this.colorName,const DeepCollectionEquality().hash(_this.colors),_this.diameter,_this.printTempMin,_this.printTempMax,_this.bedTempMin,_this.bedTempMax,_this.density,_this.type,_this.wavelength,_this.exposureTime,_this.bottomExposureTime,_this.viscosity,_this.price,_this.netWeight,_this.spoolWeight,_this.articleNumber,_this.comment,const DeepCollectionEquality().hash(_this.extraFields),_this.multiColorDirection,_this.finish,_this.pattern,_this.translucent,_this.glow,_this.externalId]);
}

@override
String toString() {
  final _this = this as FilamentCreate;
  return 'FilamentCreate(name: ${_this.name}, material: ${_this.material}, manufacturerId: ${_this.manufacturerId}, colorName: ${_this.colorName}, colors: ${_this.colors}, diameter: ${_this.diameter}, printTempMin: ${_this.printTempMin}, printTempMax: ${_this.printTempMax}, bedTempMin: ${_this.bedTempMin}, bedTempMax: ${_this.bedTempMax}, density: ${_this.density}, type: ${_this.type}, wavelength: ${_this.wavelength}, exposureTime: ${_this.exposureTime}, bottomExposureTime: ${_this.bottomExposureTime}, viscosity: ${_this.viscosity}, price: ${_this.price}, netWeight: ${_this.netWeight}, spoolWeight: ${_this.spoolWeight}, articleNumber: ${_this.articleNumber}, comment: ${_this.comment}, extraFields: ${_this.extraFields}, multiColorDirection: ${_this.multiColorDirection}, finish: ${_this.finish}, pattern: ${_this.pattern}, translucent: ${_this.translucent}, glow: ${_this.glow}, externalId: ${_this.externalId})';
}


}

/// @nodoc
abstract mixin class $FilamentCreateCopyWith<$Res>  {
  factory $FilamentCreateCopyWith(FilamentCreate value, $Res Function(FilamentCreate) _then) = _$FilamentCreateCopyWithImpl;
@useResult
$Res call({
 String name, String material, String? manufacturerId, String colorName, List<String> colors, double? diameter, int? printTempMin, int? printTempMax, int? bedTempMin, int? bedTempMax,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double density, String type, int? wavelength, double? exposureTime, double? bottomExposureTime, double? viscosity, double? price, double? netWeight, double? spoolWeight, String? articleNumber, String comment, Map<String, dynamic> extraFields,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) MultiColorDirection? multiColorDirection,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) Finish? finish,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) Pattern? pattern, bool? translucent, bool? glow, String? externalId
});




}
/// @nodoc
class _$FilamentCreateCopyWithImpl<$Res>
    implements $FilamentCreateCopyWith<$Res> {
  _$FilamentCreateCopyWithImpl(this._self, this._then);

  final FilamentCreate _self;
  final $Res Function(FilamentCreate) _then;

/// Create a copy of FilamentCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? material = null,Object? manufacturerId = freezed,Object? colorName = null,Object? colors = null,Object? diameter = freezed,Object? printTempMin = freezed,Object? printTempMax = freezed,Object? bedTempMin = freezed,Object? bedTempMax = freezed,Object? density = null,Object? type = null,Object? wavelength = freezed,Object? exposureTime = freezed,Object? bottomExposureTime = freezed,Object? viscosity = freezed,Object? price = freezed,Object? netWeight = freezed,Object? spoolWeight = freezed,Object? articleNumber = freezed,Object? comment = null,Object? extraFields = null,Object? multiColorDirection = freezed,Object? finish = freezed,Object? pattern = freezed,Object? translucent = freezed,Object? glow = freezed,Object? externalId = freezed,}) {
  return _then(FilamentCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,material: null == material ? _self.material : material // ignore: cast_nullable_to_non_nullable
as String,manufacturerId: freezed == manufacturerId ? _self.manufacturerId : manufacturerId // ignore: cast_nullable_to_non_nullable
as String?,colorName: null == colorName ? _self.colorName : colorName // ignore: cast_nullable_to_non_nullable
as String,colors: null == colors ? _self.colors : colors // ignore: cast_nullable_to_non_nullable
as List<String>,diameter: freezed == diameter ? _self.diameter : diameter // ignore: cast_nullable_to_non_nullable
as double?,printTempMin: freezed == printTempMin ? _self.printTempMin : printTempMin // ignore: cast_nullable_to_non_nullable
as int?,printTempMax: freezed == printTempMax ? _self.printTempMax : printTempMax // ignore: cast_nullable_to_non_nullable
as int?,bedTempMin: freezed == bedTempMin ? _self.bedTempMin : bedTempMin // ignore: cast_nullable_to_non_nullable
as int?,bedTempMax: freezed == bedTempMax ? _self.bedTempMax : bedTempMax // ignore: cast_nullable_to_non_nullable
as int?,density: null == density ? _self.density : density // ignore: cast_nullable_to_non_nullable
as double,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,wavelength: freezed == wavelength ? _self.wavelength : wavelength // ignore: cast_nullable_to_non_nullable
as int?,exposureTime: freezed == exposureTime ? _self.exposureTime : exposureTime // ignore: cast_nullable_to_non_nullable
as double?,bottomExposureTime: freezed == bottomExposureTime ? _self.bottomExposureTime : bottomExposureTime // ignore: cast_nullable_to_non_nullable
as double?,viscosity: freezed == viscosity ? _self.viscosity : viscosity // ignore: cast_nullable_to_non_nullable
as double?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double?,netWeight: freezed == netWeight ? _self.netWeight : netWeight // ignore: cast_nullable_to_non_nullable
as double?,spoolWeight: freezed == spoolWeight ? _self.spoolWeight : spoolWeight // ignore: cast_nullable_to_non_nullable
as double?,articleNumber: freezed == articleNumber ? _self.articleNumber : articleNumber // ignore: cast_nullable_to_non_nullable
as String?,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,extraFields: null == extraFields ? _self.extraFields : extraFields // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,multiColorDirection: freezed == multiColorDirection ? _self.multiColorDirection : multiColorDirection // ignore: cast_nullable_to_non_nullable
as MultiColorDirection?,finish: freezed == finish ? _self.finish : finish // ignore: cast_nullable_to_non_nullable
as Finish?,pattern: freezed == pattern ? _self.pattern : pattern // ignore: cast_nullable_to_non_nullable
as Pattern?,translucent: freezed == translucent ? _self.translucent : translucent // ignore: cast_nullable_to_non_nullable
as bool?,glow: freezed == glow ? _self.glow : glow // ignore: cast_nullable_to_non_nullable
as bool?,externalId: freezed == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FilamentCreate].
extension FilamentCreatePatterns on FilamentCreate {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FilamentCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FilamentCreate() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FilamentCreate value)  $default,){
final _that = this;
switch (_that) {
case _FilamentCreate():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FilamentCreate value)?  $default,){
final _that = this;
switch (_that) {
case _FilamentCreate() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String material,  String? manufacturerId,  String colorName,  List<String> colors,  double? diameter,  int? printTempMin,  int? printTempMax,  int? bedTempMin,  int? bedTempMax, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double density,  String type,  int? wavelength,  double? exposureTime,  double? bottomExposureTime,  double? viscosity,  double? price,  double? netWeight,  double? spoolWeight,  String? articleNumber,  String comment,  Map<String, dynamic> extraFields, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  MultiColorDirection? multiColorDirection, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  Finish? finish, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  Pattern? pattern,  bool? translucent,  bool? glow,  String? externalId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FilamentCreate() when $default != null:
return $default(_that.name,_that.material,_that.manufacturerId,_that.colorName,_that.colors,_that.diameter,_that.printTempMin,_that.printTempMax,_that.bedTempMin,_that.bedTempMax,_that.density,_that.type,_that.wavelength,_that.exposureTime,_that.bottomExposureTime,_that.viscosity,_that.price,_that.netWeight,_that.spoolWeight,_that.articleNumber,_that.comment,_that.extraFields,_that.multiColorDirection,_that.finish,_that.pattern,_that.translucent,_that.glow,_that.externalId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String material,  String? manufacturerId,  String colorName,  List<String> colors,  double? diameter,  int? printTempMin,  int? printTempMax,  int? bedTempMin,  int? bedTempMax, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double density,  String type,  int? wavelength,  double? exposureTime,  double? bottomExposureTime,  double? viscosity,  double? price,  double? netWeight,  double? spoolWeight,  String? articleNumber,  String comment,  Map<String, dynamic> extraFields, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  MultiColorDirection? multiColorDirection, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  Finish? finish, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  Pattern? pattern,  bool? translucent,  bool? glow,  String? externalId)  $default,) {final _that = this;
switch (_that) {
case _FilamentCreate():
return $default(_that.name,_that.material,_that.manufacturerId,_that.colorName,_that.colors,_that.diameter,_that.printTempMin,_that.printTempMax,_that.bedTempMin,_that.bedTempMax,_that.density,_that.type,_that.wavelength,_that.exposureTime,_that.bottomExposureTime,_that.viscosity,_that.price,_that.netWeight,_that.spoolWeight,_that.articleNumber,_that.comment,_that.extraFields,_that.multiColorDirection,_that.finish,_that.pattern,_that.translucent,_that.glow,_that.externalId);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String material,  String? manufacturerId,  String colorName,  List<String> colors,  double? diameter,  int? printTempMin,  int? printTempMax,  int? bedTempMin,  int? bedTempMax, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double density,  String type,  int? wavelength,  double? exposureTime,  double? bottomExposureTime,  double? viscosity,  double? price,  double? netWeight,  double? spoolWeight,  String? articleNumber,  String comment,  Map<String, dynamic> extraFields, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  MultiColorDirection? multiColorDirection, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  Finish? finish, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  Pattern? pattern,  bool? translucent,  bool? glow,  String? externalId)?  $default,) {final _that = this;
switch (_that) {
case _FilamentCreate() when $default != null:
return $default(_that.name,_that.material,_that.manufacturerId,_that.colorName,_that.colors,_that.diameter,_that.printTempMin,_that.printTempMax,_that.bedTempMin,_that.bedTempMax,_that.density,_that.type,_that.wavelength,_that.exposureTime,_that.bottomExposureTime,_that.viscosity,_that.price,_that.netWeight,_that.spoolWeight,_that.articleNumber,_that.comment,_that.extraFields,_that.multiColorDirection,_that.finish,_that.pattern,_that.translucent,_that.glow,_that.externalId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FilamentCreate implements FilamentCreate {
  const _FilamentCreate({required this.name, required this.material, this.manufacturerId, this.colorName = '',  List<String> colors = const <String>[], this.diameter, this.printTempMin, this.printTempMax, this.bedTempMin, this.bedTempMax, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.density = 1.24, this.type = 'filament', this.wavelength, this.exposureTime, this.bottomExposureTime, this.viscosity, this.price, this.netWeight, this.spoolWeight, this.articleNumber, this.comment = '',  Map<String, dynamic> extraFields = const <String, dynamic>{}, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) this.multiColorDirection, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) this.finish, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) this.pattern, this.translucent, this.glow, this.externalId}): _colors = colors,_extraFields = extraFields;
  factory _FilamentCreate.fromJson(Map<String, dynamic> json) => _$FilamentCreateFromJson(json);

@override final  String name;
@override final  String material;
@override final  String? manufacturerId;
@override@JsonKey() final  String colorName;
 final  List<String> _colors;
@override@JsonKey() List<String> get colors {
  if (_colors is EqualUnmodifiableListView) return _colors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_colors);
}

@override final  double? diameter;
@override final  int? printTempMin;
@override final  int? printTempMax;
@override final  int? bedTempMin;
@override final  int? bedTempMax;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double density;
@override@JsonKey() final  String type;
@override final  int? wavelength;
@override final  double? exposureTime;
@override final  double? bottomExposureTime;
@override final  double? viscosity;
@override final  double? price;
@override final  double? netWeight;
@override final  double? spoolWeight;
@override final  String? articleNumber;
@override@JsonKey() final  String comment;
 final  Map<String, dynamic> _extraFields;
@override@JsonKey() Map<String, dynamic> get extraFields {
  if (_extraFields is EqualUnmodifiableMapView) return _extraFields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_extraFields);
}

@override@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) final  MultiColorDirection? multiColorDirection;
@override@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) final  Finish? finish;
@override@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) final  Pattern? pattern;
@override final  bool? translucent;
@override final  bool? glow;
@override final  String? externalId;

/// Create a copy of FilamentCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FilamentCreateCopyWith<_FilamentCreate> get copyWith => __$FilamentCreateCopyWithImpl<_FilamentCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FilamentCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FilamentCreate&&(identical(other.name, name) || other.name == name)&&(identical(other.material, material) || other.material == material)&&(identical(other.manufacturerId, manufacturerId) || other.manufacturerId == manufacturerId)&&(identical(other.colorName, colorName) || other.colorName == colorName)&&const DeepCollectionEquality().equals(other.colors, _colors)&&(identical(other.diameter, diameter) || other.diameter == diameter)&&(identical(other.printTempMin, printTempMin) || other.printTempMin == printTempMin)&&(identical(other.printTempMax, printTempMax) || other.printTempMax == printTempMax)&&(identical(other.bedTempMin, bedTempMin) || other.bedTempMin == bedTempMin)&&(identical(other.bedTempMax, bedTempMax) || other.bedTempMax == bedTempMax)&&(identical(other.density, density) || other.density == density)&&(identical(other.type, type) || other.type == type)&&(identical(other.wavelength, wavelength) || other.wavelength == wavelength)&&(identical(other.exposureTime, exposureTime) || other.exposureTime == exposureTime)&&(identical(other.bottomExposureTime, bottomExposureTime) || other.bottomExposureTime == bottomExposureTime)&&(identical(other.viscosity, viscosity) || other.viscosity == viscosity)&&(identical(other.price, price) || other.price == price)&&(identical(other.netWeight, netWeight) || other.netWeight == netWeight)&&(identical(other.spoolWeight, spoolWeight) || other.spoolWeight == spoolWeight)&&(identical(other.articleNumber, articleNumber) || other.articleNumber == articleNumber)&&(identical(other.comment, comment) || other.comment == comment)&&const DeepCollectionEquality().equals(other.extraFields, _extraFields)&&(identical(other.multiColorDirection, multiColorDirection) || other.multiColorDirection == multiColorDirection)&&(identical(other.finish, finish) || other.finish == finish)&&(identical(other.pattern, pattern) || other.pattern == pattern)&&(identical(other.translucent, translucent) || other.translucent == translucent)&&(identical(other.glow, glow) || other.glow == glow)&&(identical(other.externalId, externalId) || other.externalId == externalId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,name,material,manufacturerId,colorName,const DeepCollectionEquality().hash(_colors),diameter,printTempMin,printTempMax,bedTempMin,bedTempMax,density,type,wavelength,exposureTime,bottomExposureTime,viscosity,price,netWeight,spoolWeight,articleNumber,comment,const DeepCollectionEquality().hash(_extraFields),multiColorDirection,finish,pattern,translucent,glow,externalId]);
}

@override
String toString() {
    return 'FilamentCreate(name: $name, material: $material, manufacturerId: $manufacturerId, colorName: $colorName, colors: $colors, diameter: $diameter, printTempMin: $printTempMin, printTempMax: $printTempMax, bedTempMin: $bedTempMin, bedTempMax: $bedTempMax, density: $density, type: $type, wavelength: $wavelength, exposureTime: $exposureTime, bottomExposureTime: $bottomExposureTime, viscosity: $viscosity, price: $price, netWeight: $netWeight, spoolWeight: $spoolWeight, articleNumber: $articleNumber, comment: $comment, extraFields: $extraFields, multiColorDirection: $multiColorDirection, finish: $finish, pattern: $pattern, translucent: $translucent, glow: $glow, externalId: $externalId)';
}


}

/// @nodoc
abstract mixin class _$FilamentCreateCopyWith<$Res> implements $FilamentCreateCopyWith<$Res> {
  factory _$FilamentCreateCopyWith(_FilamentCreate value, $Res Function(_FilamentCreate) _then) = __$FilamentCreateCopyWithImpl;
@override @useResult
$Res call({
 String name, String material, String? manufacturerId, String colorName, List<String> colors, double? diameter, int? printTempMin, int? printTempMax, int? bedTempMin, int? bedTempMax,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double density, String type, int? wavelength, double? exposureTime, double? bottomExposureTime, double? viscosity, double? price, double? netWeight, double? spoolWeight, String? articleNumber, String comment, Map<String, dynamic> extraFields,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) MultiColorDirection? multiColorDirection,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) Finish? finish,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) Pattern? pattern, bool? translucent, bool? glow, String? externalId
});




}
/// @nodoc
class __$FilamentCreateCopyWithImpl<$Res>
    implements _$FilamentCreateCopyWith<$Res> {
  __$FilamentCreateCopyWithImpl(this._self, this._then);

  final _FilamentCreate _self;
  final $Res Function(_FilamentCreate) _then;

/// Create a copy of FilamentCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? material = null,Object? manufacturerId = freezed,Object? colorName = null,Object? colors = null,Object? diameter = freezed,Object? printTempMin = freezed,Object? printTempMax = freezed,Object? bedTempMin = freezed,Object? bedTempMax = freezed,Object? density = null,Object? type = null,Object? wavelength = freezed,Object? exposureTime = freezed,Object? bottomExposureTime = freezed,Object? viscosity = freezed,Object? price = freezed,Object? netWeight = freezed,Object? spoolWeight = freezed,Object? articleNumber = freezed,Object? comment = null,Object? extraFields = null,Object? multiColorDirection = freezed,Object? finish = freezed,Object? pattern = freezed,Object? translucent = freezed,Object? glow = freezed,Object? externalId = freezed,}) {
  return _then(_FilamentCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,material: null == material ? _self.material : material // ignore: cast_nullable_to_non_nullable
as String,manufacturerId: freezed == manufacturerId ? _self.manufacturerId : manufacturerId // ignore: cast_nullable_to_non_nullable
as String?,colorName: null == colorName ? _self.colorName : colorName // ignore: cast_nullable_to_non_nullable
as String,colors: null == colors ? _self._colors : colors // ignore: cast_nullable_to_non_nullable
as List<String>,diameter: freezed == diameter ? _self.diameter : diameter // ignore: cast_nullable_to_non_nullable
as double?,printTempMin: freezed == printTempMin ? _self.printTempMin : printTempMin // ignore: cast_nullable_to_non_nullable
as int?,printTempMax: freezed == printTempMax ? _self.printTempMax : printTempMax // ignore: cast_nullable_to_non_nullable
as int?,bedTempMin: freezed == bedTempMin ? _self.bedTempMin : bedTempMin // ignore: cast_nullable_to_non_nullable
as int?,bedTempMax: freezed == bedTempMax ? _self.bedTempMax : bedTempMax // ignore: cast_nullable_to_non_nullable
as int?,density: null == density ? _self.density : density // ignore: cast_nullable_to_non_nullable
as double,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,wavelength: freezed == wavelength ? _self.wavelength : wavelength // ignore: cast_nullable_to_non_nullable
as int?,exposureTime: freezed == exposureTime ? _self.exposureTime : exposureTime // ignore: cast_nullable_to_non_nullable
as double?,bottomExposureTime: freezed == bottomExposureTime ? _self.bottomExposureTime : bottomExposureTime // ignore: cast_nullable_to_non_nullable
as double?,viscosity: freezed == viscosity ? _self.viscosity : viscosity // ignore: cast_nullable_to_non_nullable
as double?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double?,netWeight: freezed == netWeight ? _self.netWeight : netWeight // ignore: cast_nullable_to_non_nullable
as double?,spoolWeight: freezed == spoolWeight ? _self.spoolWeight : spoolWeight // ignore: cast_nullable_to_non_nullable
as double?,articleNumber: freezed == articleNumber ? _self.articleNumber : articleNumber // ignore: cast_nullable_to_non_nullable
as String?,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,extraFields: null == extraFields ? _self._extraFields : extraFields // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,multiColorDirection: freezed == multiColorDirection ? _self.multiColorDirection : multiColorDirection // ignore: cast_nullable_to_non_nullable
as MultiColorDirection?,finish: freezed == finish ? _self.finish : finish // ignore: cast_nullable_to_non_nullable
as Finish?,pattern: freezed == pattern ? _self.pattern : pattern // ignore: cast_nullable_to_non_nullable
as Pattern?,translucent: freezed == translucent ? _self.translucent : translucent // ignore: cast_nullable_to_non_nullable
as bool?,glow: freezed == glow ? _self.glow : glow // ignore: cast_nullable_to_non_nullable
as bool?,externalId: freezed == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$FilamentUpdate {

 String get name; String get material; String? get manufacturerId; String get colorName; List<String> get colors; double? get diameter; int? get printTempMin; int? get printTempMax; int? get bedTempMin; int? get bedTempMax;@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? get density; String get type; int? get wavelength; double? get exposureTime; double? get bottomExposureTime; double? get viscosity; double? get price; double? get netWeight; double? get spoolWeight; String? get articleNumber; String get comment; Map<String, dynamic> get extraFields;@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) MultiColorDirection? get multiColorDirection;@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) Finish? get finish;@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) Pattern? get pattern; bool? get translucent; bool? get glow; String? get externalId;
/// Create a copy of FilamentUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FilamentUpdateCopyWith<FilamentUpdate> get copyWith => _$FilamentUpdateCopyWithImpl<FilamentUpdate>(this as FilamentUpdate, _$identity);

  /// Serializes this FilamentUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FilamentUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FilamentUpdate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.material, _this.material) || other.material == _this.material)&&(identical(other.manufacturerId, _this.manufacturerId) || other.manufacturerId == _this.manufacturerId)&&(identical(other.colorName, _this.colorName) || other.colorName == _this.colorName)&&const DeepCollectionEquality().equals(other.colors, _this.colors)&&(identical(other.diameter, _this.diameter) || other.diameter == _this.diameter)&&(identical(other.printTempMin, _this.printTempMin) || other.printTempMin == _this.printTempMin)&&(identical(other.printTempMax, _this.printTempMax) || other.printTempMax == _this.printTempMax)&&(identical(other.bedTempMin, _this.bedTempMin) || other.bedTempMin == _this.bedTempMin)&&(identical(other.bedTempMax, _this.bedTempMax) || other.bedTempMax == _this.bedTempMax)&&(identical(other.density, _this.density) || other.density == _this.density)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.wavelength, _this.wavelength) || other.wavelength == _this.wavelength)&&(identical(other.exposureTime, _this.exposureTime) || other.exposureTime == _this.exposureTime)&&(identical(other.bottomExposureTime, _this.bottomExposureTime) || other.bottomExposureTime == _this.bottomExposureTime)&&(identical(other.viscosity, _this.viscosity) || other.viscosity == _this.viscosity)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.netWeight, _this.netWeight) || other.netWeight == _this.netWeight)&&(identical(other.spoolWeight, _this.spoolWeight) || other.spoolWeight == _this.spoolWeight)&&(identical(other.articleNumber, _this.articleNumber) || other.articleNumber == _this.articleNumber)&&(identical(other.comment, _this.comment) || other.comment == _this.comment)&&const DeepCollectionEquality().equals(other.extraFields, _this.extraFields)&&(identical(other.multiColorDirection, _this.multiColorDirection) || other.multiColorDirection == _this.multiColorDirection)&&(identical(other.finish, _this.finish) || other.finish == _this.finish)&&(identical(other.pattern, _this.pattern) || other.pattern == _this.pattern)&&(identical(other.translucent, _this.translucent) || other.translucent == _this.translucent)&&(identical(other.glow, _this.glow) || other.glow == _this.glow)&&(identical(other.externalId, _this.externalId) || other.externalId == _this.externalId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FilamentUpdate;
  return Object.hashAll([runtimeType,_this.name,_this.material,_this.manufacturerId,_this.colorName,const DeepCollectionEquality().hash(_this.colors),_this.diameter,_this.printTempMin,_this.printTempMax,_this.bedTempMin,_this.bedTempMax,_this.density,_this.type,_this.wavelength,_this.exposureTime,_this.bottomExposureTime,_this.viscosity,_this.price,_this.netWeight,_this.spoolWeight,_this.articleNumber,_this.comment,const DeepCollectionEquality().hash(_this.extraFields),_this.multiColorDirection,_this.finish,_this.pattern,_this.translucent,_this.glow,_this.externalId]);
}

@override
String toString() {
  final _this = this as FilamentUpdate;
  return 'FilamentUpdate(name: ${_this.name}, material: ${_this.material}, manufacturerId: ${_this.manufacturerId}, colorName: ${_this.colorName}, colors: ${_this.colors}, diameter: ${_this.diameter}, printTempMin: ${_this.printTempMin}, printTempMax: ${_this.printTempMax}, bedTempMin: ${_this.bedTempMin}, bedTempMax: ${_this.bedTempMax}, density: ${_this.density}, type: ${_this.type}, wavelength: ${_this.wavelength}, exposureTime: ${_this.exposureTime}, bottomExposureTime: ${_this.bottomExposureTime}, viscosity: ${_this.viscosity}, price: ${_this.price}, netWeight: ${_this.netWeight}, spoolWeight: ${_this.spoolWeight}, articleNumber: ${_this.articleNumber}, comment: ${_this.comment}, extraFields: ${_this.extraFields}, multiColorDirection: ${_this.multiColorDirection}, finish: ${_this.finish}, pattern: ${_this.pattern}, translucent: ${_this.translucent}, glow: ${_this.glow}, externalId: ${_this.externalId})';
}


}

/// @nodoc
abstract mixin class $FilamentUpdateCopyWith<$Res>  {
  factory $FilamentUpdateCopyWith(FilamentUpdate value, $Res Function(FilamentUpdate) _then) = _$FilamentUpdateCopyWithImpl;
@useResult
$Res call({
 String name, String material, String? manufacturerId, String colorName, List<String> colors, double? diameter, int? printTempMin, int? printTempMax, int? bedTempMin, int? bedTempMax,@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? density, String type, int? wavelength, double? exposureTime, double? bottomExposureTime, double? viscosity, double? price, double? netWeight, double? spoolWeight, String? articleNumber, String comment, Map<String, dynamic> extraFields,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) MultiColorDirection? multiColorDirection,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) Finish? finish,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) Pattern? pattern, bool? translucent, bool? glow, String? externalId
});




}
/// @nodoc
class _$FilamentUpdateCopyWithImpl<$Res>
    implements $FilamentUpdateCopyWith<$Res> {
  _$FilamentUpdateCopyWithImpl(this._self, this._then);

  final FilamentUpdate _self;
  final $Res Function(FilamentUpdate) _then;

/// Create a copy of FilamentUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? material = null,Object? manufacturerId = freezed,Object? colorName = null,Object? colors = null,Object? diameter = freezed,Object? printTempMin = freezed,Object? printTempMax = freezed,Object? bedTempMin = freezed,Object? bedTempMax = freezed,Object? density = freezed,Object? type = null,Object? wavelength = freezed,Object? exposureTime = freezed,Object? bottomExposureTime = freezed,Object? viscosity = freezed,Object? price = freezed,Object? netWeight = freezed,Object? spoolWeight = freezed,Object? articleNumber = freezed,Object? comment = null,Object? extraFields = null,Object? multiColorDirection = freezed,Object? finish = freezed,Object? pattern = freezed,Object? translucent = freezed,Object? glow = freezed,Object? externalId = freezed,}) {
  return _then(FilamentUpdate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,material: null == material ? _self.material : material // ignore: cast_nullable_to_non_nullable
as String,manufacturerId: freezed == manufacturerId ? _self.manufacturerId : manufacturerId // ignore: cast_nullable_to_non_nullable
as String?,colorName: null == colorName ? _self.colorName : colorName // ignore: cast_nullable_to_non_nullable
as String,colors: null == colors ? _self.colors : colors // ignore: cast_nullable_to_non_nullable
as List<String>,diameter: freezed == diameter ? _self.diameter : diameter // ignore: cast_nullable_to_non_nullable
as double?,printTempMin: freezed == printTempMin ? _self.printTempMin : printTempMin // ignore: cast_nullable_to_non_nullable
as int?,printTempMax: freezed == printTempMax ? _self.printTempMax : printTempMax // ignore: cast_nullable_to_non_nullable
as int?,bedTempMin: freezed == bedTempMin ? _self.bedTempMin : bedTempMin // ignore: cast_nullable_to_non_nullable
as int?,bedTempMax: freezed == bedTempMax ? _self.bedTempMax : bedTempMax // ignore: cast_nullable_to_non_nullable
as int?,density: freezed == density ? _self.density : density // ignore: cast_nullable_to_non_nullable
as double?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,wavelength: freezed == wavelength ? _self.wavelength : wavelength // ignore: cast_nullable_to_non_nullable
as int?,exposureTime: freezed == exposureTime ? _self.exposureTime : exposureTime // ignore: cast_nullable_to_non_nullable
as double?,bottomExposureTime: freezed == bottomExposureTime ? _self.bottomExposureTime : bottomExposureTime // ignore: cast_nullable_to_non_nullable
as double?,viscosity: freezed == viscosity ? _self.viscosity : viscosity // ignore: cast_nullable_to_non_nullable
as double?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double?,netWeight: freezed == netWeight ? _self.netWeight : netWeight // ignore: cast_nullable_to_non_nullable
as double?,spoolWeight: freezed == spoolWeight ? _self.spoolWeight : spoolWeight // ignore: cast_nullable_to_non_nullable
as double?,articleNumber: freezed == articleNumber ? _self.articleNumber : articleNumber // ignore: cast_nullable_to_non_nullable
as String?,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,extraFields: null == extraFields ? _self.extraFields : extraFields // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,multiColorDirection: freezed == multiColorDirection ? _self.multiColorDirection : multiColorDirection // ignore: cast_nullable_to_non_nullable
as MultiColorDirection?,finish: freezed == finish ? _self.finish : finish // ignore: cast_nullable_to_non_nullable
as Finish?,pattern: freezed == pattern ? _self.pattern : pattern // ignore: cast_nullable_to_non_nullable
as Pattern?,translucent: freezed == translucent ? _self.translucent : translucent // ignore: cast_nullable_to_non_nullable
as bool?,glow: freezed == glow ? _self.glow : glow // ignore: cast_nullable_to_non_nullable
as bool?,externalId: freezed == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FilamentUpdate].
extension FilamentUpdatePatterns on FilamentUpdate {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FilamentUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FilamentUpdate() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FilamentUpdate value)  $default,){
final _that = this;
switch (_that) {
case _FilamentUpdate():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FilamentUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _FilamentUpdate() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String material,  String? manufacturerId,  String colorName,  List<String> colors,  double? diameter,  int? printTempMin,  int? printTempMax,  int? bedTempMin,  int? bedTempMax, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? density,  String type,  int? wavelength,  double? exposureTime,  double? bottomExposureTime,  double? viscosity,  double? price,  double? netWeight,  double? spoolWeight,  String? articleNumber,  String comment,  Map<String, dynamic> extraFields, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  MultiColorDirection? multiColorDirection, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  Finish? finish, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  Pattern? pattern,  bool? translucent,  bool? glow,  String? externalId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FilamentUpdate() when $default != null:
return $default(_that.name,_that.material,_that.manufacturerId,_that.colorName,_that.colors,_that.diameter,_that.printTempMin,_that.printTempMax,_that.bedTempMin,_that.bedTempMax,_that.density,_that.type,_that.wavelength,_that.exposureTime,_that.bottomExposureTime,_that.viscosity,_that.price,_that.netWeight,_that.spoolWeight,_that.articleNumber,_that.comment,_that.extraFields,_that.multiColorDirection,_that.finish,_that.pattern,_that.translucent,_that.glow,_that.externalId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String material,  String? manufacturerId,  String colorName,  List<String> colors,  double? diameter,  int? printTempMin,  int? printTempMax,  int? bedTempMin,  int? bedTempMax, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? density,  String type,  int? wavelength,  double? exposureTime,  double? bottomExposureTime,  double? viscosity,  double? price,  double? netWeight,  double? spoolWeight,  String? articleNumber,  String comment,  Map<String, dynamic> extraFields, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  MultiColorDirection? multiColorDirection, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  Finish? finish, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  Pattern? pattern,  bool? translucent,  bool? glow,  String? externalId)  $default,) {final _that = this;
switch (_that) {
case _FilamentUpdate():
return $default(_that.name,_that.material,_that.manufacturerId,_that.colorName,_that.colors,_that.diameter,_that.printTempMin,_that.printTempMax,_that.bedTempMin,_that.bedTempMax,_that.density,_that.type,_that.wavelength,_that.exposureTime,_that.bottomExposureTime,_that.viscosity,_that.price,_that.netWeight,_that.spoolWeight,_that.articleNumber,_that.comment,_that.extraFields,_that.multiColorDirection,_that.finish,_that.pattern,_that.translucent,_that.glow,_that.externalId);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String material,  String? manufacturerId,  String colorName,  List<String> colors,  double? diameter,  int? printTempMin,  int? printTempMax,  int? bedTempMin,  int? bedTempMax, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? density,  String type,  int? wavelength,  double? exposureTime,  double? bottomExposureTime,  double? viscosity,  double? price,  double? netWeight,  double? spoolWeight,  String? articleNumber,  String comment,  Map<String, dynamic> extraFields, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  MultiColorDirection? multiColorDirection, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  Finish? finish, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  Pattern? pattern,  bool? translucent,  bool? glow,  String? externalId)?  $default,) {final _that = this;
switch (_that) {
case _FilamentUpdate() when $default != null:
return $default(_that.name,_that.material,_that.manufacturerId,_that.colorName,_that.colors,_that.diameter,_that.printTempMin,_that.printTempMax,_that.bedTempMin,_that.bedTempMax,_that.density,_that.type,_that.wavelength,_that.exposureTime,_that.bottomExposureTime,_that.viscosity,_that.price,_that.netWeight,_that.spoolWeight,_that.articleNumber,_that.comment,_that.extraFields,_that.multiColorDirection,_that.finish,_that.pattern,_that.translucent,_that.glow,_that.externalId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FilamentUpdate implements FilamentUpdate {
  const _FilamentUpdate({required this.name, required this.material, this.manufacturerId, this.colorName = '',  List<String> colors = const <String>[], this.diameter, this.printTempMin, this.printTempMax, this.bedTempMin, this.bedTempMax, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) this.density, this.type = 'filament', this.wavelength, this.exposureTime, this.bottomExposureTime, this.viscosity, this.price, this.netWeight, this.spoolWeight, this.articleNumber, this.comment = '',  Map<String, dynamic> extraFields = const <String, dynamic>{}, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) this.multiColorDirection, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) this.finish, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) this.pattern, this.translucent, this.glow, this.externalId}): _colors = colors,_extraFields = extraFields;
  factory _FilamentUpdate.fromJson(Map<String, dynamic> json) => _$FilamentUpdateFromJson(json);

@override final  String name;
@override final  String material;
@override final  String? manufacturerId;
@override@JsonKey() final  String colorName;
 final  List<String> _colors;
@override@JsonKey() List<String> get colors {
  if (_colors is EqualUnmodifiableListView) return _colors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_colors);
}

@override final  double? diameter;
@override final  int? printTempMin;
@override final  int? printTempMax;
@override final  int? bedTempMin;
@override final  int? bedTempMax;
@override@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) final  double? density;
@override@JsonKey() final  String type;
@override final  int? wavelength;
@override final  double? exposureTime;
@override final  double? bottomExposureTime;
@override final  double? viscosity;
@override final  double? price;
@override final  double? netWeight;
@override final  double? spoolWeight;
@override final  String? articleNumber;
@override@JsonKey() final  String comment;
 final  Map<String, dynamic> _extraFields;
@override@JsonKey() Map<String, dynamic> get extraFields {
  if (_extraFields is EqualUnmodifiableMapView) return _extraFields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_extraFields);
}

@override@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) final  MultiColorDirection? multiColorDirection;
@override@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) final  Finish? finish;
@override@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) final  Pattern? pattern;
@override final  bool? translucent;
@override final  bool? glow;
@override final  String? externalId;

/// Create a copy of FilamentUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FilamentUpdateCopyWith<_FilamentUpdate> get copyWith => __$FilamentUpdateCopyWithImpl<_FilamentUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FilamentUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FilamentUpdate&&(identical(other.name, name) || other.name == name)&&(identical(other.material, material) || other.material == material)&&(identical(other.manufacturerId, manufacturerId) || other.manufacturerId == manufacturerId)&&(identical(other.colorName, colorName) || other.colorName == colorName)&&const DeepCollectionEquality().equals(other.colors, _colors)&&(identical(other.diameter, diameter) || other.diameter == diameter)&&(identical(other.printTempMin, printTempMin) || other.printTempMin == printTempMin)&&(identical(other.printTempMax, printTempMax) || other.printTempMax == printTempMax)&&(identical(other.bedTempMin, bedTempMin) || other.bedTempMin == bedTempMin)&&(identical(other.bedTempMax, bedTempMax) || other.bedTempMax == bedTempMax)&&(identical(other.density, density) || other.density == density)&&(identical(other.type, type) || other.type == type)&&(identical(other.wavelength, wavelength) || other.wavelength == wavelength)&&(identical(other.exposureTime, exposureTime) || other.exposureTime == exposureTime)&&(identical(other.bottomExposureTime, bottomExposureTime) || other.bottomExposureTime == bottomExposureTime)&&(identical(other.viscosity, viscosity) || other.viscosity == viscosity)&&(identical(other.price, price) || other.price == price)&&(identical(other.netWeight, netWeight) || other.netWeight == netWeight)&&(identical(other.spoolWeight, spoolWeight) || other.spoolWeight == spoolWeight)&&(identical(other.articleNumber, articleNumber) || other.articleNumber == articleNumber)&&(identical(other.comment, comment) || other.comment == comment)&&const DeepCollectionEquality().equals(other.extraFields, _extraFields)&&(identical(other.multiColorDirection, multiColorDirection) || other.multiColorDirection == multiColorDirection)&&(identical(other.finish, finish) || other.finish == finish)&&(identical(other.pattern, pattern) || other.pattern == pattern)&&(identical(other.translucent, translucent) || other.translucent == translucent)&&(identical(other.glow, glow) || other.glow == glow)&&(identical(other.externalId, externalId) || other.externalId == externalId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,name,material,manufacturerId,colorName,const DeepCollectionEquality().hash(_colors),diameter,printTempMin,printTempMax,bedTempMin,bedTempMax,density,type,wavelength,exposureTime,bottomExposureTime,viscosity,price,netWeight,spoolWeight,articleNumber,comment,const DeepCollectionEquality().hash(_extraFields),multiColorDirection,finish,pattern,translucent,glow,externalId]);
}

@override
String toString() {
    return 'FilamentUpdate(name: $name, material: $material, manufacturerId: $manufacturerId, colorName: $colorName, colors: $colors, diameter: $diameter, printTempMin: $printTempMin, printTempMax: $printTempMax, bedTempMin: $bedTempMin, bedTempMax: $bedTempMax, density: $density, type: $type, wavelength: $wavelength, exposureTime: $exposureTime, bottomExposureTime: $bottomExposureTime, viscosity: $viscosity, price: $price, netWeight: $netWeight, spoolWeight: $spoolWeight, articleNumber: $articleNumber, comment: $comment, extraFields: $extraFields, multiColorDirection: $multiColorDirection, finish: $finish, pattern: $pattern, translucent: $translucent, glow: $glow, externalId: $externalId)';
}


}

/// @nodoc
abstract mixin class _$FilamentUpdateCopyWith<$Res> implements $FilamentUpdateCopyWith<$Res> {
  factory _$FilamentUpdateCopyWith(_FilamentUpdate value, $Res Function(_FilamentUpdate) _then) = __$FilamentUpdateCopyWithImpl;
@override @useResult
$Res call({
 String name, String material, String? manufacturerId, String colorName, List<String> colors, double? diameter, int? printTempMin, int? printTempMax, int? bedTempMin, int? bedTempMax,@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? density, String type, int? wavelength, double? exposureTime, double? bottomExposureTime, double? viscosity, double? price, double? netWeight, double? spoolWeight, String? articleNumber, String comment, Map<String, dynamic> extraFields,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) MultiColorDirection? multiColorDirection,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) Finish? finish,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) Pattern? pattern, bool? translucent, bool? glow, String? externalId
});




}
/// @nodoc
class __$FilamentUpdateCopyWithImpl<$Res>
    implements _$FilamentUpdateCopyWith<$Res> {
  __$FilamentUpdateCopyWithImpl(this._self, this._then);

  final _FilamentUpdate _self;
  final $Res Function(_FilamentUpdate) _then;

/// Create a copy of FilamentUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? material = null,Object? manufacturerId = freezed,Object? colorName = null,Object? colors = null,Object? diameter = freezed,Object? printTempMin = freezed,Object? printTempMax = freezed,Object? bedTempMin = freezed,Object? bedTempMax = freezed,Object? density = freezed,Object? type = null,Object? wavelength = freezed,Object? exposureTime = freezed,Object? bottomExposureTime = freezed,Object? viscosity = freezed,Object? price = freezed,Object? netWeight = freezed,Object? spoolWeight = freezed,Object? articleNumber = freezed,Object? comment = null,Object? extraFields = null,Object? multiColorDirection = freezed,Object? finish = freezed,Object? pattern = freezed,Object? translucent = freezed,Object? glow = freezed,Object? externalId = freezed,}) {
  return _then(_FilamentUpdate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,material: null == material ? _self.material : material // ignore: cast_nullable_to_non_nullable
as String,manufacturerId: freezed == manufacturerId ? _self.manufacturerId : manufacturerId // ignore: cast_nullable_to_non_nullable
as String?,colorName: null == colorName ? _self.colorName : colorName // ignore: cast_nullable_to_non_nullable
as String,colors: null == colors ? _self._colors : colors // ignore: cast_nullable_to_non_nullable
as List<String>,diameter: freezed == diameter ? _self.diameter : diameter // ignore: cast_nullable_to_non_nullable
as double?,printTempMin: freezed == printTempMin ? _self.printTempMin : printTempMin // ignore: cast_nullable_to_non_nullable
as int?,printTempMax: freezed == printTempMax ? _self.printTempMax : printTempMax // ignore: cast_nullable_to_non_nullable
as int?,bedTempMin: freezed == bedTempMin ? _self.bedTempMin : bedTempMin // ignore: cast_nullable_to_non_nullable
as int?,bedTempMax: freezed == bedTempMax ? _self.bedTempMax : bedTempMax // ignore: cast_nullable_to_non_nullable
as int?,density: freezed == density ? _self.density : density // ignore: cast_nullable_to_non_nullable
as double?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,wavelength: freezed == wavelength ? _self.wavelength : wavelength // ignore: cast_nullable_to_non_nullable
as int?,exposureTime: freezed == exposureTime ? _self.exposureTime : exposureTime // ignore: cast_nullable_to_non_nullable
as double?,bottomExposureTime: freezed == bottomExposureTime ? _self.bottomExposureTime : bottomExposureTime // ignore: cast_nullable_to_non_nullable
as double?,viscosity: freezed == viscosity ? _self.viscosity : viscosity // ignore: cast_nullable_to_non_nullable
as double?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double?,netWeight: freezed == netWeight ? _self.netWeight : netWeight // ignore: cast_nullable_to_non_nullable
as double?,spoolWeight: freezed == spoolWeight ? _self.spoolWeight : spoolWeight // ignore: cast_nullable_to_non_nullable
as double?,articleNumber: freezed == articleNumber ? _self.articleNumber : articleNumber // ignore: cast_nullable_to_non_nullable
as String?,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,extraFields: null == extraFields ? _self._extraFields : extraFields // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,multiColorDirection: freezed == multiColorDirection ? _self.multiColorDirection : multiColorDirection // ignore: cast_nullable_to_non_nullable
as MultiColorDirection?,finish: freezed == finish ? _self.finish : finish // ignore: cast_nullable_to_non_nullable
as Finish?,pattern: freezed == pattern ? _self.pattern : pattern // ignore: cast_nullable_to_non_nullable
as Pattern?,translucent: freezed == translucent ? _self.translucent : translucent // ignore: cast_nullable_to_non_nullable
as bool?,glow: freezed == glow ? _self.glow : glow // ignore: cast_nullable_to_non_nullable
as bool?,externalId: freezed == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$FilamentOut {

 String get id;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt; String get name; String get material; String? get manufacturerId; ManufacturerOut? get manufacturer; String get colorName; List<String> get colors; double? get diameter; int? get printTempMin; int? get printTempMax; int? get bedTempMin; int? get bedTempMax;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get density; String get type; int? get wavelength; double? get exposureTime; double? get bottomExposureTime; double? get viscosity; double? get price; double? get netWeight; double? get spoolWeight; String? get articleNumber; String get comment; Map<String, dynamic> get extraFields;@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) MultiColorDirection? get multiColorDirection;@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) Finish? get finish;@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) Pattern? get pattern; bool? get translucent; bool? get glow; String? get externalId;
/// Create a copy of FilamentOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FilamentOutCopyWith<FilamentOut> get copyWith => _$FilamentOutCopyWithImpl<FilamentOut>(this as FilamentOut, _$identity);

  /// Serializes this FilamentOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FilamentOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FilamentOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.material, _this.material) || other.material == _this.material)&&(identical(other.manufacturerId, _this.manufacturerId) || other.manufacturerId == _this.manufacturerId)&&(identical(other.manufacturer, _this.manufacturer) || other.manufacturer == _this.manufacturer)&&(identical(other.colorName, _this.colorName) || other.colorName == _this.colorName)&&const DeepCollectionEquality().equals(other.colors, _this.colors)&&(identical(other.diameter, _this.diameter) || other.diameter == _this.diameter)&&(identical(other.printTempMin, _this.printTempMin) || other.printTempMin == _this.printTempMin)&&(identical(other.printTempMax, _this.printTempMax) || other.printTempMax == _this.printTempMax)&&(identical(other.bedTempMin, _this.bedTempMin) || other.bedTempMin == _this.bedTempMin)&&(identical(other.bedTempMax, _this.bedTempMax) || other.bedTempMax == _this.bedTempMax)&&(identical(other.density, _this.density) || other.density == _this.density)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.wavelength, _this.wavelength) || other.wavelength == _this.wavelength)&&(identical(other.exposureTime, _this.exposureTime) || other.exposureTime == _this.exposureTime)&&(identical(other.bottomExposureTime, _this.bottomExposureTime) || other.bottomExposureTime == _this.bottomExposureTime)&&(identical(other.viscosity, _this.viscosity) || other.viscosity == _this.viscosity)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.netWeight, _this.netWeight) || other.netWeight == _this.netWeight)&&(identical(other.spoolWeight, _this.spoolWeight) || other.spoolWeight == _this.spoolWeight)&&(identical(other.articleNumber, _this.articleNumber) || other.articleNumber == _this.articleNumber)&&(identical(other.comment, _this.comment) || other.comment == _this.comment)&&const DeepCollectionEquality().equals(other.extraFields, _this.extraFields)&&(identical(other.multiColorDirection, _this.multiColorDirection) || other.multiColorDirection == _this.multiColorDirection)&&(identical(other.finish, _this.finish) || other.finish == _this.finish)&&(identical(other.pattern, _this.pattern) || other.pattern == _this.pattern)&&(identical(other.translucent, _this.translucent) || other.translucent == _this.translucent)&&(identical(other.glow, _this.glow) || other.glow == _this.glow)&&(identical(other.externalId, _this.externalId) || other.externalId == _this.externalId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FilamentOut;
  return Object.hashAll([runtimeType,_this.id,_this.createdAt,_this.updatedAt,_this.name,_this.material,_this.manufacturerId,_this.manufacturer,_this.colorName,const DeepCollectionEquality().hash(_this.colors),_this.diameter,_this.printTempMin,_this.printTempMax,_this.bedTempMin,_this.bedTempMax,_this.density,_this.type,_this.wavelength,_this.exposureTime,_this.bottomExposureTime,_this.viscosity,_this.price,_this.netWeight,_this.spoolWeight,_this.articleNumber,_this.comment,const DeepCollectionEquality().hash(_this.extraFields),_this.multiColorDirection,_this.finish,_this.pattern,_this.translucent,_this.glow,_this.externalId]);
}

@override
String toString() {
  final _this = this as FilamentOut;
  return 'FilamentOut(id: ${_this.id}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, name: ${_this.name}, material: ${_this.material}, manufacturerId: ${_this.manufacturerId}, manufacturer: ${_this.manufacturer}, colorName: ${_this.colorName}, colors: ${_this.colors}, diameter: ${_this.diameter}, printTempMin: ${_this.printTempMin}, printTempMax: ${_this.printTempMax}, bedTempMin: ${_this.bedTempMin}, bedTempMax: ${_this.bedTempMax}, density: ${_this.density}, type: ${_this.type}, wavelength: ${_this.wavelength}, exposureTime: ${_this.exposureTime}, bottomExposureTime: ${_this.bottomExposureTime}, viscosity: ${_this.viscosity}, price: ${_this.price}, netWeight: ${_this.netWeight}, spoolWeight: ${_this.spoolWeight}, articleNumber: ${_this.articleNumber}, comment: ${_this.comment}, extraFields: ${_this.extraFields}, multiColorDirection: ${_this.multiColorDirection}, finish: ${_this.finish}, pattern: ${_this.pattern}, translucent: ${_this.translucent}, glow: ${_this.glow}, externalId: ${_this.externalId})';
}


}

/// @nodoc
abstract mixin class $FilamentOutCopyWith<$Res>  {
  factory $FilamentOutCopyWith(FilamentOut value, $Res Function(FilamentOut) _then) = _$FilamentOutCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt, String name, String material, String? manufacturerId, ManufacturerOut? manufacturer, String colorName, List<String> colors, double? diameter, int? printTempMin, int? printTempMax, int? bedTempMin, int? bedTempMax,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double density, String type, int? wavelength, double? exposureTime, double? bottomExposureTime, double? viscosity, double? price, double? netWeight, double? spoolWeight, String? articleNumber, String comment, Map<String, dynamic> extraFields,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) MultiColorDirection? multiColorDirection,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) Finish? finish,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) Pattern? pattern, bool? translucent, bool? glow, String? externalId
});


$ManufacturerOutCopyWith<$Res>? get manufacturer;

}
/// @nodoc
class _$FilamentOutCopyWithImpl<$Res>
    implements $FilamentOutCopyWith<$Res> {
  _$FilamentOutCopyWithImpl(this._self, this._then);

  final FilamentOut _self;
  final $Res Function(FilamentOut) _then;

/// Create a copy of FilamentOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? name = null,Object? material = null,Object? manufacturerId = freezed,Object? manufacturer = freezed,Object? colorName = null,Object? colors = null,Object? diameter = freezed,Object? printTempMin = freezed,Object? printTempMax = freezed,Object? bedTempMin = freezed,Object? bedTempMax = freezed,Object? density = null,Object? type = null,Object? wavelength = freezed,Object? exposureTime = freezed,Object? bottomExposureTime = freezed,Object? viscosity = freezed,Object? price = freezed,Object? netWeight = freezed,Object? spoolWeight = freezed,Object? articleNumber = freezed,Object? comment = null,Object? extraFields = null,Object? multiColorDirection = freezed,Object? finish = freezed,Object? pattern = freezed,Object? translucent = freezed,Object? glow = freezed,Object? externalId = freezed,}) {
  return _then(FilamentOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,material: null == material ? _self.material : material // ignore: cast_nullable_to_non_nullable
as String,manufacturerId: freezed == manufacturerId ? _self.manufacturerId : manufacturerId // ignore: cast_nullable_to_non_nullable
as String?,manufacturer: freezed == manufacturer ? _self.manufacturer : manufacturer // ignore: cast_nullable_to_non_nullable
as ManufacturerOut?,colorName: null == colorName ? _self.colorName : colorName // ignore: cast_nullable_to_non_nullable
as String,colors: null == colors ? _self.colors : colors // ignore: cast_nullable_to_non_nullable
as List<String>,diameter: freezed == diameter ? _self.diameter : diameter // ignore: cast_nullable_to_non_nullable
as double?,printTempMin: freezed == printTempMin ? _self.printTempMin : printTempMin // ignore: cast_nullable_to_non_nullable
as int?,printTempMax: freezed == printTempMax ? _self.printTempMax : printTempMax // ignore: cast_nullable_to_non_nullable
as int?,bedTempMin: freezed == bedTempMin ? _self.bedTempMin : bedTempMin // ignore: cast_nullable_to_non_nullable
as int?,bedTempMax: freezed == bedTempMax ? _self.bedTempMax : bedTempMax // ignore: cast_nullable_to_non_nullable
as int?,density: null == density ? _self.density : density // ignore: cast_nullable_to_non_nullable
as double,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,wavelength: freezed == wavelength ? _self.wavelength : wavelength // ignore: cast_nullable_to_non_nullable
as int?,exposureTime: freezed == exposureTime ? _self.exposureTime : exposureTime // ignore: cast_nullable_to_non_nullable
as double?,bottomExposureTime: freezed == bottomExposureTime ? _self.bottomExposureTime : bottomExposureTime // ignore: cast_nullable_to_non_nullable
as double?,viscosity: freezed == viscosity ? _self.viscosity : viscosity // ignore: cast_nullable_to_non_nullable
as double?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double?,netWeight: freezed == netWeight ? _self.netWeight : netWeight // ignore: cast_nullable_to_non_nullable
as double?,spoolWeight: freezed == spoolWeight ? _self.spoolWeight : spoolWeight // ignore: cast_nullable_to_non_nullable
as double?,articleNumber: freezed == articleNumber ? _self.articleNumber : articleNumber // ignore: cast_nullable_to_non_nullable
as String?,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,extraFields: null == extraFields ? _self.extraFields : extraFields // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,multiColorDirection: freezed == multiColorDirection ? _self.multiColorDirection : multiColorDirection // ignore: cast_nullable_to_non_nullable
as MultiColorDirection?,finish: freezed == finish ? _self.finish : finish // ignore: cast_nullable_to_non_nullable
as Finish?,pattern: freezed == pattern ? _self.pattern : pattern // ignore: cast_nullable_to_non_nullable
as Pattern?,translucent: freezed == translucent ? _self.translucent : translucent // ignore: cast_nullable_to_non_nullable
as bool?,glow: freezed == glow ? _self.glow : glow // ignore: cast_nullable_to_non_nullable
as bool?,externalId: freezed == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of FilamentOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ManufacturerOutCopyWith<$Res>? get manufacturer {
    if (_self.manufacturer == null) {
    return null;
  }

  return $ManufacturerOutCopyWith<$Res>(_self.manufacturer!, (value) {
    return _then(_self.copyWith(manufacturer: value));
  });
}
}


/// Adds pattern-matching-related methods to [FilamentOut].
extension FilamentOutPatterns on FilamentOut {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FilamentOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FilamentOut() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FilamentOut value)  $default,){
final _that = this;
switch (_that) {
case _FilamentOut():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FilamentOut value)?  $default,){
final _that = this;
switch (_that) {
case _FilamentOut() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt,  String name,  String material,  String? manufacturerId,  ManufacturerOut? manufacturer,  String colorName,  List<String> colors,  double? diameter,  int? printTempMin,  int? printTempMax,  int? bedTempMin,  int? bedTempMax, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double density,  String type,  int? wavelength,  double? exposureTime,  double? bottomExposureTime,  double? viscosity,  double? price,  double? netWeight,  double? spoolWeight,  String? articleNumber,  String comment,  Map<String, dynamic> extraFields, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  MultiColorDirection? multiColorDirection, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  Finish? finish, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  Pattern? pattern,  bool? translucent,  bool? glow,  String? externalId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FilamentOut() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.name,_that.material,_that.manufacturerId,_that.manufacturer,_that.colorName,_that.colors,_that.diameter,_that.printTempMin,_that.printTempMax,_that.bedTempMin,_that.bedTempMax,_that.density,_that.type,_that.wavelength,_that.exposureTime,_that.bottomExposureTime,_that.viscosity,_that.price,_that.netWeight,_that.spoolWeight,_that.articleNumber,_that.comment,_that.extraFields,_that.multiColorDirection,_that.finish,_that.pattern,_that.translucent,_that.glow,_that.externalId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt,  String name,  String material,  String? manufacturerId,  ManufacturerOut? manufacturer,  String colorName,  List<String> colors,  double? diameter,  int? printTempMin,  int? printTempMax,  int? bedTempMin,  int? bedTempMax, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double density,  String type,  int? wavelength,  double? exposureTime,  double? bottomExposureTime,  double? viscosity,  double? price,  double? netWeight,  double? spoolWeight,  String? articleNumber,  String comment,  Map<String, dynamic> extraFields, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  MultiColorDirection? multiColorDirection, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  Finish? finish, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  Pattern? pattern,  bool? translucent,  bool? glow,  String? externalId)  $default,) {final _that = this;
switch (_that) {
case _FilamentOut():
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.name,_that.material,_that.manufacturerId,_that.manufacturer,_that.colorName,_that.colors,_that.diameter,_that.printTempMin,_that.printTempMax,_that.bedTempMin,_that.bedTempMax,_that.density,_that.type,_that.wavelength,_that.exposureTime,_that.bottomExposureTime,_that.viscosity,_that.price,_that.netWeight,_that.spoolWeight,_that.articleNumber,_that.comment,_that.extraFields,_that.multiColorDirection,_that.finish,_that.pattern,_that.translucent,_that.glow,_that.externalId);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt,  String name,  String material,  String? manufacturerId,  ManufacturerOut? manufacturer,  String colorName,  List<String> colors,  double? diameter,  int? printTempMin,  int? printTempMax,  int? bedTempMin,  int? bedTempMax, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double density,  String type,  int? wavelength,  double? exposureTime,  double? bottomExposureTime,  double? viscosity,  double? price,  double? netWeight,  double? spoolWeight,  String? articleNumber,  String comment,  Map<String, dynamic> extraFields, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  MultiColorDirection? multiColorDirection, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  Finish? finish, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  Pattern? pattern,  bool? translucent,  bool? glow,  String? externalId)?  $default,) {final _that = this;
switch (_that) {
case _FilamentOut() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.name,_that.material,_that.manufacturerId,_that.manufacturer,_that.colorName,_that.colors,_that.diameter,_that.printTempMin,_that.printTempMax,_that.bedTempMin,_that.bedTempMax,_that.density,_that.type,_that.wavelength,_that.exposureTime,_that.bottomExposureTime,_that.viscosity,_that.price,_that.netWeight,_that.spoolWeight,_that.articleNumber,_that.comment,_that.extraFields,_that.multiColorDirection,_that.finish,_that.pattern,_that.translucent,_that.glow,_that.externalId);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _FilamentOut implements FilamentOut {
  const _FilamentOut({required this.id, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt, required this.name, required this.material, this.manufacturerId, this.manufacturer, this.colorName = '',  List<String> colors = const <String>[], this.diameter, this.printTempMin, this.printTempMax, this.bedTempMin, this.bedTempMax, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.density = 1.24, this.type = 'filament', this.wavelength, this.exposureTime, this.bottomExposureTime, this.viscosity, this.price, this.netWeight, this.spoolWeight, this.articleNumber, this.comment = '',  Map<String, dynamic> extraFields = const <String, dynamic>{}, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) this.multiColorDirection, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) this.finish, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) this.pattern, this.translucent, this.glow, this.externalId}): _colors = colors,_extraFields = extraFields;
  factory _FilamentOut.fromJson(Map<String, dynamic> json) => _$FilamentOutFromJson(json);

@override final  String id;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;
@override final  String name;
@override final  String material;
@override final  String? manufacturerId;
@override final  ManufacturerOut? manufacturer;
@override@JsonKey() final  String colorName;
 final  List<String> _colors;
@override@JsonKey() List<String> get colors {
  if (_colors is EqualUnmodifiableListView) return _colors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_colors);
}

@override final  double? diameter;
@override final  int? printTempMin;
@override final  int? printTempMax;
@override final  int? bedTempMin;
@override final  int? bedTempMax;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double density;
@override@JsonKey() final  String type;
@override final  int? wavelength;
@override final  double? exposureTime;
@override final  double? bottomExposureTime;
@override final  double? viscosity;
@override final  double? price;
@override final  double? netWeight;
@override final  double? spoolWeight;
@override final  String? articleNumber;
@override@JsonKey() final  String comment;
 final  Map<String, dynamic> _extraFields;
@override@JsonKey() Map<String, dynamic> get extraFields {
  if (_extraFields is EqualUnmodifiableMapView) return _extraFields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_extraFields);
}

@override@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) final  MultiColorDirection? multiColorDirection;
@override@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) final  Finish? finish;
@override@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) final  Pattern? pattern;
@override final  bool? translucent;
@override final  bool? glow;
@override final  String? externalId;

/// Create a copy of FilamentOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FilamentOutCopyWith<_FilamentOut> get copyWith => __$FilamentOutCopyWithImpl<_FilamentOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FilamentOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FilamentOut&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.name, name) || other.name == name)&&(identical(other.material, material) || other.material == material)&&(identical(other.manufacturerId, manufacturerId) || other.manufacturerId == manufacturerId)&&(identical(other.manufacturer, manufacturer) || other.manufacturer == manufacturer)&&(identical(other.colorName, colorName) || other.colorName == colorName)&&const DeepCollectionEquality().equals(other.colors, _colors)&&(identical(other.diameter, diameter) || other.diameter == diameter)&&(identical(other.printTempMin, printTempMin) || other.printTempMin == printTempMin)&&(identical(other.printTempMax, printTempMax) || other.printTempMax == printTempMax)&&(identical(other.bedTempMin, bedTempMin) || other.bedTempMin == bedTempMin)&&(identical(other.bedTempMax, bedTempMax) || other.bedTempMax == bedTempMax)&&(identical(other.density, density) || other.density == density)&&(identical(other.type, type) || other.type == type)&&(identical(other.wavelength, wavelength) || other.wavelength == wavelength)&&(identical(other.exposureTime, exposureTime) || other.exposureTime == exposureTime)&&(identical(other.bottomExposureTime, bottomExposureTime) || other.bottomExposureTime == bottomExposureTime)&&(identical(other.viscosity, viscosity) || other.viscosity == viscosity)&&(identical(other.price, price) || other.price == price)&&(identical(other.netWeight, netWeight) || other.netWeight == netWeight)&&(identical(other.spoolWeight, spoolWeight) || other.spoolWeight == spoolWeight)&&(identical(other.articleNumber, articleNumber) || other.articleNumber == articleNumber)&&(identical(other.comment, comment) || other.comment == comment)&&const DeepCollectionEquality().equals(other.extraFields, _extraFields)&&(identical(other.multiColorDirection, multiColorDirection) || other.multiColorDirection == multiColorDirection)&&(identical(other.finish, finish) || other.finish == finish)&&(identical(other.pattern, pattern) || other.pattern == pattern)&&(identical(other.translucent, translucent) || other.translucent == translucent)&&(identical(other.glow, glow) || other.glow == glow)&&(identical(other.externalId, externalId) || other.externalId == externalId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,createdAt,updatedAt,name,material,manufacturerId,manufacturer,colorName,const DeepCollectionEquality().hash(_colors),diameter,printTempMin,printTempMax,bedTempMin,bedTempMax,density,type,wavelength,exposureTime,bottomExposureTime,viscosity,price,netWeight,spoolWeight,articleNumber,comment,const DeepCollectionEquality().hash(_extraFields),multiColorDirection,finish,pattern,translucent,glow,externalId]);
}

@override
String toString() {
    return 'FilamentOut(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, name: $name, material: $material, manufacturerId: $manufacturerId, manufacturer: $manufacturer, colorName: $colorName, colors: $colors, diameter: $diameter, printTempMin: $printTempMin, printTempMax: $printTempMax, bedTempMin: $bedTempMin, bedTempMax: $bedTempMax, density: $density, type: $type, wavelength: $wavelength, exposureTime: $exposureTime, bottomExposureTime: $bottomExposureTime, viscosity: $viscosity, price: $price, netWeight: $netWeight, spoolWeight: $spoolWeight, articleNumber: $articleNumber, comment: $comment, extraFields: $extraFields, multiColorDirection: $multiColorDirection, finish: $finish, pattern: $pattern, translucent: $translucent, glow: $glow, externalId: $externalId)';
}


}

/// @nodoc
abstract mixin class _$FilamentOutCopyWith<$Res> implements $FilamentOutCopyWith<$Res> {
  factory _$FilamentOutCopyWith(_FilamentOut value, $Res Function(_FilamentOut) _then) = __$FilamentOutCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt, String name, String material, String? manufacturerId, ManufacturerOut? manufacturer, String colorName, List<String> colors, double? diameter, int? printTempMin, int? printTempMax, int? bedTempMin, int? bedTempMax,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double density, String type, int? wavelength, double? exposureTime, double? bottomExposureTime, double? viscosity, double? price, double? netWeight, double? spoolWeight, String? articleNumber, String comment, Map<String, dynamic> extraFields,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) MultiColorDirection? multiColorDirection,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) Finish? finish,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) Pattern? pattern, bool? translucent, bool? glow, String? externalId
});


@override $ManufacturerOutCopyWith<$Res>? get manufacturer;

}
/// @nodoc
class __$FilamentOutCopyWithImpl<$Res>
    implements _$FilamentOutCopyWith<$Res> {
  __$FilamentOutCopyWithImpl(this._self, this._then);

  final _FilamentOut _self;
  final $Res Function(_FilamentOut) _then;

/// Create a copy of FilamentOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? name = null,Object? material = null,Object? manufacturerId = freezed,Object? manufacturer = freezed,Object? colorName = null,Object? colors = null,Object? diameter = freezed,Object? printTempMin = freezed,Object? printTempMax = freezed,Object? bedTempMin = freezed,Object? bedTempMax = freezed,Object? density = null,Object? type = null,Object? wavelength = freezed,Object? exposureTime = freezed,Object? bottomExposureTime = freezed,Object? viscosity = freezed,Object? price = freezed,Object? netWeight = freezed,Object? spoolWeight = freezed,Object? articleNumber = freezed,Object? comment = null,Object? extraFields = null,Object? multiColorDirection = freezed,Object? finish = freezed,Object? pattern = freezed,Object? translucent = freezed,Object? glow = freezed,Object? externalId = freezed,}) {
  return _then(_FilamentOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,material: null == material ? _self.material : material // ignore: cast_nullable_to_non_nullable
as String,manufacturerId: freezed == manufacturerId ? _self.manufacturerId : manufacturerId // ignore: cast_nullable_to_non_nullable
as String?,manufacturer: freezed == manufacturer ? _self.manufacturer : manufacturer // ignore: cast_nullable_to_non_nullable
as ManufacturerOut?,colorName: null == colorName ? _self.colorName : colorName // ignore: cast_nullable_to_non_nullable
as String,colors: null == colors ? _self._colors : colors // ignore: cast_nullable_to_non_nullable
as List<String>,diameter: freezed == diameter ? _self.diameter : diameter // ignore: cast_nullable_to_non_nullable
as double?,printTempMin: freezed == printTempMin ? _self.printTempMin : printTempMin // ignore: cast_nullable_to_non_nullable
as int?,printTempMax: freezed == printTempMax ? _self.printTempMax : printTempMax // ignore: cast_nullable_to_non_nullable
as int?,bedTempMin: freezed == bedTempMin ? _self.bedTempMin : bedTempMin // ignore: cast_nullable_to_non_nullable
as int?,bedTempMax: freezed == bedTempMax ? _self.bedTempMax : bedTempMax // ignore: cast_nullable_to_non_nullable
as int?,density: null == density ? _self.density : density // ignore: cast_nullable_to_non_nullable
as double,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,wavelength: freezed == wavelength ? _self.wavelength : wavelength // ignore: cast_nullable_to_non_nullable
as int?,exposureTime: freezed == exposureTime ? _self.exposureTime : exposureTime // ignore: cast_nullable_to_non_nullable
as double?,bottomExposureTime: freezed == bottomExposureTime ? _self.bottomExposureTime : bottomExposureTime // ignore: cast_nullable_to_non_nullable
as double?,viscosity: freezed == viscosity ? _self.viscosity : viscosity // ignore: cast_nullable_to_non_nullable
as double?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double?,netWeight: freezed == netWeight ? _self.netWeight : netWeight // ignore: cast_nullable_to_non_nullable
as double?,spoolWeight: freezed == spoolWeight ? _self.spoolWeight : spoolWeight // ignore: cast_nullable_to_non_nullable
as double?,articleNumber: freezed == articleNumber ? _self.articleNumber : articleNumber // ignore: cast_nullable_to_non_nullable
as String?,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,extraFields: null == extraFields ? _self._extraFields : extraFields // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,multiColorDirection: freezed == multiColorDirection ? _self.multiColorDirection : multiColorDirection // ignore: cast_nullable_to_non_nullable
as MultiColorDirection?,finish: freezed == finish ? _self.finish : finish // ignore: cast_nullable_to_non_nullable
as Finish?,pattern: freezed == pattern ? _self.pattern : pattern // ignore: cast_nullable_to_non_nullable
as Pattern?,translucent: freezed == translucent ? _self.translucent : translucent // ignore: cast_nullable_to_non_nullable
as bool?,glow: freezed == glow ? _self.glow : glow // ignore: cast_nullable_to_non_nullable
as bool?,externalId: freezed == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of FilamentOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ManufacturerOutCopyWith<$Res>? get manufacturer {
    if (_self.manufacturer == null) {
    return null;
  }

  return $ManufacturerOutCopyWith<$Res>(_self.manufacturer!, (value) {
    return _then(_self.copyWith(manufacturer: value));
  });
}
}


/// @nodoc
mixin _$ManufacturerCreate {

 String get name; String get comment; double? get emptySpoolWeight; Map<String, dynamic> get extraFields; String? get externalId;
/// Create a copy of ManufacturerCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManufacturerCreateCopyWith<ManufacturerCreate> get copyWith => _$ManufacturerCreateCopyWithImpl<ManufacturerCreate>(this as ManufacturerCreate, _$identity);

  /// Serializes this ManufacturerCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ManufacturerCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ManufacturerCreate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.comment, _this.comment) || other.comment == _this.comment)&&(identical(other.emptySpoolWeight, _this.emptySpoolWeight) || other.emptySpoolWeight == _this.emptySpoolWeight)&&const DeepCollectionEquality().equals(other.extraFields, _this.extraFields)&&(identical(other.externalId, _this.externalId) || other.externalId == _this.externalId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ManufacturerCreate;
  return Object.hash(runtimeType,_this.name,_this.comment,_this.emptySpoolWeight,const DeepCollectionEquality().hash(_this.extraFields),_this.externalId);
}

@override
String toString() {
  final _this = this as ManufacturerCreate;
  return 'ManufacturerCreate(name: ${_this.name}, comment: ${_this.comment}, emptySpoolWeight: ${_this.emptySpoolWeight}, extraFields: ${_this.extraFields}, externalId: ${_this.externalId})';
}


}

/// @nodoc
abstract mixin class $ManufacturerCreateCopyWith<$Res>  {
  factory $ManufacturerCreateCopyWith(ManufacturerCreate value, $Res Function(ManufacturerCreate) _then) = _$ManufacturerCreateCopyWithImpl;
@useResult
$Res call({
 String name, String comment, double? emptySpoolWeight, Map<String, dynamic> extraFields, String? externalId
});




}
/// @nodoc
class _$ManufacturerCreateCopyWithImpl<$Res>
    implements $ManufacturerCreateCopyWith<$Res> {
  _$ManufacturerCreateCopyWithImpl(this._self, this._then);

  final ManufacturerCreate _self;
  final $Res Function(ManufacturerCreate) _then;

/// Create a copy of ManufacturerCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? comment = null,Object? emptySpoolWeight = freezed,Object? extraFields = null,Object? externalId = freezed,}) {
  return _then(ManufacturerCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,emptySpoolWeight: freezed == emptySpoolWeight ? _self.emptySpoolWeight : emptySpoolWeight // ignore: cast_nullable_to_non_nullable
as double?,extraFields: null == extraFields ? _self.extraFields : extraFields // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,externalId: freezed == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ManufacturerCreate].
extension ManufacturerCreatePatterns on ManufacturerCreate {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ManufacturerCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ManufacturerCreate() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ManufacturerCreate value)  $default,){
final _that = this;
switch (_that) {
case _ManufacturerCreate():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ManufacturerCreate value)?  $default,){
final _that = this;
switch (_that) {
case _ManufacturerCreate() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String comment,  double? emptySpoolWeight,  Map<String, dynamic> extraFields,  String? externalId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ManufacturerCreate() when $default != null:
return $default(_that.name,_that.comment,_that.emptySpoolWeight,_that.extraFields,_that.externalId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String comment,  double? emptySpoolWeight,  Map<String, dynamic> extraFields,  String? externalId)  $default,) {final _that = this;
switch (_that) {
case _ManufacturerCreate():
return $default(_that.name,_that.comment,_that.emptySpoolWeight,_that.extraFields,_that.externalId);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String comment,  double? emptySpoolWeight,  Map<String, dynamic> extraFields,  String? externalId)?  $default,) {final _that = this;
switch (_that) {
case _ManufacturerCreate() when $default != null:
return $default(_that.name,_that.comment,_that.emptySpoolWeight,_that.extraFields,_that.externalId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ManufacturerCreate implements ManufacturerCreate {
  const _ManufacturerCreate({required this.name, this.comment = '', this.emptySpoolWeight,  Map<String, dynamic> extraFields = const <String, dynamic>{}, this.externalId}): _extraFields = extraFields;
  factory _ManufacturerCreate.fromJson(Map<String, dynamic> json) => _$ManufacturerCreateFromJson(json);

@override final  String name;
@override@JsonKey() final  String comment;
@override final  double? emptySpoolWeight;
 final  Map<String, dynamic> _extraFields;
@override@JsonKey() Map<String, dynamic> get extraFields {
  if (_extraFields is EqualUnmodifiableMapView) return _extraFields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_extraFields);
}

@override final  String? externalId;

/// Create a copy of ManufacturerCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ManufacturerCreateCopyWith<_ManufacturerCreate> get copyWith => __$ManufacturerCreateCopyWithImpl<_ManufacturerCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ManufacturerCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ManufacturerCreate&&(identical(other.name, name) || other.name == name)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.emptySpoolWeight, emptySpoolWeight) || other.emptySpoolWeight == emptySpoolWeight)&&const DeepCollectionEquality().equals(other.extraFields, _extraFields)&&(identical(other.externalId, externalId) || other.externalId == externalId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,comment,emptySpoolWeight,const DeepCollectionEquality().hash(_extraFields),externalId);
}

@override
String toString() {
    return 'ManufacturerCreate(name: $name, comment: $comment, emptySpoolWeight: $emptySpoolWeight, extraFields: $extraFields, externalId: $externalId)';
}


}

/// @nodoc
abstract mixin class _$ManufacturerCreateCopyWith<$Res> implements $ManufacturerCreateCopyWith<$Res> {
  factory _$ManufacturerCreateCopyWith(_ManufacturerCreate value, $Res Function(_ManufacturerCreate) _then) = __$ManufacturerCreateCopyWithImpl;
@override @useResult
$Res call({
 String name, String comment, double? emptySpoolWeight, Map<String, dynamic> extraFields, String? externalId
});




}
/// @nodoc
class __$ManufacturerCreateCopyWithImpl<$Res>
    implements _$ManufacturerCreateCopyWith<$Res> {
  __$ManufacturerCreateCopyWithImpl(this._self, this._then);

  final _ManufacturerCreate _self;
  final $Res Function(_ManufacturerCreate) _then;

/// Create a copy of ManufacturerCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? comment = null,Object? emptySpoolWeight = freezed,Object? extraFields = null,Object? externalId = freezed,}) {
  return _then(_ManufacturerCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,emptySpoolWeight: freezed == emptySpoolWeight ? _self.emptySpoolWeight : emptySpoolWeight // ignore: cast_nullable_to_non_nullable
as double?,extraFields: null == extraFields ? _self._extraFields : extraFields // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,externalId: freezed == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ManufacturerUpdate {

 String get name; String get comment;/// Triple-state semantics — see [spoolUpdateToJson] for the rules.
/// `emptySpoolWeight: null` + `clearEmptySpoolWeight: false` → omit.
/// `emptySpoolWeight: <value>` → emit value.
/// `clearEmptySpoolWeight: true` → emit null (clear on the wire).
 double? get emptySpoolWeight; bool get clearEmptySpoolWeight; Map<String, dynamic>? get extraFields; bool get clearExtraFields; String? get externalId;
/// Create a copy of ManufacturerUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManufacturerUpdateCopyWith<ManufacturerUpdate> get copyWith => _$ManufacturerUpdateCopyWithImpl<ManufacturerUpdate>(this as ManufacturerUpdate, _$identity);

  /// Serializes this ManufacturerUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ManufacturerUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ManufacturerUpdate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.comment, _this.comment) || other.comment == _this.comment)&&(identical(other.emptySpoolWeight, _this.emptySpoolWeight) || other.emptySpoolWeight == _this.emptySpoolWeight)&&(identical(other.clearEmptySpoolWeight, _this.clearEmptySpoolWeight) || other.clearEmptySpoolWeight == _this.clearEmptySpoolWeight)&&const DeepCollectionEquality().equals(other.extraFields, _this.extraFields)&&(identical(other.clearExtraFields, _this.clearExtraFields) || other.clearExtraFields == _this.clearExtraFields)&&(identical(other.externalId, _this.externalId) || other.externalId == _this.externalId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ManufacturerUpdate;
  return Object.hash(runtimeType,_this.name,_this.comment,_this.emptySpoolWeight,_this.clearEmptySpoolWeight,const DeepCollectionEquality().hash(_this.extraFields),_this.clearExtraFields,_this.externalId);
}

@override
String toString() {
  final _this = this as ManufacturerUpdate;
  return 'ManufacturerUpdate(name: ${_this.name}, comment: ${_this.comment}, emptySpoolWeight: ${_this.emptySpoolWeight}, clearEmptySpoolWeight: ${_this.clearEmptySpoolWeight}, extraFields: ${_this.extraFields}, clearExtraFields: ${_this.clearExtraFields}, externalId: ${_this.externalId})';
}


}

/// @nodoc
abstract mixin class $ManufacturerUpdateCopyWith<$Res>  {
  factory $ManufacturerUpdateCopyWith(ManufacturerUpdate value, $Res Function(ManufacturerUpdate) _then) = _$ManufacturerUpdateCopyWithImpl;
@useResult
$Res call({
 String name, String comment, double? emptySpoolWeight, bool clearEmptySpoolWeight, Map<String, dynamic>? extraFields, bool clearExtraFields, String? externalId
});




}
/// @nodoc
class _$ManufacturerUpdateCopyWithImpl<$Res>
    implements $ManufacturerUpdateCopyWith<$Res> {
  _$ManufacturerUpdateCopyWithImpl(this._self, this._then);

  final ManufacturerUpdate _self;
  final $Res Function(ManufacturerUpdate) _then;

/// Create a copy of ManufacturerUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? comment = null,Object? emptySpoolWeight = freezed,Object? clearEmptySpoolWeight = null,Object? extraFields = freezed,Object? clearExtraFields = null,Object? externalId = freezed,}) {
  return _then(ManufacturerUpdate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,emptySpoolWeight: freezed == emptySpoolWeight ? _self.emptySpoolWeight : emptySpoolWeight // ignore: cast_nullable_to_non_nullable
as double?,clearEmptySpoolWeight: null == clearEmptySpoolWeight ? _self.clearEmptySpoolWeight : clearEmptySpoolWeight // ignore: cast_nullable_to_non_nullable
as bool,extraFields: freezed == extraFields ? _self.extraFields : extraFields // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,clearExtraFields: null == clearExtraFields ? _self.clearExtraFields : clearExtraFields // ignore: cast_nullable_to_non_nullable
as bool,externalId: freezed == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ManufacturerUpdate].
extension ManufacturerUpdatePatterns on ManufacturerUpdate {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ManufacturerUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ManufacturerUpdate() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ManufacturerUpdate value)  $default,){
final _that = this;
switch (_that) {
case _ManufacturerUpdate():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ManufacturerUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _ManufacturerUpdate() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String comment,  double? emptySpoolWeight,  bool clearEmptySpoolWeight,  Map<String, dynamic>? extraFields,  bool clearExtraFields,  String? externalId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ManufacturerUpdate() when $default != null:
return $default(_that.name,_that.comment,_that.emptySpoolWeight,_that.clearEmptySpoolWeight,_that.extraFields,_that.clearExtraFields,_that.externalId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String comment,  double? emptySpoolWeight,  bool clearEmptySpoolWeight,  Map<String, dynamic>? extraFields,  bool clearExtraFields,  String? externalId)  $default,) {final _that = this;
switch (_that) {
case _ManufacturerUpdate():
return $default(_that.name,_that.comment,_that.emptySpoolWeight,_that.clearEmptySpoolWeight,_that.extraFields,_that.clearExtraFields,_that.externalId);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String comment,  double? emptySpoolWeight,  bool clearEmptySpoolWeight,  Map<String, dynamic>? extraFields,  bool clearExtraFields,  String? externalId)?  $default,) {final _that = this;
switch (_that) {
case _ManufacturerUpdate() when $default != null:
return $default(_that.name,_that.comment,_that.emptySpoolWeight,_that.clearEmptySpoolWeight,_that.extraFields,_that.clearExtraFields,_that.externalId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ManufacturerUpdate extends ManufacturerUpdate {
  const _ManufacturerUpdate({required this.name, this.comment = '', this.emptySpoolWeight, this.clearEmptySpoolWeight = false,  Map<String, dynamic>? extraFields, this.clearExtraFields = false, this.externalId}): _extraFields = extraFields,super._();
  factory _ManufacturerUpdate.fromJson(Map<String, dynamic> json) => _$ManufacturerUpdateFromJson(json);

@override final  String name;
@override@JsonKey() final  String comment;
/// Triple-state semantics — see [spoolUpdateToJson] for the rules.
/// `emptySpoolWeight: null` + `clearEmptySpoolWeight: false` → omit.
/// `emptySpoolWeight: <value>` → emit value.
/// `clearEmptySpoolWeight: true` → emit null (clear on the wire).
@override final  double? emptySpoolWeight;
@override@JsonKey() final  bool clearEmptySpoolWeight;
 final  Map<String, dynamic>? _extraFields;
@override Map<String, dynamic>? get extraFields {
  final value = _extraFields;
  if (value == null) return null;
  if (_extraFields is EqualUnmodifiableMapView) return _extraFields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override@JsonKey() final  bool clearExtraFields;
@override final  String? externalId;

/// Create a copy of ManufacturerUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ManufacturerUpdateCopyWith<_ManufacturerUpdate> get copyWith => __$ManufacturerUpdateCopyWithImpl<_ManufacturerUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ManufacturerUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ManufacturerUpdate&&(identical(other.name, name) || other.name == name)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.emptySpoolWeight, emptySpoolWeight) || other.emptySpoolWeight == emptySpoolWeight)&&(identical(other.clearEmptySpoolWeight, clearEmptySpoolWeight) || other.clearEmptySpoolWeight == clearEmptySpoolWeight)&&const DeepCollectionEquality().equals(other.extraFields, _extraFields)&&(identical(other.clearExtraFields, clearExtraFields) || other.clearExtraFields == clearExtraFields)&&(identical(other.externalId, externalId) || other.externalId == externalId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,comment,emptySpoolWeight,clearEmptySpoolWeight,const DeepCollectionEquality().hash(_extraFields),clearExtraFields,externalId);
}

@override
String toString() {
    return 'ManufacturerUpdate(name: $name, comment: $comment, emptySpoolWeight: $emptySpoolWeight, clearEmptySpoolWeight: $clearEmptySpoolWeight, extraFields: $extraFields, clearExtraFields: $clearExtraFields, externalId: $externalId)';
}


}

/// @nodoc
abstract mixin class _$ManufacturerUpdateCopyWith<$Res> implements $ManufacturerUpdateCopyWith<$Res> {
  factory _$ManufacturerUpdateCopyWith(_ManufacturerUpdate value, $Res Function(_ManufacturerUpdate) _then) = __$ManufacturerUpdateCopyWithImpl;
@override @useResult
$Res call({
 String name, String comment, double? emptySpoolWeight, bool clearEmptySpoolWeight, Map<String, dynamic>? extraFields, bool clearExtraFields, String? externalId
});




}
/// @nodoc
class __$ManufacturerUpdateCopyWithImpl<$Res>
    implements _$ManufacturerUpdateCopyWith<$Res> {
  __$ManufacturerUpdateCopyWithImpl(this._self, this._then);

  final _ManufacturerUpdate _self;
  final $Res Function(_ManufacturerUpdate) _then;

/// Create a copy of ManufacturerUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? comment = null,Object? emptySpoolWeight = freezed,Object? clearEmptySpoolWeight = null,Object? extraFields = freezed,Object? clearExtraFields = null,Object? externalId = freezed,}) {
  return _then(_ManufacturerUpdate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,emptySpoolWeight: freezed == emptySpoolWeight ? _self.emptySpoolWeight : emptySpoolWeight // ignore: cast_nullable_to_non_nullable
as double?,clearEmptySpoolWeight: null == clearEmptySpoolWeight ? _self.clearEmptySpoolWeight : clearEmptySpoolWeight // ignore: cast_nullable_to_non_nullable
as bool,extraFields: freezed == extraFields ? _self._extraFields : extraFields // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,clearExtraFields: null == clearExtraFields ? _self.clearExtraFields : clearExtraFields // ignore: cast_nullable_to_non_nullable
as bool,externalId: freezed == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ManufacturerOut {

 String get id;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt; String get name; String get comment; double? get emptySpoolWeight; Map<String, dynamic> get extraFields; String? get externalId;
/// Create a copy of ManufacturerOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManufacturerOutCopyWith<ManufacturerOut> get copyWith => _$ManufacturerOutCopyWithImpl<ManufacturerOut>(this as ManufacturerOut, _$identity);

  /// Serializes this ManufacturerOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ManufacturerOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ManufacturerOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.comment, _this.comment) || other.comment == _this.comment)&&(identical(other.emptySpoolWeight, _this.emptySpoolWeight) || other.emptySpoolWeight == _this.emptySpoolWeight)&&const DeepCollectionEquality().equals(other.extraFields, _this.extraFields)&&(identical(other.externalId, _this.externalId) || other.externalId == _this.externalId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ManufacturerOut;
  return Object.hash(runtimeType,_this.id,_this.createdAt,_this.updatedAt,_this.name,_this.comment,_this.emptySpoolWeight,const DeepCollectionEquality().hash(_this.extraFields),_this.externalId);
}

@override
String toString() {
  final _this = this as ManufacturerOut;
  return 'ManufacturerOut(id: ${_this.id}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, name: ${_this.name}, comment: ${_this.comment}, emptySpoolWeight: ${_this.emptySpoolWeight}, extraFields: ${_this.extraFields}, externalId: ${_this.externalId})';
}


}

/// @nodoc
abstract mixin class $ManufacturerOutCopyWith<$Res>  {
  factory $ManufacturerOutCopyWith(ManufacturerOut value, $Res Function(ManufacturerOut) _then) = _$ManufacturerOutCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt, String name, String comment, double? emptySpoolWeight, Map<String, dynamic> extraFields, String? externalId
});




}
/// @nodoc
class _$ManufacturerOutCopyWithImpl<$Res>
    implements $ManufacturerOutCopyWith<$Res> {
  _$ManufacturerOutCopyWithImpl(this._self, this._then);

  final ManufacturerOut _self;
  final $Res Function(ManufacturerOut) _then;

/// Create a copy of ManufacturerOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? name = null,Object? comment = null,Object? emptySpoolWeight = freezed,Object? extraFields = null,Object? externalId = freezed,}) {
  return _then(ManufacturerOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,emptySpoolWeight: freezed == emptySpoolWeight ? _self.emptySpoolWeight : emptySpoolWeight // ignore: cast_nullable_to_non_nullable
as double?,extraFields: null == extraFields ? _self.extraFields : extraFields // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,externalId: freezed == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ManufacturerOut].
extension ManufacturerOutPatterns on ManufacturerOut {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ManufacturerOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ManufacturerOut() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ManufacturerOut value)  $default,){
final _that = this;
switch (_that) {
case _ManufacturerOut():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ManufacturerOut value)?  $default,){
final _that = this;
switch (_that) {
case _ManufacturerOut() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt,  String name,  String comment,  double? emptySpoolWeight,  Map<String, dynamic> extraFields,  String? externalId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ManufacturerOut() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.name,_that.comment,_that.emptySpoolWeight,_that.extraFields,_that.externalId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt,  String name,  String comment,  double? emptySpoolWeight,  Map<String, dynamic> extraFields,  String? externalId)  $default,) {final _that = this;
switch (_that) {
case _ManufacturerOut():
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.name,_that.comment,_that.emptySpoolWeight,_that.extraFields,_that.externalId);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt,  String name,  String comment,  double? emptySpoolWeight,  Map<String, dynamic> extraFields,  String? externalId)?  $default,) {final _that = this;
switch (_that) {
case _ManufacturerOut() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.name,_that.comment,_that.emptySpoolWeight,_that.extraFields,_that.externalId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ManufacturerOut implements ManufacturerOut {
  const _ManufacturerOut({required this.id, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt, required this.name, this.comment = '', this.emptySpoolWeight,  Map<String, dynamic> extraFields = const <String, dynamic>{}, this.externalId}): _extraFields = extraFields;
  factory _ManufacturerOut.fromJson(Map<String, dynamic> json) => _$ManufacturerOutFromJson(json);

@override final  String id;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;
@override final  String name;
@override@JsonKey() final  String comment;
@override final  double? emptySpoolWeight;
 final  Map<String, dynamic> _extraFields;
@override@JsonKey() Map<String, dynamic> get extraFields {
  if (_extraFields is EqualUnmodifiableMapView) return _extraFields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_extraFields);
}

@override final  String? externalId;

/// Create a copy of ManufacturerOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ManufacturerOutCopyWith<_ManufacturerOut> get copyWith => __$ManufacturerOutCopyWithImpl<_ManufacturerOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ManufacturerOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ManufacturerOut&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.name, name) || other.name == name)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.emptySpoolWeight, emptySpoolWeight) || other.emptySpoolWeight == emptySpoolWeight)&&const DeepCollectionEquality().equals(other.extraFields, _extraFields)&&(identical(other.externalId, externalId) || other.externalId == externalId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,createdAt,updatedAt,name,comment,emptySpoolWeight,const DeepCollectionEquality().hash(_extraFields),externalId);
}

@override
String toString() {
    return 'ManufacturerOut(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, name: $name, comment: $comment, emptySpoolWeight: $emptySpoolWeight, extraFields: $extraFields, externalId: $externalId)';
}


}

/// @nodoc
abstract mixin class _$ManufacturerOutCopyWith<$Res> implements $ManufacturerOutCopyWith<$Res> {
  factory _$ManufacturerOutCopyWith(_ManufacturerOut value, $Res Function(_ManufacturerOut) _then) = __$ManufacturerOutCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt, String name, String comment, double? emptySpoolWeight, Map<String, dynamic> extraFields, String? externalId
});




}
/// @nodoc
class __$ManufacturerOutCopyWithImpl<$Res>
    implements _$ManufacturerOutCopyWith<$Res> {
  __$ManufacturerOutCopyWithImpl(this._self, this._then);

  final _ManufacturerOut _self;
  final $Res Function(_ManufacturerOut) _then;

/// Create a copy of ManufacturerOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? name = null,Object? comment = null,Object? emptySpoolWeight = freezed,Object? extraFields = null,Object? externalId = freezed,}) {
  return _then(_ManufacturerOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,emptySpoolWeight: freezed == emptySpoolWeight ? _self.emptySpoolWeight : emptySpoolWeight // ignore: cast_nullable_to_non_nullable
as double?,extraFields: null == extraFields ? _self._extraFields : extraFields // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,externalId: freezed == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SpoolCreate {

@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get weightTotal;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get weightUsed;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get price;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? get purchaseDate; String? get lotNumber; String get notes; String get visibility; String get materialId; String? get locationId;@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? get volumeTotal;@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? get emptySpoolWeight; Map<String, dynamic> get extraFields;
/// Create a copy of SpoolCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpoolCreateCopyWith<SpoolCreate> get copyWith => _$SpoolCreateCopyWithImpl<SpoolCreate>(this as SpoolCreate, _$identity);

  /// Serializes this SpoolCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SpoolCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpoolCreate&&(identical(other.weightTotal, _this.weightTotal) || other.weightTotal == _this.weightTotal)&&(identical(other.weightUsed, _this.weightUsed) || other.weightUsed == _this.weightUsed)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.purchaseDate, _this.purchaseDate) || other.purchaseDate == _this.purchaseDate)&&(identical(other.lotNumber, _this.lotNumber) || other.lotNumber == _this.lotNumber)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.visibility, _this.visibility) || other.visibility == _this.visibility)&&(identical(other.materialId, _this.materialId) || other.materialId == _this.materialId)&&(identical(other.locationId, _this.locationId) || other.locationId == _this.locationId)&&(identical(other.volumeTotal, _this.volumeTotal) || other.volumeTotal == _this.volumeTotal)&&(identical(other.emptySpoolWeight, _this.emptySpoolWeight) || other.emptySpoolWeight == _this.emptySpoolWeight)&&const DeepCollectionEquality().equals(other.extraFields, _this.extraFields));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SpoolCreate;
  return Object.hash(runtimeType,_this.weightTotal,_this.weightUsed,_this.price,_this.purchaseDate,_this.lotNumber,_this.notes,_this.visibility,_this.materialId,_this.locationId,_this.volumeTotal,_this.emptySpoolWeight,const DeepCollectionEquality().hash(_this.extraFields));
}

@override
String toString() {
  final _this = this as SpoolCreate;
  return 'SpoolCreate(weightTotal: ${_this.weightTotal}, weightUsed: ${_this.weightUsed}, price: ${_this.price}, purchaseDate: ${_this.purchaseDate}, lotNumber: ${_this.lotNumber}, notes: ${_this.notes}, visibility: ${_this.visibility}, materialId: ${_this.materialId}, locationId: ${_this.locationId}, volumeTotal: ${_this.volumeTotal}, emptySpoolWeight: ${_this.emptySpoolWeight}, extraFields: ${_this.extraFields})';
}


}

/// @nodoc
abstract mixin class $SpoolCreateCopyWith<$Res>  {
  factory $SpoolCreateCopyWith(SpoolCreate value, $Res Function(SpoolCreate) _then) = _$SpoolCreateCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double weightTotal,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double weightUsed,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double price,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? purchaseDate, String? lotNumber, String notes, String visibility, String materialId, String? locationId,@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? volumeTotal,@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? emptySpoolWeight, Map<String, dynamic> extraFields
});




}
/// @nodoc
class _$SpoolCreateCopyWithImpl<$Res>
    implements $SpoolCreateCopyWith<$Res> {
  _$SpoolCreateCopyWithImpl(this._self, this._then);

  final SpoolCreate _self;
  final $Res Function(SpoolCreate) _then;

/// Create a copy of SpoolCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? weightTotal = null,Object? weightUsed = null,Object? price = null,Object? purchaseDate = freezed,Object? lotNumber = freezed,Object? notes = null,Object? visibility = null,Object? materialId = null,Object? locationId = freezed,Object? volumeTotal = freezed,Object? emptySpoolWeight = freezed,Object? extraFields = null,}) {
  return _then(SpoolCreate(
weightTotal: null == weightTotal ? _self.weightTotal : weightTotal // ignore: cast_nullable_to_non_nullable
as double,weightUsed: null == weightUsed ? _self.weightUsed : weightUsed // ignore: cast_nullable_to_non_nullable
as double,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,purchaseDate: freezed == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,lotNumber: freezed == lotNumber ? _self.lotNumber : lotNumber // ignore: cast_nullable_to_non_nullable
as String?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String,materialId: null == materialId ? _self.materialId : materialId // ignore: cast_nullable_to_non_nullable
as String,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,volumeTotal: freezed == volumeTotal ? _self.volumeTotal : volumeTotal // ignore: cast_nullable_to_non_nullable
as double?,emptySpoolWeight: freezed == emptySpoolWeight ? _self.emptySpoolWeight : emptySpoolWeight // ignore: cast_nullable_to_non_nullable
as double?,extraFields: null == extraFields ? _self.extraFields : extraFields // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [SpoolCreate].
extension SpoolCreatePatterns on SpoolCreate {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpoolCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpoolCreate() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpoolCreate value)  $default,){
final _that = this;
switch (_that) {
case _SpoolCreate():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpoolCreate value)?  $default,){
final _that = this;
switch (_that) {
case _SpoolCreate() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightTotal, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightUsed, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double price, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? purchaseDate,  String? lotNumber,  String notes,  String visibility,  String materialId,  String? locationId, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? volumeTotal, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? emptySpoolWeight,  Map<String, dynamic> extraFields)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpoolCreate() when $default != null:
return $default(_that.weightTotal,_that.weightUsed,_that.price,_that.purchaseDate,_that.lotNumber,_that.notes,_that.visibility,_that.materialId,_that.locationId,_that.volumeTotal,_that.emptySpoolWeight,_that.extraFields);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightTotal, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightUsed, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double price, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? purchaseDate,  String? lotNumber,  String notes,  String visibility,  String materialId,  String? locationId, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? volumeTotal, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? emptySpoolWeight,  Map<String, dynamic> extraFields)  $default,) {final _that = this;
switch (_that) {
case _SpoolCreate():
return $default(_that.weightTotal,_that.weightUsed,_that.price,_that.purchaseDate,_that.lotNumber,_that.notes,_that.visibility,_that.materialId,_that.locationId,_that.volumeTotal,_that.emptySpoolWeight,_that.extraFields);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightTotal, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightUsed, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double price, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? purchaseDate,  String? lotNumber,  String notes,  String visibility,  String materialId,  String? locationId, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? volumeTotal, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? emptySpoolWeight,  Map<String, dynamic> extraFields)?  $default,) {final _that = this;
switch (_that) {
case _SpoolCreate() when $default != null:
return $default(_that.weightTotal,_that.weightUsed,_that.price,_that.purchaseDate,_that.lotNumber,_that.notes,_that.visibility,_that.materialId,_that.locationId,_that.volumeTotal,_that.emptySpoolWeight,_that.extraFields);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SpoolCreate extends SpoolCreate {
  const _SpoolCreate({@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.weightTotal = 0, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.weightUsed = 0, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.price = 0, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) this.purchaseDate, this.lotNumber, this.notes = '', this.visibility = 'home', required this.materialId, this.locationId, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) this.volumeTotal, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) this.emptySpoolWeight,  Map<String, dynamic> extraFields = const <String, dynamic>{}}): _extraFields = extraFields,super._();
  factory _SpoolCreate.fromJson(Map<String, dynamic> json) => _$SpoolCreateFromJson(json);

@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double weightTotal;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double weightUsed;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double price;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) final  DateTime? purchaseDate;
@override final  String? lotNumber;
@override@JsonKey() final  String notes;
@override@JsonKey() final  String visibility;
@override final  String materialId;
@override final  String? locationId;
@override@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) final  double? volumeTotal;
@override@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) final  double? emptySpoolWeight;
 final  Map<String, dynamic> _extraFields;
@override@JsonKey() Map<String, dynamic> get extraFields {
  if (_extraFields is EqualUnmodifiableMapView) return _extraFields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_extraFields);
}


/// Create a copy of SpoolCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpoolCreateCopyWith<_SpoolCreate> get copyWith => __$SpoolCreateCopyWithImpl<_SpoolCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SpoolCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpoolCreate&&(identical(other.weightTotal, weightTotal) || other.weightTotal == weightTotal)&&(identical(other.weightUsed, weightUsed) || other.weightUsed == weightUsed)&&(identical(other.price, price) || other.price == price)&&(identical(other.purchaseDate, purchaseDate) || other.purchaseDate == purchaseDate)&&(identical(other.lotNumber, lotNumber) || other.lotNumber == lotNumber)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.visibility, visibility) || other.visibility == visibility)&&(identical(other.materialId, materialId) || other.materialId == materialId)&&(identical(other.locationId, locationId) || other.locationId == locationId)&&(identical(other.volumeTotal, volumeTotal) || other.volumeTotal == volumeTotal)&&(identical(other.emptySpoolWeight, emptySpoolWeight) || other.emptySpoolWeight == emptySpoolWeight)&&const DeepCollectionEquality().equals(other.extraFields, _extraFields));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,weightTotal,weightUsed,price,purchaseDate,lotNumber,notes,visibility,materialId,locationId,volumeTotal,emptySpoolWeight,const DeepCollectionEquality().hash(_extraFields));
}

@override
String toString() {
    return 'SpoolCreate(weightTotal: $weightTotal, weightUsed: $weightUsed, price: $price, purchaseDate: $purchaseDate, lotNumber: $lotNumber, notes: $notes, visibility: $visibility, materialId: $materialId, locationId: $locationId, volumeTotal: $volumeTotal, emptySpoolWeight: $emptySpoolWeight, extraFields: $extraFields)';
}


}

/// @nodoc
abstract mixin class _$SpoolCreateCopyWith<$Res> implements $SpoolCreateCopyWith<$Res> {
  factory _$SpoolCreateCopyWith(_SpoolCreate value, $Res Function(_SpoolCreate) _then) = __$SpoolCreateCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double weightTotal,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double weightUsed,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double price,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? purchaseDate, String? lotNumber, String notes, String visibility, String materialId, String? locationId,@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? volumeTotal,@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? emptySpoolWeight, Map<String, dynamic> extraFields
});




}
/// @nodoc
class __$SpoolCreateCopyWithImpl<$Res>
    implements _$SpoolCreateCopyWith<$Res> {
  __$SpoolCreateCopyWithImpl(this._self, this._then);

  final _SpoolCreate _self;
  final $Res Function(_SpoolCreate) _then;

/// Create a copy of SpoolCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? weightTotal = null,Object? weightUsed = null,Object? price = null,Object? purchaseDate = freezed,Object? lotNumber = freezed,Object? notes = null,Object? visibility = null,Object? materialId = null,Object? locationId = freezed,Object? volumeTotal = freezed,Object? emptySpoolWeight = freezed,Object? extraFields = null,}) {
  return _then(_SpoolCreate(
weightTotal: null == weightTotal ? _self.weightTotal : weightTotal // ignore: cast_nullable_to_non_nullable
as double,weightUsed: null == weightUsed ? _self.weightUsed : weightUsed // ignore: cast_nullable_to_non_nullable
as double,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,purchaseDate: freezed == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,lotNumber: freezed == lotNumber ? _self.lotNumber : lotNumber // ignore: cast_nullable_to_non_nullable
as String?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String,materialId: null == materialId ? _self.materialId : materialId // ignore: cast_nullable_to_non_nullable
as String,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,volumeTotal: freezed == volumeTotal ? _self.volumeTotal : volumeTotal // ignore: cast_nullable_to_non_nullable
as double?,emptySpoolWeight: freezed == emptySpoolWeight ? _self.emptySpoolWeight : emptySpoolWeight // ignore: cast_nullable_to_non_nullable
as double?,extraFields: null == extraFields ? _self._extraFields : extraFields // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$SpoolBatchCreate {

@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get weightTotal;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get weightUsed;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get price;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? get purchaseDate; String? get lotNumber; String get notes; String get visibility; String get materialId; String? get locationId;@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? get volumeTotal;@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? get emptySpoolWeight; Map<String, dynamic> get extraFields;/// Backend hard limit is 1..50 per item (divergence not yet numbered —
/// see `repo_spool.go:51`).
 int get count;
/// Create a copy of SpoolBatchCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpoolBatchCreateCopyWith<SpoolBatchCreate> get copyWith => _$SpoolBatchCreateCopyWithImpl<SpoolBatchCreate>(this as SpoolBatchCreate, _$identity);

  /// Serializes this SpoolBatchCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SpoolBatchCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpoolBatchCreate&&(identical(other.weightTotal, _this.weightTotal) || other.weightTotal == _this.weightTotal)&&(identical(other.weightUsed, _this.weightUsed) || other.weightUsed == _this.weightUsed)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.purchaseDate, _this.purchaseDate) || other.purchaseDate == _this.purchaseDate)&&(identical(other.lotNumber, _this.lotNumber) || other.lotNumber == _this.lotNumber)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.visibility, _this.visibility) || other.visibility == _this.visibility)&&(identical(other.materialId, _this.materialId) || other.materialId == _this.materialId)&&(identical(other.locationId, _this.locationId) || other.locationId == _this.locationId)&&(identical(other.volumeTotal, _this.volumeTotal) || other.volumeTotal == _this.volumeTotal)&&(identical(other.emptySpoolWeight, _this.emptySpoolWeight) || other.emptySpoolWeight == _this.emptySpoolWeight)&&const DeepCollectionEquality().equals(other.extraFields, _this.extraFields)&&(identical(other.count, _this.count) || other.count == _this.count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SpoolBatchCreate;
  return Object.hash(runtimeType,_this.weightTotal,_this.weightUsed,_this.price,_this.purchaseDate,_this.lotNumber,_this.notes,_this.visibility,_this.materialId,_this.locationId,_this.volumeTotal,_this.emptySpoolWeight,const DeepCollectionEquality().hash(_this.extraFields),_this.count);
}

@override
String toString() {
  final _this = this as SpoolBatchCreate;
  return 'SpoolBatchCreate(weightTotal: ${_this.weightTotal}, weightUsed: ${_this.weightUsed}, price: ${_this.price}, purchaseDate: ${_this.purchaseDate}, lotNumber: ${_this.lotNumber}, notes: ${_this.notes}, visibility: ${_this.visibility}, materialId: ${_this.materialId}, locationId: ${_this.locationId}, volumeTotal: ${_this.volumeTotal}, emptySpoolWeight: ${_this.emptySpoolWeight}, extraFields: ${_this.extraFields}, count: ${_this.count})';
}


}

/// @nodoc
abstract mixin class $SpoolBatchCreateCopyWith<$Res>  {
  factory $SpoolBatchCreateCopyWith(SpoolBatchCreate value, $Res Function(SpoolBatchCreate) _then) = _$SpoolBatchCreateCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double weightTotal,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double weightUsed,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double price,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? purchaseDate, String? lotNumber, String notes, String visibility, String materialId, String? locationId,@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? volumeTotal,@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? emptySpoolWeight, Map<String, dynamic> extraFields, int count
});




}
/// @nodoc
class _$SpoolBatchCreateCopyWithImpl<$Res>
    implements $SpoolBatchCreateCopyWith<$Res> {
  _$SpoolBatchCreateCopyWithImpl(this._self, this._then);

  final SpoolBatchCreate _self;
  final $Res Function(SpoolBatchCreate) _then;

/// Create a copy of SpoolBatchCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? weightTotal = null,Object? weightUsed = null,Object? price = null,Object? purchaseDate = freezed,Object? lotNumber = freezed,Object? notes = null,Object? visibility = null,Object? materialId = null,Object? locationId = freezed,Object? volumeTotal = freezed,Object? emptySpoolWeight = freezed,Object? extraFields = null,Object? count = null,}) {
  return _then(SpoolBatchCreate(
weightTotal: null == weightTotal ? _self.weightTotal : weightTotal // ignore: cast_nullable_to_non_nullable
as double,weightUsed: null == weightUsed ? _self.weightUsed : weightUsed // ignore: cast_nullable_to_non_nullable
as double,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,purchaseDate: freezed == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,lotNumber: freezed == lotNumber ? _self.lotNumber : lotNumber // ignore: cast_nullable_to_non_nullable
as String?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String,materialId: null == materialId ? _self.materialId : materialId // ignore: cast_nullable_to_non_nullable
as String,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,volumeTotal: freezed == volumeTotal ? _self.volumeTotal : volumeTotal // ignore: cast_nullable_to_non_nullable
as double?,emptySpoolWeight: freezed == emptySpoolWeight ? _self.emptySpoolWeight : emptySpoolWeight // ignore: cast_nullable_to_non_nullable
as double?,extraFields: null == extraFields ? _self.extraFields : extraFields // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SpoolBatchCreate].
extension SpoolBatchCreatePatterns on SpoolBatchCreate {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpoolBatchCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpoolBatchCreate() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpoolBatchCreate value)  $default,){
final _that = this;
switch (_that) {
case _SpoolBatchCreate():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpoolBatchCreate value)?  $default,){
final _that = this;
switch (_that) {
case _SpoolBatchCreate() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightTotal, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightUsed, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double price, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? purchaseDate,  String? lotNumber,  String notes,  String visibility,  String materialId,  String? locationId, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? volumeTotal, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? emptySpoolWeight,  Map<String, dynamic> extraFields,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpoolBatchCreate() when $default != null:
return $default(_that.weightTotal,_that.weightUsed,_that.price,_that.purchaseDate,_that.lotNumber,_that.notes,_that.visibility,_that.materialId,_that.locationId,_that.volumeTotal,_that.emptySpoolWeight,_that.extraFields,_that.count);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightTotal, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightUsed, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double price, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? purchaseDate,  String? lotNumber,  String notes,  String visibility,  String materialId,  String? locationId, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? volumeTotal, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? emptySpoolWeight,  Map<String, dynamic> extraFields,  int count)  $default,) {final _that = this;
switch (_that) {
case _SpoolBatchCreate():
return $default(_that.weightTotal,_that.weightUsed,_that.price,_that.purchaseDate,_that.lotNumber,_that.notes,_that.visibility,_that.materialId,_that.locationId,_that.volumeTotal,_that.emptySpoolWeight,_that.extraFields,_that.count);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightTotal, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightUsed, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double price, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? purchaseDate,  String? lotNumber,  String notes,  String visibility,  String materialId,  String? locationId, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? volumeTotal, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? emptySpoolWeight,  Map<String, dynamic> extraFields,  int count)?  $default,) {final _that = this;
switch (_that) {
case _SpoolBatchCreate() when $default != null:
return $default(_that.weightTotal,_that.weightUsed,_that.price,_that.purchaseDate,_that.lotNumber,_that.notes,_that.visibility,_that.materialId,_that.locationId,_that.volumeTotal,_that.emptySpoolWeight,_that.extraFields,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SpoolBatchCreate implements SpoolBatchCreate {
  const _SpoolBatchCreate({@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.weightTotal = 0, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.weightUsed = 0, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.price = 0, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) this.purchaseDate, this.lotNumber, this.notes = '', this.visibility = 'home', required this.materialId, this.locationId, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) this.volumeTotal, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) this.emptySpoolWeight,  Map<String, dynamic> extraFields = const <String, dynamic>{}, this.count = 1}): _extraFields = extraFields;
  factory _SpoolBatchCreate.fromJson(Map<String, dynamic> json) => _$SpoolBatchCreateFromJson(json);

@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double weightTotal;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double weightUsed;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double price;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) final  DateTime? purchaseDate;
@override final  String? lotNumber;
@override@JsonKey() final  String notes;
@override@JsonKey() final  String visibility;
@override final  String materialId;
@override final  String? locationId;
@override@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) final  double? volumeTotal;
@override@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) final  double? emptySpoolWeight;
 final  Map<String, dynamic> _extraFields;
@override@JsonKey() Map<String, dynamic> get extraFields {
  if (_extraFields is EqualUnmodifiableMapView) return _extraFields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_extraFields);
}

/// Backend hard limit is 1..50 per item (divergence not yet numbered —
/// see `repo_spool.go:51`).
@override@JsonKey() final  int count;

/// Create a copy of SpoolBatchCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpoolBatchCreateCopyWith<_SpoolBatchCreate> get copyWith => __$SpoolBatchCreateCopyWithImpl<_SpoolBatchCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SpoolBatchCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpoolBatchCreate&&(identical(other.weightTotal, weightTotal) || other.weightTotal == weightTotal)&&(identical(other.weightUsed, weightUsed) || other.weightUsed == weightUsed)&&(identical(other.price, price) || other.price == price)&&(identical(other.purchaseDate, purchaseDate) || other.purchaseDate == purchaseDate)&&(identical(other.lotNumber, lotNumber) || other.lotNumber == lotNumber)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.visibility, visibility) || other.visibility == visibility)&&(identical(other.materialId, materialId) || other.materialId == materialId)&&(identical(other.locationId, locationId) || other.locationId == locationId)&&(identical(other.volumeTotal, volumeTotal) || other.volumeTotal == volumeTotal)&&(identical(other.emptySpoolWeight, emptySpoolWeight) || other.emptySpoolWeight == emptySpoolWeight)&&const DeepCollectionEquality().equals(other.extraFields, _extraFields)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,weightTotal,weightUsed,price,purchaseDate,lotNumber,notes,visibility,materialId,locationId,volumeTotal,emptySpoolWeight,const DeepCollectionEquality().hash(_extraFields),count);
}

@override
String toString() {
    return 'SpoolBatchCreate(weightTotal: $weightTotal, weightUsed: $weightUsed, price: $price, purchaseDate: $purchaseDate, lotNumber: $lotNumber, notes: $notes, visibility: $visibility, materialId: $materialId, locationId: $locationId, volumeTotal: $volumeTotal, emptySpoolWeight: $emptySpoolWeight, extraFields: $extraFields, count: $count)';
}


}

/// @nodoc
abstract mixin class _$SpoolBatchCreateCopyWith<$Res> implements $SpoolBatchCreateCopyWith<$Res> {
  factory _$SpoolBatchCreateCopyWith(_SpoolBatchCreate value, $Res Function(_SpoolBatchCreate) _then) = __$SpoolBatchCreateCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double weightTotal,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double weightUsed,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double price,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? purchaseDate, String? lotNumber, String notes, String visibility, String materialId, String? locationId,@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? volumeTotal,@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? emptySpoolWeight, Map<String, dynamic> extraFields, int count
});




}
/// @nodoc
class __$SpoolBatchCreateCopyWithImpl<$Res>
    implements _$SpoolBatchCreateCopyWith<$Res> {
  __$SpoolBatchCreateCopyWithImpl(this._self, this._then);

  final _SpoolBatchCreate _self;
  final $Res Function(_SpoolBatchCreate) _then;

/// Create a copy of SpoolBatchCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? weightTotal = null,Object? weightUsed = null,Object? price = null,Object? purchaseDate = freezed,Object? lotNumber = freezed,Object? notes = null,Object? visibility = null,Object? materialId = null,Object? locationId = freezed,Object? volumeTotal = freezed,Object? emptySpoolWeight = freezed,Object? extraFields = null,Object? count = null,}) {
  return _then(_SpoolBatchCreate(
weightTotal: null == weightTotal ? _self.weightTotal : weightTotal // ignore: cast_nullable_to_non_nullable
as double,weightUsed: null == weightUsed ? _self.weightUsed : weightUsed // ignore: cast_nullable_to_non_nullable
as double,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,purchaseDate: freezed == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,lotNumber: freezed == lotNumber ? _self.lotNumber : lotNumber // ignore: cast_nullable_to_non_nullable
as String?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String,materialId: null == materialId ? _self.materialId : materialId // ignore: cast_nullable_to_non_nullable
as String,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,volumeTotal: freezed == volumeTotal ? _self.volumeTotal : volumeTotal // ignore: cast_nullable_to_non_nullable
as double?,emptySpoolWeight: freezed == emptySpoolWeight ? _self.emptySpoolWeight : emptySpoolWeight // ignore: cast_nullable_to_non_nullable
as double?,extraFields: null == extraFields ? _self._extraFields : extraFields // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$SpoolUpdate {

@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? get weightTotal;@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? get price;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? get purchaseDate;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get openedAt; bool? get archived; String? get lotNumber; String? get notes; String? get visibility; String? get materialId;/// Triple-state semantics — see [spoolUpdateToJson] for the wire rules.
/// `locationId: null` + `clearLocationId: false` → omit (keep existing).
/// `locationId: <uuid>` → emit uuid (set).
/// `clearLocationId: true` → emit null + flag (explicit clear).
 String? get locationId; bool get clearLocationId;@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? get volumeTotal;@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? get volumeUsed;@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? get emptySpoolWeight;/// Triple-state pattern: omit (null + clear=false) → don't touch;
/// present map → set; `clearExtraFields: true` → emit null (clear).
 Map<String, dynamic>? get extraFields; bool get clearExtraFields;
/// Create a copy of SpoolUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpoolUpdateCopyWith<SpoolUpdate> get copyWith => _$SpoolUpdateCopyWithImpl<SpoolUpdate>(this as SpoolUpdate, _$identity);

  /// Serializes this SpoolUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SpoolUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpoolUpdate&&(identical(other.weightTotal, _this.weightTotal) || other.weightTotal == _this.weightTotal)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.purchaseDate, _this.purchaseDate) || other.purchaseDate == _this.purchaseDate)&&(identical(other.openedAt, _this.openedAt) || other.openedAt == _this.openedAt)&&(identical(other.archived, _this.archived) || other.archived == _this.archived)&&(identical(other.lotNumber, _this.lotNumber) || other.lotNumber == _this.lotNumber)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.visibility, _this.visibility) || other.visibility == _this.visibility)&&(identical(other.materialId, _this.materialId) || other.materialId == _this.materialId)&&(identical(other.locationId, _this.locationId) || other.locationId == _this.locationId)&&(identical(other.clearLocationId, _this.clearLocationId) || other.clearLocationId == _this.clearLocationId)&&(identical(other.volumeTotal, _this.volumeTotal) || other.volumeTotal == _this.volumeTotal)&&(identical(other.volumeUsed, _this.volumeUsed) || other.volumeUsed == _this.volumeUsed)&&(identical(other.emptySpoolWeight, _this.emptySpoolWeight) || other.emptySpoolWeight == _this.emptySpoolWeight)&&const DeepCollectionEquality().equals(other.extraFields, _this.extraFields)&&(identical(other.clearExtraFields, _this.clearExtraFields) || other.clearExtraFields == _this.clearExtraFields));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SpoolUpdate;
  return Object.hash(runtimeType,_this.weightTotal,_this.price,_this.purchaseDate,_this.openedAt,_this.archived,_this.lotNumber,_this.notes,_this.visibility,_this.materialId,_this.locationId,_this.clearLocationId,_this.volumeTotal,_this.volumeUsed,_this.emptySpoolWeight,const DeepCollectionEquality().hash(_this.extraFields),_this.clearExtraFields);
}

@override
String toString() {
  final _this = this as SpoolUpdate;
  return 'SpoolUpdate(weightTotal: ${_this.weightTotal}, price: ${_this.price}, purchaseDate: ${_this.purchaseDate}, openedAt: ${_this.openedAt}, archived: ${_this.archived}, lotNumber: ${_this.lotNumber}, notes: ${_this.notes}, visibility: ${_this.visibility}, materialId: ${_this.materialId}, locationId: ${_this.locationId}, clearLocationId: ${_this.clearLocationId}, volumeTotal: ${_this.volumeTotal}, volumeUsed: ${_this.volumeUsed}, emptySpoolWeight: ${_this.emptySpoolWeight}, extraFields: ${_this.extraFields}, clearExtraFields: ${_this.clearExtraFields})';
}


}

/// @nodoc
abstract mixin class $SpoolUpdateCopyWith<$Res>  {
  factory $SpoolUpdateCopyWith(SpoolUpdate value, $Res Function(SpoolUpdate) _then) = _$SpoolUpdateCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? weightTotal,@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? price,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? purchaseDate,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? openedAt, bool? archived, String? lotNumber, String? notes, String? visibility, String? materialId, String? locationId, bool clearLocationId,@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? volumeTotal,@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? volumeUsed,@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? emptySpoolWeight, Map<String, dynamic>? extraFields, bool clearExtraFields
});




}
/// @nodoc
class _$SpoolUpdateCopyWithImpl<$Res>
    implements $SpoolUpdateCopyWith<$Res> {
  _$SpoolUpdateCopyWithImpl(this._self, this._then);

  final SpoolUpdate _self;
  final $Res Function(SpoolUpdate) _then;

/// Create a copy of SpoolUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? weightTotal = freezed,Object? price = freezed,Object? purchaseDate = freezed,Object? openedAt = freezed,Object? archived = freezed,Object? lotNumber = freezed,Object? notes = freezed,Object? visibility = freezed,Object? materialId = freezed,Object? locationId = freezed,Object? clearLocationId = null,Object? volumeTotal = freezed,Object? volumeUsed = freezed,Object? emptySpoolWeight = freezed,Object? extraFields = freezed,Object? clearExtraFields = null,}) {
  return _then(SpoolUpdate(
weightTotal: freezed == weightTotal ? _self.weightTotal : weightTotal // ignore: cast_nullable_to_non_nullable
as double?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double?,purchaseDate: freezed == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,openedAt: freezed == openedAt ? _self.openedAt : openedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,archived: freezed == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool?,lotNumber: freezed == lotNumber ? _self.lotNumber : lotNumber // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,visibility: freezed == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String?,materialId: freezed == materialId ? _self.materialId : materialId // ignore: cast_nullable_to_non_nullable
as String?,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,clearLocationId: null == clearLocationId ? _self.clearLocationId : clearLocationId // ignore: cast_nullable_to_non_nullable
as bool,volumeTotal: freezed == volumeTotal ? _self.volumeTotal : volumeTotal // ignore: cast_nullable_to_non_nullable
as double?,volumeUsed: freezed == volumeUsed ? _self.volumeUsed : volumeUsed // ignore: cast_nullable_to_non_nullable
as double?,emptySpoolWeight: freezed == emptySpoolWeight ? _self.emptySpoolWeight : emptySpoolWeight // ignore: cast_nullable_to_non_nullable
as double?,extraFields: freezed == extraFields ? _self.extraFields : extraFields // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,clearExtraFields: null == clearExtraFields ? _self.clearExtraFields : clearExtraFields // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SpoolUpdate].
extension SpoolUpdatePatterns on SpoolUpdate {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpoolUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpoolUpdate() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpoolUpdate value)  $default,){
final _that = this;
switch (_that) {
case _SpoolUpdate():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpoolUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _SpoolUpdate() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? weightTotal, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? price, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? purchaseDate, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? openedAt,  bool? archived,  String? lotNumber,  String? notes,  String? visibility,  String? materialId,  String? locationId,  bool clearLocationId, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? volumeTotal, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? volumeUsed, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? emptySpoolWeight,  Map<String, dynamic>? extraFields,  bool clearExtraFields)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpoolUpdate() when $default != null:
return $default(_that.weightTotal,_that.price,_that.purchaseDate,_that.openedAt,_that.archived,_that.lotNumber,_that.notes,_that.visibility,_that.materialId,_that.locationId,_that.clearLocationId,_that.volumeTotal,_that.volumeUsed,_that.emptySpoolWeight,_that.extraFields,_that.clearExtraFields);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? weightTotal, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? price, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? purchaseDate, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? openedAt,  bool? archived,  String? lotNumber,  String? notes,  String? visibility,  String? materialId,  String? locationId,  bool clearLocationId, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? volumeTotal, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? volumeUsed, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? emptySpoolWeight,  Map<String, dynamic>? extraFields,  bool clearExtraFields)  $default,) {final _that = this;
switch (_that) {
case _SpoolUpdate():
return $default(_that.weightTotal,_that.price,_that.purchaseDate,_that.openedAt,_that.archived,_that.lotNumber,_that.notes,_that.visibility,_that.materialId,_that.locationId,_that.clearLocationId,_that.volumeTotal,_that.volumeUsed,_that.emptySpoolWeight,_that.extraFields,_that.clearExtraFields);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? weightTotal, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? price, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? purchaseDate, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? openedAt,  bool? archived,  String? lotNumber,  String? notes,  String? visibility,  String? materialId,  String? locationId,  bool clearLocationId, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? volumeTotal, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? volumeUsed, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? emptySpoolWeight,  Map<String, dynamic>? extraFields,  bool clearExtraFields)?  $default,) {final _that = this;
switch (_that) {
case _SpoolUpdate() when $default != null:
return $default(_that.weightTotal,_that.price,_that.purchaseDate,_that.openedAt,_that.archived,_that.lotNumber,_that.notes,_that.visibility,_that.materialId,_that.locationId,_that.clearLocationId,_that.volumeTotal,_that.volumeUsed,_that.emptySpoolWeight,_that.extraFields,_that.clearExtraFields);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SpoolUpdate extends SpoolUpdate {
  const _SpoolUpdate({@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) this.weightTotal, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) this.price, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) this.purchaseDate, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.openedAt, this.archived, this.lotNumber, this.notes, this.visibility, this.materialId, this.locationId, this.clearLocationId = false, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) this.volumeTotal, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) this.volumeUsed, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) this.emptySpoolWeight,  Map<String, dynamic>? extraFields, this.clearExtraFields = false}): _extraFields = extraFields,super._();
  factory _SpoolUpdate.fromJson(Map<String, dynamic> json) => _$SpoolUpdateFromJson(json);

@override@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) final  double? weightTotal;
@override@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) final  double? price;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) final  DateTime? purchaseDate;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? openedAt;
@override final  bool? archived;
@override final  String? lotNumber;
@override final  String? notes;
@override final  String? visibility;
@override final  String? materialId;
/// Triple-state semantics — see [spoolUpdateToJson] for the wire rules.
/// `locationId: null` + `clearLocationId: false` → omit (keep existing).
/// `locationId: <uuid>` → emit uuid (set).
/// `clearLocationId: true` → emit null + flag (explicit clear).
@override final  String? locationId;
@override@JsonKey() final  bool clearLocationId;
@override@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) final  double? volumeTotal;
@override@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) final  double? volumeUsed;
@override@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) final  double? emptySpoolWeight;
/// Triple-state pattern: omit (null + clear=false) → don't touch;
/// present map → set; `clearExtraFields: true` → emit null (clear).
 final  Map<String, dynamic>? _extraFields;
/// Triple-state pattern: omit (null + clear=false) → don't touch;
/// present map → set; `clearExtraFields: true` → emit null (clear).
@override Map<String, dynamic>? get extraFields {
  final value = _extraFields;
  if (value == null) return null;
  if (_extraFields is EqualUnmodifiableMapView) return _extraFields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override@JsonKey() final  bool clearExtraFields;

/// Create a copy of SpoolUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpoolUpdateCopyWith<_SpoolUpdate> get copyWith => __$SpoolUpdateCopyWithImpl<_SpoolUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SpoolUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpoolUpdate&&(identical(other.weightTotal, weightTotal) || other.weightTotal == weightTotal)&&(identical(other.price, price) || other.price == price)&&(identical(other.purchaseDate, purchaseDate) || other.purchaseDate == purchaseDate)&&(identical(other.openedAt, openedAt) || other.openedAt == openedAt)&&(identical(other.archived, archived) || other.archived == archived)&&(identical(other.lotNumber, lotNumber) || other.lotNumber == lotNumber)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.visibility, visibility) || other.visibility == visibility)&&(identical(other.materialId, materialId) || other.materialId == materialId)&&(identical(other.locationId, locationId) || other.locationId == locationId)&&(identical(other.clearLocationId, clearLocationId) || other.clearLocationId == clearLocationId)&&(identical(other.volumeTotal, volumeTotal) || other.volumeTotal == volumeTotal)&&(identical(other.volumeUsed, volumeUsed) || other.volumeUsed == volumeUsed)&&(identical(other.emptySpoolWeight, emptySpoolWeight) || other.emptySpoolWeight == emptySpoolWeight)&&const DeepCollectionEquality().equals(other.extraFields, _extraFields)&&(identical(other.clearExtraFields, clearExtraFields) || other.clearExtraFields == clearExtraFields));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,weightTotal,price,purchaseDate,openedAt,archived,lotNumber,notes,visibility,materialId,locationId,clearLocationId,volumeTotal,volumeUsed,emptySpoolWeight,const DeepCollectionEquality().hash(_extraFields),clearExtraFields);
}

@override
String toString() {
    return 'SpoolUpdate(weightTotal: $weightTotal, price: $price, purchaseDate: $purchaseDate, openedAt: $openedAt, archived: $archived, lotNumber: $lotNumber, notes: $notes, visibility: $visibility, materialId: $materialId, locationId: $locationId, clearLocationId: $clearLocationId, volumeTotal: $volumeTotal, volumeUsed: $volumeUsed, emptySpoolWeight: $emptySpoolWeight, extraFields: $extraFields, clearExtraFields: $clearExtraFields)';
}


}

/// @nodoc
abstract mixin class _$SpoolUpdateCopyWith<$Res> implements $SpoolUpdateCopyWith<$Res> {
  factory _$SpoolUpdateCopyWith(_SpoolUpdate value, $Res Function(_SpoolUpdate) _then) = __$SpoolUpdateCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? weightTotal,@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? price,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? purchaseDate,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? openedAt, bool? archived, String? lotNumber, String? notes, String? visibility, String? materialId, String? locationId, bool clearLocationId,@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? volumeTotal,@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? volumeUsed,@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? emptySpoolWeight, Map<String, dynamic>? extraFields, bool clearExtraFields
});




}
/// @nodoc
class __$SpoolUpdateCopyWithImpl<$Res>
    implements _$SpoolUpdateCopyWith<$Res> {
  __$SpoolUpdateCopyWithImpl(this._self, this._then);

  final _SpoolUpdate _self;
  final $Res Function(_SpoolUpdate) _then;

/// Create a copy of SpoolUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? weightTotal = freezed,Object? price = freezed,Object? purchaseDate = freezed,Object? openedAt = freezed,Object? archived = freezed,Object? lotNumber = freezed,Object? notes = freezed,Object? visibility = freezed,Object? materialId = freezed,Object? locationId = freezed,Object? clearLocationId = null,Object? volumeTotal = freezed,Object? volumeUsed = freezed,Object? emptySpoolWeight = freezed,Object? extraFields = freezed,Object? clearExtraFields = null,}) {
  return _then(_SpoolUpdate(
weightTotal: freezed == weightTotal ? _self.weightTotal : weightTotal // ignore: cast_nullable_to_non_nullable
as double?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double?,purchaseDate: freezed == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,openedAt: freezed == openedAt ? _self.openedAt : openedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,archived: freezed == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool?,lotNumber: freezed == lotNumber ? _self.lotNumber : lotNumber // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,visibility: freezed == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String?,materialId: freezed == materialId ? _self.materialId : materialId // ignore: cast_nullable_to_non_nullable
as String?,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,clearLocationId: null == clearLocationId ? _self.clearLocationId : clearLocationId // ignore: cast_nullable_to_non_nullable
as bool,volumeTotal: freezed == volumeTotal ? _self.volumeTotal : volumeTotal // ignore: cast_nullable_to_non_nullable
as double?,volumeUsed: freezed == volumeUsed ? _self.volumeUsed : volumeUsed // ignore: cast_nullable_to_non_nullable
as double?,emptySpoolWeight: freezed == emptySpoolWeight ? _self.emptySpoolWeight : emptySpoolWeight // ignore: cast_nullable_to_non_nullable
as double?,extraFields: freezed == extraFields ? _self._extraFields : extraFields // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,clearExtraFields: null == clearExtraFields ? _self.clearExtraFields : clearExtraFields // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$SpoolOut {

 String get id;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get weightTotal;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get weightUsed;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get weightRemaining;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get percentRemaining;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get price;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? get purchaseDate;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get openedAt; bool get archived; bool get autoArchived; String? get lotNumber; String get notes; String get visibility; FilamentOut? get filament; String? get locationId;@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? get volumeTotal;@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? get volumeUsed;@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? get volumeRemaining;@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? get emptySpoolWeight;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get firstUsedAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get lastUsedAt; Map<String, dynamic> get extraFields;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt;
/// Create a copy of SpoolOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpoolOutCopyWith<SpoolOut> get copyWith => _$SpoolOutCopyWithImpl<SpoolOut>(this as SpoolOut, _$identity);

  /// Serializes this SpoolOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SpoolOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpoolOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.weightTotal, _this.weightTotal) || other.weightTotal == _this.weightTotal)&&(identical(other.weightUsed, _this.weightUsed) || other.weightUsed == _this.weightUsed)&&(identical(other.weightRemaining, _this.weightRemaining) || other.weightRemaining == _this.weightRemaining)&&(identical(other.percentRemaining, _this.percentRemaining) || other.percentRemaining == _this.percentRemaining)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.purchaseDate, _this.purchaseDate) || other.purchaseDate == _this.purchaseDate)&&(identical(other.openedAt, _this.openedAt) || other.openedAt == _this.openedAt)&&(identical(other.archived, _this.archived) || other.archived == _this.archived)&&(identical(other.autoArchived, _this.autoArchived) || other.autoArchived == _this.autoArchived)&&(identical(other.lotNumber, _this.lotNumber) || other.lotNumber == _this.lotNumber)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.visibility, _this.visibility) || other.visibility == _this.visibility)&&(identical(other.filament, _this.filament) || other.filament == _this.filament)&&(identical(other.locationId, _this.locationId) || other.locationId == _this.locationId)&&(identical(other.volumeTotal, _this.volumeTotal) || other.volumeTotal == _this.volumeTotal)&&(identical(other.volumeUsed, _this.volumeUsed) || other.volumeUsed == _this.volumeUsed)&&(identical(other.volumeRemaining, _this.volumeRemaining) || other.volumeRemaining == _this.volumeRemaining)&&(identical(other.emptySpoolWeight, _this.emptySpoolWeight) || other.emptySpoolWeight == _this.emptySpoolWeight)&&(identical(other.firstUsedAt, _this.firstUsedAt) || other.firstUsedAt == _this.firstUsedAt)&&(identical(other.lastUsedAt, _this.lastUsedAt) || other.lastUsedAt == _this.lastUsedAt)&&const DeepCollectionEquality().equals(other.extraFields, _this.extraFields)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SpoolOut;
  return Object.hashAll([runtimeType,_this.id,_this.weightTotal,_this.weightUsed,_this.weightRemaining,_this.percentRemaining,_this.price,_this.purchaseDate,_this.openedAt,_this.archived,_this.autoArchived,_this.lotNumber,_this.notes,_this.visibility,_this.filament,_this.locationId,_this.volumeTotal,_this.volumeUsed,_this.volumeRemaining,_this.emptySpoolWeight,_this.firstUsedAt,_this.lastUsedAt,const DeepCollectionEquality().hash(_this.extraFields),_this.createdAt,_this.updatedAt]);
}

@override
String toString() {
  final _this = this as SpoolOut;
  return 'SpoolOut(id: ${_this.id}, weightTotal: ${_this.weightTotal}, weightUsed: ${_this.weightUsed}, weightRemaining: ${_this.weightRemaining}, percentRemaining: ${_this.percentRemaining}, price: ${_this.price}, purchaseDate: ${_this.purchaseDate}, openedAt: ${_this.openedAt}, archived: ${_this.archived}, autoArchived: ${_this.autoArchived}, lotNumber: ${_this.lotNumber}, notes: ${_this.notes}, visibility: ${_this.visibility}, filament: ${_this.filament}, locationId: ${_this.locationId}, volumeTotal: ${_this.volumeTotal}, volumeUsed: ${_this.volumeUsed}, volumeRemaining: ${_this.volumeRemaining}, emptySpoolWeight: ${_this.emptySpoolWeight}, firstUsedAt: ${_this.firstUsedAt}, lastUsedAt: ${_this.lastUsedAt}, extraFields: ${_this.extraFields}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $SpoolOutCopyWith<$Res>  {
  factory $SpoolOutCopyWith(SpoolOut value, $Res Function(SpoolOut) _then) = _$SpoolOutCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double weightTotal,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double weightUsed,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double weightRemaining,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double percentRemaining,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double price,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? purchaseDate,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? openedAt, bool archived, bool autoArchived, String? lotNumber, String notes, String visibility, FilamentOut? filament, String? locationId,@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? volumeTotal,@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? volumeUsed,@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? volumeRemaining,@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? emptySpoolWeight,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? firstUsedAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? lastUsedAt, Map<String, dynamic> extraFields,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});


$FilamentOutCopyWith<$Res>? get filament;

}
/// @nodoc
class _$SpoolOutCopyWithImpl<$Res>
    implements $SpoolOutCopyWith<$Res> {
  _$SpoolOutCopyWithImpl(this._self, this._then);

  final SpoolOut _self;
  final $Res Function(SpoolOut) _then;

/// Create a copy of SpoolOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? weightTotal = null,Object? weightUsed = null,Object? weightRemaining = null,Object? percentRemaining = null,Object? price = null,Object? purchaseDate = freezed,Object? openedAt = freezed,Object? archived = null,Object? autoArchived = null,Object? lotNumber = freezed,Object? notes = null,Object? visibility = null,Object? filament = freezed,Object? locationId = freezed,Object? volumeTotal = freezed,Object? volumeUsed = freezed,Object? volumeRemaining = freezed,Object? emptySpoolWeight = freezed,Object? firstUsedAt = freezed,Object? lastUsedAt = freezed,Object? extraFields = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(SpoolOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,weightTotal: null == weightTotal ? _self.weightTotal : weightTotal // ignore: cast_nullable_to_non_nullable
as double,weightUsed: null == weightUsed ? _self.weightUsed : weightUsed // ignore: cast_nullable_to_non_nullable
as double,weightRemaining: null == weightRemaining ? _self.weightRemaining : weightRemaining // ignore: cast_nullable_to_non_nullable
as double,percentRemaining: null == percentRemaining ? _self.percentRemaining : percentRemaining // ignore: cast_nullable_to_non_nullable
as double,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,purchaseDate: freezed == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,openedAt: freezed == openedAt ? _self.openedAt : openedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,autoArchived: null == autoArchived ? _self.autoArchived : autoArchived // ignore: cast_nullable_to_non_nullable
as bool,lotNumber: freezed == lotNumber ? _self.lotNumber : lotNumber // ignore: cast_nullable_to_non_nullable
as String?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String,filament: freezed == filament ? _self.filament : filament // ignore: cast_nullable_to_non_nullable
as FilamentOut?,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,volumeTotal: freezed == volumeTotal ? _self.volumeTotal : volumeTotal // ignore: cast_nullable_to_non_nullable
as double?,volumeUsed: freezed == volumeUsed ? _self.volumeUsed : volumeUsed // ignore: cast_nullable_to_non_nullable
as double?,volumeRemaining: freezed == volumeRemaining ? _self.volumeRemaining : volumeRemaining // ignore: cast_nullable_to_non_nullable
as double?,emptySpoolWeight: freezed == emptySpoolWeight ? _self.emptySpoolWeight : emptySpoolWeight // ignore: cast_nullable_to_non_nullable
as double?,firstUsedAt: freezed == firstUsedAt ? _self.firstUsedAt : firstUsedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastUsedAt: freezed == lastUsedAt ? _self.lastUsedAt : lastUsedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,extraFields: null == extraFields ? _self.extraFields : extraFields // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of SpoolOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FilamentOutCopyWith<$Res>? get filament {
    if (_self.filament == null) {
    return null;
  }

  return $FilamentOutCopyWith<$Res>(_self.filament!, (value) {
    return _then(_self.copyWith(filament: value));
  });
}
}


/// Adds pattern-matching-related methods to [SpoolOut].
extension SpoolOutPatterns on SpoolOut {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpoolOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpoolOut() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpoolOut value)  $default,){
final _that = this;
switch (_that) {
case _SpoolOut():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpoolOut value)?  $default,){
final _that = this;
switch (_that) {
case _SpoolOut() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightTotal, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightUsed, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightRemaining, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double percentRemaining, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double price, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? purchaseDate, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? openedAt,  bool archived,  bool autoArchived,  String? lotNumber,  String notes,  String visibility,  FilamentOut? filament,  String? locationId, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? volumeTotal, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? volumeUsed, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? volumeRemaining, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? emptySpoolWeight, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? firstUsedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? lastUsedAt,  Map<String, dynamic> extraFields, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpoolOut() when $default != null:
return $default(_that.id,_that.weightTotal,_that.weightUsed,_that.weightRemaining,_that.percentRemaining,_that.price,_that.purchaseDate,_that.openedAt,_that.archived,_that.autoArchived,_that.lotNumber,_that.notes,_that.visibility,_that.filament,_that.locationId,_that.volumeTotal,_that.volumeUsed,_that.volumeRemaining,_that.emptySpoolWeight,_that.firstUsedAt,_that.lastUsedAt,_that.extraFields,_that.createdAt,_that.updatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightTotal, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightUsed, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightRemaining, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double percentRemaining, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double price, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? purchaseDate, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? openedAt,  bool archived,  bool autoArchived,  String? lotNumber,  String notes,  String visibility,  FilamentOut? filament,  String? locationId, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? volumeTotal, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? volumeUsed, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? volumeRemaining, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? emptySpoolWeight, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? firstUsedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? lastUsedAt,  Map<String, dynamic> extraFields, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _SpoolOut():
return $default(_that.id,_that.weightTotal,_that.weightUsed,_that.weightRemaining,_that.percentRemaining,_that.price,_that.purchaseDate,_that.openedAt,_that.archived,_that.autoArchived,_that.lotNumber,_that.notes,_that.visibility,_that.filament,_that.locationId,_that.volumeTotal,_that.volumeUsed,_that.volumeRemaining,_that.emptySpoolWeight,_that.firstUsedAt,_that.lastUsedAt,_that.extraFields,_that.createdAt,_that.updatedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightTotal, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightUsed, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightRemaining, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double percentRemaining, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double price, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? purchaseDate, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? openedAt,  bool archived,  bool autoArchived,  String? lotNumber,  String notes,  String visibility,  FilamentOut? filament,  String? locationId, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? volumeTotal, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? volumeUsed, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? volumeRemaining, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? emptySpoolWeight, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? firstUsedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? lastUsedAt,  Map<String, dynamic> extraFields, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _SpoolOut() when $default != null:
return $default(_that.id,_that.weightTotal,_that.weightUsed,_that.weightRemaining,_that.percentRemaining,_that.price,_that.purchaseDate,_that.openedAt,_that.archived,_that.autoArchived,_that.lotNumber,_that.notes,_that.visibility,_that.filament,_that.locationId,_that.volumeTotal,_that.volumeUsed,_that.volumeRemaining,_that.emptySpoolWeight,_that.firstUsedAt,_that.lastUsedAt,_that.extraFields,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _SpoolOut implements SpoolOut {
  const _SpoolOut({required this.id, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.weightTotal = 0, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.weightUsed = 0, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.weightRemaining = 0, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.percentRemaining = 0, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.price = 0, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) this.purchaseDate, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.openedAt, this.archived = false, this.autoArchived = false, this.lotNumber, this.notes = '', this.visibility = 'home', this.filament, this.locationId, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) this.volumeTotal, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) this.volumeUsed, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) this.volumeRemaining, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) this.emptySpoolWeight, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.firstUsedAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.lastUsedAt,  Map<String, dynamic> extraFields = const <String, dynamic>{}, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt}): _extraFields = extraFields;
  factory _SpoolOut.fromJson(Map<String, dynamic> json) => _$SpoolOutFromJson(json);

@override final  String id;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double weightTotal;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double weightUsed;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double weightRemaining;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double percentRemaining;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double price;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) final  DateTime? purchaseDate;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? openedAt;
@override@JsonKey() final  bool archived;
@override@JsonKey() final  bool autoArchived;
@override final  String? lotNumber;
@override@JsonKey() final  String notes;
@override@JsonKey() final  String visibility;
@override final  FilamentOut? filament;
@override final  String? locationId;
@override@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) final  double? volumeTotal;
@override@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) final  double? volumeUsed;
@override@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) final  double? volumeRemaining;
@override@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) final  double? emptySpoolWeight;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? firstUsedAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? lastUsedAt;
 final  Map<String, dynamic> _extraFields;
@override@JsonKey() Map<String, dynamic> get extraFields {
  if (_extraFields is EqualUnmodifiableMapView) return _extraFields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_extraFields);
}

@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;

/// Create a copy of SpoolOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpoolOutCopyWith<_SpoolOut> get copyWith => __$SpoolOutCopyWithImpl<_SpoolOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SpoolOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpoolOut&&(identical(other.id, id) || other.id == id)&&(identical(other.weightTotal, weightTotal) || other.weightTotal == weightTotal)&&(identical(other.weightUsed, weightUsed) || other.weightUsed == weightUsed)&&(identical(other.weightRemaining, weightRemaining) || other.weightRemaining == weightRemaining)&&(identical(other.percentRemaining, percentRemaining) || other.percentRemaining == percentRemaining)&&(identical(other.price, price) || other.price == price)&&(identical(other.purchaseDate, purchaseDate) || other.purchaseDate == purchaseDate)&&(identical(other.openedAt, openedAt) || other.openedAt == openedAt)&&(identical(other.archived, archived) || other.archived == archived)&&(identical(other.autoArchived, autoArchived) || other.autoArchived == autoArchived)&&(identical(other.lotNumber, lotNumber) || other.lotNumber == lotNumber)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.visibility, visibility) || other.visibility == visibility)&&(identical(other.filament, filament) || other.filament == filament)&&(identical(other.locationId, locationId) || other.locationId == locationId)&&(identical(other.volumeTotal, volumeTotal) || other.volumeTotal == volumeTotal)&&(identical(other.volumeUsed, volumeUsed) || other.volumeUsed == volumeUsed)&&(identical(other.volumeRemaining, volumeRemaining) || other.volumeRemaining == volumeRemaining)&&(identical(other.emptySpoolWeight, emptySpoolWeight) || other.emptySpoolWeight == emptySpoolWeight)&&(identical(other.firstUsedAt, firstUsedAt) || other.firstUsedAt == firstUsedAt)&&(identical(other.lastUsedAt, lastUsedAt) || other.lastUsedAt == lastUsedAt)&&const DeepCollectionEquality().equals(other.extraFields, _extraFields)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,weightTotal,weightUsed,weightRemaining,percentRemaining,price,purchaseDate,openedAt,archived,autoArchived,lotNumber,notes,visibility,filament,locationId,volumeTotal,volumeUsed,volumeRemaining,emptySpoolWeight,firstUsedAt,lastUsedAt,const DeepCollectionEquality().hash(_extraFields),createdAt,updatedAt]);
}

@override
String toString() {
    return 'SpoolOut(id: $id, weightTotal: $weightTotal, weightUsed: $weightUsed, weightRemaining: $weightRemaining, percentRemaining: $percentRemaining, price: $price, purchaseDate: $purchaseDate, openedAt: $openedAt, archived: $archived, autoArchived: $autoArchived, lotNumber: $lotNumber, notes: $notes, visibility: $visibility, filament: $filament, locationId: $locationId, volumeTotal: $volumeTotal, volumeUsed: $volumeUsed, volumeRemaining: $volumeRemaining, emptySpoolWeight: $emptySpoolWeight, firstUsedAt: $firstUsedAt, lastUsedAt: $lastUsedAt, extraFields: $extraFields, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$SpoolOutCopyWith<$Res> implements $SpoolOutCopyWith<$Res> {
  factory _$SpoolOutCopyWith(_SpoolOut value, $Res Function(_SpoolOut) _then) = __$SpoolOutCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double weightTotal,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double weightUsed,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double weightRemaining,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double percentRemaining,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double price,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? purchaseDate,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? openedAt, bool archived, bool autoArchived, String? lotNumber, String notes, String visibility, FilamentOut? filament, String? locationId,@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? volumeTotal,@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? volumeUsed,@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? volumeRemaining,@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? emptySpoolWeight,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? firstUsedAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? lastUsedAt, Map<String, dynamic> extraFields,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});


@override $FilamentOutCopyWith<$Res>? get filament;

}
/// @nodoc
class __$SpoolOutCopyWithImpl<$Res>
    implements _$SpoolOutCopyWith<$Res> {
  __$SpoolOutCopyWithImpl(this._self, this._then);

  final _SpoolOut _self;
  final $Res Function(_SpoolOut) _then;

/// Create a copy of SpoolOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? weightTotal = null,Object? weightUsed = null,Object? weightRemaining = null,Object? percentRemaining = null,Object? price = null,Object? purchaseDate = freezed,Object? openedAt = freezed,Object? archived = null,Object? autoArchived = null,Object? lotNumber = freezed,Object? notes = null,Object? visibility = null,Object? filament = freezed,Object? locationId = freezed,Object? volumeTotal = freezed,Object? volumeUsed = freezed,Object? volumeRemaining = freezed,Object? emptySpoolWeight = freezed,Object? firstUsedAt = freezed,Object? lastUsedAt = freezed,Object? extraFields = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_SpoolOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,weightTotal: null == weightTotal ? _self.weightTotal : weightTotal // ignore: cast_nullable_to_non_nullable
as double,weightUsed: null == weightUsed ? _self.weightUsed : weightUsed // ignore: cast_nullable_to_non_nullable
as double,weightRemaining: null == weightRemaining ? _self.weightRemaining : weightRemaining // ignore: cast_nullable_to_non_nullable
as double,percentRemaining: null == percentRemaining ? _self.percentRemaining : percentRemaining // ignore: cast_nullable_to_non_nullable
as double,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,purchaseDate: freezed == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,openedAt: freezed == openedAt ? _self.openedAt : openedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,autoArchived: null == autoArchived ? _self.autoArchived : autoArchived // ignore: cast_nullable_to_non_nullable
as bool,lotNumber: freezed == lotNumber ? _self.lotNumber : lotNumber // ignore: cast_nullable_to_non_nullable
as String?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String,filament: freezed == filament ? _self.filament : filament // ignore: cast_nullable_to_non_nullable
as FilamentOut?,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,volumeTotal: freezed == volumeTotal ? _self.volumeTotal : volumeTotal // ignore: cast_nullable_to_non_nullable
as double?,volumeUsed: freezed == volumeUsed ? _self.volumeUsed : volumeUsed // ignore: cast_nullable_to_non_nullable
as double?,volumeRemaining: freezed == volumeRemaining ? _self.volumeRemaining : volumeRemaining // ignore: cast_nullable_to_non_nullable
as double?,emptySpoolWeight: freezed == emptySpoolWeight ? _self.emptySpoolWeight : emptySpoolWeight // ignore: cast_nullable_to_non_nullable
as double?,firstUsedAt: freezed == firstUsedAt ? _self.firstUsedAt : firstUsedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastUsedAt: freezed == lastUsedAt ? _self.lastUsedAt : lastUsedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,extraFields: null == extraFields ? _self._extraFields : extraFields // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of SpoolOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FilamentOutCopyWith<$Res>? get filament {
    if (_self.filament == null) {
    return null;
  }

  return $FilamentOutCopyWith<$Res>(_self.filament!, (value) {
    return _then(_self.copyWith(filament: value));
  });
}
}


/// @nodoc
mixin _$SpoolQuery {

 bool? get archived;
/// Create a copy of SpoolQuery
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpoolQueryCopyWith<SpoolQuery> get copyWith => _$SpoolQueryCopyWithImpl<SpoolQuery>(this as SpoolQuery, _$identity);

  /// Serializes this SpoolQuery to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SpoolQuery;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpoolQuery&&(identical(other.archived, _this.archived) || other.archived == _this.archived));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SpoolQuery;
  return Object.hash(runtimeType,_this.archived);
}

@override
String toString() {
  final _this = this as SpoolQuery;
  return 'SpoolQuery(archived: ${_this.archived})';
}


}

/// @nodoc
abstract mixin class $SpoolQueryCopyWith<$Res>  {
  factory $SpoolQueryCopyWith(SpoolQuery value, $Res Function(SpoolQuery) _then) = _$SpoolQueryCopyWithImpl;
@useResult
$Res call({
 bool? archived
});




}
/// @nodoc
class _$SpoolQueryCopyWithImpl<$Res>
    implements $SpoolQueryCopyWith<$Res> {
  _$SpoolQueryCopyWithImpl(this._self, this._then);

  final SpoolQuery _self;
  final $Res Function(SpoolQuery) _then;

/// Create a copy of SpoolQuery
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? archived = freezed,}) {
  return _then(SpoolQuery(
archived: freezed == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [SpoolQuery].
extension SpoolQueryPatterns on SpoolQuery {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpoolQuery value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpoolQuery() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpoolQuery value)  $default,){
final _that = this;
switch (_that) {
case _SpoolQuery():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpoolQuery value)?  $default,){
final _that = this;
switch (_that) {
case _SpoolQuery() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? archived)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpoolQuery() when $default != null:
return $default(_that.archived);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? archived)  $default,) {final _that = this;
switch (_that) {
case _SpoolQuery():
return $default(_that.archived);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? archived)?  $default,) {final _that = this;
switch (_that) {
case _SpoolQuery() when $default != null:
return $default(_that.archived);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SpoolQuery extends SpoolQuery {
  const _SpoolQuery({this.archived}): super._();
  factory _SpoolQuery.fromJson(Map<String, dynamic> json) => _$SpoolQueryFromJson(json);

@override final  bool? archived;

/// Create a copy of SpoolQuery
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpoolQueryCopyWith<_SpoolQuery> get copyWith => __$SpoolQueryCopyWithImpl<_SpoolQuery>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SpoolQueryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpoolQuery&&(identical(other.archived, archived) || other.archived == archived));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,archived);
}

@override
String toString() {
    return 'SpoolQuery(archived: $archived)';
}


}

/// @nodoc
abstract mixin class _$SpoolQueryCopyWith<$Res> implements $SpoolQueryCopyWith<$Res> {
  factory _$SpoolQueryCopyWith(_SpoolQuery value, $Res Function(_SpoolQuery) _then) = __$SpoolQueryCopyWithImpl;
@override @useResult
$Res call({
 bool? archived
});




}
/// @nodoc
class __$SpoolQueryCopyWithImpl<$Res>
    implements _$SpoolQueryCopyWith<$Res> {
  __$SpoolQueryCopyWithImpl(this._self, this._then);

  final _SpoolQuery _self;
  final $Res Function(_SpoolQuery) _then;

/// Create a copy of SpoolQuery
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? archived = freezed,}) {
  return _then(_SpoolQuery(
archived: freezed == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$WeightAdjustment {

@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get weightUsed;
/// Create a copy of WeightAdjustment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeightAdjustmentCopyWith<WeightAdjustment> get copyWith => _$WeightAdjustmentCopyWithImpl<WeightAdjustment>(this as WeightAdjustment, _$identity);

  /// Serializes this WeightAdjustment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WeightAdjustment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeightAdjustment&&(identical(other.weightUsed, _this.weightUsed) || other.weightUsed == _this.weightUsed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WeightAdjustment;
  return Object.hash(runtimeType,_this.weightUsed);
}

@override
String toString() {
  final _this = this as WeightAdjustment;
  return 'WeightAdjustment(weightUsed: ${_this.weightUsed})';
}


}

/// @nodoc
abstract mixin class $WeightAdjustmentCopyWith<$Res>  {
  factory $WeightAdjustmentCopyWith(WeightAdjustment value, $Res Function(WeightAdjustment) _then) = _$WeightAdjustmentCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double weightUsed
});




}
/// @nodoc
class _$WeightAdjustmentCopyWithImpl<$Res>
    implements $WeightAdjustmentCopyWith<$Res> {
  _$WeightAdjustmentCopyWithImpl(this._self, this._then);

  final WeightAdjustment _self;
  final $Res Function(WeightAdjustment) _then;

/// Create a copy of WeightAdjustment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? weightUsed = null,}) {
  return _then(WeightAdjustment(
weightUsed: null == weightUsed ? _self.weightUsed : weightUsed // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [WeightAdjustment].
extension WeightAdjustmentPatterns on WeightAdjustment {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WeightAdjustment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WeightAdjustment() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WeightAdjustment value)  $default,){
final _that = this;
switch (_that) {
case _WeightAdjustment():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WeightAdjustment value)?  $default,){
final _that = this;
switch (_that) {
case _WeightAdjustment() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightUsed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WeightAdjustment() when $default != null:
return $default(_that.weightUsed);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightUsed)  $default,) {final _that = this;
switch (_that) {
case _WeightAdjustment():
return $default(_that.weightUsed);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightUsed)?  $default,) {final _that = this;
switch (_that) {
case _WeightAdjustment() when $default != null:
return $default(_that.weightUsed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WeightAdjustment implements WeightAdjustment {
  const _WeightAdjustment({@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) required this.weightUsed});
  factory _WeightAdjustment.fromJson(Map<String, dynamic> json) => _$WeightAdjustmentFromJson(json);

@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double weightUsed;

/// Create a copy of WeightAdjustment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeightAdjustmentCopyWith<_WeightAdjustment> get copyWith => __$WeightAdjustmentCopyWithImpl<_WeightAdjustment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WeightAdjustmentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeightAdjustment&&(identical(other.weightUsed, weightUsed) || other.weightUsed == weightUsed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,weightUsed);
}

@override
String toString() {
    return 'WeightAdjustment(weightUsed: $weightUsed)';
}


}

/// @nodoc
abstract mixin class _$WeightAdjustmentCopyWith<$Res> implements $WeightAdjustmentCopyWith<$Res> {
  factory _$WeightAdjustmentCopyWith(_WeightAdjustment value, $Res Function(_WeightAdjustment) _then) = __$WeightAdjustmentCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double weightUsed
});




}
/// @nodoc
class __$WeightAdjustmentCopyWithImpl<$Res>
    implements _$WeightAdjustmentCopyWith<$Res> {
  __$WeightAdjustmentCopyWithImpl(this._self, this._then);

  final _WeightAdjustment _self;
  final $Res Function(_WeightAdjustment) _then;

/// Create a copy of WeightAdjustment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? weightUsed = null,}) {
  return _then(_WeightAdjustment(
weightUsed: null == weightUsed ? _self.weightUsed : weightUsed // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$SpoolUseRequest {

@JsonKey(name: 'useWeightG', includeIfNull: false, fromJson: _doubleFromJson, toJson: _nullableDoubleToJson) double? get useWeightG;@JsonKey(name: 'useLengthMm', includeIfNull: false, fromJson: _doubleFromJson, toJson: _nullableDoubleToJson) double? get useLengthMm;
/// Create a copy of SpoolUseRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpoolUseRequestCopyWith<SpoolUseRequest> get copyWith => _$SpoolUseRequestCopyWithImpl<SpoolUseRequest>(this as SpoolUseRequest, _$identity);

  /// Serializes this SpoolUseRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SpoolUseRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpoolUseRequest&&(identical(other.useWeightG, _this.useWeightG) || other.useWeightG == _this.useWeightG)&&(identical(other.useLengthMm, _this.useLengthMm) || other.useLengthMm == _this.useLengthMm));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SpoolUseRequest;
  return Object.hash(runtimeType,_this.useWeightG,_this.useLengthMm);
}

@override
String toString() {
  final _this = this as SpoolUseRequest;
  return 'SpoolUseRequest(useWeightG: ${_this.useWeightG}, useLengthMm: ${_this.useLengthMm})';
}


}

/// @nodoc
abstract mixin class $SpoolUseRequestCopyWith<$Res>  {
  factory $SpoolUseRequestCopyWith(SpoolUseRequest value, $Res Function(SpoolUseRequest) _then) = _$SpoolUseRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'useWeightG', includeIfNull: false, fromJson: _doubleFromJson, toJson: _nullableDoubleToJson) double? useWeightG,@JsonKey(name: 'useLengthMm', includeIfNull: false, fromJson: _doubleFromJson, toJson: _nullableDoubleToJson) double? useLengthMm
});




}
/// @nodoc
class _$SpoolUseRequestCopyWithImpl<$Res>
    implements $SpoolUseRequestCopyWith<$Res> {
  _$SpoolUseRequestCopyWithImpl(this._self, this._then);

  final SpoolUseRequest _self;
  final $Res Function(SpoolUseRequest) _then;

/// Create a copy of SpoolUseRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? useWeightG = freezed,Object? useLengthMm = freezed,}) {
  return _then(SpoolUseRequest(
useWeightG: freezed == useWeightG ? _self.useWeightG : useWeightG // ignore: cast_nullable_to_non_nullable
as double?,useLengthMm: freezed == useLengthMm ? _self.useLengthMm : useLengthMm // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [SpoolUseRequest].
extension SpoolUseRequestPatterns on SpoolUseRequest {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpoolUseRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpoolUseRequest() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpoolUseRequest value)  $default,){
final _that = this;
switch (_that) {
case _SpoolUseRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpoolUseRequest value)?  $default,){
final _that = this;
switch (_that) {
case _SpoolUseRequest() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'useWeightG', includeIfNull: false, fromJson: _doubleFromJson, toJson: _nullableDoubleToJson)  double? useWeightG, @JsonKey(name: 'useLengthMm', includeIfNull: false, fromJson: _doubleFromJson, toJson: _nullableDoubleToJson)  double? useLengthMm)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpoolUseRequest() when $default != null:
return $default(_that.useWeightG,_that.useLengthMm);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'useWeightG', includeIfNull: false, fromJson: _doubleFromJson, toJson: _nullableDoubleToJson)  double? useWeightG, @JsonKey(name: 'useLengthMm', includeIfNull: false, fromJson: _doubleFromJson, toJson: _nullableDoubleToJson)  double? useLengthMm)  $default,) {final _that = this;
switch (_that) {
case _SpoolUseRequest():
return $default(_that.useWeightG,_that.useLengthMm);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'useWeightG', includeIfNull: false, fromJson: _doubleFromJson, toJson: _nullableDoubleToJson)  double? useWeightG, @JsonKey(name: 'useLengthMm', includeIfNull: false, fromJson: _doubleFromJson, toJson: _nullableDoubleToJson)  double? useLengthMm)?  $default,) {final _that = this;
switch (_that) {
case _SpoolUseRequest() when $default != null:
return $default(_that.useWeightG,_that.useLengthMm);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SpoolUseRequest implements SpoolUseRequest {
  const _SpoolUseRequest({@JsonKey(name: 'useWeightG', includeIfNull: false, fromJson: _doubleFromJson, toJson: _nullableDoubleToJson) this.useWeightG, @JsonKey(name: 'useLengthMm', includeIfNull: false, fromJson: _doubleFromJson, toJson: _nullableDoubleToJson) this.useLengthMm});
  factory _SpoolUseRequest.fromJson(Map<String, dynamic> json) => _$SpoolUseRequestFromJson(json);

@override@JsonKey(name: 'useWeightG', includeIfNull: false, fromJson: _doubleFromJson, toJson: _nullableDoubleToJson) final  double? useWeightG;
@override@JsonKey(name: 'useLengthMm', includeIfNull: false, fromJson: _doubleFromJson, toJson: _nullableDoubleToJson) final  double? useLengthMm;

/// Create a copy of SpoolUseRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpoolUseRequestCopyWith<_SpoolUseRequest> get copyWith => __$SpoolUseRequestCopyWithImpl<_SpoolUseRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SpoolUseRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpoolUseRequest&&(identical(other.useWeightG, useWeightG) || other.useWeightG == useWeightG)&&(identical(other.useLengthMm, useLengthMm) || other.useLengthMm == useLengthMm));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,useWeightG,useLengthMm);
}

@override
String toString() {
    return 'SpoolUseRequest(useWeightG: $useWeightG, useLengthMm: $useLengthMm)';
}


}

/// @nodoc
abstract mixin class _$SpoolUseRequestCopyWith<$Res> implements $SpoolUseRequestCopyWith<$Res> {
  factory _$SpoolUseRequestCopyWith(_SpoolUseRequest value, $Res Function(_SpoolUseRequest) _then) = __$SpoolUseRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'useWeightG', includeIfNull: false, fromJson: _doubleFromJson, toJson: _nullableDoubleToJson) double? useWeightG,@JsonKey(name: 'useLengthMm', includeIfNull: false, fromJson: _doubleFromJson, toJson: _nullableDoubleToJson) double? useLengthMm
});




}
/// @nodoc
class __$SpoolUseRequestCopyWithImpl<$Res>
    implements _$SpoolUseRequestCopyWith<$Res> {
  __$SpoolUseRequestCopyWithImpl(this._self, this._then);

  final _SpoolUseRequest _self;
  final $Res Function(_SpoolUseRequest) _then;

/// Create a copy of SpoolUseRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? useWeightG = freezed,Object? useLengthMm = freezed,}) {
  return _then(_SpoolUseRequest(
useWeightG: freezed == useWeightG ? _self.useWeightG : useWeightG // ignore: cast_nullable_to_non_nullable
as double?,useLengthMm: freezed == useLengthMm ? _self.useLengthMm : useLengthMm // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$SpoolMeasureRequest {

@JsonKey(name: 'grossWeightG', fromJson: _doubleFromJson, toJson: _doubleToJson) double get grossWeightG;
/// Create a copy of SpoolMeasureRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpoolMeasureRequestCopyWith<SpoolMeasureRequest> get copyWith => _$SpoolMeasureRequestCopyWithImpl<SpoolMeasureRequest>(this as SpoolMeasureRequest, _$identity);

  /// Serializes this SpoolMeasureRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SpoolMeasureRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpoolMeasureRequest&&(identical(other.grossWeightG, _this.grossWeightG) || other.grossWeightG == _this.grossWeightG));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SpoolMeasureRequest;
  return Object.hash(runtimeType,_this.grossWeightG);
}

@override
String toString() {
  final _this = this as SpoolMeasureRequest;
  return 'SpoolMeasureRequest(grossWeightG: ${_this.grossWeightG})';
}


}

/// @nodoc
abstract mixin class $SpoolMeasureRequestCopyWith<$Res>  {
  factory $SpoolMeasureRequestCopyWith(SpoolMeasureRequest value, $Res Function(SpoolMeasureRequest) _then) = _$SpoolMeasureRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'grossWeightG', fromJson: _doubleFromJson, toJson: _doubleToJson) double grossWeightG
});




}
/// @nodoc
class _$SpoolMeasureRequestCopyWithImpl<$Res>
    implements $SpoolMeasureRequestCopyWith<$Res> {
  _$SpoolMeasureRequestCopyWithImpl(this._self, this._then);

  final SpoolMeasureRequest _self;
  final $Res Function(SpoolMeasureRequest) _then;

/// Create a copy of SpoolMeasureRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? grossWeightG = null,}) {
  return _then(SpoolMeasureRequest(
grossWeightG: null == grossWeightG ? _self.grossWeightG : grossWeightG // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [SpoolMeasureRequest].
extension SpoolMeasureRequestPatterns on SpoolMeasureRequest {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpoolMeasureRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpoolMeasureRequest() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpoolMeasureRequest value)  $default,){
final _that = this;
switch (_that) {
case _SpoolMeasureRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpoolMeasureRequest value)?  $default,){
final _that = this;
switch (_that) {
case _SpoolMeasureRequest() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'grossWeightG', fromJson: _doubleFromJson, toJson: _doubleToJson)  double grossWeightG)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpoolMeasureRequest() when $default != null:
return $default(_that.grossWeightG);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'grossWeightG', fromJson: _doubleFromJson, toJson: _doubleToJson)  double grossWeightG)  $default,) {final _that = this;
switch (_that) {
case _SpoolMeasureRequest():
return $default(_that.grossWeightG);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'grossWeightG', fromJson: _doubleFromJson, toJson: _doubleToJson)  double grossWeightG)?  $default,) {final _that = this;
switch (_that) {
case _SpoolMeasureRequest() when $default != null:
return $default(_that.grossWeightG);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SpoolMeasureRequest implements SpoolMeasureRequest {
  const _SpoolMeasureRequest({@JsonKey(name: 'grossWeightG', fromJson: _doubleFromJson, toJson: _doubleToJson) required this.grossWeightG});
  factory _SpoolMeasureRequest.fromJson(Map<String, dynamic> json) => _$SpoolMeasureRequestFromJson(json);

@override@JsonKey(name: 'grossWeightG', fromJson: _doubleFromJson, toJson: _doubleToJson) final  double grossWeightG;

/// Create a copy of SpoolMeasureRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpoolMeasureRequestCopyWith<_SpoolMeasureRequest> get copyWith => __$SpoolMeasureRequestCopyWithImpl<_SpoolMeasureRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SpoolMeasureRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpoolMeasureRequest&&(identical(other.grossWeightG, grossWeightG) || other.grossWeightG == grossWeightG));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,grossWeightG);
}

@override
String toString() {
    return 'SpoolMeasureRequest(grossWeightG: $grossWeightG)';
}


}

/// @nodoc
abstract mixin class _$SpoolMeasureRequestCopyWith<$Res> implements $SpoolMeasureRequestCopyWith<$Res> {
  factory _$SpoolMeasureRequestCopyWith(_SpoolMeasureRequest value, $Res Function(_SpoolMeasureRequest) _then) = __$SpoolMeasureRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'grossWeightG', fromJson: _doubleFromJson, toJson: _doubleToJson) double grossWeightG
});




}
/// @nodoc
class __$SpoolMeasureRequestCopyWithImpl<$Res>
    implements _$SpoolMeasureRequestCopyWith<$Res> {
  __$SpoolMeasureRequestCopyWithImpl(this._self, this._then);

  final _SpoolMeasureRequest _self;
  final $Res Function(_SpoolMeasureRequest) _then;

/// Create a copy of SpoolMeasureRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? grossWeightG = null,}) {
  return _then(_SpoolMeasureRequest(
grossWeightG: null == grossWeightG ? _self.grossWeightG : grossWeightG // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$PrintJobCreate {

 String get name;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get weightUsed; int get durationMins; String get status;@JsonKey(toJson: apiDateTime) DateTime get printedAt; String get printerName; String get notes; String get source;@JsonKey(includeIfNull: false) String? get moonrakerJobId;@JsonKey(includeIfNull: false) String? get printerId;
/// Create a copy of PrintJobCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrintJobCreateCopyWith<PrintJobCreate> get copyWith => _$PrintJobCreateCopyWithImpl<PrintJobCreate>(this as PrintJobCreate, _$identity);

  /// Serializes this PrintJobCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PrintJobCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PrintJobCreate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.weightUsed, _this.weightUsed) || other.weightUsed == _this.weightUsed)&&(identical(other.durationMins, _this.durationMins) || other.durationMins == _this.durationMins)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.printedAt, _this.printedAt) || other.printedAt == _this.printedAt)&&(identical(other.printerName, _this.printerName) || other.printerName == _this.printerName)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.moonrakerJobId, _this.moonrakerJobId) || other.moonrakerJobId == _this.moonrakerJobId)&&(identical(other.printerId, _this.printerId) || other.printerId == _this.printerId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PrintJobCreate;
  return Object.hash(runtimeType,_this.name,_this.weightUsed,_this.durationMins,_this.status,_this.printedAt,_this.printerName,_this.notes,_this.source,_this.moonrakerJobId,_this.printerId);
}

@override
String toString() {
  final _this = this as PrintJobCreate;
  return 'PrintJobCreate(name: ${_this.name}, weightUsed: ${_this.weightUsed}, durationMins: ${_this.durationMins}, status: ${_this.status}, printedAt: ${_this.printedAt}, printerName: ${_this.printerName}, notes: ${_this.notes}, source: ${_this.source}, moonrakerJobId: ${_this.moonrakerJobId}, printerId: ${_this.printerId})';
}


}

/// @nodoc
abstract mixin class $PrintJobCreateCopyWith<$Res>  {
  factory $PrintJobCreateCopyWith(PrintJobCreate value, $Res Function(PrintJobCreate) _then) = _$PrintJobCreateCopyWithImpl;
@useResult
$Res call({
 String name,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double weightUsed, int durationMins, String status,@JsonKey(toJson: apiDateTime) DateTime printedAt, String printerName, String notes, String source,@JsonKey(includeIfNull: false) String? moonrakerJobId,@JsonKey(includeIfNull: false) String? printerId
});




}
/// @nodoc
class _$PrintJobCreateCopyWithImpl<$Res>
    implements $PrintJobCreateCopyWith<$Res> {
  _$PrintJobCreateCopyWithImpl(this._self, this._then);

  final PrintJobCreate _self;
  final $Res Function(PrintJobCreate) _then;

/// Create a copy of PrintJobCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? weightUsed = null,Object? durationMins = null,Object? status = null,Object? printedAt = null,Object? printerName = null,Object? notes = null,Object? source = null,Object? moonrakerJobId = freezed,Object? printerId = freezed,}) {
  return _then(PrintJobCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,weightUsed: null == weightUsed ? _self.weightUsed : weightUsed // ignore: cast_nullable_to_non_nullable
as double,durationMins: null == durationMins ? _self.durationMins : durationMins // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,printedAt: null == printedAt ? _self.printedAt : printedAt // ignore: cast_nullable_to_non_nullable
as DateTime,printerName: null == printerName ? _self.printerName : printerName // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,moonrakerJobId: freezed == moonrakerJobId ? _self.moonrakerJobId : moonrakerJobId // ignore: cast_nullable_to_non_nullable
as String?,printerId: freezed == printerId ? _self.printerId : printerId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PrintJobCreate].
extension PrintJobCreatePatterns on PrintJobCreate {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PrintJobCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PrintJobCreate() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PrintJobCreate value)  $default,){
final _that = this;
switch (_that) {
case _PrintJobCreate():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PrintJobCreate value)?  $default,){
final _that = this;
switch (_that) {
case _PrintJobCreate() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightUsed,  int durationMins,  String status, @JsonKey(toJson: apiDateTime)  DateTime printedAt,  String printerName,  String notes,  String source, @JsonKey(includeIfNull: false)  String? moonrakerJobId, @JsonKey(includeIfNull: false)  String? printerId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PrintJobCreate() when $default != null:
return $default(_that.name,_that.weightUsed,_that.durationMins,_that.status,_that.printedAt,_that.printerName,_that.notes,_that.source,_that.moonrakerJobId,_that.printerId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightUsed,  int durationMins,  String status, @JsonKey(toJson: apiDateTime)  DateTime printedAt,  String printerName,  String notes,  String source, @JsonKey(includeIfNull: false)  String? moonrakerJobId, @JsonKey(includeIfNull: false)  String? printerId)  $default,) {final _that = this;
switch (_that) {
case _PrintJobCreate():
return $default(_that.name,_that.weightUsed,_that.durationMins,_that.status,_that.printedAt,_that.printerName,_that.notes,_that.source,_that.moonrakerJobId,_that.printerId);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightUsed,  int durationMins,  String status, @JsonKey(toJson: apiDateTime)  DateTime printedAt,  String printerName,  String notes,  String source, @JsonKey(includeIfNull: false)  String? moonrakerJobId, @JsonKey(includeIfNull: false)  String? printerId)?  $default,) {final _that = this;
switch (_that) {
case _PrintJobCreate() when $default != null:
return $default(_that.name,_that.weightUsed,_that.durationMins,_that.status,_that.printedAt,_that.printerName,_that.notes,_that.source,_that.moonrakerJobId,_that.printerId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PrintJobCreate implements PrintJobCreate {
  const _PrintJobCreate({required this.name, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) required this.weightUsed, this.durationMins = 0, this.status = 'completed', @JsonKey(toJson: apiDateTime) required this.printedAt, this.printerName = '', this.notes = '', this.source = 'manual', @JsonKey(includeIfNull: false) this.moonrakerJobId, @JsonKey(includeIfNull: false) this.printerId});
  factory _PrintJobCreate.fromJson(Map<String, dynamic> json) => _$PrintJobCreateFromJson(json);

@override final  String name;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double weightUsed;
@override@JsonKey() final  int durationMins;
@override@JsonKey() final  String status;
@override@JsonKey(toJson: apiDateTime) final  DateTime printedAt;
@override@JsonKey() final  String printerName;
@override@JsonKey() final  String notes;
@override@JsonKey() final  String source;
@override@JsonKey(includeIfNull: false) final  String? moonrakerJobId;
@override@JsonKey(includeIfNull: false) final  String? printerId;

/// Create a copy of PrintJobCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrintJobCreateCopyWith<_PrintJobCreate> get copyWith => __$PrintJobCreateCopyWithImpl<_PrintJobCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PrintJobCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PrintJobCreate&&(identical(other.name, name) || other.name == name)&&(identical(other.weightUsed, weightUsed) || other.weightUsed == weightUsed)&&(identical(other.durationMins, durationMins) || other.durationMins == durationMins)&&(identical(other.status, status) || other.status == status)&&(identical(other.printedAt, printedAt) || other.printedAt == printedAt)&&(identical(other.printerName, printerName) || other.printerName == printerName)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.source, source) || other.source == source)&&(identical(other.moonrakerJobId, moonrakerJobId) || other.moonrakerJobId == moonrakerJobId)&&(identical(other.printerId, printerId) || other.printerId == printerId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,weightUsed,durationMins,status,printedAt,printerName,notes,source,moonrakerJobId,printerId);
}

@override
String toString() {
    return 'PrintJobCreate(name: $name, weightUsed: $weightUsed, durationMins: $durationMins, status: $status, printedAt: $printedAt, printerName: $printerName, notes: $notes, source: $source, moonrakerJobId: $moonrakerJobId, printerId: $printerId)';
}


}

/// @nodoc
abstract mixin class _$PrintJobCreateCopyWith<$Res> implements $PrintJobCreateCopyWith<$Res> {
  factory _$PrintJobCreateCopyWith(_PrintJobCreate value, $Res Function(_PrintJobCreate) _then) = __$PrintJobCreateCopyWithImpl;
@override @useResult
$Res call({
 String name,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double weightUsed, int durationMins, String status,@JsonKey(toJson: apiDateTime) DateTime printedAt, String printerName, String notes, String source,@JsonKey(includeIfNull: false) String? moonrakerJobId,@JsonKey(includeIfNull: false) String? printerId
});




}
/// @nodoc
class __$PrintJobCreateCopyWithImpl<$Res>
    implements _$PrintJobCreateCopyWith<$Res> {
  __$PrintJobCreateCopyWithImpl(this._self, this._then);

  final _PrintJobCreate _self;
  final $Res Function(_PrintJobCreate) _then;

/// Create a copy of PrintJobCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? weightUsed = null,Object? durationMins = null,Object? status = null,Object? printedAt = null,Object? printerName = null,Object? notes = null,Object? source = null,Object? moonrakerJobId = freezed,Object? printerId = freezed,}) {
  return _then(_PrintJobCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,weightUsed: null == weightUsed ? _self.weightUsed : weightUsed // ignore: cast_nullable_to_non_nullable
as double,durationMins: null == durationMins ? _self.durationMins : durationMins // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,printedAt: null == printedAt ? _self.printedAt : printedAt // ignore: cast_nullable_to_non_nullable
as DateTime,printerName: null == printerName ? _self.printerName : printerName // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,moonrakerJobId: freezed == moonrakerJobId ? _self.moonrakerJobId : moonrakerJobId // ignore: cast_nullable_to_non_nullable
as String?,printerId: freezed == printerId ? _self.printerId : printerId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PrintJobUpdate {

@JsonKey(includeIfNull: false) String? get name;@JsonKey(includeIfNull: false) double? get weightUsed;@JsonKey(includeIfNull: false) String? get printerId;@JsonKey(includeIfNull: false) int? get durationMins;@JsonKey(includeIfNull: false) String? get status;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull, includeIfNull: false) DateTime? get printedAt;@JsonKey(includeIfNull: false) String? get printerName;@JsonKey(includeIfNull: false) String? get notes;
/// Create a copy of PrintJobUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrintJobUpdateCopyWith<PrintJobUpdate> get copyWith => _$PrintJobUpdateCopyWithImpl<PrintJobUpdate>(this as PrintJobUpdate, _$identity);

  /// Serializes this PrintJobUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PrintJobUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PrintJobUpdate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.weightUsed, _this.weightUsed) || other.weightUsed == _this.weightUsed)&&(identical(other.printerId, _this.printerId) || other.printerId == _this.printerId)&&(identical(other.durationMins, _this.durationMins) || other.durationMins == _this.durationMins)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.printedAt, _this.printedAt) || other.printedAt == _this.printedAt)&&(identical(other.printerName, _this.printerName) || other.printerName == _this.printerName)&&(identical(other.notes, _this.notes) || other.notes == _this.notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PrintJobUpdate;
  return Object.hash(runtimeType,_this.name,_this.weightUsed,_this.printerId,_this.durationMins,_this.status,_this.printedAt,_this.printerName,_this.notes);
}

@override
String toString() {
  final _this = this as PrintJobUpdate;
  return 'PrintJobUpdate(name: ${_this.name}, weightUsed: ${_this.weightUsed}, printerId: ${_this.printerId}, durationMins: ${_this.durationMins}, status: ${_this.status}, printedAt: ${_this.printedAt}, printerName: ${_this.printerName}, notes: ${_this.notes})';
}


}

/// @nodoc
abstract mixin class $PrintJobUpdateCopyWith<$Res>  {
  factory $PrintJobUpdateCopyWith(PrintJobUpdate value, $Res Function(PrintJobUpdate) _then) = _$PrintJobUpdateCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeIfNull: false) String? name,@JsonKey(includeIfNull: false) double? weightUsed,@JsonKey(includeIfNull: false) String? printerId,@JsonKey(includeIfNull: false) int? durationMins,@JsonKey(includeIfNull: false) String? status,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull, includeIfNull: false) DateTime? printedAt,@JsonKey(includeIfNull: false) String? printerName,@JsonKey(includeIfNull: false) String? notes
});




}
/// @nodoc
class _$PrintJobUpdateCopyWithImpl<$Res>
    implements $PrintJobUpdateCopyWith<$Res> {
  _$PrintJobUpdateCopyWithImpl(this._self, this._then);

  final PrintJobUpdate _self;
  final $Res Function(PrintJobUpdate) _then;

/// Create a copy of PrintJobUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? weightUsed = freezed,Object? printerId = freezed,Object? durationMins = freezed,Object? status = freezed,Object? printedAt = freezed,Object? printerName = freezed,Object? notes = freezed,}) {
  return _then(PrintJobUpdate(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,weightUsed: freezed == weightUsed ? _self.weightUsed : weightUsed // ignore: cast_nullable_to_non_nullable
as double?,printerId: freezed == printerId ? _self.printerId : printerId // ignore: cast_nullable_to_non_nullable
as String?,durationMins: freezed == durationMins ? _self.durationMins : durationMins // ignore: cast_nullable_to_non_nullable
as int?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,printedAt: freezed == printedAt ? _self.printedAt : printedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,printerName: freezed == printerName ? _self.printerName : printerName // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PrintJobUpdate].
extension PrintJobUpdatePatterns on PrintJobUpdate {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PrintJobUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PrintJobUpdate() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PrintJobUpdate value)  $default,){
final _that = this;
switch (_that) {
case _PrintJobUpdate():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PrintJobUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _PrintJobUpdate() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeIfNull: false)  String? name, @JsonKey(includeIfNull: false)  double? weightUsed, @JsonKey(includeIfNull: false)  String? printerId, @JsonKey(includeIfNull: false)  int? durationMins, @JsonKey(includeIfNull: false)  String? status, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull, includeIfNull: false)  DateTime? printedAt, @JsonKey(includeIfNull: false)  String? printerName, @JsonKey(includeIfNull: false)  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PrintJobUpdate() when $default != null:
return $default(_that.name,_that.weightUsed,_that.printerId,_that.durationMins,_that.status,_that.printedAt,_that.printerName,_that.notes);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeIfNull: false)  String? name, @JsonKey(includeIfNull: false)  double? weightUsed, @JsonKey(includeIfNull: false)  String? printerId, @JsonKey(includeIfNull: false)  int? durationMins, @JsonKey(includeIfNull: false)  String? status, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull, includeIfNull: false)  DateTime? printedAt, @JsonKey(includeIfNull: false)  String? printerName, @JsonKey(includeIfNull: false)  String? notes)  $default,) {final _that = this;
switch (_that) {
case _PrintJobUpdate():
return $default(_that.name,_that.weightUsed,_that.printerId,_that.durationMins,_that.status,_that.printedAt,_that.printerName,_that.notes);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeIfNull: false)  String? name, @JsonKey(includeIfNull: false)  double? weightUsed, @JsonKey(includeIfNull: false)  String? printerId, @JsonKey(includeIfNull: false)  int? durationMins, @JsonKey(includeIfNull: false)  String? status, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull, includeIfNull: false)  DateTime? printedAt, @JsonKey(includeIfNull: false)  String? printerName, @JsonKey(includeIfNull: false)  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _PrintJobUpdate() when $default != null:
return $default(_that.name,_that.weightUsed,_that.printerId,_that.durationMins,_that.status,_that.printedAt,_that.printerName,_that.notes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PrintJobUpdate implements PrintJobUpdate {
  const _PrintJobUpdate({@JsonKey(includeIfNull: false) this.name, @JsonKey(includeIfNull: false) this.weightUsed, @JsonKey(includeIfNull: false) this.printerId, @JsonKey(includeIfNull: false) this.durationMins, @JsonKey(includeIfNull: false) this.status, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull, includeIfNull: false) this.printedAt, @JsonKey(includeIfNull: false) this.printerName, @JsonKey(includeIfNull: false) this.notes});
  factory _PrintJobUpdate.fromJson(Map<String, dynamic> json) => _$PrintJobUpdateFromJson(json);

@override@JsonKey(includeIfNull: false) final  String? name;
@override@JsonKey(includeIfNull: false) final  double? weightUsed;
@override@JsonKey(includeIfNull: false) final  String? printerId;
@override@JsonKey(includeIfNull: false) final  int? durationMins;
@override@JsonKey(includeIfNull: false) final  String? status;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull, includeIfNull: false) final  DateTime? printedAt;
@override@JsonKey(includeIfNull: false) final  String? printerName;
@override@JsonKey(includeIfNull: false) final  String? notes;

/// Create a copy of PrintJobUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrintJobUpdateCopyWith<_PrintJobUpdate> get copyWith => __$PrintJobUpdateCopyWithImpl<_PrintJobUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PrintJobUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PrintJobUpdate&&(identical(other.name, name) || other.name == name)&&(identical(other.weightUsed, weightUsed) || other.weightUsed == weightUsed)&&(identical(other.printerId, printerId) || other.printerId == printerId)&&(identical(other.durationMins, durationMins) || other.durationMins == durationMins)&&(identical(other.status, status) || other.status == status)&&(identical(other.printedAt, printedAt) || other.printedAt == printedAt)&&(identical(other.printerName, printerName) || other.printerName == printerName)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,weightUsed,printerId,durationMins,status,printedAt,printerName,notes);
}

@override
String toString() {
    return 'PrintJobUpdate(name: $name, weightUsed: $weightUsed, printerId: $printerId, durationMins: $durationMins, status: $status, printedAt: $printedAt, printerName: $printerName, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$PrintJobUpdateCopyWith<$Res> implements $PrintJobUpdateCopyWith<$Res> {
  factory _$PrintJobUpdateCopyWith(_PrintJobUpdate value, $Res Function(_PrintJobUpdate) _then) = __$PrintJobUpdateCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeIfNull: false) String? name,@JsonKey(includeIfNull: false) double? weightUsed,@JsonKey(includeIfNull: false) String? printerId,@JsonKey(includeIfNull: false) int? durationMins,@JsonKey(includeIfNull: false) String? status,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull, includeIfNull: false) DateTime? printedAt,@JsonKey(includeIfNull: false) String? printerName,@JsonKey(includeIfNull: false) String? notes
});




}
/// @nodoc
class __$PrintJobUpdateCopyWithImpl<$Res>
    implements _$PrintJobUpdateCopyWith<$Res> {
  __$PrintJobUpdateCopyWithImpl(this._self, this._then);

  final _PrintJobUpdate _self;
  final $Res Function(_PrintJobUpdate) _then;

/// Create a copy of PrintJobUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? weightUsed = freezed,Object? printerId = freezed,Object? durationMins = freezed,Object? status = freezed,Object? printedAt = freezed,Object? printerName = freezed,Object? notes = freezed,}) {
  return _then(_PrintJobUpdate(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,weightUsed: freezed == weightUsed ? _self.weightUsed : weightUsed // ignore: cast_nullable_to_non_nullable
as double?,printerId: freezed == printerId ? _self.printerId : printerId // ignore: cast_nullable_to_non_nullable
as String?,durationMins: freezed == durationMins ? _self.durationMins : durationMins // ignore: cast_nullable_to_non_nullable
as int?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,printedAt: freezed == printedAt ? _self.printedAt : printedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,printerName: freezed == printerName ? _self.printerName : printerName // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PrintJobOut {

 String get id; String get name;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get weightUsed; int get durationMins; String get status;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get printedAt; String get printerName; String get notes; String get spoolId; String get source; String? get moonrakerJobId; String? get printerId;/// Non-null while an auto-charged job awaits the user's review. Free
/// text from the server: display it, never switch on it.
 String? get reviewReason;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt;
/// Create a copy of PrintJobOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrintJobOutCopyWith<PrintJobOut> get copyWith => _$PrintJobOutCopyWithImpl<PrintJobOut>(this as PrintJobOut, _$identity);

  /// Serializes this PrintJobOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PrintJobOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PrintJobOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.weightUsed, _this.weightUsed) || other.weightUsed == _this.weightUsed)&&(identical(other.durationMins, _this.durationMins) || other.durationMins == _this.durationMins)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.printedAt, _this.printedAt) || other.printedAt == _this.printedAt)&&(identical(other.printerName, _this.printerName) || other.printerName == _this.printerName)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.spoolId, _this.spoolId) || other.spoolId == _this.spoolId)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.moonrakerJobId, _this.moonrakerJobId) || other.moonrakerJobId == _this.moonrakerJobId)&&(identical(other.printerId, _this.printerId) || other.printerId == _this.printerId)&&(identical(other.reviewReason, _this.reviewReason) || other.reviewReason == _this.reviewReason)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PrintJobOut;
  return Object.hash(runtimeType,_this.id,_this.name,_this.weightUsed,_this.durationMins,_this.status,_this.printedAt,_this.printerName,_this.notes,_this.spoolId,_this.source,_this.moonrakerJobId,_this.printerId,_this.reviewReason,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as PrintJobOut;
  return 'PrintJobOut(id: ${_this.id}, name: ${_this.name}, weightUsed: ${_this.weightUsed}, durationMins: ${_this.durationMins}, status: ${_this.status}, printedAt: ${_this.printedAt}, printerName: ${_this.printerName}, notes: ${_this.notes}, spoolId: ${_this.spoolId}, source: ${_this.source}, moonrakerJobId: ${_this.moonrakerJobId}, printerId: ${_this.printerId}, reviewReason: ${_this.reviewReason}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $PrintJobOutCopyWith<$Res>  {
  factory $PrintJobOutCopyWith(PrintJobOut value, $Res Function(PrintJobOut) _then) = _$PrintJobOutCopyWithImpl;
@useResult
$Res call({
 String id, String name,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double weightUsed, int durationMins, String status,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? printedAt, String printerName, String notes, String spoolId, String source, String? moonrakerJobId, String? printerId, String? reviewReason,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class _$PrintJobOutCopyWithImpl<$Res>
    implements $PrintJobOutCopyWith<$Res> {
  _$PrintJobOutCopyWithImpl(this._self, this._then);

  final PrintJobOut _self;
  final $Res Function(PrintJobOut) _then;

/// Create a copy of PrintJobOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? weightUsed = null,Object? durationMins = null,Object? status = null,Object? printedAt = freezed,Object? printerName = null,Object? notes = null,Object? spoolId = null,Object? source = null,Object? moonrakerJobId = freezed,Object? printerId = freezed,Object? reviewReason = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(PrintJobOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,weightUsed: null == weightUsed ? _self.weightUsed : weightUsed // ignore: cast_nullable_to_non_nullable
as double,durationMins: null == durationMins ? _self.durationMins : durationMins // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,printedAt: freezed == printedAt ? _self.printedAt : printedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,printerName: null == printerName ? _self.printerName : printerName // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,spoolId: null == spoolId ? _self.spoolId : spoolId // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,moonrakerJobId: freezed == moonrakerJobId ? _self.moonrakerJobId : moonrakerJobId // ignore: cast_nullable_to_non_nullable
as String?,printerId: freezed == printerId ? _self.printerId : printerId // ignore: cast_nullable_to_non_nullable
as String?,reviewReason: freezed == reviewReason ? _self.reviewReason : reviewReason // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [PrintJobOut].
extension PrintJobOutPatterns on PrintJobOut {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PrintJobOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PrintJobOut() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PrintJobOut value)  $default,){
final _that = this;
switch (_that) {
case _PrintJobOut():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PrintJobOut value)?  $default,){
final _that = this;
switch (_that) {
case _PrintJobOut() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightUsed,  int durationMins,  String status, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? printedAt,  String printerName,  String notes,  String spoolId,  String source,  String? moonrakerJobId,  String? printerId,  String? reviewReason, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PrintJobOut() when $default != null:
return $default(_that.id,_that.name,_that.weightUsed,_that.durationMins,_that.status,_that.printedAt,_that.printerName,_that.notes,_that.spoolId,_that.source,_that.moonrakerJobId,_that.printerId,_that.reviewReason,_that.createdAt,_that.updatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightUsed,  int durationMins,  String status, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? printedAt,  String printerName,  String notes,  String spoolId,  String source,  String? moonrakerJobId,  String? printerId,  String? reviewReason, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _PrintJobOut():
return $default(_that.id,_that.name,_that.weightUsed,_that.durationMins,_that.status,_that.printedAt,_that.printerName,_that.notes,_that.spoolId,_that.source,_that.moonrakerJobId,_that.printerId,_that.reviewReason,_that.createdAt,_that.updatedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightUsed,  int durationMins,  String status, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? printedAt,  String printerName,  String notes,  String spoolId,  String source,  String? moonrakerJobId,  String? printerId,  String? reviewReason, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _PrintJobOut() when $default != null:
return $default(_that.id,_that.name,_that.weightUsed,_that.durationMins,_that.status,_that.printedAt,_that.printerName,_that.notes,_that.spoolId,_that.source,_that.moonrakerJobId,_that.printerId,_that.reviewReason,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PrintJobOut implements PrintJobOut {
  const _PrintJobOut({required this.id, this.name = '', @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.weightUsed = 0, this.durationMins = 0, this.status = 'completed', @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.printedAt, this.printerName = '', this.notes = '', this.spoolId = '', this.source = 'manual', this.moonrakerJobId, this.printerId, this.reviewReason, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt});
  factory _PrintJobOut.fromJson(Map<String, dynamic> json) => _$PrintJobOutFromJson(json);

@override final  String id;
@override@JsonKey() final  String name;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double weightUsed;
@override@JsonKey() final  int durationMins;
@override@JsonKey() final  String status;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? printedAt;
@override@JsonKey() final  String printerName;
@override@JsonKey() final  String notes;
@override@JsonKey() final  String spoolId;
@override@JsonKey() final  String source;
@override final  String? moonrakerJobId;
@override final  String? printerId;
/// Non-null while an auto-charged job awaits the user's review. Free
/// text from the server: display it, never switch on it.
@override final  String? reviewReason;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;

/// Create a copy of PrintJobOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrintJobOutCopyWith<_PrintJobOut> get copyWith => __$PrintJobOutCopyWithImpl<_PrintJobOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PrintJobOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PrintJobOut&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.weightUsed, weightUsed) || other.weightUsed == weightUsed)&&(identical(other.durationMins, durationMins) || other.durationMins == durationMins)&&(identical(other.status, status) || other.status == status)&&(identical(other.printedAt, printedAt) || other.printedAt == printedAt)&&(identical(other.printerName, printerName) || other.printerName == printerName)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.spoolId, spoolId) || other.spoolId == spoolId)&&(identical(other.source, source) || other.source == source)&&(identical(other.moonrakerJobId, moonrakerJobId) || other.moonrakerJobId == moonrakerJobId)&&(identical(other.printerId, printerId) || other.printerId == printerId)&&(identical(other.reviewReason, reviewReason) || other.reviewReason == reviewReason)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,weightUsed,durationMins,status,printedAt,printerName,notes,spoolId,source,moonrakerJobId,printerId,reviewReason,createdAt,updatedAt);
}

@override
String toString() {
    return 'PrintJobOut(id: $id, name: $name, weightUsed: $weightUsed, durationMins: $durationMins, status: $status, printedAt: $printedAt, printerName: $printerName, notes: $notes, spoolId: $spoolId, source: $source, moonrakerJobId: $moonrakerJobId, printerId: $printerId, reviewReason: $reviewReason, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$PrintJobOutCopyWith<$Res> implements $PrintJobOutCopyWith<$Res> {
  factory _$PrintJobOutCopyWith(_PrintJobOut value, $Res Function(_PrintJobOut) _then) = __$PrintJobOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double weightUsed, int durationMins, String status,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? printedAt, String printerName, String notes, String spoolId, String source, String? moonrakerJobId, String? printerId, String? reviewReason,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class __$PrintJobOutCopyWithImpl<$Res>
    implements _$PrintJobOutCopyWith<$Res> {
  __$PrintJobOutCopyWithImpl(this._self, this._then);

  final _PrintJobOut _self;
  final $Res Function(_PrintJobOut) _then;

/// Create a copy of PrintJobOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? weightUsed = null,Object? durationMins = null,Object? status = null,Object? printedAt = freezed,Object? printerName = null,Object? notes = null,Object? spoolId = null,Object? source = null,Object? moonrakerJobId = freezed,Object? printerId = freezed,Object? reviewReason = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_PrintJobOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,weightUsed: null == weightUsed ? _self.weightUsed : weightUsed // ignore: cast_nullable_to_non_nullable
as double,durationMins: null == durationMins ? _self.durationMins : durationMins // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,printedAt: freezed == printedAt ? _self.printedAt : printedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,printerName: null == printerName ? _self.printerName : printerName // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,spoolId: null == spoolId ? _self.spoolId : spoolId // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,moonrakerJobId: freezed == moonrakerJobId ? _self.moonrakerJobId : moonrakerJobId // ignore: cast_nullable_to_non_nullable
as String?,printerId: freezed == printerId ? _self.printerId : printerId // ignore: cast_nullable_to_non_nullable
as String?,reviewReason: freezed == reviewReason ? _self.reviewReason : reviewReason // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$PrintingStats {

 int get totalJobs; int get completedJobs; int get failedJobs;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get totalWeight;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get successRate;
/// Create a copy of PrintingStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrintingStatsCopyWith<PrintingStats> get copyWith => _$PrintingStatsCopyWithImpl<PrintingStats>(this as PrintingStats, _$identity);

  /// Serializes this PrintingStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PrintingStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PrintingStats&&(identical(other.totalJobs, _this.totalJobs) || other.totalJobs == _this.totalJobs)&&(identical(other.completedJobs, _this.completedJobs) || other.completedJobs == _this.completedJobs)&&(identical(other.failedJobs, _this.failedJobs) || other.failedJobs == _this.failedJobs)&&(identical(other.totalWeight, _this.totalWeight) || other.totalWeight == _this.totalWeight)&&(identical(other.successRate, _this.successRate) || other.successRate == _this.successRate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PrintingStats;
  return Object.hash(runtimeType,_this.totalJobs,_this.completedJobs,_this.failedJobs,_this.totalWeight,_this.successRate);
}

@override
String toString() {
  final _this = this as PrintingStats;
  return 'PrintingStats(totalJobs: ${_this.totalJobs}, completedJobs: ${_this.completedJobs}, failedJobs: ${_this.failedJobs}, totalWeight: ${_this.totalWeight}, successRate: ${_this.successRate})';
}


}

/// @nodoc
abstract mixin class $PrintingStatsCopyWith<$Res>  {
  factory $PrintingStatsCopyWith(PrintingStats value, $Res Function(PrintingStats) _then) = _$PrintingStatsCopyWithImpl;
@useResult
$Res call({
 int totalJobs, int completedJobs, int failedJobs,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double totalWeight,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double successRate
});




}
/// @nodoc
class _$PrintingStatsCopyWithImpl<$Res>
    implements $PrintingStatsCopyWith<$Res> {
  _$PrintingStatsCopyWithImpl(this._self, this._then);

  final PrintingStats _self;
  final $Res Function(PrintingStats) _then;

/// Create a copy of PrintingStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalJobs = null,Object? completedJobs = null,Object? failedJobs = null,Object? totalWeight = null,Object? successRate = null,}) {
  return _then(PrintingStats(
totalJobs: null == totalJobs ? _self.totalJobs : totalJobs // ignore: cast_nullable_to_non_nullable
as int,completedJobs: null == completedJobs ? _self.completedJobs : completedJobs // ignore: cast_nullable_to_non_nullable
as int,failedJobs: null == failedJobs ? _self.failedJobs : failedJobs // ignore: cast_nullable_to_non_nullable
as int,totalWeight: null == totalWeight ? _self.totalWeight : totalWeight // ignore: cast_nullable_to_non_nullable
as double,successRate: null == successRate ? _self.successRate : successRate // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [PrintingStats].
extension PrintingStatsPatterns on PrintingStats {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PrintingStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PrintingStats() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PrintingStats value)  $default,){
final _that = this;
switch (_that) {
case _PrintingStats():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PrintingStats value)?  $default,){
final _that = this;
switch (_that) {
case _PrintingStats() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int totalJobs,  int completedJobs,  int failedJobs, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double totalWeight, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double successRate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PrintingStats() when $default != null:
return $default(_that.totalJobs,_that.completedJobs,_that.failedJobs,_that.totalWeight,_that.successRate);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int totalJobs,  int completedJobs,  int failedJobs, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double totalWeight, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double successRate)  $default,) {final _that = this;
switch (_that) {
case _PrintingStats():
return $default(_that.totalJobs,_that.completedJobs,_that.failedJobs,_that.totalWeight,_that.successRate);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int totalJobs,  int completedJobs,  int failedJobs, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double totalWeight, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double successRate)?  $default,) {final _that = this;
switch (_that) {
case _PrintingStats() when $default != null:
return $default(_that.totalJobs,_that.completedJobs,_that.failedJobs,_that.totalWeight,_that.successRate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PrintingStats implements PrintingStats {
  const _PrintingStats({this.totalJobs = 0, this.completedJobs = 0, this.failedJobs = 0, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.totalWeight = 0, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.successRate = 0});
  factory _PrintingStats.fromJson(Map<String, dynamic> json) => _$PrintingStatsFromJson(json);

@override@JsonKey() final  int totalJobs;
@override@JsonKey() final  int completedJobs;
@override@JsonKey() final  int failedJobs;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double totalWeight;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double successRate;

/// Create a copy of PrintingStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrintingStatsCopyWith<_PrintingStats> get copyWith => __$PrintingStatsCopyWithImpl<_PrintingStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PrintingStatsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PrintingStats&&(identical(other.totalJobs, totalJobs) || other.totalJobs == totalJobs)&&(identical(other.completedJobs, completedJobs) || other.completedJobs == completedJobs)&&(identical(other.failedJobs, failedJobs) || other.failedJobs == failedJobs)&&(identical(other.totalWeight, totalWeight) || other.totalWeight == totalWeight)&&(identical(other.successRate, successRate) || other.successRate == successRate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,totalJobs,completedJobs,failedJobs,totalWeight,successRate);
}

@override
String toString() {
    return 'PrintingStats(totalJobs: $totalJobs, completedJobs: $completedJobs, failedJobs: $failedJobs, totalWeight: $totalWeight, successRate: $successRate)';
}


}

/// @nodoc
abstract mixin class _$PrintingStatsCopyWith<$Res> implements $PrintingStatsCopyWith<$Res> {
  factory _$PrintingStatsCopyWith(_PrintingStats value, $Res Function(_PrintingStats) _then) = __$PrintingStatsCopyWithImpl;
@override @useResult
$Res call({
 int totalJobs, int completedJobs, int failedJobs,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double totalWeight,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double successRate
});




}
/// @nodoc
class __$PrintingStatsCopyWithImpl<$Res>
    implements _$PrintingStatsCopyWith<$Res> {
  __$PrintingStatsCopyWithImpl(this._self, this._then);

  final _PrintingStats _self;
  final $Res Function(_PrintingStats) _then;

/// Create a copy of PrintingStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalJobs = null,Object? completedJobs = null,Object? failedJobs = null,Object? totalWeight = null,Object? successRate = null,}) {
  return _then(_PrintingStats(
totalJobs: null == totalJobs ? _self.totalJobs : totalJobs // ignore: cast_nullable_to_non_nullable
as int,completedJobs: null == completedJobs ? _self.completedJobs : completedJobs // ignore: cast_nullable_to_non_nullable
as int,failedJobs: null == failedJobs ? _self.failedJobs : failedJobs // ignore: cast_nullable_to_non_nullable
as int,totalWeight: null == totalWeight ? _self.totalWeight : totalWeight // ignore: cast_nullable_to_non_nullable
as double,successRate: null == successRate ? _self.successRate : successRate // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$AnalyticsSummary {

 int get totalSpools; int get activeSpools;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get totalSpend;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get totalVolumeMl;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get totalWeightG; int get totalJobs; int get completedJobs; int get failedJobs;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get successRate;
/// Create a copy of AnalyticsSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnalyticsSummaryCopyWith<AnalyticsSummary> get copyWith => _$AnalyticsSummaryCopyWithImpl<AnalyticsSummary>(this as AnalyticsSummary, _$identity);

  /// Serializes this AnalyticsSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AnalyticsSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnalyticsSummary&&(identical(other.totalSpools, _this.totalSpools) || other.totalSpools == _this.totalSpools)&&(identical(other.activeSpools, _this.activeSpools) || other.activeSpools == _this.activeSpools)&&(identical(other.totalSpend, _this.totalSpend) || other.totalSpend == _this.totalSpend)&&(identical(other.totalVolumeMl, _this.totalVolumeMl) || other.totalVolumeMl == _this.totalVolumeMl)&&(identical(other.totalWeightG, _this.totalWeightG) || other.totalWeightG == _this.totalWeightG)&&(identical(other.totalJobs, _this.totalJobs) || other.totalJobs == _this.totalJobs)&&(identical(other.completedJobs, _this.completedJobs) || other.completedJobs == _this.completedJobs)&&(identical(other.failedJobs, _this.failedJobs) || other.failedJobs == _this.failedJobs)&&(identical(other.successRate, _this.successRate) || other.successRate == _this.successRate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AnalyticsSummary;
  return Object.hash(runtimeType,_this.totalSpools,_this.activeSpools,_this.totalSpend,_this.totalVolumeMl,_this.totalWeightG,_this.totalJobs,_this.completedJobs,_this.failedJobs,_this.successRate);
}

@override
String toString() {
  final _this = this as AnalyticsSummary;
  return 'AnalyticsSummary(totalSpools: ${_this.totalSpools}, activeSpools: ${_this.activeSpools}, totalSpend: ${_this.totalSpend}, totalVolumeMl: ${_this.totalVolumeMl}, totalWeightG: ${_this.totalWeightG}, totalJobs: ${_this.totalJobs}, completedJobs: ${_this.completedJobs}, failedJobs: ${_this.failedJobs}, successRate: ${_this.successRate})';
}


}

/// @nodoc
abstract mixin class $AnalyticsSummaryCopyWith<$Res>  {
  factory $AnalyticsSummaryCopyWith(AnalyticsSummary value, $Res Function(AnalyticsSummary) _then) = _$AnalyticsSummaryCopyWithImpl;
@useResult
$Res call({
 int totalSpools, int activeSpools,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double totalSpend,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double totalVolumeMl,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double totalWeightG, int totalJobs, int completedJobs, int failedJobs,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double successRate
});




}
/// @nodoc
class _$AnalyticsSummaryCopyWithImpl<$Res>
    implements $AnalyticsSummaryCopyWith<$Res> {
  _$AnalyticsSummaryCopyWithImpl(this._self, this._then);

  final AnalyticsSummary _self;
  final $Res Function(AnalyticsSummary) _then;

/// Create a copy of AnalyticsSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalSpools = null,Object? activeSpools = null,Object? totalSpend = null,Object? totalVolumeMl = null,Object? totalWeightG = null,Object? totalJobs = null,Object? completedJobs = null,Object? failedJobs = null,Object? successRate = null,}) {
  return _then(AnalyticsSummary(
totalSpools: null == totalSpools ? _self.totalSpools : totalSpools // ignore: cast_nullable_to_non_nullable
as int,activeSpools: null == activeSpools ? _self.activeSpools : activeSpools // ignore: cast_nullable_to_non_nullable
as int,totalSpend: null == totalSpend ? _self.totalSpend : totalSpend // ignore: cast_nullable_to_non_nullable
as double,totalVolumeMl: null == totalVolumeMl ? _self.totalVolumeMl : totalVolumeMl // ignore: cast_nullable_to_non_nullable
as double,totalWeightG: null == totalWeightG ? _self.totalWeightG : totalWeightG // ignore: cast_nullable_to_non_nullable
as double,totalJobs: null == totalJobs ? _self.totalJobs : totalJobs // ignore: cast_nullable_to_non_nullable
as int,completedJobs: null == completedJobs ? _self.completedJobs : completedJobs // ignore: cast_nullable_to_non_nullable
as int,failedJobs: null == failedJobs ? _self.failedJobs : failedJobs // ignore: cast_nullable_to_non_nullable
as int,successRate: null == successRate ? _self.successRate : successRate // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [AnalyticsSummary].
extension AnalyticsSummaryPatterns on AnalyticsSummary {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnalyticsSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnalyticsSummary() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnalyticsSummary value)  $default,){
final _that = this;
switch (_that) {
case _AnalyticsSummary():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnalyticsSummary value)?  $default,){
final _that = this;
switch (_that) {
case _AnalyticsSummary() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int totalSpools,  int activeSpools, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double totalSpend, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double totalVolumeMl, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double totalWeightG,  int totalJobs,  int completedJobs,  int failedJobs, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double successRate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnalyticsSummary() when $default != null:
return $default(_that.totalSpools,_that.activeSpools,_that.totalSpend,_that.totalVolumeMl,_that.totalWeightG,_that.totalJobs,_that.completedJobs,_that.failedJobs,_that.successRate);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int totalSpools,  int activeSpools, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double totalSpend, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double totalVolumeMl, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double totalWeightG,  int totalJobs,  int completedJobs,  int failedJobs, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double successRate)  $default,) {final _that = this;
switch (_that) {
case _AnalyticsSummary():
return $default(_that.totalSpools,_that.activeSpools,_that.totalSpend,_that.totalVolumeMl,_that.totalWeightG,_that.totalJobs,_that.completedJobs,_that.failedJobs,_that.successRate);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int totalSpools,  int activeSpools, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double totalSpend, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double totalVolumeMl, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double totalWeightG,  int totalJobs,  int completedJobs,  int failedJobs, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double successRate)?  $default,) {final _that = this;
switch (_that) {
case _AnalyticsSummary() when $default != null:
return $default(_that.totalSpools,_that.activeSpools,_that.totalSpend,_that.totalVolumeMl,_that.totalWeightG,_that.totalJobs,_that.completedJobs,_that.failedJobs,_that.successRate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AnalyticsSummary implements AnalyticsSummary {
  const _AnalyticsSummary({this.totalSpools = 0, this.activeSpools = 0, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.totalSpend = 0, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.totalVolumeMl = 0, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.totalWeightG = 0, this.totalJobs = 0, this.completedJobs = 0, this.failedJobs = 0, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.successRate = 0});
  factory _AnalyticsSummary.fromJson(Map<String, dynamic> json) => _$AnalyticsSummaryFromJson(json);

@override@JsonKey() final  int totalSpools;
@override@JsonKey() final  int activeSpools;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double totalSpend;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double totalVolumeMl;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double totalWeightG;
@override@JsonKey() final  int totalJobs;
@override@JsonKey() final  int completedJobs;
@override@JsonKey() final  int failedJobs;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double successRate;

/// Create a copy of AnalyticsSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnalyticsSummaryCopyWith<_AnalyticsSummary> get copyWith => __$AnalyticsSummaryCopyWithImpl<_AnalyticsSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnalyticsSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnalyticsSummary&&(identical(other.totalSpools, totalSpools) || other.totalSpools == totalSpools)&&(identical(other.activeSpools, activeSpools) || other.activeSpools == activeSpools)&&(identical(other.totalSpend, totalSpend) || other.totalSpend == totalSpend)&&(identical(other.totalVolumeMl, totalVolumeMl) || other.totalVolumeMl == totalVolumeMl)&&(identical(other.totalWeightG, totalWeightG) || other.totalWeightG == totalWeightG)&&(identical(other.totalJobs, totalJobs) || other.totalJobs == totalJobs)&&(identical(other.completedJobs, completedJobs) || other.completedJobs == completedJobs)&&(identical(other.failedJobs, failedJobs) || other.failedJobs == failedJobs)&&(identical(other.successRate, successRate) || other.successRate == successRate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,totalSpools,activeSpools,totalSpend,totalVolumeMl,totalWeightG,totalJobs,completedJobs,failedJobs,successRate);
}

@override
String toString() {
    return 'AnalyticsSummary(totalSpools: $totalSpools, activeSpools: $activeSpools, totalSpend: $totalSpend, totalVolumeMl: $totalVolumeMl, totalWeightG: $totalWeightG, totalJobs: $totalJobs, completedJobs: $completedJobs, failedJobs: $failedJobs, successRate: $successRate)';
}


}

/// @nodoc
abstract mixin class _$AnalyticsSummaryCopyWith<$Res> implements $AnalyticsSummaryCopyWith<$Res> {
  factory _$AnalyticsSummaryCopyWith(_AnalyticsSummary value, $Res Function(_AnalyticsSummary) _then) = __$AnalyticsSummaryCopyWithImpl;
@override @useResult
$Res call({
 int totalSpools, int activeSpools,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double totalSpend,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double totalVolumeMl,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double totalWeightG, int totalJobs, int completedJobs, int failedJobs,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double successRate
});




}
/// @nodoc
class __$AnalyticsSummaryCopyWithImpl<$Res>
    implements _$AnalyticsSummaryCopyWith<$Res> {
  __$AnalyticsSummaryCopyWithImpl(this._self, this._then);

  final _AnalyticsSummary _self;
  final $Res Function(_AnalyticsSummary) _then;

/// Create a copy of AnalyticsSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalSpools = null,Object? activeSpools = null,Object? totalSpend = null,Object? totalVolumeMl = null,Object? totalWeightG = null,Object? totalJobs = null,Object? completedJobs = null,Object? failedJobs = null,Object? successRate = null,}) {
  return _then(_AnalyticsSummary(
totalSpools: null == totalSpools ? _self.totalSpools : totalSpools // ignore: cast_nullable_to_non_nullable
as int,activeSpools: null == activeSpools ? _self.activeSpools : activeSpools // ignore: cast_nullable_to_non_nullable
as int,totalSpend: null == totalSpend ? _self.totalSpend : totalSpend // ignore: cast_nullable_to_non_nullable
as double,totalVolumeMl: null == totalVolumeMl ? _self.totalVolumeMl : totalVolumeMl // ignore: cast_nullable_to_non_nullable
as double,totalWeightG: null == totalWeightG ? _self.totalWeightG : totalWeightG // ignore: cast_nullable_to_non_nullable
as double,totalJobs: null == totalJobs ? _self.totalJobs : totalJobs // ignore: cast_nullable_to_non_nullable
as int,completedJobs: null == completedJobs ? _self.completedJobs : completedJobs // ignore: cast_nullable_to_non_nullable
as int,failedJobs: null == failedJobs ? _self.failedJobs : failedJobs // ignore: cast_nullable_to_non_nullable
as int,successRate: null == successRate ? _self.successRate : successRate // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$ConsumptionMonth {

 String get month;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get weightUsedG;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get volumeUsedMl;
/// Create a copy of ConsumptionMonth
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConsumptionMonthCopyWith<ConsumptionMonth> get copyWith => _$ConsumptionMonthCopyWithImpl<ConsumptionMonth>(this as ConsumptionMonth, _$identity);

  /// Serializes this ConsumptionMonth to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ConsumptionMonth;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConsumptionMonth&&(identical(other.month, _this.month) || other.month == _this.month)&&(identical(other.weightUsedG, _this.weightUsedG) || other.weightUsedG == _this.weightUsedG)&&(identical(other.volumeUsedMl, _this.volumeUsedMl) || other.volumeUsedMl == _this.volumeUsedMl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ConsumptionMonth;
  return Object.hash(runtimeType,_this.month,_this.weightUsedG,_this.volumeUsedMl);
}

@override
String toString() {
  final _this = this as ConsumptionMonth;
  return 'ConsumptionMonth(month: ${_this.month}, weightUsedG: ${_this.weightUsedG}, volumeUsedMl: ${_this.volumeUsedMl})';
}


}

/// @nodoc
abstract mixin class $ConsumptionMonthCopyWith<$Res>  {
  factory $ConsumptionMonthCopyWith(ConsumptionMonth value, $Res Function(ConsumptionMonth) _then) = _$ConsumptionMonthCopyWithImpl;
@useResult
$Res call({
 String month,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double weightUsedG,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double volumeUsedMl
});




}
/// @nodoc
class _$ConsumptionMonthCopyWithImpl<$Res>
    implements $ConsumptionMonthCopyWith<$Res> {
  _$ConsumptionMonthCopyWithImpl(this._self, this._then);

  final ConsumptionMonth _self;
  final $Res Function(ConsumptionMonth) _then;

/// Create a copy of ConsumptionMonth
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? month = null,Object? weightUsedG = null,Object? volumeUsedMl = null,}) {
  return _then(ConsumptionMonth(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,weightUsedG: null == weightUsedG ? _self.weightUsedG : weightUsedG // ignore: cast_nullable_to_non_nullable
as double,volumeUsedMl: null == volumeUsedMl ? _self.volumeUsedMl : volumeUsedMl // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ConsumptionMonth].
extension ConsumptionMonthPatterns on ConsumptionMonth {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConsumptionMonth value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConsumptionMonth() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConsumptionMonth value)  $default,){
final _that = this;
switch (_that) {
case _ConsumptionMonth():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConsumptionMonth value)?  $default,){
final _that = this;
switch (_that) {
case _ConsumptionMonth() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String month, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightUsedG, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double volumeUsedMl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConsumptionMonth() when $default != null:
return $default(_that.month,_that.weightUsedG,_that.volumeUsedMl);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String month, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightUsedG, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double volumeUsedMl)  $default,) {final _that = this;
switch (_that) {
case _ConsumptionMonth():
return $default(_that.month,_that.weightUsedG,_that.volumeUsedMl);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String month, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightUsedG, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double volumeUsedMl)?  $default,) {final _that = this;
switch (_that) {
case _ConsumptionMonth() when $default != null:
return $default(_that.month,_that.weightUsedG,_that.volumeUsedMl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConsumptionMonth implements ConsumptionMonth {
  const _ConsumptionMonth({this.month = '', @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.weightUsedG = 0, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.volumeUsedMl = 0});
  factory _ConsumptionMonth.fromJson(Map<String, dynamic> json) => _$ConsumptionMonthFromJson(json);

@override@JsonKey() final  String month;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double weightUsedG;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double volumeUsedMl;

/// Create a copy of ConsumptionMonth
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConsumptionMonthCopyWith<_ConsumptionMonth> get copyWith => __$ConsumptionMonthCopyWithImpl<_ConsumptionMonth>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConsumptionMonthToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConsumptionMonth&&(identical(other.month, month) || other.month == month)&&(identical(other.weightUsedG, weightUsedG) || other.weightUsedG == weightUsedG)&&(identical(other.volumeUsedMl, volumeUsedMl) || other.volumeUsedMl == volumeUsedMl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,month,weightUsedG,volumeUsedMl);
}

@override
String toString() {
    return 'ConsumptionMonth(month: $month, weightUsedG: $weightUsedG, volumeUsedMl: $volumeUsedMl)';
}


}

/// @nodoc
abstract mixin class _$ConsumptionMonthCopyWith<$Res> implements $ConsumptionMonthCopyWith<$Res> {
  factory _$ConsumptionMonthCopyWith(_ConsumptionMonth value, $Res Function(_ConsumptionMonth) _then) = __$ConsumptionMonthCopyWithImpl;
@override @useResult
$Res call({
 String month,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double weightUsedG,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double volumeUsedMl
});




}
/// @nodoc
class __$ConsumptionMonthCopyWithImpl<$Res>
    implements _$ConsumptionMonthCopyWith<$Res> {
  __$ConsumptionMonthCopyWithImpl(this._self, this._then);

  final _ConsumptionMonth _self;
  final $Res Function(_ConsumptionMonth) _then;

/// Create a copy of ConsumptionMonth
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? month = null,Object? weightUsedG = null,Object? volumeUsedMl = null,}) {
  return _then(_ConsumptionMonth(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,weightUsedG: null == weightUsedG ? _self.weightUsedG : weightUsedG // ignore: cast_nullable_to_non_nullable
as double,volumeUsedMl: null == volumeUsedMl ? _self.volumeUsedMl : volumeUsedMl // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$ConsumptionResponse {

 List<ConsumptionMonth> get months;
/// Create a copy of ConsumptionResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConsumptionResponseCopyWith<ConsumptionResponse> get copyWith => _$ConsumptionResponseCopyWithImpl<ConsumptionResponse>(this as ConsumptionResponse, _$identity);

  /// Serializes this ConsumptionResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ConsumptionResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConsumptionResponse&&const DeepCollectionEquality().equals(other.months, _this.months));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ConsumptionResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.months));
}

@override
String toString() {
  final _this = this as ConsumptionResponse;
  return 'ConsumptionResponse(months: ${_this.months})';
}


}

/// @nodoc
abstract mixin class $ConsumptionResponseCopyWith<$Res>  {
  factory $ConsumptionResponseCopyWith(ConsumptionResponse value, $Res Function(ConsumptionResponse) _then) = _$ConsumptionResponseCopyWithImpl;
@useResult
$Res call({
 List<ConsumptionMonth> months
});




}
/// @nodoc
class _$ConsumptionResponseCopyWithImpl<$Res>
    implements $ConsumptionResponseCopyWith<$Res> {
  _$ConsumptionResponseCopyWithImpl(this._self, this._then);

  final ConsumptionResponse _self;
  final $Res Function(ConsumptionResponse) _then;

/// Create a copy of ConsumptionResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? months = null,}) {
  return _then(ConsumptionResponse(
months: null == months ? _self.months : months // ignore: cast_nullable_to_non_nullable
as List<ConsumptionMonth>,
  ));
}

}


/// Adds pattern-matching-related methods to [ConsumptionResponse].
extension ConsumptionResponsePatterns on ConsumptionResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConsumptionResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConsumptionResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConsumptionResponse value)  $default,){
final _that = this;
switch (_that) {
case _ConsumptionResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConsumptionResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ConsumptionResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ConsumptionMonth> months)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConsumptionResponse() when $default != null:
return $default(_that.months);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ConsumptionMonth> months)  $default,) {final _that = this;
switch (_that) {
case _ConsumptionResponse():
return $default(_that.months);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ConsumptionMonth> months)?  $default,) {final _that = this;
switch (_that) {
case _ConsumptionResponse() when $default != null:
return $default(_that.months);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ConsumptionResponse implements ConsumptionResponse {
  const _ConsumptionResponse({ List<ConsumptionMonth> months = const <ConsumptionMonth>[]}): _months = months;
  factory _ConsumptionResponse.fromJson(Map<String, dynamic> json) => _$ConsumptionResponseFromJson(json);

 final  List<ConsumptionMonth> _months;
@override@JsonKey() List<ConsumptionMonth> get months {
  if (_months is EqualUnmodifiableListView) return _months;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_months);
}


/// Create a copy of ConsumptionResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConsumptionResponseCopyWith<_ConsumptionResponse> get copyWith => __$ConsumptionResponseCopyWithImpl<_ConsumptionResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConsumptionResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConsumptionResponse&&const DeepCollectionEquality().equals(other.months, _months));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_months));
}

@override
String toString() {
    return 'ConsumptionResponse(months: $months)';
}


}

/// @nodoc
abstract mixin class _$ConsumptionResponseCopyWith<$Res> implements $ConsumptionResponseCopyWith<$Res> {
  factory _$ConsumptionResponseCopyWith(_ConsumptionResponse value, $Res Function(_ConsumptionResponse) _then) = __$ConsumptionResponseCopyWithImpl;
@override @useResult
$Res call({
 List<ConsumptionMonth> months
});




}
/// @nodoc
class __$ConsumptionResponseCopyWithImpl<$Res>
    implements _$ConsumptionResponseCopyWith<$Res> {
  __$ConsumptionResponseCopyWithImpl(this._self, this._then);

  final _ConsumptionResponse _self;
  final $Res Function(_ConsumptionResponse) _then;

/// Create a copy of ConsumptionResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? months = null,}) {
  return _then(_ConsumptionResponse(
months: null == months ? _self._months : months // ignore: cast_nullable_to_non_nullable
as List<ConsumptionMonth>,
  ));
}


}


/// @nodoc
mixin _$MaterialBreakdown {

 String get material; int get spoolCount;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get weightG;
/// Create a copy of MaterialBreakdown
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MaterialBreakdownCopyWith<MaterialBreakdown> get copyWith => _$MaterialBreakdownCopyWithImpl<MaterialBreakdown>(this as MaterialBreakdown, _$identity);

  /// Serializes this MaterialBreakdown to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MaterialBreakdown;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MaterialBreakdown&&(identical(other.material, _this.material) || other.material == _this.material)&&(identical(other.spoolCount, _this.spoolCount) || other.spoolCount == _this.spoolCount)&&(identical(other.weightG, _this.weightG) || other.weightG == _this.weightG));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MaterialBreakdown;
  return Object.hash(runtimeType,_this.material,_this.spoolCount,_this.weightG);
}

@override
String toString() {
  final _this = this as MaterialBreakdown;
  return 'MaterialBreakdown(material: ${_this.material}, spoolCount: ${_this.spoolCount}, weightG: ${_this.weightG})';
}


}

/// @nodoc
abstract mixin class $MaterialBreakdownCopyWith<$Res>  {
  factory $MaterialBreakdownCopyWith(MaterialBreakdown value, $Res Function(MaterialBreakdown) _then) = _$MaterialBreakdownCopyWithImpl;
@useResult
$Res call({
 String material, int spoolCount,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double weightG
});




}
/// @nodoc
class _$MaterialBreakdownCopyWithImpl<$Res>
    implements $MaterialBreakdownCopyWith<$Res> {
  _$MaterialBreakdownCopyWithImpl(this._self, this._then);

  final MaterialBreakdown _self;
  final $Res Function(MaterialBreakdown) _then;

/// Create a copy of MaterialBreakdown
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? material = null,Object? spoolCount = null,Object? weightG = null,}) {
  return _then(MaterialBreakdown(
material: null == material ? _self.material : material // ignore: cast_nullable_to_non_nullable
as String,spoolCount: null == spoolCount ? _self.spoolCount : spoolCount // ignore: cast_nullable_to_non_nullable
as int,weightG: null == weightG ? _self.weightG : weightG // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [MaterialBreakdown].
extension MaterialBreakdownPatterns on MaterialBreakdown {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MaterialBreakdown value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MaterialBreakdown() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MaterialBreakdown value)  $default,){
final _that = this;
switch (_that) {
case _MaterialBreakdown():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MaterialBreakdown value)?  $default,){
final _that = this;
switch (_that) {
case _MaterialBreakdown() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String material,  int spoolCount, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightG)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MaterialBreakdown() when $default != null:
return $default(_that.material,_that.spoolCount,_that.weightG);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String material,  int spoolCount, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightG)  $default,) {final _that = this;
switch (_that) {
case _MaterialBreakdown():
return $default(_that.material,_that.spoolCount,_that.weightG);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String material,  int spoolCount, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightG)?  $default,) {final _that = this;
switch (_that) {
case _MaterialBreakdown() when $default != null:
return $default(_that.material,_that.spoolCount,_that.weightG);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MaterialBreakdown implements MaterialBreakdown {
  const _MaterialBreakdown({this.material = '', this.spoolCount = 0, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.weightG = 0});
  factory _MaterialBreakdown.fromJson(Map<String, dynamic> json) => _$MaterialBreakdownFromJson(json);

@override@JsonKey() final  String material;
@override@JsonKey() final  int spoolCount;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double weightG;

/// Create a copy of MaterialBreakdown
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MaterialBreakdownCopyWith<_MaterialBreakdown> get copyWith => __$MaterialBreakdownCopyWithImpl<_MaterialBreakdown>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MaterialBreakdownToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MaterialBreakdown&&(identical(other.material, material) || other.material == material)&&(identical(other.spoolCount, spoolCount) || other.spoolCount == spoolCount)&&(identical(other.weightG, weightG) || other.weightG == weightG));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,material,spoolCount,weightG);
}

@override
String toString() {
    return 'MaterialBreakdown(material: $material, spoolCount: $spoolCount, weightG: $weightG)';
}


}

/// @nodoc
abstract mixin class _$MaterialBreakdownCopyWith<$Res> implements $MaterialBreakdownCopyWith<$Res> {
  factory _$MaterialBreakdownCopyWith(_MaterialBreakdown value, $Res Function(_MaterialBreakdown) _then) = __$MaterialBreakdownCopyWithImpl;
@override @useResult
$Res call({
 String material, int spoolCount,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double weightG
});




}
/// @nodoc
class __$MaterialBreakdownCopyWithImpl<$Res>
    implements _$MaterialBreakdownCopyWith<$Res> {
  __$MaterialBreakdownCopyWithImpl(this._self, this._then);

  final _MaterialBreakdown _self;
  final $Res Function(_MaterialBreakdown) _then;

/// Create a copy of MaterialBreakdown
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? material = null,Object? spoolCount = null,Object? weightG = null,}) {
  return _then(_MaterialBreakdown(
material: null == material ? _self.material : material // ignore: cast_nullable_to_non_nullable
as String,spoolCount: null == spoolCount ? _self.spoolCount : spoolCount // ignore: cast_nullable_to_non_nullable
as int,weightG: null == weightG ? _self.weightG : weightG // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$QuarterlySpend {

 String get quarter;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get amount;
/// Create a copy of QuarterlySpend
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuarterlySpendCopyWith<QuarterlySpend> get copyWith => _$QuarterlySpendCopyWithImpl<QuarterlySpend>(this as QuarterlySpend, _$identity);

  /// Serializes this QuarterlySpend to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as QuarterlySpend;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuarterlySpend&&(identical(other.quarter, _this.quarter) || other.quarter == _this.quarter)&&(identical(other.amount, _this.amount) || other.amount == _this.amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as QuarterlySpend;
  return Object.hash(runtimeType,_this.quarter,_this.amount);
}

@override
String toString() {
  final _this = this as QuarterlySpend;
  return 'QuarterlySpend(quarter: ${_this.quarter}, amount: ${_this.amount})';
}


}

/// @nodoc
abstract mixin class $QuarterlySpendCopyWith<$Res>  {
  factory $QuarterlySpendCopyWith(QuarterlySpend value, $Res Function(QuarterlySpend) _then) = _$QuarterlySpendCopyWithImpl;
@useResult
$Res call({
 String quarter,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double amount
});




}
/// @nodoc
class _$QuarterlySpendCopyWithImpl<$Res>
    implements $QuarterlySpendCopyWith<$Res> {
  _$QuarterlySpendCopyWithImpl(this._self, this._then);

  final QuarterlySpend _self;
  final $Res Function(QuarterlySpend) _then;

/// Create a copy of QuarterlySpend
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? quarter = null,Object? amount = null,}) {
  return _then(QuarterlySpend(
quarter: null == quarter ? _self.quarter : quarter // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [QuarterlySpend].
extension QuarterlySpendPatterns on QuarterlySpend {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuarterlySpend value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuarterlySpend() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuarterlySpend value)  $default,){
final _that = this;
switch (_that) {
case _QuarterlySpend():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuarterlySpend value)?  $default,){
final _that = this;
switch (_that) {
case _QuarterlySpend() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String quarter, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double amount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuarterlySpend() when $default != null:
return $default(_that.quarter,_that.amount);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String quarter, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double amount)  $default,) {final _that = this;
switch (_that) {
case _QuarterlySpend():
return $default(_that.quarter,_that.amount);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String quarter, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double amount)?  $default,) {final _that = this;
switch (_that) {
case _QuarterlySpend() when $default != null:
return $default(_that.quarter,_that.amount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuarterlySpend implements QuarterlySpend {
  const _QuarterlySpend({this.quarter = '', @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.amount = 0});
  factory _QuarterlySpend.fromJson(Map<String, dynamic> json) => _$QuarterlySpendFromJson(json);

@override@JsonKey() final  String quarter;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double amount;

/// Create a copy of QuarterlySpend
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuarterlySpendCopyWith<_QuarterlySpend> get copyWith => __$QuarterlySpendCopyWithImpl<_QuarterlySpend>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuarterlySpendToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuarterlySpend&&(identical(other.quarter, quarter) || other.quarter == quarter)&&(identical(other.amount, amount) || other.amount == amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,quarter,amount);
}

@override
String toString() {
    return 'QuarterlySpend(quarter: $quarter, amount: $amount)';
}


}

/// @nodoc
abstract mixin class _$QuarterlySpendCopyWith<$Res> implements $QuarterlySpendCopyWith<$Res> {
  factory _$QuarterlySpendCopyWith(_QuarterlySpend value, $Res Function(_QuarterlySpend) _then) = __$QuarterlySpendCopyWithImpl;
@override @useResult
$Res call({
 String quarter,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double amount
});




}
/// @nodoc
class __$QuarterlySpendCopyWithImpl<$Res>
    implements _$QuarterlySpendCopyWith<$Res> {
  __$QuarterlySpendCopyWithImpl(this._self, this._then);

  final _QuarterlySpend _self;
  final $Res Function(_QuarterlySpend) _then;

/// Create a copy of QuarterlySpend
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? quarter = null,Object? amount = null,}) {
  return _then(_QuarterlySpend(
quarter: null == quarter ? _self.quarter : quarter // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$BreakdownResponse {

 List<MaterialBreakdown> get byMaterial; List<QuarterlySpend> get spendByQuarter;
/// Create a copy of BreakdownResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BreakdownResponseCopyWith<BreakdownResponse> get copyWith => _$BreakdownResponseCopyWithImpl<BreakdownResponse>(this as BreakdownResponse, _$identity);

  /// Serializes this BreakdownResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BreakdownResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BreakdownResponse&&const DeepCollectionEquality().equals(other.byMaterial, _this.byMaterial)&&const DeepCollectionEquality().equals(other.spendByQuarter, _this.spendByQuarter));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BreakdownResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.byMaterial),const DeepCollectionEquality().hash(_this.spendByQuarter));
}

@override
String toString() {
  final _this = this as BreakdownResponse;
  return 'BreakdownResponse(byMaterial: ${_this.byMaterial}, spendByQuarter: ${_this.spendByQuarter})';
}


}

/// @nodoc
abstract mixin class $BreakdownResponseCopyWith<$Res>  {
  factory $BreakdownResponseCopyWith(BreakdownResponse value, $Res Function(BreakdownResponse) _then) = _$BreakdownResponseCopyWithImpl;
@useResult
$Res call({
 List<MaterialBreakdown> byMaterial, List<QuarterlySpend> spendByQuarter
});




}
/// @nodoc
class _$BreakdownResponseCopyWithImpl<$Res>
    implements $BreakdownResponseCopyWith<$Res> {
  _$BreakdownResponseCopyWithImpl(this._self, this._then);

  final BreakdownResponse _self;
  final $Res Function(BreakdownResponse) _then;

/// Create a copy of BreakdownResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? byMaterial = null,Object? spendByQuarter = null,}) {
  return _then(BreakdownResponse(
byMaterial: null == byMaterial ? _self.byMaterial : byMaterial // ignore: cast_nullable_to_non_nullable
as List<MaterialBreakdown>,spendByQuarter: null == spendByQuarter ? _self.spendByQuarter : spendByQuarter // ignore: cast_nullable_to_non_nullable
as List<QuarterlySpend>,
  ));
}

}


/// Adds pattern-matching-related methods to [BreakdownResponse].
extension BreakdownResponsePatterns on BreakdownResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BreakdownResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BreakdownResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BreakdownResponse value)  $default,){
final _that = this;
switch (_that) {
case _BreakdownResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BreakdownResponse value)?  $default,){
final _that = this;
switch (_that) {
case _BreakdownResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<MaterialBreakdown> byMaterial,  List<QuarterlySpend> spendByQuarter)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BreakdownResponse() when $default != null:
return $default(_that.byMaterial,_that.spendByQuarter);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<MaterialBreakdown> byMaterial,  List<QuarterlySpend> spendByQuarter)  $default,) {final _that = this;
switch (_that) {
case _BreakdownResponse():
return $default(_that.byMaterial,_that.spendByQuarter);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<MaterialBreakdown> byMaterial,  List<QuarterlySpend> spendByQuarter)?  $default,) {final _that = this;
switch (_that) {
case _BreakdownResponse() when $default != null:
return $default(_that.byMaterial,_that.spendByQuarter);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _BreakdownResponse implements BreakdownResponse {
  const _BreakdownResponse({ List<MaterialBreakdown> byMaterial = const <MaterialBreakdown>[],  List<QuarterlySpend> spendByQuarter = const <QuarterlySpend>[]}): _byMaterial = byMaterial,_spendByQuarter = spendByQuarter;
  factory _BreakdownResponse.fromJson(Map<String, dynamic> json) => _$BreakdownResponseFromJson(json);

 final  List<MaterialBreakdown> _byMaterial;
@override@JsonKey() List<MaterialBreakdown> get byMaterial {
  if (_byMaterial is EqualUnmodifiableListView) return _byMaterial;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_byMaterial);
}

 final  List<QuarterlySpend> _spendByQuarter;
@override@JsonKey() List<QuarterlySpend> get spendByQuarter {
  if (_spendByQuarter is EqualUnmodifiableListView) return _spendByQuarter;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_spendByQuarter);
}


/// Create a copy of BreakdownResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BreakdownResponseCopyWith<_BreakdownResponse> get copyWith => __$BreakdownResponseCopyWithImpl<_BreakdownResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BreakdownResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BreakdownResponse&&const DeepCollectionEquality().equals(other.byMaterial, _byMaterial)&&const DeepCollectionEquality().equals(other.spendByQuarter, _spendByQuarter));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_byMaterial),const DeepCollectionEquality().hash(_spendByQuarter));
}

@override
String toString() {
    return 'BreakdownResponse(byMaterial: $byMaterial, spendByQuarter: $spendByQuarter)';
}


}

/// @nodoc
abstract mixin class _$BreakdownResponseCopyWith<$Res> implements $BreakdownResponseCopyWith<$Res> {
  factory _$BreakdownResponseCopyWith(_BreakdownResponse value, $Res Function(_BreakdownResponse) _then) = __$BreakdownResponseCopyWithImpl;
@override @useResult
$Res call({
 List<MaterialBreakdown> byMaterial, List<QuarterlySpend> spendByQuarter
});




}
/// @nodoc
class __$BreakdownResponseCopyWithImpl<$Res>
    implements _$BreakdownResponseCopyWith<$Res> {
  __$BreakdownResponseCopyWithImpl(this._self, this._then);

  final _BreakdownResponse _self;
  final $Res Function(_BreakdownResponse) _then;

/// Create a copy of BreakdownResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? byMaterial = null,Object? spendByQuarter = null,}) {
  return _then(_BreakdownResponse(
byMaterial: null == byMaterial ? _self._byMaterial : byMaterial // ignore: cast_nullable_to_non_nullable
as List<MaterialBreakdown>,spendByQuarter: null == spendByQuarter ? _self._spendByQuarter : spendByQuarter // ignore: cast_nullable_to_non_nullable
as List<QuarterlySpend>,
  ));
}


}


/// @nodoc
mixin _$TimeBreakdownItem {

 String get material; int get totalJobs; int get totalDurationMins;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get avgDurationMins;
/// Create a copy of TimeBreakdownItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimeBreakdownItemCopyWith<TimeBreakdownItem> get copyWith => _$TimeBreakdownItemCopyWithImpl<TimeBreakdownItem>(this as TimeBreakdownItem, _$identity);

  /// Serializes this TimeBreakdownItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TimeBreakdownItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimeBreakdownItem&&(identical(other.material, _this.material) || other.material == _this.material)&&(identical(other.totalJobs, _this.totalJobs) || other.totalJobs == _this.totalJobs)&&(identical(other.totalDurationMins, _this.totalDurationMins) || other.totalDurationMins == _this.totalDurationMins)&&(identical(other.avgDurationMins, _this.avgDurationMins) || other.avgDurationMins == _this.avgDurationMins));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TimeBreakdownItem;
  return Object.hash(runtimeType,_this.material,_this.totalJobs,_this.totalDurationMins,_this.avgDurationMins);
}

@override
String toString() {
  final _this = this as TimeBreakdownItem;
  return 'TimeBreakdownItem(material: ${_this.material}, totalJobs: ${_this.totalJobs}, totalDurationMins: ${_this.totalDurationMins}, avgDurationMins: ${_this.avgDurationMins})';
}


}

/// @nodoc
abstract mixin class $TimeBreakdownItemCopyWith<$Res>  {
  factory $TimeBreakdownItemCopyWith(TimeBreakdownItem value, $Res Function(TimeBreakdownItem) _then) = _$TimeBreakdownItemCopyWithImpl;
@useResult
$Res call({
 String material, int totalJobs, int totalDurationMins,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double avgDurationMins
});




}
/// @nodoc
class _$TimeBreakdownItemCopyWithImpl<$Res>
    implements $TimeBreakdownItemCopyWith<$Res> {
  _$TimeBreakdownItemCopyWithImpl(this._self, this._then);

  final TimeBreakdownItem _self;
  final $Res Function(TimeBreakdownItem) _then;

/// Create a copy of TimeBreakdownItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? material = null,Object? totalJobs = null,Object? totalDurationMins = null,Object? avgDurationMins = null,}) {
  return _then(TimeBreakdownItem(
material: null == material ? _self.material : material // ignore: cast_nullable_to_non_nullable
as String,totalJobs: null == totalJobs ? _self.totalJobs : totalJobs // ignore: cast_nullable_to_non_nullable
as int,totalDurationMins: null == totalDurationMins ? _self.totalDurationMins : totalDurationMins // ignore: cast_nullable_to_non_nullable
as int,avgDurationMins: null == avgDurationMins ? _self.avgDurationMins : avgDurationMins // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [TimeBreakdownItem].
extension TimeBreakdownItemPatterns on TimeBreakdownItem {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimeBreakdownItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimeBreakdownItem() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimeBreakdownItem value)  $default,){
final _that = this;
switch (_that) {
case _TimeBreakdownItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimeBreakdownItem value)?  $default,){
final _that = this;
switch (_that) {
case _TimeBreakdownItem() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String material,  int totalJobs,  int totalDurationMins, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double avgDurationMins)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimeBreakdownItem() when $default != null:
return $default(_that.material,_that.totalJobs,_that.totalDurationMins,_that.avgDurationMins);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String material,  int totalJobs,  int totalDurationMins, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double avgDurationMins)  $default,) {final _that = this;
switch (_that) {
case _TimeBreakdownItem():
return $default(_that.material,_that.totalJobs,_that.totalDurationMins,_that.avgDurationMins);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String material,  int totalJobs,  int totalDurationMins, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double avgDurationMins)?  $default,) {final _that = this;
switch (_that) {
case _TimeBreakdownItem() when $default != null:
return $default(_that.material,_that.totalJobs,_that.totalDurationMins,_that.avgDurationMins);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TimeBreakdownItem implements TimeBreakdownItem {
  const _TimeBreakdownItem({this.material = '', this.totalJobs = 0, this.totalDurationMins = 0, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.avgDurationMins = 0});
  factory _TimeBreakdownItem.fromJson(Map<String, dynamic> json) => _$TimeBreakdownItemFromJson(json);

@override@JsonKey() final  String material;
@override@JsonKey() final  int totalJobs;
@override@JsonKey() final  int totalDurationMins;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double avgDurationMins;

/// Create a copy of TimeBreakdownItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimeBreakdownItemCopyWith<_TimeBreakdownItem> get copyWith => __$TimeBreakdownItemCopyWithImpl<_TimeBreakdownItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TimeBreakdownItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimeBreakdownItem&&(identical(other.material, material) || other.material == material)&&(identical(other.totalJobs, totalJobs) || other.totalJobs == totalJobs)&&(identical(other.totalDurationMins, totalDurationMins) || other.totalDurationMins == totalDurationMins)&&(identical(other.avgDurationMins, avgDurationMins) || other.avgDurationMins == avgDurationMins));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,material,totalJobs,totalDurationMins,avgDurationMins);
}

@override
String toString() {
    return 'TimeBreakdownItem(material: $material, totalJobs: $totalJobs, totalDurationMins: $totalDurationMins, avgDurationMins: $avgDurationMins)';
}


}

/// @nodoc
abstract mixin class _$TimeBreakdownItemCopyWith<$Res> implements $TimeBreakdownItemCopyWith<$Res> {
  factory _$TimeBreakdownItemCopyWith(_TimeBreakdownItem value, $Res Function(_TimeBreakdownItem) _then) = __$TimeBreakdownItemCopyWithImpl;
@override @useResult
$Res call({
 String material, int totalJobs, int totalDurationMins,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double avgDurationMins
});




}
/// @nodoc
class __$TimeBreakdownItemCopyWithImpl<$Res>
    implements _$TimeBreakdownItemCopyWith<$Res> {
  __$TimeBreakdownItemCopyWithImpl(this._self, this._then);

  final _TimeBreakdownItem _self;
  final $Res Function(_TimeBreakdownItem) _then;

/// Create a copy of TimeBreakdownItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? material = null,Object? totalJobs = null,Object? totalDurationMins = null,Object? avgDurationMins = null,}) {
  return _then(_TimeBreakdownItem(
material: null == material ? _self.material : material // ignore: cast_nullable_to_non_nullable
as String,totalJobs: null == totalJobs ? _self.totalJobs : totalJobs // ignore: cast_nullable_to_non_nullable
as int,totalDurationMins: null == totalDurationMins ? _self.totalDurationMins : totalDurationMins // ignore: cast_nullable_to_non_nullable
as int,avgDurationMins: null == avgDurationMins ? _self.avgDurationMins : avgDurationMins // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$PrinterTimeBreakdownItem {

 String get printerId; String get printerName; int get totalJobs; int get totalDurationMins;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get avgDurationMins;
/// Create a copy of PrinterTimeBreakdownItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrinterTimeBreakdownItemCopyWith<PrinterTimeBreakdownItem> get copyWith => _$PrinterTimeBreakdownItemCopyWithImpl<PrinterTimeBreakdownItem>(this as PrinterTimeBreakdownItem, _$identity);

  /// Serializes this PrinterTimeBreakdownItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PrinterTimeBreakdownItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PrinterTimeBreakdownItem&&(identical(other.printerId, _this.printerId) || other.printerId == _this.printerId)&&(identical(other.printerName, _this.printerName) || other.printerName == _this.printerName)&&(identical(other.totalJobs, _this.totalJobs) || other.totalJobs == _this.totalJobs)&&(identical(other.totalDurationMins, _this.totalDurationMins) || other.totalDurationMins == _this.totalDurationMins)&&(identical(other.avgDurationMins, _this.avgDurationMins) || other.avgDurationMins == _this.avgDurationMins));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PrinterTimeBreakdownItem;
  return Object.hash(runtimeType,_this.printerId,_this.printerName,_this.totalJobs,_this.totalDurationMins,_this.avgDurationMins);
}

@override
String toString() {
  final _this = this as PrinterTimeBreakdownItem;
  return 'PrinterTimeBreakdownItem(printerId: ${_this.printerId}, printerName: ${_this.printerName}, totalJobs: ${_this.totalJobs}, totalDurationMins: ${_this.totalDurationMins}, avgDurationMins: ${_this.avgDurationMins})';
}


}

/// @nodoc
abstract mixin class $PrinterTimeBreakdownItemCopyWith<$Res>  {
  factory $PrinterTimeBreakdownItemCopyWith(PrinterTimeBreakdownItem value, $Res Function(PrinterTimeBreakdownItem) _then) = _$PrinterTimeBreakdownItemCopyWithImpl;
@useResult
$Res call({
 String printerId, String printerName, int totalJobs, int totalDurationMins,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double avgDurationMins
});




}
/// @nodoc
class _$PrinterTimeBreakdownItemCopyWithImpl<$Res>
    implements $PrinterTimeBreakdownItemCopyWith<$Res> {
  _$PrinterTimeBreakdownItemCopyWithImpl(this._self, this._then);

  final PrinterTimeBreakdownItem _self;
  final $Res Function(PrinterTimeBreakdownItem) _then;

/// Create a copy of PrinterTimeBreakdownItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? printerId = null,Object? printerName = null,Object? totalJobs = null,Object? totalDurationMins = null,Object? avgDurationMins = null,}) {
  return _then(PrinterTimeBreakdownItem(
printerId: null == printerId ? _self.printerId : printerId // ignore: cast_nullable_to_non_nullable
as String,printerName: null == printerName ? _self.printerName : printerName // ignore: cast_nullable_to_non_nullable
as String,totalJobs: null == totalJobs ? _self.totalJobs : totalJobs // ignore: cast_nullable_to_non_nullable
as int,totalDurationMins: null == totalDurationMins ? _self.totalDurationMins : totalDurationMins // ignore: cast_nullable_to_non_nullable
as int,avgDurationMins: null == avgDurationMins ? _self.avgDurationMins : avgDurationMins // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [PrinterTimeBreakdownItem].
extension PrinterTimeBreakdownItemPatterns on PrinterTimeBreakdownItem {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PrinterTimeBreakdownItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PrinterTimeBreakdownItem() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PrinterTimeBreakdownItem value)  $default,){
final _that = this;
switch (_that) {
case _PrinterTimeBreakdownItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PrinterTimeBreakdownItem value)?  $default,){
final _that = this;
switch (_that) {
case _PrinterTimeBreakdownItem() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String printerId,  String printerName,  int totalJobs,  int totalDurationMins, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double avgDurationMins)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PrinterTimeBreakdownItem() when $default != null:
return $default(_that.printerId,_that.printerName,_that.totalJobs,_that.totalDurationMins,_that.avgDurationMins);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String printerId,  String printerName,  int totalJobs,  int totalDurationMins, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double avgDurationMins)  $default,) {final _that = this;
switch (_that) {
case _PrinterTimeBreakdownItem():
return $default(_that.printerId,_that.printerName,_that.totalJobs,_that.totalDurationMins,_that.avgDurationMins);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String printerId,  String printerName,  int totalJobs,  int totalDurationMins, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double avgDurationMins)?  $default,) {final _that = this;
switch (_that) {
case _PrinterTimeBreakdownItem() when $default != null:
return $default(_that.printerId,_that.printerName,_that.totalJobs,_that.totalDurationMins,_that.avgDurationMins);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PrinterTimeBreakdownItem implements PrinterTimeBreakdownItem {
  const _PrinterTimeBreakdownItem({this.printerId = '', this.printerName = '', this.totalJobs = 0, this.totalDurationMins = 0, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.avgDurationMins = 0});
  factory _PrinterTimeBreakdownItem.fromJson(Map<String, dynamic> json) => _$PrinterTimeBreakdownItemFromJson(json);

@override@JsonKey() final  String printerId;
@override@JsonKey() final  String printerName;
@override@JsonKey() final  int totalJobs;
@override@JsonKey() final  int totalDurationMins;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double avgDurationMins;

/// Create a copy of PrinterTimeBreakdownItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrinterTimeBreakdownItemCopyWith<_PrinterTimeBreakdownItem> get copyWith => __$PrinterTimeBreakdownItemCopyWithImpl<_PrinterTimeBreakdownItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PrinterTimeBreakdownItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PrinterTimeBreakdownItem&&(identical(other.printerId, printerId) || other.printerId == printerId)&&(identical(other.printerName, printerName) || other.printerName == printerName)&&(identical(other.totalJobs, totalJobs) || other.totalJobs == totalJobs)&&(identical(other.totalDurationMins, totalDurationMins) || other.totalDurationMins == totalDurationMins)&&(identical(other.avgDurationMins, avgDurationMins) || other.avgDurationMins == avgDurationMins));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,printerId,printerName,totalJobs,totalDurationMins,avgDurationMins);
}

@override
String toString() {
    return 'PrinterTimeBreakdownItem(printerId: $printerId, printerName: $printerName, totalJobs: $totalJobs, totalDurationMins: $totalDurationMins, avgDurationMins: $avgDurationMins)';
}


}

/// @nodoc
abstract mixin class _$PrinterTimeBreakdownItemCopyWith<$Res> implements $PrinterTimeBreakdownItemCopyWith<$Res> {
  factory _$PrinterTimeBreakdownItemCopyWith(_PrinterTimeBreakdownItem value, $Res Function(_PrinterTimeBreakdownItem) _then) = __$PrinterTimeBreakdownItemCopyWithImpl;
@override @useResult
$Res call({
 String printerId, String printerName, int totalJobs, int totalDurationMins,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double avgDurationMins
});




}
/// @nodoc
class __$PrinterTimeBreakdownItemCopyWithImpl<$Res>
    implements _$PrinterTimeBreakdownItemCopyWith<$Res> {
  __$PrinterTimeBreakdownItemCopyWithImpl(this._self, this._then);

  final _PrinterTimeBreakdownItem _self;
  final $Res Function(_PrinterTimeBreakdownItem) _then;

/// Create a copy of PrinterTimeBreakdownItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? printerId = null,Object? printerName = null,Object? totalJobs = null,Object? totalDurationMins = null,Object? avgDurationMins = null,}) {
  return _then(_PrinterTimeBreakdownItem(
printerId: null == printerId ? _self.printerId : printerId // ignore: cast_nullable_to_non_nullable
as String,printerName: null == printerName ? _self.printerName : printerName // ignore: cast_nullable_to_non_nullable
as String,totalJobs: null == totalJobs ? _self.totalJobs : totalJobs // ignore: cast_nullable_to_non_nullable
as int,totalDurationMins: null == totalDurationMins ? _self.totalDurationMins : totalDurationMins // ignore: cast_nullable_to_non_nullable
as int,avgDurationMins: null == avgDurationMins ? _self.avgDurationMins : avgDurationMins // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$TimeBreakdownResponse {

 List<TimeBreakdownItem> get byMaterial; List<PrinterTimeBreakdownItem> get byPrinter; bool get hasPrinters;
/// Create a copy of TimeBreakdownResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimeBreakdownResponseCopyWith<TimeBreakdownResponse> get copyWith => _$TimeBreakdownResponseCopyWithImpl<TimeBreakdownResponse>(this as TimeBreakdownResponse, _$identity);

  /// Serializes this TimeBreakdownResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TimeBreakdownResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimeBreakdownResponse&&const DeepCollectionEquality().equals(other.byMaterial, _this.byMaterial)&&const DeepCollectionEquality().equals(other.byPrinter, _this.byPrinter)&&(identical(other.hasPrinters, _this.hasPrinters) || other.hasPrinters == _this.hasPrinters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TimeBreakdownResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.byMaterial),const DeepCollectionEquality().hash(_this.byPrinter),_this.hasPrinters);
}

@override
String toString() {
  final _this = this as TimeBreakdownResponse;
  return 'TimeBreakdownResponse(byMaterial: ${_this.byMaterial}, byPrinter: ${_this.byPrinter}, hasPrinters: ${_this.hasPrinters})';
}


}

/// @nodoc
abstract mixin class $TimeBreakdownResponseCopyWith<$Res>  {
  factory $TimeBreakdownResponseCopyWith(TimeBreakdownResponse value, $Res Function(TimeBreakdownResponse) _then) = _$TimeBreakdownResponseCopyWithImpl;
@useResult
$Res call({
 List<TimeBreakdownItem> byMaterial, List<PrinterTimeBreakdownItem> byPrinter, bool hasPrinters
});




}
/// @nodoc
class _$TimeBreakdownResponseCopyWithImpl<$Res>
    implements $TimeBreakdownResponseCopyWith<$Res> {
  _$TimeBreakdownResponseCopyWithImpl(this._self, this._then);

  final TimeBreakdownResponse _self;
  final $Res Function(TimeBreakdownResponse) _then;

/// Create a copy of TimeBreakdownResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? byMaterial = null,Object? byPrinter = null,Object? hasPrinters = null,}) {
  return _then(TimeBreakdownResponse(
byMaterial: null == byMaterial ? _self.byMaterial : byMaterial // ignore: cast_nullable_to_non_nullable
as List<TimeBreakdownItem>,byPrinter: null == byPrinter ? _self.byPrinter : byPrinter // ignore: cast_nullable_to_non_nullable
as List<PrinterTimeBreakdownItem>,hasPrinters: null == hasPrinters ? _self.hasPrinters : hasPrinters // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [TimeBreakdownResponse].
extension TimeBreakdownResponsePatterns on TimeBreakdownResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimeBreakdownResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimeBreakdownResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimeBreakdownResponse value)  $default,){
final _that = this;
switch (_that) {
case _TimeBreakdownResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimeBreakdownResponse value)?  $default,){
final _that = this;
switch (_that) {
case _TimeBreakdownResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<TimeBreakdownItem> byMaterial,  List<PrinterTimeBreakdownItem> byPrinter,  bool hasPrinters)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimeBreakdownResponse() when $default != null:
return $default(_that.byMaterial,_that.byPrinter,_that.hasPrinters);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<TimeBreakdownItem> byMaterial,  List<PrinterTimeBreakdownItem> byPrinter,  bool hasPrinters)  $default,) {final _that = this;
switch (_that) {
case _TimeBreakdownResponse():
return $default(_that.byMaterial,_that.byPrinter,_that.hasPrinters);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<TimeBreakdownItem> byMaterial,  List<PrinterTimeBreakdownItem> byPrinter,  bool hasPrinters)?  $default,) {final _that = this;
switch (_that) {
case _TimeBreakdownResponse() when $default != null:
return $default(_that.byMaterial,_that.byPrinter,_that.hasPrinters);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _TimeBreakdownResponse implements TimeBreakdownResponse {
  const _TimeBreakdownResponse({ List<TimeBreakdownItem> byMaterial = const <TimeBreakdownItem>[],  List<PrinterTimeBreakdownItem> byPrinter = const <PrinterTimeBreakdownItem>[], this.hasPrinters = false}): _byMaterial = byMaterial,_byPrinter = byPrinter;
  factory _TimeBreakdownResponse.fromJson(Map<String, dynamic> json) => _$TimeBreakdownResponseFromJson(json);

 final  List<TimeBreakdownItem> _byMaterial;
@override@JsonKey() List<TimeBreakdownItem> get byMaterial {
  if (_byMaterial is EqualUnmodifiableListView) return _byMaterial;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_byMaterial);
}

 final  List<PrinterTimeBreakdownItem> _byPrinter;
@override@JsonKey() List<PrinterTimeBreakdownItem> get byPrinter {
  if (_byPrinter is EqualUnmodifiableListView) return _byPrinter;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_byPrinter);
}

@override@JsonKey() final  bool hasPrinters;

/// Create a copy of TimeBreakdownResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimeBreakdownResponseCopyWith<_TimeBreakdownResponse> get copyWith => __$TimeBreakdownResponseCopyWithImpl<_TimeBreakdownResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TimeBreakdownResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimeBreakdownResponse&&const DeepCollectionEquality().equals(other.byMaterial, _byMaterial)&&const DeepCollectionEquality().equals(other.byPrinter, _byPrinter)&&(identical(other.hasPrinters, hasPrinters) || other.hasPrinters == hasPrinters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_byMaterial),const DeepCollectionEquality().hash(_byPrinter),hasPrinters);
}

@override
String toString() {
    return 'TimeBreakdownResponse(byMaterial: $byMaterial, byPrinter: $byPrinter, hasPrinters: $hasPrinters)';
}


}

/// @nodoc
abstract mixin class _$TimeBreakdownResponseCopyWith<$Res> implements $TimeBreakdownResponseCopyWith<$Res> {
  factory _$TimeBreakdownResponseCopyWith(_TimeBreakdownResponse value, $Res Function(_TimeBreakdownResponse) _then) = __$TimeBreakdownResponseCopyWithImpl;
@override @useResult
$Res call({
 List<TimeBreakdownItem> byMaterial, List<PrinterTimeBreakdownItem> byPrinter, bool hasPrinters
});




}
/// @nodoc
class __$TimeBreakdownResponseCopyWithImpl<$Res>
    implements _$TimeBreakdownResponseCopyWith<$Res> {
  __$TimeBreakdownResponseCopyWithImpl(this._self, this._then);

  final _TimeBreakdownResponse _self;
  final $Res Function(_TimeBreakdownResponse) _then;

/// Create a copy of TimeBreakdownResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? byMaterial = null,Object? byPrinter = null,Object? hasPrinters = null,}) {
  return _then(_TimeBreakdownResponse(
byMaterial: null == byMaterial ? _self._byMaterial : byMaterial // ignore: cast_nullable_to_non_nullable
as List<TimeBreakdownItem>,byPrinter: null == byPrinter ? _self._byPrinter : byPrinter // ignore: cast_nullable_to_non_nullable
as List<PrinterTimeBreakdownItem>,hasPrinters: null == hasPrinters ? _self.hasPrinters : hasPrinters // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$CostBreakdownItem {

 String get material; int get spoolCount;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get totalSpend;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get avgCostPerGram;
/// Create a copy of CostBreakdownItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CostBreakdownItemCopyWith<CostBreakdownItem> get copyWith => _$CostBreakdownItemCopyWithImpl<CostBreakdownItem>(this as CostBreakdownItem, _$identity);

  /// Serializes this CostBreakdownItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CostBreakdownItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CostBreakdownItem&&(identical(other.material, _this.material) || other.material == _this.material)&&(identical(other.spoolCount, _this.spoolCount) || other.spoolCount == _this.spoolCount)&&(identical(other.totalSpend, _this.totalSpend) || other.totalSpend == _this.totalSpend)&&(identical(other.avgCostPerGram, _this.avgCostPerGram) || other.avgCostPerGram == _this.avgCostPerGram));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CostBreakdownItem;
  return Object.hash(runtimeType,_this.material,_this.spoolCount,_this.totalSpend,_this.avgCostPerGram);
}

@override
String toString() {
  final _this = this as CostBreakdownItem;
  return 'CostBreakdownItem(material: ${_this.material}, spoolCount: ${_this.spoolCount}, totalSpend: ${_this.totalSpend}, avgCostPerGram: ${_this.avgCostPerGram})';
}


}

/// @nodoc
abstract mixin class $CostBreakdownItemCopyWith<$Res>  {
  factory $CostBreakdownItemCopyWith(CostBreakdownItem value, $Res Function(CostBreakdownItem) _then) = _$CostBreakdownItemCopyWithImpl;
@useResult
$Res call({
 String material, int spoolCount,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double totalSpend,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double avgCostPerGram
});




}
/// @nodoc
class _$CostBreakdownItemCopyWithImpl<$Res>
    implements $CostBreakdownItemCopyWith<$Res> {
  _$CostBreakdownItemCopyWithImpl(this._self, this._then);

  final CostBreakdownItem _self;
  final $Res Function(CostBreakdownItem) _then;

/// Create a copy of CostBreakdownItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? material = null,Object? spoolCount = null,Object? totalSpend = null,Object? avgCostPerGram = null,}) {
  return _then(CostBreakdownItem(
material: null == material ? _self.material : material // ignore: cast_nullable_to_non_nullable
as String,spoolCount: null == spoolCount ? _self.spoolCount : spoolCount // ignore: cast_nullable_to_non_nullable
as int,totalSpend: null == totalSpend ? _self.totalSpend : totalSpend // ignore: cast_nullable_to_non_nullable
as double,avgCostPerGram: null == avgCostPerGram ? _self.avgCostPerGram : avgCostPerGram // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [CostBreakdownItem].
extension CostBreakdownItemPatterns on CostBreakdownItem {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CostBreakdownItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CostBreakdownItem() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CostBreakdownItem value)  $default,){
final _that = this;
switch (_that) {
case _CostBreakdownItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CostBreakdownItem value)?  $default,){
final _that = this;
switch (_that) {
case _CostBreakdownItem() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String material,  int spoolCount, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double totalSpend, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double avgCostPerGram)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CostBreakdownItem() when $default != null:
return $default(_that.material,_that.spoolCount,_that.totalSpend,_that.avgCostPerGram);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String material,  int spoolCount, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double totalSpend, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double avgCostPerGram)  $default,) {final _that = this;
switch (_that) {
case _CostBreakdownItem():
return $default(_that.material,_that.spoolCount,_that.totalSpend,_that.avgCostPerGram);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String material,  int spoolCount, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double totalSpend, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double avgCostPerGram)?  $default,) {final _that = this;
switch (_that) {
case _CostBreakdownItem() when $default != null:
return $default(_that.material,_that.spoolCount,_that.totalSpend,_that.avgCostPerGram);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CostBreakdownItem implements CostBreakdownItem {
  const _CostBreakdownItem({this.material = '', this.spoolCount = 0, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.totalSpend = 0, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.avgCostPerGram = 0});
  factory _CostBreakdownItem.fromJson(Map<String, dynamic> json) => _$CostBreakdownItemFromJson(json);

@override@JsonKey() final  String material;
@override@JsonKey() final  int spoolCount;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double totalSpend;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double avgCostPerGram;

/// Create a copy of CostBreakdownItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CostBreakdownItemCopyWith<_CostBreakdownItem> get copyWith => __$CostBreakdownItemCopyWithImpl<_CostBreakdownItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CostBreakdownItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CostBreakdownItem&&(identical(other.material, material) || other.material == material)&&(identical(other.spoolCount, spoolCount) || other.spoolCount == spoolCount)&&(identical(other.totalSpend, totalSpend) || other.totalSpend == totalSpend)&&(identical(other.avgCostPerGram, avgCostPerGram) || other.avgCostPerGram == avgCostPerGram));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,material,spoolCount,totalSpend,avgCostPerGram);
}

@override
String toString() {
    return 'CostBreakdownItem(material: $material, spoolCount: $spoolCount, totalSpend: $totalSpend, avgCostPerGram: $avgCostPerGram)';
}


}

/// @nodoc
abstract mixin class _$CostBreakdownItemCopyWith<$Res> implements $CostBreakdownItemCopyWith<$Res> {
  factory _$CostBreakdownItemCopyWith(_CostBreakdownItem value, $Res Function(_CostBreakdownItem) _then) = __$CostBreakdownItemCopyWithImpl;
@override @useResult
$Res call({
 String material, int spoolCount,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double totalSpend,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double avgCostPerGram
});




}
/// @nodoc
class __$CostBreakdownItemCopyWithImpl<$Res>
    implements _$CostBreakdownItemCopyWith<$Res> {
  __$CostBreakdownItemCopyWithImpl(this._self, this._then);

  final _CostBreakdownItem _self;
  final $Res Function(_CostBreakdownItem) _then;

/// Create a copy of CostBreakdownItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? material = null,Object? spoolCount = null,Object? totalSpend = null,Object? avgCostPerGram = null,}) {
  return _then(_CostBreakdownItem(
material: null == material ? _self.material : material // ignore: cast_nullable_to_non_nullable
as String,spoolCount: null == spoolCount ? _self.spoolCount : spoolCount // ignore: cast_nullable_to_non_nullable
as int,totalSpend: null == totalSpend ? _self.totalSpend : totalSpend // ignore: cast_nullable_to_non_nullable
as double,avgCostPerGram: null == avgCostPerGram ? _self.avgCostPerGram : avgCostPerGram // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$CostBreakdownResponse {

 List<CostBreakdownItem> get byMaterial;
/// Create a copy of CostBreakdownResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CostBreakdownResponseCopyWith<CostBreakdownResponse> get copyWith => _$CostBreakdownResponseCopyWithImpl<CostBreakdownResponse>(this as CostBreakdownResponse, _$identity);

  /// Serializes this CostBreakdownResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CostBreakdownResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CostBreakdownResponse&&const DeepCollectionEquality().equals(other.byMaterial, _this.byMaterial));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CostBreakdownResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.byMaterial));
}

@override
String toString() {
  final _this = this as CostBreakdownResponse;
  return 'CostBreakdownResponse(byMaterial: ${_this.byMaterial})';
}


}

/// @nodoc
abstract mixin class $CostBreakdownResponseCopyWith<$Res>  {
  factory $CostBreakdownResponseCopyWith(CostBreakdownResponse value, $Res Function(CostBreakdownResponse) _then) = _$CostBreakdownResponseCopyWithImpl;
@useResult
$Res call({
 List<CostBreakdownItem> byMaterial
});




}
/// @nodoc
class _$CostBreakdownResponseCopyWithImpl<$Res>
    implements $CostBreakdownResponseCopyWith<$Res> {
  _$CostBreakdownResponseCopyWithImpl(this._self, this._then);

  final CostBreakdownResponse _self;
  final $Res Function(CostBreakdownResponse) _then;

/// Create a copy of CostBreakdownResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? byMaterial = null,}) {
  return _then(CostBreakdownResponse(
byMaterial: null == byMaterial ? _self.byMaterial : byMaterial // ignore: cast_nullable_to_non_nullable
as List<CostBreakdownItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [CostBreakdownResponse].
extension CostBreakdownResponsePatterns on CostBreakdownResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CostBreakdownResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CostBreakdownResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CostBreakdownResponse value)  $default,){
final _that = this;
switch (_that) {
case _CostBreakdownResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CostBreakdownResponse value)?  $default,){
final _that = this;
switch (_that) {
case _CostBreakdownResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CostBreakdownItem> byMaterial)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CostBreakdownResponse() when $default != null:
return $default(_that.byMaterial);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CostBreakdownItem> byMaterial)  $default,) {final _that = this;
switch (_that) {
case _CostBreakdownResponse():
return $default(_that.byMaterial);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CostBreakdownItem> byMaterial)?  $default,) {final _that = this;
switch (_that) {
case _CostBreakdownResponse() when $default != null:
return $default(_that.byMaterial);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _CostBreakdownResponse implements CostBreakdownResponse {
  const _CostBreakdownResponse({ List<CostBreakdownItem> byMaterial = const <CostBreakdownItem>[]}): _byMaterial = byMaterial;
  factory _CostBreakdownResponse.fromJson(Map<String, dynamic> json) => _$CostBreakdownResponseFromJson(json);

 final  List<CostBreakdownItem> _byMaterial;
@override@JsonKey() List<CostBreakdownItem> get byMaterial {
  if (_byMaterial is EqualUnmodifiableListView) return _byMaterial;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_byMaterial);
}


/// Create a copy of CostBreakdownResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CostBreakdownResponseCopyWith<_CostBreakdownResponse> get copyWith => __$CostBreakdownResponseCopyWithImpl<_CostBreakdownResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CostBreakdownResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CostBreakdownResponse&&const DeepCollectionEquality().equals(other.byMaterial, _byMaterial));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_byMaterial));
}

@override
String toString() {
    return 'CostBreakdownResponse(byMaterial: $byMaterial)';
}


}

/// @nodoc
abstract mixin class _$CostBreakdownResponseCopyWith<$Res> implements $CostBreakdownResponseCopyWith<$Res> {
  factory _$CostBreakdownResponseCopyWith(_CostBreakdownResponse value, $Res Function(_CostBreakdownResponse) _then) = __$CostBreakdownResponseCopyWithImpl;
@override @useResult
$Res call({
 List<CostBreakdownItem> byMaterial
});




}
/// @nodoc
class __$CostBreakdownResponseCopyWithImpl<$Res>
    implements _$CostBreakdownResponseCopyWith<$Res> {
  __$CostBreakdownResponseCopyWithImpl(this._self, this._then);

  final _CostBreakdownResponse _self;
  final $Res Function(_CostBreakdownResponse) _then;

/// Create a copy of CostBreakdownResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? byMaterial = null,}) {
  return _then(_CostBreakdownResponse(
byMaterial: null == byMaterial ? _self._byMaterial : byMaterial // ignore: cast_nullable_to_non_nullable
as List<CostBreakdownItem>,
  ));
}


}


/// @nodoc
mixin _$SettingsCreate {

@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get lowStockThreshold; int get analyticsWindowMonths; int get historyRetentionMonths; bool get autoArchiveEmpty; bool get externalCatalogEnabled;
/// Create a copy of SettingsCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsCreateCopyWith<SettingsCreate> get copyWith => _$SettingsCreateCopyWithImpl<SettingsCreate>(this as SettingsCreate, _$identity);

  /// Serializes this SettingsCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SettingsCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsCreate&&(identical(other.lowStockThreshold, _this.lowStockThreshold) || other.lowStockThreshold == _this.lowStockThreshold)&&(identical(other.analyticsWindowMonths, _this.analyticsWindowMonths) || other.analyticsWindowMonths == _this.analyticsWindowMonths)&&(identical(other.historyRetentionMonths, _this.historyRetentionMonths) || other.historyRetentionMonths == _this.historyRetentionMonths)&&(identical(other.autoArchiveEmpty, _this.autoArchiveEmpty) || other.autoArchiveEmpty == _this.autoArchiveEmpty)&&(identical(other.externalCatalogEnabled, _this.externalCatalogEnabled) || other.externalCatalogEnabled == _this.externalCatalogEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SettingsCreate;
  return Object.hash(runtimeType,_this.lowStockThreshold,_this.analyticsWindowMonths,_this.historyRetentionMonths,_this.autoArchiveEmpty,_this.externalCatalogEnabled);
}

@override
String toString() {
  final _this = this as SettingsCreate;
  return 'SettingsCreate(lowStockThreshold: ${_this.lowStockThreshold}, analyticsWindowMonths: ${_this.analyticsWindowMonths}, historyRetentionMonths: ${_this.historyRetentionMonths}, autoArchiveEmpty: ${_this.autoArchiveEmpty}, externalCatalogEnabled: ${_this.externalCatalogEnabled})';
}


}

/// @nodoc
abstract mixin class $SettingsCreateCopyWith<$Res>  {
  factory $SettingsCreateCopyWith(SettingsCreate value, $Res Function(SettingsCreate) _then) = _$SettingsCreateCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double lowStockThreshold, int analyticsWindowMonths, int historyRetentionMonths, bool autoArchiveEmpty, bool externalCatalogEnabled
});




}
/// @nodoc
class _$SettingsCreateCopyWithImpl<$Res>
    implements $SettingsCreateCopyWith<$Res> {
  _$SettingsCreateCopyWithImpl(this._self, this._then);

  final SettingsCreate _self;
  final $Res Function(SettingsCreate) _then;

/// Create a copy of SettingsCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lowStockThreshold = null,Object? analyticsWindowMonths = null,Object? historyRetentionMonths = null,Object? autoArchiveEmpty = null,Object? externalCatalogEnabled = null,}) {
  return _then(SettingsCreate(
lowStockThreshold: null == lowStockThreshold ? _self.lowStockThreshold : lowStockThreshold // ignore: cast_nullable_to_non_nullable
as double,analyticsWindowMonths: null == analyticsWindowMonths ? _self.analyticsWindowMonths : analyticsWindowMonths // ignore: cast_nullable_to_non_nullable
as int,historyRetentionMonths: null == historyRetentionMonths ? _self.historyRetentionMonths : historyRetentionMonths // ignore: cast_nullable_to_non_nullable
as int,autoArchiveEmpty: null == autoArchiveEmpty ? _self.autoArchiveEmpty : autoArchiveEmpty // ignore: cast_nullable_to_non_nullable
as bool,externalCatalogEnabled: null == externalCatalogEnabled ? _self.externalCatalogEnabled : externalCatalogEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SettingsCreate].
extension SettingsCreatePatterns on SettingsCreate {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SettingsCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SettingsCreate() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SettingsCreate value)  $default,){
final _that = this;
switch (_that) {
case _SettingsCreate():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SettingsCreate value)?  $default,){
final _that = this;
switch (_that) {
case _SettingsCreate() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double lowStockThreshold,  int analyticsWindowMonths,  int historyRetentionMonths,  bool autoArchiveEmpty,  bool externalCatalogEnabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SettingsCreate() when $default != null:
return $default(_that.lowStockThreshold,_that.analyticsWindowMonths,_that.historyRetentionMonths,_that.autoArchiveEmpty,_that.externalCatalogEnabled);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double lowStockThreshold,  int analyticsWindowMonths,  int historyRetentionMonths,  bool autoArchiveEmpty,  bool externalCatalogEnabled)  $default,) {final _that = this;
switch (_that) {
case _SettingsCreate():
return $default(_that.lowStockThreshold,_that.analyticsWindowMonths,_that.historyRetentionMonths,_that.autoArchiveEmpty,_that.externalCatalogEnabled);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double lowStockThreshold,  int analyticsWindowMonths,  int historyRetentionMonths,  bool autoArchiveEmpty,  bool externalCatalogEnabled)?  $default,) {final _that = this;
switch (_that) {
case _SettingsCreate() when $default != null:
return $default(_that.lowStockThreshold,_that.analyticsWindowMonths,_that.historyRetentionMonths,_that.autoArchiveEmpty,_that.externalCatalogEnabled);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SettingsCreate implements SettingsCreate {
  const _SettingsCreate({@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.lowStockThreshold = 0.10, this.analyticsWindowMonths = 3, this.historyRetentionMonths = 12, this.autoArchiveEmpty = true, this.externalCatalogEnabled = false});
  factory _SettingsCreate.fromJson(Map<String, dynamic> json) => _$SettingsCreateFromJson(json);

@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double lowStockThreshold;
@override@JsonKey() final  int analyticsWindowMonths;
@override@JsonKey() final  int historyRetentionMonths;
@override@JsonKey() final  bool autoArchiveEmpty;
@override@JsonKey() final  bool externalCatalogEnabled;

/// Create a copy of SettingsCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SettingsCreateCopyWith<_SettingsCreate> get copyWith => __$SettingsCreateCopyWithImpl<_SettingsCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SettingsCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SettingsCreate&&(identical(other.lowStockThreshold, lowStockThreshold) || other.lowStockThreshold == lowStockThreshold)&&(identical(other.analyticsWindowMonths, analyticsWindowMonths) || other.analyticsWindowMonths == analyticsWindowMonths)&&(identical(other.historyRetentionMonths, historyRetentionMonths) || other.historyRetentionMonths == historyRetentionMonths)&&(identical(other.autoArchiveEmpty, autoArchiveEmpty) || other.autoArchiveEmpty == autoArchiveEmpty)&&(identical(other.externalCatalogEnabled, externalCatalogEnabled) || other.externalCatalogEnabled == externalCatalogEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lowStockThreshold,analyticsWindowMonths,historyRetentionMonths,autoArchiveEmpty,externalCatalogEnabled);
}

@override
String toString() {
    return 'SettingsCreate(lowStockThreshold: $lowStockThreshold, analyticsWindowMonths: $analyticsWindowMonths, historyRetentionMonths: $historyRetentionMonths, autoArchiveEmpty: $autoArchiveEmpty, externalCatalogEnabled: $externalCatalogEnabled)';
}


}

/// @nodoc
abstract mixin class _$SettingsCreateCopyWith<$Res> implements $SettingsCreateCopyWith<$Res> {
  factory _$SettingsCreateCopyWith(_SettingsCreate value, $Res Function(_SettingsCreate) _then) = __$SettingsCreateCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double lowStockThreshold, int analyticsWindowMonths, int historyRetentionMonths, bool autoArchiveEmpty, bool externalCatalogEnabled
});




}
/// @nodoc
class __$SettingsCreateCopyWithImpl<$Res>
    implements _$SettingsCreateCopyWith<$Res> {
  __$SettingsCreateCopyWithImpl(this._self, this._then);

  final _SettingsCreate _self;
  final $Res Function(_SettingsCreate) _then;

/// Create a copy of SettingsCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lowStockThreshold = null,Object? analyticsWindowMonths = null,Object? historyRetentionMonths = null,Object? autoArchiveEmpty = null,Object? externalCatalogEnabled = null,}) {
  return _then(_SettingsCreate(
lowStockThreshold: null == lowStockThreshold ? _self.lowStockThreshold : lowStockThreshold // ignore: cast_nullable_to_non_nullable
as double,analyticsWindowMonths: null == analyticsWindowMonths ? _self.analyticsWindowMonths : analyticsWindowMonths // ignore: cast_nullable_to_non_nullable
as int,historyRetentionMonths: null == historyRetentionMonths ? _self.historyRetentionMonths : historyRetentionMonths // ignore: cast_nullable_to_non_nullable
as int,autoArchiveEmpty: null == autoArchiveEmpty ? _self.autoArchiveEmpty : autoArchiveEmpty // ignore: cast_nullable_to_non_nullable
as bool,externalCatalogEnabled: null == externalCatalogEnabled ? _self.externalCatalogEnabled : externalCatalogEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$SettingsUpdate {

@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? get lowStockThreshold; int? get analyticsWindowMonths; int? get historyRetentionMonths;@JsonKey(includeIfNull: false) bool? get autoArchiveEmpty;@JsonKey(includeIfNull: false) bool? get externalCatalogEnabled;
/// Create a copy of SettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsUpdateCopyWith<SettingsUpdate> get copyWith => _$SettingsUpdateCopyWithImpl<SettingsUpdate>(this as SettingsUpdate, _$identity);

  /// Serializes this SettingsUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SettingsUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsUpdate&&(identical(other.lowStockThreshold, _this.lowStockThreshold) || other.lowStockThreshold == _this.lowStockThreshold)&&(identical(other.analyticsWindowMonths, _this.analyticsWindowMonths) || other.analyticsWindowMonths == _this.analyticsWindowMonths)&&(identical(other.historyRetentionMonths, _this.historyRetentionMonths) || other.historyRetentionMonths == _this.historyRetentionMonths)&&(identical(other.autoArchiveEmpty, _this.autoArchiveEmpty) || other.autoArchiveEmpty == _this.autoArchiveEmpty)&&(identical(other.externalCatalogEnabled, _this.externalCatalogEnabled) || other.externalCatalogEnabled == _this.externalCatalogEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SettingsUpdate;
  return Object.hash(runtimeType,_this.lowStockThreshold,_this.analyticsWindowMonths,_this.historyRetentionMonths,_this.autoArchiveEmpty,_this.externalCatalogEnabled);
}

@override
String toString() {
  final _this = this as SettingsUpdate;
  return 'SettingsUpdate(lowStockThreshold: ${_this.lowStockThreshold}, analyticsWindowMonths: ${_this.analyticsWindowMonths}, historyRetentionMonths: ${_this.historyRetentionMonths}, autoArchiveEmpty: ${_this.autoArchiveEmpty}, externalCatalogEnabled: ${_this.externalCatalogEnabled})';
}


}

/// @nodoc
abstract mixin class $SettingsUpdateCopyWith<$Res>  {
  factory $SettingsUpdateCopyWith(SettingsUpdate value, $Res Function(SettingsUpdate) _then) = _$SettingsUpdateCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? lowStockThreshold, int? analyticsWindowMonths, int? historyRetentionMonths,@JsonKey(includeIfNull: false) bool? autoArchiveEmpty,@JsonKey(includeIfNull: false) bool? externalCatalogEnabled
});




}
/// @nodoc
class _$SettingsUpdateCopyWithImpl<$Res>
    implements $SettingsUpdateCopyWith<$Res> {
  _$SettingsUpdateCopyWithImpl(this._self, this._then);

  final SettingsUpdate _self;
  final $Res Function(SettingsUpdate) _then;

/// Create a copy of SettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lowStockThreshold = freezed,Object? analyticsWindowMonths = freezed,Object? historyRetentionMonths = freezed,Object? autoArchiveEmpty = freezed,Object? externalCatalogEnabled = freezed,}) {
  return _then(SettingsUpdate(
lowStockThreshold: freezed == lowStockThreshold ? _self.lowStockThreshold : lowStockThreshold // ignore: cast_nullable_to_non_nullable
as double?,analyticsWindowMonths: freezed == analyticsWindowMonths ? _self.analyticsWindowMonths : analyticsWindowMonths // ignore: cast_nullable_to_non_nullable
as int?,historyRetentionMonths: freezed == historyRetentionMonths ? _self.historyRetentionMonths : historyRetentionMonths // ignore: cast_nullable_to_non_nullable
as int?,autoArchiveEmpty: freezed == autoArchiveEmpty ? _self.autoArchiveEmpty : autoArchiveEmpty // ignore: cast_nullable_to_non_nullable
as bool?,externalCatalogEnabled: freezed == externalCatalogEnabled ? _self.externalCatalogEnabled : externalCatalogEnabled // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [SettingsUpdate].
extension SettingsUpdatePatterns on SettingsUpdate {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SettingsUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SettingsUpdate() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SettingsUpdate value)  $default,){
final _that = this;
switch (_that) {
case _SettingsUpdate():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SettingsUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _SettingsUpdate() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? lowStockThreshold,  int? analyticsWindowMonths,  int? historyRetentionMonths, @JsonKey(includeIfNull: false)  bool? autoArchiveEmpty, @JsonKey(includeIfNull: false)  bool? externalCatalogEnabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SettingsUpdate() when $default != null:
return $default(_that.lowStockThreshold,_that.analyticsWindowMonths,_that.historyRetentionMonths,_that.autoArchiveEmpty,_that.externalCatalogEnabled);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? lowStockThreshold,  int? analyticsWindowMonths,  int? historyRetentionMonths, @JsonKey(includeIfNull: false)  bool? autoArchiveEmpty, @JsonKey(includeIfNull: false)  bool? externalCatalogEnabled)  $default,) {final _that = this;
switch (_that) {
case _SettingsUpdate():
return $default(_that.lowStockThreshold,_that.analyticsWindowMonths,_that.historyRetentionMonths,_that.autoArchiveEmpty,_that.externalCatalogEnabled);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? lowStockThreshold,  int? analyticsWindowMonths,  int? historyRetentionMonths, @JsonKey(includeIfNull: false)  bool? autoArchiveEmpty, @JsonKey(includeIfNull: false)  bool? externalCatalogEnabled)?  $default,) {final _that = this;
switch (_that) {
case _SettingsUpdate() when $default != null:
return $default(_that.lowStockThreshold,_that.analyticsWindowMonths,_that.historyRetentionMonths,_that.autoArchiveEmpty,_that.externalCatalogEnabled);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SettingsUpdate implements SettingsUpdate {
  const _SettingsUpdate({@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) this.lowStockThreshold, this.analyticsWindowMonths, this.historyRetentionMonths, @JsonKey(includeIfNull: false) this.autoArchiveEmpty, @JsonKey(includeIfNull: false) this.externalCatalogEnabled});
  factory _SettingsUpdate.fromJson(Map<String, dynamic> json) => _$SettingsUpdateFromJson(json);

@override@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) final  double? lowStockThreshold;
@override final  int? analyticsWindowMonths;
@override final  int? historyRetentionMonths;
@override@JsonKey(includeIfNull: false) final  bool? autoArchiveEmpty;
@override@JsonKey(includeIfNull: false) final  bool? externalCatalogEnabled;

/// Create a copy of SettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SettingsUpdateCopyWith<_SettingsUpdate> get copyWith => __$SettingsUpdateCopyWithImpl<_SettingsUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SettingsUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SettingsUpdate&&(identical(other.lowStockThreshold, lowStockThreshold) || other.lowStockThreshold == lowStockThreshold)&&(identical(other.analyticsWindowMonths, analyticsWindowMonths) || other.analyticsWindowMonths == analyticsWindowMonths)&&(identical(other.historyRetentionMonths, historyRetentionMonths) || other.historyRetentionMonths == historyRetentionMonths)&&(identical(other.autoArchiveEmpty, autoArchiveEmpty) || other.autoArchiveEmpty == autoArchiveEmpty)&&(identical(other.externalCatalogEnabled, externalCatalogEnabled) || other.externalCatalogEnabled == externalCatalogEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lowStockThreshold,analyticsWindowMonths,historyRetentionMonths,autoArchiveEmpty,externalCatalogEnabled);
}

@override
String toString() {
    return 'SettingsUpdate(lowStockThreshold: $lowStockThreshold, analyticsWindowMonths: $analyticsWindowMonths, historyRetentionMonths: $historyRetentionMonths, autoArchiveEmpty: $autoArchiveEmpty, externalCatalogEnabled: $externalCatalogEnabled)';
}


}

/// @nodoc
abstract mixin class _$SettingsUpdateCopyWith<$Res> implements $SettingsUpdateCopyWith<$Res> {
  factory _$SettingsUpdateCopyWith(_SettingsUpdate value, $Res Function(_SettingsUpdate) _then) = __$SettingsUpdateCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? lowStockThreshold, int? analyticsWindowMonths, int? historyRetentionMonths,@JsonKey(includeIfNull: false) bool? autoArchiveEmpty,@JsonKey(includeIfNull: false) bool? externalCatalogEnabled
});




}
/// @nodoc
class __$SettingsUpdateCopyWithImpl<$Res>
    implements _$SettingsUpdateCopyWith<$Res> {
  __$SettingsUpdateCopyWithImpl(this._self, this._then);

  final _SettingsUpdate _self;
  final $Res Function(_SettingsUpdate) _then;

/// Create a copy of SettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lowStockThreshold = freezed,Object? analyticsWindowMonths = freezed,Object? historyRetentionMonths = freezed,Object? autoArchiveEmpty = freezed,Object? externalCatalogEnabled = freezed,}) {
  return _then(_SettingsUpdate(
lowStockThreshold: freezed == lowStockThreshold ? _self.lowStockThreshold : lowStockThreshold // ignore: cast_nullable_to_non_nullable
as double?,analyticsWindowMonths: freezed == analyticsWindowMonths ? _self.analyticsWindowMonths : analyticsWindowMonths // ignore: cast_nullable_to_non_nullable
as int?,historyRetentionMonths: freezed == historyRetentionMonths ? _self.historyRetentionMonths : historyRetentionMonths // ignore: cast_nullable_to_non_nullable
as int?,autoArchiveEmpty: freezed == autoArchiveEmpty ? _self.autoArchiveEmpty : autoArchiveEmpty // ignore: cast_nullable_to_non_nullable
as bool?,externalCatalogEnabled: freezed == externalCatalogEnabled ? _self.externalCatalogEnabled : externalCatalogEnabled // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$SettingsOut {

@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get lowStockThreshold; int get analyticsWindowMonths; int get historyRetentionMonths; bool get autoArchiveEmpty; bool get externalCatalogEnabled;
/// Create a copy of SettingsOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsOutCopyWith<SettingsOut> get copyWith => _$SettingsOutCopyWithImpl<SettingsOut>(this as SettingsOut, _$identity);

  /// Serializes this SettingsOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SettingsOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsOut&&(identical(other.lowStockThreshold, _this.lowStockThreshold) || other.lowStockThreshold == _this.lowStockThreshold)&&(identical(other.analyticsWindowMonths, _this.analyticsWindowMonths) || other.analyticsWindowMonths == _this.analyticsWindowMonths)&&(identical(other.historyRetentionMonths, _this.historyRetentionMonths) || other.historyRetentionMonths == _this.historyRetentionMonths)&&(identical(other.autoArchiveEmpty, _this.autoArchiveEmpty) || other.autoArchiveEmpty == _this.autoArchiveEmpty)&&(identical(other.externalCatalogEnabled, _this.externalCatalogEnabled) || other.externalCatalogEnabled == _this.externalCatalogEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SettingsOut;
  return Object.hash(runtimeType,_this.lowStockThreshold,_this.analyticsWindowMonths,_this.historyRetentionMonths,_this.autoArchiveEmpty,_this.externalCatalogEnabled);
}

@override
String toString() {
  final _this = this as SettingsOut;
  return 'SettingsOut(lowStockThreshold: ${_this.lowStockThreshold}, analyticsWindowMonths: ${_this.analyticsWindowMonths}, historyRetentionMonths: ${_this.historyRetentionMonths}, autoArchiveEmpty: ${_this.autoArchiveEmpty}, externalCatalogEnabled: ${_this.externalCatalogEnabled})';
}


}

/// @nodoc
abstract mixin class $SettingsOutCopyWith<$Res>  {
  factory $SettingsOutCopyWith(SettingsOut value, $Res Function(SettingsOut) _then) = _$SettingsOutCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double lowStockThreshold, int analyticsWindowMonths, int historyRetentionMonths, bool autoArchiveEmpty, bool externalCatalogEnabled
});




}
/// @nodoc
class _$SettingsOutCopyWithImpl<$Res>
    implements $SettingsOutCopyWith<$Res> {
  _$SettingsOutCopyWithImpl(this._self, this._then);

  final SettingsOut _self;
  final $Res Function(SettingsOut) _then;

/// Create a copy of SettingsOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lowStockThreshold = null,Object? analyticsWindowMonths = null,Object? historyRetentionMonths = null,Object? autoArchiveEmpty = null,Object? externalCatalogEnabled = null,}) {
  return _then(SettingsOut(
lowStockThreshold: null == lowStockThreshold ? _self.lowStockThreshold : lowStockThreshold // ignore: cast_nullable_to_non_nullable
as double,analyticsWindowMonths: null == analyticsWindowMonths ? _self.analyticsWindowMonths : analyticsWindowMonths // ignore: cast_nullable_to_non_nullable
as int,historyRetentionMonths: null == historyRetentionMonths ? _self.historyRetentionMonths : historyRetentionMonths // ignore: cast_nullable_to_non_nullable
as int,autoArchiveEmpty: null == autoArchiveEmpty ? _self.autoArchiveEmpty : autoArchiveEmpty // ignore: cast_nullable_to_non_nullable
as bool,externalCatalogEnabled: null == externalCatalogEnabled ? _self.externalCatalogEnabled : externalCatalogEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SettingsOut].
extension SettingsOutPatterns on SettingsOut {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SettingsOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SettingsOut() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SettingsOut value)  $default,){
final _that = this;
switch (_that) {
case _SettingsOut():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SettingsOut value)?  $default,){
final _that = this;
switch (_that) {
case _SettingsOut() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double lowStockThreshold,  int analyticsWindowMonths,  int historyRetentionMonths,  bool autoArchiveEmpty,  bool externalCatalogEnabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SettingsOut() when $default != null:
return $default(_that.lowStockThreshold,_that.analyticsWindowMonths,_that.historyRetentionMonths,_that.autoArchiveEmpty,_that.externalCatalogEnabled);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double lowStockThreshold,  int analyticsWindowMonths,  int historyRetentionMonths,  bool autoArchiveEmpty,  bool externalCatalogEnabled)  $default,) {final _that = this;
switch (_that) {
case _SettingsOut():
return $default(_that.lowStockThreshold,_that.analyticsWindowMonths,_that.historyRetentionMonths,_that.autoArchiveEmpty,_that.externalCatalogEnabled);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double lowStockThreshold,  int analyticsWindowMonths,  int historyRetentionMonths,  bool autoArchiveEmpty,  bool externalCatalogEnabled)?  $default,) {final _that = this;
switch (_that) {
case _SettingsOut() when $default != null:
return $default(_that.lowStockThreshold,_that.analyticsWindowMonths,_that.historyRetentionMonths,_that.autoArchiveEmpty,_that.externalCatalogEnabled);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SettingsOut implements SettingsOut {
  const _SettingsOut({@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.lowStockThreshold = 0.10, this.analyticsWindowMonths = 3, this.historyRetentionMonths = 12, this.autoArchiveEmpty = true, this.externalCatalogEnabled = false});
  factory _SettingsOut.fromJson(Map<String, dynamic> json) => _$SettingsOutFromJson(json);

@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double lowStockThreshold;
@override@JsonKey() final  int analyticsWindowMonths;
@override@JsonKey() final  int historyRetentionMonths;
@override@JsonKey() final  bool autoArchiveEmpty;
@override@JsonKey() final  bool externalCatalogEnabled;

/// Create a copy of SettingsOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SettingsOutCopyWith<_SettingsOut> get copyWith => __$SettingsOutCopyWithImpl<_SettingsOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SettingsOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SettingsOut&&(identical(other.lowStockThreshold, lowStockThreshold) || other.lowStockThreshold == lowStockThreshold)&&(identical(other.analyticsWindowMonths, analyticsWindowMonths) || other.analyticsWindowMonths == analyticsWindowMonths)&&(identical(other.historyRetentionMonths, historyRetentionMonths) || other.historyRetentionMonths == historyRetentionMonths)&&(identical(other.autoArchiveEmpty, autoArchiveEmpty) || other.autoArchiveEmpty == autoArchiveEmpty)&&(identical(other.externalCatalogEnabled, externalCatalogEnabled) || other.externalCatalogEnabled == externalCatalogEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lowStockThreshold,analyticsWindowMonths,historyRetentionMonths,autoArchiveEmpty,externalCatalogEnabled);
}

@override
String toString() {
    return 'SettingsOut(lowStockThreshold: $lowStockThreshold, analyticsWindowMonths: $analyticsWindowMonths, historyRetentionMonths: $historyRetentionMonths, autoArchiveEmpty: $autoArchiveEmpty, externalCatalogEnabled: $externalCatalogEnabled)';
}


}

/// @nodoc
abstract mixin class _$SettingsOutCopyWith<$Res> implements $SettingsOutCopyWith<$Res> {
  factory _$SettingsOutCopyWith(_SettingsOut value, $Res Function(_SettingsOut) _then) = __$SettingsOutCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double lowStockThreshold, int analyticsWindowMonths, int historyRetentionMonths, bool autoArchiveEmpty, bool externalCatalogEnabled
});




}
/// @nodoc
class __$SettingsOutCopyWithImpl<$Res>
    implements _$SettingsOutCopyWith<$Res> {
  __$SettingsOutCopyWithImpl(this._self, this._then);

  final _SettingsOut _self;
  final $Res Function(_SettingsOut) _then;

/// Create a copy of SettingsOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lowStockThreshold = null,Object? analyticsWindowMonths = null,Object? historyRetentionMonths = null,Object? autoArchiveEmpty = null,Object? externalCatalogEnabled = null,}) {
  return _then(_SettingsOut(
lowStockThreshold: null == lowStockThreshold ? _self.lowStockThreshold : lowStockThreshold // ignore: cast_nullable_to_non_nullable
as double,analyticsWindowMonths: null == analyticsWindowMonths ? _self.analyticsWindowMonths : analyticsWindowMonths // ignore: cast_nullable_to_non_nullable
as int,historyRetentionMonths: null == historyRetentionMonths ? _self.historyRetentionMonths : historyRetentionMonths // ignore: cast_nullable_to_non_nullable
as int,autoArchiveEmpty: null == autoArchiveEmpty ? _self.autoArchiveEmpty : autoArchiveEmpty // ignore: cast_nullable_to_non_nullable
as bool,externalCatalogEnabled: null == externalCatalogEnabled ? _self.externalCatalogEnabled : externalCatalogEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$CatalogCandidate {

 String get externalId; String get manufacturerExternalId; String get manufacturerName; String get name; String get material; double get density; double get diameter; String get colorName; List<String> get colors; double? get netWeight; double? get spoolWeight; String? get spoolType; int? get printTempMin; int? get printTempMax; int? get bedTempMin; int? get bedTempMax;@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) Finish? get finish;@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) MultiColorDirection? get multiColorDirection;@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) Pattern? get pattern; bool get translucent; bool get glow; String? get sourceId;
/// Create a copy of CatalogCandidate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogCandidateCopyWith<CatalogCandidate> get copyWith => _$CatalogCandidateCopyWithImpl<CatalogCandidate>(this as CatalogCandidate, _$identity);

  /// Serializes this CatalogCandidate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CatalogCandidate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogCandidate&&(identical(other.externalId, _this.externalId) || other.externalId == _this.externalId)&&(identical(other.manufacturerExternalId, _this.manufacturerExternalId) || other.manufacturerExternalId == _this.manufacturerExternalId)&&(identical(other.manufacturerName, _this.manufacturerName) || other.manufacturerName == _this.manufacturerName)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.material, _this.material) || other.material == _this.material)&&(identical(other.density, _this.density) || other.density == _this.density)&&(identical(other.diameter, _this.diameter) || other.diameter == _this.diameter)&&(identical(other.colorName, _this.colorName) || other.colorName == _this.colorName)&&const DeepCollectionEquality().equals(other.colors, _this.colors)&&(identical(other.netWeight, _this.netWeight) || other.netWeight == _this.netWeight)&&(identical(other.spoolWeight, _this.spoolWeight) || other.spoolWeight == _this.spoolWeight)&&(identical(other.spoolType, _this.spoolType) || other.spoolType == _this.spoolType)&&(identical(other.printTempMin, _this.printTempMin) || other.printTempMin == _this.printTempMin)&&(identical(other.printTempMax, _this.printTempMax) || other.printTempMax == _this.printTempMax)&&(identical(other.bedTempMin, _this.bedTempMin) || other.bedTempMin == _this.bedTempMin)&&(identical(other.bedTempMax, _this.bedTempMax) || other.bedTempMax == _this.bedTempMax)&&(identical(other.finish, _this.finish) || other.finish == _this.finish)&&(identical(other.multiColorDirection, _this.multiColorDirection) || other.multiColorDirection == _this.multiColorDirection)&&(identical(other.pattern, _this.pattern) || other.pattern == _this.pattern)&&(identical(other.translucent, _this.translucent) || other.translucent == _this.translucent)&&(identical(other.glow, _this.glow) || other.glow == _this.glow)&&(identical(other.sourceId, _this.sourceId) || other.sourceId == _this.sourceId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CatalogCandidate;
  return Object.hashAll([runtimeType,_this.externalId,_this.manufacturerExternalId,_this.manufacturerName,_this.name,_this.material,_this.density,_this.diameter,_this.colorName,const DeepCollectionEquality().hash(_this.colors),_this.netWeight,_this.spoolWeight,_this.spoolType,_this.printTempMin,_this.printTempMax,_this.bedTempMin,_this.bedTempMax,_this.finish,_this.multiColorDirection,_this.pattern,_this.translucent,_this.glow,_this.sourceId]);
}

@override
String toString() {
  final _this = this as CatalogCandidate;
  return 'CatalogCandidate(externalId: ${_this.externalId}, manufacturerExternalId: ${_this.manufacturerExternalId}, manufacturerName: ${_this.manufacturerName}, name: ${_this.name}, material: ${_this.material}, density: ${_this.density}, diameter: ${_this.diameter}, colorName: ${_this.colorName}, colors: ${_this.colors}, netWeight: ${_this.netWeight}, spoolWeight: ${_this.spoolWeight}, spoolType: ${_this.spoolType}, printTempMin: ${_this.printTempMin}, printTempMax: ${_this.printTempMax}, bedTempMin: ${_this.bedTempMin}, bedTempMax: ${_this.bedTempMax}, finish: ${_this.finish}, multiColorDirection: ${_this.multiColorDirection}, pattern: ${_this.pattern}, translucent: ${_this.translucent}, glow: ${_this.glow}, sourceId: ${_this.sourceId})';
}


}

/// @nodoc
abstract mixin class $CatalogCandidateCopyWith<$Res>  {
  factory $CatalogCandidateCopyWith(CatalogCandidate value, $Res Function(CatalogCandidate) _then) = _$CatalogCandidateCopyWithImpl;
@useResult
$Res call({
 String externalId, String manufacturerExternalId, String manufacturerName, String name, String material, double density, double diameter, String colorName, List<String> colors, double? netWeight, double? spoolWeight, String? spoolType, int? printTempMin, int? printTempMax, int? bedTempMin, int? bedTempMax,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) Finish? finish,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) MultiColorDirection? multiColorDirection,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) Pattern? pattern, bool translucent, bool glow, String? sourceId
});




}
/// @nodoc
class _$CatalogCandidateCopyWithImpl<$Res>
    implements $CatalogCandidateCopyWith<$Res> {
  _$CatalogCandidateCopyWithImpl(this._self, this._then);

  final CatalogCandidate _self;
  final $Res Function(CatalogCandidate) _then;

/// Create a copy of CatalogCandidate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? externalId = null,Object? manufacturerExternalId = null,Object? manufacturerName = null,Object? name = null,Object? material = null,Object? density = null,Object? diameter = null,Object? colorName = null,Object? colors = null,Object? netWeight = freezed,Object? spoolWeight = freezed,Object? spoolType = freezed,Object? printTempMin = freezed,Object? printTempMax = freezed,Object? bedTempMin = freezed,Object? bedTempMax = freezed,Object? finish = freezed,Object? multiColorDirection = freezed,Object? pattern = freezed,Object? translucent = null,Object? glow = null,Object? sourceId = freezed,}) {
  return _then(CatalogCandidate(
externalId: null == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String,manufacturerExternalId: null == manufacturerExternalId ? _self.manufacturerExternalId : manufacturerExternalId // ignore: cast_nullable_to_non_nullable
as String,manufacturerName: null == manufacturerName ? _self.manufacturerName : manufacturerName // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,material: null == material ? _self.material : material // ignore: cast_nullable_to_non_nullable
as String,density: null == density ? _self.density : density // ignore: cast_nullable_to_non_nullable
as double,diameter: null == diameter ? _self.diameter : diameter // ignore: cast_nullable_to_non_nullable
as double,colorName: null == colorName ? _self.colorName : colorName // ignore: cast_nullable_to_non_nullable
as String,colors: null == colors ? _self.colors : colors // ignore: cast_nullable_to_non_nullable
as List<String>,netWeight: freezed == netWeight ? _self.netWeight : netWeight // ignore: cast_nullable_to_non_nullable
as double?,spoolWeight: freezed == spoolWeight ? _self.spoolWeight : spoolWeight // ignore: cast_nullable_to_non_nullable
as double?,spoolType: freezed == spoolType ? _self.spoolType : spoolType // ignore: cast_nullable_to_non_nullable
as String?,printTempMin: freezed == printTempMin ? _self.printTempMin : printTempMin // ignore: cast_nullable_to_non_nullable
as int?,printTempMax: freezed == printTempMax ? _self.printTempMax : printTempMax // ignore: cast_nullable_to_non_nullable
as int?,bedTempMin: freezed == bedTempMin ? _self.bedTempMin : bedTempMin // ignore: cast_nullable_to_non_nullable
as int?,bedTempMax: freezed == bedTempMax ? _self.bedTempMax : bedTempMax // ignore: cast_nullable_to_non_nullable
as int?,finish: freezed == finish ? _self.finish : finish // ignore: cast_nullable_to_non_nullable
as Finish?,multiColorDirection: freezed == multiColorDirection ? _self.multiColorDirection : multiColorDirection // ignore: cast_nullable_to_non_nullable
as MultiColorDirection?,pattern: freezed == pattern ? _self.pattern : pattern // ignore: cast_nullable_to_non_nullable
as Pattern?,translucent: null == translucent ? _self.translucent : translucent // ignore: cast_nullable_to_non_nullable
as bool,glow: null == glow ? _self.glow : glow // ignore: cast_nullable_to_non_nullable
as bool,sourceId: freezed == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogCandidate].
extension CatalogCandidatePatterns on CatalogCandidate {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogCandidate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogCandidate() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogCandidate value)  $default,){
final _that = this;
switch (_that) {
case _CatalogCandidate():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogCandidate value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogCandidate() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String externalId,  String manufacturerExternalId,  String manufacturerName,  String name,  String material,  double density,  double diameter,  String colorName,  List<String> colors,  double? netWeight,  double? spoolWeight,  String? spoolType,  int? printTempMin,  int? printTempMax,  int? bedTempMin,  int? bedTempMax, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  Finish? finish, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  MultiColorDirection? multiColorDirection, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  Pattern? pattern,  bool translucent,  bool glow,  String? sourceId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogCandidate() when $default != null:
return $default(_that.externalId,_that.manufacturerExternalId,_that.manufacturerName,_that.name,_that.material,_that.density,_that.diameter,_that.colorName,_that.colors,_that.netWeight,_that.spoolWeight,_that.spoolType,_that.printTempMin,_that.printTempMax,_that.bedTempMin,_that.bedTempMax,_that.finish,_that.multiColorDirection,_that.pattern,_that.translucent,_that.glow,_that.sourceId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String externalId,  String manufacturerExternalId,  String manufacturerName,  String name,  String material,  double density,  double diameter,  String colorName,  List<String> colors,  double? netWeight,  double? spoolWeight,  String? spoolType,  int? printTempMin,  int? printTempMax,  int? bedTempMin,  int? bedTempMax, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  Finish? finish, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  MultiColorDirection? multiColorDirection, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  Pattern? pattern,  bool translucent,  bool glow,  String? sourceId)  $default,) {final _that = this;
switch (_that) {
case _CatalogCandidate():
return $default(_that.externalId,_that.manufacturerExternalId,_that.manufacturerName,_that.name,_that.material,_that.density,_that.diameter,_that.colorName,_that.colors,_that.netWeight,_that.spoolWeight,_that.spoolType,_that.printTempMin,_that.printTempMax,_that.bedTempMin,_that.bedTempMax,_that.finish,_that.multiColorDirection,_that.pattern,_that.translucent,_that.glow,_that.sourceId);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String externalId,  String manufacturerExternalId,  String manufacturerName,  String name,  String material,  double density,  double diameter,  String colorName,  List<String> colors,  double? netWeight,  double? spoolWeight,  String? spoolType,  int? printTempMin,  int? printTempMax,  int? bedTempMin,  int? bedTempMax, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  Finish? finish, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  MultiColorDirection? multiColorDirection, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  Pattern? pattern,  bool translucent,  bool glow,  String? sourceId)?  $default,) {final _that = this;
switch (_that) {
case _CatalogCandidate() when $default != null:
return $default(_that.externalId,_that.manufacturerExternalId,_that.manufacturerName,_that.name,_that.material,_that.density,_that.diameter,_that.colorName,_that.colors,_that.netWeight,_that.spoolWeight,_that.spoolType,_that.printTempMin,_that.printTempMax,_that.bedTempMin,_that.bedTempMax,_that.finish,_that.multiColorDirection,_that.pattern,_that.translucent,_that.glow,_that.sourceId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogCandidate implements CatalogCandidate {
  const _CatalogCandidate({required this.externalId, required this.manufacturerExternalId, required this.manufacturerName, required this.name, required this.material, required this.density, required this.diameter, required this.colorName,  List<String> colors = const <String>[], this.netWeight, this.spoolWeight, this.spoolType, this.printTempMin, this.printTempMax, this.bedTempMin, this.bedTempMax, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) this.finish, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) this.multiColorDirection, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) this.pattern, this.translucent = false, this.glow = false, this.sourceId}): _colors = colors;
  factory _CatalogCandidate.fromJson(Map<String, dynamic> json) => _$CatalogCandidateFromJson(json);

@override final  String externalId;
@override final  String manufacturerExternalId;
@override final  String manufacturerName;
@override final  String name;
@override final  String material;
@override final  double density;
@override final  double diameter;
@override final  String colorName;
 final  List<String> _colors;
@override@JsonKey() List<String> get colors {
  if (_colors is EqualUnmodifiableListView) return _colors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_colors);
}

@override final  double? netWeight;
@override final  double? spoolWeight;
@override final  String? spoolType;
@override final  int? printTempMin;
@override final  int? printTempMax;
@override final  int? bedTempMin;
@override final  int? bedTempMax;
@override@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) final  Finish? finish;
@override@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) final  MultiColorDirection? multiColorDirection;
@override@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) final  Pattern? pattern;
@override@JsonKey() final  bool translucent;
@override@JsonKey() final  bool glow;
@override final  String? sourceId;

/// Create a copy of CatalogCandidate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogCandidateCopyWith<_CatalogCandidate> get copyWith => __$CatalogCandidateCopyWithImpl<_CatalogCandidate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogCandidateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogCandidate&&(identical(other.externalId, externalId) || other.externalId == externalId)&&(identical(other.manufacturerExternalId, manufacturerExternalId) || other.manufacturerExternalId == manufacturerExternalId)&&(identical(other.manufacturerName, manufacturerName) || other.manufacturerName == manufacturerName)&&(identical(other.name, name) || other.name == name)&&(identical(other.material, material) || other.material == material)&&(identical(other.density, density) || other.density == density)&&(identical(other.diameter, diameter) || other.diameter == diameter)&&(identical(other.colorName, colorName) || other.colorName == colorName)&&const DeepCollectionEquality().equals(other.colors, _colors)&&(identical(other.netWeight, netWeight) || other.netWeight == netWeight)&&(identical(other.spoolWeight, spoolWeight) || other.spoolWeight == spoolWeight)&&(identical(other.spoolType, spoolType) || other.spoolType == spoolType)&&(identical(other.printTempMin, printTempMin) || other.printTempMin == printTempMin)&&(identical(other.printTempMax, printTempMax) || other.printTempMax == printTempMax)&&(identical(other.bedTempMin, bedTempMin) || other.bedTempMin == bedTempMin)&&(identical(other.bedTempMax, bedTempMax) || other.bedTempMax == bedTempMax)&&(identical(other.finish, finish) || other.finish == finish)&&(identical(other.multiColorDirection, multiColorDirection) || other.multiColorDirection == multiColorDirection)&&(identical(other.pattern, pattern) || other.pattern == pattern)&&(identical(other.translucent, translucent) || other.translucent == translucent)&&(identical(other.glow, glow) || other.glow == glow)&&(identical(other.sourceId, sourceId) || other.sourceId == sourceId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,externalId,manufacturerExternalId,manufacturerName,name,material,density,diameter,colorName,const DeepCollectionEquality().hash(_colors),netWeight,spoolWeight,spoolType,printTempMin,printTempMax,bedTempMin,bedTempMax,finish,multiColorDirection,pattern,translucent,glow,sourceId]);
}

@override
String toString() {
    return 'CatalogCandidate(externalId: $externalId, manufacturerExternalId: $manufacturerExternalId, manufacturerName: $manufacturerName, name: $name, material: $material, density: $density, diameter: $diameter, colorName: $colorName, colors: $colors, netWeight: $netWeight, spoolWeight: $spoolWeight, spoolType: $spoolType, printTempMin: $printTempMin, printTempMax: $printTempMax, bedTempMin: $bedTempMin, bedTempMax: $bedTempMax, finish: $finish, multiColorDirection: $multiColorDirection, pattern: $pattern, translucent: $translucent, glow: $glow, sourceId: $sourceId)';
}


}

/// @nodoc
abstract mixin class _$CatalogCandidateCopyWith<$Res> implements $CatalogCandidateCopyWith<$Res> {
  factory _$CatalogCandidateCopyWith(_CatalogCandidate value, $Res Function(_CatalogCandidate) _then) = __$CatalogCandidateCopyWithImpl;
@override @useResult
$Res call({
 String externalId, String manufacturerExternalId, String manufacturerName, String name, String material, double density, double diameter, String colorName, List<String> colors, double? netWeight, double? spoolWeight, String? spoolType, int? printTempMin, int? printTempMax, int? bedTempMin, int? bedTempMax,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) Finish? finish,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) MultiColorDirection? multiColorDirection,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) Pattern? pattern, bool translucent, bool glow, String? sourceId
});




}
/// @nodoc
class __$CatalogCandidateCopyWithImpl<$Res>
    implements _$CatalogCandidateCopyWith<$Res> {
  __$CatalogCandidateCopyWithImpl(this._self, this._then);

  final _CatalogCandidate _self;
  final $Res Function(_CatalogCandidate) _then;

/// Create a copy of CatalogCandidate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? externalId = null,Object? manufacturerExternalId = null,Object? manufacturerName = null,Object? name = null,Object? material = null,Object? density = null,Object? diameter = null,Object? colorName = null,Object? colors = null,Object? netWeight = freezed,Object? spoolWeight = freezed,Object? spoolType = freezed,Object? printTempMin = freezed,Object? printTempMax = freezed,Object? bedTempMin = freezed,Object? bedTempMax = freezed,Object? finish = freezed,Object? multiColorDirection = freezed,Object? pattern = freezed,Object? translucent = null,Object? glow = null,Object? sourceId = freezed,}) {
  return _then(_CatalogCandidate(
externalId: null == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String,manufacturerExternalId: null == manufacturerExternalId ? _self.manufacturerExternalId : manufacturerExternalId // ignore: cast_nullable_to_non_nullable
as String,manufacturerName: null == manufacturerName ? _self.manufacturerName : manufacturerName // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,material: null == material ? _self.material : material // ignore: cast_nullable_to_non_nullable
as String,density: null == density ? _self.density : density // ignore: cast_nullable_to_non_nullable
as double,diameter: null == diameter ? _self.diameter : diameter // ignore: cast_nullable_to_non_nullable
as double,colorName: null == colorName ? _self.colorName : colorName // ignore: cast_nullable_to_non_nullable
as String,colors: null == colors ? _self._colors : colors // ignore: cast_nullable_to_non_nullable
as List<String>,netWeight: freezed == netWeight ? _self.netWeight : netWeight // ignore: cast_nullable_to_non_nullable
as double?,spoolWeight: freezed == spoolWeight ? _self.spoolWeight : spoolWeight // ignore: cast_nullable_to_non_nullable
as double?,spoolType: freezed == spoolType ? _self.spoolType : spoolType // ignore: cast_nullable_to_non_nullable
as String?,printTempMin: freezed == printTempMin ? _self.printTempMin : printTempMin // ignore: cast_nullable_to_non_nullable
as int?,printTempMax: freezed == printTempMax ? _self.printTempMax : printTempMax // ignore: cast_nullable_to_non_nullable
as int?,bedTempMin: freezed == bedTempMin ? _self.bedTempMin : bedTempMin // ignore: cast_nullable_to_non_nullable
as int?,bedTempMax: freezed == bedTempMax ? _self.bedTempMax : bedTempMax // ignore: cast_nullable_to_non_nullable
as int?,finish: freezed == finish ? _self.finish : finish // ignore: cast_nullable_to_non_nullable
as Finish?,multiColorDirection: freezed == multiColorDirection ? _self.multiColorDirection : multiColorDirection // ignore: cast_nullable_to_non_nullable
as MultiColorDirection?,pattern: freezed == pattern ? _self.pattern : pattern // ignore: cast_nullable_to_non_nullable
as Pattern?,translucent: null == translucent ? _self.translucent : translucent // ignore: cast_nullable_to_non_nullable
as bool,glow: null == glow ? _self.glow : glow // ignore: cast_nullable_to_non_nullable
as bool,sourceId: freezed == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CatalogPreview {

 String get sourceFormat; List<CatalogCandidate> get items; int get total;
/// Create a copy of CatalogPreview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogPreviewCopyWith<CatalogPreview> get copyWith => _$CatalogPreviewCopyWithImpl<CatalogPreview>(this as CatalogPreview, _$identity);

  /// Serializes this CatalogPreview to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CatalogPreview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogPreview&&(identical(other.sourceFormat, _this.sourceFormat) || other.sourceFormat == _this.sourceFormat)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.total, _this.total) || other.total == _this.total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CatalogPreview;
  return Object.hash(runtimeType,_this.sourceFormat,const DeepCollectionEquality().hash(_this.items),_this.total);
}

@override
String toString() {
  final _this = this as CatalogPreview;
  return 'CatalogPreview(sourceFormat: ${_this.sourceFormat}, items: ${_this.items}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $CatalogPreviewCopyWith<$Res>  {
  factory $CatalogPreviewCopyWith(CatalogPreview value, $Res Function(CatalogPreview) _then) = _$CatalogPreviewCopyWithImpl;
@useResult
$Res call({
 String sourceFormat, List<CatalogCandidate> items, int total
});




}
/// @nodoc
class _$CatalogPreviewCopyWithImpl<$Res>
    implements $CatalogPreviewCopyWith<$Res> {
  _$CatalogPreviewCopyWithImpl(this._self, this._then);

  final CatalogPreview _self;
  final $Res Function(CatalogPreview) _then;

/// Create a copy of CatalogPreview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sourceFormat = null,Object? items = null,Object? total = null,}) {
  return _then(CatalogPreview(
sourceFormat: null == sourceFormat ? _self.sourceFormat : sourceFormat // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<CatalogCandidate>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogPreview].
extension CatalogPreviewPatterns on CatalogPreview {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogPreview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogPreview() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogPreview value)  $default,){
final _that = this;
switch (_that) {
case _CatalogPreview():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogPreview value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogPreview() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sourceFormat,  List<CatalogCandidate> items,  int total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogPreview() when $default != null:
return $default(_that.sourceFormat,_that.items,_that.total);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sourceFormat,  List<CatalogCandidate> items,  int total)  $default,) {final _that = this;
switch (_that) {
case _CatalogPreview():
return $default(_that.sourceFormat,_that.items,_that.total);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sourceFormat,  List<CatalogCandidate> items,  int total)?  $default,) {final _that = this;
switch (_that) {
case _CatalogPreview() when $default != null:
return $default(_that.sourceFormat,_that.items,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogPreview implements CatalogPreview {
  const _CatalogPreview({required this.sourceFormat,  List<CatalogCandidate> items = const <CatalogCandidate>[], this.total = 0}): _items = items;
  factory _CatalogPreview.fromJson(Map<String, dynamic> json) => _$CatalogPreviewFromJson(json);

@override final  String sourceFormat;
 final  List<CatalogCandidate> _items;
@override@JsonKey() List<CatalogCandidate> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  int total;

/// Create a copy of CatalogPreview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogPreviewCopyWith<_CatalogPreview> get copyWith => __$CatalogPreviewCopyWithImpl<_CatalogPreview>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogPreviewToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogPreview&&(identical(other.sourceFormat, sourceFormat) || other.sourceFormat == sourceFormat)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,sourceFormat,const DeepCollectionEquality().hash(_items),total);
}

@override
String toString() {
    return 'CatalogPreview(sourceFormat: $sourceFormat, items: $items, total: $total)';
}


}

/// @nodoc
abstract mixin class _$CatalogPreviewCopyWith<$Res> implements $CatalogPreviewCopyWith<$Res> {
  factory _$CatalogPreviewCopyWith(_CatalogPreview value, $Res Function(_CatalogPreview) _then) = __$CatalogPreviewCopyWithImpl;
@override @useResult
$Res call({
 String sourceFormat, List<CatalogCandidate> items, int total
});




}
/// @nodoc
class __$CatalogPreviewCopyWithImpl<$Res>
    implements _$CatalogPreviewCopyWith<$Res> {
  __$CatalogPreviewCopyWithImpl(this._self, this._then);

  final _CatalogPreview _self;
  final $Res Function(_CatalogPreview) _then;

/// Create a copy of CatalogPreview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sourceFormat = null,Object? items = null,Object? total = null,}) {
  return _then(_CatalogPreview(
sourceFormat: null == sourceFormat ? _self.sourceFormat : sourceFormat // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<CatalogCandidate>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$CatalogImportSuccess {

 String get externalId; String get id;
/// Create a copy of CatalogImportSuccess
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogImportSuccessCopyWith<CatalogImportSuccess> get copyWith => _$CatalogImportSuccessCopyWithImpl<CatalogImportSuccess>(this as CatalogImportSuccess, _$identity);

  /// Serializes this CatalogImportSuccess to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CatalogImportSuccess;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogImportSuccess&&(identical(other.externalId, _this.externalId) || other.externalId == _this.externalId)&&(identical(other.id, _this.id) || other.id == _this.id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CatalogImportSuccess;
  return Object.hash(runtimeType,_this.externalId,_this.id);
}

@override
String toString() {
  final _this = this as CatalogImportSuccess;
  return 'CatalogImportSuccess(externalId: ${_this.externalId}, id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $CatalogImportSuccessCopyWith<$Res>  {
  factory $CatalogImportSuccessCopyWith(CatalogImportSuccess value, $Res Function(CatalogImportSuccess) _then) = _$CatalogImportSuccessCopyWithImpl;
@useResult
$Res call({
 String externalId, String id
});




}
/// @nodoc
class _$CatalogImportSuccessCopyWithImpl<$Res>
    implements $CatalogImportSuccessCopyWith<$Res> {
  _$CatalogImportSuccessCopyWithImpl(this._self, this._then);

  final CatalogImportSuccess _self;
  final $Res Function(CatalogImportSuccess) _then;

/// Create a copy of CatalogImportSuccess
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? externalId = null,Object? id = null,}) {
  return _then(CatalogImportSuccess(
externalId: null == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogImportSuccess].
extension CatalogImportSuccessPatterns on CatalogImportSuccess {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogImportSuccess value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogImportSuccess() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogImportSuccess value)  $default,){
final _that = this;
switch (_that) {
case _CatalogImportSuccess():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogImportSuccess value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogImportSuccess() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String externalId,  String id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogImportSuccess() when $default != null:
return $default(_that.externalId,_that.id);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String externalId,  String id)  $default,) {final _that = this;
switch (_that) {
case _CatalogImportSuccess():
return $default(_that.externalId,_that.id);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String externalId,  String id)?  $default,) {final _that = this;
switch (_that) {
case _CatalogImportSuccess() when $default != null:
return $default(_that.externalId,_that.id);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogImportSuccess implements CatalogImportSuccess {
  const _CatalogImportSuccess({required this.externalId, required this.id});
  factory _CatalogImportSuccess.fromJson(Map<String, dynamic> json) => _$CatalogImportSuccessFromJson(json);

@override final  String externalId;
@override final  String id;

/// Create a copy of CatalogImportSuccess
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogImportSuccessCopyWith<_CatalogImportSuccess> get copyWith => __$CatalogImportSuccessCopyWithImpl<_CatalogImportSuccess>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogImportSuccessToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogImportSuccess&&(identical(other.externalId, externalId) || other.externalId == externalId)&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,externalId,id);
}

@override
String toString() {
    return 'CatalogImportSuccess(externalId: $externalId, id: $id)';
}


}

/// @nodoc
abstract mixin class _$CatalogImportSuccessCopyWith<$Res> implements $CatalogImportSuccessCopyWith<$Res> {
  factory _$CatalogImportSuccessCopyWith(_CatalogImportSuccess value, $Res Function(_CatalogImportSuccess) _then) = __$CatalogImportSuccessCopyWithImpl;
@override @useResult
$Res call({
 String externalId, String id
});




}
/// @nodoc
class __$CatalogImportSuccessCopyWithImpl<$Res>
    implements _$CatalogImportSuccessCopyWith<$Res> {
  __$CatalogImportSuccessCopyWithImpl(this._self, this._then);

  final _CatalogImportSuccess _self;
  final $Res Function(_CatalogImportSuccess) _then;

/// Create a copy of CatalogImportSuccess
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? externalId = null,Object? id = null,}) {
  return _then(_CatalogImportSuccess(
externalId: null == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$CatalogImportSkip {

 String get externalId; String get reason;
/// Create a copy of CatalogImportSkip
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogImportSkipCopyWith<CatalogImportSkip> get copyWith => _$CatalogImportSkipCopyWithImpl<CatalogImportSkip>(this as CatalogImportSkip, _$identity);

  /// Serializes this CatalogImportSkip to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CatalogImportSkip;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogImportSkip&&(identical(other.externalId, _this.externalId) || other.externalId == _this.externalId)&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CatalogImportSkip;
  return Object.hash(runtimeType,_this.externalId,_this.reason);
}

@override
String toString() {
  final _this = this as CatalogImportSkip;
  return 'CatalogImportSkip(externalId: ${_this.externalId}, reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $CatalogImportSkipCopyWith<$Res>  {
  factory $CatalogImportSkipCopyWith(CatalogImportSkip value, $Res Function(CatalogImportSkip) _then) = _$CatalogImportSkipCopyWithImpl;
@useResult
$Res call({
 String externalId, String reason
});




}
/// @nodoc
class _$CatalogImportSkipCopyWithImpl<$Res>
    implements $CatalogImportSkipCopyWith<$Res> {
  _$CatalogImportSkipCopyWithImpl(this._self, this._then);

  final CatalogImportSkip _self;
  final $Res Function(CatalogImportSkip) _then;

/// Create a copy of CatalogImportSkip
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? externalId = null,Object? reason = null,}) {
  return _then(CatalogImportSkip(
externalId: null == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogImportSkip].
extension CatalogImportSkipPatterns on CatalogImportSkip {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogImportSkip value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogImportSkip() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogImportSkip value)  $default,){
final _that = this;
switch (_that) {
case _CatalogImportSkip():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogImportSkip value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogImportSkip() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String externalId,  String reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogImportSkip() when $default != null:
return $default(_that.externalId,_that.reason);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String externalId,  String reason)  $default,) {final _that = this;
switch (_that) {
case _CatalogImportSkip():
return $default(_that.externalId,_that.reason);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String externalId,  String reason)?  $default,) {final _that = this;
switch (_that) {
case _CatalogImportSkip() when $default != null:
return $default(_that.externalId,_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogImportSkip implements CatalogImportSkip {
  const _CatalogImportSkip({required this.externalId, required this.reason});
  factory _CatalogImportSkip.fromJson(Map<String, dynamic> json) => _$CatalogImportSkipFromJson(json);

@override final  String externalId;
@override final  String reason;

/// Create a copy of CatalogImportSkip
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogImportSkipCopyWith<_CatalogImportSkip> get copyWith => __$CatalogImportSkipCopyWithImpl<_CatalogImportSkip>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogImportSkipToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogImportSkip&&(identical(other.externalId, externalId) || other.externalId == externalId)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,externalId,reason);
}

@override
String toString() {
    return 'CatalogImportSkip(externalId: $externalId, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$CatalogImportSkipCopyWith<$Res> implements $CatalogImportSkipCopyWith<$Res> {
  factory _$CatalogImportSkipCopyWith(_CatalogImportSkip value, $Res Function(_CatalogImportSkip) _then) = __$CatalogImportSkipCopyWithImpl;
@override @useResult
$Res call({
 String externalId, String reason
});




}
/// @nodoc
class __$CatalogImportSkipCopyWithImpl<$Res>
    implements _$CatalogImportSkipCopyWith<$Res> {
  __$CatalogImportSkipCopyWithImpl(this._self, this._then);

  final _CatalogImportSkip _self;
  final $Res Function(_CatalogImportSkip) _then;

/// Create a copy of CatalogImportSkip
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? externalId = null,Object? reason = null,}) {
  return _then(_CatalogImportSkip(
externalId: null == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$CatalogImportError {

 String get externalId; String get error; String get code;
/// Create a copy of CatalogImportError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogImportErrorCopyWith<CatalogImportError> get copyWith => _$CatalogImportErrorCopyWithImpl<CatalogImportError>(this as CatalogImportError, _$identity);

  /// Serializes this CatalogImportError to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CatalogImportError;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogImportError&&(identical(other.externalId, _this.externalId) || other.externalId == _this.externalId)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.code, _this.code) || other.code == _this.code));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CatalogImportError;
  return Object.hash(runtimeType,_this.externalId,_this.error,_this.code);
}

@override
String toString() {
  final _this = this as CatalogImportError;
  return 'CatalogImportError(externalId: ${_this.externalId}, error: ${_this.error}, code: ${_this.code})';
}


}

/// @nodoc
abstract mixin class $CatalogImportErrorCopyWith<$Res>  {
  factory $CatalogImportErrorCopyWith(CatalogImportError value, $Res Function(CatalogImportError) _then) = _$CatalogImportErrorCopyWithImpl;
@useResult
$Res call({
 String externalId, String error, String code
});




}
/// @nodoc
class _$CatalogImportErrorCopyWithImpl<$Res>
    implements $CatalogImportErrorCopyWith<$Res> {
  _$CatalogImportErrorCopyWithImpl(this._self, this._then);

  final CatalogImportError _self;
  final $Res Function(CatalogImportError) _then;

/// Create a copy of CatalogImportError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? externalId = null,Object? error = null,Object? code = null,}) {
  return _then(CatalogImportError(
externalId: null == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String,error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogImportError].
extension CatalogImportErrorPatterns on CatalogImportError {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogImportError value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogImportError() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogImportError value)  $default,){
final _that = this;
switch (_that) {
case _CatalogImportError():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogImportError value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogImportError() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String externalId,  String error,  String code)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogImportError() when $default != null:
return $default(_that.externalId,_that.error,_that.code);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String externalId,  String error,  String code)  $default,) {final _that = this;
switch (_that) {
case _CatalogImportError():
return $default(_that.externalId,_that.error,_that.code);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String externalId,  String error,  String code)?  $default,) {final _that = this;
switch (_that) {
case _CatalogImportError() when $default != null:
return $default(_that.externalId,_that.error,_that.code);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogImportError implements CatalogImportError {
  const _CatalogImportError({required this.externalId, required this.error, this.code = ''});
  factory _CatalogImportError.fromJson(Map<String, dynamic> json) => _$CatalogImportErrorFromJson(json);

@override final  String externalId;
@override final  String error;
@override@JsonKey() final  String code;

/// Create a copy of CatalogImportError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogImportErrorCopyWith<_CatalogImportError> get copyWith => __$CatalogImportErrorCopyWithImpl<_CatalogImportError>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogImportErrorToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogImportError&&(identical(other.externalId, externalId) || other.externalId == externalId)&&(identical(other.error, error) || other.error == error)&&(identical(other.code, code) || other.code == code));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,externalId,error,code);
}

@override
String toString() {
    return 'CatalogImportError(externalId: $externalId, error: $error, code: $code)';
}


}

/// @nodoc
abstract mixin class _$CatalogImportErrorCopyWith<$Res> implements $CatalogImportErrorCopyWith<$Res> {
  factory _$CatalogImportErrorCopyWith(_CatalogImportError value, $Res Function(_CatalogImportError) _then) = __$CatalogImportErrorCopyWithImpl;
@override @useResult
$Res call({
 String externalId, String error, String code
});




}
/// @nodoc
class __$CatalogImportErrorCopyWithImpl<$Res>
    implements _$CatalogImportErrorCopyWith<$Res> {
  __$CatalogImportErrorCopyWithImpl(this._self, this._then);

  final _CatalogImportError _self;
  final $Res Function(_CatalogImportError) _then;

/// Create a copy of CatalogImportError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? externalId = null,Object? error = null,Object? code = null,}) {
  return _then(_CatalogImportError(
externalId: null == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String,error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$CatalogBulkImportResult {

 List<CatalogImportSuccess> get imported; List<CatalogImportSkip> get skipped; List<CatalogImportError> get errors; List<CatalogConflict> get conflicts;
/// Create a copy of CatalogBulkImportResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogBulkImportResultCopyWith<CatalogBulkImportResult> get copyWith => _$CatalogBulkImportResultCopyWithImpl<CatalogBulkImportResult>(this as CatalogBulkImportResult, _$identity);

  /// Serializes this CatalogBulkImportResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CatalogBulkImportResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogBulkImportResult&&const DeepCollectionEquality().equals(other.imported, _this.imported)&&const DeepCollectionEquality().equals(other.skipped, _this.skipped)&&const DeepCollectionEquality().equals(other.errors, _this.errors)&&const DeepCollectionEquality().equals(other.conflicts, _this.conflicts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CatalogBulkImportResult;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.imported),const DeepCollectionEquality().hash(_this.skipped),const DeepCollectionEquality().hash(_this.errors),const DeepCollectionEquality().hash(_this.conflicts));
}

@override
String toString() {
  final _this = this as CatalogBulkImportResult;
  return 'CatalogBulkImportResult(imported: ${_this.imported}, skipped: ${_this.skipped}, errors: ${_this.errors}, conflicts: ${_this.conflicts})';
}


}

/// @nodoc
abstract mixin class $CatalogBulkImportResultCopyWith<$Res>  {
  factory $CatalogBulkImportResultCopyWith(CatalogBulkImportResult value, $Res Function(CatalogBulkImportResult) _then) = _$CatalogBulkImportResultCopyWithImpl;
@useResult
$Res call({
 List<CatalogImportSuccess> imported, List<CatalogImportSkip> skipped, List<CatalogImportError> errors, List<CatalogConflict> conflicts
});




}
/// @nodoc
class _$CatalogBulkImportResultCopyWithImpl<$Res>
    implements $CatalogBulkImportResultCopyWith<$Res> {
  _$CatalogBulkImportResultCopyWithImpl(this._self, this._then);

  final CatalogBulkImportResult _self;
  final $Res Function(CatalogBulkImportResult) _then;

/// Create a copy of CatalogBulkImportResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? imported = null,Object? skipped = null,Object? errors = null,Object? conflicts = null,}) {
  return _then(CatalogBulkImportResult(
imported: null == imported ? _self.imported : imported // ignore: cast_nullable_to_non_nullable
as List<CatalogImportSuccess>,skipped: null == skipped ? _self.skipped : skipped // ignore: cast_nullable_to_non_nullable
as List<CatalogImportSkip>,errors: null == errors ? _self.errors : errors // ignore: cast_nullable_to_non_nullable
as List<CatalogImportError>,conflicts: null == conflicts ? _self.conflicts : conflicts // ignore: cast_nullable_to_non_nullable
as List<CatalogConflict>,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogBulkImportResult].
extension CatalogBulkImportResultPatterns on CatalogBulkImportResult {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogBulkImportResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogBulkImportResult() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogBulkImportResult value)  $default,){
final _that = this;
switch (_that) {
case _CatalogBulkImportResult():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogBulkImportResult value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogBulkImportResult() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CatalogImportSuccess> imported,  List<CatalogImportSkip> skipped,  List<CatalogImportError> errors,  List<CatalogConflict> conflicts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogBulkImportResult() when $default != null:
return $default(_that.imported,_that.skipped,_that.errors,_that.conflicts);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CatalogImportSuccess> imported,  List<CatalogImportSkip> skipped,  List<CatalogImportError> errors,  List<CatalogConflict> conflicts)  $default,) {final _that = this;
switch (_that) {
case _CatalogBulkImportResult():
return $default(_that.imported,_that.skipped,_that.errors,_that.conflicts);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CatalogImportSuccess> imported,  List<CatalogImportSkip> skipped,  List<CatalogImportError> errors,  List<CatalogConflict> conflicts)?  $default,) {final _that = this;
switch (_that) {
case _CatalogBulkImportResult() when $default != null:
return $default(_that.imported,_that.skipped,_that.errors,_that.conflicts);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogBulkImportResult implements CatalogBulkImportResult {
  const _CatalogBulkImportResult({ List<CatalogImportSuccess> imported = const <CatalogImportSuccess>[],  List<CatalogImportSkip> skipped = const <CatalogImportSkip>[],  List<CatalogImportError> errors = const <CatalogImportError>[],  List<CatalogConflict> conflicts = const <CatalogConflict>[]}): _imported = imported,_skipped = skipped,_errors = errors,_conflicts = conflicts;
  factory _CatalogBulkImportResult.fromJson(Map<String, dynamic> json) => _$CatalogBulkImportResultFromJson(json);

 final  List<CatalogImportSuccess> _imported;
@override@JsonKey() List<CatalogImportSuccess> get imported {
  if (_imported is EqualUnmodifiableListView) return _imported;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_imported);
}

 final  List<CatalogImportSkip> _skipped;
@override@JsonKey() List<CatalogImportSkip> get skipped {
  if (_skipped is EqualUnmodifiableListView) return _skipped;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_skipped);
}

 final  List<CatalogImportError> _errors;
@override@JsonKey() List<CatalogImportError> get errors {
  if (_errors is EqualUnmodifiableListView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_errors);
}

 final  List<CatalogConflict> _conflicts;
@override@JsonKey() List<CatalogConflict> get conflicts {
  if (_conflicts is EqualUnmodifiableListView) return _conflicts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_conflicts);
}


/// Create a copy of CatalogBulkImportResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogBulkImportResultCopyWith<_CatalogBulkImportResult> get copyWith => __$CatalogBulkImportResultCopyWithImpl<_CatalogBulkImportResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogBulkImportResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogBulkImportResult&&const DeepCollectionEquality().equals(other.imported, _imported)&&const DeepCollectionEquality().equals(other.skipped, _skipped)&&const DeepCollectionEquality().equals(other.errors, _errors)&&const DeepCollectionEquality().equals(other.conflicts, _conflicts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_imported),const DeepCollectionEquality().hash(_skipped),const DeepCollectionEquality().hash(_errors),const DeepCollectionEquality().hash(_conflicts));
}

@override
String toString() {
    return 'CatalogBulkImportResult(imported: $imported, skipped: $skipped, errors: $errors, conflicts: $conflicts)';
}


}

/// @nodoc
abstract mixin class _$CatalogBulkImportResultCopyWith<$Res> implements $CatalogBulkImportResultCopyWith<$Res> {
  factory _$CatalogBulkImportResultCopyWith(_CatalogBulkImportResult value, $Res Function(_CatalogBulkImportResult) _then) = __$CatalogBulkImportResultCopyWithImpl;
@override @useResult
$Res call({
 List<CatalogImportSuccess> imported, List<CatalogImportSkip> skipped, List<CatalogImportError> errors, List<CatalogConflict> conflicts
});




}
/// @nodoc
class __$CatalogBulkImportResultCopyWithImpl<$Res>
    implements _$CatalogBulkImportResultCopyWith<$Res> {
  __$CatalogBulkImportResultCopyWithImpl(this._self, this._then);

  final _CatalogBulkImportResult _self;
  final $Res Function(_CatalogBulkImportResult) _then;

/// Create a copy of CatalogBulkImportResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? imported = null,Object? skipped = null,Object? errors = null,Object? conflicts = null,}) {
  return _then(_CatalogBulkImportResult(
imported: null == imported ? _self._imported : imported // ignore: cast_nullable_to_non_nullable
as List<CatalogImportSuccess>,skipped: null == skipped ? _self._skipped : skipped // ignore: cast_nullable_to_non_nullable
as List<CatalogImportSkip>,errors: null == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as List<CatalogImportError>,conflicts: null == conflicts ? _self._conflicts : conflicts // ignore: cast_nullable_to_non_nullable
as List<CatalogConflict>,
  ));
}


}


/// @nodoc
mixin _$CatalogImportRowError {

 int get row; int? get family; int? get color; String get message;
/// Create a copy of CatalogImportRowError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogImportRowErrorCopyWith<CatalogImportRowError> get copyWith => _$CatalogImportRowErrorCopyWithImpl<CatalogImportRowError>(this as CatalogImportRowError, _$identity);

  /// Serializes this CatalogImportRowError to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CatalogImportRowError;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogImportRowError&&(identical(other.row, _this.row) || other.row == _this.row)&&(identical(other.family, _this.family) || other.family == _this.family)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.message, _this.message) || other.message == _this.message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CatalogImportRowError;
  return Object.hash(runtimeType,_this.row,_this.family,_this.color,_this.message);
}

@override
String toString() {
  final _this = this as CatalogImportRowError;
  return 'CatalogImportRowError(row: ${_this.row}, family: ${_this.family}, color: ${_this.color}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $CatalogImportRowErrorCopyWith<$Res>  {
  factory $CatalogImportRowErrorCopyWith(CatalogImportRowError value, $Res Function(CatalogImportRowError) _then) = _$CatalogImportRowErrorCopyWithImpl;
@useResult
$Res call({
 int row, int? family, int? color, String message
});




}
/// @nodoc
class _$CatalogImportRowErrorCopyWithImpl<$Res>
    implements $CatalogImportRowErrorCopyWith<$Res> {
  _$CatalogImportRowErrorCopyWithImpl(this._self, this._then);

  final CatalogImportRowError _self;
  final $Res Function(CatalogImportRowError) _then;

/// Create a copy of CatalogImportRowError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? row = null,Object? family = freezed,Object? color = freezed,Object? message = null,}) {
  return _then(CatalogImportRowError(
row: null == row ? _self.row : row // ignore: cast_nullable_to_non_nullable
as int,family: freezed == family ? _self.family : family // ignore: cast_nullable_to_non_nullable
as int?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as int?,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogImportRowError].
extension CatalogImportRowErrorPatterns on CatalogImportRowError {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogImportRowError value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogImportRowError() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogImportRowError value)  $default,){
final _that = this;
switch (_that) {
case _CatalogImportRowError():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogImportRowError value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogImportRowError() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int row,  int? family,  int? color,  String message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogImportRowError() when $default != null:
return $default(_that.row,_that.family,_that.color,_that.message);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int row,  int? family,  int? color,  String message)  $default,) {final _that = this;
switch (_that) {
case _CatalogImportRowError():
return $default(_that.row,_that.family,_that.color,_that.message);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int row,  int? family,  int? color,  String message)?  $default,) {final _that = this;
switch (_that) {
case _CatalogImportRowError() when $default != null:
return $default(_that.row,_that.family,_that.color,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogImportRowError implements CatalogImportRowError {
  const _CatalogImportRowError({this.row = 0, this.family, this.color, this.message = ''});
  factory _CatalogImportRowError.fromJson(Map<String, dynamic> json) => _$CatalogImportRowErrorFromJson(json);

@override@JsonKey() final  int row;
@override final  int? family;
@override final  int? color;
@override@JsonKey() final  String message;

/// Create a copy of CatalogImportRowError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogImportRowErrorCopyWith<_CatalogImportRowError> get copyWith => __$CatalogImportRowErrorCopyWithImpl<_CatalogImportRowError>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogImportRowErrorToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogImportRowError&&(identical(other.row, row) || other.row == row)&&(identical(other.family, family) || other.family == family)&&(identical(other.color, color) || other.color == color)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,row,family,color,message);
}

@override
String toString() {
    return 'CatalogImportRowError(row: $row, family: $family, color: $color, message: $message)';
}


}

/// @nodoc
abstract mixin class _$CatalogImportRowErrorCopyWith<$Res> implements $CatalogImportRowErrorCopyWith<$Res> {
  factory _$CatalogImportRowErrorCopyWith(_CatalogImportRowError value, $Res Function(_CatalogImportRowError) _then) = __$CatalogImportRowErrorCopyWithImpl;
@override @useResult
$Res call({
 int row, int? family, int? color, String message
});




}
/// @nodoc
class __$CatalogImportRowErrorCopyWithImpl<$Res>
    implements _$CatalogImportRowErrorCopyWith<$Res> {
  __$CatalogImportRowErrorCopyWithImpl(this._self, this._then);

  final _CatalogImportRowError _self;
  final $Res Function(_CatalogImportRowError) _then;

/// Create a copy of CatalogImportRowError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? row = null,Object? family = freezed,Object? color = freezed,Object? message = null,}) {
  return _then(_CatalogImportRowError(
row: null == row ? _self.row : row // ignore: cast_nullable_to_non_nullable
as int,family: freezed == family ? _self.family : family // ignore: cast_nullable_to_non_nullable
as int?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as int?,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$CatalogSyncResult {

 int get synced; int? get skipped; List<CatalogImportRowError> get errors;@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTimeOrNull) DateTime get fetchedAt;
/// Create a copy of CatalogSyncResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogSyncResultCopyWith<CatalogSyncResult> get copyWith => _$CatalogSyncResultCopyWithImpl<CatalogSyncResult>(this as CatalogSyncResult, _$identity);

  /// Serializes this CatalogSyncResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CatalogSyncResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogSyncResult&&(identical(other.synced, _this.synced) || other.synced == _this.synced)&&(identical(other.skipped, _this.skipped) || other.skipped == _this.skipped)&&const DeepCollectionEquality().equals(other.errors, _this.errors)&&(identical(other.fetchedAt, _this.fetchedAt) || other.fetchedAt == _this.fetchedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CatalogSyncResult;
  return Object.hash(runtimeType,_this.synced,_this.skipped,const DeepCollectionEquality().hash(_this.errors),_this.fetchedAt);
}

@override
String toString() {
  final _this = this as CatalogSyncResult;
  return 'CatalogSyncResult(synced: ${_this.synced}, skipped: ${_this.skipped}, errors: ${_this.errors}, fetchedAt: ${_this.fetchedAt})';
}


}

/// @nodoc
abstract mixin class $CatalogSyncResultCopyWith<$Res>  {
  factory $CatalogSyncResultCopyWith(CatalogSyncResult value, $Res Function(CatalogSyncResult) _then) = _$CatalogSyncResultCopyWithImpl;
@useResult
$Res call({
 int synced, int? skipped, List<CatalogImportRowError> errors,@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTimeOrNull) DateTime fetchedAt
});




}
/// @nodoc
class _$CatalogSyncResultCopyWithImpl<$Res>
    implements $CatalogSyncResultCopyWith<$Res> {
  _$CatalogSyncResultCopyWithImpl(this._self, this._then);

  final CatalogSyncResult _self;
  final $Res Function(CatalogSyncResult) _then;

/// Create a copy of CatalogSyncResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? synced = null,Object? skipped = freezed,Object? errors = null,Object? fetchedAt = null,}) {
  return _then(CatalogSyncResult(
synced: null == synced ? _self.synced : synced // ignore: cast_nullable_to_non_nullable
as int,skipped: freezed == skipped ? _self.skipped : skipped // ignore: cast_nullable_to_non_nullable
as int?,errors: null == errors ? _self.errors : errors // ignore: cast_nullable_to_non_nullable
as List<CatalogImportRowError>,fetchedAt: null == fetchedAt ? _self.fetchedAt : fetchedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogSyncResult].
extension CatalogSyncResultPatterns on CatalogSyncResult {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogSyncResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogSyncResult() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogSyncResult value)  $default,){
final _that = this;
switch (_that) {
case _CatalogSyncResult():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogSyncResult value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogSyncResult() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int synced,  int? skipped,  List<CatalogImportRowError> errors, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime fetchedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogSyncResult() when $default != null:
return $default(_that.synced,_that.skipped,_that.errors,_that.fetchedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int synced,  int? skipped,  List<CatalogImportRowError> errors, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime fetchedAt)  $default,) {final _that = this;
switch (_that) {
case _CatalogSyncResult():
return $default(_that.synced,_that.skipped,_that.errors,_that.fetchedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int synced,  int? skipped,  List<CatalogImportRowError> errors, @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime fetchedAt)?  $default,) {final _that = this;
switch (_that) {
case _CatalogSyncResult() when $default != null:
return $default(_that.synced,_that.skipped,_that.errors,_that.fetchedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogSyncResult implements CatalogSyncResult {
  const _CatalogSyncResult({this.synced = 0, this.skipped,  List<CatalogImportRowError> errors = const <CatalogImportRowError>[], @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTimeOrNull) required this.fetchedAt}): _errors = errors;
  factory _CatalogSyncResult.fromJson(Map<String, dynamic> json) => _$CatalogSyncResultFromJson(json);

@override@JsonKey() final  int synced;
@override final  int? skipped;
 final  List<CatalogImportRowError> _errors;
@override@JsonKey() List<CatalogImportRowError> get errors {
  if (_errors is EqualUnmodifiableListView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_errors);
}

@override@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime fetchedAt;

/// Create a copy of CatalogSyncResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogSyncResultCopyWith<_CatalogSyncResult> get copyWith => __$CatalogSyncResultCopyWithImpl<_CatalogSyncResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogSyncResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogSyncResult&&(identical(other.synced, synced) || other.synced == synced)&&(identical(other.skipped, skipped) || other.skipped == skipped)&&const DeepCollectionEquality().equals(other.errors, _errors)&&(identical(other.fetchedAt, fetchedAt) || other.fetchedAt == fetchedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,synced,skipped,const DeepCollectionEquality().hash(_errors),fetchedAt);
}

@override
String toString() {
    return 'CatalogSyncResult(synced: $synced, skipped: $skipped, errors: $errors, fetchedAt: $fetchedAt)';
}


}

/// @nodoc
abstract mixin class _$CatalogSyncResultCopyWith<$Res> implements $CatalogSyncResultCopyWith<$Res> {
  factory _$CatalogSyncResultCopyWith(_CatalogSyncResult value, $Res Function(_CatalogSyncResult) _then) = __$CatalogSyncResultCopyWithImpl;
@override @useResult
$Res call({
 int synced, int? skipped, List<CatalogImportRowError> errors,@JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTimeOrNull) DateTime fetchedAt
});




}
/// @nodoc
class __$CatalogSyncResultCopyWithImpl<$Res>
    implements _$CatalogSyncResultCopyWith<$Res> {
  __$CatalogSyncResultCopyWithImpl(this._self, this._then);

  final _CatalogSyncResult _self;
  final $Res Function(_CatalogSyncResult) _then;

/// Create a copy of CatalogSyncResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? synced = null,Object? skipped = freezed,Object? errors = null,Object? fetchedAt = null,}) {
  return _then(_CatalogSyncResult(
synced: null == synced ? _self.synced : synced // ignore: cast_nullable_to_non_nullable
as int,skipped: freezed == skipped ? _self.skipped : skipped // ignore: cast_nullable_to_non_nullable
as int?,errors: null == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as List<CatalogImportRowError>,fetchedAt: null == fetchedAt ? _self.fetchedAt : fetchedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$CatalogFacets {

 List<String> get materials; List<String> get manufacturers; List<double> get diameters; List<String> get colors; double? get densityMin; double? get densityMax;
/// Create a copy of CatalogFacets
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogFacetsCopyWith<CatalogFacets> get copyWith => _$CatalogFacetsCopyWithImpl<CatalogFacets>(this as CatalogFacets, _$identity);

  /// Serializes this CatalogFacets to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CatalogFacets;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogFacets&&const DeepCollectionEquality().equals(other.materials, _this.materials)&&const DeepCollectionEquality().equals(other.manufacturers, _this.manufacturers)&&const DeepCollectionEquality().equals(other.diameters, _this.diameters)&&const DeepCollectionEquality().equals(other.colors, _this.colors)&&(identical(other.densityMin, _this.densityMin) || other.densityMin == _this.densityMin)&&(identical(other.densityMax, _this.densityMax) || other.densityMax == _this.densityMax));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CatalogFacets;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.materials),const DeepCollectionEquality().hash(_this.manufacturers),const DeepCollectionEquality().hash(_this.diameters),const DeepCollectionEquality().hash(_this.colors),_this.densityMin,_this.densityMax);
}

@override
String toString() {
  final _this = this as CatalogFacets;
  return 'CatalogFacets(materials: ${_this.materials}, manufacturers: ${_this.manufacturers}, diameters: ${_this.diameters}, colors: ${_this.colors}, densityMin: ${_this.densityMin}, densityMax: ${_this.densityMax})';
}


}

/// @nodoc
abstract mixin class $CatalogFacetsCopyWith<$Res>  {
  factory $CatalogFacetsCopyWith(CatalogFacets value, $Res Function(CatalogFacets) _then) = _$CatalogFacetsCopyWithImpl;
@useResult
$Res call({
 List<String> materials, List<String> manufacturers, List<double> diameters, List<String> colors, double? densityMin, double? densityMax
});




}
/// @nodoc
class _$CatalogFacetsCopyWithImpl<$Res>
    implements $CatalogFacetsCopyWith<$Res> {
  _$CatalogFacetsCopyWithImpl(this._self, this._then);

  final CatalogFacets _self;
  final $Res Function(CatalogFacets) _then;

/// Create a copy of CatalogFacets
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? materials = null,Object? manufacturers = null,Object? diameters = null,Object? colors = null,Object? densityMin = freezed,Object? densityMax = freezed,}) {
  return _then(CatalogFacets(
materials: null == materials ? _self.materials : materials // ignore: cast_nullable_to_non_nullable
as List<String>,manufacturers: null == manufacturers ? _self.manufacturers : manufacturers // ignore: cast_nullable_to_non_nullable
as List<String>,diameters: null == diameters ? _self.diameters : diameters // ignore: cast_nullable_to_non_nullable
as List<double>,colors: null == colors ? _self.colors : colors // ignore: cast_nullable_to_non_nullable
as List<String>,densityMin: freezed == densityMin ? _self.densityMin : densityMin // ignore: cast_nullable_to_non_nullable
as double?,densityMax: freezed == densityMax ? _self.densityMax : densityMax // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogFacets].
extension CatalogFacetsPatterns on CatalogFacets {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogFacets value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogFacets() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogFacets value)  $default,){
final _that = this;
switch (_that) {
case _CatalogFacets():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogFacets value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogFacets() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> materials,  List<String> manufacturers,  List<double> diameters,  List<String> colors,  double? densityMin,  double? densityMax)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogFacets() when $default != null:
return $default(_that.materials,_that.manufacturers,_that.diameters,_that.colors,_that.densityMin,_that.densityMax);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> materials,  List<String> manufacturers,  List<double> diameters,  List<String> colors,  double? densityMin,  double? densityMax)  $default,) {final _that = this;
switch (_that) {
case _CatalogFacets():
return $default(_that.materials,_that.manufacturers,_that.diameters,_that.colors,_that.densityMin,_that.densityMax);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> materials,  List<String> manufacturers,  List<double> diameters,  List<String> colors,  double? densityMin,  double? densityMax)?  $default,) {final _that = this;
switch (_that) {
case _CatalogFacets() when $default != null:
return $default(_that.materials,_that.manufacturers,_that.diameters,_that.colors,_that.densityMin,_that.densityMax);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogFacets implements CatalogFacets {
  const _CatalogFacets({ List<String> materials = const <String>[],  List<String> manufacturers = const <String>[],  List<double> diameters = const <double>[],  List<String> colors = const <String>[], this.densityMin, this.densityMax}): _materials = materials,_manufacturers = manufacturers,_diameters = diameters,_colors = colors;
  factory _CatalogFacets.fromJson(Map<String, dynamic> json) => _$CatalogFacetsFromJson(json);

 final  List<String> _materials;
@override@JsonKey() List<String> get materials {
  if (_materials is EqualUnmodifiableListView) return _materials;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_materials);
}

 final  List<String> _manufacturers;
@override@JsonKey() List<String> get manufacturers {
  if (_manufacturers is EqualUnmodifiableListView) return _manufacturers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_manufacturers);
}

 final  List<double> _diameters;
@override@JsonKey() List<double> get diameters {
  if (_diameters is EqualUnmodifiableListView) return _diameters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_diameters);
}

 final  List<String> _colors;
@override@JsonKey() List<String> get colors {
  if (_colors is EqualUnmodifiableListView) return _colors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_colors);
}

@override final  double? densityMin;
@override final  double? densityMax;

/// Create a copy of CatalogFacets
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogFacetsCopyWith<_CatalogFacets> get copyWith => __$CatalogFacetsCopyWithImpl<_CatalogFacets>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogFacetsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogFacets&&const DeepCollectionEquality().equals(other.materials, _materials)&&const DeepCollectionEquality().equals(other.manufacturers, _manufacturers)&&const DeepCollectionEquality().equals(other.diameters, _diameters)&&const DeepCollectionEquality().equals(other.colors, _colors)&&(identical(other.densityMin, densityMin) || other.densityMin == densityMin)&&(identical(other.densityMax, densityMax) || other.densityMax == densityMax));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_materials),const DeepCollectionEquality().hash(_manufacturers),const DeepCollectionEquality().hash(_diameters),const DeepCollectionEquality().hash(_colors),densityMin,densityMax);
}

@override
String toString() {
    return 'CatalogFacets(materials: $materials, manufacturers: $manufacturers, diameters: $diameters, colors: $colors, densityMin: $densityMin, densityMax: $densityMax)';
}


}

/// @nodoc
abstract mixin class _$CatalogFacetsCopyWith<$Res> implements $CatalogFacetsCopyWith<$Res> {
  factory _$CatalogFacetsCopyWith(_CatalogFacets value, $Res Function(_CatalogFacets) _then) = __$CatalogFacetsCopyWithImpl;
@override @useResult
$Res call({
 List<String> materials, List<String> manufacturers, List<double> diameters, List<String> colors, double? densityMin, double? densityMax
});




}
/// @nodoc
class __$CatalogFacetsCopyWithImpl<$Res>
    implements _$CatalogFacetsCopyWith<$Res> {
  __$CatalogFacetsCopyWithImpl(this._self, this._then);

  final _CatalogFacets _self;
  final $Res Function(_CatalogFacets) _then;

/// Create a copy of CatalogFacets
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? materials = null,Object? manufacturers = null,Object? diameters = null,Object? colors = null,Object? densityMin = freezed,Object? densityMax = freezed,}) {
  return _then(_CatalogFacets(
materials: null == materials ? _self._materials : materials // ignore: cast_nullable_to_non_nullable
as List<String>,manufacturers: null == manufacturers ? _self._manufacturers : manufacturers // ignore: cast_nullable_to_non_nullable
as List<String>,diameters: null == diameters ? _self._diameters : diameters // ignore: cast_nullable_to_non_nullable
as List<double>,colors: null == colors ? _self._colors : colors // ignore: cast_nullable_to_non_nullable
as List<String>,densityMin: freezed == densityMin ? _self.densityMin : densityMin // ignore: cast_nullable_to_non_nullable
as double?,densityMax: freezed == densityMax ? _self.densityMax : densityMax // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$CatalogSource {

 String get id; String get name; CatalogSourceKind get kind; String get url; String? get branch; String? get path; bool get enabled;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get fetchedAt; String? get lastError;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt;
/// Create a copy of CatalogSource
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogSourceCopyWith<CatalogSource> get copyWith => _$CatalogSourceCopyWithImpl<CatalogSource>(this as CatalogSource, _$identity);

  /// Serializes this CatalogSource to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CatalogSource;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogSource&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.branch, _this.branch) || other.branch == _this.branch)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.fetchedAt, _this.fetchedAt) || other.fetchedAt == _this.fetchedAt)&&(identical(other.lastError, _this.lastError) || other.lastError == _this.lastError)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CatalogSource;
  return Object.hash(runtimeType,_this.id,_this.name,_this.kind,_this.url,_this.branch,_this.path,_this.enabled,_this.fetchedAt,_this.lastError,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as CatalogSource;
  return 'CatalogSource(id: ${_this.id}, name: ${_this.name}, kind: ${_this.kind}, url: ${_this.url}, branch: ${_this.branch}, path: ${_this.path}, enabled: ${_this.enabled}, fetchedAt: ${_this.fetchedAt}, lastError: ${_this.lastError}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $CatalogSourceCopyWith<$Res>  {
  factory $CatalogSourceCopyWith(CatalogSource value, $Res Function(CatalogSource) _then) = _$CatalogSourceCopyWithImpl;
@useResult
$Res call({
 String id, String name, CatalogSourceKind kind, String url, String? branch, String? path, bool enabled,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? fetchedAt, String? lastError,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class _$CatalogSourceCopyWithImpl<$Res>
    implements $CatalogSourceCopyWith<$Res> {
  _$CatalogSourceCopyWithImpl(this._self, this._then);

  final CatalogSource _self;
  final $Res Function(CatalogSource) _then;

/// Create a copy of CatalogSource
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? kind = null,Object? url = null,Object? branch = freezed,Object? path = freezed,Object? enabled = null,Object? fetchedAt = freezed,Object? lastError = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(CatalogSource(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as CatalogSourceKind,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,branch: freezed == branch ? _self.branch : branch // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,fetchedAt: freezed == fetchedAt ? _self.fetchedAt : fetchedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastError: freezed == lastError ? _self.lastError : lastError // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogSource].
extension CatalogSourcePatterns on CatalogSource {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogSource value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogSource() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogSource value)  $default,){
final _that = this;
switch (_that) {
case _CatalogSource():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogSource value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogSource() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  CatalogSourceKind kind,  String url,  String? branch,  String? path,  bool enabled, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? fetchedAt,  String? lastError, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogSource() when $default != null:
return $default(_that.id,_that.name,_that.kind,_that.url,_that.branch,_that.path,_that.enabled,_that.fetchedAt,_that.lastError,_that.createdAt,_that.updatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  CatalogSourceKind kind,  String url,  String? branch,  String? path,  bool enabled, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? fetchedAt,  String? lastError, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _CatalogSource():
return $default(_that.id,_that.name,_that.kind,_that.url,_that.branch,_that.path,_that.enabled,_that.fetchedAt,_that.lastError,_that.createdAt,_that.updatedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  CatalogSourceKind kind,  String url,  String? branch,  String? path,  bool enabled, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? fetchedAt,  String? lastError, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _CatalogSource() when $default != null:
return $default(_that.id,_that.name,_that.kind,_that.url,_that.branch,_that.path,_that.enabled,_that.fetchedAt,_that.lastError,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _CatalogSource implements CatalogSource {
  const _CatalogSource({required this.id, required this.name, required this.kind, required this.url, this.branch, this.path, this.enabled = true, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.fetchedAt, this.lastError, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt});
  factory _CatalogSource.fromJson(Map<String, dynamic> json) => _$CatalogSourceFromJson(json);

@override final  String id;
@override final  String name;
@override final  CatalogSourceKind kind;
@override final  String url;
@override final  String? branch;
@override final  String? path;
@override@JsonKey() final  bool enabled;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? fetchedAt;
@override final  String? lastError;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;

/// Create a copy of CatalogSource
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogSourceCopyWith<_CatalogSource> get copyWith => __$CatalogSourceCopyWithImpl<_CatalogSource>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogSourceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogSource&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.url, url) || other.url == url)&&(identical(other.branch, branch) || other.branch == branch)&&(identical(other.path, path) || other.path == path)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.fetchedAt, fetchedAt) || other.fetchedAt == fetchedAt)&&(identical(other.lastError, lastError) || other.lastError == lastError)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,kind,url,branch,path,enabled,fetchedAt,lastError,createdAt,updatedAt);
}

@override
String toString() {
    return 'CatalogSource(id: $id, name: $name, kind: $kind, url: $url, branch: $branch, path: $path, enabled: $enabled, fetchedAt: $fetchedAt, lastError: $lastError, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$CatalogSourceCopyWith<$Res> implements $CatalogSourceCopyWith<$Res> {
  factory _$CatalogSourceCopyWith(_CatalogSource value, $Res Function(_CatalogSource) _then) = __$CatalogSourceCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, CatalogSourceKind kind, String url, String? branch, String? path, bool enabled,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? fetchedAt, String? lastError,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class __$CatalogSourceCopyWithImpl<$Res>
    implements _$CatalogSourceCopyWith<$Res> {
  __$CatalogSourceCopyWithImpl(this._self, this._then);

  final _CatalogSource _self;
  final $Res Function(_CatalogSource) _then;

/// Create a copy of CatalogSource
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? kind = null,Object? url = null,Object? branch = freezed,Object? path = freezed,Object? enabled = null,Object? fetchedAt = freezed,Object? lastError = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_CatalogSource(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as CatalogSourceKind,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,branch: freezed == branch ? _self.branch : branch // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,fetchedAt: freezed == fetchedAt ? _self.fetchedAt : fetchedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastError: freezed == lastError ? _self.lastError : lastError // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$CatalogSourceCreate {

 String get name; CatalogSourceKind get kind; String get url; String? get branch; String? get path;
/// Create a copy of CatalogSourceCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogSourceCreateCopyWith<CatalogSourceCreate> get copyWith => _$CatalogSourceCreateCopyWithImpl<CatalogSourceCreate>(this as CatalogSourceCreate, _$identity);

  /// Serializes this CatalogSourceCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CatalogSourceCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogSourceCreate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.branch, _this.branch) || other.branch == _this.branch)&&(identical(other.path, _this.path) || other.path == _this.path));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CatalogSourceCreate;
  return Object.hash(runtimeType,_this.name,_this.kind,_this.url,_this.branch,_this.path);
}

@override
String toString() {
  final _this = this as CatalogSourceCreate;
  return 'CatalogSourceCreate(name: ${_this.name}, kind: ${_this.kind}, url: ${_this.url}, branch: ${_this.branch}, path: ${_this.path})';
}


}

/// @nodoc
abstract mixin class $CatalogSourceCreateCopyWith<$Res>  {
  factory $CatalogSourceCreateCopyWith(CatalogSourceCreate value, $Res Function(CatalogSourceCreate) _then) = _$CatalogSourceCreateCopyWithImpl;
@useResult
$Res call({
 String name, CatalogSourceKind kind, String url, String? branch, String? path
});




}
/// @nodoc
class _$CatalogSourceCreateCopyWithImpl<$Res>
    implements $CatalogSourceCreateCopyWith<$Res> {
  _$CatalogSourceCreateCopyWithImpl(this._self, this._then);

  final CatalogSourceCreate _self;
  final $Res Function(CatalogSourceCreate) _then;

/// Create a copy of CatalogSourceCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? kind = null,Object? url = null,Object? branch = freezed,Object? path = freezed,}) {
  return _then(CatalogSourceCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as CatalogSourceKind,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,branch: freezed == branch ? _self.branch : branch // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogSourceCreate].
extension CatalogSourceCreatePatterns on CatalogSourceCreate {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogSourceCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogSourceCreate() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogSourceCreate value)  $default,){
final _that = this;
switch (_that) {
case _CatalogSourceCreate():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogSourceCreate value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogSourceCreate() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  CatalogSourceKind kind,  String url,  String? branch,  String? path)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogSourceCreate() when $default != null:
return $default(_that.name,_that.kind,_that.url,_that.branch,_that.path);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  CatalogSourceKind kind,  String url,  String? branch,  String? path)  $default,) {final _that = this;
switch (_that) {
case _CatalogSourceCreate():
return $default(_that.name,_that.kind,_that.url,_that.branch,_that.path);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  CatalogSourceKind kind,  String url,  String? branch,  String? path)?  $default,) {final _that = this;
switch (_that) {
case _CatalogSourceCreate() when $default != null:
return $default(_that.name,_that.kind,_that.url,_that.branch,_that.path);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogSourceCreate implements CatalogSourceCreate {
  const _CatalogSourceCreate({required this.name, required this.kind, required this.url, this.branch, this.path});
  factory _CatalogSourceCreate.fromJson(Map<String, dynamic> json) => _$CatalogSourceCreateFromJson(json);

@override final  String name;
@override final  CatalogSourceKind kind;
@override final  String url;
@override final  String? branch;
@override final  String? path;

/// Create a copy of CatalogSourceCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogSourceCreateCopyWith<_CatalogSourceCreate> get copyWith => __$CatalogSourceCreateCopyWithImpl<_CatalogSourceCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogSourceCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogSourceCreate&&(identical(other.name, name) || other.name == name)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.url, url) || other.url == url)&&(identical(other.branch, branch) || other.branch == branch)&&(identical(other.path, path) || other.path == path));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,kind,url,branch,path);
}

@override
String toString() {
    return 'CatalogSourceCreate(name: $name, kind: $kind, url: $url, branch: $branch, path: $path)';
}


}

/// @nodoc
abstract mixin class _$CatalogSourceCreateCopyWith<$Res> implements $CatalogSourceCreateCopyWith<$Res> {
  factory _$CatalogSourceCreateCopyWith(_CatalogSourceCreate value, $Res Function(_CatalogSourceCreate) _then) = __$CatalogSourceCreateCopyWithImpl;
@override @useResult
$Res call({
 String name, CatalogSourceKind kind, String url, String? branch, String? path
});




}
/// @nodoc
class __$CatalogSourceCreateCopyWithImpl<$Res>
    implements _$CatalogSourceCreateCopyWith<$Res> {
  __$CatalogSourceCreateCopyWithImpl(this._self, this._then);

  final _CatalogSourceCreate _self;
  final $Res Function(_CatalogSourceCreate) _then;

/// Create a copy of CatalogSourceCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? kind = null,Object? url = null,Object? branch = freezed,Object? path = freezed,}) {
  return _then(_CatalogSourceCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as CatalogSourceKind,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,branch: freezed == branch ? _self.branch : branch // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CatalogSourceUpdate {

 String? get name; String? get url; String? get branch; String? get path; bool? get enabled;
/// Create a copy of CatalogSourceUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogSourceUpdateCopyWith<CatalogSourceUpdate> get copyWith => _$CatalogSourceUpdateCopyWithImpl<CatalogSourceUpdate>(this as CatalogSourceUpdate, _$identity);

  /// Serializes this CatalogSourceUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CatalogSourceUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogSourceUpdate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.branch, _this.branch) || other.branch == _this.branch)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CatalogSourceUpdate;
  return Object.hash(runtimeType,_this.name,_this.url,_this.branch,_this.path,_this.enabled);
}

@override
String toString() {
  final _this = this as CatalogSourceUpdate;
  return 'CatalogSourceUpdate(name: ${_this.name}, url: ${_this.url}, branch: ${_this.branch}, path: ${_this.path}, enabled: ${_this.enabled})';
}


}

/// @nodoc
abstract mixin class $CatalogSourceUpdateCopyWith<$Res>  {
  factory $CatalogSourceUpdateCopyWith(CatalogSourceUpdate value, $Res Function(CatalogSourceUpdate) _then) = _$CatalogSourceUpdateCopyWithImpl;
@useResult
$Res call({
 String? name, String? url, String? branch, String? path, bool? enabled
});




}
/// @nodoc
class _$CatalogSourceUpdateCopyWithImpl<$Res>
    implements $CatalogSourceUpdateCopyWith<$Res> {
  _$CatalogSourceUpdateCopyWithImpl(this._self, this._then);

  final CatalogSourceUpdate _self;
  final $Res Function(CatalogSourceUpdate) _then;

/// Create a copy of CatalogSourceUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? url = freezed,Object? branch = freezed,Object? path = freezed,Object? enabled = freezed,}) {
  return _then(CatalogSourceUpdate(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,branch: freezed == branch ? _self.branch : branch // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,enabled: freezed == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogSourceUpdate].
extension CatalogSourceUpdatePatterns on CatalogSourceUpdate {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogSourceUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogSourceUpdate() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogSourceUpdate value)  $default,){
final _that = this;
switch (_that) {
case _CatalogSourceUpdate():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogSourceUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogSourceUpdate() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  String? url,  String? branch,  String? path,  bool? enabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogSourceUpdate() when $default != null:
return $default(_that.name,_that.url,_that.branch,_that.path,_that.enabled);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  String? url,  String? branch,  String? path,  bool? enabled)  $default,) {final _that = this;
switch (_that) {
case _CatalogSourceUpdate():
return $default(_that.name,_that.url,_that.branch,_that.path,_that.enabled);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  String? url,  String? branch,  String? path,  bool? enabled)?  $default,) {final _that = this;
switch (_that) {
case _CatalogSourceUpdate() when $default != null:
return $default(_that.name,_that.url,_that.branch,_that.path,_that.enabled);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogSourceUpdate implements CatalogSourceUpdate {
  const _CatalogSourceUpdate({this.name, this.url, this.branch, this.path, this.enabled});
  factory _CatalogSourceUpdate.fromJson(Map<String, dynamic> json) => _$CatalogSourceUpdateFromJson(json);

@override final  String? name;
@override final  String? url;
@override final  String? branch;
@override final  String? path;
@override final  bool? enabled;

/// Create a copy of CatalogSourceUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogSourceUpdateCopyWith<_CatalogSourceUpdate> get copyWith => __$CatalogSourceUpdateCopyWithImpl<_CatalogSourceUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogSourceUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogSourceUpdate&&(identical(other.name, name) || other.name == name)&&(identical(other.url, url) || other.url == url)&&(identical(other.branch, branch) || other.branch == branch)&&(identical(other.path, path) || other.path == path)&&(identical(other.enabled, enabled) || other.enabled == enabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,url,branch,path,enabled);
}

@override
String toString() {
    return 'CatalogSourceUpdate(name: $name, url: $url, branch: $branch, path: $path, enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class _$CatalogSourceUpdateCopyWith<$Res> implements $CatalogSourceUpdateCopyWith<$Res> {
  factory _$CatalogSourceUpdateCopyWith(_CatalogSourceUpdate value, $Res Function(_CatalogSourceUpdate) _then) = __$CatalogSourceUpdateCopyWithImpl;
@override @useResult
$Res call({
 String? name, String? url, String? branch, String? path, bool? enabled
});




}
/// @nodoc
class __$CatalogSourceUpdateCopyWithImpl<$Res>
    implements _$CatalogSourceUpdateCopyWith<$Res> {
  __$CatalogSourceUpdateCopyWithImpl(this._self, this._then);

  final _CatalogSourceUpdate _self;
  final $Res Function(_CatalogSourceUpdate) _then;

/// Create a copy of CatalogSourceUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? url = freezed,Object? branch = freezed,Object? path = freezed,Object? enabled = freezed,}) {
  return _then(_CatalogSourceUpdate(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,branch: freezed == branch ? _self.branch : branch // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,enabled: freezed == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$ExistingFilamentSummary {

 String get id; String get name; String get material; double get density; double? get diameter; List<String> get colors; String get colorName; double? get netWeight; double? get spoolWeight; Finish? get finish; int? get printTempMin; int? get printTempMax;
/// Create a copy of ExistingFilamentSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExistingFilamentSummaryCopyWith<ExistingFilamentSummary> get copyWith => _$ExistingFilamentSummaryCopyWithImpl<ExistingFilamentSummary>(this as ExistingFilamentSummary, _$identity);

  /// Serializes this ExistingFilamentSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExistingFilamentSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExistingFilamentSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.material, _this.material) || other.material == _this.material)&&(identical(other.density, _this.density) || other.density == _this.density)&&(identical(other.diameter, _this.diameter) || other.diameter == _this.diameter)&&const DeepCollectionEquality().equals(other.colors, _this.colors)&&(identical(other.colorName, _this.colorName) || other.colorName == _this.colorName)&&(identical(other.netWeight, _this.netWeight) || other.netWeight == _this.netWeight)&&(identical(other.spoolWeight, _this.spoolWeight) || other.spoolWeight == _this.spoolWeight)&&(identical(other.finish, _this.finish) || other.finish == _this.finish)&&(identical(other.printTempMin, _this.printTempMin) || other.printTempMin == _this.printTempMin)&&(identical(other.printTempMax, _this.printTempMax) || other.printTempMax == _this.printTempMax));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExistingFilamentSummary;
  return Object.hash(runtimeType,_this.id,_this.name,_this.material,_this.density,_this.diameter,const DeepCollectionEquality().hash(_this.colors),_this.colorName,_this.netWeight,_this.spoolWeight,_this.finish,_this.printTempMin,_this.printTempMax);
}

@override
String toString() {
  final _this = this as ExistingFilamentSummary;
  return 'ExistingFilamentSummary(id: ${_this.id}, name: ${_this.name}, material: ${_this.material}, density: ${_this.density}, diameter: ${_this.diameter}, colors: ${_this.colors}, colorName: ${_this.colorName}, netWeight: ${_this.netWeight}, spoolWeight: ${_this.spoolWeight}, finish: ${_this.finish}, printTempMin: ${_this.printTempMin}, printTempMax: ${_this.printTempMax})';
}


}

/// @nodoc
abstract mixin class $ExistingFilamentSummaryCopyWith<$Res>  {
  factory $ExistingFilamentSummaryCopyWith(ExistingFilamentSummary value, $Res Function(ExistingFilamentSummary) _then) = _$ExistingFilamentSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String name, String material, double density, double? diameter, List<String> colors, String colorName, double? netWeight, double? spoolWeight, Finish? finish, int? printTempMin, int? printTempMax
});




}
/// @nodoc
class _$ExistingFilamentSummaryCopyWithImpl<$Res>
    implements $ExistingFilamentSummaryCopyWith<$Res> {
  _$ExistingFilamentSummaryCopyWithImpl(this._self, this._then);

  final ExistingFilamentSummary _self;
  final $Res Function(ExistingFilamentSummary) _then;

/// Create a copy of ExistingFilamentSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? material = null,Object? density = null,Object? diameter = freezed,Object? colors = null,Object? colorName = null,Object? netWeight = freezed,Object? spoolWeight = freezed,Object? finish = freezed,Object? printTempMin = freezed,Object? printTempMax = freezed,}) {
  return _then(ExistingFilamentSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,material: null == material ? _self.material : material // ignore: cast_nullable_to_non_nullable
as String,density: null == density ? _self.density : density // ignore: cast_nullable_to_non_nullable
as double,diameter: freezed == diameter ? _self.diameter : diameter // ignore: cast_nullable_to_non_nullable
as double?,colors: null == colors ? _self.colors : colors // ignore: cast_nullable_to_non_nullable
as List<String>,colorName: null == colorName ? _self.colorName : colorName // ignore: cast_nullable_to_non_nullable
as String,netWeight: freezed == netWeight ? _self.netWeight : netWeight // ignore: cast_nullable_to_non_nullable
as double?,spoolWeight: freezed == spoolWeight ? _self.spoolWeight : spoolWeight // ignore: cast_nullable_to_non_nullable
as double?,finish: freezed == finish ? _self.finish : finish // ignore: cast_nullable_to_non_nullable
as Finish?,printTempMin: freezed == printTempMin ? _self.printTempMin : printTempMin // ignore: cast_nullable_to_non_nullable
as int?,printTempMax: freezed == printTempMax ? _self.printTempMax : printTempMax // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExistingFilamentSummary].
extension ExistingFilamentSummaryPatterns on ExistingFilamentSummary {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExistingFilamentSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExistingFilamentSummary() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExistingFilamentSummary value)  $default,){
final _that = this;
switch (_that) {
case _ExistingFilamentSummary():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExistingFilamentSummary value)?  $default,){
final _that = this;
switch (_that) {
case _ExistingFilamentSummary() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String material,  double density,  double? diameter,  List<String> colors,  String colorName,  double? netWeight,  double? spoolWeight,  Finish? finish,  int? printTempMin,  int? printTempMax)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExistingFilamentSummary() when $default != null:
return $default(_that.id,_that.name,_that.material,_that.density,_that.diameter,_that.colors,_that.colorName,_that.netWeight,_that.spoolWeight,_that.finish,_that.printTempMin,_that.printTempMax);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String material,  double density,  double? diameter,  List<String> colors,  String colorName,  double? netWeight,  double? spoolWeight,  Finish? finish,  int? printTempMin,  int? printTempMax)  $default,) {final _that = this;
switch (_that) {
case _ExistingFilamentSummary():
return $default(_that.id,_that.name,_that.material,_that.density,_that.diameter,_that.colors,_that.colorName,_that.netWeight,_that.spoolWeight,_that.finish,_that.printTempMin,_that.printTempMax);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String material,  double density,  double? diameter,  List<String> colors,  String colorName,  double? netWeight,  double? spoolWeight,  Finish? finish,  int? printTempMin,  int? printTempMax)?  $default,) {final _that = this;
switch (_that) {
case _ExistingFilamentSummary() when $default != null:
return $default(_that.id,_that.name,_that.material,_that.density,_that.diameter,_that.colors,_that.colorName,_that.netWeight,_that.spoolWeight,_that.finish,_that.printTempMin,_that.printTempMax);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ExistingFilamentSummary implements ExistingFilamentSummary {
  const _ExistingFilamentSummary({required this.id, this.name = '', this.material = '', this.density = 0, this.diameter,  List<String> colors = const <String>[], this.colorName = '', this.netWeight, this.spoolWeight, this.finish, this.printTempMin, this.printTempMax}): _colors = colors;
  factory _ExistingFilamentSummary.fromJson(Map<String, dynamic> json) => _$ExistingFilamentSummaryFromJson(json);

@override final  String id;
@override@JsonKey() final  String name;
@override@JsonKey() final  String material;
@override@JsonKey() final  double density;
@override final  double? diameter;
 final  List<String> _colors;
@override@JsonKey() List<String> get colors {
  if (_colors is EqualUnmodifiableListView) return _colors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_colors);
}

@override@JsonKey() final  String colorName;
@override final  double? netWeight;
@override final  double? spoolWeight;
@override final  Finish? finish;
@override final  int? printTempMin;
@override final  int? printTempMax;

/// Create a copy of ExistingFilamentSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExistingFilamentSummaryCopyWith<_ExistingFilamentSummary> get copyWith => __$ExistingFilamentSummaryCopyWithImpl<_ExistingFilamentSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExistingFilamentSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExistingFilamentSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.material, material) || other.material == material)&&(identical(other.density, density) || other.density == density)&&(identical(other.diameter, diameter) || other.diameter == diameter)&&const DeepCollectionEquality().equals(other.colors, _colors)&&(identical(other.colorName, colorName) || other.colorName == colorName)&&(identical(other.netWeight, netWeight) || other.netWeight == netWeight)&&(identical(other.spoolWeight, spoolWeight) || other.spoolWeight == spoolWeight)&&(identical(other.finish, finish) || other.finish == finish)&&(identical(other.printTempMin, printTempMin) || other.printTempMin == printTempMin)&&(identical(other.printTempMax, printTempMax) || other.printTempMax == printTempMax));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,material,density,diameter,const DeepCollectionEquality().hash(_colors),colorName,netWeight,spoolWeight,finish,printTempMin,printTempMax);
}

@override
String toString() {
    return 'ExistingFilamentSummary(id: $id, name: $name, material: $material, density: $density, diameter: $diameter, colors: $colors, colorName: $colorName, netWeight: $netWeight, spoolWeight: $spoolWeight, finish: $finish, printTempMin: $printTempMin, printTempMax: $printTempMax)';
}


}

/// @nodoc
abstract mixin class _$ExistingFilamentSummaryCopyWith<$Res> implements $ExistingFilamentSummaryCopyWith<$Res> {
  factory _$ExistingFilamentSummaryCopyWith(_ExistingFilamentSummary value, $Res Function(_ExistingFilamentSummary) _then) = __$ExistingFilamentSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String material, double density, double? diameter, List<String> colors, String colorName, double? netWeight, double? spoolWeight, Finish? finish, int? printTempMin, int? printTempMax
});




}
/// @nodoc
class __$ExistingFilamentSummaryCopyWithImpl<$Res>
    implements _$ExistingFilamentSummaryCopyWith<$Res> {
  __$ExistingFilamentSummaryCopyWithImpl(this._self, this._then);

  final _ExistingFilamentSummary _self;
  final $Res Function(_ExistingFilamentSummary) _then;

/// Create a copy of ExistingFilamentSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? material = null,Object? density = null,Object? diameter = freezed,Object? colors = null,Object? colorName = null,Object? netWeight = freezed,Object? spoolWeight = freezed,Object? finish = freezed,Object? printTempMin = freezed,Object? printTempMax = freezed,}) {
  return _then(_ExistingFilamentSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,material: null == material ? _self.material : material // ignore: cast_nullable_to_non_nullable
as String,density: null == density ? _self.density : density // ignore: cast_nullable_to_non_nullable
as double,diameter: freezed == diameter ? _self.diameter : diameter // ignore: cast_nullable_to_non_nullable
as double?,colors: null == colors ? _self._colors : colors // ignore: cast_nullable_to_non_nullable
as List<String>,colorName: null == colorName ? _self.colorName : colorName // ignore: cast_nullable_to_non_nullable
as String,netWeight: freezed == netWeight ? _self.netWeight : netWeight // ignore: cast_nullable_to_non_nullable
as double?,spoolWeight: freezed == spoolWeight ? _self.spoolWeight : spoolWeight // ignore: cast_nullable_to_non_nullable
as double?,finish: freezed == finish ? _self.finish : finish // ignore: cast_nullable_to_non_nullable
as Finish?,printTempMin: freezed == printTempMin ? _self.printTempMin : printTempMin // ignore: cast_nullable_to_non_nullable
as int?,printTempMax: freezed == printTempMax ? _self.printTempMax : printTempMax // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$CatalogConflict {

 String get externalId; ExistingFilamentSummary get existing; CatalogCandidate get candidate;
/// Create a copy of CatalogConflict
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogConflictCopyWith<CatalogConflict> get copyWith => _$CatalogConflictCopyWithImpl<CatalogConflict>(this as CatalogConflict, _$identity);

  /// Serializes this CatalogConflict to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CatalogConflict;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogConflict&&(identical(other.externalId, _this.externalId) || other.externalId == _this.externalId)&&(identical(other.existing, _this.existing) || other.existing == _this.existing)&&(identical(other.candidate, _this.candidate) || other.candidate == _this.candidate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CatalogConflict;
  return Object.hash(runtimeType,_this.externalId,_this.existing,_this.candidate);
}

@override
String toString() {
  final _this = this as CatalogConflict;
  return 'CatalogConflict(externalId: ${_this.externalId}, existing: ${_this.existing}, candidate: ${_this.candidate})';
}


}

/// @nodoc
abstract mixin class $CatalogConflictCopyWith<$Res>  {
  factory $CatalogConflictCopyWith(CatalogConflict value, $Res Function(CatalogConflict) _then) = _$CatalogConflictCopyWithImpl;
@useResult
$Res call({
 String externalId, ExistingFilamentSummary existing, CatalogCandidate candidate
});


$ExistingFilamentSummaryCopyWith<$Res> get existing;$CatalogCandidateCopyWith<$Res> get candidate;

}
/// @nodoc
class _$CatalogConflictCopyWithImpl<$Res>
    implements $CatalogConflictCopyWith<$Res> {
  _$CatalogConflictCopyWithImpl(this._self, this._then);

  final CatalogConflict _self;
  final $Res Function(CatalogConflict) _then;

/// Create a copy of CatalogConflict
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? externalId = null,Object? existing = null,Object? candidate = null,}) {
  return _then(CatalogConflict(
externalId: null == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String,existing: null == existing ? _self.existing : existing // ignore: cast_nullable_to_non_nullable
as ExistingFilamentSummary,candidate: null == candidate ? _self.candidate : candidate // ignore: cast_nullable_to_non_nullable
as CatalogCandidate,
  ));
}
/// Create a copy of CatalogConflict
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExistingFilamentSummaryCopyWith<$Res> get existing {
  
  return $ExistingFilamentSummaryCopyWith<$Res>(_self.existing, (value) {
    return _then(_self.copyWith(existing: value));
  });
}/// Create a copy of CatalogConflict
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CatalogCandidateCopyWith<$Res> get candidate {
  
  return $CatalogCandidateCopyWith<$Res>(_self.candidate, (value) {
    return _then(_self.copyWith(candidate: value));
  });
}
}


/// Adds pattern-matching-related methods to [CatalogConflict].
extension CatalogConflictPatterns on CatalogConflict {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogConflict value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogConflict() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogConflict value)  $default,){
final _that = this;
switch (_that) {
case _CatalogConflict():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogConflict value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogConflict() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String externalId,  ExistingFilamentSummary existing,  CatalogCandidate candidate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogConflict() when $default != null:
return $default(_that.externalId,_that.existing,_that.candidate);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String externalId,  ExistingFilamentSummary existing,  CatalogCandidate candidate)  $default,) {final _that = this;
switch (_that) {
case _CatalogConflict():
return $default(_that.externalId,_that.existing,_that.candidate);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String externalId,  ExistingFilamentSummary existing,  CatalogCandidate candidate)?  $default,) {final _that = this;
switch (_that) {
case _CatalogConflict() when $default != null:
return $default(_that.externalId,_that.existing,_that.candidate);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _CatalogConflict implements CatalogConflict {
  const _CatalogConflict({required this.externalId, required this.existing, required this.candidate});
  factory _CatalogConflict.fromJson(Map<String, dynamic> json) => _$CatalogConflictFromJson(json);

@override final  String externalId;
@override final  ExistingFilamentSummary existing;
@override final  CatalogCandidate candidate;

/// Create a copy of CatalogConflict
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogConflictCopyWith<_CatalogConflict> get copyWith => __$CatalogConflictCopyWithImpl<_CatalogConflict>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogConflictToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogConflict&&(identical(other.externalId, externalId) || other.externalId == externalId)&&(identical(other.existing, existing) || other.existing == existing)&&(identical(other.candidate, candidate) || other.candidate == candidate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,externalId,existing,candidate);
}

@override
String toString() {
    return 'CatalogConflict(externalId: $externalId, existing: $existing, candidate: $candidate)';
}


}

/// @nodoc
abstract mixin class _$CatalogConflictCopyWith<$Res> implements $CatalogConflictCopyWith<$Res> {
  factory _$CatalogConflictCopyWith(_CatalogConflict value, $Res Function(_CatalogConflict) _then) = __$CatalogConflictCopyWithImpl;
@override @useResult
$Res call({
 String externalId, ExistingFilamentSummary existing, CatalogCandidate candidate
});


@override $ExistingFilamentSummaryCopyWith<$Res> get existing;@override $CatalogCandidateCopyWith<$Res> get candidate;

}
/// @nodoc
class __$CatalogConflictCopyWithImpl<$Res>
    implements _$CatalogConflictCopyWith<$Res> {
  __$CatalogConflictCopyWithImpl(this._self, this._then);

  final _CatalogConflict _self;
  final $Res Function(_CatalogConflict) _then;

/// Create a copy of CatalogConflict
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? externalId = null,Object? existing = null,Object? candidate = null,}) {
  return _then(_CatalogConflict(
externalId: null == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String,existing: null == existing ? _self.existing : existing // ignore: cast_nullable_to_non_nullable
as ExistingFilamentSummary,candidate: null == candidate ? _self.candidate : candidate // ignore: cast_nullable_to_non_nullable
as CatalogCandidate,
  ));
}

/// Create a copy of CatalogConflict
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExistingFilamentSummaryCopyWith<$Res> get existing {
  
  return $ExistingFilamentSummaryCopyWith<$Res>(_self.existing, (value) {
    return _then(_self.copyWith(existing: value));
  });
}/// Create a copy of CatalogConflict
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CatalogCandidateCopyWith<$Res> get candidate {
  
  return $CatalogCandidateCopyWith<$Res>(_self.candidate, (value) {
    return _then(_self.copyWith(candidate: value));
  });
}
}


/// @nodoc
mixin _$ConflictResolutionOut {

 String get externalId; CatalogCandidate get candidate; ConflictAction get action; String? get renameTo; Map<String, dynamic> get mergeFields;
/// Create a copy of ConflictResolutionOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConflictResolutionOutCopyWith<ConflictResolutionOut> get copyWith => _$ConflictResolutionOutCopyWithImpl<ConflictResolutionOut>(this as ConflictResolutionOut, _$identity);

  /// Serializes this ConflictResolutionOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ConflictResolutionOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConflictResolutionOut&&(identical(other.externalId, _this.externalId) || other.externalId == _this.externalId)&&(identical(other.candidate, _this.candidate) || other.candidate == _this.candidate)&&(identical(other.action, _this.action) || other.action == _this.action)&&(identical(other.renameTo, _this.renameTo) || other.renameTo == _this.renameTo)&&const DeepCollectionEquality().equals(other.mergeFields, _this.mergeFields));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ConflictResolutionOut;
  return Object.hash(runtimeType,_this.externalId,_this.candidate,_this.action,_this.renameTo,const DeepCollectionEquality().hash(_this.mergeFields));
}

@override
String toString() {
  final _this = this as ConflictResolutionOut;
  return 'ConflictResolutionOut(externalId: ${_this.externalId}, candidate: ${_this.candidate}, action: ${_this.action}, renameTo: ${_this.renameTo}, mergeFields: ${_this.mergeFields})';
}


}

/// @nodoc
abstract mixin class $ConflictResolutionOutCopyWith<$Res>  {
  factory $ConflictResolutionOutCopyWith(ConflictResolutionOut value, $Res Function(ConflictResolutionOut) _then) = _$ConflictResolutionOutCopyWithImpl;
@useResult
$Res call({
 String externalId, CatalogCandidate candidate, ConflictAction action, String? renameTo, Map<String, dynamic> mergeFields
});


$CatalogCandidateCopyWith<$Res> get candidate;

}
/// @nodoc
class _$ConflictResolutionOutCopyWithImpl<$Res>
    implements $ConflictResolutionOutCopyWith<$Res> {
  _$ConflictResolutionOutCopyWithImpl(this._self, this._then);

  final ConflictResolutionOut _self;
  final $Res Function(ConflictResolutionOut) _then;

/// Create a copy of ConflictResolutionOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? externalId = null,Object? candidate = null,Object? action = null,Object? renameTo = freezed,Object? mergeFields = null,}) {
  return _then(ConflictResolutionOut(
externalId: null == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String,candidate: null == candidate ? _self.candidate : candidate // ignore: cast_nullable_to_non_nullable
as CatalogCandidate,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as ConflictAction,renameTo: freezed == renameTo ? _self.renameTo : renameTo // ignore: cast_nullable_to_non_nullable
as String?,mergeFields: null == mergeFields ? _self.mergeFields : mergeFields // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}
/// Create a copy of ConflictResolutionOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CatalogCandidateCopyWith<$Res> get candidate {
  
  return $CatalogCandidateCopyWith<$Res>(_self.candidate, (value) {
    return _then(_self.copyWith(candidate: value));
  });
}
}


/// Adds pattern-matching-related methods to [ConflictResolutionOut].
extension ConflictResolutionOutPatterns on ConflictResolutionOut {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConflictResolutionOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConflictResolutionOut() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConflictResolutionOut value)  $default,){
final _that = this;
switch (_that) {
case _ConflictResolutionOut():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConflictResolutionOut value)?  $default,){
final _that = this;
switch (_that) {
case _ConflictResolutionOut() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String externalId,  CatalogCandidate candidate,  ConflictAction action,  String? renameTo,  Map<String, dynamic> mergeFields)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConflictResolutionOut() when $default != null:
return $default(_that.externalId,_that.candidate,_that.action,_that.renameTo,_that.mergeFields);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String externalId,  CatalogCandidate candidate,  ConflictAction action,  String? renameTo,  Map<String, dynamic> mergeFields)  $default,) {final _that = this;
switch (_that) {
case _ConflictResolutionOut():
return $default(_that.externalId,_that.candidate,_that.action,_that.renameTo,_that.mergeFields);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String externalId,  CatalogCandidate candidate,  ConflictAction action,  String? renameTo,  Map<String, dynamic> mergeFields)?  $default,) {final _that = this;
switch (_that) {
case _ConflictResolutionOut() when $default != null:
return $default(_that.externalId,_that.candidate,_that.action,_that.renameTo,_that.mergeFields);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ConflictResolutionOut implements ConflictResolutionOut {
  const _ConflictResolutionOut({required this.externalId, required this.candidate, required this.action, this.renameTo,  Map<String, dynamic> mergeFields = const <String, dynamic>{}}): _mergeFields = mergeFields;
  factory _ConflictResolutionOut.fromJson(Map<String, dynamic> json) => _$ConflictResolutionOutFromJson(json);

@override final  String externalId;
@override final  CatalogCandidate candidate;
@override final  ConflictAction action;
@override final  String? renameTo;
 final  Map<String, dynamic> _mergeFields;
@override@JsonKey() Map<String, dynamic> get mergeFields {
  if (_mergeFields is EqualUnmodifiableMapView) return _mergeFields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_mergeFields);
}


/// Create a copy of ConflictResolutionOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConflictResolutionOutCopyWith<_ConflictResolutionOut> get copyWith => __$ConflictResolutionOutCopyWithImpl<_ConflictResolutionOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConflictResolutionOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConflictResolutionOut&&(identical(other.externalId, externalId) || other.externalId == externalId)&&(identical(other.candidate, candidate) || other.candidate == candidate)&&(identical(other.action, action) || other.action == action)&&(identical(other.renameTo, renameTo) || other.renameTo == renameTo)&&const DeepCollectionEquality().equals(other.mergeFields, _mergeFields));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,externalId,candidate,action,renameTo,const DeepCollectionEquality().hash(_mergeFields));
}

@override
String toString() {
    return 'ConflictResolutionOut(externalId: $externalId, candidate: $candidate, action: $action, renameTo: $renameTo, mergeFields: $mergeFields)';
}


}

/// @nodoc
abstract mixin class _$ConflictResolutionOutCopyWith<$Res> implements $ConflictResolutionOutCopyWith<$Res> {
  factory _$ConflictResolutionOutCopyWith(_ConflictResolutionOut value, $Res Function(_ConflictResolutionOut) _then) = __$ConflictResolutionOutCopyWithImpl;
@override @useResult
$Res call({
 String externalId, CatalogCandidate candidate, ConflictAction action, String? renameTo, Map<String, dynamic> mergeFields
});


@override $CatalogCandidateCopyWith<$Res> get candidate;

}
/// @nodoc
class __$ConflictResolutionOutCopyWithImpl<$Res>
    implements _$ConflictResolutionOutCopyWith<$Res> {
  __$ConflictResolutionOutCopyWithImpl(this._self, this._then);

  final _ConflictResolutionOut _self;
  final $Res Function(_ConflictResolutionOut) _then;

/// Create a copy of ConflictResolutionOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? externalId = null,Object? candidate = null,Object? action = null,Object? renameTo = freezed,Object? mergeFields = null,}) {
  return _then(_ConflictResolutionOut(
externalId: null == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String,candidate: null == candidate ? _self.candidate : candidate // ignore: cast_nullable_to_non_nullable
as CatalogCandidate,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as ConflictAction,renameTo: freezed == renameTo ? _self.renameTo : renameTo // ignore: cast_nullable_to_non_nullable
as String?,mergeFields: null == mergeFields ? _self._mergeFields : mergeFields // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

/// Create a copy of ConflictResolutionOut
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CatalogCandidateCopyWith<$Res> get candidate {
  
  return $CatalogCandidateCopyWith<$Res>(_self.candidate, (value) {
    return _then(_self.copyWith(candidate: value));
  });
}
}


/// @nodoc
mixin _$ExternalFilament {

 String get id;/// Upstream SKU identifier (e.g. SpoolmanDB `3dxtech_asa_3dxmaxblack_*`).
/// Distinct from [id], which is the catalog DB row UUID. The import
/// endpoint at `/external/filaments/{externalId}/import` expects this
/// SKU — passing [id] would target the wrong row. Nullable for legacy
/// catalog rows that pre-date the upstream mirror.
 String? get externalId; String get name; String get manufacturer; String get material; double? get density; double? get diameter; List<String> get colors; String? get colorHex;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get fetchedAt; String? get sourceId; CatalogSourceKind? get sourceKind;
/// Create a copy of ExternalFilament
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExternalFilamentCopyWith<ExternalFilament> get copyWith => _$ExternalFilamentCopyWithImpl<ExternalFilament>(this as ExternalFilament, _$identity);

  /// Serializes this ExternalFilament to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExternalFilament;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExternalFilament&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.externalId, _this.externalId) || other.externalId == _this.externalId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.manufacturer, _this.manufacturer) || other.manufacturer == _this.manufacturer)&&(identical(other.material, _this.material) || other.material == _this.material)&&(identical(other.density, _this.density) || other.density == _this.density)&&(identical(other.diameter, _this.diameter) || other.diameter == _this.diameter)&&const DeepCollectionEquality().equals(other.colors, _this.colors)&&(identical(other.colorHex, _this.colorHex) || other.colorHex == _this.colorHex)&&(identical(other.fetchedAt, _this.fetchedAt) || other.fetchedAt == _this.fetchedAt)&&(identical(other.sourceId, _this.sourceId) || other.sourceId == _this.sourceId)&&(identical(other.sourceKind, _this.sourceKind) || other.sourceKind == _this.sourceKind));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExternalFilament;
  return Object.hash(runtimeType,_this.id,_this.externalId,_this.name,_this.manufacturer,_this.material,_this.density,_this.diameter,const DeepCollectionEquality().hash(_this.colors),_this.colorHex,_this.fetchedAt,_this.sourceId,_this.sourceKind);
}

@override
String toString() {
  final _this = this as ExternalFilament;
  return 'ExternalFilament(id: ${_this.id}, externalId: ${_this.externalId}, name: ${_this.name}, manufacturer: ${_this.manufacturer}, material: ${_this.material}, density: ${_this.density}, diameter: ${_this.diameter}, colors: ${_this.colors}, colorHex: ${_this.colorHex}, fetchedAt: ${_this.fetchedAt}, sourceId: ${_this.sourceId}, sourceKind: ${_this.sourceKind})';
}


}

/// @nodoc
abstract mixin class $ExternalFilamentCopyWith<$Res>  {
  factory $ExternalFilamentCopyWith(ExternalFilament value, $Res Function(ExternalFilament) _then) = _$ExternalFilamentCopyWithImpl;
@useResult
$Res call({
 String id, String? externalId, String name, String manufacturer, String material, double? density, double? diameter, List<String> colors, String? colorHex,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? fetchedAt, String? sourceId, CatalogSourceKind? sourceKind
});




}
/// @nodoc
class _$ExternalFilamentCopyWithImpl<$Res>
    implements $ExternalFilamentCopyWith<$Res> {
  _$ExternalFilamentCopyWithImpl(this._self, this._then);

  final ExternalFilament _self;
  final $Res Function(ExternalFilament) _then;

/// Create a copy of ExternalFilament
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? externalId = freezed,Object? name = null,Object? manufacturer = null,Object? material = null,Object? density = freezed,Object? diameter = freezed,Object? colors = null,Object? colorHex = freezed,Object? fetchedAt = freezed,Object? sourceId = freezed,Object? sourceKind = freezed,}) {
  return _then(ExternalFilament(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,externalId: freezed == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,manufacturer: null == manufacturer ? _self.manufacturer : manufacturer // ignore: cast_nullable_to_non_nullable
as String,material: null == material ? _self.material : material // ignore: cast_nullable_to_non_nullable
as String,density: freezed == density ? _self.density : density // ignore: cast_nullable_to_non_nullable
as double?,diameter: freezed == diameter ? _self.diameter : diameter // ignore: cast_nullable_to_non_nullable
as double?,colors: null == colors ? _self.colors : colors // ignore: cast_nullable_to_non_nullable
as List<String>,colorHex: freezed == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String?,fetchedAt: freezed == fetchedAt ? _self.fetchedAt : fetchedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,sourceId: freezed == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as String?,sourceKind: freezed == sourceKind ? _self.sourceKind : sourceKind // ignore: cast_nullable_to_non_nullable
as CatalogSourceKind?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExternalFilament].
extension ExternalFilamentPatterns on ExternalFilament {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExternalFilament value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExternalFilament() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExternalFilament value)  $default,){
final _that = this;
switch (_that) {
case _ExternalFilament():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExternalFilament value)?  $default,){
final _that = this;
switch (_that) {
case _ExternalFilament() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? externalId,  String name,  String manufacturer,  String material,  double? density,  double? diameter,  List<String> colors,  String? colorHex, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? fetchedAt,  String? sourceId,  CatalogSourceKind? sourceKind)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExternalFilament() when $default != null:
return $default(_that.id,_that.externalId,_that.name,_that.manufacturer,_that.material,_that.density,_that.diameter,_that.colors,_that.colorHex,_that.fetchedAt,_that.sourceId,_that.sourceKind);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? externalId,  String name,  String manufacturer,  String material,  double? density,  double? diameter,  List<String> colors,  String? colorHex, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? fetchedAt,  String? sourceId,  CatalogSourceKind? sourceKind)  $default,) {final _that = this;
switch (_that) {
case _ExternalFilament():
return $default(_that.id,_that.externalId,_that.name,_that.manufacturer,_that.material,_that.density,_that.diameter,_that.colors,_that.colorHex,_that.fetchedAt,_that.sourceId,_that.sourceKind);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? externalId,  String name,  String manufacturer,  String material,  double? density,  double? diameter,  List<String> colors,  String? colorHex, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? fetchedAt,  String? sourceId,  CatalogSourceKind? sourceKind)?  $default,) {final _that = this;
switch (_that) {
case _ExternalFilament() when $default != null:
return $default(_that.id,_that.externalId,_that.name,_that.manufacturer,_that.material,_that.density,_that.diameter,_that.colors,_that.colorHex,_that.fetchedAt,_that.sourceId,_that.sourceKind);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ExternalFilament implements ExternalFilament {
  const _ExternalFilament({required this.id, this.externalId, required this.name, required this.manufacturer, required this.material, this.density, this.diameter,  List<String> colors = const <String>[], this.colorHex, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.fetchedAt, this.sourceId, this.sourceKind}): _colors = colors;
  factory _ExternalFilament.fromJson(Map<String, dynamic> json) => _$ExternalFilamentFromJson(json);

@override final  String id;
/// Upstream SKU identifier (e.g. SpoolmanDB `3dxtech_asa_3dxmaxblack_*`).
/// Distinct from [id], which is the catalog DB row UUID. The import
/// endpoint at `/external/filaments/{externalId}/import` expects this
/// SKU — passing [id] would target the wrong row. Nullable for legacy
/// catalog rows that pre-date the upstream mirror.
@override final  String? externalId;
@override final  String name;
@override final  String manufacturer;
@override final  String material;
@override final  double? density;
@override final  double? diameter;
 final  List<String> _colors;
@override@JsonKey() List<String> get colors {
  if (_colors is EqualUnmodifiableListView) return _colors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_colors);
}

@override final  String? colorHex;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? fetchedAt;
@override final  String? sourceId;
@override final  CatalogSourceKind? sourceKind;

/// Create a copy of ExternalFilament
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExternalFilamentCopyWith<_ExternalFilament> get copyWith => __$ExternalFilamentCopyWithImpl<_ExternalFilament>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExternalFilamentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExternalFilament&&(identical(other.id, id) || other.id == id)&&(identical(other.externalId, externalId) || other.externalId == externalId)&&(identical(other.name, name) || other.name == name)&&(identical(other.manufacturer, manufacturer) || other.manufacturer == manufacturer)&&(identical(other.material, material) || other.material == material)&&(identical(other.density, density) || other.density == density)&&(identical(other.diameter, diameter) || other.diameter == diameter)&&const DeepCollectionEquality().equals(other.colors, _colors)&&(identical(other.colorHex, colorHex) || other.colorHex == colorHex)&&(identical(other.fetchedAt, fetchedAt) || other.fetchedAt == fetchedAt)&&(identical(other.sourceId, sourceId) || other.sourceId == sourceId)&&(identical(other.sourceKind, sourceKind) || other.sourceKind == sourceKind));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,externalId,name,manufacturer,material,density,diameter,const DeepCollectionEquality().hash(_colors),colorHex,fetchedAt,sourceId,sourceKind);
}

@override
String toString() {
    return 'ExternalFilament(id: $id, externalId: $externalId, name: $name, manufacturer: $manufacturer, material: $material, density: $density, diameter: $diameter, colors: $colors, colorHex: $colorHex, fetchedAt: $fetchedAt, sourceId: $sourceId, sourceKind: $sourceKind)';
}


}

/// @nodoc
abstract mixin class _$ExternalFilamentCopyWith<$Res> implements $ExternalFilamentCopyWith<$Res> {
  factory _$ExternalFilamentCopyWith(_ExternalFilament value, $Res Function(_ExternalFilament) _then) = __$ExternalFilamentCopyWithImpl;
@override @useResult
$Res call({
 String id, String? externalId, String name, String manufacturer, String material, double? density, double? diameter, List<String> colors, String? colorHex,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? fetchedAt, String? sourceId, CatalogSourceKind? sourceKind
});




}
/// @nodoc
class __$ExternalFilamentCopyWithImpl<$Res>
    implements _$ExternalFilamentCopyWith<$Res> {
  __$ExternalFilamentCopyWithImpl(this._self, this._then);

  final _ExternalFilament _self;
  final $Res Function(_ExternalFilament) _then;

/// Create a copy of ExternalFilament
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? externalId = freezed,Object? name = null,Object? manufacturer = null,Object? material = null,Object? density = freezed,Object? diameter = freezed,Object? colors = null,Object? colorHex = freezed,Object? fetchedAt = freezed,Object? sourceId = freezed,Object? sourceKind = freezed,}) {
  return _then(_ExternalFilament(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,externalId: freezed == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,manufacturer: null == manufacturer ? _self.manufacturer : manufacturer // ignore: cast_nullable_to_non_nullable
as String,material: null == material ? _self.material : material // ignore: cast_nullable_to_non_nullable
as String,density: freezed == density ? _self.density : density // ignore: cast_nullable_to_non_nullable
as double?,diameter: freezed == diameter ? _self.diameter : diameter // ignore: cast_nullable_to_non_nullable
as double?,colors: null == colors ? _self._colors : colors // ignore: cast_nullable_to_non_nullable
as List<String>,colorHex: freezed == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String?,fetchedAt: freezed == fetchedAt ? _self.fetchedAt : fetchedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,sourceId: freezed == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as String?,sourceKind: freezed == sourceKind ? _self.sourceKind : sourceKind // ignore: cast_nullable_to_non_nullable
as CatalogSourceKind?,
  ));
}


}


/// @nodoc
mixin _$ExternalFilamentPage {

 List<ExternalFilament> get items; int get total; int get page; int get pageSize; int get totalPages;
/// Create a copy of ExternalFilamentPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExternalFilamentPageCopyWith<ExternalFilamentPage> get copyWith => _$ExternalFilamentPageCopyWithImpl<ExternalFilamentPage>(this as ExternalFilamentPage, _$identity);

  /// Serializes this ExternalFilamentPage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExternalFilamentPage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExternalFilamentPage&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.pageSize, _this.pageSize) || other.pageSize == _this.pageSize)&&(identical(other.totalPages, _this.totalPages) || other.totalPages == _this.totalPages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExternalFilamentPage;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.total,_this.page,_this.pageSize,_this.totalPages);
}

@override
String toString() {
  final _this = this as ExternalFilamentPage;
  return 'ExternalFilamentPage(items: ${_this.items}, total: ${_this.total}, page: ${_this.page}, pageSize: ${_this.pageSize}, totalPages: ${_this.totalPages})';
}


}

/// @nodoc
abstract mixin class $ExternalFilamentPageCopyWith<$Res>  {
  factory $ExternalFilamentPageCopyWith(ExternalFilamentPage value, $Res Function(ExternalFilamentPage) _then) = _$ExternalFilamentPageCopyWithImpl;
@useResult
$Res call({
 List<ExternalFilament> items, int total, int page, int pageSize, int totalPages
});




}
/// @nodoc
class _$ExternalFilamentPageCopyWithImpl<$Res>
    implements $ExternalFilamentPageCopyWith<$Res> {
  _$ExternalFilamentPageCopyWithImpl(this._self, this._then);

  final ExternalFilamentPage _self;
  final $Res Function(ExternalFilamentPage) _then;

/// Create a copy of ExternalFilamentPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? total = null,Object? page = null,Object? pageSize = null,Object? totalPages = null,}) {
  return _then(ExternalFilamentPage(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ExternalFilament>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ExternalFilamentPage].
extension ExternalFilamentPagePatterns on ExternalFilamentPage {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExternalFilamentPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExternalFilamentPage() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExternalFilamentPage value)  $default,){
final _that = this;
switch (_that) {
case _ExternalFilamentPage():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExternalFilamentPage value)?  $default,){
final _that = this;
switch (_that) {
case _ExternalFilamentPage() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ExternalFilament> items,  int total,  int page,  int pageSize,  int totalPages)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExternalFilamentPage() when $default != null:
return $default(_that.items,_that.total,_that.page,_that.pageSize,_that.totalPages);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ExternalFilament> items,  int total,  int page,  int pageSize,  int totalPages)  $default,) {final _that = this;
switch (_that) {
case _ExternalFilamentPage():
return $default(_that.items,_that.total,_that.page,_that.pageSize,_that.totalPages);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ExternalFilament> items,  int total,  int page,  int pageSize,  int totalPages)?  $default,) {final _that = this;
switch (_that) {
case _ExternalFilamentPage() when $default != null:
return $default(_that.items,_that.total,_that.page,_that.pageSize,_that.totalPages);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExternalFilamentPage implements ExternalFilamentPage {
  const _ExternalFilamentPage({ List<ExternalFilament> items = const <ExternalFilament>[], this.total = 0, this.page = 1, this.pageSize = 20, this.totalPages = 0}): _items = items;
  factory _ExternalFilamentPage.fromJson(Map<String, dynamic> json) => _$ExternalFilamentPageFromJson(json);

 final  List<ExternalFilament> _items;
@override@JsonKey() List<ExternalFilament> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  int total;
@override@JsonKey() final  int page;
@override@JsonKey() final  int pageSize;
@override@JsonKey() final  int totalPages;

/// Create a copy of ExternalFilamentPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExternalFilamentPageCopyWith<_ExternalFilamentPage> get copyWith => __$ExternalFilamentPageCopyWithImpl<_ExternalFilamentPage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExternalFilamentPageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExternalFilamentPage&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),total,page,pageSize,totalPages);
}

@override
String toString() {
    return 'ExternalFilamentPage(items: $items, total: $total, page: $page, pageSize: $pageSize, totalPages: $totalPages)';
}


}

/// @nodoc
abstract mixin class _$ExternalFilamentPageCopyWith<$Res> implements $ExternalFilamentPageCopyWith<$Res> {
  factory _$ExternalFilamentPageCopyWith(_ExternalFilamentPage value, $Res Function(_ExternalFilamentPage) _then) = __$ExternalFilamentPageCopyWithImpl;
@override @useResult
$Res call({
 List<ExternalFilament> items, int total, int page, int pageSize, int totalPages
});




}
/// @nodoc
class __$ExternalFilamentPageCopyWithImpl<$Res>
    implements _$ExternalFilamentPageCopyWith<$Res> {
  __$ExternalFilamentPageCopyWithImpl(this._self, this._then);

  final _ExternalFilamentPage _self;
  final $Res Function(_ExternalFilamentPage) _then;

/// Create a copy of ExternalFilamentPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? total = null,Object? page = null,Object? pageSize = null,Object? totalPages = null,}) {
  return _then(_ExternalFilamentPage(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ExternalFilament>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ExternalFilamentImportRequest {

 String? get name; String? get material; double? get density; double? get diameter; List<String> get colors;
/// Create a copy of ExternalFilamentImportRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExternalFilamentImportRequestCopyWith<ExternalFilamentImportRequest> get copyWith => _$ExternalFilamentImportRequestCopyWithImpl<ExternalFilamentImportRequest>(this as ExternalFilamentImportRequest, _$identity);

  /// Serializes this ExternalFilamentImportRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExternalFilamentImportRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExternalFilamentImportRequest&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.material, _this.material) || other.material == _this.material)&&(identical(other.density, _this.density) || other.density == _this.density)&&(identical(other.diameter, _this.diameter) || other.diameter == _this.diameter)&&const DeepCollectionEquality().equals(other.colors, _this.colors));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExternalFilamentImportRequest;
  return Object.hash(runtimeType,_this.name,_this.material,_this.density,_this.diameter,const DeepCollectionEquality().hash(_this.colors));
}

@override
String toString() {
  final _this = this as ExternalFilamentImportRequest;
  return 'ExternalFilamentImportRequest(name: ${_this.name}, material: ${_this.material}, density: ${_this.density}, diameter: ${_this.diameter}, colors: ${_this.colors})';
}


}

/// @nodoc
abstract mixin class $ExternalFilamentImportRequestCopyWith<$Res>  {
  factory $ExternalFilamentImportRequestCopyWith(ExternalFilamentImportRequest value, $Res Function(ExternalFilamentImportRequest) _then) = _$ExternalFilamentImportRequestCopyWithImpl;
@useResult
$Res call({
 String? name, String? material, double? density, double? diameter, List<String> colors
});




}
/// @nodoc
class _$ExternalFilamentImportRequestCopyWithImpl<$Res>
    implements $ExternalFilamentImportRequestCopyWith<$Res> {
  _$ExternalFilamentImportRequestCopyWithImpl(this._self, this._then);

  final ExternalFilamentImportRequest _self;
  final $Res Function(ExternalFilamentImportRequest) _then;

/// Create a copy of ExternalFilamentImportRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? material = freezed,Object? density = freezed,Object? diameter = freezed,Object? colors = null,}) {
  return _then(ExternalFilamentImportRequest(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,material: freezed == material ? _self.material : material // ignore: cast_nullable_to_non_nullable
as String?,density: freezed == density ? _self.density : density // ignore: cast_nullable_to_non_nullable
as double?,diameter: freezed == diameter ? _self.diameter : diameter // ignore: cast_nullable_to_non_nullable
as double?,colors: null == colors ? _self.colors : colors // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ExternalFilamentImportRequest].
extension ExternalFilamentImportRequestPatterns on ExternalFilamentImportRequest {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExternalFilamentImportRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExternalFilamentImportRequest() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExternalFilamentImportRequest value)  $default,){
final _that = this;
switch (_that) {
case _ExternalFilamentImportRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExternalFilamentImportRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ExternalFilamentImportRequest() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  String? material,  double? density,  double? diameter,  List<String> colors)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExternalFilamentImportRequest() when $default != null:
return $default(_that.name,_that.material,_that.density,_that.diameter,_that.colors);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  String? material,  double? density,  double? diameter,  List<String> colors)  $default,) {final _that = this;
switch (_that) {
case _ExternalFilamentImportRequest():
return $default(_that.name,_that.material,_that.density,_that.diameter,_that.colors);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  String? material,  double? density,  double? diameter,  List<String> colors)?  $default,) {final _that = this;
switch (_that) {
case _ExternalFilamentImportRequest() when $default != null:
return $default(_that.name,_that.material,_that.density,_that.diameter,_that.colors);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExternalFilamentImportRequest implements ExternalFilamentImportRequest {
  const _ExternalFilamentImportRequest({this.name, this.material, this.density, this.diameter,  List<String> colors = const <String>[]}): _colors = colors;
  factory _ExternalFilamentImportRequest.fromJson(Map<String, dynamic> json) => _$ExternalFilamentImportRequestFromJson(json);

@override final  String? name;
@override final  String? material;
@override final  double? density;
@override final  double? diameter;
 final  List<String> _colors;
@override@JsonKey() List<String> get colors {
  if (_colors is EqualUnmodifiableListView) return _colors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_colors);
}


/// Create a copy of ExternalFilamentImportRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExternalFilamentImportRequestCopyWith<_ExternalFilamentImportRequest> get copyWith => __$ExternalFilamentImportRequestCopyWithImpl<_ExternalFilamentImportRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExternalFilamentImportRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExternalFilamentImportRequest&&(identical(other.name, name) || other.name == name)&&(identical(other.material, material) || other.material == material)&&(identical(other.density, density) || other.density == density)&&(identical(other.diameter, diameter) || other.diameter == diameter)&&const DeepCollectionEquality().equals(other.colors, _colors));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,material,density,diameter,const DeepCollectionEquality().hash(_colors));
}

@override
String toString() {
    return 'ExternalFilamentImportRequest(name: $name, material: $material, density: $density, diameter: $diameter, colors: $colors)';
}


}

/// @nodoc
abstract mixin class _$ExternalFilamentImportRequestCopyWith<$Res> implements $ExternalFilamentImportRequestCopyWith<$Res> {
  factory _$ExternalFilamentImportRequestCopyWith(_ExternalFilamentImportRequest value, $Res Function(_ExternalFilamentImportRequest) _then) = __$ExternalFilamentImportRequestCopyWithImpl;
@override @useResult
$Res call({
 String? name, String? material, double? density, double? diameter, List<String> colors
});




}
/// @nodoc
class __$ExternalFilamentImportRequestCopyWithImpl<$Res>
    implements _$ExternalFilamentImportRequestCopyWith<$Res> {
  __$ExternalFilamentImportRequestCopyWithImpl(this._self, this._then);

  final _ExternalFilamentImportRequest _self;
  final $Res Function(_ExternalFilamentImportRequest) _then;

/// Create a copy of ExternalFilamentImportRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? material = freezed,Object? density = freezed,Object? diameter = freezed,Object? colors = null,}) {
  return _then(_ExternalFilamentImportRequest(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,material: freezed == material ? _self.material : material // ignore: cast_nullable_to_non_nullable
as String?,density: freezed == density ? _self.density : density // ignore: cast_nullable_to_non_nullable
as double?,diameter: freezed == diameter ? _self.diameter : diameter // ignore: cast_nullable_to_non_nullable
as double?,colors: null == colors ? _self._colors : colors // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$WidgetConfig {

 String get id; bool get visible; int get order;
/// Create a copy of WidgetConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WidgetConfigCopyWith<WidgetConfig> get copyWith => _$WidgetConfigCopyWithImpl<WidgetConfig>(this as WidgetConfig, _$identity);

  /// Serializes this WidgetConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WidgetConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WidgetConfig&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.visible, _this.visible) || other.visible == _this.visible)&&(identical(other.order, _this.order) || other.order == _this.order));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WidgetConfig;
  return Object.hash(runtimeType,_this.id,_this.visible,_this.order);
}

@override
String toString() {
  final _this = this as WidgetConfig;
  return 'WidgetConfig(id: ${_this.id}, visible: ${_this.visible}, order: ${_this.order})';
}


}

/// @nodoc
abstract mixin class $WidgetConfigCopyWith<$Res>  {
  factory $WidgetConfigCopyWith(WidgetConfig value, $Res Function(WidgetConfig) _then) = _$WidgetConfigCopyWithImpl;
@useResult
$Res call({
 String id, bool visible, int order
});




}
/// @nodoc
class _$WidgetConfigCopyWithImpl<$Res>
    implements $WidgetConfigCopyWith<$Res> {
  _$WidgetConfigCopyWithImpl(this._self, this._then);

  final WidgetConfig _self;
  final $Res Function(WidgetConfig) _then;

/// Create a copy of WidgetConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? visible = null,Object? order = null,}) {
  return _then(WidgetConfig(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,visible: null == visible ? _self.visible : visible // ignore: cast_nullable_to_non_nullable
as bool,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [WidgetConfig].
extension WidgetConfigPatterns on WidgetConfig {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WidgetConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WidgetConfig() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WidgetConfig value)  $default,){
final _that = this;
switch (_that) {
case _WidgetConfig():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WidgetConfig value)?  $default,){
final _that = this;
switch (_that) {
case _WidgetConfig() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  bool visible,  int order)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WidgetConfig() when $default != null:
return $default(_that.id,_that.visible,_that.order);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  bool visible,  int order)  $default,) {final _that = this;
switch (_that) {
case _WidgetConfig():
return $default(_that.id,_that.visible,_that.order);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  bool visible,  int order)?  $default,) {final _that = this;
switch (_that) {
case _WidgetConfig() when $default != null:
return $default(_that.id,_that.visible,_that.order);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WidgetConfig implements WidgetConfig {
  const _WidgetConfig({required this.id, this.visible = true, this.order = 0});
  factory _WidgetConfig.fromJson(Map<String, dynamic> json) => _$WidgetConfigFromJson(json);

@override final  String id;
@override@JsonKey() final  bool visible;
@override@JsonKey() final  int order;

/// Create a copy of WidgetConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WidgetConfigCopyWith<_WidgetConfig> get copyWith => __$WidgetConfigCopyWithImpl<_WidgetConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WidgetConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WidgetConfig&&(identical(other.id, id) || other.id == id)&&(identical(other.visible, visible) || other.visible == visible)&&(identical(other.order, order) || other.order == order));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,visible,order);
}

@override
String toString() {
    return 'WidgetConfig(id: $id, visible: $visible, order: $order)';
}


}

/// @nodoc
abstract mixin class _$WidgetConfigCopyWith<$Res> implements $WidgetConfigCopyWith<$Res> {
  factory _$WidgetConfigCopyWith(_WidgetConfig value, $Res Function(_WidgetConfig) _then) = __$WidgetConfigCopyWithImpl;
@override @useResult
$Res call({
 String id, bool visible, int order
});




}
/// @nodoc
class __$WidgetConfigCopyWithImpl<$Res>
    implements _$WidgetConfigCopyWith<$Res> {
  __$WidgetConfigCopyWithImpl(this._self, this._then);

  final _WidgetConfig _self;
  final $Res Function(_WidgetConfig) _then;

/// Create a copy of WidgetConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? visible = null,Object? order = null,}) {
  return _then(_WidgetConfig(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,visible: null == visible ? _self.visible : visible // ignore: cast_nullable_to_non_nullable
as bool,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$DashboardConfigOut {

 List<WidgetConfig> get widgets;
/// Create a copy of DashboardConfigOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardConfigOutCopyWith<DashboardConfigOut> get copyWith => _$DashboardConfigOutCopyWithImpl<DashboardConfigOut>(this as DashboardConfigOut, _$identity);

  /// Serializes this DashboardConfigOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DashboardConfigOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardConfigOut&&const DeepCollectionEquality().equals(other.widgets, _this.widgets));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DashboardConfigOut;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.widgets));
}

@override
String toString() {
  final _this = this as DashboardConfigOut;
  return 'DashboardConfigOut(widgets: ${_this.widgets})';
}


}

/// @nodoc
abstract mixin class $DashboardConfigOutCopyWith<$Res>  {
  factory $DashboardConfigOutCopyWith(DashboardConfigOut value, $Res Function(DashboardConfigOut) _then) = _$DashboardConfigOutCopyWithImpl;
@useResult
$Res call({
 List<WidgetConfig> widgets
});




}
/// @nodoc
class _$DashboardConfigOutCopyWithImpl<$Res>
    implements $DashboardConfigOutCopyWith<$Res> {
  _$DashboardConfigOutCopyWithImpl(this._self, this._then);

  final DashboardConfigOut _self;
  final $Res Function(DashboardConfigOut) _then;

/// Create a copy of DashboardConfigOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? widgets = null,}) {
  return _then(DashboardConfigOut(
widgets: null == widgets ? _self.widgets : widgets // ignore: cast_nullable_to_non_nullable
as List<WidgetConfig>,
  ));
}

}


/// Adds pattern-matching-related methods to [DashboardConfigOut].
extension DashboardConfigOutPatterns on DashboardConfigOut {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardConfigOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardConfigOut() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardConfigOut value)  $default,){
final _that = this;
switch (_that) {
case _DashboardConfigOut():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardConfigOut value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardConfigOut() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WidgetConfig> widgets)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardConfigOut() when $default != null:
return $default(_that.widgets);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WidgetConfig> widgets)  $default,) {final _that = this;
switch (_that) {
case _DashboardConfigOut():
return $default(_that.widgets);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WidgetConfig> widgets)?  $default,) {final _that = this;
switch (_that) {
case _DashboardConfigOut() when $default != null:
return $default(_that.widgets);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _DashboardConfigOut implements DashboardConfigOut {
  const _DashboardConfigOut({ List<WidgetConfig> widgets = const <WidgetConfig>[]}): _widgets = widgets;
  factory _DashboardConfigOut.fromJson(Map<String, dynamic> json) => _$DashboardConfigOutFromJson(json);

 final  List<WidgetConfig> _widgets;
@override@JsonKey() List<WidgetConfig> get widgets {
  if (_widgets is EqualUnmodifiableListView) return _widgets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_widgets);
}


/// Create a copy of DashboardConfigOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardConfigOutCopyWith<_DashboardConfigOut> get copyWith => __$DashboardConfigOutCopyWithImpl<_DashboardConfigOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DashboardConfigOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardConfigOut&&const DeepCollectionEquality().equals(other.widgets, _widgets));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_widgets));
}

@override
String toString() {
    return 'DashboardConfigOut(widgets: $widgets)';
}


}

/// @nodoc
abstract mixin class _$DashboardConfigOutCopyWith<$Res> implements $DashboardConfigOutCopyWith<$Res> {
  factory _$DashboardConfigOutCopyWith(_DashboardConfigOut value, $Res Function(_DashboardConfigOut) _then) = __$DashboardConfigOutCopyWithImpl;
@override @useResult
$Res call({
 List<WidgetConfig> widgets
});




}
/// @nodoc
class __$DashboardConfigOutCopyWithImpl<$Res>
    implements _$DashboardConfigOutCopyWith<$Res> {
  __$DashboardConfigOutCopyWithImpl(this._self, this._then);

  final _DashboardConfigOut _self;
  final $Res Function(_DashboardConfigOut) _then;

/// Create a copy of DashboardConfigOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? widgets = null,}) {
  return _then(_DashboardConfigOut(
widgets: null == widgets ? _self._widgets : widgets // ignore: cast_nullable_to_non_nullable
as List<WidgetConfig>,
  ));
}


}


/// @nodoc
mixin _$DashboardConfigUpdate {

 List<WidgetConfig> get widgets;
/// Create a copy of DashboardConfigUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardConfigUpdateCopyWith<DashboardConfigUpdate> get copyWith => _$DashboardConfigUpdateCopyWithImpl<DashboardConfigUpdate>(this as DashboardConfigUpdate, _$identity);

  /// Serializes this DashboardConfigUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DashboardConfigUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardConfigUpdate&&const DeepCollectionEquality().equals(other.widgets, _this.widgets));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DashboardConfigUpdate;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.widgets));
}

@override
String toString() {
  final _this = this as DashboardConfigUpdate;
  return 'DashboardConfigUpdate(widgets: ${_this.widgets})';
}


}

/// @nodoc
abstract mixin class $DashboardConfigUpdateCopyWith<$Res>  {
  factory $DashboardConfigUpdateCopyWith(DashboardConfigUpdate value, $Res Function(DashboardConfigUpdate) _then) = _$DashboardConfigUpdateCopyWithImpl;
@useResult
$Res call({
 List<WidgetConfig> widgets
});




}
/// @nodoc
class _$DashboardConfigUpdateCopyWithImpl<$Res>
    implements $DashboardConfigUpdateCopyWith<$Res> {
  _$DashboardConfigUpdateCopyWithImpl(this._self, this._then);

  final DashboardConfigUpdate _self;
  final $Res Function(DashboardConfigUpdate) _then;

/// Create a copy of DashboardConfigUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? widgets = null,}) {
  return _then(DashboardConfigUpdate(
widgets: null == widgets ? _self.widgets : widgets // ignore: cast_nullable_to_non_nullable
as List<WidgetConfig>,
  ));
}

}


/// Adds pattern-matching-related methods to [DashboardConfigUpdate].
extension DashboardConfigUpdatePatterns on DashboardConfigUpdate {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardConfigUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardConfigUpdate() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardConfigUpdate value)  $default,){
final _that = this;
switch (_that) {
case _DashboardConfigUpdate():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardConfigUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardConfigUpdate() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WidgetConfig> widgets)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardConfigUpdate() when $default != null:
return $default(_that.widgets);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WidgetConfig> widgets)  $default,) {final _that = this;
switch (_that) {
case _DashboardConfigUpdate():
return $default(_that.widgets);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WidgetConfig> widgets)?  $default,) {final _that = this;
switch (_that) {
case _DashboardConfigUpdate() when $default != null:
return $default(_that.widgets);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _DashboardConfigUpdate implements DashboardConfigUpdate {
  const _DashboardConfigUpdate({required  List<WidgetConfig> widgets}): _widgets = widgets;
  factory _DashboardConfigUpdate.fromJson(Map<String, dynamic> json) => _$DashboardConfigUpdateFromJson(json);

 final  List<WidgetConfig> _widgets;
@override List<WidgetConfig> get widgets {
  if (_widgets is EqualUnmodifiableListView) return _widgets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_widgets);
}


/// Create a copy of DashboardConfigUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardConfigUpdateCopyWith<_DashboardConfigUpdate> get copyWith => __$DashboardConfigUpdateCopyWithImpl<_DashboardConfigUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DashboardConfigUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardConfigUpdate&&const DeepCollectionEquality().equals(other.widgets, _widgets));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_widgets));
}

@override
String toString() {
    return 'DashboardConfigUpdate(widgets: $widgets)';
}


}

/// @nodoc
abstract mixin class _$DashboardConfigUpdateCopyWith<$Res> implements $DashboardConfigUpdateCopyWith<$Res> {
  factory _$DashboardConfigUpdateCopyWith(_DashboardConfigUpdate value, $Res Function(_DashboardConfigUpdate) _then) = __$DashboardConfigUpdateCopyWithImpl;
@override @useResult
$Res call({
 List<WidgetConfig> widgets
});




}
/// @nodoc
class __$DashboardConfigUpdateCopyWithImpl<$Res>
    implements _$DashboardConfigUpdateCopyWith<$Res> {
  __$DashboardConfigUpdateCopyWithImpl(this._self, this._then);

  final _DashboardConfigUpdate _self;
  final $Res Function(_DashboardConfigUpdate) _then;

/// Create a copy of DashboardConfigUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? widgets = null,}) {
  return _then(_DashboardConfigUpdate(
widgets: null == widgets ? _self._widgets : widgets // ignore: cast_nullable_to_non_nullable
as List<WidgetConfig>,
  ));
}


}


/// @nodoc
mixin _$WeightHistoryEntry {

 String get id; String get source;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get delta;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get resultingWeight; String? get printJobId;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;
/// Create a copy of WeightHistoryEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeightHistoryEntryCopyWith<WeightHistoryEntry> get copyWith => _$WeightHistoryEntryCopyWithImpl<WeightHistoryEntry>(this as WeightHistoryEntry, _$identity);

  /// Serializes this WeightHistoryEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WeightHistoryEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeightHistoryEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.delta, _this.delta) || other.delta == _this.delta)&&(identical(other.resultingWeight, _this.resultingWeight) || other.resultingWeight == _this.resultingWeight)&&(identical(other.printJobId, _this.printJobId) || other.printJobId == _this.printJobId)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WeightHistoryEntry;
  return Object.hash(runtimeType,_this.id,_this.source,_this.delta,_this.resultingWeight,_this.printJobId,_this.createdAt);
}

@override
String toString() {
  final _this = this as WeightHistoryEntry;
  return 'WeightHistoryEntry(id: ${_this.id}, source: ${_this.source}, delta: ${_this.delta}, resultingWeight: ${_this.resultingWeight}, printJobId: ${_this.printJobId}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $WeightHistoryEntryCopyWith<$Res>  {
  factory $WeightHistoryEntryCopyWith(WeightHistoryEntry value, $Res Function(WeightHistoryEntry) _then) = _$WeightHistoryEntryCopyWithImpl;
@useResult
$Res call({
 String id, String source,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double delta,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double resultingWeight, String? printJobId,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt
});




}
/// @nodoc
class _$WeightHistoryEntryCopyWithImpl<$Res>
    implements $WeightHistoryEntryCopyWith<$Res> {
  _$WeightHistoryEntryCopyWithImpl(this._self, this._then);

  final WeightHistoryEntry _self;
  final $Res Function(WeightHistoryEntry) _then;

/// Create a copy of WeightHistoryEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? source = null,Object? delta = null,Object? resultingWeight = null,Object? printJobId = freezed,Object? createdAt = freezed,}) {
  return _then(WeightHistoryEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,delta: null == delta ? _self.delta : delta // ignore: cast_nullable_to_non_nullable
as double,resultingWeight: null == resultingWeight ? _self.resultingWeight : resultingWeight // ignore: cast_nullable_to_non_nullable
as double,printJobId: freezed == printJobId ? _self.printJobId : printJobId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [WeightHistoryEntry].
extension WeightHistoryEntryPatterns on WeightHistoryEntry {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WeightHistoryEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WeightHistoryEntry() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WeightHistoryEntry value)  $default,){
final _that = this;
switch (_that) {
case _WeightHistoryEntry():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WeightHistoryEntry value)?  $default,){
final _that = this;
switch (_that) {
case _WeightHistoryEntry() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String source, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double delta, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double resultingWeight,  String? printJobId, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WeightHistoryEntry() when $default != null:
return $default(_that.id,_that.source,_that.delta,_that.resultingWeight,_that.printJobId,_that.createdAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String source, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double delta, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double resultingWeight,  String? printJobId, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _WeightHistoryEntry():
return $default(_that.id,_that.source,_that.delta,_that.resultingWeight,_that.printJobId,_that.createdAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String source, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double delta, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double resultingWeight,  String? printJobId, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _WeightHistoryEntry() when $default != null:
return $default(_that.id,_that.source,_that.delta,_that.resultingWeight,_that.printJobId,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WeightHistoryEntry implements WeightHistoryEntry {
  const _WeightHistoryEntry({required this.id, this.source = 'manual', @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.delta = 0, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.resultingWeight = 0, this.printJobId, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt});
  factory _WeightHistoryEntry.fromJson(Map<String, dynamic> json) => _$WeightHistoryEntryFromJson(json);

@override final  String id;
@override@JsonKey() final  String source;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double delta;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double resultingWeight;
@override final  String? printJobId;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;

/// Create a copy of WeightHistoryEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeightHistoryEntryCopyWith<_WeightHistoryEntry> get copyWith => __$WeightHistoryEntryCopyWithImpl<_WeightHistoryEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WeightHistoryEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeightHistoryEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.source, source) || other.source == source)&&(identical(other.delta, delta) || other.delta == delta)&&(identical(other.resultingWeight, resultingWeight) || other.resultingWeight == resultingWeight)&&(identical(other.printJobId, printJobId) || other.printJobId == printJobId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,source,delta,resultingWeight,printJobId,createdAt);
}

@override
String toString() {
    return 'WeightHistoryEntry(id: $id, source: $source, delta: $delta, resultingWeight: $resultingWeight, printJobId: $printJobId, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$WeightHistoryEntryCopyWith<$Res> implements $WeightHistoryEntryCopyWith<$Res> {
  factory _$WeightHistoryEntryCopyWith(_WeightHistoryEntry value, $Res Function(_WeightHistoryEntry) _then) = __$WeightHistoryEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, String source,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double delta,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double resultingWeight, String? printJobId,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt
});




}
/// @nodoc
class __$WeightHistoryEntryCopyWithImpl<$Res>
    implements _$WeightHistoryEntryCopyWith<$Res> {
  __$WeightHistoryEntryCopyWithImpl(this._self, this._then);

  final _WeightHistoryEntry _self;
  final $Res Function(_WeightHistoryEntry) _then;

/// Create a copy of WeightHistoryEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? source = null,Object? delta = null,Object? resultingWeight = null,Object? printJobId = freezed,Object? createdAt = freezed,}) {
  return _then(_WeightHistoryEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,delta: null == delta ? _self.delta : delta // ignore: cast_nullable_to_non_nullable
as double,resultingWeight: null == resultingWeight ? _self.resultingWeight : resultingWeight // ignore: cast_nullable_to_non_nullable
as double,printJobId: freezed == printJobId ? _self.printJobId : printJobId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$PaginatedResult<T> {

 List<T> get items; int? get total; int? get page; int? get pageSize;
/// Create a copy of PaginatedResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaginatedResultCopyWith<T, PaginatedResult<T>> get copyWith => _$PaginatedResultCopyWithImpl<T, PaginatedResult<T>>(this as PaginatedResult<T>, _$identity);

  /// Serializes this PaginatedResult to a JSON map.
  Map<String, dynamic> toJson(Object? Function(T) toJsonT);


@override
bool operator ==(Object other) {
  final _this = this as PaginatedResult<T>;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaginatedResult<T>&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.pageSize, _this.pageSize) || other.pageSize == _this.pageSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PaginatedResult<T>;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.total,_this.page,_this.pageSize);
}

@override
String toString() {
  final _this = this as PaginatedResult<T>;
  return 'PaginatedResult<$T>(items: ${_this.items}, total: ${_this.total}, page: ${_this.page}, pageSize: ${_this.pageSize})';
}


}

/// @nodoc
abstract mixin class $PaginatedResultCopyWith<T,$Res>  {
  factory $PaginatedResultCopyWith(PaginatedResult<T> value, $Res Function(PaginatedResult<T>) _then) = _$PaginatedResultCopyWithImpl;
@useResult
$Res call({
 List<T> items, int? total, int? page, int? pageSize
});




}
/// @nodoc
class _$PaginatedResultCopyWithImpl<T,$Res>
    implements $PaginatedResultCopyWith<T, $Res> {
  _$PaginatedResultCopyWithImpl(this._self, this._then);

  final PaginatedResult<T> _self;
  final $Res Function(PaginatedResult<T>) _then;

/// Create a copy of PaginatedResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? total = freezed,Object? page = freezed,Object? pageSize = freezed,}) {
  return _then(PaginatedResult(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<T>,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,page: freezed == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int?,pageSize: freezed == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [PaginatedResult].
extension PaginatedResultPatterns<T> on PaginatedResult<T> {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaginatedResult<T> value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaginatedResult() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaginatedResult<T> value)  $default,){
final _that = this;
switch (_that) {
case _PaginatedResult():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaginatedResult<T> value)?  $default,){
final _that = this;
switch (_that) {
case _PaginatedResult() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<T> items,  int? total,  int? page,  int? pageSize)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaginatedResult() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<T> items,  int? total,  int? page,  int? pageSize)  $default,) {final _that = this;
switch (_that) {
case _PaginatedResult():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<T> items,  int? total,  int? page,  int? pageSize)?  $default,) {final _that = this;
switch (_that) {
case _PaginatedResult() when $default != null:
return $default(_that.items,_that.total,_that.page,_that.pageSize);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(genericArgumentFactories: true)

class _PaginatedResult<T> implements PaginatedResult<T> {
  const _PaginatedResult({required  List<T> items, this.total, this.page, this.pageSize}): _items = items;
  factory _PaginatedResult.fromJson(Map<String, dynamic> json,T Function(Object?) fromJsonT) => _$PaginatedResultFromJson(json,fromJsonT);

 final  List<T> _items;
@override List<T> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int? total;
@override final  int? page;
@override final  int? pageSize;

/// Create a copy of PaginatedResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaginatedResultCopyWith<T, _PaginatedResult<T>> get copyWith => __$PaginatedResultCopyWithImpl<T, _PaginatedResult<T>>(this, _$identity);

@override
Map<String, dynamic> toJson(Object? Function(T) toJsonT) {
  return _$PaginatedResultToJson<T>(this, toJsonT);
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaginatedResult<T>&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),total,page,pageSize);
}

@override
String toString() {
    return 'PaginatedResult<$T>(items: $items, total: $total, page: $page, pageSize: $pageSize)';
}


}

/// @nodoc
abstract mixin class _$PaginatedResultCopyWith<T,$Res> implements $PaginatedResultCopyWith<T, $Res> {
  factory _$PaginatedResultCopyWith(_PaginatedResult<T> value, $Res Function(_PaginatedResult<T>) _then) = __$PaginatedResultCopyWithImpl;
@override @useResult
$Res call({
 List<T> items, int? total, int? page, int? pageSize
});




}
/// @nodoc
class __$PaginatedResultCopyWithImpl<T,$Res>
    implements _$PaginatedResultCopyWith<T, $Res> {
  __$PaginatedResultCopyWithImpl(this._self, this._then);

  final _PaginatedResult<T> _self;
  final $Res Function(_PaginatedResult<T>) _then;

/// Create a copy of PaginatedResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? total = freezed,Object? page = freezed,Object? pageSize = freezed,}) {
  return _then(_PaginatedResult<T>(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<T>,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,page: freezed == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int?,pageSize: freezed == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$WeightHistoryList {

 List<WeightHistoryEntry> get entries;
/// Create a copy of WeightHistoryList
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeightHistoryListCopyWith<WeightHistoryList> get copyWith => _$WeightHistoryListCopyWithImpl<WeightHistoryList>(this as WeightHistoryList, _$identity);

  /// Serializes this WeightHistoryList to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WeightHistoryList;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeightHistoryList&&const DeepCollectionEquality().equals(other.entries, _this.entries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WeightHistoryList;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.entries));
}

@override
String toString() {
  final _this = this as WeightHistoryList;
  return 'WeightHistoryList(entries: ${_this.entries})';
}


}

/// @nodoc
abstract mixin class $WeightHistoryListCopyWith<$Res>  {
  factory $WeightHistoryListCopyWith(WeightHistoryList value, $Res Function(WeightHistoryList) _then) = _$WeightHistoryListCopyWithImpl;
@useResult
$Res call({
 List<WeightHistoryEntry> entries
});




}
/// @nodoc
class _$WeightHistoryListCopyWithImpl<$Res>
    implements $WeightHistoryListCopyWith<$Res> {
  _$WeightHistoryListCopyWithImpl(this._self, this._then);

  final WeightHistoryList _self;
  final $Res Function(WeightHistoryList) _then;

/// Create a copy of WeightHistoryList
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? entries = null,}) {
  return _then(WeightHistoryList(
entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as List<WeightHistoryEntry>,
  ));
}

}


/// Adds pattern-matching-related methods to [WeightHistoryList].
extension WeightHistoryListPatterns on WeightHistoryList {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WeightHistoryList value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WeightHistoryList() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WeightHistoryList value)  $default,){
final _that = this;
switch (_that) {
case _WeightHistoryList():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WeightHistoryList value)?  $default,){
final _that = this;
switch (_that) {
case _WeightHistoryList() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WeightHistoryEntry> entries)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WeightHistoryList() when $default != null:
return $default(_that.entries);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WeightHistoryEntry> entries)  $default,) {final _that = this;
switch (_that) {
case _WeightHistoryList():
return $default(_that.entries);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WeightHistoryEntry> entries)?  $default,) {final _that = this;
switch (_that) {
case _WeightHistoryList() when $default != null:
return $default(_that.entries);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _WeightHistoryList implements WeightHistoryList {
  const _WeightHistoryList({ List<WeightHistoryEntry> entries = const <WeightHistoryEntry>[]}): _entries = entries;
  factory _WeightHistoryList.fromJson(Map<String, dynamic> json) => _$WeightHistoryListFromJson(json);

 final  List<WeightHistoryEntry> _entries;
@override@JsonKey() List<WeightHistoryEntry> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}


/// Create a copy of WeightHistoryList
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeightHistoryListCopyWith<_WeightHistoryList> get copyWith => __$WeightHistoryListCopyWithImpl<_WeightHistoryList>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WeightHistoryListToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeightHistoryList&&const DeepCollectionEquality().equals(other.entries, _entries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_entries));
}

@override
String toString() {
    return 'WeightHistoryList(entries: $entries)';
}


}

/// @nodoc
abstract mixin class _$WeightHistoryListCopyWith<$Res> implements $WeightHistoryListCopyWith<$Res> {
  factory _$WeightHistoryListCopyWith(_WeightHistoryList value, $Res Function(_WeightHistoryList) _then) = __$WeightHistoryListCopyWithImpl;
@override @useResult
$Res call({
 List<WeightHistoryEntry> entries
});




}
/// @nodoc
class __$WeightHistoryListCopyWithImpl<$Res>
    implements _$WeightHistoryListCopyWith<$Res> {
  __$WeightHistoryListCopyWithImpl(this._self, this._then);

  final _WeightHistoryList _self;
  final $Res Function(_WeightHistoryList) _then;

/// Create a copy of WeightHistoryList
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entries = null,}) {
  return _then(_WeightHistoryList(
entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<WeightHistoryEntry>,
  ));
}


}


/// @nodoc
mixin _$BulkSpoolRequest {

 String get action; List<String> get ids;
/// Create a copy of BulkSpoolRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BulkSpoolRequestCopyWith<BulkSpoolRequest> get copyWith => _$BulkSpoolRequestCopyWithImpl<BulkSpoolRequest>(this as BulkSpoolRequest, _$identity);

  /// Serializes this BulkSpoolRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BulkSpoolRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BulkSpoolRequest&&(identical(other.action, _this.action) || other.action == _this.action)&&const DeepCollectionEquality().equals(other.ids, _this.ids));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BulkSpoolRequest;
  return Object.hash(runtimeType,_this.action,const DeepCollectionEquality().hash(_this.ids));
}

@override
String toString() {
  final _this = this as BulkSpoolRequest;
  return 'BulkSpoolRequest(action: ${_this.action}, ids: ${_this.ids})';
}


}

/// @nodoc
abstract mixin class $BulkSpoolRequestCopyWith<$Res>  {
  factory $BulkSpoolRequestCopyWith(BulkSpoolRequest value, $Res Function(BulkSpoolRequest) _then) = _$BulkSpoolRequestCopyWithImpl;
@useResult
$Res call({
 String action, List<String> ids
});




}
/// @nodoc
class _$BulkSpoolRequestCopyWithImpl<$Res>
    implements $BulkSpoolRequestCopyWith<$Res> {
  _$BulkSpoolRequestCopyWithImpl(this._self, this._then);

  final BulkSpoolRequest _self;
  final $Res Function(BulkSpoolRequest) _then;

/// Create a copy of BulkSpoolRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? action = null,Object? ids = null,}) {
  return _then(BulkSpoolRequest(
action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,ids: null == ids ? _self.ids : ids // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [BulkSpoolRequest].
extension BulkSpoolRequestPatterns on BulkSpoolRequest {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BulkSpoolRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BulkSpoolRequest() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BulkSpoolRequest value)  $default,){
final _that = this;
switch (_that) {
case _BulkSpoolRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BulkSpoolRequest value)?  $default,){
final _that = this;
switch (_that) {
case _BulkSpoolRequest() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String action,  List<String> ids)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BulkSpoolRequest() when $default != null:
return $default(_that.action,_that.ids);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String action,  List<String> ids)  $default,) {final _that = this;
switch (_that) {
case _BulkSpoolRequest():
return $default(_that.action,_that.ids);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String action,  List<String> ids)?  $default,) {final _that = this;
switch (_that) {
case _BulkSpoolRequest() when $default != null:
return $default(_that.action,_that.ids);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BulkSpoolRequest implements BulkSpoolRequest {
  const _BulkSpoolRequest({required this.action,  List<String> ids = const <String>[]}): _ids = ids;
  factory _BulkSpoolRequest.fromJson(Map<String, dynamic> json) => _$BulkSpoolRequestFromJson(json);

@override final  String action;
 final  List<String> _ids;
@override@JsonKey() List<String> get ids {
  if (_ids is EqualUnmodifiableListView) return _ids;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ids);
}


/// Create a copy of BulkSpoolRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BulkSpoolRequestCopyWith<_BulkSpoolRequest> get copyWith => __$BulkSpoolRequestCopyWithImpl<_BulkSpoolRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BulkSpoolRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BulkSpoolRequest&&(identical(other.action, action) || other.action == action)&&const DeepCollectionEquality().equals(other.ids, _ids));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,action,const DeepCollectionEquality().hash(_ids));
}

@override
String toString() {
    return 'BulkSpoolRequest(action: $action, ids: $ids)';
}


}

/// @nodoc
abstract mixin class _$BulkSpoolRequestCopyWith<$Res> implements $BulkSpoolRequestCopyWith<$Res> {
  factory _$BulkSpoolRequestCopyWith(_BulkSpoolRequest value, $Res Function(_BulkSpoolRequest) _then) = __$BulkSpoolRequestCopyWithImpl;
@override @useResult
$Res call({
 String action, List<String> ids
});




}
/// @nodoc
class __$BulkSpoolRequestCopyWithImpl<$Res>
    implements _$BulkSpoolRequestCopyWith<$Res> {
  __$BulkSpoolRequestCopyWithImpl(this._self, this._then);

  final _BulkSpoolRequest _self;
  final $Res Function(_BulkSpoolRequest) _then;

/// Create a copy of BulkSpoolRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? action = null,Object? ids = null,}) {
  return _then(_BulkSpoolRequest(
action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,ids: null == ids ? _self._ids : ids // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$BulkSpoolAction {

/// One of `delete`, `archive`, `unarchive`.
 String get action;
/// Create a copy of BulkSpoolAction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BulkSpoolActionCopyWith<BulkSpoolAction> get copyWith => _$BulkSpoolActionCopyWithImpl<BulkSpoolAction>(this as BulkSpoolAction, _$identity);

  /// Serializes this BulkSpoolAction to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BulkSpoolAction;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BulkSpoolAction&&(identical(other.action, _this.action) || other.action == _this.action));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BulkSpoolAction;
  return Object.hash(runtimeType,_this.action);
}

@override
String toString() {
  final _this = this as BulkSpoolAction;
  return 'BulkSpoolAction(action: ${_this.action})';
}


}

/// @nodoc
abstract mixin class $BulkSpoolActionCopyWith<$Res>  {
  factory $BulkSpoolActionCopyWith(BulkSpoolAction value, $Res Function(BulkSpoolAction) _then) = _$BulkSpoolActionCopyWithImpl;
@useResult
$Res call({
 String action
});




}
/// @nodoc
class _$BulkSpoolActionCopyWithImpl<$Res>
    implements $BulkSpoolActionCopyWith<$Res> {
  _$BulkSpoolActionCopyWithImpl(this._self, this._then);

  final BulkSpoolAction _self;
  final $Res Function(BulkSpoolAction) _then;

/// Create a copy of BulkSpoolAction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? action = null,}) {
  return _then(BulkSpoolAction(
action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BulkSpoolAction].
extension BulkSpoolActionPatterns on BulkSpoolAction {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BulkSpoolAction value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BulkSpoolAction() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BulkSpoolAction value)  $default,){
final _that = this;
switch (_that) {
case _BulkSpoolAction():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BulkSpoolAction value)?  $default,){
final _that = this;
switch (_that) {
case _BulkSpoolAction() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String action)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BulkSpoolAction() when $default != null:
return $default(_that.action);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String action)  $default,) {final _that = this;
switch (_that) {
case _BulkSpoolAction():
return $default(_that.action);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String action)?  $default,) {final _that = this;
switch (_that) {
case _BulkSpoolAction() when $default != null:
return $default(_that.action);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BulkSpoolAction implements BulkSpoolAction {
  const _BulkSpoolAction({required this.action});
  factory _BulkSpoolAction.fromJson(Map<String, dynamic> json) => _$BulkSpoolActionFromJson(json);

/// One of `delete`, `archive`, `unarchive`.
@override final  String action;

/// Create a copy of BulkSpoolAction
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BulkSpoolActionCopyWith<_BulkSpoolAction> get copyWith => __$BulkSpoolActionCopyWithImpl<_BulkSpoolAction>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BulkSpoolActionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BulkSpoolAction&&(identical(other.action, action) || other.action == action));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,action);
}

@override
String toString() {
    return 'BulkSpoolAction(action: $action)';
}


}

/// @nodoc
abstract mixin class _$BulkSpoolActionCopyWith<$Res> implements $BulkSpoolActionCopyWith<$Res> {
  factory _$BulkSpoolActionCopyWith(_BulkSpoolAction value, $Res Function(_BulkSpoolAction) _then) = __$BulkSpoolActionCopyWithImpl;
@override @useResult
$Res call({
 String action
});




}
/// @nodoc
class __$BulkSpoolActionCopyWithImpl<$Res>
    implements _$BulkSpoolActionCopyWith<$Res> {
  __$BulkSpoolActionCopyWithImpl(this._self, this._then);

  final _BulkSpoolAction _self;
  final $Res Function(_BulkSpoolAction) _then;

/// Create a copy of BulkSpoolAction
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? action = null,}) {
  return _then(_BulkSpoolAction(
action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$BulkOperationResult {

 int get affected; int get requested;
/// Create a copy of BulkOperationResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BulkOperationResultCopyWith<BulkOperationResult> get copyWith => _$BulkOperationResultCopyWithImpl<BulkOperationResult>(this as BulkOperationResult, _$identity);

  /// Serializes this BulkOperationResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BulkOperationResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BulkOperationResult&&(identical(other.affected, _this.affected) || other.affected == _this.affected)&&(identical(other.requested, _this.requested) || other.requested == _this.requested));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BulkOperationResult;
  return Object.hash(runtimeType,_this.affected,_this.requested);
}

@override
String toString() {
  final _this = this as BulkOperationResult;
  return 'BulkOperationResult(affected: ${_this.affected}, requested: ${_this.requested})';
}


}

/// @nodoc
abstract mixin class $BulkOperationResultCopyWith<$Res>  {
  factory $BulkOperationResultCopyWith(BulkOperationResult value, $Res Function(BulkOperationResult) _then) = _$BulkOperationResultCopyWithImpl;
@useResult
$Res call({
 int affected, int requested
});




}
/// @nodoc
class _$BulkOperationResultCopyWithImpl<$Res>
    implements $BulkOperationResultCopyWith<$Res> {
  _$BulkOperationResultCopyWithImpl(this._self, this._then);

  final BulkOperationResult _self;
  final $Res Function(BulkOperationResult) _then;

/// Create a copy of BulkOperationResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? affected = null,Object? requested = null,}) {
  return _then(BulkOperationResult(
affected: null == affected ? _self.affected : affected // ignore: cast_nullable_to_non_nullable
as int,requested: null == requested ? _self.requested : requested // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BulkOperationResult].
extension BulkOperationResultPatterns on BulkOperationResult {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BulkOperationResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BulkOperationResult() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BulkOperationResult value)  $default,){
final _that = this;
switch (_that) {
case _BulkOperationResult():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BulkOperationResult value)?  $default,){
final _that = this;
switch (_that) {
case _BulkOperationResult() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int affected,  int requested)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BulkOperationResult() when $default != null:
return $default(_that.affected,_that.requested);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int affected,  int requested)  $default,) {final _that = this;
switch (_that) {
case _BulkOperationResult():
return $default(_that.affected,_that.requested);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int affected,  int requested)?  $default,) {final _that = this;
switch (_that) {
case _BulkOperationResult() when $default != null:
return $default(_that.affected,_that.requested);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BulkOperationResult implements BulkOperationResult {
  const _BulkOperationResult({this.affected = 0, this.requested = 0});
  factory _BulkOperationResult.fromJson(Map<String, dynamic> json) => _$BulkOperationResultFromJson(json);

@override@JsonKey() final  int affected;
@override@JsonKey() final  int requested;

/// Create a copy of BulkOperationResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BulkOperationResultCopyWith<_BulkOperationResult> get copyWith => __$BulkOperationResultCopyWithImpl<_BulkOperationResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BulkOperationResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BulkOperationResult&&(identical(other.affected, affected) || other.affected == affected)&&(identical(other.requested, requested) || other.requested == requested));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,affected,requested);
}

@override
String toString() {
    return 'BulkOperationResult(affected: $affected, requested: $requested)';
}


}

/// @nodoc
abstract mixin class _$BulkOperationResultCopyWith<$Res> implements $BulkOperationResultCopyWith<$Res> {
  factory _$BulkOperationResultCopyWith(_BulkOperationResult value, $Res Function(_BulkOperationResult) _then) = __$BulkOperationResultCopyWithImpl;
@override @useResult
$Res call({
 int affected, int requested
});




}
/// @nodoc
class __$BulkOperationResultCopyWithImpl<$Res>
    implements _$BulkOperationResultCopyWith<$Res> {
  __$BulkOperationResultCopyWithImpl(this._self, this._then);

  final _BulkOperationResult _self;
  final $Res Function(_BulkOperationResult) _then;

/// Create a copy of BulkOperationResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? affected = null,Object? requested = null,}) {
  return _then(_BulkOperationResult(
affected: null == affected ? _self.affected : affected // ignore: cast_nullable_to_non_nullable
as int,requested: null == requested ? _self.requested : requested // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$PrinterCreate {

 String get name; String get moonrakerUrl;@JsonKey(fromJson: printerKindFromJson, toJson: printerKindToJson) PrinterKind get kind;/// Bambu: serial (required). SDCP: optional mainboard id.
 String? get deviceSerial; String get apiKey; String? get activeSpoolId; bool get enabled;
/// Create a copy of PrinterCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrinterCreateCopyWith<PrinterCreate> get copyWith => _$PrinterCreateCopyWithImpl<PrinterCreate>(this as PrinterCreate, _$identity);

  /// Serializes this PrinterCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PrinterCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PrinterCreate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.moonrakerUrl, _this.moonrakerUrl) || other.moonrakerUrl == _this.moonrakerUrl)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.deviceSerial, _this.deviceSerial) || other.deviceSerial == _this.deviceSerial)&&(identical(other.apiKey, _this.apiKey) || other.apiKey == _this.apiKey)&&(identical(other.activeSpoolId, _this.activeSpoolId) || other.activeSpoolId == _this.activeSpoolId)&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PrinterCreate;
  return Object.hash(runtimeType,_this.name,_this.moonrakerUrl,_this.kind,_this.deviceSerial,_this.apiKey,_this.activeSpoolId,_this.enabled);
}

@override
String toString() {
  final _this = this as PrinterCreate;
  return 'PrinterCreate(name: ${_this.name}, moonrakerUrl: ${_this.moonrakerUrl}, kind: ${_this.kind}, deviceSerial: ${_this.deviceSerial}, apiKey: ${_this.apiKey}, activeSpoolId: ${_this.activeSpoolId}, enabled: ${_this.enabled})';
}


}

/// @nodoc
abstract mixin class $PrinterCreateCopyWith<$Res>  {
  factory $PrinterCreateCopyWith(PrinterCreate value, $Res Function(PrinterCreate) _then) = _$PrinterCreateCopyWithImpl;
@useResult
$Res call({
 String name, String moonrakerUrl,@JsonKey(fromJson: printerKindFromJson, toJson: printerKindToJson) PrinterKind kind, String? deviceSerial, String apiKey, String? activeSpoolId, bool enabled
});




}
/// @nodoc
class _$PrinterCreateCopyWithImpl<$Res>
    implements $PrinterCreateCopyWith<$Res> {
  _$PrinterCreateCopyWithImpl(this._self, this._then);

  final PrinterCreate _self;
  final $Res Function(PrinterCreate) _then;

/// Create a copy of PrinterCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? moonrakerUrl = null,Object? kind = null,Object? deviceSerial = freezed,Object? apiKey = null,Object? activeSpoolId = freezed,Object? enabled = null,}) {
  return _then(PrinterCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,moonrakerUrl: null == moonrakerUrl ? _self.moonrakerUrl : moonrakerUrl // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as PrinterKind,deviceSerial: freezed == deviceSerial ? _self.deviceSerial : deviceSerial // ignore: cast_nullable_to_non_nullable
as String?,apiKey: null == apiKey ? _self.apiKey : apiKey // ignore: cast_nullable_to_non_nullable
as String,activeSpoolId: freezed == activeSpoolId ? _self.activeSpoolId : activeSpoolId // ignore: cast_nullable_to_non_nullable
as String?,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PrinterCreate].
extension PrinterCreatePatterns on PrinterCreate {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PrinterCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PrinterCreate() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PrinterCreate value)  $default,){
final _that = this;
switch (_that) {
case _PrinterCreate():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PrinterCreate value)?  $default,){
final _that = this;
switch (_that) {
case _PrinterCreate() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String moonrakerUrl, @JsonKey(fromJson: printerKindFromJson, toJson: printerKindToJson)  PrinterKind kind,  String? deviceSerial,  String apiKey,  String? activeSpoolId,  bool enabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PrinterCreate() when $default != null:
return $default(_that.name,_that.moonrakerUrl,_that.kind,_that.deviceSerial,_that.apiKey,_that.activeSpoolId,_that.enabled);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String moonrakerUrl, @JsonKey(fromJson: printerKindFromJson, toJson: printerKindToJson)  PrinterKind kind,  String? deviceSerial,  String apiKey,  String? activeSpoolId,  bool enabled)  $default,) {final _that = this;
switch (_that) {
case _PrinterCreate():
return $default(_that.name,_that.moonrakerUrl,_that.kind,_that.deviceSerial,_that.apiKey,_that.activeSpoolId,_that.enabled);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String moonrakerUrl, @JsonKey(fromJson: printerKindFromJson, toJson: printerKindToJson)  PrinterKind kind,  String? deviceSerial,  String apiKey,  String? activeSpoolId,  bool enabled)?  $default,) {final _that = this;
switch (_that) {
case _PrinterCreate() when $default != null:
return $default(_that.name,_that.moonrakerUrl,_that.kind,_that.deviceSerial,_that.apiKey,_that.activeSpoolId,_that.enabled);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PrinterCreate implements PrinterCreate {
  const _PrinterCreate({required this.name, required this.moonrakerUrl, @JsonKey(fromJson: printerKindFromJson, toJson: printerKindToJson) this.kind = PrinterKind.moonraker, this.deviceSerial, this.apiKey = '', this.activeSpoolId, this.enabled = true});
  factory _PrinterCreate.fromJson(Map<String, dynamic> json) => _$PrinterCreateFromJson(json);

@override final  String name;
@override final  String moonrakerUrl;
@override@JsonKey(fromJson: printerKindFromJson, toJson: printerKindToJson) final  PrinterKind kind;
/// Bambu: serial (required). SDCP: optional mainboard id.
@override final  String? deviceSerial;
@override@JsonKey() final  String apiKey;
@override final  String? activeSpoolId;
@override@JsonKey() final  bool enabled;

/// Create a copy of PrinterCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrinterCreateCopyWith<_PrinterCreate> get copyWith => __$PrinterCreateCopyWithImpl<_PrinterCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PrinterCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PrinterCreate&&(identical(other.name, name) || other.name == name)&&(identical(other.moonrakerUrl, moonrakerUrl) || other.moonrakerUrl == moonrakerUrl)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.deviceSerial, deviceSerial) || other.deviceSerial == deviceSerial)&&(identical(other.apiKey, apiKey) || other.apiKey == apiKey)&&(identical(other.activeSpoolId, activeSpoolId) || other.activeSpoolId == activeSpoolId)&&(identical(other.enabled, enabled) || other.enabled == enabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,moonrakerUrl,kind,deviceSerial,apiKey,activeSpoolId,enabled);
}

@override
String toString() {
    return 'PrinterCreate(name: $name, moonrakerUrl: $moonrakerUrl, kind: $kind, deviceSerial: $deviceSerial, apiKey: $apiKey, activeSpoolId: $activeSpoolId, enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class _$PrinterCreateCopyWith<$Res> implements $PrinterCreateCopyWith<$Res> {
  factory _$PrinterCreateCopyWith(_PrinterCreate value, $Res Function(_PrinterCreate) _then) = __$PrinterCreateCopyWithImpl;
@override @useResult
$Res call({
 String name, String moonrakerUrl,@JsonKey(fromJson: printerKindFromJson, toJson: printerKindToJson) PrinterKind kind, String? deviceSerial, String apiKey, String? activeSpoolId, bool enabled
});




}
/// @nodoc
class __$PrinterCreateCopyWithImpl<$Res>
    implements _$PrinterCreateCopyWith<$Res> {
  __$PrinterCreateCopyWithImpl(this._self, this._then);

  final _PrinterCreate _self;
  final $Res Function(_PrinterCreate) _then;

/// Create a copy of PrinterCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? moonrakerUrl = null,Object? kind = null,Object? deviceSerial = freezed,Object? apiKey = null,Object? activeSpoolId = freezed,Object? enabled = null,}) {
  return _then(_PrinterCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,moonrakerUrl: null == moonrakerUrl ? _self.moonrakerUrl : moonrakerUrl // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as PrinterKind,deviceSerial: freezed == deviceSerial ? _self.deviceSerial : deviceSerial // ignore: cast_nullable_to_non_nullable
as String?,apiKey: null == apiKey ? _self.apiKey : apiKey // ignore: cast_nullable_to_non_nullable
as String,activeSpoolId: freezed == activeSpoolId ? _self.activeSpoolId : activeSpoolId // ignore: cast_nullable_to_non_nullable
as String?,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$PrinterUpdate {

 String get name; String get moonrakerUrl;/// null = unchanged.
 PrinterKind? get kind;/// null = unchanged, `''` = clear (send when leaving bambu/sdcp).
 String? get deviceSerial;/// Three-state apiKey discriminator (divergence #5):
/// - empty + [clearApiKey] = false → omit from request (keep existing)
/// - empty + [clearApiKey] = true → emit `apiKey: ""` (clear)
/// - non-empty → emit value (set new)
/// The repository wraps this in `printerUpdateToJson` below so callers
/// never have to interact with `clearApiKey` themselves.
 String get apiKey; String? get activeSpoolId; bool get clearApiKey;/// Explicit unassign flag (divergence #6). When true, the serialization
/// helper emits `activeSpoolId: null` + `clearActiveSpool: true`.
 bool get clearActiveSpool; bool? get enabled;
/// Create a copy of PrinterUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrinterUpdateCopyWith<PrinterUpdate> get copyWith => _$PrinterUpdateCopyWithImpl<PrinterUpdate>(this as PrinterUpdate, _$identity);

  /// Serializes this PrinterUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PrinterUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PrinterUpdate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.moonrakerUrl, _this.moonrakerUrl) || other.moonrakerUrl == _this.moonrakerUrl)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.deviceSerial, _this.deviceSerial) || other.deviceSerial == _this.deviceSerial)&&(identical(other.apiKey, _this.apiKey) || other.apiKey == _this.apiKey)&&(identical(other.activeSpoolId, _this.activeSpoolId) || other.activeSpoolId == _this.activeSpoolId)&&(identical(other.clearApiKey, _this.clearApiKey) || other.clearApiKey == _this.clearApiKey)&&(identical(other.clearActiveSpool, _this.clearActiveSpool) || other.clearActiveSpool == _this.clearActiveSpool)&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PrinterUpdate;
  return Object.hash(runtimeType,_this.name,_this.moonrakerUrl,_this.kind,_this.deviceSerial,_this.apiKey,_this.activeSpoolId,_this.clearApiKey,_this.clearActiveSpool,_this.enabled);
}

@override
String toString() {
  final _this = this as PrinterUpdate;
  return 'PrinterUpdate(name: ${_this.name}, moonrakerUrl: ${_this.moonrakerUrl}, kind: ${_this.kind}, deviceSerial: ${_this.deviceSerial}, apiKey: ${_this.apiKey}, activeSpoolId: ${_this.activeSpoolId}, clearApiKey: ${_this.clearApiKey}, clearActiveSpool: ${_this.clearActiveSpool}, enabled: ${_this.enabled})';
}


}

/// @nodoc
abstract mixin class $PrinterUpdateCopyWith<$Res>  {
  factory $PrinterUpdateCopyWith(PrinterUpdate value, $Res Function(PrinterUpdate) _then) = _$PrinterUpdateCopyWithImpl;
@useResult
$Res call({
 String name, String moonrakerUrl, PrinterKind? kind, String? deviceSerial, String apiKey, String? activeSpoolId, bool clearApiKey, bool clearActiveSpool, bool? enabled
});




}
/// @nodoc
class _$PrinterUpdateCopyWithImpl<$Res>
    implements $PrinterUpdateCopyWith<$Res> {
  _$PrinterUpdateCopyWithImpl(this._self, this._then);

  final PrinterUpdate _self;
  final $Res Function(PrinterUpdate) _then;

/// Create a copy of PrinterUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? moonrakerUrl = null,Object? kind = freezed,Object? deviceSerial = freezed,Object? apiKey = null,Object? activeSpoolId = freezed,Object? clearApiKey = null,Object? clearActiveSpool = null,Object? enabled = freezed,}) {
  return _then(PrinterUpdate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,moonrakerUrl: null == moonrakerUrl ? _self.moonrakerUrl : moonrakerUrl // ignore: cast_nullable_to_non_nullable
as String,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as PrinterKind?,deviceSerial: freezed == deviceSerial ? _self.deviceSerial : deviceSerial // ignore: cast_nullable_to_non_nullable
as String?,apiKey: null == apiKey ? _self.apiKey : apiKey // ignore: cast_nullable_to_non_nullable
as String,activeSpoolId: freezed == activeSpoolId ? _self.activeSpoolId : activeSpoolId // ignore: cast_nullable_to_non_nullable
as String?,clearApiKey: null == clearApiKey ? _self.clearApiKey : clearApiKey // ignore: cast_nullable_to_non_nullable
as bool,clearActiveSpool: null == clearActiveSpool ? _self.clearActiveSpool : clearActiveSpool // ignore: cast_nullable_to_non_nullable
as bool,enabled: freezed == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [PrinterUpdate].
extension PrinterUpdatePatterns on PrinterUpdate {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PrinterUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PrinterUpdate() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PrinterUpdate value)  $default,){
final _that = this;
switch (_that) {
case _PrinterUpdate():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PrinterUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _PrinterUpdate() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String moonrakerUrl,  PrinterKind? kind,  String? deviceSerial,  String apiKey,  String? activeSpoolId,  bool clearApiKey,  bool clearActiveSpool,  bool? enabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PrinterUpdate() when $default != null:
return $default(_that.name,_that.moonrakerUrl,_that.kind,_that.deviceSerial,_that.apiKey,_that.activeSpoolId,_that.clearApiKey,_that.clearActiveSpool,_that.enabled);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String moonrakerUrl,  PrinterKind? kind,  String? deviceSerial,  String apiKey,  String? activeSpoolId,  bool clearApiKey,  bool clearActiveSpool,  bool? enabled)  $default,) {final _that = this;
switch (_that) {
case _PrinterUpdate():
return $default(_that.name,_that.moonrakerUrl,_that.kind,_that.deviceSerial,_that.apiKey,_that.activeSpoolId,_that.clearApiKey,_that.clearActiveSpool,_that.enabled);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String moonrakerUrl,  PrinterKind? kind,  String? deviceSerial,  String apiKey,  String? activeSpoolId,  bool clearApiKey,  bool clearActiveSpool,  bool? enabled)?  $default,) {final _that = this;
switch (_that) {
case _PrinterUpdate() when $default != null:
return $default(_that.name,_that.moonrakerUrl,_that.kind,_that.deviceSerial,_that.apiKey,_that.activeSpoolId,_that.clearApiKey,_that.clearActiveSpool,_that.enabled);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PrinterUpdate implements PrinterUpdate {
  const _PrinterUpdate({this.name = '', this.moonrakerUrl = '', this.kind, this.deviceSerial, this.apiKey = '', this.activeSpoolId, this.clearApiKey = false, this.clearActiveSpool = false, this.enabled});
  factory _PrinterUpdate.fromJson(Map<String, dynamic> json) => _$PrinterUpdateFromJson(json);

@override@JsonKey() final  String name;
@override@JsonKey() final  String moonrakerUrl;
/// null = unchanged.
@override final  PrinterKind? kind;
/// null = unchanged, `''` = clear (send when leaving bambu/sdcp).
@override final  String? deviceSerial;
/// Three-state apiKey discriminator (divergence #5):
/// - empty + [clearApiKey] = false → omit from request (keep existing)
/// - empty + [clearApiKey] = true → emit `apiKey: ""` (clear)
/// - non-empty → emit value (set new)
/// The repository wraps this in `printerUpdateToJson` below so callers
/// never have to interact with `clearApiKey` themselves.
@override@JsonKey() final  String apiKey;
@override final  String? activeSpoolId;
@override@JsonKey() final  bool clearApiKey;
/// Explicit unassign flag (divergence #6). When true, the serialization
/// helper emits `activeSpoolId: null` + `clearActiveSpool: true`.
@override@JsonKey() final  bool clearActiveSpool;
@override final  bool? enabled;

/// Create a copy of PrinterUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrinterUpdateCopyWith<_PrinterUpdate> get copyWith => __$PrinterUpdateCopyWithImpl<_PrinterUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PrinterUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PrinterUpdate&&(identical(other.name, name) || other.name == name)&&(identical(other.moonrakerUrl, moonrakerUrl) || other.moonrakerUrl == moonrakerUrl)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.deviceSerial, deviceSerial) || other.deviceSerial == deviceSerial)&&(identical(other.apiKey, apiKey) || other.apiKey == apiKey)&&(identical(other.activeSpoolId, activeSpoolId) || other.activeSpoolId == activeSpoolId)&&(identical(other.clearApiKey, clearApiKey) || other.clearApiKey == clearApiKey)&&(identical(other.clearActiveSpool, clearActiveSpool) || other.clearActiveSpool == clearActiveSpool)&&(identical(other.enabled, enabled) || other.enabled == enabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,moonrakerUrl,kind,deviceSerial,apiKey,activeSpoolId,clearApiKey,clearActiveSpool,enabled);
}

@override
String toString() {
    return 'PrinterUpdate(name: $name, moonrakerUrl: $moonrakerUrl, kind: $kind, deviceSerial: $deviceSerial, apiKey: $apiKey, activeSpoolId: $activeSpoolId, clearApiKey: $clearApiKey, clearActiveSpool: $clearActiveSpool, enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class _$PrinterUpdateCopyWith<$Res> implements $PrinterUpdateCopyWith<$Res> {
  factory _$PrinterUpdateCopyWith(_PrinterUpdate value, $Res Function(_PrinterUpdate) _then) = __$PrinterUpdateCopyWithImpl;
@override @useResult
$Res call({
 String name, String moonrakerUrl, PrinterKind? kind, String? deviceSerial, String apiKey, String? activeSpoolId, bool clearApiKey, bool clearActiveSpool, bool? enabled
});




}
/// @nodoc
class __$PrinterUpdateCopyWithImpl<$Res>
    implements _$PrinterUpdateCopyWith<$Res> {
  __$PrinterUpdateCopyWithImpl(this._self, this._then);

  final _PrinterUpdate _self;
  final $Res Function(_PrinterUpdate) _then;

/// Create a copy of PrinterUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? moonrakerUrl = null,Object? kind = freezed,Object? deviceSerial = freezed,Object? apiKey = null,Object? activeSpoolId = freezed,Object? clearApiKey = null,Object? clearActiveSpool = null,Object? enabled = freezed,}) {
  return _then(_PrinterUpdate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,moonrakerUrl: null == moonrakerUrl ? _self.moonrakerUrl : moonrakerUrl // ignore: cast_nullable_to_non_nullable
as String,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as PrinterKind?,deviceSerial: freezed == deviceSerial ? _self.deviceSerial : deviceSerial // ignore: cast_nullable_to_non_nullable
as String?,apiKey: null == apiKey ? _self.apiKey : apiKey // ignore: cast_nullable_to_non_nullable
as String,activeSpoolId: freezed == activeSpoolId ? _self.activeSpoolId : activeSpoolId // ignore: cast_nullable_to_non_nullable
as String?,clearApiKey: null == clearApiKey ? _self.clearApiKey : clearApiKey // ignore: cast_nullable_to_non_nullable
as bool,clearActiveSpool: null == clearActiveSpool ? _self.clearActiveSpool : clearActiveSpool // ignore: cast_nullable_to_non_nullable
as bool,enabled: freezed == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$PrinterOut {

 String get id; String get name;/// The printer's address, whatever its [kind] (legacy field name).
 String get moonrakerUrl;@JsonKey(fromJson: printerKindFromJson, toJson: printerKindToJson) PrinterKind get kind; String? get deviceSerial;/// True iff an API key is stored. The key itself is NEVER returned by
/// the server (divergence #5 — Sensitive flag). Editing the printer uses
/// the three-state picker driven by [PrinterUpdate.clearApiKey].
 bool get hasApiKey; bool get enabled;/// One of: disconnected, connecting, ready, printing, paused, error.
/// `status` and `lastError` are overlaid from the live PrinterManager on
/// every GET (divergence #8) so they may briefly read `disconnected`
/// after a host restart until the WebSocket reconnects.
 String get status; String get lastError; String? get activeSpoolId; String get activeSpoolName;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt;
/// Create a copy of PrinterOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrinterOutCopyWith<PrinterOut> get copyWith => _$PrinterOutCopyWithImpl<PrinterOut>(this as PrinterOut, _$identity);

  /// Serializes this PrinterOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PrinterOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PrinterOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.moonrakerUrl, _this.moonrakerUrl) || other.moonrakerUrl == _this.moonrakerUrl)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.deviceSerial, _this.deviceSerial) || other.deviceSerial == _this.deviceSerial)&&(identical(other.hasApiKey, _this.hasApiKey) || other.hasApiKey == _this.hasApiKey)&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.lastError, _this.lastError) || other.lastError == _this.lastError)&&(identical(other.activeSpoolId, _this.activeSpoolId) || other.activeSpoolId == _this.activeSpoolId)&&(identical(other.activeSpoolName, _this.activeSpoolName) || other.activeSpoolName == _this.activeSpoolName)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PrinterOut;
  return Object.hash(runtimeType,_this.id,_this.name,_this.moonrakerUrl,_this.kind,_this.deviceSerial,_this.hasApiKey,_this.enabled,_this.status,_this.lastError,_this.activeSpoolId,_this.activeSpoolName,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as PrinterOut;
  return 'PrinterOut(id: ${_this.id}, name: ${_this.name}, moonrakerUrl: ${_this.moonrakerUrl}, kind: ${_this.kind}, deviceSerial: ${_this.deviceSerial}, hasApiKey: ${_this.hasApiKey}, enabled: ${_this.enabled}, status: ${_this.status}, lastError: ${_this.lastError}, activeSpoolId: ${_this.activeSpoolId}, activeSpoolName: ${_this.activeSpoolName}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $PrinterOutCopyWith<$Res>  {
  factory $PrinterOutCopyWith(PrinterOut value, $Res Function(PrinterOut) _then) = _$PrinterOutCopyWithImpl;
@useResult
$Res call({
 String id, String name, String moonrakerUrl,@JsonKey(fromJson: printerKindFromJson, toJson: printerKindToJson) PrinterKind kind, String? deviceSerial, bool hasApiKey, bool enabled, String status, String lastError, String? activeSpoolId, String activeSpoolName,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class _$PrinterOutCopyWithImpl<$Res>
    implements $PrinterOutCopyWith<$Res> {
  _$PrinterOutCopyWithImpl(this._self, this._then);

  final PrinterOut _self;
  final $Res Function(PrinterOut) _then;

/// Create a copy of PrinterOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? moonrakerUrl = null,Object? kind = null,Object? deviceSerial = freezed,Object? hasApiKey = null,Object? enabled = null,Object? status = null,Object? lastError = null,Object? activeSpoolId = freezed,Object? activeSpoolName = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(PrinterOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,moonrakerUrl: null == moonrakerUrl ? _self.moonrakerUrl : moonrakerUrl // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as PrinterKind,deviceSerial: freezed == deviceSerial ? _self.deviceSerial : deviceSerial // ignore: cast_nullable_to_non_nullable
as String?,hasApiKey: null == hasApiKey ? _self.hasApiKey : hasApiKey // ignore: cast_nullable_to_non_nullable
as bool,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,lastError: null == lastError ? _self.lastError : lastError // ignore: cast_nullable_to_non_nullable
as String,activeSpoolId: freezed == activeSpoolId ? _self.activeSpoolId : activeSpoolId // ignore: cast_nullable_to_non_nullable
as String?,activeSpoolName: null == activeSpoolName ? _self.activeSpoolName : activeSpoolName // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [PrinterOut].
extension PrinterOutPatterns on PrinterOut {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PrinterOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PrinterOut() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PrinterOut value)  $default,){
final _that = this;
switch (_that) {
case _PrinterOut():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PrinterOut value)?  $default,){
final _that = this;
switch (_that) {
case _PrinterOut() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String moonrakerUrl, @JsonKey(fromJson: printerKindFromJson, toJson: printerKindToJson)  PrinterKind kind,  String? deviceSerial,  bool hasApiKey,  bool enabled,  String status,  String lastError,  String? activeSpoolId,  String activeSpoolName, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PrinterOut() when $default != null:
return $default(_that.id,_that.name,_that.moonrakerUrl,_that.kind,_that.deviceSerial,_that.hasApiKey,_that.enabled,_that.status,_that.lastError,_that.activeSpoolId,_that.activeSpoolName,_that.createdAt,_that.updatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String moonrakerUrl, @JsonKey(fromJson: printerKindFromJson, toJson: printerKindToJson)  PrinterKind kind,  String? deviceSerial,  bool hasApiKey,  bool enabled,  String status,  String lastError,  String? activeSpoolId,  String activeSpoolName, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _PrinterOut():
return $default(_that.id,_that.name,_that.moonrakerUrl,_that.kind,_that.deviceSerial,_that.hasApiKey,_that.enabled,_that.status,_that.lastError,_that.activeSpoolId,_that.activeSpoolName,_that.createdAt,_that.updatedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String moonrakerUrl, @JsonKey(fromJson: printerKindFromJson, toJson: printerKindToJson)  PrinterKind kind,  String? deviceSerial,  bool hasApiKey,  bool enabled,  String status,  String lastError,  String? activeSpoolId,  String activeSpoolName, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _PrinterOut() when $default != null:
return $default(_that.id,_that.name,_that.moonrakerUrl,_that.kind,_that.deviceSerial,_that.hasApiKey,_that.enabled,_that.status,_that.lastError,_that.activeSpoolId,_that.activeSpoolName,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PrinterOut implements PrinterOut {
  const _PrinterOut({required this.id, this.name = '', this.moonrakerUrl = '', @JsonKey(fromJson: printerKindFromJson, toJson: printerKindToJson) this.kind = PrinterKind.moonraker, this.deviceSerial, this.hasApiKey = false, this.enabled = true, this.status = 'disconnected', this.lastError = '', this.activeSpoolId, this.activeSpoolName = '', @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt});
  factory _PrinterOut.fromJson(Map<String, dynamic> json) => _$PrinterOutFromJson(json);

@override final  String id;
@override@JsonKey() final  String name;
/// The printer's address, whatever its [kind] (legacy field name).
@override@JsonKey() final  String moonrakerUrl;
@override@JsonKey(fromJson: printerKindFromJson, toJson: printerKindToJson) final  PrinterKind kind;
@override final  String? deviceSerial;
/// True iff an API key is stored. The key itself is NEVER returned by
/// the server (divergence #5 — Sensitive flag). Editing the printer uses
/// the three-state picker driven by [PrinterUpdate.clearApiKey].
@override@JsonKey() final  bool hasApiKey;
@override@JsonKey() final  bool enabled;
/// One of: disconnected, connecting, ready, printing, paused, error.
/// `status` and `lastError` are overlaid from the live PrinterManager on
/// every GET (divergence #8) so they may briefly read `disconnected`
/// after a host restart until the WebSocket reconnects.
@override@JsonKey() final  String status;
@override@JsonKey() final  String lastError;
@override final  String? activeSpoolId;
@override@JsonKey() final  String activeSpoolName;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;

/// Create a copy of PrinterOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrinterOutCopyWith<_PrinterOut> get copyWith => __$PrinterOutCopyWithImpl<_PrinterOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PrinterOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PrinterOut&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.moonrakerUrl, moonrakerUrl) || other.moonrakerUrl == moonrakerUrl)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.deviceSerial, deviceSerial) || other.deviceSerial == deviceSerial)&&(identical(other.hasApiKey, hasApiKey) || other.hasApiKey == hasApiKey)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.status, status) || other.status == status)&&(identical(other.lastError, lastError) || other.lastError == lastError)&&(identical(other.activeSpoolId, activeSpoolId) || other.activeSpoolId == activeSpoolId)&&(identical(other.activeSpoolName, activeSpoolName) || other.activeSpoolName == activeSpoolName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,moonrakerUrl,kind,deviceSerial,hasApiKey,enabled,status,lastError,activeSpoolId,activeSpoolName,createdAt,updatedAt);
}

@override
String toString() {
    return 'PrinterOut(id: $id, name: $name, moonrakerUrl: $moonrakerUrl, kind: $kind, deviceSerial: $deviceSerial, hasApiKey: $hasApiKey, enabled: $enabled, status: $status, lastError: $lastError, activeSpoolId: $activeSpoolId, activeSpoolName: $activeSpoolName, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$PrinterOutCopyWith<$Res> implements $PrinterOutCopyWith<$Res> {
  factory _$PrinterOutCopyWith(_PrinterOut value, $Res Function(_PrinterOut) _then) = __$PrinterOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String moonrakerUrl,@JsonKey(fromJson: printerKindFromJson, toJson: printerKindToJson) PrinterKind kind, String? deviceSerial, bool hasApiKey, bool enabled, String status, String lastError, String? activeSpoolId, String activeSpoolName,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class __$PrinterOutCopyWithImpl<$Res>
    implements _$PrinterOutCopyWith<$Res> {
  __$PrinterOutCopyWithImpl(this._self, this._then);

  final _PrinterOut _self;
  final $Res Function(_PrinterOut) _then;

/// Create a copy of PrinterOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? moonrakerUrl = null,Object? kind = null,Object? deviceSerial = freezed,Object? hasApiKey = null,Object? enabled = null,Object? status = null,Object? lastError = null,Object? activeSpoolId = freezed,Object? activeSpoolName = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_PrinterOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,moonrakerUrl: null == moonrakerUrl ? _self.moonrakerUrl : moonrakerUrl // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as PrinterKind,deviceSerial: freezed == deviceSerial ? _self.deviceSerial : deviceSerial // ignore: cast_nullable_to_non_nullable
as String?,hasApiKey: null == hasApiKey ? _self.hasApiKey : hasApiKey // ignore: cast_nullable_to_non_nullable
as bool,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,lastError: null == lastError ? _self.lastError : lastError // ignore: cast_nullable_to_non_nullable
as String,activeSpoolId: freezed == activeSpoolId ? _self.activeSpoolId : activeSpoolId // ignore: cast_nullable_to_non_nullable
as String?,activeSpoolName: null == activeSpoolName ? _self.activeSpoolName : activeSpoolName // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$PrinterTestResult {

 bool get success; String get message; String get version;
/// Create a copy of PrinterTestResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrinterTestResultCopyWith<PrinterTestResult> get copyWith => _$PrinterTestResultCopyWithImpl<PrinterTestResult>(this as PrinterTestResult, _$identity);

  /// Serializes this PrinterTestResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PrinterTestResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PrinterTestResult&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.version, _this.version) || other.version == _this.version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PrinterTestResult;
  return Object.hash(runtimeType,_this.success,_this.message,_this.version);
}

@override
String toString() {
  final _this = this as PrinterTestResult;
  return 'PrinterTestResult(success: ${_this.success}, message: ${_this.message}, version: ${_this.version})';
}


}

/// @nodoc
abstract mixin class $PrinterTestResultCopyWith<$Res>  {
  factory $PrinterTestResultCopyWith(PrinterTestResult value, $Res Function(PrinterTestResult) _then) = _$PrinterTestResultCopyWithImpl;
@useResult
$Res call({
 bool success, String message, String version
});




}
/// @nodoc
class _$PrinterTestResultCopyWithImpl<$Res>
    implements $PrinterTestResultCopyWith<$Res> {
  _$PrinterTestResultCopyWithImpl(this._self, this._then);

  final PrinterTestResult _self;
  final $Res Function(PrinterTestResult) _then;

/// Create a copy of PrinterTestResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = null,Object? message = null,Object? version = null,}) {
  return _then(PrinterTestResult(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PrinterTestResult].
extension PrinterTestResultPatterns on PrinterTestResult {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PrinterTestResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PrinterTestResult() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PrinterTestResult value)  $default,){
final _that = this;
switch (_that) {
case _PrinterTestResult():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PrinterTestResult value)?  $default,){
final _that = this;
switch (_that) {
case _PrinterTestResult() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool success,  String message,  String version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PrinterTestResult() when $default != null:
return $default(_that.success,_that.message,_that.version);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool success,  String message,  String version)  $default,) {final _that = this;
switch (_that) {
case _PrinterTestResult():
return $default(_that.success,_that.message,_that.version);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool success,  String message,  String version)?  $default,) {final _that = this;
switch (_that) {
case _PrinterTestResult() when $default != null:
return $default(_that.success,_that.message,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PrinterTestResult implements PrinterTestResult {
  const _PrinterTestResult({this.success = false, this.message = '', this.version = ''});
  factory _PrinterTestResult.fromJson(Map<String, dynamic> json) => _$PrinterTestResultFromJson(json);

@override@JsonKey() final  bool success;
@override@JsonKey() final  String message;
@override@JsonKey() final  String version;

/// Create a copy of PrinterTestResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrinterTestResultCopyWith<_PrinterTestResult> get copyWith => __$PrinterTestResultCopyWithImpl<_PrinterTestResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PrinterTestResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PrinterTestResult&&(identical(other.success, success) || other.success == success)&&(identical(other.message, message) || other.message == message)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,message,version);
}

@override
String toString() {
    return 'PrinterTestResult(success: $success, message: $message, version: $version)';
}


}

/// @nodoc
abstract mixin class _$PrinterTestResultCopyWith<$Res> implements $PrinterTestResultCopyWith<$Res> {
  factory _$PrinterTestResultCopyWith(_PrinterTestResult value, $Res Function(_PrinterTestResult) _then) = __$PrinterTestResultCopyWithImpl;
@override @useResult
$Res call({
 bool success, String message, String version
});




}
/// @nodoc
class __$PrinterTestResultCopyWithImpl<$Res>
    implements _$PrinterTestResultCopyWith<$Res> {
  __$PrinterTestResultCopyWithImpl(this._self, this._then);

  final _PrinterTestResult _self;
  final $Res Function(_PrinterTestResult) _then;

/// Create a copy of PrinterTestResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = null,Object? message = null,Object? version = null,}) {
  return _then(_PrinterTestResult(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PendingUsage {

 String get id; String get printerId; String get printerName; String get externalId; String get name; String get status;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get weightG;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get lengthMm;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get volumeMl; int get durationMins;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get printedAt; String get materialHint;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;
/// Create a copy of PendingUsage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PendingUsageCopyWith<PendingUsage> get copyWith => _$PendingUsageCopyWithImpl<PendingUsage>(this as PendingUsage, _$identity);

  /// Serializes this PendingUsage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PendingUsage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PendingUsage&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.printerId, _this.printerId) || other.printerId == _this.printerId)&&(identical(other.printerName, _this.printerName) || other.printerName == _this.printerName)&&(identical(other.externalId, _this.externalId) || other.externalId == _this.externalId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.weightG, _this.weightG) || other.weightG == _this.weightG)&&(identical(other.lengthMm, _this.lengthMm) || other.lengthMm == _this.lengthMm)&&(identical(other.volumeMl, _this.volumeMl) || other.volumeMl == _this.volumeMl)&&(identical(other.durationMins, _this.durationMins) || other.durationMins == _this.durationMins)&&(identical(other.printedAt, _this.printedAt) || other.printedAt == _this.printedAt)&&(identical(other.materialHint, _this.materialHint) || other.materialHint == _this.materialHint)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PendingUsage;
  return Object.hash(runtimeType,_this.id,_this.printerId,_this.printerName,_this.externalId,_this.name,_this.status,_this.weightG,_this.lengthMm,_this.volumeMl,_this.durationMins,_this.printedAt,_this.materialHint,_this.createdAt);
}

@override
String toString() {
  final _this = this as PendingUsage;
  return 'PendingUsage(id: ${_this.id}, printerId: ${_this.printerId}, printerName: ${_this.printerName}, externalId: ${_this.externalId}, name: ${_this.name}, status: ${_this.status}, weightG: ${_this.weightG}, lengthMm: ${_this.lengthMm}, volumeMl: ${_this.volumeMl}, durationMins: ${_this.durationMins}, printedAt: ${_this.printedAt}, materialHint: ${_this.materialHint}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $PendingUsageCopyWith<$Res>  {
  factory $PendingUsageCopyWith(PendingUsage value, $Res Function(PendingUsage) _then) = _$PendingUsageCopyWithImpl;
@useResult
$Res call({
 String id, String printerId, String printerName, String externalId, String name, String status,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double weightG,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double lengthMm,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double volumeMl, int durationMins,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? printedAt, String materialHint,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt
});




}
/// @nodoc
class _$PendingUsageCopyWithImpl<$Res>
    implements $PendingUsageCopyWith<$Res> {
  _$PendingUsageCopyWithImpl(this._self, this._then);

  final PendingUsage _self;
  final $Res Function(PendingUsage) _then;

/// Create a copy of PendingUsage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? printerId = null,Object? printerName = null,Object? externalId = null,Object? name = null,Object? status = null,Object? weightG = null,Object? lengthMm = null,Object? volumeMl = null,Object? durationMins = null,Object? printedAt = freezed,Object? materialHint = null,Object? createdAt = freezed,}) {
  return _then(PendingUsage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,printerId: null == printerId ? _self.printerId : printerId // ignore: cast_nullable_to_non_nullable
as String,printerName: null == printerName ? _self.printerName : printerName // ignore: cast_nullable_to_non_nullable
as String,externalId: null == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,weightG: null == weightG ? _self.weightG : weightG // ignore: cast_nullable_to_non_nullable
as double,lengthMm: null == lengthMm ? _self.lengthMm : lengthMm // ignore: cast_nullable_to_non_nullable
as double,volumeMl: null == volumeMl ? _self.volumeMl : volumeMl // ignore: cast_nullable_to_non_nullable
as double,durationMins: null == durationMins ? _self.durationMins : durationMins // ignore: cast_nullable_to_non_nullable
as int,printedAt: freezed == printedAt ? _self.printedAt : printedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,materialHint: null == materialHint ? _self.materialHint : materialHint // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [PendingUsage].
extension PendingUsagePatterns on PendingUsage {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PendingUsage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PendingUsage() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PendingUsage value)  $default,){
final _that = this;
switch (_that) {
case _PendingUsage():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PendingUsage value)?  $default,){
final _that = this;
switch (_that) {
case _PendingUsage() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String printerId,  String printerName,  String externalId,  String name,  String status, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightG, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double lengthMm, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double volumeMl,  int durationMins, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? printedAt,  String materialHint, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PendingUsage() when $default != null:
return $default(_that.id,_that.printerId,_that.printerName,_that.externalId,_that.name,_that.status,_that.weightG,_that.lengthMm,_that.volumeMl,_that.durationMins,_that.printedAt,_that.materialHint,_that.createdAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String printerId,  String printerName,  String externalId,  String name,  String status, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightG, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double lengthMm, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double volumeMl,  int durationMins, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? printedAt,  String materialHint, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _PendingUsage():
return $default(_that.id,_that.printerId,_that.printerName,_that.externalId,_that.name,_that.status,_that.weightG,_that.lengthMm,_that.volumeMl,_that.durationMins,_that.printedAt,_that.materialHint,_that.createdAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String printerId,  String printerName,  String externalId,  String name,  String status, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double weightG, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double lengthMm, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double volumeMl,  int durationMins, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? printedAt,  String materialHint, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _PendingUsage() when $default != null:
return $default(_that.id,_that.printerId,_that.printerName,_that.externalId,_that.name,_that.status,_that.weightG,_that.lengthMm,_that.volumeMl,_that.durationMins,_that.printedAt,_that.materialHint,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PendingUsage implements PendingUsage {
  const _PendingUsage({required this.id, this.printerId = '', this.printerName = '', this.externalId = '', this.name = '', this.status = 'completed', @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.weightG = 0, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.lengthMm = 0, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.volumeMl = 0, this.durationMins = 0, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.printedAt, this.materialHint = '', @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt});
  factory _PendingUsage.fromJson(Map<String, dynamic> json) => _$PendingUsageFromJson(json);

@override final  String id;
@override@JsonKey() final  String printerId;
@override@JsonKey() final  String printerName;
@override@JsonKey() final  String externalId;
@override@JsonKey() final  String name;
@override@JsonKey() final  String status;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double weightG;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double lengthMm;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double volumeMl;
@override@JsonKey() final  int durationMins;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? printedAt;
@override@JsonKey() final  String materialHint;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;

/// Create a copy of PendingUsage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PendingUsageCopyWith<_PendingUsage> get copyWith => __$PendingUsageCopyWithImpl<_PendingUsage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PendingUsageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PendingUsage&&(identical(other.id, id) || other.id == id)&&(identical(other.printerId, printerId) || other.printerId == printerId)&&(identical(other.printerName, printerName) || other.printerName == printerName)&&(identical(other.externalId, externalId) || other.externalId == externalId)&&(identical(other.name, name) || other.name == name)&&(identical(other.status, status) || other.status == status)&&(identical(other.weightG, weightG) || other.weightG == weightG)&&(identical(other.lengthMm, lengthMm) || other.lengthMm == lengthMm)&&(identical(other.volumeMl, volumeMl) || other.volumeMl == volumeMl)&&(identical(other.durationMins, durationMins) || other.durationMins == durationMins)&&(identical(other.printedAt, printedAt) || other.printedAt == printedAt)&&(identical(other.materialHint, materialHint) || other.materialHint == materialHint)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,printerId,printerName,externalId,name,status,weightG,lengthMm,volumeMl,durationMins,printedAt,materialHint,createdAt);
}

@override
String toString() {
    return 'PendingUsage(id: $id, printerId: $printerId, printerName: $printerName, externalId: $externalId, name: $name, status: $status, weightG: $weightG, lengthMm: $lengthMm, volumeMl: $volumeMl, durationMins: $durationMins, printedAt: $printedAt, materialHint: $materialHint, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$PendingUsageCopyWith<$Res> implements $PendingUsageCopyWith<$Res> {
  factory _$PendingUsageCopyWith(_PendingUsage value, $Res Function(_PendingUsage) _then) = __$PendingUsageCopyWithImpl;
@override @useResult
$Res call({
 String id, String printerId, String printerName, String externalId, String name, String status,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double weightG,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double lengthMm,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double volumeMl, int durationMins,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? printedAt, String materialHint,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt
});




}
/// @nodoc
class __$PendingUsageCopyWithImpl<$Res>
    implements _$PendingUsageCopyWith<$Res> {
  __$PendingUsageCopyWithImpl(this._self, this._then);

  final _PendingUsage _self;
  final $Res Function(_PendingUsage) _then;

/// Create a copy of PendingUsage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? printerId = null,Object? printerName = null,Object? externalId = null,Object? name = null,Object? status = null,Object? weightG = null,Object? lengthMm = null,Object? volumeMl = null,Object? durationMins = null,Object? printedAt = freezed,Object? materialHint = null,Object? createdAt = freezed,}) {
  return _then(_PendingUsage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,printerId: null == printerId ? _self.printerId : printerId // ignore: cast_nullable_to_non_nullable
as String,printerName: null == printerName ? _self.printerName : printerName // ignore: cast_nullable_to_non_nullable
as String,externalId: null == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,weightG: null == weightG ? _self.weightG : weightG // ignore: cast_nullable_to_non_nullable
as double,lengthMm: null == lengthMm ? _self.lengthMm : lengthMm // ignore: cast_nullable_to_non_nullable
as double,volumeMl: null == volumeMl ? _self.volumeMl : volumeMl // ignore: cast_nullable_to_non_nullable
as double,durationMins: null == durationMins ? _self.durationMins : durationMins // ignore: cast_nullable_to_non_nullable
as int,printedAt: freezed == printedAt ? _self.printedAt : printedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,materialHint: null == materialHint ? _self.materialHint : materialHint // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$PrinterSlot {

 int get slotIndex; String? get spoolId; String? get spoolName; String get externalRef; String get reportedMaterial;/// `RRGGBB` without `#`; may be empty.
 String get reportedColor;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt;
/// Create a copy of PrinterSlot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrinterSlotCopyWith<PrinterSlot> get copyWith => _$PrinterSlotCopyWithImpl<PrinterSlot>(this as PrinterSlot, _$identity);

  /// Serializes this PrinterSlot to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PrinterSlot;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PrinterSlot&&(identical(other.slotIndex, _this.slotIndex) || other.slotIndex == _this.slotIndex)&&(identical(other.spoolId, _this.spoolId) || other.spoolId == _this.spoolId)&&(identical(other.spoolName, _this.spoolName) || other.spoolName == _this.spoolName)&&(identical(other.externalRef, _this.externalRef) || other.externalRef == _this.externalRef)&&(identical(other.reportedMaterial, _this.reportedMaterial) || other.reportedMaterial == _this.reportedMaterial)&&(identical(other.reportedColor, _this.reportedColor) || other.reportedColor == _this.reportedColor)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PrinterSlot;
  return Object.hash(runtimeType,_this.slotIndex,_this.spoolId,_this.spoolName,_this.externalRef,_this.reportedMaterial,_this.reportedColor,_this.updatedAt);
}

@override
String toString() {
  final _this = this as PrinterSlot;
  return 'PrinterSlot(slotIndex: ${_this.slotIndex}, spoolId: ${_this.spoolId}, spoolName: ${_this.spoolName}, externalRef: ${_this.externalRef}, reportedMaterial: ${_this.reportedMaterial}, reportedColor: ${_this.reportedColor}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $PrinterSlotCopyWith<$Res>  {
  factory $PrinterSlotCopyWith(PrinterSlot value, $Res Function(PrinterSlot) _then) = _$PrinterSlotCopyWithImpl;
@useResult
$Res call({
 int slotIndex, String? spoolId, String? spoolName, String externalRef, String reportedMaterial, String reportedColor,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class _$PrinterSlotCopyWithImpl<$Res>
    implements $PrinterSlotCopyWith<$Res> {
  _$PrinterSlotCopyWithImpl(this._self, this._then);

  final PrinterSlot _self;
  final $Res Function(PrinterSlot) _then;

/// Create a copy of PrinterSlot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? slotIndex = null,Object? spoolId = freezed,Object? spoolName = freezed,Object? externalRef = null,Object? reportedMaterial = null,Object? reportedColor = null,Object? updatedAt = freezed,}) {
  return _then(PrinterSlot(
slotIndex: null == slotIndex ? _self.slotIndex : slotIndex // ignore: cast_nullable_to_non_nullable
as int,spoolId: freezed == spoolId ? _self.spoolId : spoolId // ignore: cast_nullable_to_non_nullable
as String?,spoolName: freezed == spoolName ? _self.spoolName : spoolName // ignore: cast_nullable_to_non_nullable
as String?,externalRef: null == externalRef ? _self.externalRef : externalRef // ignore: cast_nullable_to_non_nullable
as String,reportedMaterial: null == reportedMaterial ? _self.reportedMaterial : reportedMaterial // ignore: cast_nullable_to_non_nullable
as String,reportedColor: null == reportedColor ? _self.reportedColor : reportedColor // ignore: cast_nullable_to_non_nullable
as String,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [PrinterSlot].
extension PrinterSlotPatterns on PrinterSlot {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PrinterSlot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PrinterSlot() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PrinterSlot value)  $default,){
final _that = this;
switch (_that) {
case _PrinterSlot():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PrinterSlot value)?  $default,){
final _that = this;
switch (_that) {
case _PrinterSlot() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int slotIndex,  String? spoolId,  String? spoolName,  String externalRef,  String reportedMaterial,  String reportedColor, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PrinterSlot() when $default != null:
return $default(_that.slotIndex,_that.spoolId,_that.spoolName,_that.externalRef,_that.reportedMaterial,_that.reportedColor,_that.updatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int slotIndex,  String? spoolId,  String? spoolName,  String externalRef,  String reportedMaterial,  String reportedColor, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _PrinterSlot():
return $default(_that.slotIndex,_that.spoolId,_that.spoolName,_that.externalRef,_that.reportedMaterial,_that.reportedColor,_that.updatedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int slotIndex,  String? spoolId,  String? spoolName,  String externalRef,  String reportedMaterial,  String reportedColor, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _PrinterSlot() when $default != null:
return $default(_that.slotIndex,_that.spoolId,_that.spoolName,_that.externalRef,_that.reportedMaterial,_that.reportedColor,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PrinterSlot extends PrinterSlot {
  const _PrinterSlot({required this.slotIndex, this.spoolId, this.spoolName, this.externalRef = '', this.reportedMaterial = '', this.reportedColor = '', @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt}): super._();
  factory _PrinterSlot.fromJson(Map<String, dynamic> json) => _$PrinterSlotFromJson(json);

@override final  int slotIndex;
@override final  String? spoolId;
@override final  String? spoolName;
@override@JsonKey() final  String externalRef;
@override@JsonKey() final  String reportedMaterial;
/// `RRGGBB` without `#`; may be empty.
@override@JsonKey() final  String reportedColor;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;

/// Create a copy of PrinterSlot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrinterSlotCopyWith<_PrinterSlot> get copyWith => __$PrinterSlotCopyWithImpl<_PrinterSlot>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PrinterSlotToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PrinterSlot&&(identical(other.slotIndex, slotIndex) || other.slotIndex == slotIndex)&&(identical(other.spoolId, spoolId) || other.spoolId == spoolId)&&(identical(other.spoolName, spoolName) || other.spoolName == spoolName)&&(identical(other.externalRef, externalRef) || other.externalRef == externalRef)&&(identical(other.reportedMaterial, reportedMaterial) || other.reportedMaterial == reportedMaterial)&&(identical(other.reportedColor, reportedColor) || other.reportedColor == reportedColor)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,slotIndex,spoolId,spoolName,externalRef,reportedMaterial,reportedColor,updatedAt);
}

@override
String toString() {
    return 'PrinterSlot(slotIndex: $slotIndex, spoolId: $spoolId, spoolName: $spoolName, externalRef: $externalRef, reportedMaterial: $reportedMaterial, reportedColor: $reportedColor, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$PrinterSlotCopyWith<$Res> implements $PrinterSlotCopyWith<$Res> {
  factory _$PrinterSlotCopyWith(_PrinterSlot value, $Res Function(_PrinterSlot) _then) = __$PrinterSlotCopyWithImpl;
@override @useResult
$Res call({
 int slotIndex, String? spoolId, String? spoolName, String externalRef, String reportedMaterial, String reportedColor,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class __$PrinterSlotCopyWithImpl<$Res>
    implements _$PrinterSlotCopyWith<$Res> {
  __$PrinterSlotCopyWithImpl(this._self, this._then);

  final _PrinterSlot _self;
  final $Res Function(_PrinterSlot) _then;

/// Create a copy of PrinterSlot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? slotIndex = null,Object? spoolId = freezed,Object? spoolName = freezed,Object? externalRef = null,Object? reportedMaterial = null,Object? reportedColor = null,Object? updatedAt = freezed,}) {
  return _then(_PrinterSlot(
slotIndex: null == slotIndex ? _self.slotIndex : slotIndex // ignore: cast_nullable_to_non_nullable
as int,spoolId: freezed == spoolId ? _self.spoolId : spoolId // ignore: cast_nullable_to_non_nullable
as String?,spoolName: freezed == spoolName ? _self.spoolName : spoolName // ignore: cast_nullable_to_non_nullable
as String?,externalRef: null == externalRef ? _self.externalRef : externalRef // ignore: cast_nullable_to_non_nullable
as String,reportedMaterial: null == reportedMaterial ? _self.reportedMaterial : reportedMaterial // ignore: cast_nullable_to_non_nullable
as String,reportedColor: null == reportedColor ? _self.reportedColor : reportedColor // ignore: cast_nullable_to_non_nullable
as String,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$BackupExportResponse {

 int get version;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get exportedAt; List<dynamic> get filaments; List<dynamic> get spools; List<dynamic> get printJobs; List<dynamic> get manufacturers; Map<String, dynamic> get settings; List<dynamic> get extraFieldDefs;
/// Create a copy of BackupExportResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupExportResponseCopyWith<BackupExportResponse> get copyWith => _$BackupExportResponseCopyWithImpl<BackupExportResponse>(this as BackupExportResponse, _$identity);

  /// Serializes this BackupExportResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BackupExportResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupExportResponse&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.exportedAt, _this.exportedAt) || other.exportedAt == _this.exportedAt)&&const DeepCollectionEquality().equals(other.filaments, _this.filaments)&&const DeepCollectionEquality().equals(other.spools, _this.spools)&&const DeepCollectionEquality().equals(other.printJobs, _this.printJobs)&&const DeepCollectionEquality().equals(other.manufacturers, _this.manufacturers)&&const DeepCollectionEquality().equals(other.settings, _this.settings)&&const DeepCollectionEquality().equals(other.extraFieldDefs, _this.extraFieldDefs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BackupExportResponse;
  return Object.hash(runtimeType,_this.version,_this.exportedAt,const DeepCollectionEquality().hash(_this.filaments),const DeepCollectionEquality().hash(_this.spools),const DeepCollectionEquality().hash(_this.printJobs),const DeepCollectionEquality().hash(_this.manufacturers),const DeepCollectionEquality().hash(_this.settings),const DeepCollectionEquality().hash(_this.extraFieldDefs));
}

@override
String toString() {
  final _this = this as BackupExportResponse;
  return 'BackupExportResponse(version: ${_this.version}, exportedAt: ${_this.exportedAt}, filaments: ${_this.filaments}, spools: ${_this.spools}, printJobs: ${_this.printJobs}, manufacturers: ${_this.manufacturers}, settings: ${_this.settings}, extraFieldDefs: ${_this.extraFieldDefs})';
}


}

/// @nodoc
abstract mixin class $BackupExportResponseCopyWith<$Res>  {
  factory $BackupExportResponseCopyWith(BackupExportResponse value, $Res Function(BackupExportResponse) _then) = _$BackupExportResponseCopyWithImpl;
@useResult
$Res call({
 int version,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? exportedAt, List<dynamic> filaments, List<dynamic> spools, List<dynamic> printJobs, List<dynamic> manufacturers, Map<String, dynamic> settings, List<dynamic> extraFieldDefs
});




}
/// @nodoc
class _$BackupExportResponseCopyWithImpl<$Res>
    implements $BackupExportResponseCopyWith<$Res> {
  _$BackupExportResponseCopyWithImpl(this._self, this._then);

  final BackupExportResponse _self;
  final $Res Function(BackupExportResponse) _then;

/// Create a copy of BackupExportResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? version = null,Object? exportedAt = freezed,Object? filaments = null,Object? spools = null,Object? printJobs = null,Object? manufacturers = null,Object? settings = null,Object? extraFieldDefs = null,}) {
  return _then(BackupExportResponse(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,exportedAt: freezed == exportedAt ? _self.exportedAt : exportedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,filaments: null == filaments ? _self.filaments : filaments // ignore: cast_nullable_to_non_nullable
as List<dynamic>,spools: null == spools ? _self.spools : spools // ignore: cast_nullable_to_non_nullable
as List<dynamic>,printJobs: null == printJobs ? _self.printJobs : printJobs // ignore: cast_nullable_to_non_nullable
as List<dynamic>,manufacturers: null == manufacturers ? _self.manufacturers : manufacturers // ignore: cast_nullable_to_non_nullable
as List<dynamic>,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,extraFieldDefs: null == extraFieldDefs ? _self.extraFieldDefs : extraFieldDefs // ignore: cast_nullable_to_non_nullable
as List<dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [BackupExportResponse].
extension BackupExportResponsePatterns on BackupExportResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackupExportResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackupExportResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackupExportResponse value)  $default,){
final _that = this;
switch (_that) {
case _BackupExportResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackupExportResponse value)?  $default,){
final _that = this;
switch (_that) {
case _BackupExportResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int version, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? exportedAt,  List<dynamic> filaments,  List<dynamic> spools,  List<dynamic> printJobs,  List<dynamic> manufacturers,  Map<String, dynamic> settings,  List<dynamic> extraFieldDefs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackupExportResponse() when $default != null:
return $default(_that.version,_that.exportedAt,_that.filaments,_that.spools,_that.printJobs,_that.manufacturers,_that.settings,_that.extraFieldDefs);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int version, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? exportedAt,  List<dynamic> filaments,  List<dynamic> spools,  List<dynamic> printJobs,  List<dynamic> manufacturers,  Map<String, dynamic> settings,  List<dynamic> extraFieldDefs)  $default,) {final _that = this;
switch (_that) {
case _BackupExportResponse():
return $default(_that.version,_that.exportedAt,_that.filaments,_that.spools,_that.printJobs,_that.manufacturers,_that.settings,_that.extraFieldDefs);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int version, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? exportedAt,  List<dynamic> filaments,  List<dynamic> spools,  List<dynamic> printJobs,  List<dynamic> manufacturers,  Map<String, dynamic> settings,  List<dynamic> extraFieldDefs)?  $default,) {final _that = this;
switch (_that) {
case _BackupExportResponse() when $default != null:
return $default(_that.version,_that.exportedAt,_that.filaments,_that.spools,_that.printJobs,_that.manufacturers,_that.settings,_that.extraFieldDefs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BackupExportResponse implements BackupExportResponse {
  const _BackupExportResponse({this.version = 1, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.exportedAt,  List<dynamic> filaments = const <dynamic>[],  List<dynamic> spools = const <dynamic>[],  List<dynamic> printJobs = const <dynamic>[],  List<dynamic> manufacturers = const <dynamic>[],  Map<String, dynamic> settings = const <String, dynamic>{},  List<dynamic> extraFieldDefs = const <dynamic>[]}): _filaments = filaments,_spools = spools,_printJobs = printJobs,_manufacturers = manufacturers,_settings = settings,_extraFieldDefs = extraFieldDefs;
  factory _BackupExportResponse.fromJson(Map<String, dynamic> json) => _$BackupExportResponseFromJson(json);

@override@JsonKey() final  int version;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? exportedAt;
 final  List<dynamic> _filaments;
@override@JsonKey() List<dynamic> get filaments {
  if (_filaments is EqualUnmodifiableListView) return _filaments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_filaments);
}

 final  List<dynamic> _spools;
@override@JsonKey() List<dynamic> get spools {
  if (_spools is EqualUnmodifiableListView) return _spools;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_spools);
}

 final  List<dynamic> _printJobs;
@override@JsonKey() List<dynamic> get printJobs {
  if (_printJobs is EqualUnmodifiableListView) return _printJobs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_printJobs);
}

 final  List<dynamic> _manufacturers;
@override@JsonKey() List<dynamic> get manufacturers {
  if (_manufacturers is EqualUnmodifiableListView) return _manufacturers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_manufacturers);
}

 final  Map<String, dynamic> _settings;
@override@JsonKey() Map<String, dynamic> get settings {
  if (_settings is EqualUnmodifiableMapView) return _settings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_settings);
}

 final  List<dynamic> _extraFieldDefs;
@override@JsonKey() List<dynamic> get extraFieldDefs {
  if (_extraFieldDefs is EqualUnmodifiableListView) return _extraFieldDefs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_extraFieldDefs);
}


/// Create a copy of BackupExportResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackupExportResponseCopyWith<_BackupExportResponse> get copyWith => __$BackupExportResponseCopyWithImpl<_BackupExportResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BackupExportResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackupExportResponse&&(identical(other.version, version) || other.version == version)&&(identical(other.exportedAt, exportedAt) || other.exportedAt == exportedAt)&&const DeepCollectionEquality().equals(other.filaments, _filaments)&&const DeepCollectionEquality().equals(other.spools, _spools)&&const DeepCollectionEquality().equals(other.printJobs, _printJobs)&&const DeepCollectionEquality().equals(other.manufacturers, _manufacturers)&&const DeepCollectionEquality().equals(other.settings, _settings)&&const DeepCollectionEquality().equals(other.extraFieldDefs, _extraFieldDefs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,version,exportedAt,const DeepCollectionEquality().hash(_filaments),const DeepCollectionEquality().hash(_spools),const DeepCollectionEquality().hash(_printJobs),const DeepCollectionEquality().hash(_manufacturers),const DeepCollectionEquality().hash(_settings),const DeepCollectionEquality().hash(_extraFieldDefs));
}

@override
String toString() {
    return 'BackupExportResponse(version: $version, exportedAt: $exportedAt, filaments: $filaments, spools: $spools, printJobs: $printJobs, manufacturers: $manufacturers, settings: $settings, extraFieldDefs: $extraFieldDefs)';
}


}

/// @nodoc
abstract mixin class _$BackupExportResponseCopyWith<$Res> implements $BackupExportResponseCopyWith<$Res> {
  factory _$BackupExportResponseCopyWith(_BackupExportResponse value, $Res Function(_BackupExportResponse) _then) = __$BackupExportResponseCopyWithImpl;
@override @useResult
$Res call({
 int version,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? exportedAt, List<dynamic> filaments, List<dynamic> spools, List<dynamic> printJobs, List<dynamic> manufacturers, Map<String, dynamic> settings, List<dynamic> extraFieldDefs
});




}
/// @nodoc
class __$BackupExportResponseCopyWithImpl<$Res>
    implements _$BackupExportResponseCopyWith<$Res> {
  __$BackupExportResponseCopyWithImpl(this._self, this._then);

  final _BackupExportResponse _self;
  final $Res Function(_BackupExportResponse) _then;

/// Create a copy of BackupExportResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? version = null,Object? exportedAt = freezed,Object? filaments = null,Object? spools = null,Object? printJobs = null,Object? manufacturers = null,Object? settings = null,Object? extraFieldDefs = null,}) {
  return _then(_BackupExportResponse(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,exportedAt: freezed == exportedAt ? _self.exportedAt : exportedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,filaments: null == filaments ? _self._filaments : filaments // ignore: cast_nullable_to_non_nullable
as List<dynamic>,spools: null == spools ? _self._spools : spools // ignore: cast_nullable_to_non_nullable
as List<dynamic>,printJobs: null == printJobs ? _self._printJobs : printJobs // ignore: cast_nullable_to_non_nullable
as List<dynamic>,manufacturers: null == manufacturers ? _self._manufacturers : manufacturers // ignore: cast_nullable_to_non_nullable
as List<dynamic>,settings: null == settings ? _self._settings : settings // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,extraFieldDefs: null == extraFieldDefs ? _self._extraFieldDefs : extraFieldDefs // ignore: cast_nullable_to_non_nullable
as List<dynamic>,
  ));
}


}


/// @nodoc
mixin _$BackupImportResult {

 int get imported; int get skipped; List<String> get errors;
/// Create a copy of BackupImportResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupImportResultCopyWith<BackupImportResult> get copyWith => _$BackupImportResultCopyWithImpl<BackupImportResult>(this as BackupImportResult, _$identity);

  /// Serializes this BackupImportResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BackupImportResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupImportResult&&(identical(other.imported, _this.imported) || other.imported == _this.imported)&&(identical(other.skipped, _this.skipped) || other.skipped == _this.skipped)&&const DeepCollectionEquality().equals(other.errors, _this.errors));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BackupImportResult;
  return Object.hash(runtimeType,_this.imported,_this.skipped,const DeepCollectionEquality().hash(_this.errors));
}

@override
String toString() {
  final _this = this as BackupImportResult;
  return 'BackupImportResult(imported: ${_this.imported}, skipped: ${_this.skipped}, errors: ${_this.errors})';
}


}

/// @nodoc
abstract mixin class $BackupImportResultCopyWith<$Res>  {
  factory $BackupImportResultCopyWith(BackupImportResult value, $Res Function(BackupImportResult) _then) = _$BackupImportResultCopyWithImpl;
@useResult
$Res call({
 int imported, int skipped, List<String> errors
});




}
/// @nodoc
class _$BackupImportResultCopyWithImpl<$Res>
    implements $BackupImportResultCopyWith<$Res> {
  _$BackupImportResultCopyWithImpl(this._self, this._then);

  final BackupImportResult _self;
  final $Res Function(BackupImportResult) _then;

/// Create a copy of BackupImportResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? imported = null,Object? skipped = null,Object? errors = null,}) {
  return _then(BackupImportResult(
imported: null == imported ? _self.imported : imported // ignore: cast_nullable_to_non_nullable
as int,skipped: null == skipped ? _self.skipped : skipped // ignore: cast_nullable_to_non_nullable
as int,errors: null == errors ? _self.errors : errors // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [BackupImportResult].
extension BackupImportResultPatterns on BackupImportResult {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackupImportResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackupImportResult() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackupImportResult value)  $default,){
final _that = this;
switch (_that) {
case _BackupImportResult():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackupImportResult value)?  $default,){
final _that = this;
switch (_that) {
case _BackupImportResult() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int imported,  int skipped,  List<String> errors)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackupImportResult() when $default != null:
return $default(_that.imported,_that.skipped,_that.errors);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int imported,  int skipped,  List<String> errors)  $default,) {final _that = this;
switch (_that) {
case _BackupImportResult():
return $default(_that.imported,_that.skipped,_that.errors);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int imported,  int skipped,  List<String> errors)?  $default,) {final _that = this;
switch (_that) {
case _BackupImportResult() when $default != null:
return $default(_that.imported,_that.skipped,_that.errors);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BackupImportResult implements BackupImportResult {
  const _BackupImportResult({this.imported = 0, this.skipped = 0,  List<String> errors = const <String>[]}): _errors = errors;
  factory _BackupImportResult.fromJson(Map<String, dynamic> json) => _$BackupImportResultFromJson(json);

@override@JsonKey() final  int imported;
@override@JsonKey() final  int skipped;
 final  List<String> _errors;
@override@JsonKey() List<String> get errors {
  if (_errors is EqualUnmodifiableListView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_errors);
}


/// Create a copy of BackupImportResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackupImportResultCopyWith<_BackupImportResult> get copyWith => __$BackupImportResultCopyWithImpl<_BackupImportResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BackupImportResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackupImportResult&&(identical(other.imported, imported) || other.imported == imported)&&(identical(other.skipped, skipped) || other.skipped == skipped)&&const DeepCollectionEquality().equals(other.errors, _errors));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,imported,skipped,const DeepCollectionEquality().hash(_errors));
}

@override
String toString() {
    return 'BackupImportResult(imported: $imported, skipped: $skipped, errors: $errors)';
}


}

/// @nodoc
abstract mixin class _$BackupImportResultCopyWith<$Res> implements $BackupImportResultCopyWith<$Res> {
  factory _$BackupImportResultCopyWith(_BackupImportResult value, $Res Function(_BackupImportResult) _then) = __$BackupImportResultCopyWithImpl;
@override @useResult
$Res call({
 int imported, int skipped, List<String> errors
});




}
/// @nodoc
class __$BackupImportResultCopyWithImpl<$Res>
    implements _$BackupImportResultCopyWith<$Res> {
  __$BackupImportResultCopyWithImpl(this._self, this._then);

  final _BackupImportResult _self;
  final $Res Function(_BackupImportResult) _then;

/// Create a copy of BackupImportResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? imported = null,Object? skipped = null,Object? errors = null,}) {
  return _then(_BackupImportResult(
imported: null == imported ? _self.imported : imported // ignore: cast_nullable_to_non_nullable
as int,skipped: null == skipped ? _self.skipped : skipped // ignore: cast_nullable_to_non_nullable
as int,errors: null == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$ExtraFieldDefCreate {

@JsonKey(name: 'entityType') String get entityType; String get name;@JsonKey(name: 'fieldType') String get fieldType; String? get unit;@JsonKey(name: 'defaultValue') String? get defaultValue; List<String> get choices; bool get multiChoice;@JsonKey(name: 'sortOrder') int get sortOrder;
/// Create a copy of ExtraFieldDefCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExtraFieldDefCreateCopyWith<ExtraFieldDefCreate> get copyWith => _$ExtraFieldDefCreateCopyWithImpl<ExtraFieldDefCreate>(this as ExtraFieldDefCreate, _$identity);

  /// Serializes this ExtraFieldDefCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExtraFieldDefCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExtraFieldDefCreate&&(identical(other.entityType, _this.entityType) || other.entityType == _this.entityType)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.fieldType, _this.fieldType) || other.fieldType == _this.fieldType)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.defaultValue, _this.defaultValue) || other.defaultValue == _this.defaultValue)&&const DeepCollectionEquality().equals(other.choices, _this.choices)&&(identical(other.multiChoice, _this.multiChoice) || other.multiChoice == _this.multiChoice)&&(identical(other.sortOrder, _this.sortOrder) || other.sortOrder == _this.sortOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExtraFieldDefCreate;
  return Object.hash(runtimeType,_this.entityType,_this.name,_this.fieldType,_this.unit,_this.defaultValue,const DeepCollectionEquality().hash(_this.choices),_this.multiChoice,_this.sortOrder);
}

@override
String toString() {
  final _this = this as ExtraFieldDefCreate;
  return 'ExtraFieldDefCreate(entityType: ${_this.entityType}, name: ${_this.name}, fieldType: ${_this.fieldType}, unit: ${_this.unit}, defaultValue: ${_this.defaultValue}, choices: ${_this.choices}, multiChoice: ${_this.multiChoice}, sortOrder: ${_this.sortOrder})';
}


}

/// @nodoc
abstract mixin class $ExtraFieldDefCreateCopyWith<$Res>  {
  factory $ExtraFieldDefCreateCopyWith(ExtraFieldDefCreate value, $Res Function(ExtraFieldDefCreate) _then) = _$ExtraFieldDefCreateCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'entityType') String entityType, String name,@JsonKey(name: 'fieldType') String fieldType, String? unit,@JsonKey(name: 'defaultValue') String? defaultValue, List<String> choices, bool multiChoice,@JsonKey(name: 'sortOrder') int sortOrder
});




}
/// @nodoc
class _$ExtraFieldDefCreateCopyWithImpl<$Res>
    implements $ExtraFieldDefCreateCopyWith<$Res> {
  _$ExtraFieldDefCreateCopyWithImpl(this._self, this._then);

  final ExtraFieldDefCreate _self;
  final $Res Function(ExtraFieldDefCreate) _then;

/// Create a copy of ExtraFieldDefCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? entityType = null,Object? name = null,Object? fieldType = null,Object? unit = freezed,Object? defaultValue = freezed,Object? choices = null,Object? multiChoice = null,Object? sortOrder = null,}) {
  return _then(ExtraFieldDefCreate(
entityType: null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,fieldType: null == fieldType ? _self.fieldType : fieldType // ignore: cast_nullable_to_non_nullable
as String,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,defaultValue: freezed == defaultValue ? _self.defaultValue : defaultValue // ignore: cast_nullable_to_non_nullable
as String?,choices: null == choices ? _self.choices : choices // ignore: cast_nullable_to_non_nullable
as List<String>,multiChoice: null == multiChoice ? _self.multiChoice : multiChoice // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ExtraFieldDefCreate].
extension ExtraFieldDefCreatePatterns on ExtraFieldDefCreate {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExtraFieldDefCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExtraFieldDefCreate() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExtraFieldDefCreate value)  $default,){
final _that = this;
switch (_that) {
case _ExtraFieldDefCreate():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExtraFieldDefCreate value)?  $default,){
final _that = this;
switch (_that) {
case _ExtraFieldDefCreate() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'entityType')  String entityType,  String name, @JsonKey(name: 'fieldType')  String fieldType,  String? unit, @JsonKey(name: 'defaultValue')  String? defaultValue,  List<String> choices,  bool multiChoice, @JsonKey(name: 'sortOrder')  int sortOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExtraFieldDefCreate() when $default != null:
return $default(_that.entityType,_that.name,_that.fieldType,_that.unit,_that.defaultValue,_that.choices,_that.multiChoice,_that.sortOrder);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'entityType')  String entityType,  String name, @JsonKey(name: 'fieldType')  String fieldType,  String? unit, @JsonKey(name: 'defaultValue')  String? defaultValue,  List<String> choices,  bool multiChoice, @JsonKey(name: 'sortOrder')  int sortOrder)  $default,) {final _that = this;
switch (_that) {
case _ExtraFieldDefCreate():
return $default(_that.entityType,_that.name,_that.fieldType,_that.unit,_that.defaultValue,_that.choices,_that.multiChoice,_that.sortOrder);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'entityType')  String entityType,  String name, @JsonKey(name: 'fieldType')  String fieldType,  String? unit, @JsonKey(name: 'defaultValue')  String? defaultValue,  List<String> choices,  bool multiChoice, @JsonKey(name: 'sortOrder')  int sortOrder)?  $default,) {final _that = this;
switch (_that) {
case _ExtraFieldDefCreate() when $default != null:
return $default(_that.entityType,_that.name,_that.fieldType,_that.unit,_that.defaultValue,_that.choices,_that.multiChoice,_that.sortOrder);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExtraFieldDefCreate implements ExtraFieldDefCreate {
  const _ExtraFieldDefCreate({@JsonKey(name: 'entityType') required this.entityType, required this.name, @JsonKey(name: 'fieldType') required this.fieldType, this.unit, @JsonKey(name: 'defaultValue') this.defaultValue,  List<String> choices = const <String>[], this.multiChoice = false, @JsonKey(name: 'sortOrder') this.sortOrder = 0}): _choices = choices;
  factory _ExtraFieldDefCreate.fromJson(Map<String, dynamic> json) => _$ExtraFieldDefCreateFromJson(json);

@override@JsonKey(name: 'entityType') final  String entityType;
@override final  String name;
@override@JsonKey(name: 'fieldType') final  String fieldType;
@override final  String? unit;
@override@JsonKey(name: 'defaultValue') final  String? defaultValue;
 final  List<String> _choices;
@override@JsonKey() List<String> get choices {
  if (_choices is EqualUnmodifiableListView) return _choices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_choices);
}

@override@JsonKey() final  bool multiChoice;
@override@JsonKey(name: 'sortOrder') final  int sortOrder;

/// Create a copy of ExtraFieldDefCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExtraFieldDefCreateCopyWith<_ExtraFieldDefCreate> get copyWith => __$ExtraFieldDefCreateCopyWithImpl<_ExtraFieldDefCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExtraFieldDefCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExtraFieldDefCreate&&(identical(other.entityType, entityType) || other.entityType == entityType)&&(identical(other.name, name) || other.name == name)&&(identical(other.fieldType, fieldType) || other.fieldType == fieldType)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.defaultValue, defaultValue) || other.defaultValue == defaultValue)&&const DeepCollectionEquality().equals(other.choices, _choices)&&(identical(other.multiChoice, multiChoice) || other.multiChoice == multiChoice)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,entityType,name,fieldType,unit,defaultValue,const DeepCollectionEquality().hash(_choices),multiChoice,sortOrder);
}

@override
String toString() {
    return 'ExtraFieldDefCreate(entityType: $entityType, name: $name, fieldType: $fieldType, unit: $unit, defaultValue: $defaultValue, choices: $choices, multiChoice: $multiChoice, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class _$ExtraFieldDefCreateCopyWith<$Res> implements $ExtraFieldDefCreateCopyWith<$Res> {
  factory _$ExtraFieldDefCreateCopyWith(_ExtraFieldDefCreate value, $Res Function(_ExtraFieldDefCreate) _then) = __$ExtraFieldDefCreateCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'entityType') String entityType, String name,@JsonKey(name: 'fieldType') String fieldType, String? unit,@JsonKey(name: 'defaultValue') String? defaultValue, List<String> choices, bool multiChoice,@JsonKey(name: 'sortOrder') int sortOrder
});




}
/// @nodoc
class __$ExtraFieldDefCreateCopyWithImpl<$Res>
    implements _$ExtraFieldDefCreateCopyWith<$Res> {
  __$ExtraFieldDefCreateCopyWithImpl(this._self, this._then);

  final _ExtraFieldDefCreate _self;
  final $Res Function(_ExtraFieldDefCreate) _then;

/// Create a copy of ExtraFieldDefCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entityType = null,Object? name = null,Object? fieldType = null,Object? unit = freezed,Object? defaultValue = freezed,Object? choices = null,Object? multiChoice = null,Object? sortOrder = null,}) {
  return _then(_ExtraFieldDefCreate(
entityType: null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,fieldType: null == fieldType ? _self.fieldType : fieldType // ignore: cast_nullable_to_non_nullable
as String,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,defaultValue: freezed == defaultValue ? _self.defaultValue : defaultValue // ignore: cast_nullable_to_non_nullable
as String?,choices: null == choices ? _self._choices : choices // ignore: cast_nullable_to_non_nullable
as List<String>,multiChoice: null == multiChoice ? _self.multiChoice : multiChoice // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ExtraFieldDefUpdate {

 String get name;@JsonKey(name: 'fieldType') String get fieldType; String? get unit;@JsonKey(name: 'defaultValue') String? get defaultValue; List<String> get choices; bool get multiChoice;@JsonKey(name: 'sortOrder') int get sortOrder;
/// Create a copy of ExtraFieldDefUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExtraFieldDefUpdateCopyWith<ExtraFieldDefUpdate> get copyWith => _$ExtraFieldDefUpdateCopyWithImpl<ExtraFieldDefUpdate>(this as ExtraFieldDefUpdate, _$identity);

  /// Serializes this ExtraFieldDefUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExtraFieldDefUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExtraFieldDefUpdate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.fieldType, _this.fieldType) || other.fieldType == _this.fieldType)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.defaultValue, _this.defaultValue) || other.defaultValue == _this.defaultValue)&&const DeepCollectionEquality().equals(other.choices, _this.choices)&&(identical(other.multiChoice, _this.multiChoice) || other.multiChoice == _this.multiChoice)&&(identical(other.sortOrder, _this.sortOrder) || other.sortOrder == _this.sortOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExtraFieldDefUpdate;
  return Object.hash(runtimeType,_this.name,_this.fieldType,_this.unit,_this.defaultValue,const DeepCollectionEquality().hash(_this.choices),_this.multiChoice,_this.sortOrder);
}

@override
String toString() {
  final _this = this as ExtraFieldDefUpdate;
  return 'ExtraFieldDefUpdate(name: ${_this.name}, fieldType: ${_this.fieldType}, unit: ${_this.unit}, defaultValue: ${_this.defaultValue}, choices: ${_this.choices}, multiChoice: ${_this.multiChoice}, sortOrder: ${_this.sortOrder})';
}


}

/// @nodoc
abstract mixin class $ExtraFieldDefUpdateCopyWith<$Res>  {
  factory $ExtraFieldDefUpdateCopyWith(ExtraFieldDefUpdate value, $Res Function(ExtraFieldDefUpdate) _then) = _$ExtraFieldDefUpdateCopyWithImpl;
@useResult
$Res call({
 String name,@JsonKey(name: 'fieldType') String fieldType, String? unit,@JsonKey(name: 'defaultValue') String? defaultValue, List<String> choices, bool multiChoice,@JsonKey(name: 'sortOrder') int sortOrder
});




}
/// @nodoc
class _$ExtraFieldDefUpdateCopyWithImpl<$Res>
    implements $ExtraFieldDefUpdateCopyWith<$Res> {
  _$ExtraFieldDefUpdateCopyWithImpl(this._self, this._then);

  final ExtraFieldDefUpdate _self;
  final $Res Function(ExtraFieldDefUpdate) _then;

/// Create a copy of ExtraFieldDefUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? fieldType = null,Object? unit = freezed,Object? defaultValue = freezed,Object? choices = null,Object? multiChoice = null,Object? sortOrder = null,}) {
  return _then(ExtraFieldDefUpdate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,fieldType: null == fieldType ? _self.fieldType : fieldType // ignore: cast_nullable_to_non_nullable
as String,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,defaultValue: freezed == defaultValue ? _self.defaultValue : defaultValue // ignore: cast_nullable_to_non_nullable
as String?,choices: null == choices ? _self.choices : choices // ignore: cast_nullable_to_non_nullable
as List<String>,multiChoice: null == multiChoice ? _self.multiChoice : multiChoice // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ExtraFieldDefUpdate].
extension ExtraFieldDefUpdatePatterns on ExtraFieldDefUpdate {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExtraFieldDefUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExtraFieldDefUpdate() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExtraFieldDefUpdate value)  $default,){
final _that = this;
switch (_that) {
case _ExtraFieldDefUpdate():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExtraFieldDefUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _ExtraFieldDefUpdate() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name, @JsonKey(name: 'fieldType')  String fieldType,  String? unit, @JsonKey(name: 'defaultValue')  String? defaultValue,  List<String> choices,  bool multiChoice, @JsonKey(name: 'sortOrder')  int sortOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExtraFieldDefUpdate() when $default != null:
return $default(_that.name,_that.fieldType,_that.unit,_that.defaultValue,_that.choices,_that.multiChoice,_that.sortOrder);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name, @JsonKey(name: 'fieldType')  String fieldType,  String? unit, @JsonKey(name: 'defaultValue')  String? defaultValue,  List<String> choices,  bool multiChoice, @JsonKey(name: 'sortOrder')  int sortOrder)  $default,) {final _that = this;
switch (_that) {
case _ExtraFieldDefUpdate():
return $default(_that.name,_that.fieldType,_that.unit,_that.defaultValue,_that.choices,_that.multiChoice,_that.sortOrder);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name, @JsonKey(name: 'fieldType')  String fieldType,  String? unit, @JsonKey(name: 'defaultValue')  String? defaultValue,  List<String> choices,  bool multiChoice, @JsonKey(name: 'sortOrder')  int sortOrder)?  $default,) {final _that = this;
switch (_that) {
case _ExtraFieldDefUpdate() when $default != null:
return $default(_that.name,_that.fieldType,_that.unit,_that.defaultValue,_that.choices,_that.multiChoice,_that.sortOrder);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExtraFieldDefUpdate implements ExtraFieldDefUpdate {
  const _ExtraFieldDefUpdate({required this.name, @JsonKey(name: 'fieldType') required this.fieldType, this.unit, @JsonKey(name: 'defaultValue') this.defaultValue,  List<String> choices = const <String>[], this.multiChoice = false, @JsonKey(name: 'sortOrder') this.sortOrder = 0}): _choices = choices;
  factory _ExtraFieldDefUpdate.fromJson(Map<String, dynamic> json) => _$ExtraFieldDefUpdateFromJson(json);

@override final  String name;
@override@JsonKey(name: 'fieldType') final  String fieldType;
@override final  String? unit;
@override@JsonKey(name: 'defaultValue') final  String? defaultValue;
 final  List<String> _choices;
@override@JsonKey() List<String> get choices {
  if (_choices is EqualUnmodifiableListView) return _choices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_choices);
}

@override@JsonKey() final  bool multiChoice;
@override@JsonKey(name: 'sortOrder') final  int sortOrder;

/// Create a copy of ExtraFieldDefUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExtraFieldDefUpdateCopyWith<_ExtraFieldDefUpdate> get copyWith => __$ExtraFieldDefUpdateCopyWithImpl<_ExtraFieldDefUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExtraFieldDefUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExtraFieldDefUpdate&&(identical(other.name, name) || other.name == name)&&(identical(other.fieldType, fieldType) || other.fieldType == fieldType)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.defaultValue, defaultValue) || other.defaultValue == defaultValue)&&const DeepCollectionEquality().equals(other.choices, _choices)&&(identical(other.multiChoice, multiChoice) || other.multiChoice == multiChoice)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,fieldType,unit,defaultValue,const DeepCollectionEquality().hash(_choices),multiChoice,sortOrder);
}

@override
String toString() {
    return 'ExtraFieldDefUpdate(name: $name, fieldType: $fieldType, unit: $unit, defaultValue: $defaultValue, choices: $choices, multiChoice: $multiChoice, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class _$ExtraFieldDefUpdateCopyWith<$Res> implements $ExtraFieldDefUpdateCopyWith<$Res> {
  factory _$ExtraFieldDefUpdateCopyWith(_ExtraFieldDefUpdate value, $Res Function(_ExtraFieldDefUpdate) _then) = __$ExtraFieldDefUpdateCopyWithImpl;
@override @useResult
$Res call({
 String name,@JsonKey(name: 'fieldType') String fieldType, String? unit,@JsonKey(name: 'defaultValue') String? defaultValue, List<String> choices, bool multiChoice,@JsonKey(name: 'sortOrder') int sortOrder
});




}
/// @nodoc
class __$ExtraFieldDefUpdateCopyWithImpl<$Res>
    implements _$ExtraFieldDefUpdateCopyWith<$Res> {
  __$ExtraFieldDefUpdateCopyWithImpl(this._self, this._then);

  final _ExtraFieldDefUpdate _self;
  final $Res Function(_ExtraFieldDefUpdate) _then;

/// Create a copy of ExtraFieldDefUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? fieldType = null,Object? unit = freezed,Object? defaultValue = freezed,Object? choices = null,Object? multiChoice = null,Object? sortOrder = null,}) {
  return _then(_ExtraFieldDefUpdate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,fieldType: null == fieldType ? _self.fieldType : fieldType // ignore: cast_nullable_to_non_nullable
as String,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,defaultValue: freezed == defaultValue ? _self.defaultValue : defaultValue // ignore: cast_nullable_to_non_nullable
as String?,choices: null == choices ? _self._choices : choices // ignore: cast_nullable_to_non_nullable
as List<String>,multiChoice: null == multiChoice ? _self.multiChoice : multiChoice // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ExtraFieldDefOut {

 String get id;@JsonKey(name: 'entityType') String get entityType; String get name;@JsonKey(name: 'fieldType') String get fieldType; String? get unit;@JsonKey(name: 'defaultValue') String? get defaultValue; List<String> get choices; bool get multiChoice;@JsonKey(name: 'sortOrder') int get sortOrder;@JsonKey(name: 'createdAt') DateTime get createdAt;@JsonKey(name: 'updatedAt') DateTime get updatedAt;
/// Create a copy of ExtraFieldDefOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExtraFieldDefOutCopyWith<ExtraFieldDefOut> get copyWith => _$ExtraFieldDefOutCopyWithImpl<ExtraFieldDefOut>(this as ExtraFieldDefOut, _$identity);

  /// Serializes this ExtraFieldDefOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExtraFieldDefOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExtraFieldDefOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.entityType, _this.entityType) || other.entityType == _this.entityType)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.fieldType, _this.fieldType) || other.fieldType == _this.fieldType)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.defaultValue, _this.defaultValue) || other.defaultValue == _this.defaultValue)&&const DeepCollectionEquality().equals(other.choices, _this.choices)&&(identical(other.multiChoice, _this.multiChoice) || other.multiChoice == _this.multiChoice)&&(identical(other.sortOrder, _this.sortOrder) || other.sortOrder == _this.sortOrder)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExtraFieldDefOut;
  return Object.hash(runtimeType,_this.id,_this.entityType,_this.name,_this.fieldType,_this.unit,_this.defaultValue,const DeepCollectionEquality().hash(_this.choices),_this.multiChoice,_this.sortOrder,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as ExtraFieldDefOut;
  return 'ExtraFieldDefOut(id: ${_this.id}, entityType: ${_this.entityType}, name: ${_this.name}, fieldType: ${_this.fieldType}, unit: ${_this.unit}, defaultValue: ${_this.defaultValue}, choices: ${_this.choices}, multiChoice: ${_this.multiChoice}, sortOrder: ${_this.sortOrder}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $ExtraFieldDefOutCopyWith<$Res>  {
  factory $ExtraFieldDefOutCopyWith(ExtraFieldDefOut value, $Res Function(ExtraFieldDefOut) _then) = _$ExtraFieldDefOutCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'entityType') String entityType, String name,@JsonKey(name: 'fieldType') String fieldType, String? unit,@JsonKey(name: 'defaultValue') String? defaultValue, List<String> choices, bool multiChoice,@JsonKey(name: 'sortOrder') int sortOrder,@JsonKey(name: 'createdAt') DateTime createdAt,@JsonKey(name: 'updatedAt') DateTime updatedAt
});




}
/// @nodoc
class _$ExtraFieldDefOutCopyWithImpl<$Res>
    implements $ExtraFieldDefOutCopyWith<$Res> {
  _$ExtraFieldDefOutCopyWithImpl(this._self, this._then);

  final ExtraFieldDefOut _self;
  final $Res Function(ExtraFieldDefOut) _then;

/// Create a copy of ExtraFieldDefOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? entityType = null,Object? name = null,Object? fieldType = null,Object? unit = freezed,Object? defaultValue = freezed,Object? choices = null,Object? multiChoice = null,Object? sortOrder = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(ExtraFieldDefOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,entityType: null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,fieldType: null == fieldType ? _self.fieldType : fieldType // ignore: cast_nullable_to_non_nullable
as String,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,defaultValue: freezed == defaultValue ? _self.defaultValue : defaultValue // ignore: cast_nullable_to_non_nullable
as String?,choices: null == choices ? _self.choices : choices // ignore: cast_nullable_to_non_nullable
as List<String>,multiChoice: null == multiChoice ? _self.multiChoice : multiChoice // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ExtraFieldDefOut].
extension ExtraFieldDefOutPatterns on ExtraFieldDefOut {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExtraFieldDefOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExtraFieldDefOut() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExtraFieldDefOut value)  $default,){
final _that = this;
switch (_that) {
case _ExtraFieldDefOut():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExtraFieldDefOut value)?  $default,){
final _that = this;
switch (_that) {
case _ExtraFieldDefOut() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'entityType')  String entityType,  String name, @JsonKey(name: 'fieldType')  String fieldType,  String? unit, @JsonKey(name: 'defaultValue')  String? defaultValue,  List<String> choices,  bool multiChoice, @JsonKey(name: 'sortOrder')  int sortOrder, @JsonKey(name: 'createdAt')  DateTime createdAt, @JsonKey(name: 'updatedAt')  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExtraFieldDefOut() when $default != null:
return $default(_that.id,_that.entityType,_that.name,_that.fieldType,_that.unit,_that.defaultValue,_that.choices,_that.multiChoice,_that.sortOrder,_that.createdAt,_that.updatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'entityType')  String entityType,  String name, @JsonKey(name: 'fieldType')  String fieldType,  String? unit, @JsonKey(name: 'defaultValue')  String? defaultValue,  List<String> choices,  bool multiChoice, @JsonKey(name: 'sortOrder')  int sortOrder, @JsonKey(name: 'createdAt')  DateTime createdAt, @JsonKey(name: 'updatedAt')  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _ExtraFieldDefOut():
return $default(_that.id,_that.entityType,_that.name,_that.fieldType,_that.unit,_that.defaultValue,_that.choices,_that.multiChoice,_that.sortOrder,_that.createdAt,_that.updatedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'entityType')  String entityType,  String name, @JsonKey(name: 'fieldType')  String fieldType,  String? unit, @JsonKey(name: 'defaultValue')  String? defaultValue,  List<String> choices,  bool multiChoice, @JsonKey(name: 'sortOrder')  int sortOrder, @JsonKey(name: 'createdAt')  DateTime createdAt, @JsonKey(name: 'updatedAt')  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _ExtraFieldDefOut() when $default != null:
return $default(_that.id,_that.entityType,_that.name,_that.fieldType,_that.unit,_that.defaultValue,_that.choices,_that.multiChoice,_that.sortOrder,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExtraFieldDefOut implements ExtraFieldDefOut {
  const _ExtraFieldDefOut({required this.id, @JsonKey(name: 'entityType') required this.entityType, required this.name, @JsonKey(name: 'fieldType') required this.fieldType, this.unit, @JsonKey(name: 'defaultValue') this.defaultValue,  List<String> choices = const <String>[], this.multiChoice = false, @JsonKey(name: 'sortOrder') this.sortOrder = 0, @JsonKey(name: 'createdAt') required this.createdAt, @JsonKey(name: 'updatedAt') required this.updatedAt}): _choices = choices;
  factory _ExtraFieldDefOut.fromJson(Map<String, dynamic> json) => _$ExtraFieldDefOutFromJson(json);

@override final  String id;
@override@JsonKey(name: 'entityType') final  String entityType;
@override final  String name;
@override@JsonKey(name: 'fieldType') final  String fieldType;
@override final  String? unit;
@override@JsonKey(name: 'defaultValue') final  String? defaultValue;
 final  List<String> _choices;
@override@JsonKey() List<String> get choices {
  if (_choices is EqualUnmodifiableListView) return _choices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_choices);
}

@override@JsonKey() final  bool multiChoice;
@override@JsonKey(name: 'sortOrder') final  int sortOrder;
@override@JsonKey(name: 'createdAt') final  DateTime createdAt;
@override@JsonKey(name: 'updatedAt') final  DateTime updatedAt;

/// Create a copy of ExtraFieldDefOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExtraFieldDefOutCopyWith<_ExtraFieldDefOut> get copyWith => __$ExtraFieldDefOutCopyWithImpl<_ExtraFieldDefOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExtraFieldDefOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExtraFieldDefOut&&(identical(other.id, id) || other.id == id)&&(identical(other.entityType, entityType) || other.entityType == entityType)&&(identical(other.name, name) || other.name == name)&&(identical(other.fieldType, fieldType) || other.fieldType == fieldType)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.defaultValue, defaultValue) || other.defaultValue == defaultValue)&&const DeepCollectionEquality().equals(other.choices, _choices)&&(identical(other.multiChoice, multiChoice) || other.multiChoice == multiChoice)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,entityType,name,fieldType,unit,defaultValue,const DeepCollectionEquality().hash(_choices),multiChoice,sortOrder,createdAt,updatedAt);
}

@override
String toString() {
    return 'ExtraFieldDefOut(id: $id, entityType: $entityType, name: $name, fieldType: $fieldType, unit: $unit, defaultValue: $defaultValue, choices: $choices, multiChoice: $multiChoice, sortOrder: $sortOrder, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$ExtraFieldDefOutCopyWith<$Res> implements $ExtraFieldDefOutCopyWith<$Res> {
  factory _$ExtraFieldDefOutCopyWith(_ExtraFieldDefOut value, $Res Function(_ExtraFieldDefOut) _then) = __$ExtraFieldDefOutCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'entityType') String entityType, String name,@JsonKey(name: 'fieldType') String fieldType, String? unit,@JsonKey(name: 'defaultValue') String? defaultValue, List<String> choices, bool multiChoice,@JsonKey(name: 'sortOrder') int sortOrder,@JsonKey(name: 'createdAt') DateTime createdAt,@JsonKey(name: 'updatedAt') DateTime updatedAt
});




}
/// @nodoc
class __$ExtraFieldDefOutCopyWithImpl<$Res>
    implements _$ExtraFieldDefOutCopyWith<$Res> {
  __$ExtraFieldDefOutCopyWithImpl(this._self, this._then);

  final _ExtraFieldDefOut _self;
  final $Res Function(_ExtraFieldDefOut) _then;

/// Create a copy of ExtraFieldDefOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? entityType = null,Object? name = null,Object? fieldType = null,Object? unit = freezed,Object? defaultValue = freezed,Object? choices = null,Object? multiChoice = null,Object? sortOrder = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_ExtraFieldDefOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,entityType: null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,fieldType: null == fieldType ? _self.fieldType : fieldType // ignore: cast_nullable_to_non_nullable
as String,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,defaultValue: freezed == defaultValue ? _self.defaultValue : defaultValue // ignore: cast_nullable_to_non_nullable
as String?,choices: null == choices ? _self._choices : choices // ignore: cast_nullable_to_non_nullable
as List<String>,multiChoice: null == multiChoice ? _self.multiChoice : multiChoice // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$LabelPresetCreate {

 String get name; PaperSize get paperSize; double? get widthMm; double? get heightMm; int get columns; int get rows; double get marginTopMm; double get marginRightMm; double get marginBottomMm; double get marginLeftMm; int get perItemCopies; String get template; QRDisplayMode get qrDisplayMode;
/// Create a copy of LabelPresetCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LabelPresetCreateCopyWith<LabelPresetCreate> get copyWith => _$LabelPresetCreateCopyWithImpl<LabelPresetCreate>(this as LabelPresetCreate, _$identity);

  /// Serializes this LabelPresetCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LabelPresetCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LabelPresetCreate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.paperSize, _this.paperSize) || other.paperSize == _this.paperSize)&&(identical(other.widthMm, _this.widthMm) || other.widthMm == _this.widthMm)&&(identical(other.heightMm, _this.heightMm) || other.heightMm == _this.heightMm)&&(identical(other.columns, _this.columns) || other.columns == _this.columns)&&(identical(other.rows, _this.rows) || other.rows == _this.rows)&&(identical(other.marginTopMm, _this.marginTopMm) || other.marginTopMm == _this.marginTopMm)&&(identical(other.marginRightMm, _this.marginRightMm) || other.marginRightMm == _this.marginRightMm)&&(identical(other.marginBottomMm, _this.marginBottomMm) || other.marginBottomMm == _this.marginBottomMm)&&(identical(other.marginLeftMm, _this.marginLeftMm) || other.marginLeftMm == _this.marginLeftMm)&&(identical(other.perItemCopies, _this.perItemCopies) || other.perItemCopies == _this.perItemCopies)&&(identical(other.template, _this.template) || other.template == _this.template)&&(identical(other.qrDisplayMode, _this.qrDisplayMode) || other.qrDisplayMode == _this.qrDisplayMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LabelPresetCreate;
  return Object.hash(runtimeType,_this.name,_this.paperSize,_this.widthMm,_this.heightMm,_this.columns,_this.rows,_this.marginTopMm,_this.marginRightMm,_this.marginBottomMm,_this.marginLeftMm,_this.perItemCopies,_this.template,_this.qrDisplayMode);
}

@override
String toString() {
  final _this = this as LabelPresetCreate;
  return 'LabelPresetCreate(name: ${_this.name}, paperSize: ${_this.paperSize}, widthMm: ${_this.widthMm}, heightMm: ${_this.heightMm}, columns: ${_this.columns}, rows: ${_this.rows}, marginTopMm: ${_this.marginTopMm}, marginRightMm: ${_this.marginRightMm}, marginBottomMm: ${_this.marginBottomMm}, marginLeftMm: ${_this.marginLeftMm}, perItemCopies: ${_this.perItemCopies}, template: ${_this.template}, qrDisplayMode: ${_this.qrDisplayMode})';
}


}

/// @nodoc
abstract mixin class $LabelPresetCreateCopyWith<$Res>  {
  factory $LabelPresetCreateCopyWith(LabelPresetCreate value, $Res Function(LabelPresetCreate) _then) = _$LabelPresetCreateCopyWithImpl;
@useResult
$Res call({
 String name, PaperSize paperSize, double? widthMm, double? heightMm, int columns, int rows, double marginTopMm, double marginRightMm, double marginBottomMm, double marginLeftMm, int perItemCopies, String template, QRDisplayMode qrDisplayMode
});




}
/// @nodoc
class _$LabelPresetCreateCopyWithImpl<$Res>
    implements $LabelPresetCreateCopyWith<$Res> {
  _$LabelPresetCreateCopyWithImpl(this._self, this._then);

  final LabelPresetCreate _self;
  final $Res Function(LabelPresetCreate) _then;

/// Create a copy of LabelPresetCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? paperSize = null,Object? widthMm = freezed,Object? heightMm = freezed,Object? columns = null,Object? rows = null,Object? marginTopMm = null,Object? marginRightMm = null,Object? marginBottomMm = null,Object? marginLeftMm = null,Object? perItemCopies = null,Object? template = null,Object? qrDisplayMode = null,}) {
  return _then(LabelPresetCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,paperSize: null == paperSize ? _self.paperSize : paperSize // ignore: cast_nullable_to_non_nullable
as PaperSize,widthMm: freezed == widthMm ? _self.widthMm : widthMm // ignore: cast_nullable_to_non_nullable
as double?,heightMm: freezed == heightMm ? _self.heightMm : heightMm // ignore: cast_nullable_to_non_nullable
as double?,columns: null == columns ? _self.columns : columns // ignore: cast_nullable_to_non_nullable
as int,rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as int,marginTopMm: null == marginTopMm ? _self.marginTopMm : marginTopMm // ignore: cast_nullable_to_non_nullable
as double,marginRightMm: null == marginRightMm ? _self.marginRightMm : marginRightMm // ignore: cast_nullable_to_non_nullable
as double,marginBottomMm: null == marginBottomMm ? _self.marginBottomMm : marginBottomMm // ignore: cast_nullable_to_non_nullable
as double,marginLeftMm: null == marginLeftMm ? _self.marginLeftMm : marginLeftMm // ignore: cast_nullable_to_non_nullable
as double,perItemCopies: null == perItemCopies ? _self.perItemCopies : perItemCopies // ignore: cast_nullable_to_non_nullable
as int,template: null == template ? _self.template : template // ignore: cast_nullable_to_non_nullable
as String,qrDisplayMode: null == qrDisplayMode ? _self.qrDisplayMode : qrDisplayMode // ignore: cast_nullable_to_non_nullable
as QRDisplayMode,
  ));
}

}


/// Adds pattern-matching-related methods to [LabelPresetCreate].
extension LabelPresetCreatePatterns on LabelPresetCreate {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LabelPresetCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LabelPresetCreate() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LabelPresetCreate value)  $default,){
final _that = this;
switch (_that) {
case _LabelPresetCreate():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LabelPresetCreate value)?  $default,){
final _that = this;
switch (_that) {
case _LabelPresetCreate() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  PaperSize paperSize,  double? widthMm,  double? heightMm,  int columns,  int rows,  double marginTopMm,  double marginRightMm,  double marginBottomMm,  double marginLeftMm,  int perItemCopies,  String template,  QRDisplayMode qrDisplayMode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LabelPresetCreate() when $default != null:
return $default(_that.name,_that.paperSize,_that.widthMm,_that.heightMm,_that.columns,_that.rows,_that.marginTopMm,_that.marginRightMm,_that.marginBottomMm,_that.marginLeftMm,_that.perItemCopies,_that.template,_that.qrDisplayMode);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  PaperSize paperSize,  double? widthMm,  double? heightMm,  int columns,  int rows,  double marginTopMm,  double marginRightMm,  double marginBottomMm,  double marginLeftMm,  int perItemCopies,  String template,  QRDisplayMode qrDisplayMode)  $default,) {final _that = this;
switch (_that) {
case _LabelPresetCreate():
return $default(_that.name,_that.paperSize,_that.widthMm,_that.heightMm,_that.columns,_that.rows,_that.marginTopMm,_that.marginRightMm,_that.marginBottomMm,_that.marginLeftMm,_that.perItemCopies,_that.template,_that.qrDisplayMode);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  PaperSize paperSize,  double? widthMm,  double? heightMm,  int columns,  int rows,  double marginTopMm,  double marginRightMm,  double marginBottomMm,  double marginLeftMm,  int perItemCopies,  String template,  QRDisplayMode qrDisplayMode)?  $default,) {final _that = this;
switch (_that) {
case _LabelPresetCreate() when $default != null:
return $default(_that.name,_that.paperSize,_that.widthMm,_that.heightMm,_that.columns,_that.rows,_that.marginTopMm,_that.marginRightMm,_that.marginBottomMm,_that.marginLeftMm,_that.perItemCopies,_that.template,_that.qrDisplayMode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LabelPresetCreate implements LabelPresetCreate {
  const _LabelPresetCreate({required this.name, this.paperSize = PaperSize.a4, this.widthMm, this.heightMm, this.columns = 1, this.rows = 8, this.marginTopMm = 5.0, this.marginRightMm = 5.0, this.marginBottomMm = 5.0, this.marginLeftMm = 5.0, this.perItemCopies = 1, this.template = 'default', this.qrDisplayMode = QRDisplayMode.both});
  factory _LabelPresetCreate.fromJson(Map<String, dynamic> json) => _$LabelPresetCreateFromJson(json);

@override final  String name;
@override@JsonKey() final  PaperSize paperSize;
@override final  double? widthMm;
@override final  double? heightMm;
@override@JsonKey() final  int columns;
@override@JsonKey() final  int rows;
@override@JsonKey() final  double marginTopMm;
@override@JsonKey() final  double marginRightMm;
@override@JsonKey() final  double marginBottomMm;
@override@JsonKey() final  double marginLeftMm;
@override@JsonKey() final  int perItemCopies;
@override@JsonKey() final  String template;
@override@JsonKey() final  QRDisplayMode qrDisplayMode;

/// Create a copy of LabelPresetCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LabelPresetCreateCopyWith<_LabelPresetCreate> get copyWith => __$LabelPresetCreateCopyWithImpl<_LabelPresetCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LabelPresetCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LabelPresetCreate&&(identical(other.name, name) || other.name == name)&&(identical(other.paperSize, paperSize) || other.paperSize == paperSize)&&(identical(other.widthMm, widthMm) || other.widthMm == widthMm)&&(identical(other.heightMm, heightMm) || other.heightMm == heightMm)&&(identical(other.columns, columns) || other.columns == columns)&&(identical(other.rows, rows) || other.rows == rows)&&(identical(other.marginTopMm, marginTopMm) || other.marginTopMm == marginTopMm)&&(identical(other.marginRightMm, marginRightMm) || other.marginRightMm == marginRightMm)&&(identical(other.marginBottomMm, marginBottomMm) || other.marginBottomMm == marginBottomMm)&&(identical(other.marginLeftMm, marginLeftMm) || other.marginLeftMm == marginLeftMm)&&(identical(other.perItemCopies, perItemCopies) || other.perItemCopies == perItemCopies)&&(identical(other.template, template) || other.template == template)&&(identical(other.qrDisplayMode, qrDisplayMode) || other.qrDisplayMode == qrDisplayMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,paperSize,widthMm,heightMm,columns,rows,marginTopMm,marginRightMm,marginBottomMm,marginLeftMm,perItemCopies,template,qrDisplayMode);
}

@override
String toString() {
    return 'LabelPresetCreate(name: $name, paperSize: $paperSize, widthMm: $widthMm, heightMm: $heightMm, columns: $columns, rows: $rows, marginTopMm: $marginTopMm, marginRightMm: $marginRightMm, marginBottomMm: $marginBottomMm, marginLeftMm: $marginLeftMm, perItemCopies: $perItemCopies, template: $template, qrDisplayMode: $qrDisplayMode)';
}


}

/// @nodoc
abstract mixin class _$LabelPresetCreateCopyWith<$Res> implements $LabelPresetCreateCopyWith<$Res> {
  factory _$LabelPresetCreateCopyWith(_LabelPresetCreate value, $Res Function(_LabelPresetCreate) _then) = __$LabelPresetCreateCopyWithImpl;
@override @useResult
$Res call({
 String name, PaperSize paperSize, double? widthMm, double? heightMm, int columns, int rows, double marginTopMm, double marginRightMm, double marginBottomMm, double marginLeftMm, int perItemCopies, String template, QRDisplayMode qrDisplayMode
});




}
/// @nodoc
class __$LabelPresetCreateCopyWithImpl<$Res>
    implements _$LabelPresetCreateCopyWith<$Res> {
  __$LabelPresetCreateCopyWithImpl(this._self, this._then);

  final _LabelPresetCreate _self;
  final $Res Function(_LabelPresetCreate) _then;

/// Create a copy of LabelPresetCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? paperSize = null,Object? widthMm = freezed,Object? heightMm = freezed,Object? columns = null,Object? rows = null,Object? marginTopMm = null,Object? marginRightMm = null,Object? marginBottomMm = null,Object? marginLeftMm = null,Object? perItemCopies = null,Object? template = null,Object? qrDisplayMode = null,}) {
  return _then(_LabelPresetCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,paperSize: null == paperSize ? _self.paperSize : paperSize // ignore: cast_nullable_to_non_nullable
as PaperSize,widthMm: freezed == widthMm ? _self.widthMm : widthMm // ignore: cast_nullable_to_non_nullable
as double?,heightMm: freezed == heightMm ? _self.heightMm : heightMm // ignore: cast_nullable_to_non_nullable
as double?,columns: null == columns ? _self.columns : columns // ignore: cast_nullable_to_non_nullable
as int,rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as int,marginTopMm: null == marginTopMm ? _self.marginTopMm : marginTopMm // ignore: cast_nullable_to_non_nullable
as double,marginRightMm: null == marginRightMm ? _self.marginRightMm : marginRightMm // ignore: cast_nullable_to_non_nullable
as double,marginBottomMm: null == marginBottomMm ? _self.marginBottomMm : marginBottomMm // ignore: cast_nullable_to_non_nullable
as double,marginLeftMm: null == marginLeftMm ? _self.marginLeftMm : marginLeftMm // ignore: cast_nullable_to_non_nullable
as double,perItemCopies: null == perItemCopies ? _self.perItemCopies : perItemCopies // ignore: cast_nullable_to_non_nullable
as int,template: null == template ? _self.template : template // ignore: cast_nullable_to_non_nullable
as String,qrDisplayMode: null == qrDisplayMode ? _self.qrDisplayMode : qrDisplayMode // ignore: cast_nullable_to_non_nullable
as QRDisplayMode,
  ));
}


}


/// @nodoc
mixin _$LabelPresetUpdate {

 String get name; PaperSize get paperSize; double? get widthMm; double? get heightMm; int get columns; int get rows; double get marginTopMm; double get marginRightMm; double get marginBottomMm; double get marginLeftMm; int get perItemCopies; String get template; QRDisplayMode get qrDisplayMode;
/// Create a copy of LabelPresetUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LabelPresetUpdateCopyWith<LabelPresetUpdate> get copyWith => _$LabelPresetUpdateCopyWithImpl<LabelPresetUpdate>(this as LabelPresetUpdate, _$identity);

  /// Serializes this LabelPresetUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LabelPresetUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LabelPresetUpdate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.paperSize, _this.paperSize) || other.paperSize == _this.paperSize)&&(identical(other.widthMm, _this.widthMm) || other.widthMm == _this.widthMm)&&(identical(other.heightMm, _this.heightMm) || other.heightMm == _this.heightMm)&&(identical(other.columns, _this.columns) || other.columns == _this.columns)&&(identical(other.rows, _this.rows) || other.rows == _this.rows)&&(identical(other.marginTopMm, _this.marginTopMm) || other.marginTopMm == _this.marginTopMm)&&(identical(other.marginRightMm, _this.marginRightMm) || other.marginRightMm == _this.marginRightMm)&&(identical(other.marginBottomMm, _this.marginBottomMm) || other.marginBottomMm == _this.marginBottomMm)&&(identical(other.marginLeftMm, _this.marginLeftMm) || other.marginLeftMm == _this.marginLeftMm)&&(identical(other.perItemCopies, _this.perItemCopies) || other.perItemCopies == _this.perItemCopies)&&(identical(other.template, _this.template) || other.template == _this.template)&&(identical(other.qrDisplayMode, _this.qrDisplayMode) || other.qrDisplayMode == _this.qrDisplayMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LabelPresetUpdate;
  return Object.hash(runtimeType,_this.name,_this.paperSize,_this.widthMm,_this.heightMm,_this.columns,_this.rows,_this.marginTopMm,_this.marginRightMm,_this.marginBottomMm,_this.marginLeftMm,_this.perItemCopies,_this.template,_this.qrDisplayMode);
}

@override
String toString() {
  final _this = this as LabelPresetUpdate;
  return 'LabelPresetUpdate(name: ${_this.name}, paperSize: ${_this.paperSize}, widthMm: ${_this.widthMm}, heightMm: ${_this.heightMm}, columns: ${_this.columns}, rows: ${_this.rows}, marginTopMm: ${_this.marginTopMm}, marginRightMm: ${_this.marginRightMm}, marginBottomMm: ${_this.marginBottomMm}, marginLeftMm: ${_this.marginLeftMm}, perItemCopies: ${_this.perItemCopies}, template: ${_this.template}, qrDisplayMode: ${_this.qrDisplayMode})';
}


}

/// @nodoc
abstract mixin class $LabelPresetUpdateCopyWith<$Res>  {
  factory $LabelPresetUpdateCopyWith(LabelPresetUpdate value, $Res Function(LabelPresetUpdate) _then) = _$LabelPresetUpdateCopyWithImpl;
@useResult
$Res call({
 String name, PaperSize paperSize, double? widthMm, double? heightMm, int columns, int rows, double marginTopMm, double marginRightMm, double marginBottomMm, double marginLeftMm, int perItemCopies, String template, QRDisplayMode qrDisplayMode
});




}
/// @nodoc
class _$LabelPresetUpdateCopyWithImpl<$Res>
    implements $LabelPresetUpdateCopyWith<$Res> {
  _$LabelPresetUpdateCopyWithImpl(this._self, this._then);

  final LabelPresetUpdate _self;
  final $Res Function(LabelPresetUpdate) _then;

/// Create a copy of LabelPresetUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? paperSize = null,Object? widthMm = freezed,Object? heightMm = freezed,Object? columns = null,Object? rows = null,Object? marginTopMm = null,Object? marginRightMm = null,Object? marginBottomMm = null,Object? marginLeftMm = null,Object? perItemCopies = null,Object? template = null,Object? qrDisplayMode = null,}) {
  return _then(LabelPresetUpdate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,paperSize: null == paperSize ? _self.paperSize : paperSize // ignore: cast_nullable_to_non_nullable
as PaperSize,widthMm: freezed == widthMm ? _self.widthMm : widthMm // ignore: cast_nullable_to_non_nullable
as double?,heightMm: freezed == heightMm ? _self.heightMm : heightMm // ignore: cast_nullable_to_non_nullable
as double?,columns: null == columns ? _self.columns : columns // ignore: cast_nullable_to_non_nullable
as int,rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as int,marginTopMm: null == marginTopMm ? _self.marginTopMm : marginTopMm // ignore: cast_nullable_to_non_nullable
as double,marginRightMm: null == marginRightMm ? _self.marginRightMm : marginRightMm // ignore: cast_nullable_to_non_nullable
as double,marginBottomMm: null == marginBottomMm ? _self.marginBottomMm : marginBottomMm // ignore: cast_nullable_to_non_nullable
as double,marginLeftMm: null == marginLeftMm ? _self.marginLeftMm : marginLeftMm // ignore: cast_nullable_to_non_nullable
as double,perItemCopies: null == perItemCopies ? _self.perItemCopies : perItemCopies // ignore: cast_nullable_to_non_nullable
as int,template: null == template ? _self.template : template // ignore: cast_nullable_to_non_nullable
as String,qrDisplayMode: null == qrDisplayMode ? _self.qrDisplayMode : qrDisplayMode // ignore: cast_nullable_to_non_nullable
as QRDisplayMode,
  ));
}

}


/// Adds pattern-matching-related methods to [LabelPresetUpdate].
extension LabelPresetUpdatePatterns on LabelPresetUpdate {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LabelPresetUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LabelPresetUpdate() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LabelPresetUpdate value)  $default,){
final _that = this;
switch (_that) {
case _LabelPresetUpdate():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LabelPresetUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _LabelPresetUpdate() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  PaperSize paperSize,  double? widthMm,  double? heightMm,  int columns,  int rows,  double marginTopMm,  double marginRightMm,  double marginBottomMm,  double marginLeftMm,  int perItemCopies,  String template,  QRDisplayMode qrDisplayMode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LabelPresetUpdate() when $default != null:
return $default(_that.name,_that.paperSize,_that.widthMm,_that.heightMm,_that.columns,_that.rows,_that.marginTopMm,_that.marginRightMm,_that.marginBottomMm,_that.marginLeftMm,_that.perItemCopies,_that.template,_that.qrDisplayMode);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  PaperSize paperSize,  double? widthMm,  double? heightMm,  int columns,  int rows,  double marginTopMm,  double marginRightMm,  double marginBottomMm,  double marginLeftMm,  int perItemCopies,  String template,  QRDisplayMode qrDisplayMode)  $default,) {final _that = this;
switch (_that) {
case _LabelPresetUpdate():
return $default(_that.name,_that.paperSize,_that.widthMm,_that.heightMm,_that.columns,_that.rows,_that.marginTopMm,_that.marginRightMm,_that.marginBottomMm,_that.marginLeftMm,_that.perItemCopies,_that.template,_that.qrDisplayMode);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  PaperSize paperSize,  double? widthMm,  double? heightMm,  int columns,  int rows,  double marginTopMm,  double marginRightMm,  double marginBottomMm,  double marginLeftMm,  int perItemCopies,  String template,  QRDisplayMode qrDisplayMode)?  $default,) {final _that = this;
switch (_that) {
case _LabelPresetUpdate() when $default != null:
return $default(_that.name,_that.paperSize,_that.widthMm,_that.heightMm,_that.columns,_that.rows,_that.marginTopMm,_that.marginRightMm,_that.marginBottomMm,_that.marginLeftMm,_that.perItemCopies,_that.template,_that.qrDisplayMode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LabelPresetUpdate implements LabelPresetUpdate {
  const _LabelPresetUpdate({required this.name, this.paperSize = PaperSize.a4, this.widthMm, this.heightMm, this.columns = 1, this.rows = 8, this.marginTopMm = 5.0, this.marginRightMm = 5.0, this.marginBottomMm = 5.0, this.marginLeftMm = 5.0, this.perItemCopies = 1, this.template = 'default', this.qrDisplayMode = QRDisplayMode.both});
  factory _LabelPresetUpdate.fromJson(Map<String, dynamic> json) => _$LabelPresetUpdateFromJson(json);

@override final  String name;
@override@JsonKey() final  PaperSize paperSize;
@override final  double? widthMm;
@override final  double? heightMm;
@override@JsonKey() final  int columns;
@override@JsonKey() final  int rows;
@override@JsonKey() final  double marginTopMm;
@override@JsonKey() final  double marginRightMm;
@override@JsonKey() final  double marginBottomMm;
@override@JsonKey() final  double marginLeftMm;
@override@JsonKey() final  int perItemCopies;
@override@JsonKey() final  String template;
@override@JsonKey() final  QRDisplayMode qrDisplayMode;

/// Create a copy of LabelPresetUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LabelPresetUpdateCopyWith<_LabelPresetUpdate> get copyWith => __$LabelPresetUpdateCopyWithImpl<_LabelPresetUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LabelPresetUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LabelPresetUpdate&&(identical(other.name, name) || other.name == name)&&(identical(other.paperSize, paperSize) || other.paperSize == paperSize)&&(identical(other.widthMm, widthMm) || other.widthMm == widthMm)&&(identical(other.heightMm, heightMm) || other.heightMm == heightMm)&&(identical(other.columns, columns) || other.columns == columns)&&(identical(other.rows, rows) || other.rows == rows)&&(identical(other.marginTopMm, marginTopMm) || other.marginTopMm == marginTopMm)&&(identical(other.marginRightMm, marginRightMm) || other.marginRightMm == marginRightMm)&&(identical(other.marginBottomMm, marginBottomMm) || other.marginBottomMm == marginBottomMm)&&(identical(other.marginLeftMm, marginLeftMm) || other.marginLeftMm == marginLeftMm)&&(identical(other.perItemCopies, perItemCopies) || other.perItemCopies == perItemCopies)&&(identical(other.template, template) || other.template == template)&&(identical(other.qrDisplayMode, qrDisplayMode) || other.qrDisplayMode == qrDisplayMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,paperSize,widthMm,heightMm,columns,rows,marginTopMm,marginRightMm,marginBottomMm,marginLeftMm,perItemCopies,template,qrDisplayMode);
}

@override
String toString() {
    return 'LabelPresetUpdate(name: $name, paperSize: $paperSize, widthMm: $widthMm, heightMm: $heightMm, columns: $columns, rows: $rows, marginTopMm: $marginTopMm, marginRightMm: $marginRightMm, marginBottomMm: $marginBottomMm, marginLeftMm: $marginLeftMm, perItemCopies: $perItemCopies, template: $template, qrDisplayMode: $qrDisplayMode)';
}


}

/// @nodoc
abstract mixin class _$LabelPresetUpdateCopyWith<$Res> implements $LabelPresetUpdateCopyWith<$Res> {
  factory _$LabelPresetUpdateCopyWith(_LabelPresetUpdate value, $Res Function(_LabelPresetUpdate) _then) = __$LabelPresetUpdateCopyWithImpl;
@override @useResult
$Res call({
 String name, PaperSize paperSize, double? widthMm, double? heightMm, int columns, int rows, double marginTopMm, double marginRightMm, double marginBottomMm, double marginLeftMm, int perItemCopies, String template, QRDisplayMode qrDisplayMode
});




}
/// @nodoc
class __$LabelPresetUpdateCopyWithImpl<$Res>
    implements _$LabelPresetUpdateCopyWith<$Res> {
  __$LabelPresetUpdateCopyWithImpl(this._self, this._then);

  final _LabelPresetUpdate _self;
  final $Res Function(_LabelPresetUpdate) _then;

/// Create a copy of LabelPresetUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? paperSize = null,Object? widthMm = freezed,Object? heightMm = freezed,Object? columns = null,Object? rows = null,Object? marginTopMm = null,Object? marginRightMm = null,Object? marginBottomMm = null,Object? marginLeftMm = null,Object? perItemCopies = null,Object? template = null,Object? qrDisplayMode = null,}) {
  return _then(_LabelPresetUpdate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,paperSize: null == paperSize ? _self.paperSize : paperSize // ignore: cast_nullable_to_non_nullable
as PaperSize,widthMm: freezed == widthMm ? _self.widthMm : widthMm // ignore: cast_nullable_to_non_nullable
as double?,heightMm: freezed == heightMm ? _self.heightMm : heightMm // ignore: cast_nullable_to_non_nullable
as double?,columns: null == columns ? _self.columns : columns // ignore: cast_nullable_to_non_nullable
as int,rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as int,marginTopMm: null == marginTopMm ? _self.marginTopMm : marginTopMm // ignore: cast_nullable_to_non_nullable
as double,marginRightMm: null == marginRightMm ? _self.marginRightMm : marginRightMm // ignore: cast_nullable_to_non_nullable
as double,marginBottomMm: null == marginBottomMm ? _self.marginBottomMm : marginBottomMm // ignore: cast_nullable_to_non_nullable
as double,marginLeftMm: null == marginLeftMm ? _self.marginLeftMm : marginLeftMm // ignore: cast_nullable_to_non_nullable
as double,perItemCopies: null == perItemCopies ? _self.perItemCopies : perItemCopies // ignore: cast_nullable_to_non_nullable
as int,template: null == template ? _self.template : template // ignore: cast_nullable_to_non_nullable
as String,qrDisplayMode: null == qrDisplayMode ? _self.qrDisplayMode : qrDisplayMode // ignore: cast_nullable_to_non_nullable
as QRDisplayMode,
  ));
}


}


/// @nodoc
mixin _$LabelPreset {

 String get id; String get name; PaperSize get paperSize; double? get widthMm; double? get heightMm; int get columns; int get rows; double get marginTopMm; double get marginRightMm; double get marginBottomMm; double get marginLeftMm; int get perItemCopies; String get template; QRDisplayMode get qrDisplayMode; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of LabelPreset
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LabelPresetCopyWith<LabelPreset> get copyWith => _$LabelPresetCopyWithImpl<LabelPreset>(this as LabelPreset, _$identity);

  /// Serializes this LabelPreset to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LabelPreset;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LabelPreset&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.paperSize, _this.paperSize) || other.paperSize == _this.paperSize)&&(identical(other.widthMm, _this.widthMm) || other.widthMm == _this.widthMm)&&(identical(other.heightMm, _this.heightMm) || other.heightMm == _this.heightMm)&&(identical(other.columns, _this.columns) || other.columns == _this.columns)&&(identical(other.rows, _this.rows) || other.rows == _this.rows)&&(identical(other.marginTopMm, _this.marginTopMm) || other.marginTopMm == _this.marginTopMm)&&(identical(other.marginRightMm, _this.marginRightMm) || other.marginRightMm == _this.marginRightMm)&&(identical(other.marginBottomMm, _this.marginBottomMm) || other.marginBottomMm == _this.marginBottomMm)&&(identical(other.marginLeftMm, _this.marginLeftMm) || other.marginLeftMm == _this.marginLeftMm)&&(identical(other.perItemCopies, _this.perItemCopies) || other.perItemCopies == _this.perItemCopies)&&(identical(other.template, _this.template) || other.template == _this.template)&&(identical(other.qrDisplayMode, _this.qrDisplayMode) || other.qrDisplayMode == _this.qrDisplayMode)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LabelPreset;
  return Object.hash(runtimeType,_this.id,_this.name,_this.paperSize,_this.widthMm,_this.heightMm,_this.columns,_this.rows,_this.marginTopMm,_this.marginRightMm,_this.marginBottomMm,_this.marginLeftMm,_this.perItemCopies,_this.template,_this.qrDisplayMode,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as LabelPreset;
  return 'LabelPreset(id: ${_this.id}, name: ${_this.name}, paperSize: ${_this.paperSize}, widthMm: ${_this.widthMm}, heightMm: ${_this.heightMm}, columns: ${_this.columns}, rows: ${_this.rows}, marginTopMm: ${_this.marginTopMm}, marginRightMm: ${_this.marginRightMm}, marginBottomMm: ${_this.marginBottomMm}, marginLeftMm: ${_this.marginLeftMm}, perItemCopies: ${_this.perItemCopies}, template: ${_this.template}, qrDisplayMode: ${_this.qrDisplayMode}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $LabelPresetCopyWith<$Res>  {
  factory $LabelPresetCopyWith(LabelPreset value, $Res Function(LabelPreset) _then) = _$LabelPresetCopyWithImpl;
@useResult
$Res call({
 String id, String name, PaperSize paperSize, double? widthMm, double? heightMm, int columns, int rows, double marginTopMm, double marginRightMm, double marginBottomMm, double marginLeftMm, int perItemCopies, String template, QRDisplayMode qrDisplayMode, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$LabelPresetCopyWithImpl<$Res>
    implements $LabelPresetCopyWith<$Res> {
  _$LabelPresetCopyWithImpl(this._self, this._then);

  final LabelPreset _self;
  final $Res Function(LabelPreset) _then;

/// Create a copy of LabelPreset
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? paperSize = null,Object? widthMm = freezed,Object? heightMm = freezed,Object? columns = null,Object? rows = null,Object? marginTopMm = null,Object? marginRightMm = null,Object? marginBottomMm = null,Object? marginLeftMm = null,Object? perItemCopies = null,Object? template = null,Object? qrDisplayMode = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(LabelPreset(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,paperSize: null == paperSize ? _self.paperSize : paperSize // ignore: cast_nullable_to_non_nullable
as PaperSize,widthMm: freezed == widthMm ? _self.widthMm : widthMm // ignore: cast_nullable_to_non_nullable
as double?,heightMm: freezed == heightMm ? _self.heightMm : heightMm // ignore: cast_nullable_to_non_nullable
as double?,columns: null == columns ? _self.columns : columns // ignore: cast_nullable_to_non_nullable
as int,rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as int,marginTopMm: null == marginTopMm ? _self.marginTopMm : marginTopMm // ignore: cast_nullable_to_non_nullable
as double,marginRightMm: null == marginRightMm ? _self.marginRightMm : marginRightMm // ignore: cast_nullable_to_non_nullable
as double,marginBottomMm: null == marginBottomMm ? _self.marginBottomMm : marginBottomMm // ignore: cast_nullable_to_non_nullable
as double,marginLeftMm: null == marginLeftMm ? _self.marginLeftMm : marginLeftMm // ignore: cast_nullable_to_non_nullable
as double,perItemCopies: null == perItemCopies ? _self.perItemCopies : perItemCopies // ignore: cast_nullable_to_non_nullable
as int,template: null == template ? _self.template : template // ignore: cast_nullable_to_non_nullable
as String,qrDisplayMode: null == qrDisplayMode ? _self.qrDisplayMode : qrDisplayMode // ignore: cast_nullable_to_non_nullable
as QRDisplayMode,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [LabelPreset].
extension LabelPresetPatterns on LabelPreset {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LabelPreset value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LabelPreset() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LabelPreset value)  $default,){
final _that = this;
switch (_that) {
case _LabelPreset():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LabelPreset value)?  $default,){
final _that = this;
switch (_that) {
case _LabelPreset() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  PaperSize paperSize,  double? widthMm,  double? heightMm,  int columns,  int rows,  double marginTopMm,  double marginRightMm,  double marginBottomMm,  double marginLeftMm,  int perItemCopies,  String template,  QRDisplayMode qrDisplayMode,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LabelPreset() when $default != null:
return $default(_that.id,_that.name,_that.paperSize,_that.widthMm,_that.heightMm,_that.columns,_that.rows,_that.marginTopMm,_that.marginRightMm,_that.marginBottomMm,_that.marginLeftMm,_that.perItemCopies,_that.template,_that.qrDisplayMode,_that.createdAt,_that.updatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  PaperSize paperSize,  double? widthMm,  double? heightMm,  int columns,  int rows,  double marginTopMm,  double marginRightMm,  double marginBottomMm,  double marginLeftMm,  int perItemCopies,  String template,  QRDisplayMode qrDisplayMode,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _LabelPreset():
return $default(_that.id,_that.name,_that.paperSize,_that.widthMm,_that.heightMm,_that.columns,_that.rows,_that.marginTopMm,_that.marginRightMm,_that.marginBottomMm,_that.marginLeftMm,_that.perItemCopies,_that.template,_that.qrDisplayMode,_that.createdAt,_that.updatedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  PaperSize paperSize,  double? widthMm,  double? heightMm,  int columns,  int rows,  double marginTopMm,  double marginRightMm,  double marginBottomMm,  double marginLeftMm,  int perItemCopies,  String template,  QRDisplayMode qrDisplayMode,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _LabelPreset() when $default != null:
return $default(_that.id,_that.name,_that.paperSize,_that.widthMm,_that.heightMm,_that.columns,_that.rows,_that.marginTopMm,_that.marginRightMm,_that.marginBottomMm,_that.marginLeftMm,_that.perItemCopies,_that.template,_that.qrDisplayMode,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LabelPreset implements LabelPreset {
  const _LabelPreset({required this.id, required this.name, this.paperSize = PaperSize.a4, this.widthMm, this.heightMm, this.columns = 1, this.rows = 8, this.marginTopMm = 5.0, this.marginRightMm = 5.0, this.marginBottomMm = 5.0, this.marginLeftMm = 5.0, this.perItemCopies = 1, this.template = 'default', this.qrDisplayMode = QRDisplayMode.both, required this.createdAt, required this.updatedAt});
  factory _LabelPreset.fromJson(Map<String, dynamic> json) => _$LabelPresetFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey() final  PaperSize paperSize;
@override final  double? widthMm;
@override final  double? heightMm;
@override@JsonKey() final  int columns;
@override@JsonKey() final  int rows;
@override@JsonKey() final  double marginTopMm;
@override@JsonKey() final  double marginRightMm;
@override@JsonKey() final  double marginBottomMm;
@override@JsonKey() final  double marginLeftMm;
@override@JsonKey() final  int perItemCopies;
@override@JsonKey() final  String template;
@override@JsonKey() final  QRDisplayMode qrDisplayMode;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of LabelPreset
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LabelPresetCopyWith<_LabelPreset> get copyWith => __$LabelPresetCopyWithImpl<_LabelPreset>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LabelPresetToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LabelPreset&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.paperSize, paperSize) || other.paperSize == paperSize)&&(identical(other.widthMm, widthMm) || other.widthMm == widthMm)&&(identical(other.heightMm, heightMm) || other.heightMm == heightMm)&&(identical(other.columns, columns) || other.columns == columns)&&(identical(other.rows, rows) || other.rows == rows)&&(identical(other.marginTopMm, marginTopMm) || other.marginTopMm == marginTopMm)&&(identical(other.marginRightMm, marginRightMm) || other.marginRightMm == marginRightMm)&&(identical(other.marginBottomMm, marginBottomMm) || other.marginBottomMm == marginBottomMm)&&(identical(other.marginLeftMm, marginLeftMm) || other.marginLeftMm == marginLeftMm)&&(identical(other.perItemCopies, perItemCopies) || other.perItemCopies == perItemCopies)&&(identical(other.template, template) || other.template == template)&&(identical(other.qrDisplayMode, qrDisplayMode) || other.qrDisplayMode == qrDisplayMode)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,paperSize,widthMm,heightMm,columns,rows,marginTopMm,marginRightMm,marginBottomMm,marginLeftMm,perItemCopies,template,qrDisplayMode,createdAt,updatedAt);
}

@override
String toString() {
    return 'LabelPreset(id: $id, name: $name, paperSize: $paperSize, widthMm: $widthMm, heightMm: $heightMm, columns: $columns, rows: $rows, marginTopMm: $marginTopMm, marginRightMm: $marginRightMm, marginBottomMm: $marginBottomMm, marginLeftMm: $marginLeftMm, perItemCopies: $perItemCopies, template: $template, qrDisplayMode: $qrDisplayMode, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$LabelPresetCopyWith<$Res> implements $LabelPresetCopyWith<$Res> {
  factory _$LabelPresetCopyWith(_LabelPreset value, $Res Function(_LabelPreset) _then) = __$LabelPresetCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, PaperSize paperSize, double? widthMm, double? heightMm, int columns, int rows, double marginTopMm, double marginRightMm, double marginBottomMm, double marginLeftMm, int perItemCopies, String template, QRDisplayMode qrDisplayMode, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$LabelPresetCopyWithImpl<$Res>
    implements _$LabelPresetCopyWith<$Res> {
  __$LabelPresetCopyWithImpl(this._self, this._then);

  final _LabelPreset _self;
  final $Res Function(_LabelPreset) _then;

/// Create a copy of LabelPreset
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? paperSize = null,Object? widthMm = freezed,Object? heightMm = freezed,Object? columns = null,Object? rows = null,Object? marginTopMm = null,Object? marginRightMm = null,Object? marginBottomMm = null,Object? marginLeftMm = null,Object? perItemCopies = null,Object? template = null,Object? qrDisplayMode = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_LabelPreset(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,paperSize: null == paperSize ? _self.paperSize : paperSize // ignore: cast_nullable_to_non_nullable
as PaperSize,widthMm: freezed == widthMm ? _self.widthMm : widthMm // ignore: cast_nullable_to_non_nullable
as double?,heightMm: freezed == heightMm ? _self.heightMm : heightMm // ignore: cast_nullable_to_non_nullable
as double?,columns: null == columns ? _self.columns : columns // ignore: cast_nullable_to_non_nullable
as int,rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as int,marginTopMm: null == marginTopMm ? _self.marginTopMm : marginTopMm // ignore: cast_nullable_to_non_nullable
as double,marginRightMm: null == marginRightMm ? _self.marginRightMm : marginRightMm // ignore: cast_nullable_to_non_nullable
as double,marginBottomMm: null == marginBottomMm ? _self.marginBottomMm : marginBottomMm // ignore: cast_nullable_to_non_nullable
as double,marginLeftMm: null == marginLeftMm ? _self.marginLeftMm : marginLeftMm // ignore: cast_nullable_to_non_nullable
as double,perItemCopies: null == perItemCopies ? _self.perItemCopies : perItemCopies // ignore: cast_nullable_to_non_nullable
as int,template: null == template ? _self.template : template // ignore: cast_nullable_to_non_nullable
as String,qrDisplayMode: null == qrDisplayMode ? _self.qrDisplayMode : qrDisplayMode // ignore: cast_nullable_to_non_nullable
as QRDisplayMode,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
