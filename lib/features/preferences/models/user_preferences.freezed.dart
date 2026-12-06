// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_preferences.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserPreferences {

 String get locale; String get currency;@JsonKey(name: 'enabled_modules') List<String> get enabledModules;@JsonKey(name: 'dashboard_layout') Map<String, dynamic> get dashboardLayout;
/// Create a copy of UserPreferences
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserPreferencesCopyWith<UserPreferences> get copyWith => _$UserPreferencesCopyWithImpl<UserPreferences>(this as UserPreferences, _$identity);

  /// Serializes this UserPreferences to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserPreferences;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserPreferences&&(identical(other.locale, _this.locale) || other.locale == _this.locale)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&const DeepCollectionEquality().equals(other.enabledModules, _this.enabledModules)&&const DeepCollectionEquality().equals(other.dashboardLayout, _this.dashboardLayout));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserPreferences;
  return Object.hash(runtimeType,_this.locale,_this.currency,const DeepCollectionEquality().hash(_this.enabledModules),const DeepCollectionEquality().hash(_this.dashboardLayout));
}

@override
String toString() {
  final _this = this as UserPreferences;
  return 'UserPreferences(locale: ${_this.locale}, currency: ${_this.currency}, enabledModules: ${_this.enabledModules}, dashboardLayout: ${_this.dashboardLayout})';
}


}

/// @nodoc
abstract mixin class $UserPreferencesCopyWith<$Res>  {
  factory $UserPreferencesCopyWith(UserPreferences value, $Res Function(UserPreferences) _then) = _$UserPreferencesCopyWithImpl;
@useResult
$Res call({
 String locale, String currency,@JsonKey(name: 'enabled_modules') List<String> enabledModules,@JsonKey(name: 'dashboard_layout') Map<String, dynamic> dashboardLayout
});




}
/// @nodoc
class _$UserPreferencesCopyWithImpl<$Res>
    implements $UserPreferencesCopyWith<$Res> {
  _$UserPreferencesCopyWithImpl(this._self, this._then);

  final UserPreferences _self;
  final $Res Function(UserPreferences) _then;

/// Create a copy of UserPreferences
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? locale = null,Object? currency = null,Object? enabledModules = null,Object? dashboardLayout = null,}) {
  return _then(UserPreferences(
locale: null == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as String,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,enabledModules: null == enabledModules ? _self.enabledModules : enabledModules // ignore: cast_nullable_to_non_nullable
as List<String>,dashboardLayout: null == dashboardLayout ? _self.dashboardLayout : dashboardLayout // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [UserPreferences].
extension UserPreferencesPatterns on UserPreferences {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserPreferences value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserPreferences() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserPreferences value)  $default,){
final _that = this;
switch (_that) {
case _UserPreferences():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserPreferences value)?  $default,){
final _that = this;
switch (_that) {
case _UserPreferences() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String locale,  String currency, @JsonKey(name: 'enabled_modules')  List<String> enabledModules, @JsonKey(name: 'dashboard_layout')  Map<String, dynamic> dashboardLayout)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserPreferences() when $default != null:
return $default(_that.locale,_that.currency,_that.enabledModules,_that.dashboardLayout);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String locale,  String currency, @JsonKey(name: 'enabled_modules')  List<String> enabledModules, @JsonKey(name: 'dashboard_layout')  Map<String, dynamic> dashboardLayout)  $default,) {final _that = this;
switch (_that) {
case _UserPreferences():
return $default(_that.locale,_that.currency,_that.enabledModules,_that.dashboardLayout);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String locale,  String currency, @JsonKey(name: 'enabled_modules')  List<String> enabledModules, @JsonKey(name: 'dashboard_layout')  Map<String, dynamic> dashboardLayout)?  $default,) {final _that = this;
switch (_that) {
case _UserPreferences() when $default != null:
return $default(_that.locale,_that.currency,_that.enabledModules,_that.dashboardLayout);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserPreferences implements UserPreferences {
  const _UserPreferences({required this.locale, required this.currency, @JsonKey(name: 'enabled_modules')  List<String> enabledModules = const <String>[], @JsonKey(name: 'dashboard_layout')  Map<String, dynamic> dashboardLayout = const <String, dynamic>{}}): _enabledModules = enabledModules,_dashboardLayout = dashboardLayout;
  factory _UserPreferences.fromJson(Map<String, dynamic> json) => _$UserPreferencesFromJson(json);

@override final  String locale;
@override final  String currency;
 final  List<String> _enabledModules;
@override@JsonKey(name: 'enabled_modules') List<String> get enabledModules {
  if (_enabledModules is EqualUnmodifiableListView) return _enabledModules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_enabledModules);
}

 final  Map<String, dynamic> _dashboardLayout;
@override@JsonKey(name: 'dashboard_layout') Map<String, dynamic> get dashboardLayout {
  if (_dashboardLayout is EqualUnmodifiableMapView) return _dashboardLayout;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_dashboardLayout);
}


/// Create a copy of UserPreferences
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserPreferencesCopyWith<_UserPreferences> get copyWith => __$UserPreferencesCopyWithImpl<_UserPreferences>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserPreferencesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserPreferences&&(identical(other.locale, locale) || other.locale == locale)&&(identical(other.currency, currency) || other.currency == currency)&&const DeepCollectionEquality().equals(other.enabledModules, _enabledModules)&&const DeepCollectionEquality().equals(other.dashboardLayout, _dashboardLayout));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,locale,currency,const DeepCollectionEquality().hash(_enabledModules),const DeepCollectionEquality().hash(_dashboardLayout));
}

@override
String toString() {
    return 'UserPreferences(locale: $locale, currency: $currency, enabledModules: $enabledModules, dashboardLayout: $dashboardLayout)';
}


}

/// @nodoc
abstract mixin class _$UserPreferencesCopyWith<$Res> implements $UserPreferencesCopyWith<$Res> {
  factory _$UserPreferencesCopyWith(_UserPreferences value, $Res Function(_UserPreferences) _then) = __$UserPreferencesCopyWithImpl;
@override @useResult
$Res call({
 String locale, String currency,@JsonKey(name: 'enabled_modules') List<String> enabledModules,@JsonKey(name: 'dashboard_layout') Map<String, dynamic> dashboardLayout
});




}
/// @nodoc
class __$UserPreferencesCopyWithImpl<$Res>
    implements _$UserPreferencesCopyWith<$Res> {
  __$UserPreferencesCopyWithImpl(this._self, this._then);

  final _UserPreferences _self;
  final $Res Function(_UserPreferences) _then;

/// Create a copy of UserPreferences
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? locale = null,Object? currency = null,Object? enabledModules = null,Object? dashboardLayout = null,}) {
  return _then(_UserPreferences(
locale: null == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as String,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,enabledModules: null == enabledModules ? _self._enabledModules : enabledModules // ignore: cast_nullable_to_non_nullable
as List<String>,dashboardLayout: null == dashboardLayout ? _self._dashboardLayout : dashboardLayout // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

// dart format on
