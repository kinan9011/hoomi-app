// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'branding_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BrandingSettings {

 String get appName; String? get logoUrl; bool get hasCustomLogo; List<SupportLink> get supportLinks; HelpLinks? get helpLinks;
/// Create a copy of BrandingSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BrandingSettingsCopyWith<BrandingSettings> get copyWith => _$BrandingSettingsCopyWithImpl<BrandingSettings>(this as BrandingSettings, _$identity);

  /// Serializes this BrandingSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BrandingSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BrandingSettings&&(identical(other.appName, _this.appName) || other.appName == _this.appName)&&(identical(other.logoUrl, _this.logoUrl) || other.logoUrl == _this.logoUrl)&&(identical(other.hasCustomLogo, _this.hasCustomLogo) || other.hasCustomLogo == _this.hasCustomLogo)&&const DeepCollectionEquality().equals(other.supportLinks, _this.supportLinks)&&(identical(other.helpLinks, _this.helpLinks) || other.helpLinks == _this.helpLinks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BrandingSettings;
  return Object.hash(runtimeType,_this.appName,_this.logoUrl,_this.hasCustomLogo,const DeepCollectionEquality().hash(_this.supportLinks),_this.helpLinks);
}

@override
String toString() {
  final _this = this as BrandingSettings;
  return 'BrandingSettings(appName: ${_this.appName}, logoUrl: ${_this.logoUrl}, hasCustomLogo: ${_this.hasCustomLogo}, supportLinks: ${_this.supportLinks}, helpLinks: ${_this.helpLinks})';
}


}

/// @nodoc
abstract mixin class $BrandingSettingsCopyWith<$Res>  {
  factory $BrandingSettingsCopyWith(BrandingSettings value, $Res Function(BrandingSettings) _then) = _$BrandingSettingsCopyWithImpl;
@useResult
$Res call({
 String appName, String? logoUrl, bool hasCustomLogo, List<SupportLink> supportLinks, HelpLinks? helpLinks
});


$HelpLinksCopyWith<$Res>? get helpLinks;

}
/// @nodoc
class _$BrandingSettingsCopyWithImpl<$Res>
    implements $BrandingSettingsCopyWith<$Res> {
  _$BrandingSettingsCopyWithImpl(this._self, this._then);

  final BrandingSettings _self;
  final $Res Function(BrandingSettings) _then;

/// Create a copy of BrandingSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? appName = null,Object? logoUrl = freezed,Object? hasCustomLogo = null,Object? supportLinks = null,Object? helpLinks = freezed,}) {
  return _then(BrandingSettings(
appName: null == appName ? _self.appName : appName // ignore: cast_nullable_to_non_nullable
as String,logoUrl: freezed == logoUrl ? _self.logoUrl : logoUrl // ignore: cast_nullable_to_non_nullable
as String?,hasCustomLogo: null == hasCustomLogo ? _self.hasCustomLogo : hasCustomLogo // ignore: cast_nullable_to_non_nullable
as bool,supportLinks: null == supportLinks ? _self.supportLinks : supportLinks // ignore: cast_nullable_to_non_nullable
as List<SupportLink>,helpLinks: freezed == helpLinks ? _self.helpLinks : helpLinks // ignore: cast_nullable_to_non_nullable
as HelpLinks?,
  ));
}
/// Create a copy of BrandingSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HelpLinksCopyWith<$Res>? get helpLinks {
    if (_self.helpLinks == null) {
    return null;
  }

  return $HelpLinksCopyWith<$Res>(_self.helpLinks!, (value) {
    return _then(_self.copyWith(helpLinks: value));
  });
}
}


/// Adds pattern-matching-related methods to [BrandingSettings].
extension BrandingSettingsPatterns on BrandingSettings {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BrandingSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BrandingSettings() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BrandingSettings value)  $default,){
final _that = this;
switch (_that) {
case _BrandingSettings():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BrandingSettings value)?  $default,){
final _that = this;
switch (_that) {
case _BrandingSettings() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String appName,  String? logoUrl,  bool hasCustomLogo,  List<SupportLink> supportLinks,  HelpLinks? helpLinks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BrandingSettings() when $default != null:
return $default(_that.appName,_that.logoUrl,_that.hasCustomLogo,_that.supportLinks,_that.helpLinks);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String appName,  String? logoUrl,  bool hasCustomLogo,  List<SupportLink> supportLinks,  HelpLinks? helpLinks)  $default,) {final _that = this;
switch (_that) {
case _BrandingSettings():
return $default(_that.appName,_that.logoUrl,_that.hasCustomLogo,_that.supportLinks,_that.helpLinks);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String appName,  String? logoUrl,  bool hasCustomLogo,  List<SupportLink> supportLinks,  HelpLinks? helpLinks)?  $default,) {final _that = this;
switch (_that) {
case _BrandingSettings() when $default != null:
return $default(_that.appName,_that.logoUrl,_that.hasCustomLogo,_that.supportLinks,_that.helpLinks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BrandingSettings implements BrandingSettings {
  const _BrandingSettings({this.appName = '', this.logoUrl, this.hasCustomLogo = false,  List<SupportLink> supportLinks = const [], this.helpLinks}): _supportLinks = supportLinks;
  factory _BrandingSettings.fromJson(Map<String, dynamic> json) => _$BrandingSettingsFromJson(json);

@override@JsonKey() final  String appName;
@override final  String? logoUrl;
@override@JsonKey() final  bool hasCustomLogo;
 final  List<SupportLink> _supportLinks;
@override@JsonKey() List<SupportLink> get supportLinks {
  if (_supportLinks is EqualUnmodifiableListView) return _supportLinks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_supportLinks);
}

@override final  HelpLinks? helpLinks;

/// Create a copy of BrandingSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BrandingSettingsCopyWith<_BrandingSettings> get copyWith => __$BrandingSettingsCopyWithImpl<_BrandingSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BrandingSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BrandingSettings&&(identical(other.appName, appName) || other.appName == appName)&&(identical(other.logoUrl, logoUrl) || other.logoUrl == logoUrl)&&(identical(other.hasCustomLogo, hasCustomLogo) || other.hasCustomLogo == hasCustomLogo)&&const DeepCollectionEquality().equals(other.supportLinks, _supportLinks)&&(identical(other.helpLinks, helpLinks) || other.helpLinks == helpLinks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,appName,logoUrl,hasCustomLogo,const DeepCollectionEquality().hash(_supportLinks),helpLinks);
}

@override
String toString() {
    return 'BrandingSettings(appName: $appName, logoUrl: $logoUrl, hasCustomLogo: $hasCustomLogo, supportLinks: $supportLinks, helpLinks: $helpLinks)';
}


}

/// @nodoc
abstract mixin class _$BrandingSettingsCopyWith<$Res> implements $BrandingSettingsCopyWith<$Res> {
  factory _$BrandingSettingsCopyWith(_BrandingSettings value, $Res Function(_BrandingSettings) _then) = __$BrandingSettingsCopyWithImpl;
@override @useResult
$Res call({
 String appName, String? logoUrl, bool hasCustomLogo, List<SupportLink> supportLinks, HelpLinks? helpLinks
});


@override $HelpLinksCopyWith<$Res>? get helpLinks;

}
/// @nodoc
class __$BrandingSettingsCopyWithImpl<$Res>
    implements _$BrandingSettingsCopyWith<$Res> {
  __$BrandingSettingsCopyWithImpl(this._self, this._then);

  final _BrandingSettings _self;
  final $Res Function(_BrandingSettings) _then;

/// Create a copy of BrandingSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? appName = null,Object? logoUrl = freezed,Object? hasCustomLogo = null,Object? supportLinks = null,Object? helpLinks = freezed,}) {
  return _then(_BrandingSettings(
appName: null == appName ? _self.appName : appName // ignore: cast_nullable_to_non_nullable
as String,logoUrl: freezed == logoUrl ? _self.logoUrl : logoUrl // ignore: cast_nullable_to_non_nullable
as String?,hasCustomLogo: null == hasCustomLogo ? _self.hasCustomLogo : hasCustomLogo // ignore: cast_nullable_to_non_nullable
as bool,supportLinks: null == supportLinks ? _self._supportLinks : supportLinks // ignore: cast_nullable_to_non_nullable
as List<SupportLink>,helpLinks: freezed == helpLinks ? _self.helpLinks : helpLinks // ignore: cast_nullable_to_non_nullable
as HelpLinks?,
  ));
}

/// Create a copy of BrandingSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HelpLinksCopyWith<$Res>? get helpLinks {
    if (_self.helpLinks == null) {
    return null;
  }

  return $HelpLinksCopyWith<$Res>(_self.helpLinks!, (value) {
    return _then(_self.copyWith(helpLinks: value));
  });
}
}


/// @nodoc
mixin _$SupportLink {

 String get label; String get url; String get icon;
/// Create a copy of SupportLink
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupportLinkCopyWith<SupportLink> get copyWith => _$SupportLinkCopyWithImpl<SupportLink>(this as SupportLink, _$identity);

  /// Serializes this SupportLink to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SupportLink;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupportLink&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.icon, _this.icon) || other.icon == _this.icon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SupportLink;
  return Object.hash(runtimeType,_this.label,_this.url,_this.icon);
}

@override
String toString() {
  final _this = this as SupportLink;
  return 'SupportLink(label: ${_this.label}, url: ${_this.url}, icon: ${_this.icon})';
}


}

/// @nodoc
abstract mixin class $SupportLinkCopyWith<$Res>  {
  factory $SupportLinkCopyWith(SupportLink value, $Res Function(SupportLink) _then) = _$SupportLinkCopyWithImpl;
@useResult
$Res call({
 String label, String url, String icon
});




}
/// @nodoc
class _$SupportLinkCopyWithImpl<$Res>
    implements $SupportLinkCopyWith<$Res> {
  _$SupportLinkCopyWithImpl(this._self, this._then);

  final SupportLink _self;
  final $Res Function(SupportLink) _then;

/// Create a copy of SupportLink
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? url = null,Object? icon = null,}) {
  return _then(SupportLink(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SupportLink].
extension SupportLinkPatterns on SupportLink {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupportLink value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupportLink() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupportLink value)  $default,){
final _that = this;
switch (_that) {
case _SupportLink():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupportLink value)?  $default,){
final _that = this;
switch (_that) {
case _SupportLink() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  String url,  String icon)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupportLink() when $default != null:
return $default(_that.label,_that.url,_that.icon);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  String url,  String icon)  $default,) {final _that = this;
switch (_that) {
case _SupportLink():
return $default(_that.label,_that.url,_that.icon);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  String url,  String icon)?  $default,) {final _that = this;
switch (_that) {
case _SupportLink() when $default != null:
return $default(_that.label,_that.url,_that.icon);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SupportLink implements SupportLink {
  const _SupportLink({required this.label, required this.url, this.icon = 'link'});
  factory _SupportLink.fromJson(Map<String, dynamic> json) => _$SupportLinkFromJson(json);

@override final  String label;
@override final  String url;
@override@JsonKey() final  String icon;

/// Create a copy of SupportLink
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupportLinkCopyWith<_SupportLink> get copyWith => __$SupportLinkCopyWithImpl<_SupportLink>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SupportLinkToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupportLink&&(identical(other.label, label) || other.label == label)&&(identical(other.url, url) || other.url == url)&&(identical(other.icon, icon) || other.icon == icon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,label,url,icon);
}

@override
String toString() {
    return 'SupportLink(label: $label, url: $url, icon: $icon)';
}


}

/// @nodoc
abstract mixin class _$SupportLinkCopyWith<$Res> implements $SupportLinkCopyWith<$Res> {
  factory _$SupportLinkCopyWith(_SupportLink value, $Res Function(_SupportLink) _then) = __$SupportLinkCopyWithImpl;
@override @useResult
$Res call({
 String label, String url, String icon
});




}
/// @nodoc
class __$SupportLinkCopyWithImpl<$Res>
    implements _$SupportLinkCopyWith<$Res> {
  __$SupportLinkCopyWithImpl(this._self, this._then);

  final _SupportLink _self;
  final $Res Function(_SupportLink) _then;

/// Create a copy of SupportLink
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? url = null,Object? icon = null,}) {
  return _then(_SupportLink(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$HelpLinks {

 String get documentation; String get reportBug; String get requestFeature;
/// Create a copy of HelpLinks
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HelpLinksCopyWith<HelpLinks> get copyWith => _$HelpLinksCopyWithImpl<HelpLinks>(this as HelpLinks, _$identity);

  /// Serializes this HelpLinks to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HelpLinks;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HelpLinks&&(identical(other.documentation, _this.documentation) || other.documentation == _this.documentation)&&(identical(other.reportBug, _this.reportBug) || other.reportBug == _this.reportBug)&&(identical(other.requestFeature, _this.requestFeature) || other.requestFeature == _this.requestFeature));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HelpLinks;
  return Object.hash(runtimeType,_this.documentation,_this.reportBug,_this.requestFeature);
}

@override
String toString() {
  final _this = this as HelpLinks;
  return 'HelpLinks(documentation: ${_this.documentation}, reportBug: ${_this.reportBug}, requestFeature: ${_this.requestFeature})';
}


}

/// @nodoc
abstract mixin class $HelpLinksCopyWith<$Res>  {
  factory $HelpLinksCopyWith(HelpLinks value, $Res Function(HelpLinks) _then) = _$HelpLinksCopyWithImpl;
@useResult
$Res call({
 String documentation, String reportBug, String requestFeature
});




}
/// @nodoc
class _$HelpLinksCopyWithImpl<$Res>
    implements $HelpLinksCopyWith<$Res> {
  _$HelpLinksCopyWithImpl(this._self, this._then);

  final HelpLinks _self;
  final $Res Function(HelpLinks) _then;

/// Create a copy of HelpLinks
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? documentation = null,Object? reportBug = null,Object? requestFeature = null,}) {
  return _then(HelpLinks(
documentation: null == documentation ? _self.documentation : documentation // ignore: cast_nullable_to_non_nullable
as String,reportBug: null == reportBug ? _self.reportBug : reportBug // ignore: cast_nullable_to_non_nullable
as String,requestFeature: null == requestFeature ? _self.requestFeature : requestFeature // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [HelpLinks].
extension HelpLinksPatterns on HelpLinks {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HelpLinks value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HelpLinks() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HelpLinks value)  $default,){
final _that = this;
switch (_that) {
case _HelpLinks():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HelpLinks value)?  $default,){
final _that = this;
switch (_that) {
case _HelpLinks() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String documentation,  String reportBug,  String requestFeature)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HelpLinks() when $default != null:
return $default(_that.documentation,_that.reportBug,_that.requestFeature);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String documentation,  String reportBug,  String requestFeature)  $default,) {final _that = this;
switch (_that) {
case _HelpLinks():
return $default(_that.documentation,_that.reportBug,_that.requestFeature);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String documentation,  String reportBug,  String requestFeature)?  $default,) {final _that = this;
switch (_that) {
case _HelpLinks() when $default != null:
return $default(_that.documentation,_that.reportBug,_that.requestFeature);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HelpLinks implements HelpLinks {
  const _HelpLinks({this.documentation = '', this.reportBug = '', this.requestFeature = ''});
  factory _HelpLinks.fromJson(Map<String, dynamic> json) => _$HelpLinksFromJson(json);

@override@JsonKey() final  String documentation;
@override@JsonKey() final  String reportBug;
@override@JsonKey() final  String requestFeature;

/// Create a copy of HelpLinks
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HelpLinksCopyWith<_HelpLinks> get copyWith => __$HelpLinksCopyWithImpl<_HelpLinks>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HelpLinksToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HelpLinks&&(identical(other.documentation, documentation) || other.documentation == documentation)&&(identical(other.reportBug, reportBug) || other.reportBug == reportBug)&&(identical(other.requestFeature, requestFeature) || other.requestFeature == requestFeature));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,documentation,reportBug,requestFeature);
}

@override
String toString() {
    return 'HelpLinks(documentation: $documentation, reportBug: $reportBug, requestFeature: $requestFeature)';
}


}

/// @nodoc
abstract mixin class _$HelpLinksCopyWith<$Res> implements $HelpLinksCopyWith<$Res> {
  factory _$HelpLinksCopyWith(_HelpLinks value, $Res Function(_HelpLinks) _then) = __$HelpLinksCopyWithImpl;
@override @useResult
$Res call({
 String documentation, String reportBug, String requestFeature
});




}
/// @nodoc
class __$HelpLinksCopyWithImpl<$Res>
    implements _$HelpLinksCopyWith<$Res> {
  __$HelpLinksCopyWithImpl(this._self, this._then);

  final _HelpLinks _self;
  final $Res Function(_HelpLinks) _then;

/// Create a copy of HelpLinks
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? documentation = null,Object? reportBug = null,Object? requestFeature = null,}) {
  return _then(_HelpLinks(
documentation: null == documentation ? _self.documentation : documentation // ignore: cast_nullable_to_non_nullable
as String,reportBug: null == reportBug ? _self.reportBug : reportBug // ignore: cast_nullable_to_non_nullable
as String,requestFeature: null == requestFeature ? _self.requestFeature : requestFeature // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
