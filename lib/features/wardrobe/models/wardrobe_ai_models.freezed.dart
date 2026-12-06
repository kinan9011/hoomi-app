// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wardrobe_ai_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WardrobeAiLastCheck {

/// `never` | `ready` | `error`.
 String get status; DateTime? get checkedAt; String? get errorCode;
/// Create a copy of WardrobeAiLastCheck
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeAiLastCheckCopyWith<WardrobeAiLastCheck> get copyWith => _$WardrobeAiLastCheckCopyWithImpl<WardrobeAiLastCheck>(this as WardrobeAiLastCheck, _$identity);

  /// Serializes this WardrobeAiLastCheck to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeAiLastCheck;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeAiLastCheck&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.checkedAt, _this.checkedAt) || other.checkedAt == _this.checkedAt)&&(identical(other.errorCode, _this.errorCode) || other.errorCode == _this.errorCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeAiLastCheck;
  return Object.hash(runtimeType,_this.status,_this.checkedAt,_this.errorCode);
}

@override
String toString() {
  final _this = this as WardrobeAiLastCheck;
  return 'WardrobeAiLastCheck(status: ${_this.status}, checkedAt: ${_this.checkedAt}, errorCode: ${_this.errorCode})';
}


}

/// @nodoc
abstract mixin class $WardrobeAiLastCheckCopyWith<$Res>  {
  factory $WardrobeAiLastCheckCopyWith(WardrobeAiLastCheck value, $Res Function(WardrobeAiLastCheck) _then) = _$WardrobeAiLastCheckCopyWithImpl;
@useResult
$Res call({
 String status, DateTime? checkedAt, String? errorCode
});




}
/// @nodoc
class _$WardrobeAiLastCheckCopyWithImpl<$Res>
    implements $WardrobeAiLastCheckCopyWith<$Res> {
  _$WardrobeAiLastCheckCopyWithImpl(this._self, this._then);

  final WardrobeAiLastCheck _self;
  final $Res Function(WardrobeAiLastCheck) _then;

/// Create a copy of WardrobeAiLastCheck
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? checkedAt = freezed,Object? errorCode = freezed,}) {
  return _then(WardrobeAiLastCheck(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,checkedAt: freezed == checkedAt ? _self.checkedAt : checkedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeAiLastCheck].
extension WardrobeAiLastCheckPatterns on WardrobeAiLastCheck {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeAiLastCheck value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeAiLastCheck() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeAiLastCheck value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeAiLastCheck():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeAiLastCheck value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeAiLastCheck() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String status,  DateTime? checkedAt,  String? errorCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeAiLastCheck() when $default != null:
return $default(_that.status,_that.checkedAt,_that.errorCode);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String status,  DateTime? checkedAt,  String? errorCode)  $default,) {final _that = this;
switch (_that) {
case _WardrobeAiLastCheck():
return $default(_that.status,_that.checkedAt,_that.errorCode);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String status,  DateTime? checkedAt,  String? errorCode)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeAiLastCheck() when $default != null:
return $default(_that.status,_that.checkedAt,_that.errorCode);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeAiLastCheck implements WardrobeAiLastCheck {
  const _WardrobeAiLastCheck({required this.status, this.checkedAt, this.errorCode});
  factory _WardrobeAiLastCheck.fromJson(Map<String, dynamic> json) => _$WardrobeAiLastCheckFromJson(json);

/// `never` | `ready` | `error`.
@override final  String status;
@override final  DateTime? checkedAt;
@override final  String? errorCode;

/// Create a copy of WardrobeAiLastCheck
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeAiLastCheckCopyWith<_WardrobeAiLastCheck> get copyWith => __$WardrobeAiLastCheckCopyWithImpl<_WardrobeAiLastCheck>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeAiLastCheckToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeAiLastCheck&&(identical(other.status, status) || other.status == status)&&(identical(other.checkedAt, checkedAt) || other.checkedAt == checkedAt)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status,checkedAt,errorCode);
}

@override
String toString() {
    return 'WardrobeAiLastCheck(status: $status, checkedAt: $checkedAt, errorCode: $errorCode)';
}


}

/// @nodoc
abstract mixin class _$WardrobeAiLastCheckCopyWith<$Res> implements $WardrobeAiLastCheckCopyWith<$Res> {
  factory _$WardrobeAiLastCheckCopyWith(_WardrobeAiLastCheck value, $Res Function(_WardrobeAiLastCheck) _then) = __$WardrobeAiLastCheckCopyWithImpl;
@override @useResult
$Res call({
 String status, DateTime? checkedAt, String? errorCode
});




}
/// @nodoc
class __$WardrobeAiLastCheckCopyWithImpl<$Res>
    implements _$WardrobeAiLastCheckCopyWith<$Res> {
  __$WardrobeAiLastCheckCopyWithImpl(this._self, this._then);

  final _WardrobeAiLastCheck _self;
  final $Res Function(_WardrobeAiLastCheck) _then;

/// Create a copy of WardrobeAiLastCheck
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? checkedAt = freezed,Object? errorCode = freezed,}) {
  return _then(_WardrobeAiLastCheck(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,checkedAt: freezed == checkedAt ? _self.checkedAt : checkedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WardrobeAiSettings {

 String get provider; String get baseUrl; bool get apiKeyConfigured; String get model; int get requestTimeoutSeconds; bool get providerEnabled; bool get generativeEnabled; bool get perceptionEnabled; WardrobeAiLastCheck get lastCheck; bool get credentialStorageAvailable;
/// Create a copy of WardrobeAiSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeAiSettingsCopyWith<WardrobeAiSettings> get copyWith => _$WardrobeAiSettingsCopyWithImpl<WardrobeAiSettings>(this as WardrobeAiSettings, _$identity);

  /// Serializes this WardrobeAiSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeAiSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeAiSettings&&(identical(other.provider, _this.provider) || other.provider == _this.provider)&&(identical(other.baseUrl, _this.baseUrl) || other.baseUrl == _this.baseUrl)&&(identical(other.apiKeyConfigured, _this.apiKeyConfigured) || other.apiKeyConfigured == _this.apiKeyConfigured)&&(identical(other.model, _this.model) || other.model == _this.model)&&(identical(other.requestTimeoutSeconds, _this.requestTimeoutSeconds) || other.requestTimeoutSeconds == _this.requestTimeoutSeconds)&&(identical(other.providerEnabled, _this.providerEnabled) || other.providerEnabled == _this.providerEnabled)&&(identical(other.generativeEnabled, _this.generativeEnabled) || other.generativeEnabled == _this.generativeEnabled)&&(identical(other.perceptionEnabled, _this.perceptionEnabled) || other.perceptionEnabled == _this.perceptionEnabled)&&(identical(other.lastCheck, _this.lastCheck) || other.lastCheck == _this.lastCheck)&&(identical(other.credentialStorageAvailable, _this.credentialStorageAvailable) || other.credentialStorageAvailable == _this.credentialStorageAvailable));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeAiSettings;
  return Object.hash(runtimeType,_this.provider,_this.baseUrl,_this.apiKeyConfigured,_this.model,_this.requestTimeoutSeconds,_this.providerEnabled,_this.generativeEnabled,_this.perceptionEnabled,_this.lastCheck,_this.credentialStorageAvailable);
}

@override
String toString() {
  final _this = this as WardrobeAiSettings;
  return 'WardrobeAiSettings(provider: ${_this.provider}, baseUrl: ${_this.baseUrl}, apiKeyConfigured: ${_this.apiKeyConfigured}, model: ${_this.model}, requestTimeoutSeconds: ${_this.requestTimeoutSeconds}, providerEnabled: ${_this.providerEnabled}, generativeEnabled: ${_this.generativeEnabled}, perceptionEnabled: ${_this.perceptionEnabled}, lastCheck: ${_this.lastCheck}, credentialStorageAvailable: ${_this.credentialStorageAvailable})';
}


}

/// @nodoc
abstract mixin class $WardrobeAiSettingsCopyWith<$Res>  {
  factory $WardrobeAiSettingsCopyWith(WardrobeAiSettings value, $Res Function(WardrobeAiSettings) _then) = _$WardrobeAiSettingsCopyWithImpl;
@useResult
$Res call({
 String provider, String baseUrl, bool apiKeyConfigured, String model, int requestTimeoutSeconds, bool providerEnabled, bool generativeEnabled, bool perceptionEnabled, WardrobeAiLastCheck lastCheck, bool credentialStorageAvailable
});


$WardrobeAiLastCheckCopyWith<$Res> get lastCheck;

}
/// @nodoc
class _$WardrobeAiSettingsCopyWithImpl<$Res>
    implements $WardrobeAiSettingsCopyWith<$Res> {
  _$WardrobeAiSettingsCopyWithImpl(this._self, this._then);

  final WardrobeAiSettings _self;
  final $Res Function(WardrobeAiSettings) _then;

/// Create a copy of WardrobeAiSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? provider = null,Object? baseUrl = null,Object? apiKeyConfigured = null,Object? model = null,Object? requestTimeoutSeconds = null,Object? providerEnabled = null,Object? generativeEnabled = null,Object? perceptionEnabled = null,Object? lastCheck = null,Object? credentialStorageAvailable = null,}) {
  return _then(WardrobeAiSettings(
provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,baseUrl: null == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String,apiKeyConfigured: null == apiKeyConfigured ? _self.apiKeyConfigured : apiKeyConfigured // ignore: cast_nullable_to_non_nullable
as bool,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,requestTimeoutSeconds: null == requestTimeoutSeconds ? _self.requestTimeoutSeconds : requestTimeoutSeconds // ignore: cast_nullable_to_non_nullable
as int,providerEnabled: null == providerEnabled ? _self.providerEnabled : providerEnabled // ignore: cast_nullable_to_non_nullable
as bool,generativeEnabled: null == generativeEnabled ? _self.generativeEnabled : generativeEnabled // ignore: cast_nullable_to_non_nullable
as bool,perceptionEnabled: null == perceptionEnabled ? _self.perceptionEnabled : perceptionEnabled // ignore: cast_nullable_to_non_nullable
as bool,lastCheck: null == lastCheck ? _self.lastCheck : lastCheck // ignore: cast_nullable_to_non_nullable
as WardrobeAiLastCheck,credentialStorageAvailable: null == credentialStorageAvailable ? _self.credentialStorageAvailable : credentialStorageAvailable // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of WardrobeAiSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeAiLastCheckCopyWith<$Res> get lastCheck {
  
  return $WardrobeAiLastCheckCopyWith<$Res>(_self.lastCheck, (value) {
    return _then(_self.copyWith(lastCheck: value));
  });
}
}


/// Adds pattern-matching-related methods to [WardrobeAiSettings].
extension WardrobeAiSettingsPatterns on WardrobeAiSettings {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeAiSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeAiSettings() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeAiSettings value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeAiSettings():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeAiSettings value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeAiSettings() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String provider,  String baseUrl,  bool apiKeyConfigured,  String model,  int requestTimeoutSeconds,  bool providerEnabled,  bool generativeEnabled,  bool perceptionEnabled,  WardrobeAiLastCheck lastCheck,  bool credentialStorageAvailable)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeAiSettings() when $default != null:
return $default(_that.provider,_that.baseUrl,_that.apiKeyConfigured,_that.model,_that.requestTimeoutSeconds,_that.providerEnabled,_that.generativeEnabled,_that.perceptionEnabled,_that.lastCheck,_that.credentialStorageAvailable);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String provider,  String baseUrl,  bool apiKeyConfigured,  String model,  int requestTimeoutSeconds,  bool providerEnabled,  bool generativeEnabled,  bool perceptionEnabled,  WardrobeAiLastCheck lastCheck,  bool credentialStorageAvailable)  $default,) {final _that = this;
switch (_that) {
case _WardrobeAiSettings():
return $default(_that.provider,_that.baseUrl,_that.apiKeyConfigured,_that.model,_that.requestTimeoutSeconds,_that.providerEnabled,_that.generativeEnabled,_that.perceptionEnabled,_that.lastCheck,_that.credentialStorageAvailable);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String provider,  String baseUrl,  bool apiKeyConfigured,  String model,  int requestTimeoutSeconds,  bool providerEnabled,  bool generativeEnabled,  bool perceptionEnabled,  WardrobeAiLastCheck lastCheck,  bool credentialStorageAvailable)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeAiSettings() when $default != null:
return $default(_that.provider,_that.baseUrl,_that.apiKeyConfigured,_that.model,_that.requestTimeoutSeconds,_that.providerEnabled,_that.generativeEnabled,_that.perceptionEnabled,_that.lastCheck,_that.credentialStorageAvailable);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeAiSettings implements WardrobeAiSettings {
  const _WardrobeAiSettings({required this.provider, required this.baseUrl, required this.apiKeyConfigured, required this.model, required this.requestTimeoutSeconds, required this.providerEnabled, required this.generativeEnabled, required this.perceptionEnabled, required this.lastCheck, required this.credentialStorageAvailable});
  factory _WardrobeAiSettings.fromJson(Map<String, dynamic> json) => _$WardrobeAiSettingsFromJson(json);

@override final  String provider;
@override final  String baseUrl;
@override final  bool apiKeyConfigured;
@override final  String model;
@override final  int requestTimeoutSeconds;
@override final  bool providerEnabled;
@override final  bool generativeEnabled;
@override final  bool perceptionEnabled;
@override final  WardrobeAiLastCheck lastCheck;
@override final  bool credentialStorageAvailable;

/// Create a copy of WardrobeAiSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeAiSettingsCopyWith<_WardrobeAiSettings> get copyWith => __$WardrobeAiSettingsCopyWithImpl<_WardrobeAiSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeAiSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeAiSettings&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.baseUrl, baseUrl) || other.baseUrl == baseUrl)&&(identical(other.apiKeyConfigured, apiKeyConfigured) || other.apiKeyConfigured == apiKeyConfigured)&&(identical(other.model, model) || other.model == model)&&(identical(other.requestTimeoutSeconds, requestTimeoutSeconds) || other.requestTimeoutSeconds == requestTimeoutSeconds)&&(identical(other.providerEnabled, providerEnabled) || other.providerEnabled == providerEnabled)&&(identical(other.generativeEnabled, generativeEnabled) || other.generativeEnabled == generativeEnabled)&&(identical(other.perceptionEnabled, perceptionEnabled) || other.perceptionEnabled == perceptionEnabled)&&(identical(other.lastCheck, lastCheck) || other.lastCheck == lastCheck)&&(identical(other.credentialStorageAvailable, credentialStorageAvailable) || other.credentialStorageAvailable == credentialStorageAvailable));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,provider,baseUrl,apiKeyConfigured,model,requestTimeoutSeconds,providerEnabled,generativeEnabled,perceptionEnabled,lastCheck,credentialStorageAvailable);
}

@override
String toString() {
    return 'WardrobeAiSettings(provider: $provider, baseUrl: $baseUrl, apiKeyConfigured: $apiKeyConfigured, model: $model, requestTimeoutSeconds: $requestTimeoutSeconds, providerEnabled: $providerEnabled, generativeEnabled: $generativeEnabled, perceptionEnabled: $perceptionEnabled, lastCheck: $lastCheck, credentialStorageAvailable: $credentialStorageAvailable)';
}


}

/// @nodoc
abstract mixin class _$WardrobeAiSettingsCopyWith<$Res> implements $WardrobeAiSettingsCopyWith<$Res> {
  factory _$WardrobeAiSettingsCopyWith(_WardrobeAiSettings value, $Res Function(_WardrobeAiSettings) _then) = __$WardrobeAiSettingsCopyWithImpl;
@override @useResult
$Res call({
 String provider, String baseUrl, bool apiKeyConfigured, String model, int requestTimeoutSeconds, bool providerEnabled, bool generativeEnabled, bool perceptionEnabled, WardrobeAiLastCheck lastCheck, bool credentialStorageAvailable
});


@override $WardrobeAiLastCheckCopyWith<$Res> get lastCheck;

}
/// @nodoc
class __$WardrobeAiSettingsCopyWithImpl<$Res>
    implements _$WardrobeAiSettingsCopyWith<$Res> {
  __$WardrobeAiSettingsCopyWithImpl(this._self, this._then);

  final _WardrobeAiSettings _self;
  final $Res Function(_WardrobeAiSettings) _then;

/// Create a copy of WardrobeAiSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? provider = null,Object? baseUrl = null,Object? apiKeyConfigured = null,Object? model = null,Object? requestTimeoutSeconds = null,Object? providerEnabled = null,Object? generativeEnabled = null,Object? perceptionEnabled = null,Object? lastCheck = null,Object? credentialStorageAvailable = null,}) {
  return _then(_WardrobeAiSettings(
provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,baseUrl: null == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String,apiKeyConfigured: null == apiKeyConfigured ? _self.apiKeyConfigured : apiKeyConfigured // ignore: cast_nullable_to_non_nullable
as bool,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,requestTimeoutSeconds: null == requestTimeoutSeconds ? _self.requestTimeoutSeconds : requestTimeoutSeconds // ignore: cast_nullable_to_non_nullable
as int,providerEnabled: null == providerEnabled ? _self.providerEnabled : providerEnabled // ignore: cast_nullable_to_non_nullable
as bool,generativeEnabled: null == generativeEnabled ? _self.generativeEnabled : generativeEnabled // ignore: cast_nullable_to_non_nullable
as bool,perceptionEnabled: null == perceptionEnabled ? _self.perceptionEnabled : perceptionEnabled // ignore: cast_nullable_to_non_nullable
as bool,lastCheck: null == lastCheck ? _self.lastCheck : lastCheck // ignore: cast_nullable_to_non_nullable
as WardrobeAiLastCheck,credentialStorageAvailable: null == credentialStorageAvailable ? _self.credentialStorageAvailable : credentialStorageAvailable // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of WardrobeAiSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeAiLastCheckCopyWith<$Res> get lastCheck {
  
  return $WardrobeAiLastCheckCopyWith<$Res>(_self.lastCheck, (value) {
    return _then(_self.copyWith(lastCheck: value));
  });
}
}


/// @nodoc
mixin _$WardrobeAiSettingsUpdate {

 String get provider; String get baseUrl;/// Omit to keep the currently stored key. Cannot be combined with
/// [clearApiKey].
 String? get apiKey; bool get clearApiKey; String get model; int get requestTimeoutSeconds; bool get providerEnabled; bool get generativeEnabled; bool get perceptionEnabled;
/// Create a copy of WardrobeAiSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeAiSettingsUpdateCopyWith<WardrobeAiSettingsUpdate> get copyWith => _$WardrobeAiSettingsUpdateCopyWithImpl<WardrobeAiSettingsUpdate>(this as WardrobeAiSettingsUpdate, _$identity);

  /// Serializes this WardrobeAiSettingsUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeAiSettingsUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeAiSettingsUpdate&&(identical(other.provider, _this.provider) || other.provider == _this.provider)&&(identical(other.baseUrl, _this.baseUrl) || other.baseUrl == _this.baseUrl)&&(identical(other.apiKey, _this.apiKey) || other.apiKey == _this.apiKey)&&(identical(other.clearApiKey, _this.clearApiKey) || other.clearApiKey == _this.clearApiKey)&&(identical(other.model, _this.model) || other.model == _this.model)&&(identical(other.requestTimeoutSeconds, _this.requestTimeoutSeconds) || other.requestTimeoutSeconds == _this.requestTimeoutSeconds)&&(identical(other.providerEnabled, _this.providerEnabled) || other.providerEnabled == _this.providerEnabled)&&(identical(other.generativeEnabled, _this.generativeEnabled) || other.generativeEnabled == _this.generativeEnabled)&&(identical(other.perceptionEnabled, _this.perceptionEnabled) || other.perceptionEnabled == _this.perceptionEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeAiSettingsUpdate;
  return Object.hash(runtimeType,_this.provider,_this.baseUrl,_this.apiKey,_this.clearApiKey,_this.model,_this.requestTimeoutSeconds,_this.providerEnabled,_this.generativeEnabled,_this.perceptionEnabled);
}

@override
String toString() {
  final _this = this as WardrobeAiSettingsUpdate;
  return 'WardrobeAiSettingsUpdate(provider: ${_this.provider}, baseUrl: ${_this.baseUrl}, apiKey: ${_this.apiKey}, clearApiKey: ${_this.clearApiKey}, model: ${_this.model}, requestTimeoutSeconds: ${_this.requestTimeoutSeconds}, providerEnabled: ${_this.providerEnabled}, generativeEnabled: ${_this.generativeEnabled}, perceptionEnabled: ${_this.perceptionEnabled})';
}


}

/// @nodoc
abstract mixin class $WardrobeAiSettingsUpdateCopyWith<$Res>  {
  factory $WardrobeAiSettingsUpdateCopyWith(WardrobeAiSettingsUpdate value, $Res Function(WardrobeAiSettingsUpdate) _then) = _$WardrobeAiSettingsUpdateCopyWithImpl;
@useResult
$Res call({
 String provider, String baseUrl, String? apiKey, bool clearApiKey, String model, int requestTimeoutSeconds, bool providerEnabled, bool generativeEnabled, bool perceptionEnabled
});




}
/// @nodoc
class _$WardrobeAiSettingsUpdateCopyWithImpl<$Res>
    implements $WardrobeAiSettingsUpdateCopyWith<$Res> {
  _$WardrobeAiSettingsUpdateCopyWithImpl(this._self, this._then);

  final WardrobeAiSettingsUpdate _self;
  final $Res Function(WardrobeAiSettingsUpdate) _then;

/// Create a copy of WardrobeAiSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? provider = null,Object? baseUrl = null,Object? apiKey = freezed,Object? clearApiKey = null,Object? model = null,Object? requestTimeoutSeconds = null,Object? providerEnabled = null,Object? generativeEnabled = null,Object? perceptionEnabled = null,}) {
  return _then(WardrobeAiSettingsUpdate(
provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,baseUrl: null == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String,apiKey: freezed == apiKey ? _self.apiKey : apiKey // ignore: cast_nullable_to_non_nullable
as String?,clearApiKey: null == clearApiKey ? _self.clearApiKey : clearApiKey // ignore: cast_nullable_to_non_nullable
as bool,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,requestTimeoutSeconds: null == requestTimeoutSeconds ? _self.requestTimeoutSeconds : requestTimeoutSeconds // ignore: cast_nullable_to_non_nullable
as int,providerEnabled: null == providerEnabled ? _self.providerEnabled : providerEnabled // ignore: cast_nullable_to_non_nullable
as bool,generativeEnabled: null == generativeEnabled ? _self.generativeEnabled : generativeEnabled // ignore: cast_nullable_to_non_nullable
as bool,perceptionEnabled: null == perceptionEnabled ? _self.perceptionEnabled : perceptionEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeAiSettingsUpdate].
extension WardrobeAiSettingsUpdatePatterns on WardrobeAiSettingsUpdate {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeAiSettingsUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeAiSettingsUpdate() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeAiSettingsUpdate value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeAiSettingsUpdate():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeAiSettingsUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeAiSettingsUpdate() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String provider,  String baseUrl,  String? apiKey,  bool clearApiKey,  String model,  int requestTimeoutSeconds,  bool providerEnabled,  bool generativeEnabled,  bool perceptionEnabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeAiSettingsUpdate() when $default != null:
return $default(_that.provider,_that.baseUrl,_that.apiKey,_that.clearApiKey,_that.model,_that.requestTimeoutSeconds,_that.providerEnabled,_that.generativeEnabled,_that.perceptionEnabled);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String provider,  String baseUrl,  String? apiKey,  bool clearApiKey,  String model,  int requestTimeoutSeconds,  bool providerEnabled,  bool generativeEnabled,  bool perceptionEnabled)  $default,) {final _that = this;
switch (_that) {
case _WardrobeAiSettingsUpdate():
return $default(_that.provider,_that.baseUrl,_that.apiKey,_that.clearApiKey,_that.model,_that.requestTimeoutSeconds,_that.providerEnabled,_that.generativeEnabled,_that.perceptionEnabled);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String provider,  String baseUrl,  String? apiKey,  bool clearApiKey,  String model,  int requestTimeoutSeconds,  bool providerEnabled,  bool generativeEnabled,  bool perceptionEnabled)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeAiSettingsUpdate() when $default != null:
return $default(_that.provider,_that.baseUrl,_that.apiKey,_that.clearApiKey,_that.model,_that.requestTimeoutSeconds,_that.providerEnabled,_that.generativeEnabled,_that.perceptionEnabled);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true, includeIfNull: false)
class _WardrobeAiSettingsUpdate implements WardrobeAiSettingsUpdate {
  const _WardrobeAiSettingsUpdate({required this.provider, required this.baseUrl, this.apiKey, this.clearApiKey = false, required this.model, required this.requestTimeoutSeconds, required this.providerEnabled, required this.generativeEnabled, required this.perceptionEnabled});
  factory _WardrobeAiSettingsUpdate.fromJson(Map<String, dynamic> json) => _$WardrobeAiSettingsUpdateFromJson(json);

@override final  String provider;
@override final  String baseUrl;
/// Omit to keep the currently stored key. Cannot be combined with
/// [clearApiKey].
@override final  String? apiKey;
@override@JsonKey() final  bool clearApiKey;
@override final  String model;
@override final  int requestTimeoutSeconds;
@override final  bool providerEnabled;
@override final  bool generativeEnabled;
@override final  bool perceptionEnabled;

/// Create a copy of WardrobeAiSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeAiSettingsUpdateCopyWith<_WardrobeAiSettingsUpdate> get copyWith => __$WardrobeAiSettingsUpdateCopyWithImpl<_WardrobeAiSettingsUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeAiSettingsUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeAiSettingsUpdate&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.baseUrl, baseUrl) || other.baseUrl == baseUrl)&&(identical(other.apiKey, apiKey) || other.apiKey == apiKey)&&(identical(other.clearApiKey, clearApiKey) || other.clearApiKey == clearApiKey)&&(identical(other.model, model) || other.model == model)&&(identical(other.requestTimeoutSeconds, requestTimeoutSeconds) || other.requestTimeoutSeconds == requestTimeoutSeconds)&&(identical(other.providerEnabled, providerEnabled) || other.providerEnabled == providerEnabled)&&(identical(other.generativeEnabled, generativeEnabled) || other.generativeEnabled == generativeEnabled)&&(identical(other.perceptionEnabled, perceptionEnabled) || other.perceptionEnabled == perceptionEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,provider,baseUrl,apiKey,clearApiKey,model,requestTimeoutSeconds,providerEnabled,generativeEnabled,perceptionEnabled);
}

@override
String toString() {
    return 'WardrobeAiSettingsUpdate(provider: $provider, baseUrl: $baseUrl, apiKey: $apiKey, clearApiKey: $clearApiKey, model: $model, requestTimeoutSeconds: $requestTimeoutSeconds, providerEnabled: $providerEnabled, generativeEnabled: $generativeEnabled, perceptionEnabled: $perceptionEnabled)';
}


}

/// @nodoc
abstract mixin class _$WardrobeAiSettingsUpdateCopyWith<$Res> implements $WardrobeAiSettingsUpdateCopyWith<$Res> {
  factory _$WardrobeAiSettingsUpdateCopyWith(_WardrobeAiSettingsUpdate value, $Res Function(_WardrobeAiSettingsUpdate) _then) = __$WardrobeAiSettingsUpdateCopyWithImpl;
@override @useResult
$Res call({
 String provider, String baseUrl, String? apiKey, bool clearApiKey, String model, int requestTimeoutSeconds, bool providerEnabled, bool generativeEnabled, bool perceptionEnabled
});




}
/// @nodoc
class __$WardrobeAiSettingsUpdateCopyWithImpl<$Res>
    implements _$WardrobeAiSettingsUpdateCopyWith<$Res> {
  __$WardrobeAiSettingsUpdateCopyWithImpl(this._self, this._then);

  final _WardrobeAiSettingsUpdate _self;
  final $Res Function(_WardrobeAiSettingsUpdate) _then;

/// Create a copy of WardrobeAiSettingsUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? provider = null,Object? baseUrl = null,Object? apiKey = freezed,Object? clearApiKey = null,Object? model = null,Object? requestTimeoutSeconds = null,Object? providerEnabled = null,Object? generativeEnabled = null,Object? perceptionEnabled = null,}) {
  return _then(_WardrobeAiSettingsUpdate(
provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,baseUrl: null == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String,apiKey: freezed == apiKey ? _self.apiKey : apiKey // ignore: cast_nullable_to_non_nullable
as String?,clearApiKey: null == clearApiKey ? _self.clearApiKey : clearApiKey // ignore: cast_nullable_to_non_nullable
as bool,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,requestTimeoutSeconds: null == requestTimeoutSeconds ? _self.requestTimeoutSeconds : requestTimeoutSeconds // ignore: cast_nullable_to_non_nullable
as int,providerEnabled: null == providerEnabled ? _self.providerEnabled : providerEnabled // ignore: cast_nullable_to_non_nullable
as bool,generativeEnabled: null == generativeEnabled ? _self.generativeEnabled : generativeEnabled // ignore: cast_nullable_to_non_nullable
as bool,perceptionEnabled: null == perceptionEnabled ? _self.perceptionEnabled : perceptionEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$WardrobeAiConnectionTestRequest {

 String get baseUrl; String get apiKey; String get model; bool get runLivePrompt;
/// Create a copy of WardrobeAiConnectionTestRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeAiConnectionTestRequestCopyWith<WardrobeAiConnectionTestRequest> get copyWith => _$WardrobeAiConnectionTestRequestCopyWithImpl<WardrobeAiConnectionTestRequest>(this as WardrobeAiConnectionTestRequest, _$identity);

  /// Serializes this WardrobeAiConnectionTestRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeAiConnectionTestRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeAiConnectionTestRequest&&(identical(other.baseUrl, _this.baseUrl) || other.baseUrl == _this.baseUrl)&&(identical(other.apiKey, _this.apiKey) || other.apiKey == _this.apiKey)&&(identical(other.model, _this.model) || other.model == _this.model)&&(identical(other.runLivePrompt, _this.runLivePrompt) || other.runLivePrompt == _this.runLivePrompt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeAiConnectionTestRequest;
  return Object.hash(runtimeType,_this.baseUrl,_this.apiKey,_this.model,_this.runLivePrompt);
}

@override
String toString() {
  final _this = this as WardrobeAiConnectionTestRequest;
  return 'WardrobeAiConnectionTestRequest(baseUrl: ${_this.baseUrl}, apiKey: ${_this.apiKey}, model: ${_this.model}, runLivePrompt: ${_this.runLivePrompt})';
}


}

/// @nodoc
abstract mixin class $WardrobeAiConnectionTestRequestCopyWith<$Res>  {
  factory $WardrobeAiConnectionTestRequestCopyWith(WardrobeAiConnectionTestRequest value, $Res Function(WardrobeAiConnectionTestRequest) _then) = _$WardrobeAiConnectionTestRequestCopyWithImpl;
@useResult
$Res call({
 String baseUrl, String apiKey, String model, bool runLivePrompt
});




}
/// @nodoc
class _$WardrobeAiConnectionTestRequestCopyWithImpl<$Res>
    implements $WardrobeAiConnectionTestRequestCopyWith<$Res> {
  _$WardrobeAiConnectionTestRequestCopyWithImpl(this._self, this._then);

  final WardrobeAiConnectionTestRequest _self;
  final $Res Function(WardrobeAiConnectionTestRequest) _then;

/// Create a copy of WardrobeAiConnectionTestRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? baseUrl = null,Object? apiKey = null,Object? model = null,Object? runLivePrompt = null,}) {
  return _then(WardrobeAiConnectionTestRequest(
baseUrl: null == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String,apiKey: null == apiKey ? _self.apiKey : apiKey // ignore: cast_nullable_to_non_nullable
as String,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,runLivePrompt: null == runLivePrompt ? _self.runLivePrompt : runLivePrompt // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeAiConnectionTestRequest].
extension WardrobeAiConnectionTestRequestPatterns on WardrobeAiConnectionTestRequest {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeAiConnectionTestRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeAiConnectionTestRequest() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeAiConnectionTestRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeAiConnectionTestRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeAiConnectionTestRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeAiConnectionTestRequest() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String baseUrl,  String apiKey,  String model,  bool runLivePrompt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeAiConnectionTestRequest() when $default != null:
return $default(_that.baseUrl,_that.apiKey,_that.model,_that.runLivePrompt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String baseUrl,  String apiKey,  String model,  bool runLivePrompt)  $default,) {final _that = this;
switch (_that) {
case _WardrobeAiConnectionTestRequest():
return $default(_that.baseUrl,_that.apiKey,_that.model,_that.runLivePrompt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String baseUrl,  String apiKey,  String model,  bool runLivePrompt)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeAiConnectionTestRequest() when $default != null:
return $default(_that.baseUrl,_that.apiKey,_that.model,_that.runLivePrompt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeAiConnectionTestRequest implements WardrobeAiConnectionTestRequest {
  const _WardrobeAiConnectionTestRequest({this.baseUrl = '', this.apiKey = '', this.model = '', this.runLivePrompt = false});
  factory _WardrobeAiConnectionTestRequest.fromJson(Map<String, dynamic> json) => _$WardrobeAiConnectionTestRequestFromJson(json);

@override@JsonKey() final  String baseUrl;
@override@JsonKey() final  String apiKey;
@override@JsonKey() final  String model;
@override@JsonKey() final  bool runLivePrompt;

/// Create a copy of WardrobeAiConnectionTestRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeAiConnectionTestRequestCopyWith<_WardrobeAiConnectionTestRequest> get copyWith => __$WardrobeAiConnectionTestRequestCopyWithImpl<_WardrobeAiConnectionTestRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeAiConnectionTestRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeAiConnectionTestRequest&&(identical(other.baseUrl, baseUrl) || other.baseUrl == baseUrl)&&(identical(other.apiKey, apiKey) || other.apiKey == apiKey)&&(identical(other.model, model) || other.model == model)&&(identical(other.runLivePrompt, runLivePrompt) || other.runLivePrompt == runLivePrompt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,baseUrl,apiKey,model,runLivePrompt);
}

@override
String toString() {
    return 'WardrobeAiConnectionTestRequest(baseUrl: $baseUrl, apiKey: $apiKey, model: $model, runLivePrompt: $runLivePrompt)';
}


}

/// @nodoc
abstract mixin class _$WardrobeAiConnectionTestRequestCopyWith<$Res> implements $WardrobeAiConnectionTestRequestCopyWith<$Res> {
  factory _$WardrobeAiConnectionTestRequestCopyWith(_WardrobeAiConnectionTestRequest value, $Res Function(_WardrobeAiConnectionTestRequest) _then) = __$WardrobeAiConnectionTestRequestCopyWithImpl;
@override @useResult
$Res call({
 String baseUrl, String apiKey, String model, bool runLivePrompt
});




}
/// @nodoc
class __$WardrobeAiConnectionTestRequestCopyWithImpl<$Res>
    implements _$WardrobeAiConnectionTestRequestCopyWith<$Res> {
  __$WardrobeAiConnectionTestRequestCopyWithImpl(this._self, this._then);

  final _WardrobeAiConnectionTestRequest _self;
  final $Res Function(_WardrobeAiConnectionTestRequest) _then;

/// Create a copy of WardrobeAiConnectionTestRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? baseUrl = null,Object? apiKey = null,Object? model = null,Object? runLivePrompt = null,}) {
  return _then(_WardrobeAiConnectionTestRequest(
baseUrl: null == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String,apiKey: null == apiKey ? _self.apiKey : apiKey // ignore: cast_nullable_to_non_nullable
as String,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,runLivePrompt: null == runLivePrompt ? _self.runLivePrompt : runLivePrompt // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$WardrobeAiModelOption {

 String get id;/// `omitempty` server-side — fall back to [id] when blank.
 String get displayName;
/// Create a copy of WardrobeAiModelOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeAiModelOptionCopyWith<WardrobeAiModelOption> get copyWith => _$WardrobeAiModelOptionCopyWithImpl<WardrobeAiModelOption>(this as WardrobeAiModelOption, _$identity);

  /// Serializes this WardrobeAiModelOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeAiModelOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeAiModelOption&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.displayName, _this.displayName) || other.displayName == _this.displayName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeAiModelOption;
  return Object.hash(runtimeType,_this.id,_this.displayName);
}

@override
String toString() {
  final _this = this as WardrobeAiModelOption;
  return 'WardrobeAiModelOption(id: ${_this.id}, displayName: ${_this.displayName})';
}


}

/// @nodoc
abstract mixin class $WardrobeAiModelOptionCopyWith<$Res>  {
  factory $WardrobeAiModelOptionCopyWith(WardrobeAiModelOption value, $Res Function(WardrobeAiModelOption) _then) = _$WardrobeAiModelOptionCopyWithImpl;
@useResult
$Res call({
 String id, String displayName
});




}
/// @nodoc
class _$WardrobeAiModelOptionCopyWithImpl<$Res>
    implements $WardrobeAiModelOptionCopyWith<$Res> {
  _$WardrobeAiModelOptionCopyWithImpl(this._self, this._then);

  final WardrobeAiModelOption _self;
  final $Res Function(WardrobeAiModelOption) _then;

/// Create a copy of WardrobeAiModelOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? displayName = null,}) {
  return _then(WardrobeAiModelOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeAiModelOption].
extension WardrobeAiModelOptionPatterns on WardrobeAiModelOption {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeAiModelOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeAiModelOption() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeAiModelOption value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeAiModelOption():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeAiModelOption value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeAiModelOption() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String displayName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeAiModelOption() when $default != null:
return $default(_that.id,_that.displayName);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String displayName)  $default,) {final _that = this;
switch (_that) {
case _WardrobeAiModelOption():
return $default(_that.id,_that.displayName);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String displayName)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeAiModelOption() when $default != null:
return $default(_that.id,_that.displayName);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeAiModelOption implements WardrobeAiModelOption {
  const _WardrobeAiModelOption({required this.id, this.displayName = ''});
  factory _WardrobeAiModelOption.fromJson(Map<String, dynamic> json) => _$WardrobeAiModelOptionFromJson(json);

@override final  String id;
/// `omitempty` server-side — fall back to [id] when blank.
@override@JsonKey() final  String displayName;

/// Create a copy of WardrobeAiModelOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeAiModelOptionCopyWith<_WardrobeAiModelOption> get copyWith => __$WardrobeAiModelOptionCopyWithImpl<_WardrobeAiModelOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeAiModelOptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeAiModelOption&&(identical(other.id, id) || other.id == id)&&(identical(other.displayName, displayName) || other.displayName == displayName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,displayName);
}

@override
String toString() {
    return 'WardrobeAiModelOption(id: $id, displayName: $displayName)';
}


}

/// @nodoc
abstract mixin class _$WardrobeAiModelOptionCopyWith<$Res> implements $WardrobeAiModelOptionCopyWith<$Res> {
  factory _$WardrobeAiModelOptionCopyWith(_WardrobeAiModelOption value, $Res Function(_WardrobeAiModelOption) _then) = __$WardrobeAiModelOptionCopyWithImpl;
@override @useResult
$Res call({
 String id, String displayName
});




}
/// @nodoc
class __$WardrobeAiModelOptionCopyWithImpl<$Res>
    implements _$WardrobeAiModelOptionCopyWith<$Res> {
  __$WardrobeAiModelOptionCopyWithImpl(this._self, this._then);

  final _WardrobeAiModelOption _self;
  final $Res Function(_WardrobeAiModelOption) _then;

/// Create a copy of WardrobeAiModelOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? displayName = null,}) {
  return _then(_WardrobeAiModelOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardrobeAiConnectionTestResult {

/// `ready` | `error`.
 String get status; String get errorCode; List<WardrobeAiModelOption> get models; bool get selectedModelAvailable;/// `not_run` | `ok` | `error`.
 String get livePrompt; String get livePromptErrorCode; bool get persisted;
/// Create a copy of WardrobeAiConnectionTestResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeAiConnectionTestResultCopyWith<WardrobeAiConnectionTestResult> get copyWith => _$WardrobeAiConnectionTestResultCopyWithImpl<WardrobeAiConnectionTestResult>(this as WardrobeAiConnectionTestResult, _$identity);

  /// Serializes this WardrobeAiConnectionTestResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeAiConnectionTestResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeAiConnectionTestResult&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.errorCode, _this.errorCode) || other.errorCode == _this.errorCode)&&const DeepCollectionEquality().equals(other.models, _this.models)&&(identical(other.selectedModelAvailable, _this.selectedModelAvailable) || other.selectedModelAvailable == _this.selectedModelAvailable)&&(identical(other.livePrompt, _this.livePrompt) || other.livePrompt == _this.livePrompt)&&(identical(other.livePromptErrorCode, _this.livePromptErrorCode) || other.livePromptErrorCode == _this.livePromptErrorCode)&&(identical(other.persisted, _this.persisted) || other.persisted == _this.persisted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeAiConnectionTestResult;
  return Object.hash(runtimeType,_this.status,_this.errorCode,const DeepCollectionEquality().hash(_this.models),_this.selectedModelAvailable,_this.livePrompt,_this.livePromptErrorCode,_this.persisted);
}

@override
String toString() {
  final _this = this as WardrobeAiConnectionTestResult;
  return 'WardrobeAiConnectionTestResult(status: ${_this.status}, errorCode: ${_this.errorCode}, models: ${_this.models}, selectedModelAvailable: ${_this.selectedModelAvailable}, livePrompt: ${_this.livePrompt}, livePromptErrorCode: ${_this.livePromptErrorCode}, persisted: ${_this.persisted})';
}


}

/// @nodoc
abstract mixin class $WardrobeAiConnectionTestResultCopyWith<$Res>  {
  factory $WardrobeAiConnectionTestResultCopyWith(WardrobeAiConnectionTestResult value, $Res Function(WardrobeAiConnectionTestResult) _then) = _$WardrobeAiConnectionTestResultCopyWithImpl;
@useResult
$Res call({
 String status, String errorCode, List<WardrobeAiModelOption> models, bool selectedModelAvailable, String livePrompt, String livePromptErrorCode, bool persisted
});




}
/// @nodoc
class _$WardrobeAiConnectionTestResultCopyWithImpl<$Res>
    implements $WardrobeAiConnectionTestResultCopyWith<$Res> {
  _$WardrobeAiConnectionTestResultCopyWithImpl(this._self, this._then);

  final WardrobeAiConnectionTestResult _self;
  final $Res Function(WardrobeAiConnectionTestResult) _then;

/// Create a copy of WardrobeAiConnectionTestResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? errorCode = null,Object? models = null,Object? selectedModelAvailable = null,Object? livePrompt = null,Object? livePromptErrorCode = null,Object? persisted = null,}) {
  return _then(WardrobeAiConnectionTestResult(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,errorCode: null == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String,models: null == models ? _self.models : models // ignore: cast_nullable_to_non_nullable
as List<WardrobeAiModelOption>,selectedModelAvailable: null == selectedModelAvailable ? _self.selectedModelAvailable : selectedModelAvailable // ignore: cast_nullable_to_non_nullable
as bool,livePrompt: null == livePrompt ? _self.livePrompt : livePrompt // ignore: cast_nullable_to_non_nullable
as String,livePromptErrorCode: null == livePromptErrorCode ? _self.livePromptErrorCode : livePromptErrorCode // ignore: cast_nullable_to_non_nullable
as String,persisted: null == persisted ? _self.persisted : persisted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeAiConnectionTestResult].
extension WardrobeAiConnectionTestResultPatterns on WardrobeAiConnectionTestResult {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeAiConnectionTestResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeAiConnectionTestResult() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeAiConnectionTestResult value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeAiConnectionTestResult():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeAiConnectionTestResult value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeAiConnectionTestResult() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String status,  String errorCode,  List<WardrobeAiModelOption> models,  bool selectedModelAvailable,  String livePrompt,  String livePromptErrorCode,  bool persisted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeAiConnectionTestResult() when $default != null:
return $default(_that.status,_that.errorCode,_that.models,_that.selectedModelAvailable,_that.livePrompt,_that.livePromptErrorCode,_that.persisted);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String status,  String errorCode,  List<WardrobeAiModelOption> models,  bool selectedModelAvailable,  String livePrompt,  String livePromptErrorCode,  bool persisted)  $default,) {final _that = this;
switch (_that) {
case _WardrobeAiConnectionTestResult():
return $default(_that.status,_that.errorCode,_that.models,_that.selectedModelAvailable,_that.livePrompt,_that.livePromptErrorCode,_that.persisted);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String status,  String errorCode,  List<WardrobeAiModelOption> models,  bool selectedModelAvailable,  String livePrompt,  String livePromptErrorCode,  bool persisted)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeAiConnectionTestResult() when $default != null:
return $default(_that.status,_that.errorCode,_that.models,_that.selectedModelAvailable,_that.livePrompt,_that.livePromptErrorCode,_that.persisted);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeAiConnectionTestResult implements WardrobeAiConnectionTestResult {
  const _WardrobeAiConnectionTestResult({required this.status, this.errorCode = '',  List<WardrobeAiModelOption> models = const <WardrobeAiModelOption>[], this.selectedModelAvailable = false, this.livePrompt = 'not_run', this.livePromptErrorCode = '', this.persisted = false}): _models = models;
  factory _WardrobeAiConnectionTestResult.fromJson(Map<String, dynamic> json) => _$WardrobeAiConnectionTestResultFromJson(json);

/// `ready` | `error`.
@override final  String status;
@override@JsonKey() final  String errorCode;
 final  List<WardrobeAiModelOption> _models;
@override@JsonKey() List<WardrobeAiModelOption> get models {
  if (_models is EqualUnmodifiableListView) return _models;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_models);
}

@override@JsonKey() final  bool selectedModelAvailable;
/// `not_run` | `ok` | `error`.
@override@JsonKey() final  String livePrompt;
@override@JsonKey() final  String livePromptErrorCode;
@override@JsonKey() final  bool persisted;

/// Create a copy of WardrobeAiConnectionTestResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeAiConnectionTestResultCopyWith<_WardrobeAiConnectionTestResult> get copyWith => __$WardrobeAiConnectionTestResultCopyWithImpl<_WardrobeAiConnectionTestResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeAiConnectionTestResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeAiConnectionTestResult&&(identical(other.status, status) || other.status == status)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode)&&const DeepCollectionEquality().equals(other.models, _models)&&(identical(other.selectedModelAvailable, selectedModelAvailable) || other.selectedModelAvailable == selectedModelAvailable)&&(identical(other.livePrompt, livePrompt) || other.livePrompt == livePrompt)&&(identical(other.livePromptErrorCode, livePromptErrorCode) || other.livePromptErrorCode == livePromptErrorCode)&&(identical(other.persisted, persisted) || other.persisted == persisted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status,errorCode,const DeepCollectionEquality().hash(_models),selectedModelAvailable,livePrompt,livePromptErrorCode,persisted);
}

@override
String toString() {
    return 'WardrobeAiConnectionTestResult(status: $status, errorCode: $errorCode, models: $models, selectedModelAvailable: $selectedModelAvailable, livePrompt: $livePrompt, livePromptErrorCode: $livePromptErrorCode, persisted: $persisted)';
}


}

/// @nodoc
abstract mixin class _$WardrobeAiConnectionTestResultCopyWith<$Res> implements $WardrobeAiConnectionTestResultCopyWith<$Res> {
  factory _$WardrobeAiConnectionTestResultCopyWith(_WardrobeAiConnectionTestResult value, $Res Function(_WardrobeAiConnectionTestResult) _then) = __$WardrobeAiConnectionTestResultCopyWithImpl;
@override @useResult
$Res call({
 String status, String errorCode, List<WardrobeAiModelOption> models, bool selectedModelAvailable, String livePrompt, String livePromptErrorCode, bool persisted
});




}
/// @nodoc
class __$WardrobeAiConnectionTestResultCopyWithImpl<$Res>
    implements _$WardrobeAiConnectionTestResultCopyWith<$Res> {
  __$WardrobeAiConnectionTestResultCopyWithImpl(this._self, this._then);

  final _WardrobeAiConnectionTestResult _self;
  final $Res Function(_WardrobeAiConnectionTestResult) _then;

/// Create a copy of WardrobeAiConnectionTestResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? errorCode = null,Object? models = null,Object? selectedModelAvailable = null,Object? livePrompt = null,Object? livePromptErrorCode = null,Object? persisted = null,}) {
  return _then(_WardrobeAiConnectionTestResult(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,errorCode: null == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String,models: null == models ? _self._models : models // ignore: cast_nullable_to_non_nullable
as List<WardrobeAiModelOption>,selectedModelAvailable: null == selectedModelAvailable ? _self.selectedModelAvailable : selectedModelAvailable // ignore: cast_nullable_to_non_nullable
as bool,livePrompt: null == livePrompt ? _self.livePrompt : livePrompt // ignore: cast_nullable_to_non_nullable
as String,livePromptErrorCode: null == livePromptErrorCode ? _self.livePromptErrorCode : livePromptErrorCode // ignore: cast_nullable_to_non_nullable
as String,persisted: null == persisted ? _self.persisted : persisted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$WardrobePerceptionFlag {

 bool get enabled; int? get lastBatchTotal; int? get lastBatchAccepted; int? get lastBatchRejected; int? get lastBatchSuppressed; int? get lastBatchDurationMs; DateTime? get lastBatchAt;
/// Create a copy of WardrobePerceptionFlag
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobePerceptionFlagCopyWith<WardrobePerceptionFlag> get copyWith => _$WardrobePerceptionFlagCopyWithImpl<WardrobePerceptionFlag>(this as WardrobePerceptionFlag, _$identity);

  /// Serializes this WardrobePerceptionFlag to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobePerceptionFlag;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobePerceptionFlag&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.lastBatchTotal, _this.lastBatchTotal) || other.lastBatchTotal == _this.lastBatchTotal)&&(identical(other.lastBatchAccepted, _this.lastBatchAccepted) || other.lastBatchAccepted == _this.lastBatchAccepted)&&(identical(other.lastBatchRejected, _this.lastBatchRejected) || other.lastBatchRejected == _this.lastBatchRejected)&&(identical(other.lastBatchSuppressed, _this.lastBatchSuppressed) || other.lastBatchSuppressed == _this.lastBatchSuppressed)&&(identical(other.lastBatchDurationMs, _this.lastBatchDurationMs) || other.lastBatchDurationMs == _this.lastBatchDurationMs)&&(identical(other.lastBatchAt, _this.lastBatchAt) || other.lastBatchAt == _this.lastBatchAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobePerceptionFlag;
  return Object.hash(runtimeType,_this.enabled,_this.lastBatchTotal,_this.lastBatchAccepted,_this.lastBatchRejected,_this.lastBatchSuppressed,_this.lastBatchDurationMs,_this.lastBatchAt);
}

@override
String toString() {
  final _this = this as WardrobePerceptionFlag;
  return 'WardrobePerceptionFlag(enabled: ${_this.enabled}, lastBatchTotal: ${_this.lastBatchTotal}, lastBatchAccepted: ${_this.lastBatchAccepted}, lastBatchRejected: ${_this.lastBatchRejected}, lastBatchSuppressed: ${_this.lastBatchSuppressed}, lastBatchDurationMs: ${_this.lastBatchDurationMs}, lastBatchAt: ${_this.lastBatchAt})';
}


}

/// @nodoc
abstract mixin class $WardrobePerceptionFlagCopyWith<$Res>  {
  factory $WardrobePerceptionFlagCopyWith(WardrobePerceptionFlag value, $Res Function(WardrobePerceptionFlag) _then) = _$WardrobePerceptionFlagCopyWithImpl;
@useResult
$Res call({
 bool enabled, int? lastBatchTotal, int? lastBatchAccepted, int? lastBatchRejected, int? lastBatchSuppressed, int? lastBatchDurationMs, DateTime? lastBatchAt
});




}
/// @nodoc
class _$WardrobePerceptionFlagCopyWithImpl<$Res>
    implements $WardrobePerceptionFlagCopyWith<$Res> {
  _$WardrobePerceptionFlagCopyWithImpl(this._self, this._then);

  final WardrobePerceptionFlag _self;
  final $Res Function(WardrobePerceptionFlag) _then;

/// Create a copy of WardrobePerceptionFlag
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,Object? lastBatchTotal = freezed,Object? lastBatchAccepted = freezed,Object? lastBatchRejected = freezed,Object? lastBatchSuppressed = freezed,Object? lastBatchDurationMs = freezed,Object? lastBatchAt = freezed,}) {
  return _then(WardrobePerceptionFlag(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,lastBatchTotal: freezed == lastBatchTotal ? _self.lastBatchTotal : lastBatchTotal // ignore: cast_nullable_to_non_nullable
as int?,lastBatchAccepted: freezed == lastBatchAccepted ? _self.lastBatchAccepted : lastBatchAccepted // ignore: cast_nullable_to_non_nullable
as int?,lastBatchRejected: freezed == lastBatchRejected ? _self.lastBatchRejected : lastBatchRejected // ignore: cast_nullable_to_non_nullable
as int?,lastBatchSuppressed: freezed == lastBatchSuppressed ? _self.lastBatchSuppressed : lastBatchSuppressed // ignore: cast_nullable_to_non_nullable
as int?,lastBatchDurationMs: freezed == lastBatchDurationMs ? _self.lastBatchDurationMs : lastBatchDurationMs // ignore: cast_nullable_to_non_nullable
as int?,lastBatchAt: freezed == lastBatchAt ? _self.lastBatchAt : lastBatchAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobePerceptionFlag].
extension WardrobePerceptionFlagPatterns on WardrobePerceptionFlag {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobePerceptionFlag value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobePerceptionFlag() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobePerceptionFlag value)  $default,){
final _that = this;
switch (_that) {
case _WardrobePerceptionFlag():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobePerceptionFlag value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobePerceptionFlag() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled,  int? lastBatchTotal,  int? lastBatchAccepted,  int? lastBatchRejected,  int? lastBatchSuppressed,  int? lastBatchDurationMs,  DateTime? lastBatchAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobePerceptionFlag() when $default != null:
return $default(_that.enabled,_that.lastBatchTotal,_that.lastBatchAccepted,_that.lastBatchRejected,_that.lastBatchSuppressed,_that.lastBatchDurationMs,_that.lastBatchAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled,  int? lastBatchTotal,  int? lastBatchAccepted,  int? lastBatchRejected,  int? lastBatchSuppressed,  int? lastBatchDurationMs,  DateTime? lastBatchAt)  $default,) {final _that = this;
switch (_that) {
case _WardrobePerceptionFlag():
return $default(_that.enabled,_that.lastBatchTotal,_that.lastBatchAccepted,_that.lastBatchRejected,_that.lastBatchSuppressed,_that.lastBatchDurationMs,_that.lastBatchAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled,  int? lastBatchTotal,  int? lastBatchAccepted,  int? lastBatchRejected,  int? lastBatchSuppressed,  int? lastBatchDurationMs,  DateTime? lastBatchAt)?  $default,) {final _that = this;
switch (_that) {
case _WardrobePerceptionFlag() when $default != null:
return $default(_that.enabled,_that.lastBatchTotal,_that.lastBatchAccepted,_that.lastBatchRejected,_that.lastBatchSuppressed,_that.lastBatchDurationMs,_that.lastBatchAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobePerceptionFlag implements WardrobePerceptionFlag {
  const _WardrobePerceptionFlag({required this.enabled, this.lastBatchTotal, this.lastBatchAccepted, this.lastBatchRejected, this.lastBatchSuppressed, this.lastBatchDurationMs, this.lastBatchAt});
  factory _WardrobePerceptionFlag.fromJson(Map<String, dynamic> json) => _$WardrobePerceptionFlagFromJson(json);

@override final  bool enabled;
@override final  int? lastBatchTotal;
@override final  int? lastBatchAccepted;
@override final  int? lastBatchRejected;
@override final  int? lastBatchSuppressed;
@override final  int? lastBatchDurationMs;
@override final  DateTime? lastBatchAt;

/// Create a copy of WardrobePerceptionFlag
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobePerceptionFlagCopyWith<_WardrobePerceptionFlag> get copyWith => __$WardrobePerceptionFlagCopyWithImpl<_WardrobePerceptionFlag>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobePerceptionFlagToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobePerceptionFlag&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.lastBatchTotal, lastBatchTotal) || other.lastBatchTotal == lastBatchTotal)&&(identical(other.lastBatchAccepted, lastBatchAccepted) || other.lastBatchAccepted == lastBatchAccepted)&&(identical(other.lastBatchRejected, lastBatchRejected) || other.lastBatchRejected == lastBatchRejected)&&(identical(other.lastBatchSuppressed, lastBatchSuppressed) || other.lastBatchSuppressed == lastBatchSuppressed)&&(identical(other.lastBatchDurationMs, lastBatchDurationMs) || other.lastBatchDurationMs == lastBatchDurationMs)&&(identical(other.lastBatchAt, lastBatchAt) || other.lastBatchAt == lastBatchAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,enabled,lastBatchTotal,lastBatchAccepted,lastBatchRejected,lastBatchSuppressed,lastBatchDurationMs,lastBatchAt);
}

@override
String toString() {
    return 'WardrobePerceptionFlag(enabled: $enabled, lastBatchTotal: $lastBatchTotal, lastBatchAccepted: $lastBatchAccepted, lastBatchRejected: $lastBatchRejected, lastBatchSuppressed: $lastBatchSuppressed, lastBatchDurationMs: $lastBatchDurationMs, lastBatchAt: $lastBatchAt)';
}


}

/// @nodoc
abstract mixin class _$WardrobePerceptionFlagCopyWith<$Res> implements $WardrobePerceptionFlagCopyWith<$Res> {
  factory _$WardrobePerceptionFlagCopyWith(_WardrobePerceptionFlag value, $Res Function(_WardrobePerceptionFlag) _then) = __$WardrobePerceptionFlagCopyWithImpl;
@override @useResult
$Res call({
 bool enabled, int? lastBatchTotal, int? lastBatchAccepted, int? lastBatchRejected, int? lastBatchSuppressed, int? lastBatchDurationMs, DateTime? lastBatchAt
});




}
/// @nodoc
class __$WardrobePerceptionFlagCopyWithImpl<$Res>
    implements _$WardrobePerceptionFlagCopyWith<$Res> {
  __$WardrobePerceptionFlagCopyWithImpl(this._self, this._then);

  final _WardrobePerceptionFlag _self;
  final $Res Function(_WardrobePerceptionFlag) _then;

/// Create a copy of WardrobePerceptionFlag
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,Object? lastBatchTotal = freezed,Object? lastBatchAccepted = freezed,Object? lastBatchRejected = freezed,Object? lastBatchSuppressed = freezed,Object? lastBatchDurationMs = freezed,Object? lastBatchAt = freezed,}) {
  return _then(_WardrobePerceptionFlag(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,lastBatchTotal: freezed == lastBatchTotal ? _self.lastBatchTotal : lastBatchTotal // ignore: cast_nullable_to_non_nullable
as int?,lastBatchAccepted: freezed == lastBatchAccepted ? _self.lastBatchAccepted : lastBatchAccepted // ignore: cast_nullable_to_non_nullable
as int?,lastBatchRejected: freezed == lastBatchRejected ? _self.lastBatchRejected : lastBatchRejected // ignore: cast_nullable_to_non_nullable
as int?,lastBatchSuppressed: freezed == lastBatchSuppressed ? _self.lastBatchSuppressed : lastBatchSuppressed // ignore: cast_nullable_to_non_nullable
as int?,lastBatchDurationMs: freezed == lastBatchDurationMs ? _self.lastBatchDurationMs : lastBatchDurationMs // ignore: cast_nullable_to_non_nullable
as int?,lastBatchAt: freezed == lastBatchAt ? _self.lastBatchAt : lastBatchAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$WardrobeSuggestionKindStat {

 String get kind; double get acceptRate;@JsonKey(name: 'total_30d') int get total30d; bool get belowThreshold;
/// Create a copy of WardrobeSuggestionKindStat
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeSuggestionKindStatCopyWith<WardrobeSuggestionKindStat> get copyWith => _$WardrobeSuggestionKindStatCopyWithImpl<WardrobeSuggestionKindStat>(this as WardrobeSuggestionKindStat, _$identity);

  /// Serializes this WardrobeSuggestionKindStat to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeSuggestionKindStat;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeSuggestionKindStat&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.acceptRate, _this.acceptRate) || other.acceptRate == _this.acceptRate)&&(identical(other.total30d, _this.total30d) || other.total30d == _this.total30d)&&(identical(other.belowThreshold, _this.belowThreshold) || other.belowThreshold == _this.belowThreshold));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeSuggestionKindStat;
  return Object.hash(runtimeType,_this.kind,_this.acceptRate,_this.total30d,_this.belowThreshold);
}

@override
String toString() {
  final _this = this as WardrobeSuggestionKindStat;
  return 'WardrobeSuggestionKindStat(kind: ${_this.kind}, acceptRate: ${_this.acceptRate}, total30d: ${_this.total30d}, belowThreshold: ${_this.belowThreshold})';
}


}

/// @nodoc
abstract mixin class $WardrobeSuggestionKindStatCopyWith<$Res>  {
  factory $WardrobeSuggestionKindStatCopyWith(WardrobeSuggestionKindStat value, $Res Function(WardrobeSuggestionKindStat) _then) = _$WardrobeSuggestionKindStatCopyWithImpl;
@useResult
$Res call({
 String kind, double acceptRate,@JsonKey(name: 'total_30d') int total30d, bool belowThreshold
});




}
/// @nodoc
class _$WardrobeSuggestionKindStatCopyWithImpl<$Res>
    implements $WardrobeSuggestionKindStatCopyWith<$Res> {
  _$WardrobeSuggestionKindStatCopyWithImpl(this._self, this._then);

  final WardrobeSuggestionKindStat _self;
  final $Res Function(WardrobeSuggestionKindStat) _then;

/// Create a copy of WardrobeSuggestionKindStat
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? acceptRate = null,Object? total30d = null,Object? belowThreshold = null,}) {
  return _then(WardrobeSuggestionKindStat(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,acceptRate: null == acceptRate ? _self.acceptRate : acceptRate // ignore: cast_nullable_to_non_nullable
as double,total30d: null == total30d ? _self.total30d : total30d // ignore: cast_nullable_to_non_nullable
as int,belowThreshold: null == belowThreshold ? _self.belowThreshold : belowThreshold // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeSuggestionKindStat].
extension WardrobeSuggestionKindStatPatterns on WardrobeSuggestionKindStat {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeSuggestionKindStat value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeSuggestionKindStat() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeSuggestionKindStat value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeSuggestionKindStat():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeSuggestionKindStat value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeSuggestionKindStat() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kind,  double acceptRate, @JsonKey(name: 'total_30d')  int total30d,  bool belowThreshold)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeSuggestionKindStat() when $default != null:
return $default(_that.kind,_that.acceptRate,_that.total30d,_that.belowThreshold);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kind,  double acceptRate, @JsonKey(name: 'total_30d')  int total30d,  bool belowThreshold)  $default,) {final _that = this;
switch (_that) {
case _WardrobeSuggestionKindStat():
return $default(_that.kind,_that.acceptRate,_that.total30d,_that.belowThreshold);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kind,  double acceptRate, @JsonKey(name: 'total_30d')  int total30d,  bool belowThreshold)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeSuggestionKindStat() when $default != null:
return $default(_that.kind,_that.acceptRate,_that.total30d,_that.belowThreshold);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeSuggestionKindStat implements WardrobeSuggestionKindStat {
  const _WardrobeSuggestionKindStat({required this.kind, required this.acceptRate, @JsonKey(name: 'total_30d') required this.total30d, required this.belowThreshold});
  factory _WardrobeSuggestionKindStat.fromJson(Map<String, dynamic> json) => _$WardrobeSuggestionKindStatFromJson(json);

@override final  String kind;
@override final  double acceptRate;
@override@JsonKey(name: 'total_30d') final  int total30d;
@override final  bool belowThreshold;

/// Create a copy of WardrobeSuggestionKindStat
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeSuggestionKindStatCopyWith<_WardrobeSuggestionKindStat> get copyWith => __$WardrobeSuggestionKindStatCopyWithImpl<_WardrobeSuggestionKindStat>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeSuggestionKindStatToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeSuggestionKindStat&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.acceptRate, acceptRate) || other.acceptRate == acceptRate)&&(identical(other.total30d, total30d) || other.total30d == total30d)&&(identical(other.belowThreshold, belowThreshold) || other.belowThreshold == belowThreshold));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kind,acceptRate,total30d,belowThreshold);
}

@override
String toString() {
    return 'WardrobeSuggestionKindStat(kind: $kind, acceptRate: $acceptRate, total30d: $total30d, belowThreshold: $belowThreshold)';
}


}

/// @nodoc
abstract mixin class _$WardrobeSuggestionKindStatCopyWith<$Res> implements $WardrobeSuggestionKindStatCopyWith<$Res> {
  factory _$WardrobeSuggestionKindStatCopyWith(_WardrobeSuggestionKindStat value, $Res Function(_WardrobeSuggestionKindStat) _then) = __$WardrobeSuggestionKindStatCopyWithImpl;
@override @useResult
$Res call({
 String kind, double acceptRate,@JsonKey(name: 'total_30d') int total30d, bool belowThreshold
});




}
/// @nodoc
class __$WardrobeSuggestionKindStatCopyWithImpl<$Res>
    implements _$WardrobeSuggestionKindStatCopyWith<$Res> {
  __$WardrobeSuggestionKindStatCopyWithImpl(this._self, this._then);

  final _WardrobeSuggestionKindStat _self;
  final $Res Function(_WardrobeSuggestionKindStat) _then;

/// Create a copy of WardrobeSuggestionKindStat
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? acceptRate = null,Object? total30d = null,Object? belowThreshold = null,}) {
  return _then(_WardrobeSuggestionKindStat(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,acceptRate: null == acceptRate ? _self.acceptRate : acceptRate // ignore: cast_nullable_to_non_nullable
as double,total30d: null == total30d ? _self.total30d : total30d // ignore: cast_nullable_to_non_nullable
as int,belowThreshold: null == belowThreshold ? _self.belowThreshold : belowThreshold // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$WardrobeSuggestionsFlag {

 bool get enabled; List<WardrobeSuggestionKindStat> get perKind;
/// Create a copy of WardrobeSuggestionsFlag
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeSuggestionsFlagCopyWith<WardrobeSuggestionsFlag> get copyWith => _$WardrobeSuggestionsFlagCopyWithImpl<WardrobeSuggestionsFlag>(this as WardrobeSuggestionsFlag, _$identity);

  /// Serializes this WardrobeSuggestionsFlag to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeSuggestionsFlag;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeSuggestionsFlag&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&const DeepCollectionEquality().equals(other.perKind, _this.perKind));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeSuggestionsFlag;
  return Object.hash(runtimeType,_this.enabled,const DeepCollectionEquality().hash(_this.perKind));
}

@override
String toString() {
  final _this = this as WardrobeSuggestionsFlag;
  return 'WardrobeSuggestionsFlag(enabled: ${_this.enabled}, perKind: ${_this.perKind})';
}


}

/// @nodoc
abstract mixin class $WardrobeSuggestionsFlagCopyWith<$Res>  {
  factory $WardrobeSuggestionsFlagCopyWith(WardrobeSuggestionsFlag value, $Res Function(WardrobeSuggestionsFlag) _then) = _$WardrobeSuggestionsFlagCopyWithImpl;
@useResult
$Res call({
 bool enabled, List<WardrobeSuggestionKindStat> perKind
});




}
/// @nodoc
class _$WardrobeSuggestionsFlagCopyWithImpl<$Res>
    implements $WardrobeSuggestionsFlagCopyWith<$Res> {
  _$WardrobeSuggestionsFlagCopyWithImpl(this._self, this._then);

  final WardrobeSuggestionsFlag _self;
  final $Res Function(WardrobeSuggestionsFlag) _then;

/// Create a copy of WardrobeSuggestionsFlag
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,Object? perKind = null,}) {
  return _then(WardrobeSuggestionsFlag(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,perKind: null == perKind ? _self.perKind : perKind // ignore: cast_nullable_to_non_nullable
as List<WardrobeSuggestionKindStat>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeSuggestionsFlag].
extension WardrobeSuggestionsFlagPatterns on WardrobeSuggestionsFlag {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeSuggestionsFlag value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeSuggestionsFlag() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeSuggestionsFlag value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeSuggestionsFlag():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeSuggestionsFlag value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeSuggestionsFlag() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled,  List<WardrobeSuggestionKindStat> perKind)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeSuggestionsFlag() when $default != null:
return $default(_that.enabled,_that.perKind);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled,  List<WardrobeSuggestionKindStat> perKind)  $default,) {final _that = this;
switch (_that) {
case _WardrobeSuggestionsFlag():
return $default(_that.enabled,_that.perKind);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled,  List<WardrobeSuggestionKindStat> perKind)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeSuggestionsFlag() when $default != null:
return $default(_that.enabled,_that.perKind);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeSuggestionsFlag implements WardrobeSuggestionsFlag {
  const _WardrobeSuggestionsFlag({required this.enabled,  List<WardrobeSuggestionKindStat> perKind = const <WardrobeSuggestionKindStat>[]}): _perKind = perKind;
  factory _WardrobeSuggestionsFlag.fromJson(Map<String, dynamic> json) => _$WardrobeSuggestionsFlagFromJson(json);

@override final  bool enabled;
 final  List<WardrobeSuggestionKindStat> _perKind;
@override@JsonKey() List<WardrobeSuggestionKindStat> get perKind {
  if (_perKind is EqualUnmodifiableListView) return _perKind;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_perKind);
}


/// Create a copy of WardrobeSuggestionsFlag
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeSuggestionsFlagCopyWith<_WardrobeSuggestionsFlag> get copyWith => __$WardrobeSuggestionsFlagCopyWithImpl<_WardrobeSuggestionsFlag>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeSuggestionsFlagToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeSuggestionsFlag&&(identical(other.enabled, enabled) || other.enabled == enabled)&&const DeepCollectionEquality().equals(other.perKind, _perKind));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,enabled,const DeepCollectionEquality().hash(_perKind));
}

@override
String toString() {
    return 'WardrobeSuggestionsFlag(enabled: $enabled, perKind: $perKind)';
}


}

/// @nodoc
abstract mixin class _$WardrobeSuggestionsFlagCopyWith<$Res> implements $WardrobeSuggestionsFlagCopyWith<$Res> {
  factory _$WardrobeSuggestionsFlagCopyWith(_WardrobeSuggestionsFlag value, $Res Function(_WardrobeSuggestionsFlag) _then) = __$WardrobeSuggestionsFlagCopyWithImpl;
@override @useResult
$Res call({
 bool enabled, List<WardrobeSuggestionKindStat> perKind
});




}
/// @nodoc
class __$WardrobeSuggestionsFlagCopyWithImpl<$Res>
    implements _$WardrobeSuggestionsFlagCopyWith<$Res> {
  __$WardrobeSuggestionsFlagCopyWithImpl(this._self, this._then);

  final _WardrobeSuggestionsFlag _self;
  final $Res Function(_WardrobeSuggestionsFlag) _then;

/// Create a copy of WardrobeSuggestionsFlag
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,Object? perKind = null,}) {
  return _then(_WardrobeSuggestionsFlag(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,perKind: null == perKind ? _self._perKind : perKind // ignore: cast_nullable_to_non_nullable
as List<WardrobeSuggestionKindStat>,
  ));
}


}


/// @nodoc
mixin _$WardrobeFeatureFlagUpdate {

 bool get enabled;
/// Create a copy of WardrobeFeatureFlagUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeFeatureFlagUpdateCopyWith<WardrobeFeatureFlagUpdate> get copyWith => _$WardrobeFeatureFlagUpdateCopyWithImpl<WardrobeFeatureFlagUpdate>(this as WardrobeFeatureFlagUpdate, _$identity);

  /// Serializes this WardrobeFeatureFlagUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeFeatureFlagUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeFeatureFlagUpdate&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeFeatureFlagUpdate;
  return Object.hash(runtimeType,_this.enabled);
}

@override
String toString() {
  final _this = this as WardrobeFeatureFlagUpdate;
  return 'WardrobeFeatureFlagUpdate(enabled: ${_this.enabled})';
}


}

/// @nodoc
abstract mixin class $WardrobeFeatureFlagUpdateCopyWith<$Res>  {
  factory $WardrobeFeatureFlagUpdateCopyWith(WardrobeFeatureFlagUpdate value, $Res Function(WardrobeFeatureFlagUpdate) _then) = _$WardrobeFeatureFlagUpdateCopyWithImpl;
@useResult
$Res call({
 bool enabled
});




}
/// @nodoc
class _$WardrobeFeatureFlagUpdateCopyWithImpl<$Res>
    implements $WardrobeFeatureFlagUpdateCopyWith<$Res> {
  _$WardrobeFeatureFlagUpdateCopyWithImpl(this._self, this._then);

  final WardrobeFeatureFlagUpdate _self;
  final $Res Function(WardrobeFeatureFlagUpdate) _then;

/// Create a copy of WardrobeFeatureFlagUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,}) {
  return _then(WardrobeFeatureFlagUpdate(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeFeatureFlagUpdate].
extension WardrobeFeatureFlagUpdatePatterns on WardrobeFeatureFlagUpdate {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeFeatureFlagUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeFeatureFlagUpdate() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeFeatureFlagUpdate value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeFeatureFlagUpdate():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeFeatureFlagUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeFeatureFlagUpdate() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeFeatureFlagUpdate() when $default != null:
return $default(_that.enabled);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled)  $default,) {final _that = this;
switch (_that) {
case _WardrobeFeatureFlagUpdate():
return $default(_that.enabled);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeFeatureFlagUpdate() when $default != null:
return $default(_that.enabled);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeFeatureFlagUpdate implements WardrobeFeatureFlagUpdate {
  const _WardrobeFeatureFlagUpdate({required this.enabled});
  factory _WardrobeFeatureFlagUpdate.fromJson(Map<String, dynamic> json) => _$WardrobeFeatureFlagUpdateFromJson(json);

@override final  bool enabled;

/// Create a copy of WardrobeFeatureFlagUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeFeatureFlagUpdateCopyWith<_WardrobeFeatureFlagUpdate> get copyWith => __$WardrobeFeatureFlagUpdateCopyWithImpl<_WardrobeFeatureFlagUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeFeatureFlagUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeFeatureFlagUpdate&&(identical(other.enabled, enabled) || other.enabled == enabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,enabled);
}

@override
String toString() {
    return 'WardrobeFeatureFlagUpdate(enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class _$WardrobeFeatureFlagUpdateCopyWith<$Res> implements $WardrobeFeatureFlagUpdateCopyWith<$Res> {
  factory _$WardrobeFeatureFlagUpdateCopyWith(_WardrobeFeatureFlagUpdate value, $Res Function(_WardrobeFeatureFlagUpdate) _then) = __$WardrobeFeatureFlagUpdateCopyWithImpl;
@override @useResult
$Res call({
 bool enabled
});




}
/// @nodoc
class __$WardrobeFeatureFlagUpdateCopyWithImpl<$Res>
    implements _$WardrobeFeatureFlagUpdateCopyWith<$Res> {
  __$WardrobeFeatureFlagUpdateCopyWithImpl(this._self, this._then);

  final _WardrobeFeatureFlagUpdate _self;
  final $Res Function(_WardrobeFeatureFlagUpdate) _then;

/// Create a copy of WardrobeFeatureFlagUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,}) {
  return _then(_WardrobeFeatureFlagUpdate(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$WardrobeRawProposal {

@JsonKey(name: 'Source') String get source;@JsonKey(name: 'FieldKey') String get fieldKey;@JsonKey(name: 'Value') Object get value;@JsonKey(name: 'Confidence') double get confidence;@JsonKey(name: 'Rationale') String? get rationale;@JsonKey(name: 'Provider') String get provider;@JsonKey(name: 'ModelVersion') String get modelVersion;@JsonKey(name: 'AIShareableUsed') bool get aiShareableUsed;
/// Create a copy of WardrobeRawProposal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeRawProposalCopyWith<WardrobeRawProposal> get copyWith => _$WardrobeRawProposalCopyWithImpl<WardrobeRawProposal>(this as WardrobeRawProposal, _$identity);

  /// Serializes this WardrobeRawProposal to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeRawProposal;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeRawProposal&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.fieldKey, _this.fieldKey) || other.fieldKey == _this.fieldKey)&&const DeepCollectionEquality().equals(other.value, _this.value)&&(identical(other.confidence, _this.confidence) || other.confidence == _this.confidence)&&(identical(other.rationale, _this.rationale) || other.rationale == _this.rationale)&&(identical(other.provider, _this.provider) || other.provider == _this.provider)&&(identical(other.modelVersion, _this.modelVersion) || other.modelVersion == _this.modelVersion)&&(identical(other.aiShareableUsed, _this.aiShareableUsed) || other.aiShareableUsed == _this.aiShareableUsed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeRawProposal;
  return Object.hash(runtimeType,_this.source,_this.fieldKey,const DeepCollectionEquality().hash(_this.value),_this.confidence,_this.rationale,_this.provider,_this.modelVersion,_this.aiShareableUsed);
}

@override
String toString() {
  final _this = this as WardrobeRawProposal;
  return 'WardrobeRawProposal(source: ${_this.source}, fieldKey: ${_this.fieldKey}, value: ${_this.value}, confidence: ${_this.confidence}, rationale: ${_this.rationale}, provider: ${_this.provider}, modelVersion: ${_this.modelVersion}, aiShareableUsed: ${_this.aiShareableUsed})';
}


}

/// @nodoc
abstract mixin class $WardrobeRawProposalCopyWith<$Res>  {
  factory $WardrobeRawProposalCopyWith(WardrobeRawProposal value, $Res Function(WardrobeRawProposal) _then) = _$WardrobeRawProposalCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Source') String source,@JsonKey(name: 'FieldKey') String fieldKey,@JsonKey(name: 'Value') Object value,@JsonKey(name: 'Confidence') double confidence,@JsonKey(name: 'Rationale') String? rationale,@JsonKey(name: 'Provider') String provider,@JsonKey(name: 'ModelVersion') String modelVersion,@JsonKey(name: 'AIShareableUsed') bool aiShareableUsed
});




}
/// @nodoc
class _$WardrobeRawProposalCopyWithImpl<$Res>
    implements $WardrobeRawProposalCopyWith<$Res> {
  _$WardrobeRawProposalCopyWithImpl(this._self, this._then);

  final WardrobeRawProposal _self;
  final $Res Function(WardrobeRawProposal) _then;

/// Create a copy of WardrobeRawProposal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? source = null,Object? fieldKey = null,Object? value = null,Object? confidence = null,Object? rationale = freezed,Object? provider = null,Object? modelVersion = null,Object? aiShareableUsed = null,}) {
  return _then(WardrobeRawProposal(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,fieldKey: null == fieldKey ? _self.fieldKey : fieldKey // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value ,confidence: null == confidence ? _self.confidence : confidence // ignore: cast_nullable_to_non_nullable
as double,rationale: freezed == rationale ? _self.rationale : rationale // ignore: cast_nullable_to_non_nullable
as String?,provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,modelVersion: null == modelVersion ? _self.modelVersion : modelVersion // ignore: cast_nullable_to_non_nullable
as String,aiShareableUsed: null == aiShareableUsed ? _self.aiShareableUsed : aiShareableUsed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeRawProposal].
extension WardrobeRawProposalPatterns on WardrobeRawProposal {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeRawProposal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeRawProposal() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeRawProposal value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeRawProposal():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeRawProposal value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeRawProposal() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Source')  String source, @JsonKey(name: 'FieldKey')  String fieldKey, @JsonKey(name: 'Value')  Object value, @JsonKey(name: 'Confidence')  double confidence, @JsonKey(name: 'Rationale')  String? rationale, @JsonKey(name: 'Provider')  String provider, @JsonKey(name: 'ModelVersion')  String modelVersion, @JsonKey(name: 'AIShareableUsed')  bool aiShareableUsed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeRawProposal() when $default != null:
return $default(_that.source,_that.fieldKey,_that.value,_that.confidence,_that.rationale,_that.provider,_that.modelVersion,_that.aiShareableUsed);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Source')  String source, @JsonKey(name: 'FieldKey')  String fieldKey, @JsonKey(name: 'Value')  Object value, @JsonKey(name: 'Confidence')  double confidence, @JsonKey(name: 'Rationale')  String? rationale, @JsonKey(name: 'Provider')  String provider, @JsonKey(name: 'ModelVersion')  String modelVersion, @JsonKey(name: 'AIShareableUsed')  bool aiShareableUsed)  $default,) {final _that = this;
switch (_that) {
case _WardrobeRawProposal():
return $default(_that.source,_that.fieldKey,_that.value,_that.confidence,_that.rationale,_that.provider,_that.modelVersion,_that.aiShareableUsed);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Source')  String source, @JsonKey(name: 'FieldKey')  String fieldKey, @JsonKey(name: 'Value')  Object value, @JsonKey(name: 'Confidence')  double confidence, @JsonKey(name: 'Rationale')  String? rationale, @JsonKey(name: 'Provider')  String provider, @JsonKey(name: 'ModelVersion')  String modelVersion, @JsonKey(name: 'AIShareableUsed')  bool aiShareableUsed)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeRawProposal() when $default != null:
return $default(_that.source,_that.fieldKey,_that.value,_that.confidence,_that.rationale,_that.provider,_that.modelVersion,_that.aiShareableUsed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WardrobeRawProposal implements WardrobeRawProposal {
  const _WardrobeRawProposal({@JsonKey(name: 'Source') required this.source, @JsonKey(name: 'FieldKey') required this.fieldKey, @JsonKey(name: 'Value') required this.value, @JsonKey(name: 'Confidence') required this.confidence, @JsonKey(name: 'Rationale') this.rationale, @JsonKey(name: 'Provider') required this.provider, @JsonKey(name: 'ModelVersion') required this.modelVersion, @JsonKey(name: 'AIShareableUsed') required this.aiShareableUsed});
  factory _WardrobeRawProposal.fromJson(Map<String, dynamic> json) => _$WardrobeRawProposalFromJson(json);

@override@JsonKey(name: 'Source') final  String source;
@override@JsonKey(name: 'FieldKey') final  String fieldKey;
@override@JsonKey(name: 'Value') final  Object value;
@override@JsonKey(name: 'Confidence') final  double confidence;
@override@JsonKey(name: 'Rationale') final  String? rationale;
@override@JsonKey(name: 'Provider') final  String provider;
@override@JsonKey(name: 'ModelVersion') final  String modelVersion;
@override@JsonKey(name: 'AIShareableUsed') final  bool aiShareableUsed;

/// Create a copy of WardrobeRawProposal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeRawProposalCopyWith<_WardrobeRawProposal> get copyWith => __$WardrobeRawProposalCopyWithImpl<_WardrobeRawProposal>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeRawProposalToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeRawProposal&&(identical(other.source, source) || other.source == source)&&(identical(other.fieldKey, fieldKey) || other.fieldKey == fieldKey)&&const DeepCollectionEquality().equals(other.value, value)&&(identical(other.confidence, confidence) || other.confidence == confidence)&&(identical(other.rationale, rationale) || other.rationale == rationale)&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.modelVersion, modelVersion) || other.modelVersion == modelVersion)&&(identical(other.aiShareableUsed, aiShareableUsed) || other.aiShareableUsed == aiShareableUsed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,source,fieldKey,const DeepCollectionEquality().hash(value),confidence,rationale,provider,modelVersion,aiShareableUsed);
}

@override
String toString() {
    return 'WardrobeRawProposal(source: $source, fieldKey: $fieldKey, value: $value, confidence: $confidence, rationale: $rationale, provider: $provider, modelVersion: $modelVersion, aiShareableUsed: $aiShareableUsed)';
}


}

/// @nodoc
abstract mixin class _$WardrobeRawProposalCopyWith<$Res> implements $WardrobeRawProposalCopyWith<$Res> {
  factory _$WardrobeRawProposalCopyWith(_WardrobeRawProposal value, $Res Function(_WardrobeRawProposal) _then) = __$WardrobeRawProposalCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Source') String source,@JsonKey(name: 'FieldKey') String fieldKey,@JsonKey(name: 'Value') Object value,@JsonKey(name: 'Confidence') double confidence,@JsonKey(name: 'Rationale') String? rationale,@JsonKey(name: 'Provider') String provider,@JsonKey(name: 'ModelVersion') String modelVersion,@JsonKey(name: 'AIShareableUsed') bool aiShareableUsed
});




}
/// @nodoc
class __$WardrobeRawProposalCopyWithImpl<$Res>
    implements _$WardrobeRawProposalCopyWith<$Res> {
  __$WardrobeRawProposalCopyWithImpl(this._self, this._then);

  final _WardrobeRawProposal _self;
  final $Res Function(_WardrobeRawProposal) _then;

/// Create a copy of WardrobeRawProposal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? source = null,Object? fieldKey = null,Object? value = null,Object? confidence = null,Object? rationale = freezed,Object? provider = null,Object? modelVersion = null,Object? aiShareableUsed = null,}) {
  return _then(_WardrobeRawProposal(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,fieldKey: null == fieldKey ? _self.fieldKey : fieldKey // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value ,confidence: null == confidence ? _self.confidence : confidence // ignore: cast_nullable_to_non_nullable
as double,rationale: freezed == rationale ? _self.rationale : rationale // ignore: cast_nullable_to_non_nullable
as String?,provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,modelVersion: null == modelVersion ? _self.modelVersion : modelVersion // ignore: cast_nullable_to_non_nullable
as String,aiShareableUsed: null == aiShareableUsed ? _self.aiShareableUsed : aiShareableUsed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$WardrobePerceptionSubmitRequest {

 String get itemId;/// `photo` | `label` | `receipt`.
 String get batchKind; List<WardrobeRawProposal> get proposals;
/// Create a copy of WardrobePerceptionSubmitRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobePerceptionSubmitRequestCopyWith<WardrobePerceptionSubmitRequest> get copyWith => _$WardrobePerceptionSubmitRequestCopyWithImpl<WardrobePerceptionSubmitRequest>(this as WardrobePerceptionSubmitRequest, _$identity);

  /// Serializes this WardrobePerceptionSubmitRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobePerceptionSubmitRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobePerceptionSubmitRequest&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.batchKind, _this.batchKind) || other.batchKind == _this.batchKind)&&const DeepCollectionEquality().equals(other.proposals, _this.proposals));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobePerceptionSubmitRequest;
  return Object.hash(runtimeType,_this.itemId,_this.batchKind,const DeepCollectionEquality().hash(_this.proposals));
}

@override
String toString() {
  final _this = this as WardrobePerceptionSubmitRequest;
  return 'WardrobePerceptionSubmitRequest(itemId: ${_this.itemId}, batchKind: ${_this.batchKind}, proposals: ${_this.proposals})';
}


}

/// @nodoc
abstract mixin class $WardrobePerceptionSubmitRequestCopyWith<$Res>  {
  factory $WardrobePerceptionSubmitRequestCopyWith(WardrobePerceptionSubmitRequest value, $Res Function(WardrobePerceptionSubmitRequest) _then) = _$WardrobePerceptionSubmitRequestCopyWithImpl;
@useResult
$Res call({
 String itemId, String batchKind, List<WardrobeRawProposal> proposals
});




}
/// @nodoc
class _$WardrobePerceptionSubmitRequestCopyWithImpl<$Res>
    implements $WardrobePerceptionSubmitRequestCopyWith<$Res> {
  _$WardrobePerceptionSubmitRequestCopyWithImpl(this._self, this._then);

  final WardrobePerceptionSubmitRequest _self;
  final $Res Function(WardrobePerceptionSubmitRequest) _then;

/// Create a copy of WardrobePerceptionSubmitRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? batchKind = null,Object? proposals = null,}) {
  return _then(WardrobePerceptionSubmitRequest(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,batchKind: null == batchKind ? _self.batchKind : batchKind // ignore: cast_nullable_to_non_nullable
as String,proposals: null == proposals ? _self.proposals : proposals // ignore: cast_nullable_to_non_nullable
as List<WardrobeRawProposal>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobePerceptionSubmitRequest].
extension WardrobePerceptionSubmitRequestPatterns on WardrobePerceptionSubmitRequest {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobePerceptionSubmitRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobePerceptionSubmitRequest() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobePerceptionSubmitRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobePerceptionSubmitRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobePerceptionSubmitRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobePerceptionSubmitRequest() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String itemId,  String batchKind,  List<WardrobeRawProposal> proposals)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobePerceptionSubmitRequest() when $default != null:
return $default(_that.itemId,_that.batchKind,_that.proposals);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String itemId,  String batchKind,  List<WardrobeRawProposal> proposals)  $default,) {final _that = this;
switch (_that) {
case _WardrobePerceptionSubmitRequest():
return $default(_that.itemId,_that.batchKind,_that.proposals);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String itemId,  String batchKind,  List<WardrobeRawProposal> proposals)?  $default,) {final _that = this;
switch (_that) {
case _WardrobePerceptionSubmitRequest() when $default != null:
return $default(_that.itemId,_that.batchKind,_that.proposals);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobePerceptionSubmitRequest implements WardrobePerceptionSubmitRequest {
  const _WardrobePerceptionSubmitRequest({required this.itemId, required this.batchKind, required  List<WardrobeRawProposal> proposals}): _proposals = proposals;
  factory _WardrobePerceptionSubmitRequest.fromJson(Map<String, dynamic> json) => _$WardrobePerceptionSubmitRequestFromJson(json);

@override final  String itemId;
/// `photo` | `label` | `receipt`.
@override final  String batchKind;
 final  List<WardrobeRawProposal> _proposals;
@override List<WardrobeRawProposal> get proposals {
  if (_proposals is EqualUnmodifiableListView) return _proposals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_proposals);
}


/// Create a copy of WardrobePerceptionSubmitRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobePerceptionSubmitRequestCopyWith<_WardrobePerceptionSubmitRequest> get copyWith => __$WardrobePerceptionSubmitRequestCopyWithImpl<_WardrobePerceptionSubmitRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobePerceptionSubmitRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobePerceptionSubmitRequest&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.batchKind, batchKind) || other.batchKind == batchKind)&&const DeepCollectionEquality().equals(other.proposals, _proposals));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId,batchKind,const DeepCollectionEquality().hash(_proposals));
}

@override
String toString() {
    return 'WardrobePerceptionSubmitRequest(itemId: $itemId, batchKind: $batchKind, proposals: $proposals)';
}


}

/// @nodoc
abstract mixin class _$WardrobePerceptionSubmitRequestCopyWith<$Res> implements $WardrobePerceptionSubmitRequestCopyWith<$Res> {
  factory _$WardrobePerceptionSubmitRequestCopyWith(_WardrobePerceptionSubmitRequest value, $Res Function(_WardrobePerceptionSubmitRequest) _then) = __$WardrobePerceptionSubmitRequestCopyWithImpl;
@override @useResult
$Res call({
 String itemId, String batchKind, List<WardrobeRawProposal> proposals
});




}
/// @nodoc
class __$WardrobePerceptionSubmitRequestCopyWithImpl<$Res>
    implements _$WardrobePerceptionSubmitRequestCopyWith<$Res> {
  __$WardrobePerceptionSubmitRequestCopyWithImpl(this._self, this._then);

  final _WardrobePerceptionSubmitRequest _self;
  final $Res Function(_WardrobePerceptionSubmitRequest) _then;

/// Create a copy of WardrobePerceptionSubmitRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? batchKind = null,Object? proposals = null,}) {
  return _then(_WardrobePerceptionSubmitRequest(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,batchKind: null == batchKind ? _self.batchKind : batchKind // ignore: cast_nullable_to_non_nullable
as String,proposals: null == proposals ? _self._proposals : proposals // ignore: cast_nullable_to_non_nullable
as List<WardrobeRawProposal>,
  ));
}


}


/// @nodoc
mixin _$WardrobePerceptionSubmitResponse {

 String get batchId; String get itemId; String get status;
/// Create a copy of WardrobePerceptionSubmitResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobePerceptionSubmitResponseCopyWith<WardrobePerceptionSubmitResponse> get copyWith => _$WardrobePerceptionSubmitResponseCopyWithImpl<WardrobePerceptionSubmitResponse>(this as WardrobePerceptionSubmitResponse, _$identity);

  /// Serializes this WardrobePerceptionSubmitResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobePerceptionSubmitResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobePerceptionSubmitResponse&&(identical(other.batchId, _this.batchId) || other.batchId == _this.batchId)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobePerceptionSubmitResponse;
  return Object.hash(runtimeType,_this.batchId,_this.itemId,_this.status);
}

@override
String toString() {
  final _this = this as WardrobePerceptionSubmitResponse;
  return 'WardrobePerceptionSubmitResponse(batchId: ${_this.batchId}, itemId: ${_this.itemId}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $WardrobePerceptionSubmitResponseCopyWith<$Res>  {
  factory $WardrobePerceptionSubmitResponseCopyWith(WardrobePerceptionSubmitResponse value, $Res Function(WardrobePerceptionSubmitResponse) _then) = _$WardrobePerceptionSubmitResponseCopyWithImpl;
@useResult
$Res call({
 String batchId, String itemId, String status
});




}
/// @nodoc
class _$WardrobePerceptionSubmitResponseCopyWithImpl<$Res>
    implements $WardrobePerceptionSubmitResponseCopyWith<$Res> {
  _$WardrobePerceptionSubmitResponseCopyWithImpl(this._self, this._then);

  final WardrobePerceptionSubmitResponse _self;
  final $Res Function(WardrobePerceptionSubmitResponse) _then;

/// Create a copy of WardrobePerceptionSubmitResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? batchId = null,Object? itemId = null,Object? status = null,}) {
  return _then(WardrobePerceptionSubmitResponse(
batchId: null == batchId ? _self.batchId : batchId // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobePerceptionSubmitResponse].
extension WardrobePerceptionSubmitResponsePatterns on WardrobePerceptionSubmitResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobePerceptionSubmitResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobePerceptionSubmitResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobePerceptionSubmitResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobePerceptionSubmitResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobePerceptionSubmitResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobePerceptionSubmitResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String batchId,  String itemId,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobePerceptionSubmitResponse() when $default != null:
return $default(_that.batchId,_that.itemId,_that.status);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String batchId,  String itemId,  String status)  $default,) {final _that = this;
switch (_that) {
case _WardrobePerceptionSubmitResponse():
return $default(_that.batchId,_that.itemId,_that.status);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String batchId,  String itemId,  String status)?  $default,) {final _that = this;
switch (_that) {
case _WardrobePerceptionSubmitResponse() when $default != null:
return $default(_that.batchId,_that.itemId,_that.status);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobePerceptionSubmitResponse implements WardrobePerceptionSubmitResponse {
  const _WardrobePerceptionSubmitResponse({required this.batchId, required this.itemId, required this.status});
  factory _WardrobePerceptionSubmitResponse.fromJson(Map<String, dynamic> json) => _$WardrobePerceptionSubmitResponseFromJson(json);

@override final  String batchId;
@override final  String itemId;
@override final  String status;

/// Create a copy of WardrobePerceptionSubmitResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobePerceptionSubmitResponseCopyWith<_WardrobePerceptionSubmitResponse> get copyWith => __$WardrobePerceptionSubmitResponseCopyWithImpl<_WardrobePerceptionSubmitResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobePerceptionSubmitResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobePerceptionSubmitResponse&&(identical(other.batchId, batchId) || other.batchId == batchId)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,batchId,itemId,status);
}

@override
String toString() {
    return 'WardrobePerceptionSubmitResponse(batchId: $batchId, itemId: $itemId, status: $status)';
}


}

/// @nodoc
abstract mixin class _$WardrobePerceptionSubmitResponseCopyWith<$Res> implements $WardrobePerceptionSubmitResponseCopyWith<$Res> {
  factory _$WardrobePerceptionSubmitResponseCopyWith(_WardrobePerceptionSubmitResponse value, $Res Function(_WardrobePerceptionSubmitResponse) _then) = __$WardrobePerceptionSubmitResponseCopyWithImpl;
@override @useResult
$Res call({
 String batchId, String itemId, String status
});




}
/// @nodoc
class __$WardrobePerceptionSubmitResponseCopyWithImpl<$Res>
    implements _$WardrobePerceptionSubmitResponseCopyWith<$Res> {
  __$WardrobePerceptionSubmitResponseCopyWithImpl(this._self, this._then);

  final _WardrobePerceptionSubmitResponse _self;
  final $Res Function(_WardrobePerceptionSubmitResponse) _then;

/// Create a copy of WardrobePerceptionSubmitResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? batchId = null,Object? itemId = null,Object? status = null,}) {
  return _then(_WardrobePerceptionSubmitResponse(
batchId: null == batchId ? _self.batchId : batchId // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardrobePerceptionProposal {

 String get id; String get itemId;/// `vision_ocr` | `vision_classify` | `vision_colour` | `vision_material`
/// | `vision_gen`.
 String get source; String get fieldKey;/// Raw JSON (`interface{}` server-side): a string, number, list or
/// object — never assume a type when rendering.
 Object? get value; double get confidence; String? get rationale; String get provider; String get modelVersion; bool get aiShareableUsed;/// `pending` | `accepted` | `rejected` | `suppressed` | `failed`.
 String get status; DateTime get createdAt; DateTime? get decidedAt; String? get decidedBy;
/// Create a copy of WardrobePerceptionProposal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobePerceptionProposalCopyWith<WardrobePerceptionProposal> get copyWith => _$WardrobePerceptionProposalCopyWithImpl<WardrobePerceptionProposal>(this as WardrobePerceptionProposal, _$identity);

  /// Serializes this WardrobePerceptionProposal to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobePerceptionProposal;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobePerceptionProposal&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.fieldKey, _this.fieldKey) || other.fieldKey == _this.fieldKey)&&const DeepCollectionEquality().equals(other.value, _this.value)&&(identical(other.confidence, _this.confidence) || other.confidence == _this.confidence)&&(identical(other.rationale, _this.rationale) || other.rationale == _this.rationale)&&(identical(other.provider, _this.provider) || other.provider == _this.provider)&&(identical(other.modelVersion, _this.modelVersion) || other.modelVersion == _this.modelVersion)&&(identical(other.aiShareableUsed, _this.aiShareableUsed) || other.aiShareableUsed == _this.aiShareableUsed)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.decidedAt, _this.decidedAt) || other.decidedAt == _this.decidedAt)&&(identical(other.decidedBy, _this.decidedBy) || other.decidedBy == _this.decidedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobePerceptionProposal;
  return Object.hash(runtimeType,_this.id,_this.itemId,_this.source,_this.fieldKey,const DeepCollectionEquality().hash(_this.value),_this.confidence,_this.rationale,_this.provider,_this.modelVersion,_this.aiShareableUsed,_this.status,_this.createdAt,_this.decidedAt,_this.decidedBy);
}

@override
String toString() {
  final _this = this as WardrobePerceptionProposal;
  return 'WardrobePerceptionProposal(id: ${_this.id}, itemId: ${_this.itemId}, source: ${_this.source}, fieldKey: ${_this.fieldKey}, value: ${_this.value}, confidence: ${_this.confidence}, rationale: ${_this.rationale}, provider: ${_this.provider}, modelVersion: ${_this.modelVersion}, aiShareableUsed: ${_this.aiShareableUsed}, status: ${_this.status}, createdAt: ${_this.createdAt}, decidedAt: ${_this.decidedAt}, decidedBy: ${_this.decidedBy})';
}


}

/// @nodoc
abstract mixin class $WardrobePerceptionProposalCopyWith<$Res>  {
  factory $WardrobePerceptionProposalCopyWith(WardrobePerceptionProposal value, $Res Function(WardrobePerceptionProposal) _then) = _$WardrobePerceptionProposalCopyWithImpl;
@useResult
$Res call({
 String id, String itemId, String source, String fieldKey, Object? value, double confidence, String? rationale, String provider, String modelVersion, bool aiShareableUsed, String status, DateTime createdAt, DateTime? decidedAt, String? decidedBy
});




}
/// @nodoc
class _$WardrobePerceptionProposalCopyWithImpl<$Res>
    implements $WardrobePerceptionProposalCopyWith<$Res> {
  _$WardrobePerceptionProposalCopyWithImpl(this._self, this._then);

  final WardrobePerceptionProposal _self;
  final $Res Function(WardrobePerceptionProposal) _then;

/// Create a copy of WardrobePerceptionProposal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? itemId = null,Object? source = null,Object? fieldKey = null,Object? value = freezed,Object? confidence = null,Object? rationale = freezed,Object? provider = null,Object? modelVersion = null,Object? aiShareableUsed = null,Object? status = null,Object? createdAt = null,Object? decidedAt = freezed,Object? decidedBy = freezed,}) {
  return _then(WardrobePerceptionProposal(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,fieldKey: null == fieldKey ? _self.fieldKey : fieldKey // ignore: cast_nullable_to_non_nullable
as String,value: freezed == value ? _self.value : value ,confidence: null == confidence ? _self.confidence : confidence // ignore: cast_nullable_to_non_nullable
as double,rationale: freezed == rationale ? _self.rationale : rationale // ignore: cast_nullable_to_non_nullable
as String?,provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,modelVersion: null == modelVersion ? _self.modelVersion : modelVersion // ignore: cast_nullable_to_non_nullable
as String,aiShareableUsed: null == aiShareableUsed ? _self.aiShareableUsed : aiShareableUsed // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,decidedAt: freezed == decidedAt ? _self.decidedAt : decidedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,decidedBy: freezed == decidedBy ? _self.decidedBy : decidedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobePerceptionProposal].
extension WardrobePerceptionProposalPatterns on WardrobePerceptionProposal {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobePerceptionProposal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobePerceptionProposal() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobePerceptionProposal value)  $default,){
final _that = this;
switch (_that) {
case _WardrobePerceptionProposal():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobePerceptionProposal value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobePerceptionProposal() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String itemId,  String source,  String fieldKey,  Object? value,  double confidence,  String? rationale,  String provider,  String modelVersion,  bool aiShareableUsed,  String status,  DateTime createdAt,  DateTime? decidedAt,  String? decidedBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobePerceptionProposal() when $default != null:
return $default(_that.id,_that.itemId,_that.source,_that.fieldKey,_that.value,_that.confidence,_that.rationale,_that.provider,_that.modelVersion,_that.aiShareableUsed,_that.status,_that.createdAt,_that.decidedAt,_that.decidedBy);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String itemId,  String source,  String fieldKey,  Object? value,  double confidence,  String? rationale,  String provider,  String modelVersion,  bool aiShareableUsed,  String status,  DateTime createdAt,  DateTime? decidedAt,  String? decidedBy)  $default,) {final _that = this;
switch (_that) {
case _WardrobePerceptionProposal():
return $default(_that.id,_that.itemId,_that.source,_that.fieldKey,_that.value,_that.confidence,_that.rationale,_that.provider,_that.modelVersion,_that.aiShareableUsed,_that.status,_that.createdAt,_that.decidedAt,_that.decidedBy);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String itemId,  String source,  String fieldKey,  Object? value,  double confidence,  String? rationale,  String provider,  String modelVersion,  bool aiShareableUsed,  String status,  DateTime createdAt,  DateTime? decidedAt,  String? decidedBy)?  $default,) {final _that = this;
switch (_that) {
case _WardrobePerceptionProposal() when $default != null:
return $default(_that.id,_that.itemId,_that.source,_that.fieldKey,_that.value,_that.confidence,_that.rationale,_that.provider,_that.modelVersion,_that.aiShareableUsed,_that.status,_that.createdAt,_that.decidedAt,_that.decidedBy);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobePerceptionProposal implements WardrobePerceptionProposal {
  const _WardrobePerceptionProposal({required this.id, required this.itemId, required this.source, required this.fieldKey, this.value, required this.confidence, this.rationale, this.provider = '', this.modelVersion = '', this.aiShareableUsed = false, required this.status, required this.createdAt, this.decidedAt, this.decidedBy});
  factory _WardrobePerceptionProposal.fromJson(Map<String, dynamic> json) => _$WardrobePerceptionProposalFromJson(json);

@override final  String id;
@override final  String itemId;
/// `vision_ocr` | `vision_classify` | `vision_colour` | `vision_material`
/// | `vision_gen`.
@override final  String source;
@override final  String fieldKey;
/// Raw JSON (`interface{}` server-side): a string, number, list or
/// object — never assume a type when rendering.
@override final  Object? value;
@override final  double confidence;
@override final  String? rationale;
@override@JsonKey() final  String provider;
@override@JsonKey() final  String modelVersion;
@override@JsonKey() final  bool aiShareableUsed;
/// `pending` | `accepted` | `rejected` | `suppressed` | `failed`.
@override final  String status;
@override final  DateTime createdAt;
@override final  DateTime? decidedAt;
@override final  String? decidedBy;

/// Create a copy of WardrobePerceptionProposal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobePerceptionProposalCopyWith<_WardrobePerceptionProposal> get copyWith => __$WardrobePerceptionProposalCopyWithImpl<_WardrobePerceptionProposal>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobePerceptionProposalToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobePerceptionProposal&&(identical(other.id, id) || other.id == id)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.source, source) || other.source == source)&&(identical(other.fieldKey, fieldKey) || other.fieldKey == fieldKey)&&const DeepCollectionEquality().equals(other.value, value)&&(identical(other.confidence, confidence) || other.confidence == confidence)&&(identical(other.rationale, rationale) || other.rationale == rationale)&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.modelVersion, modelVersion) || other.modelVersion == modelVersion)&&(identical(other.aiShareableUsed, aiShareableUsed) || other.aiShareableUsed == aiShareableUsed)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.decidedAt, decidedAt) || other.decidedAt == decidedAt)&&(identical(other.decidedBy, decidedBy) || other.decidedBy == decidedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,itemId,source,fieldKey,const DeepCollectionEquality().hash(value),confidence,rationale,provider,modelVersion,aiShareableUsed,status,createdAt,decidedAt,decidedBy);
}

@override
String toString() {
    return 'WardrobePerceptionProposal(id: $id, itemId: $itemId, source: $source, fieldKey: $fieldKey, value: $value, confidence: $confidence, rationale: $rationale, provider: $provider, modelVersion: $modelVersion, aiShareableUsed: $aiShareableUsed, status: $status, createdAt: $createdAt, decidedAt: $decidedAt, decidedBy: $decidedBy)';
}


}

/// @nodoc
abstract mixin class _$WardrobePerceptionProposalCopyWith<$Res> implements $WardrobePerceptionProposalCopyWith<$Res> {
  factory _$WardrobePerceptionProposalCopyWith(_WardrobePerceptionProposal value, $Res Function(_WardrobePerceptionProposal) _then) = __$WardrobePerceptionProposalCopyWithImpl;
@override @useResult
$Res call({
 String id, String itemId, String source, String fieldKey, Object? value, double confidence, String? rationale, String provider, String modelVersion, bool aiShareableUsed, String status, DateTime createdAt, DateTime? decidedAt, String? decidedBy
});




}
/// @nodoc
class __$WardrobePerceptionProposalCopyWithImpl<$Res>
    implements _$WardrobePerceptionProposalCopyWith<$Res> {
  __$WardrobePerceptionProposalCopyWithImpl(this._self, this._then);

  final _WardrobePerceptionProposal _self;
  final $Res Function(_WardrobePerceptionProposal) _then;

/// Create a copy of WardrobePerceptionProposal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? itemId = null,Object? source = null,Object? fieldKey = null,Object? value = freezed,Object? confidence = null,Object? rationale = freezed,Object? provider = null,Object? modelVersion = null,Object? aiShareableUsed = null,Object? status = null,Object? createdAt = null,Object? decidedAt = freezed,Object? decidedBy = freezed,}) {
  return _then(_WardrobePerceptionProposal(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,fieldKey: null == fieldKey ? _self.fieldKey : fieldKey // ignore: cast_nullable_to_non_nullable
as String,value: freezed == value ? _self.value : value ,confidence: null == confidence ? _self.confidence : confidence // ignore: cast_nullable_to_non_nullable
as double,rationale: freezed == rationale ? _self.rationale : rationale // ignore: cast_nullable_to_non_nullable
as String?,provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,modelVersion: null == modelVersion ? _self.modelVersion : modelVersion // ignore: cast_nullable_to_non_nullable
as String,aiShareableUsed: null == aiShareableUsed ? _self.aiShareableUsed : aiShareableUsed // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,decidedAt: freezed == decidedAt ? _self.decidedAt : decidedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,decidedBy: freezed == decidedBy ? _self.decidedBy : decidedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WardrobePerceptionBatch {

 String get id; String get itemId; String get kind;/// `running` | `succeeded` | `failed`.
 String get status; DateTime get startedAt; DateTime? get finishedAt; String? get error; int get proposalsTotal; int get proposalsSuppressed; int get proposalsAccepted; int get proposalsRejected; int? get durationMs;
/// Create a copy of WardrobePerceptionBatch
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobePerceptionBatchCopyWith<WardrobePerceptionBatch> get copyWith => _$WardrobePerceptionBatchCopyWithImpl<WardrobePerceptionBatch>(this as WardrobePerceptionBatch, _$identity);

  /// Serializes this WardrobePerceptionBatch to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobePerceptionBatch;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobePerceptionBatch&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.finishedAt, _this.finishedAt) || other.finishedAt == _this.finishedAt)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.proposalsTotal, _this.proposalsTotal) || other.proposalsTotal == _this.proposalsTotal)&&(identical(other.proposalsSuppressed, _this.proposalsSuppressed) || other.proposalsSuppressed == _this.proposalsSuppressed)&&(identical(other.proposalsAccepted, _this.proposalsAccepted) || other.proposalsAccepted == _this.proposalsAccepted)&&(identical(other.proposalsRejected, _this.proposalsRejected) || other.proposalsRejected == _this.proposalsRejected)&&(identical(other.durationMs, _this.durationMs) || other.durationMs == _this.durationMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobePerceptionBatch;
  return Object.hash(runtimeType,_this.id,_this.itemId,_this.kind,_this.status,_this.startedAt,_this.finishedAt,_this.error,_this.proposalsTotal,_this.proposalsSuppressed,_this.proposalsAccepted,_this.proposalsRejected,_this.durationMs);
}

@override
String toString() {
  final _this = this as WardrobePerceptionBatch;
  return 'WardrobePerceptionBatch(id: ${_this.id}, itemId: ${_this.itemId}, kind: ${_this.kind}, status: ${_this.status}, startedAt: ${_this.startedAt}, finishedAt: ${_this.finishedAt}, error: ${_this.error}, proposalsTotal: ${_this.proposalsTotal}, proposalsSuppressed: ${_this.proposalsSuppressed}, proposalsAccepted: ${_this.proposalsAccepted}, proposalsRejected: ${_this.proposalsRejected}, durationMs: ${_this.durationMs})';
}


}

/// @nodoc
abstract mixin class $WardrobePerceptionBatchCopyWith<$Res>  {
  factory $WardrobePerceptionBatchCopyWith(WardrobePerceptionBatch value, $Res Function(WardrobePerceptionBatch) _then) = _$WardrobePerceptionBatchCopyWithImpl;
@useResult
$Res call({
 String id, String itemId, String kind, String status, DateTime startedAt, DateTime? finishedAt, String? error, int proposalsTotal, int proposalsSuppressed, int proposalsAccepted, int proposalsRejected, int? durationMs
});




}
/// @nodoc
class _$WardrobePerceptionBatchCopyWithImpl<$Res>
    implements $WardrobePerceptionBatchCopyWith<$Res> {
  _$WardrobePerceptionBatchCopyWithImpl(this._self, this._then);

  final WardrobePerceptionBatch _self;
  final $Res Function(WardrobePerceptionBatch) _then;

/// Create a copy of WardrobePerceptionBatch
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? itemId = null,Object? kind = null,Object? status = null,Object? startedAt = null,Object? finishedAt = freezed,Object? error = freezed,Object? proposalsTotal = null,Object? proposalsSuppressed = null,Object? proposalsAccepted = null,Object? proposalsRejected = null,Object? durationMs = freezed,}) {
  return _then(WardrobePerceptionBatch(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,finishedAt: freezed == finishedAt ? _self.finishedAt : finishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,proposalsTotal: null == proposalsTotal ? _self.proposalsTotal : proposalsTotal // ignore: cast_nullable_to_non_nullable
as int,proposalsSuppressed: null == proposalsSuppressed ? _self.proposalsSuppressed : proposalsSuppressed // ignore: cast_nullable_to_non_nullable
as int,proposalsAccepted: null == proposalsAccepted ? _self.proposalsAccepted : proposalsAccepted // ignore: cast_nullable_to_non_nullable
as int,proposalsRejected: null == proposalsRejected ? _self.proposalsRejected : proposalsRejected // ignore: cast_nullable_to_non_nullable
as int,durationMs: freezed == durationMs ? _self.durationMs : durationMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobePerceptionBatch].
extension WardrobePerceptionBatchPatterns on WardrobePerceptionBatch {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobePerceptionBatch value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobePerceptionBatch() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobePerceptionBatch value)  $default,){
final _that = this;
switch (_that) {
case _WardrobePerceptionBatch():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobePerceptionBatch value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobePerceptionBatch() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String itemId,  String kind,  String status,  DateTime startedAt,  DateTime? finishedAt,  String? error,  int proposalsTotal,  int proposalsSuppressed,  int proposalsAccepted,  int proposalsRejected,  int? durationMs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobePerceptionBatch() when $default != null:
return $default(_that.id,_that.itemId,_that.kind,_that.status,_that.startedAt,_that.finishedAt,_that.error,_that.proposalsTotal,_that.proposalsSuppressed,_that.proposalsAccepted,_that.proposalsRejected,_that.durationMs);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String itemId,  String kind,  String status,  DateTime startedAt,  DateTime? finishedAt,  String? error,  int proposalsTotal,  int proposalsSuppressed,  int proposalsAccepted,  int proposalsRejected,  int? durationMs)  $default,) {final _that = this;
switch (_that) {
case _WardrobePerceptionBatch():
return $default(_that.id,_that.itemId,_that.kind,_that.status,_that.startedAt,_that.finishedAt,_that.error,_that.proposalsTotal,_that.proposalsSuppressed,_that.proposalsAccepted,_that.proposalsRejected,_that.durationMs);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String itemId,  String kind,  String status,  DateTime startedAt,  DateTime? finishedAt,  String? error,  int proposalsTotal,  int proposalsSuppressed,  int proposalsAccepted,  int proposalsRejected,  int? durationMs)?  $default,) {final _that = this;
switch (_that) {
case _WardrobePerceptionBatch() when $default != null:
return $default(_that.id,_that.itemId,_that.kind,_that.status,_that.startedAt,_that.finishedAt,_that.error,_that.proposalsTotal,_that.proposalsSuppressed,_that.proposalsAccepted,_that.proposalsRejected,_that.durationMs);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobePerceptionBatch implements WardrobePerceptionBatch {
  const _WardrobePerceptionBatch({required this.id, required this.itemId, required this.kind, required this.status, required this.startedAt, this.finishedAt, this.error, required this.proposalsTotal, required this.proposalsSuppressed, required this.proposalsAccepted, required this.proposalsRejected, this.durationMs});
  factory _WardrobePerceptionBatch.fromJson(Map<String, dynamic> json) => _$WardrobePerceptionBatchFromJson(json);

@override final  String id;
@override final  String itemId;
@override final  String kind;
/// `running` | `succeeded` | `failed`.
@override final  String status;
@override final  DateTime startedAt;
@override final  DateTime? finishedAt;
@override final  String? error;
@override final  int proposalsTotal;
@override final  int proposalsSuppressed;
@override final  int proposalsAccepted;
@override final  int proposalsRejected;
@override final  int? durationMs;

/// Create a copy of WardrobePerceptionBatch
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobePerceptionBatchCopyWith<_WardrobePerceptionBatch> get copyWith => __$WardrobePerceptionBatchCopyWithImpl<_WardrobePerceptionBatch>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobePerceptionBatchToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobePerceptionBatch&&(identical(other.id, id) || other.id == id)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.status, status) || other.status == status)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.finishedAt, finishedAt) || other.finishedAt == finishedAt)&&(identical(other.error, error) || other.error == error)&&(identical(other.proposalsTotal, proposalsTotal) || other.proposalsTotal == proposalsTotal)&&(identical(other.proposalsSuppressed, proposalsSuppressed) || other.proposalsSuppressed == proposalsSuppressed)&&(identical(other.proposalsAccepted, proposalsAccepted) || other.proposalsAccepted == proposalsAccepted)&&(identical(other.proposalsRejected, proposalsRejected) || other.proposalsRejected == proposalsRejected)&&(identical(other.durationMs, durationMs) || other.durationMs == durationMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,itemId,kind,status,startedAt,finishedAt,error,proposalsTotal,proposalsSuppressed,proposalsAccepted,proposalsRejected,durationMs);
}

@override
String toString() {
    return 'WardrobePerceptionBatch(id: $id, itemId: $itemId, kind: $kind, status: $status, startedAt: $startedAt, finishedAt: $finishedAt, error: $error, proposalsTotal: $proposalsTotal, proposalsSuppressed: $proposalsSuppressed, proposalsAccepted: $proposalsAccepted, proposalsRejected: $proposalsRejected, durationMs: $durationMs)';
}


}

/// @nodoc
abstract mixin class _$WardrobePerceptionBatchCopyWith<$Res> implements $WardrobePerceptionBatchCopyWith<$Res> {
  factory _$WardrobePerceptionBatchCopyWith(_WardrobePerceptionBatch value, $Res Function(_WardrobePerceptionBatch) _then) = __$WardrobePerceptionBatchCopyWithImpl;
@override @useResult
$Res call({
 String id, String itemId, String kind, String status, DateTime startedAt, DateTime? finishedAt, String? error, int proposalsTotal, int proposalsSuppressed, int proposalsAccepted, int proposalsRejected, int? durationMs
});




}
/// @nodoc
class __$WardrobePerceptionBatchCopyWithImpl<$Res>
    implements _$WardrobePerceptionBatchCopyWith<$Res> {
  __$WardrobePerceptionBatchCopyWithImpl(this._self, this._then);

  final _WardrobePerceptionBatch _self;
  final $Res Function(_WardrobePerceptionBatch) _then;

/// Create a copy of WardrobePerceptionBatch
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? itemId = null,Object? kind = null,Object? status = null,Object? startedAt = null,Object? finishedAt = freezed,Object? error = freezed,Object? proposalsTotal = null,Object? proposalsSuppressed = null,Object? proposalsAccepted = null,Object? proposalsRejected = null,Object? durationMs = freezed,}) {
  return _then(_WardrobePerceptionBatch(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,finishedAt: freezed == finishedAt ? _self.finishedAt : finishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,proposalsTotal: null == proposalsTotal ? _self.proposalsTotal : proposalsTotal // ignore: cast_nullable_to_non_nullable
as int,proposalsSuppressed: null == proposalsSuppressed ? _self.proposalsSuppressed : proposalsSuppressed // ignore: cast_nullable_to_non_nullable
as int,proposalsAccepted: null == proposalsAccepted ? _self.proposalsAccepted : proposalsAccepted // ignore: cast_nullable_to_non_nullable
as int,proposalsRejected: null == proposalsRejected ? _self.proposalsRejected : proposalsRejected // ignore: cast_nullable_to_non_nullable
as int,durationMs: freezed == durationMs ? _self.durationMs : durationMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$WardrobeOcrResult {

 String get text; bool get unavailable; String? get reason;
/// Create a copy of WardrobeOcrResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeOcrResultCopyWith<WardrobeOcrResult> get copyWith => _$WardrobeOcrResultCopyWithImpl<WardrobeOcrResult>(this as WardrobeOcrResult, _$identity);

  /// Serializes this WardrobeOcrResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeOcrResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeOcrResult&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.unavailable, _this.unavailable) || other.unavailable == _this.unavailable)&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeOcrResult;
  return Object.hash(runtimeType,_this.text,_this.unavailable,_this.reason);
}

@override
String toString() {
  final _this = this as WardrobeOcrResult;
  return 'WardrobeOcrResult(text: ${_this.text}, unavailable: ${_this.unavailable}, reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $WardrobeOcrResultCopyWith<$Res>  {
  factory $WardrobeOcrResultCopyWith(WardrobeOcrResult value, $Res Function(WardrobeOcrResult) _then) = _$WardrobeOcrResultCopyWithImpl;
@useResult
$Res call({
 String text, bool unavailable, String? reason
});




}
/// @nodoc
class _$WardrobeOcrResultCopyWithImpl<$Res>
    implements $WardrobeOcrResultCopyWith<$Res> {
  _$WardrobeOcrResultCopyWithImpl(this._self, this._then);

  final WardrobeOcrResult _self;
  final $Res Function(WardrobeOcrResult) _then;

/// Create a copy of WardrobeOcrResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = null,Object? unavailable = null,Object? reason = freezed,}) {
  return _then(WardrobeOcrResult(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,unavailable: null == unavailable ? _self.unavailable : unavailable // ignore: cast_nullable_to_non_nullable
as bool,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeOcrResult].
extension WardrobeOcrResultPatterns on WardrobeOcrResult {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeOcrResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeOcrResult() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeOcrResult value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeOcrResult():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeOcrResult value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeOcrResult() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String text,  bool unavailable,  String? reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeOcrResult() when $default != null:
return $default(_that.text,_that.unavailable,_that.reason);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String text,  bool unavailable,  String? reason)  $default,) {final _that = this;
switch (_that) {
case _WardrobeOcrResult():
return $default(_that.text,_that.unavailable,_that.reason);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String text,  bool unavailable,  String? reason)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeOcrResult() when $default != null:
return $default(_that.text,_that.unavailable,_that.reason);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeOcrResult implements WardrobeOcrResult {
  const _WardrobeOcrResult({required this.text, required this.unavailable, this.reason});
  factory _WardrobeOcrResult.fromJson(Map<String, dynamic> json) => _$WardrobeOcrResultFromJson(json);

@override final  String text;
@override final  bool unavailable;
@override final  String? reason;

/// Create a copy of WardrobeOcrResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeOcrResultCopyWith<_WardrobeOcrResult> get copyWith => __$WardrobeOcrResultCopyWithImpl<_WardrobeOcrResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeOcrResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeOcrResult&&(identical(other.text, text) || other.text == text)&&(identical(other.unavailable, unavailable) || other.unavailable == unavailable)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,text,unavailable,reason);
}

@override
String toString() {
    return 'WardrobeOcrResult(text: $text, unavailable: $unavailable, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$WardrobeOcrResultCopyWith<$Res> implements $WardrobeOcrResultCopyWith<$Res> {
  factory _$WardrobeOcrResultCopyWith(_WardrobeOcrResult value, $Res Function(_WardrobeOcrResult) _then) = __$WardrobeOcrResultCopyWithImpl;
@override @useResult
$Res call({
 String text, bool unavailable, String? reason
});




}
/// @nodoc
class __$WardrobeOcrResultCopyWithImpl<$Res>
    implements _$WardrobeOcrResultCopyWith<$Res> {
  __$WardrobeOcrResultCopyWithImpl(this._self, this._then);

  final _WardrobeOcrResult _self;
  final $Res Function(_WardrobeOcrResult) _then;

/// Create a copy of WardrobeOcrResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,Object? unavailable = null,Object? reason = freezed,}) {
  return _then(_WardrobeOcrResult(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,unavailable: null == unavailable ? _self.unavailable : unavailable // ignore: cast_nullable_to_non_nullable
as bool,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WardrobeSuggestionCreateRequest {

/// `outfit_idea` | `gap_analysis` | `resale_copy` | `packing_list` |
/// `capsule_wardrobe`.
 String get kind; String? get hint; String? get applyTargetId; Map<String, dynamic>? get payloadSeed;
/// Create a copy of WardrobeSuggestionCreateRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeSuggestionCreateRequestCopyWith<WardrobeSuggestionCreateRequest> get copyWith => _$WardrobeSuggestionCreateRequestCopyWithImpl<WardrobeSuggestionCreateRequest>(this as WardrobeSuggestionCreateRequest, _$identity);

  /// Serializes this WardrobeSuggestionCreateRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeSuggestionCreateRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeSuggestionCreateRequest&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.hint, _this.hint) || other.hint == _this.hint)&&(identical(other.applyTargetId, _this.applyTargetId) || other.applyTargetId == _this.applyTargetId)&&const DeepCollectionEquality().equals(other.payloadSeed, _this.payloadSeed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeSuggestionCreateRequest;
  return Object.hash(runtimeType,_this.kind,_this.hint,_this.applyTargetId,const DeepCollectionEquality().hash(_this.payloadSeed));
}

@override
String toString() {
  final _this = this as WardrobeSuggestionCreateRequest;
  return 'WardrobeSuggestionCreateRequest(kind: ${_this.kind}, hint: ${_this.hint}, applyTargetId: ${_this.applyTargetId}, payloadSeed: ${_this.payloadSeed})';
}


}

/// @nodoc
abstract mixin class $WardrobeSuggestionCreateRequestCopyWith<$Res>  {
  factory $WardrobeSuggestionCreateRequestCopyWith(WardrobeSuggestionCreateRequest value, $Res Function(WardrobeSuggestionCreateRequest) _then) = _$WardrobeSuggestionCreateRequestCopyWithImpl;
@useResult
$Res call({
 String kind, String? hint, String? applyTargetId, Map<String, dynamic>? payloadSeed
});




}
/// @nodoc
class _$WardrobeSuggestionCreateRequestCopyWithImpl<$Res>
    implements $WardrobeSuggestionCreateRequestCopyWith<$Res> {
  _$WardrobeSuggestionCreateRequestCopyWithImpl(this._self, this._then);

  final WardrobeSuggestionCreateRequest _self;
  final $Res Function(WardrobeSuggestionCreateRequest) _then;

/// Create a copy of WardrobeSuggestionCreateRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? hint = freezed,Object? applyTargetId = freezed,Object? payloadSeed = freezed,}) {
  return _then(WardrobeSuggestionCreateRequest(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,applyTargetId: freezed == applyTargetId ? _self.applyTargetId : applyTargetId // ignore: cast_nullable_to_non_nullable
as String?,payloadSeed: freezed == payloadSeed ? _self.payloadSeed : payloadSeed // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeSuggestionCreateRequest].
extension WardrobeSuggestionCreateRequestPatterns on WardrobeSuggestionCreateRequest {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeSuggestionCreateRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeSuggestionCreateRequest() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeSuggestionCreateRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeSuggestionCreateRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeSuggestionCreateRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeSuggestionCreateRequest() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kind,  String? hint,  String? applyTargetId,  Map<String, dynamic>? payloadSeed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeSuggestionCreateRequest() when $default != null:
return $default(_that.kind,_that.hint,_that.applyTargetId,_that.payloadSeed);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kind,  String? hint,  String? applyTargetId,  Map<String, dynamic>? payloadSeed)  $default,) {final _that = this;
switch (_that) {
case _WardrobeSuggestionCreateRequest():
return $default(_that.kind,_that.hint,_that.applyTargetId,_that.payloadSeed);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kind,  String? hint,  String? applyTargetId,  Map<String, dynamic>? payloadSeed)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeSuggestionCreateRequest() when $default != null:
return $default(_that.kind,_that.hint,_that.applyTargetId,_that.payloadSeed);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true, includeIfNull: false)
class _WardrobeSuggestionCreateRequest implements WardrobeSuggestionCreateRequest {
  const _WardrobeSuggestionCreateRequest({required this.kind, this.hint, this.applyTargetId,  Map<String, dynamic>? payloadSeed}): _payloadSeed = payloadSeed;
  factory _WardrobeSuggestionCreateRequest.fromJson(Map<String, dynamic> json) => _$WardrobeSuggestionCreateRequestFromJson(json);

/// `outfit_idea` | `gap_analysis` | `resale_copy` | `packing_list` |
/// `capsule_wardrobe`.
@override final  String kind;
@override final  String? hint;
@override final  String? applyTargetId;
 final  Map<String, dynamic>? _payloadSeed;
@override Map<String, dynamic>? get payloadSeed {
  final value = _payloadSeed;
  if (value == null) return null;
  if (_payloadSeed is EqualUnmodifiableMapView) return _payloadSeed;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of WardrobeSuggestionCreateRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeSuggestionCreateRequestCopyWith<_WardrobeSuggestionCreateRequest> get copyWith => __$WardrobeSuggestionCreateRequestCopyWithImpl<_WardrobeSuggestionCreateRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeSuggestionCreateRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeSuggestionCreateRequest&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.hint, hint) || other.hint == hint)&&(identical(other.applyTargetId, applyTargetId) || other.applyTargetId == applyTargetId)&&const DeepCollectionEquality().equals(other.payloadSeed, _payloadSeed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kind,hint,applyTargetId,const DeepCollectionEquality().hash(_payloadSeed));
}

@override
String toString() {
    return 'WardrobeSuggestionCreateRequest(kind: $kind, hint: $hint, applyTargetId: $applyTargetId, payloadSeed: $payloadSeed)';
}


}

/// @nodoc
abstract mixin class _$WardrobeSuggestionCreateRequestCopyWith<$Res> implements $WardrobeSuggestionCreateRequestCopyWith<$Res> {
  factory _$WardrobeSuggestionCreateRequestCopyWith(_WardrobeSuggestionCreateRequest value, $Res Function(_WardrobeSuggestionCreateRequest) _then) = __$WardrobeSuggestionCreateRequestCopyWithImpl;
@override @useResult
$Res call({
 String kind, String? hint, String? applyTargetId, Map<String, dynamic>? payloadSeed
});




}
/// @nodoc
class __$WardrobeSuggestionCreateRequestCopyWithImpl<$Res>
    implements _$WardrobeSuggestionCreateRequestCopyWith<$Res> {
  __$WardrobeSuggestionCreateRequestCopyWithImpl(this._self, this._then);

  final _WardrobeSuggestionCreateRequest _self;
  final $Res Function(_WardrobeSuggestionCreateRequest) _then;

/// Create a copy of WardrobeSuggestionCreateRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? hint = freezed,Object? applyTargetId = freezed,Object? payloadSeed = freezed,}) {
  return _then(_WardrobeSuggestionCreateRequest(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,applyTargetId: freezed == applyTargetId ? _self.applyTargetId : applyTargetId // ignore: cast_nullable_to_non_nullable
as String?,payloadSeed: freezed == payloadSeed ? _self._payloadSeed : payloadSeed // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}


/// @nodoc
mixin _$WardrobeSuggestionCreateResponse {

 String get id; String get kind; String get correlationId; String get status;
/// Create a copy of WardrobeSuggestionCreateResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeSuggestionCreateResponseCopyWith<WardrobeSuggestionCreateResponse> get copyWith => _$WardrobeSuggestionCreateResponseCopyWithImpl<WardrobeSuggestionCreateResponse>(this as WardrobeSuggestionCreateResponse, _$identity);

  /// Serializes this WardrobeSuggestionCreateResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeSuggestionCreateResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeSuggestionCreateResponse&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.correlationId, _this.correlationId) || other.correlationId == _this.correlationId)&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeSuggestionCreateResponse;
  return Object.hash(runtimeType,_this.id,_this.kind,_this.correlationId,_this.status);
}

@override
String toString() {
  final _this = this as WardrobeSuggestionCreateResponse;
  return 'WardrobeSuggestionCreateResponse(id: ${_this.id}, kind: ${_this.kind}, correlationId: ${_this.correlationId}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $WardrobeSuggestionCreateResponseCopyWith<$Res>  {
  factory $WardrobeSuggestionCreateResponseCopyWith(WardrobeSuggestionCreateResponse value, $Res Function(WardrobeSuggestionCreateResponse) _then) = _$WardrobeSuggestionCreateResponseCopyWithImpl;
@useResult
$Res call({
 String id, String kind, String correlationId, String status
});




}
/// @nodoc
class _$WardrobeSuggestionCreateResponseCopyWithImpl<$Res>
    implements $WardrobeSuggestionCreateResponseCopyWith<$Res> {
  _$WardrobeSuggestionCreateResponseCopyWithImpl(this._self, this._then);

  final WardrobeSuggestionCreateResponse _self;
  final $Res Function(WardrobeSuggestionCreateResponse) _then;

/// Create a copy of WardrobeSuggestionCreateResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? correlationId = null,Object? status = null,}) {
  return _then(WardrobeSuggestionCreateResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,correlationId: null == correlationId ? _self.correlationId : correlationId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeSuggestionCreateResponse].
extension WardrobeSuggestionCreateResponsePatterns on WardrobeSuggestionCreateResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeSuggestionCreateResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeSuggestionCreateResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeSuggestionCreateResponse value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeSuggestionCreateResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeSuggestionCreateResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeSuggestionCreateResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String kind,  String correlationId,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeSuggestionCreateResponse() when $default != null:
return $default(_that.id,_that.kind,_that.correlationId,_that.status);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String kind,  String correlationId,  String status)  $default,) {final _that = this;
switch (_that) {
case _WardrobeSuggestionCreateResponse():
return $default(_that.id,_that.kind,_that.correlationId,_that.status);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String kind,  String correlationId,  String status)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeSuggestionCreateResponse() when $default != null:
return $default(_that.id,_that.kind,_that.correlationId,_that.status);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeSuggestionCreateResponse implements WardrobeSuggestionCreateResponse {
  const _WardrobeSuggestionCreateResponse({required this.id, required this.kind, required this.correlationId, required this.status});
  factory _WardrobeSuggestionCreateResponse.fromJson(Map<String, dynamic> json) => _$WardrobeSuggestionCreateResponseFromJson(json);

@override final  String id;
@override final  String kind;
@override final  String correlationId;
@override final  String status;

/// Create a copy of WardrobeSuggestionCreateResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeSuggestionCreateResponseCopyWith<_WardrobeSuggestionCreateResponse> get copyWith => __$WardrobeSuggestionCreateResponseCopyWithImpl<_WardrobeSuggestionCreateResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeSuggestionCreateResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeSuggestionCreateResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.correlationId, correlationId) || other.correlationId == correlationId)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,kind,correlationId,status);
}

@override
String toString() {
    return 'WardrobeSuggestionCreateResponse(id: $id, kind: $kind, correlationId: $correlationId, status: $status)';
}


}

/// @nodoc
abstract mixin class _$WardrobeSuggestionCreateResponseCopyWith<$Res> implements $WardrobeSuggestionCreateResponseCopyWith<$Res> {
  factory _$WardrobeSuggestionCreateResponseCopyWith(_WardrobeSuggestionCreateResponse value, $Res Function(_WardrobeSuggestionCreateResponse) _then) = __$WardrobeSuggestionCreateResponseCopyWithImpl;
@override @useResult
$Res call({
 String id, String kind, String correlationId, String status
});




}
/// @nodoc
class __$WardrobeSuggestionCreateResponseCopyWithImpl<$Res>
    implements _$WardrobeSuggestionCreateResponseCopyWith<$Res> {
  __$WardrobeSuggestionCreateResponseCopyWithImpl(this._self, this._then);

  final _WardrobeSuggestionCreateResponse _self;
  final $Res Function(_WardrobeSuggestionCreateResponse) _then;

/// Create a copy of WardrobeSuggestionCreateResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? correlationId = null,Object? status = null,}) {
  return _then(_WardrobeSuggestionCreateResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,correlationId: null == correlationId ? _self.correlationId : correlationId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardrobeSuggestion {

 String get id; String get groupId; String get kind;/// A nil Go map marshals as `null` (every `pending-runner` row) —
/// defaulted so one such row never breaks the whole list decode.
 Map<String, dynamic> get payload;/// `pending-runner` while the host has no usable LLM client.
 String get reasoning;/// `create_look` | `add_pack_items` | `update_resale_listing` |
/// `add_wishlist_items` | `create_capsule_look`.
 String get applyKind; String? get applyTargetId; Map<String, dynamic>? get applyDiff;/// `pending` | `accepted` | `rejected` | `failed`.
 String get status; String get provider; String get modelVersion; String get manifestVersion; String? get promptHash; String? get responseHash; String get correlationId; DateTime get createdAt; DateTime? get decidedAt; String? get decidedBy;
/// Create a copy of WardrobeSuggestion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeSuggestionCopyWith<WardrobeSuggestion> get copyWith => _$WardrobeSuggestionCopyWithImpl<WardrobeSuggestion>(this as WardrobeSuggestion, _$identity);

  /// Serializes this WardrobeSuggestion to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeSuggestion;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeSuggestion&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&const DeepCollectionEquality().equals(other.payload, _this.payload)&&(identical(other.reasoning, _this.reasoning) || other.reasoning == _this.reasoning)&&(identical(other.applyKind, _this.applyKind) || other.applyKind == _this.applyKind)&&(identical(other.applyTargetId, _this.applyTargetId) || other.applyTargetId == _this.applyTargetId)&&const DeepCollectionEquality().equals(other.applyDiff, _this.applyDiff)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.provider, _this.provider) || other.provider == _this.provider)&&(identical(other.modelVersion, _this.modelVersion) || other.modelVersion == _this.modelVersion)&&(identical(other.manifestVersion, _this.manifestVersion) || other.manifestVersion == _this.manifestVersion)&&(identical(other.promptHash, _this.promptHash) || other.promptHash == _this.promptHash)&&(identical(other.responseHash, _this.responseHash) || other.responseHash == _this.responseHash)&&(identical(other.correlationId, _this.correlationId) || other.correlationId == _this.correlationId)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.decidedAt, _this.decidedAt) || other.decidedAt == _this.decidedAt)&&(identical(other.decidedBy, _this.decidedBy) || other.decidedBy == _this.decidedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeSuggestion;
  return Object.hash(runtimeType,_this.id,_this.groupId,_this.kind,const DeepCollectionEquality().hash(_this.payload),_this.reasoning,_this.applyKind,_this.applyTargetId,const DeepCollectionEquality().hash(_this.applyDiff),_this.status,_this.provider,_this.modelVersion,_this.manifestVersion,_this.promptHash,_this.responseHash,_this.correlationId,_this.createdAt,_this.decidedAt,_this.decidedBy);
}

@override
String toString() {
  final _this = this as WardrobeSuggestion;
  return 'WardrobeSuggestion(id: ${_this.id}, groupId: ${_this.groupId}, kind: ${_this.kind}, payload: ${_this.payload}, reasoning: ${_this.reasoning}, applyKind: ${_this.applyKind}, applyTargetId: ${_this.applyTargetId}, applyDiff: ${_this.applyDiff}, status: ${_this.status}, provider: ${_this.provider}, modelVersion: ${_this.modelVersion}, manifestVersion: ${_this.manifestVersion}, promptHash: ${_this.promptHash}, responseHash: ${_this.responseHash}, correlationId: ${_this.correlationId}, createdAt: ${_this.createdAt}, decidedAt: ${_this.decidedAt}, decidedBy: ${_this.decidedBy})';
}


}

/// @nodoc
abstract mixin class $WardrobeSuggestionCopyWith<$Res>  {
  factory $WardrobeSuggestionCopyWith(WardrobeSuggestion value, $Res Function(WardrobeSuggestion) _then) = _$WardrobeSuggestionCopyWithImpl;
@useResult
$Res call({
 String id, String groupId, String kind, Map<String, dynamic> payload, String reasoning, String applyKind, String? applyTargetId, Map<String, dynamic>? applyDiff, String status, String provider, String modelVersion, String manifestVersion, String? promptHash, String? responseHash, String correlationId, DateTime createdAt, DateTime? decidedAt, String? decidedBy
});




}
/// @nodoc
class _$WardrobeSuggestionCopyWithImpl<$Res>
    implements $WardrobeSuggestionCopyWith<$Res> {
  _$WardrobeSuggestionCopyWithImpl(this._self, this._then);

  final WardrobeSuggestion _self;
  final $Res Function(WardrobeSuggestion) _then;

/// Create a copy of WardrobeSuggestion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? groupId = null,Object? kind = null,Object? payload = null,Object? reasoning = null,Object? applyKind = null,Object? applyTargetId = freezed,Object? applyDiff = freezed,Object? status = null,Object? provider = null,Object? modelVersion = null,Object? manifestVersion = null,Object? promptHash = freezed,Object? responseHash = freezed,Object? correlationId = null,Object? createdAt = null,Object? decidedAt = freezed,Object? decidedBy = freezed,}) {
  return _then(WardrobeSuggestion(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,reasoning: null == reasoning ? _self.reasoning : reasoning // ignore: cast_nullable_to_non_nullable
as String,applyKind: null == applyKind ? _self.applyKind : applyKind // ignore: cast_nullable_to_non_nullable
as String,applyTargetId: freezed == applyTargetId ? _self.applyTargetId : applyTargetId // ignore: cast_nullable_to_non_nullable
as String?,applyDiff: freezed == applyDiff ? _self.applyDiff : applyDiff // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,modelVersion: null == modelVersion ? _self.modelVersion : modelVersion // ignore: cast_nullable_to_non_nullable
as String,manifestVersion: null == manifestVersion ? _self.manifestVersion : manifestVersion // ignore: cast_nullable_to_non_nullable
as String,promptHash: freezed == promptHash ? _self.promptHash : promptHash // ignore: cast_nullable_to_non_nullable
as String?,responseHash: freezed == responseHash ? _self.responseHash : responseHash // ignore: cast_nullable_to_non_nullable
as String?,correlationId: null == correlationId ? _self.correlationId : correlationId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,decidedAt: freezed == decidedAt ? _self.decidedAt : decidedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,decidedBy: freezed == decidedBy ? _self.decidedBy : decidedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeSuggestion].
extension WardrobeSuggestionPatterns on WardrobeSuggestion {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeSuggestion value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeSuggestion() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeSuggestion value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeSuggestion():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeSuggestion value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeSuggestion() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String groupId,  String kind,  Map<String, dynamic> payload,  String reasoning,  String applyKind,  String? applyTargetId,  Map<String, dynamic>? applyDiff,  String status,  String provider,  String modelVersion,  String manifestVersion,  String? promptHash,  String? responseHash,  String correlationId,  DateTime createdAt,  DateTime? decidedAt,  String? decidedBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeSuggestion() when $default != null:
return $default(_that.id,_that.groupId,_that.kind,_that.payload,_that.reasoning,_that.applyKind,_that.applyTargetId,_that.applyDiff,_that.status,_that.provider,_that.modelVersion,_that.manifestVersion,_that.promptHash,_that.responseHash,_that.correlationId,_that.createdAt,_that.decidedAt,_that.decidedBy);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String groupId,  String kind,  Map<String, dynamic> payload,  String reasoning,  String applyKind,  String? applyTargetId,  Map<String, dynamic>? applyDiff,  String status,  String provider,  String modelVersion,  String manifestVersion,  String? promptHash,  String? responseHash,  String correlationId,  DateTime createdAt,  DateTime? decidedAt,  String? decidedBy)  $default,) {final _that = this;
switch (_that) {
case _WardrobeSuggestion():
return $default(_that.id,_that.groupId,_that.kind,_that.payload,_that.reasoning,_that.applyKind,_that.applyTargetId,_that.applyDiff,_that.status,_that.provider,_that.modelVersion,_that.manifestVersion,_that.promptHash,_that.responseHash,_that.correlationId,_that.createdAt,_that.decidedAt,_that.decidedBy);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String groupId,  String kind,  Map<String, dynamic> payload,  String reasoning,  String applyKind,  String? applyTargetId,  Map<String, dynamic>? applyDiff,  String status,  String provider,  String modelVersion,  String manifestVersion,  String? promptHash,  String? responseHash,  String correlationId,  DateTime createdAt,  DateTime? decidedAt,  String? decidedBy)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeSuggestion() when $default != null:
return $default(_that.id,_that.groupId,_that.kind,_that.payload,_that.reasoning,_that.applyKind,_that.applyTargetId,_that.applyDiff,_that.status,_that.provider,_that.modelVersion,_that.manifestVersion,_that.promptHash,_that.responseHash,_that.correlationId,_that.createdAt,_that.decidedAt,_that.decidedBy);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeSuggestion implements WardrobeSuggestion {
  const _WardrobeSuggestion({required this.id, required this.groupId, required this.kind,  Map<String, dynamic> payload = const <String, dynamic>{}, this.reasoning = '', this.applyKind = '', this.applyTargetId,  Map<String, dynamic>? applyDiff, required this.status, this.provider = '', this.modelVersion = '', this.manifestVersion = '', this.promptHash, this.responseHash, this.correlationId = '', required this.createdAt, this.decidedAt, this.decidedBy}): _payload = payload,_applyDiff = applyDiff;
  factory _WardrobeSuggestion.fromJson(Map<String, dynamic> json) => _$WardrobeSuggestionFromJson(json);

@override final  String id;
@override final  String groupId;
@override final  String kind;
/// A nil Go map marshals as `null` (every `pending-runner` row) —
/// defaulted so one such row never breaks the whole list decode.
 final  Map<String, dynamic> _payload;
/// A nil Go map marshals as `null` (every `pending-runner` row) —
/// defaulted so one such row never breaks the whole list decode.
@override@JsonKey() Map<String, dynamic> get payload {
  if (_payload is EqualUnmodifiableMapView) return _payload;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_payload);
}

/// `pending-runner` while the host has no usable LLM client.
@override@JsonKey() final  String reasoning;
/// `create_look` | `add_pack_items` | `update_resale_listing` |
/// `add_wishlist_items` | `create_capsule_look`.
@override@JsonKey() final  String applyKind;
@override final  String? applyTargetId;
 final  Map<String, dynamic>? _applyDiff;
@override Map<String, dynamic>? get applyDiff {
  final value = _applyDiff;
  if (value == null) return null;
  if (_applyDiff is EqualUnmodifiableMapView) return _applyDiff;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

/// `pending` | `accepted` | `rejected` | `failed`.
@override final  String status;
@override@JsonKey() final  String provider;
@override@JsonKey() final  String modelVersion;
@override@JsonKey() final  String manifestVersion;
@override final  String? promptHash;
@override final  String? responseHash;
@override@JsonKey() final  String correlationId;
@override final  DateTime createdAt;
@override final  DateTime? decidedAt;
@override final  String? decidedBy;

/// Create a copy of WardrobeSuggestion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeSuggestionCopyWith<_WardrobeSuggestion> get copyWith => __$WardrobeSuggestionCopyWithImpl<_WardrobeSuggestion>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeSuggestionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeSuggestion&&(identical(other.id, id) || other.id == id)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.kind, kind) || other.kind == kind)&&const DeepCollectionEquality().equals(other.payload, _payload)&&(identical(other.reasoning, reasoning) || other.reasoning == reasoning)&&(identical(other.applyKind, applyKind) || other.applyKind == applyKind)&&(identical(other.applyTargetId, applyTargetId) || other.applyTargetId == applyTargetId)&&const DeepCollectionEquality().equals(other.applyDiff, _applyDiff)&&(identical(other.status, status) || other.status == status)&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.modelVersion, modelVersion) || other.modelVersion == modelVersion)&&(identical(other.manifestVersion, manifestVersion) || other.manifestVersion == manifestVersion)&&(identical(other.promptHash, promptHash) || other.promptHash == promptHash)&&(identical(other.responseHash, responseHash) || other.responseHash == responseHash)&&(identical(other.correlationId, correlationId) || other.correlationId == correlationId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.decidedAt, decidedAt) || other.decidedAt == decidedAt)&&(identical(other.decidedBy, decidedBy) || other.decidedBy == decidedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,groupId,kind,const DeepCollectionEquality().hash(_payload),reasoning,applyKind,applyTargetId,const DeepCollectionEquality().hash(_applyDiff),status,provider,modelVersion,manifestVersion,promptHash,responseHash,correlationId,createdAt,decidedAt,decidedBy);
}

@override
String toString() {
    return 'WardrobeSuggestion(id: $id, groupId: $groupId, kind: $kind, payload: $payload, reasoning: $reasoning, applyKind: $applyKind, applyTargetId: $applyTargetId, applyDiff: $applyDiff, status: $status, provider: $provider, modelVersion: $modelVersion, manifestVersion: $manifestVersion, promptHash: $promptHash, responseHash: $responseHash, correlationId: $correlationId, createdAt: $createdAt, decidedAt: $decidedAt, decidedBy: $decidedBy)';
}


}

/// @nodoc
abstract mixin class _$WardrobeSuggestionCopyWith<$Res> implements $WardrobeSuggestionCopyWith<$Res> {
  factory _$WardrobeSuggestionCopyWith(_WardrobeSuggestion value, $Res Function(_WardrobeSuggestion) _then) = __$WardrobeSuggestionCopyWithImpl;
@override @useResult
$Res call({
 String id, String groupId, String kind, Map<String, dynamic> payload, String reasoning, String applyKind, String? applyTargetId, Map<String, dynamic>? applyDiff, String status, String provider, String modelVersion, String manifestVersion, String? promptHash, String? responseHash, String correlationId, DateTime createdAt, DateTime? decidedAt, String? decidedBy
});




}
/// @nodoc
class __$WardrobeSuggestionCopyWithImpl<$Res>
    implements _$WardrobeSuggestionCopyWith<$Res> {
  __$WardrobeSuggestionCopyWithImpl(this._self, this._then);

  final _WardrobeSuggestion _self;
  final $Res Function(_WardrobeSuggestion) _then;

/// Create a copy of WardrobeSuggestion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? groupId = null,Object? kind = null,Object? payload = null,Object? reasoning = null,Object? applyKind = null,Object? applyTargetId = freezed,Object? applyDiff = freezed,Object? status = null,Object? provider = null,Object? modelVersion = null,Object? manifestVersion = null,Object? promptHash = freezed,Object? responseHash = freezed,Object? correlationId = null,Object? createdAt = null,Object? decidedAt = freezed,Object? decidedBy = freezed,}) {
  return _then(_WardrobeSuggestion(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,payload: null == payload ? _self._payload : payload // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,reasoning: null == reasoning ? _self.reasoning : reasoning // ignore: cast_nullable_to_non_nullable
as String,applyKind: null == applyKind ? _self.applyKind : applyKind // ignore: cast_nullable_to_non_nullable
as String,applyTargetId: freezed == applyTargetId ? _self.applyTargetId : applyTargetId // ignore: cast_nullable_to_non_nullable
as String?,applyDiff: freezed == applyDiff ? _self._applyDiff : applyDiff // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,modelVersion: null == modelVersion ? _self.modelVersion : modelVersion // ignore: cast_nullable_to_non_nullable
as String,manifestVersion: null == manifestVersion ? _self.manifestVersion : manifestVersion // ignore: cast_nullable_to_non_nullable
as String,promptHash: freezed == promptHash ? _self.promptHash : promptHash // ignore: cast_nullable_to_non_nullable
as String?,responseHash: freezed == responseHash ? _self.responseHash : responseHash // ignore: cast_nullable_to_non_nullable
as String?,correlationId: null == correlationId ? _self.correlationId : correlationId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,decidedAt: freezed == decidedAt ? _self.decidedAt : decidedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,decidedBy: freezed == decidedBy ? _self.decidedBy : decidedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WardrobeSuggestionAuditEntry {

 String get id; String get kind; String get provider; String get modelVersion; String get promptHash; String? get responseHash; int get inputBytes; int? get outputBytes; int get durationMs; String get status; String? get error; String get correlationId; DateTime get occurredAt;
/// Create a copy of WardrobeSuggestionAuditEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeSuggestionAuditEntryCopyWith<WardrobeSuggestionAuditEntry> get copyWith => _$WardrobeSuggestionAuditEntryCopyWithImpl<WardrobeSuggestionAuditEntry>(this as WardrobeSuggestionAuditEntry, _$identity);

  /// Serializes this WardrobeSuggestionAuditEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeSuggestionAuditEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeSuggestionAuditEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.provider, _this.provider) || other.provider == _this.provider)&&(identical(other.modelVersion, _this.modelVersion) || other.modelVersion == _this.modelVersion)&&(identical(other.promptHash, _this.promptHash) || other.promptHash == _this.promptHash)&&(identical(other.responseHash, _this.responseHash) || other.responseHash == _this.responseHash)&&(identical(other.inputBytes, _this.inputBytes) || other.inputBytes == _this.inputBytes)&&(identical(other.outputBytes, _this.outputBytes) || other.outputBytes == _this.outputBytes)&&(identical(other.durationMs, _this.durationMs) || other.durationMs == _this.durationMs)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.correlationId, _this.correlationId) || other.correlationId == _this.correlationId)&&(identical(other.occurredAt, _this.occurredAt) || other.occurredAt == _this.occurredAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeSuggestionAuditEntry;
  return Object.hash(runtimeType,_this.id,_this.kind,_this.provider,_this.modelVersion,_this.promptHash,_this.responseHash,_this.inputBytes,_this.outputBytes,_this.durationMs,_this.status,_this.error,_this.correlationId,_this.occurredAt);
}

@override
String toString() {
  final _this = this as WardrobeSuggestionAuditEntry;
  return 'WardrobeSuggestionAuditEntry(id: ${_this.id}, kind: ${_this.kind}, provider: ${_this.provider}, modelVersion: ${_this.modelVersion}, promptHash: ${_this.promptHash}, responseHash: ${_this.responseHash}, inputBytes: ${_this.inputBytes}, outputBytes: ${_this.outputBytes}, durationMs: ${_this.durationMs}, status: ${_this.status}, error: ${_this.error}, correlationId: ${_this.correlationId}, occurredAt: ${_this.occurredAt})';
}


}

/// @nodoc
abstract mixin class $WardrobeSuggestionAuditEntryCopyWith<$Res>  {
  factory $WardrobeSuggestionAuditEntryCopyWith(WardrobeSuggestionAuditEntry value, $Res Function(WardrobeSuggestionAuditEntry) _then) = _$WardrobeSuggestionAuditEntryCopyWithImpl;
@useResult
$Res call({
 String id, String kind, String provider, String modelVersion, String promptHash, String? responseHash, int inputBytes, int? outputBytes, int durationMs, String status, String? error, String correlationId, DateTime occurredAt
});




}
/// @nodoc
class _$WardrobeSuggestionAuditEntryCopyWithImpl<$Res>
    implements $WardrobeSuggestionAuditEntryCopyWith<$Res> {
  _$WardrobeSuggestionAuditEntryCopyWithImpl(this._self, this._then);

  final WardrobeSuggestionAuditEntry _self;
  final $Res Function(WardrobeSuggestionAuditEntry) _then;

/// Create a copy of WardrobeSuggestionAuditEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? provider = null,Object? modelVersion = null,Object? promptHash = null,Object? responseHash = freezed,Object? inputBytes = null,Object? outputBytes = freezed,Object? durationMs = null,Object? status = null,Object? error = freezed,Object? correlationId = null,Object? occurredAt = null,}) {
  return _then(WardrobeSuggestionAuditEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,modelVersion: null == modelVersion ? _self.modelVersion : modelVersion // ignore: cast_nullable_to_non_nullable
as String,promptHash: null == promptHash ? _self.promptHash : promptHash // ignore: cast_nullable_to_non_nullable
as String,responseHash: freezed == responseHash ? _self.responseHash : responseHash // ignore: cast_nullable_to_non_nullable
as String?,inputBytes: null == inputBytes ? _self.inputBytes : inputBytes // ignore: cast_nullable_to_non_nullable
as int,outputBytes: freezed == outputBytes ? _self.outputBytes : outputBytes // ignore: cast_nullable_to_non_nullable
as int?,durationMs: null == durationMs ? _self.durationMs : durationMs // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,correlationId: null == correlationId ? _self.correlationId : correlationId // ignore: cast_nullable_to_non_nullable
as String,occurredAt: null == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeSuggestionAuditEntry].
extension WardrobeSuggestionAuditEntryPatterns on WardrobeSuggestionAuditEntry {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeSuggestionAuditEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeSuggestionAuditEntry() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeSuggestionAuditEntry value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeSuggestionAuditEntry():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeSuggestionAuditEntry value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeSuggestionAuditEntry() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String kind,  String provider,  String modelVersion,  String promptHash,  String? responseHash,  int inputBytes,  int? outputBytes,  int durationMs,  String status,  String? error,  String correlationId,  DateTime occurredAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeSuggestionAuditEntry() when $default != null:
return $default(_that.id,_that.kind,_that.provider,_that.modelVersion,_that.promptHash,_that.responseHash,_that.inputBytes,_that.outputBytes,_that.durationMs,_that.status,_that.error,_that.correlationId,_that.occurredAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String kind,  String provider,  String modelVersion,  String promptHash,  String? responseHash,  int inputBytes,  int? outputBytes,  int durationMs,  String status,  String? error,  String correlationId,  DateTime occurredAt)  $default,) {final _that = this;
switch (_that) {
case _WardrobeSuggestionAuditEntry():
return $default(_that.id,_that.kind,_that.provider,_that.modelVersion,_that.promptHash,_that.responseHash,_that.inputBytes,_that.outputBytes,_that.durationMs,_that.status,_that.error,_that.correlationId,_that.occurredAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String kind,  String provider,  String modelVersion,  String promptHash,  String? responseHash,  int inputBytes,  int? outputBytes,  int durationMs,  String status,  String? error,  String correlationId,  DateTime occurredAt)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeSuggestionAuditEntry() when $default != null:
return $default(_that.id,_that.kind,_that.provider,_that.modelVersion,_that.promptHash,_that.responseHash,_that.inputBytes,_that.outputBytes,_that.durationMs,_that.status,_that.error,_that.correlationId,_that.occurredAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeSuggestionAuditEntry implements WardrobeSuggestionAuditEntry {
  const _WardrobeSuggestionAuditEntry({required this.id, required this.kind, required this.provider, required this.modelVersion, this.promptHash = '', this.responseHash, this.inputBytes = 0, this.outputBytes, required this.durationMs, required this.status, this.error, required this.correlationId, required this.occurredAt});
  factory _WardrobeSuggestionAuditEntry.fromJson(Map<String, dynamic> json) => _$WardrobeSuggestionAuditEntryFromJson(json);

@override final  String id;
@override final  String kind;
@override final  String provider;
@override final  String modelVersion;
@override@JsonKey() final  String promptHash;
@override final  String? responseHash;
@override@JsonKey() final  int inputBytes;
@override final  int? outputBytes;
@override final  int durationMs;
@override final  String status;
@override final  String? error;
@override final  String correlationId;
@override final  DateTime occurredAt;

/// Create a copy of WardrobeSuggestionAuditEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeSuggestionAuditEntryCopyWith<_WardrobeSuggestionAuditEntry> get copyWith => __$WardrobeSuggestionAuditEntryCopyWithImpl<_WardrobeSuggestionAuditEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeSuggestionAuditEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeSuggestionAuditEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.modelVersion, modelVersion) || other.modelVersion == modelVersion)&&(identical(other.promptHash, promptHash) || other.promptHash == promptHash)&&(identical(other.responseHash, responseHash) || other.responseHash == responseHash)&&(identical(other.inputBytes, inputBytes) || other.inputBytes == inputBytes)&&(identical(other.outputBytes, outputBytes) || other.outputBytes == outputBytes)&&(identical(other.durationMs, durationMs) || other.durationMs == durationMs)&&(identical(other.status, status) || other.status == status)&&(identical(other.error, error) || other.error == error)&&(identical(other.correlationId, correlationId) || other.correlationId == correlationId)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,kind,provider,modelVersion,promptHash,responseHash,inputBytes,outputBytes,durationMs,status,error,correlationId,occurredAt);
}

@override
String toString() {
    return 'WardrobeSuggestionAuditEntry(id: $id, kind: $kind, provider: $provider, modelVersion: $modelVersion, promptHash: $promptHash, responseHash: $responseHash, inputBytes: $inputBytes, outputBytes: $outputBytes, durationMs: $durationMs, status: $status, error: $error, correlationId: $correlationId, occurredAt: $occurredAt)';
}


}

/// @nodoc
abstract mixin class _$WardrobeSuggestionAuditEntryCopyWith<$Res> implements $WardrobeSuggestionAuditEntryCopyWith<$Res> {
  factory _$WardrobeSuggestionAuditEntryCopyWith(_WardrobeSuggestionAuditEntry value, $Res Function(_WardrobeSuggestionAuditEntry) _then) = __$WardrobeSuggestionAuditEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, String kind, String provider, String modelVersion, String promptHash, String? responseHash, int inputBytes, int? outputBytes, int durationMs, String status, String? error, String correlationId, DateTime occurredAt
});




}
/// @nodoc
class __$WardrobeSuggestionAuditEntryCopyWithImpl<$Res>
    implements _$WardrobeSuggestionAuditEntryCopyWith<$Res> {
  __$WardrobeSuggestionAuditEntryCopyWithImpl(this._self, this._then);

  final _WardrobeSuggestionAuditEntry _self;
  final $Res Function(_WardrobeSuggestionAuditEntry) _then;

/// Create a copy of WardrobeSuggestionAuditEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? provider = null,Object? modelVersion = null,Object? promptHash = null,Object? responseHash = freezed,Object? inputBytes = null,Object? outputBytes = freezed,Object? durationMs = null,Object? status = null,Object? error = freezed,Object? correlationId = null,Object? occurredAt = null,}) {
  return _then(_WardrobeSuggestionAuditEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,modelVersion: null == modelVersion ? _self.modelVersion : modelVersion // ignore: cast_nullable_to_non_nullable
as String,promptHash: null == promptHash ? _self.promptHash : promptHash // ignore: cast_nullable_to_non_nullable
as String,responseHash: freezed == responseHash ? _self.responseHash : responseHash // ignore: cast_nullable_to_non_nullable
as String?,inputBytes: null == inputBytes ? _self.inputBytes : inputBytes // ignore: cast_nullable_to_non_nullable
as int,outputBytes: freezed == outputBytes ? _self.outputBytes : outputBytes // ignore: cast_nullable_to_non_nullable
as int?,durationMs: null == durationMs ? _self.durationMs : durationMs // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,correlationId: null == correlationId ? _self.correlationId : correlationId // ignore: cast_nullable_to_non_nullable
as String,occurredAt: null == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
