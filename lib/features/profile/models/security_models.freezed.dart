// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'security_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TotpSetupResponse {

 String get secret; String get qrCodeURI;
/// Create a copy of TotpSetupResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TotpSetupResponseCopyWith<TotpSetupResponse> get copyWith => _$TotpSetupResponseCopyWithImpl<TotpSetupResponse>(this as TotpSetupResponse, _$identity);

  /// Serializes this TotpSetupResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TotpSetupResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TotpSetupResponse&&(identical(other.secret, _this.secret) || other.secret == _this.secret)&&(identical(other.qrCodeURI, _this.qrCodeURI) || other.qrCodeURI == _this.qrCodeURI));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TotpSetupResponse;
  return Object.hash(runtimeType,_this.secret,_this.qrCodeURI);
}

@override
String toString() {
  final _this = this as TotpSetupResponse;
  return 'TotpSetupResponse(secret: ${_this.secret}, qrCodeURI: ${_this.qrCodeURI})';
}


}

/// @nodoc
abstract mixin class $TotpSetupResponseCopyWith<$Res>  {
  factory $TotpSetupResponseCopyWith(TotpSetupResponse value, $Res Function(TotpSetupResponse) _then) = _$TotpSetupResponseCopyWithImpl;
@useResult
$Res call({
 String secret, String qrCodeURI
});




}
/// @nodoc
class _$TotpSetupResponseCopyWithImpl<$Res>
    implements $TotpSetupResponseCopyWith<$Res> {
  _$TotpSetupResponseCopyWithImpl(this._self, this._then);

  final TotpSetupResponse _self;
  final $Res Function(TotpSetupResponse) _then;

/// Create a copy of TotpSetupResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? secret = null,Object? qrCodeURI = null,}) {
  return _then(TotpSetupResponse(
secret: null == secret ? _self.secret : secret // ignore: cast_nullable_to_non_nullable
as String,qrCodeURI: null == qrCodeURI ? _self.qrCodeURI : qrCodeURI // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TotpSetupResponse].
extension TotpSetupResponsePatterns on TotpSetupResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TotpSetupResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TotpSetupResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TotpSetupResponse value)  $default,){
final _that = this;
switch (_that) {
case _TotpSetupResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TotpSetupResponse value)?  $default,){
final _that = this;
switch (_that) {
case _TotpSetupResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String secret,  String qrCodeURI)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TotpSetupResponse() when $default != null:
return $default(_that.secret,_that.qrCodeURI);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String secret,  String qrCodeURI)  $default,) {final _that = this;
switch (_that) {
case _TotpSetupResponse():
return $default(_that.secret,_that.qrCodeURI);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String secret,  String qrCodeURI)?  $default,) {final _that = this;
switch (_that) {
case _TotpSetupResponse() when $default != null:
return $default(_that.secret,_that.qrCodeURI);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TotpSetupResponse implements TotpSetupResponse {
  const _TotpSetupResponse({required this.secret, required this.qrCodeURI});
  factory _TotpSetupResponse.fromJson(Map<String, dynamic> json) => _$TotpSetupResponseFromJson(json);

@override final  String secret;
@override final  String qrCodeURI;

/// Create a copy of TotpSetupResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TotpSetupResponseCopyWith<_TotpSetupResponse> get copyWith => __$TotpSetupResponseCopyWithImpl<_TotpSetupResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TotpSetupResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TotpSetupResponse&&(identical(other.secret, secret) || other.secret == secret)&&(identical(other.qrCodeURI, qrCodeURI) || other.qrCodeURI == qrCodeURI));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,secret,qrCodeURI);
}

@override
String toString() {
    return 'TotpSetupResponse(secret: $secret, qrCodeURI: $qrCodeURI)';
}


}

/// @nodoc
abstract mixin class _$TotpSetupResponseCopyWith<$Res> implements $TotpSetupResponseCopyWith<$Res> {
  factory _$TotpSetupResponseCopyWith(_TotpSetupResponse value, $Res Function(_TotpSetupResponse) _then) = __$TotpSetupResponseCopyWithImpl;
@override @useResult
$Res call({
 String secret, String qrCodeURI
});




}
/// @nodoc
class __$TotpSetupResponseCopyWithImpl<$Res>
    implements _$TotpSetupResponseCopyWith<$Res> {
  __$TotpSetupResponseCopyWithImpl(this._self, this._then);

  final _TotpSetupResponse _self;
  final $Res Function(_TotpSetupResponse) _then;

/// Create a copy of TotpSetupResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? secret = null,Object? qrCodeURI = null,}) {
  return _then(_TotpSetupResponse(
secret: null == secret ? _self.secret : secret // ignore: cast_nullable_to_non_nullable
as String,qrCodeURI: null == qrCodeURI ? _self.qrCodeURI : qrCodeURI // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$TwoFactorStatus {

 bool get totpEnabled; int get webauthnCount; int get recoveryCodesRemaining;
/// Create a copy of TwoFactorStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TwoFactorStatusCopyWith<TwoFactorStatus> get copyWith => _$TwoFactorStatusCopyWithImpl<TwoFactorStatus>(this as TwoFactorStatus, _$identity);

  /// Serializes this TwoFactorStatus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TwoFactorStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TwoFactorStatus&&(identical(other.totpEnabled, _this.totpEnabled) || other.totpEnabled == _this.totpEnabled)&&(identical(other.webauthnCount, _this.webauthnCount) || other.webauthnCount == _this.webauthnCount)&&(identical(other.recoveryCodesRemaining, _this.recoveryCodesRemaining) || other.recoveryCodesRemaining == _this.recoveryCodesRemaining));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TwoFactorStatus;
  return Object.hash(runtimeType,_this.totpEnabled,_this.webauthnCount,_this.recoveryCodesRemaining);
}

@override
String toString() {
  final _this = this as TwoFactorStatus;
  return 'TwoFactorStatus(totpEnabled: ${_this.totpEnabled}, webauthnCount: ${_this.webauthnCount}, recoveryCodesRemaining: ${_this.recoveryCodesRemaining})';
}


}

/// @nodoc
abstract mixin class $TwoFactorStatusCopyWith<$Res>  {
  factory $TwoFactorStatusCopyWith(TwoFactorStatus value, $Res Function(TwoFactorStatus) _then) = _$TwoFactorStatusCopyWithImpl;
@useResult
$Res call({
 bool totpEnabled, int webauthnCount, int recoveryCodesRemaining
});




}
/// @nodoc
class _$TwoFactorStatusCopyWithImpl<$Res>
    implements $TwoFactorStatusCopyWith<$Res> {
  _$TwoFactorStatusCopyWithImpl(this._self, this._then);

  final TwoFactorStatus _self;
  final $Res Function(TwoFactorStatus) _then;

/// Create a copy of TwoFactorStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totpEnabled = null,Object? webauthnCount = null,Object? recoveryCodesRemaining = null,}) {
  return _then(TwoFactorStatus(
totpEnabled: null == totpEnabled ? _self.totpEnabled : totpEnabled // ignore: cast_nullable_to_non_nullable
as bool,webauthnCount: null == webauthnCount ? _self.webauthnCount : webauthnCount // ignore: cast_nullable_to_non_nullable
as int,recoveryCodesRemaining: null == recoveryCodesRemaining ? _self.recoveryCodesRemaining : recoveryCodesRemaining // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TwoFactorStatus].
extension TwoFactorStatusPatterns on TwoFactorStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TwoFactorStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TwoFactorStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TwoFactorStatus value)  $default,){
final _that = this;
switch (_that) {
case _TwoFactorStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TwoFactorStatus value)?  $default,){
final _that = this;
switch (_that) {
case _TwoFactorStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool totpEnabled,  int webauthnCount,  int recoveryCodesRemaining)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TwoFactorStatus() when $default != null:
return $default(_that.totpEnabled,_that.webauthnCount,_that.recoveryCodesRemaining);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool totpEnabled,  int webauthnCount,  int recoveryCodesRemaining)  $default,) {final _that = this;
switch (_that) {
case _TwoFactorStatus():
return $default(_that.totpEnabled,_that.webauthnCount,_that.recoveryCodesRemaining);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool totpEnabled,  int webauthnCount,  int recoveryCodesRemaining)?  $default,) {final _that = this;
switch (_that) {
case _TwoFactorStatus() when $default != null:
return $default(_that.totpEnabled,_that.webauthnCount,_that.recoveryCodesRemaining);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TwoFactorStatus implements TwoFactorStatus {
  const _TwoFactorStatus({required this.totpEnabled, required this.webauthnCount, required this.recoveryCodesRemaining});
  factory _TwoFactorStatus.fromJson(Map<String, dynamic> json) => _$TwoFactorStatusFromJson(json);

@override final  bool totpEnabled;
@override final  int webauthnCount;
@override final  int recoveryCodesRemaining;

/// Create a copy of TwoFactorStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TwoFactorStatusCopyWith<_TwoFactorStatus> get copyWith => __$TwoFactorStatusCopyWithImpl<_TwoFactorStatus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TwoFactorStatusToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TwoFactorStatus&&(identical(other.totpEnabled, totpEnabled) || other.totpEnabled == totpEnabled)&&(identical(other.webauthnCount, webauthnCount) || other.webauthnCount == webauthnCount)&&(identical(other.recoveryCodesRemaining, recoveryCodesRemaining) || other.recoveryCodesRemaining == recoveryCodesRemaining));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,totpEnabled,webauthnCount,recoveryCodesRemaining);
}

@override
String toString() {
    return 'TwoFactorStatus(totpEnabled: $totpEnabled, webauthnCount: $webauthnCount, recoveryCodesRemaining: $recoveryCodesRemaining)';
}


}

/// @nodoc
abstract mixin class _$TwoFactorStatusCopyWith<$Res> implements $TwoFactorStatusCopyWith<$Res> {
  factory _$TwoFactorStatusCopyWith(_TwoFactorStatus value, $Res Function(_TwoFactorStatus) _then) = __$TwoFactorStatusCopyWithImpl;
@override @useResult
$Res call({
 bool totpEnabled, int webauthnCount, int recoveryCodesRemaining
});




}
/// @nodoc
class __$TwoFactorStatusCopyWithImpl<$Res>
    implements _$TwoFactorStatusCopyWith<$Res> {
  __$TwoFactorStatusCopyWithImpl(this._self, this._then);

  final _TwoFactorStatus _self;
  final $Res Function(_TwoFactorStatus) _then;

/// Create a copy of TwoFactorStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totpEnabled = null,Object? webauthnCount = null,Object? recoveryCodesRemaining = null,}) {
  return _then(_TwoFactorStatus(
totpEnabled: null == totpEnabled ? _self.totpEnabled : totpEnabled // ignore: cast_nullable_to_non_nullable
as bool,webauthnCount: null == webauthnCount ? _self.webauthnCount : webauthnCount // ignore: cast_nullable_to_non_nullable
as int,recoveryCodesRemaining: null == recoveryCodesRemaining ? _self.recoveryCodesRemaining : recoveryCodesRemaining // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$AuthLink {

 String get id; String get userId; String get providerSlug; String get providerEmail; String get displayName; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of AuthLink
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthLinkCopyWith<AuthLink> get copyWith => _$AuthLinkCopyWithImpl<AuthLink>(this as AuthLink, _$identity);

  /// Serializes this AuthLink to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AuthLink;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthLink&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.providerSlug, _this.providerSlug) || other.providerSlug == _this.providerSlug)&&(identical(other.providerEmail, _this.providerEmail) || other.providerEmail == _this.providerEmail)&&(identical(other.displayName, _this.displayName) || other.displayName == _this.displayName)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AuthLink;
  return Object.hash(runtimeType,_this.id,_this.userId,_this.providerSlug,_this.providerEmail,_this.displayName,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as AuthLink;
  return 'AuthLink(id: ${_this.id}, userId: ${_this.userId}, providerSlug: ${_this.providerSlug}, providerEmail: ${_this.providerEmail}, displayName: ${_this.displayName}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $AuthLinkCopyWith<$Res>  {
  factory $AuthLinkCopyWith(AuthLink value, $Res Function(AuthLink) _then) = _$AuthLinkCopyWithImpl;
@useResult
$Res call({
 String id, String userId, String providerSlug, String providerEmail, String displayName, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$AuthLinkCopyWithImpl<$Res>
    implements $AuthLinkCopyWith<$Res> {
  _$AuthLinkCopyWithImpl(this._self, this._then);

  final AuthLink _self;
  final $Res Function(AuthLink) _then;

/// Create a copy of AuthLink
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? providerSlug = null,Object? providerEmail = null,Object? displayName = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(AuthLink(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,providerSlug: null == providerSlug ? _self.providerSlug : providerSlug // ignore: cast_nullable_to_non_nullable
as String,providerEmail: null == providerEmail ? _self.providerEmail : providerEmail // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthLink].
extension AuthLinkPatterns on AuthLink {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthLink value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthLink() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthLink value)  $default,){
final _that = this;
switch (_that) {
case _AuthLink():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthLink value)?  $default,){
final _that = this;
switch (_that) {
case _AuthLink() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String userId,  String providerSlug,  String providerEmail,  String displayName,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthLink() when $default != null:
return $default(_that.id,_that.userId,_that.providerSlug,_that.providerEmail,_that.displayName,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String userId,  String providerSlug,  String providerEmail,  String displayName,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _AuthLink():
return $default(_that.id,_that.userId,_that.providerSlug,_that.providerEmail,_that.displayName,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String userId,  String providerSlug,  String providerEmail,  String displayName,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _AuthLink() when $default != null:
return $default(_that.id,_that.userId,_that.providerSlug,_that.providerEmail,_that.displayName,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthLink implements AuthLink {
  const _AuthLink({required this.id, required this.userId, required this.providerSlug, required this.providerEmail, this.displayName = '', required this.createdAt, required this.updatedAt});
  factory _AuthLink.fromJson(Map<String, dynamic> json) => _$AuthLinkFromJson(json);

@override final  String id;
@override final  String userId;
@override final  String providerSlug;
@override final  String providerEmail;
@override@JsonKey() final  String displayName;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of AuthLink
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthLinkCopyWith<_AuthLink> get copyWith => __$AuthLinkCopyWithImpl<_AuthLink>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthLinkToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthLink&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.providerSlug, providerSlug) || other.providerSlug == providerSlug)&&(identical(other.providerEmail, providerEmail) || other.providerEmail == providerEmail)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,userId,providerSlug,providerEmail,displayName,createdAt,updatedAt);
}

@override
String toString() {
    return 'AuthLink(id: $id, userId: $userId, providerSlug: $providerSlug, providerEmail: $providerEmail, displayName: $displayName, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$AuthLinkCopyWith<$Res> implements $AuthLinkCopyWith<$Res> {
  factory _$AuthLinkCopyWith(_AuthLink value, $Res Function(_AuthLink) _then) = __$AuthLinkCopyWithImpl;
@override @useResult
$Res call({
 String id, String userId, String providerSlug, String providerEmail, String displayName, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$AuthLinkCopyWithImpl<$Res>
    implements _$AuthLinkCopyWith<$Res> {
  __$AuthLinkCopyWithImpl(this._self, this._then);

  final _AuthLink _self;
  final $Res Function(_AuthLink) _then;

/// Create a copy of AuthLink
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? providerSlug = null,Object? providerEmail = null,Object? displayName = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_AuthLink(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,providerSlug: null == providerSlug ? _self.providerSlug : providerSlug // ignore: cast_nullable_to_non_nullable
as String,providerEmail: null == providerEmail ? _self.providerEmail : providerEmail // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$WebAuthnCredential {

 String get id; String get name; DateTime get createdAt; DateTime? get lastUsedAt; List<String> get transports; bool get backupEligible;
/// Create a copy of WebAuthnCredential
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WebAuthnCredentialCopyWith<WebAuthnCredential> get copyWith => _$WebAuthnCredentialCopyWithImpl<WebAuthnCredential>(this as WebAuthnCredential, _$identity);

  /// Serializes this WebAuthnCredential to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WebAuthnCredential;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WebAuthnCredential&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.lastUsedAt, _this.lastUsedAt) || other.lastUsedAt == _this.lastUsedAt)&&const DeepCollectionEquality().equals(other.transports, _this.transports)&&(identical(other.backupEligible, _this.backupEligible) || other.backupEligible == _this.backupEligible));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WebAuthnCredential;
  return Object.hash(runtimeType,_this.id,_this.name,_this.createdAt,_this.lastUsedAt,const DeepCollectionEquality().hash(_this.transports),_this.backupEligible);
}

@override
String toString() {
  final _this = this as WebAuthnCredential;
  return 'WebAuthnCredential(id: ${_this.id}, name: ${_this.name}, createdAt: ${_this.createdAt}, lastUsedAt: ${_this.lastUsedAt}, transports: ${_this.transports}, backupEligible: ${_this.backupEligible})';
}


}

/// @nodoc
abstract mixin class $WebAuthnCredentialCopyWith<$Res>  {
  factory $WebAuthnCredentialCopyWith(WebAuthnCredential value, $Res Function(WebAuthnCredential) _then) = _$WebAuthnCredentialCopyWithImpl;
@useResult
$Res call({
 String id, String name, DateTime createdAt, DateTime? lastUsedAt, List<String> transports, bool backupEligible
});




}
/// @nodoc
class _$WebAuthnCredentialCopyWithImpl<$Res>
    implements $WebAuthnCredentialCopyWith<$Res> {
  _$WebAuthnCredentialCopyWithImpl(this._self, this._then);

  final WebAuthnCredential _self;
  final $Res Function(WebAuthnCredential) _then;

/// Create a copy of WebAuthnCredential
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? createdAt = null,Object? lastUsedAt = freezed,Object? transports = null,Object? backupEligible = null,}) {
  return _then(WebAuthnCredential(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastUsedAt: freezed == lastUsedAt ? _self.lastUsedAt : lastUsedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,transports: null == transports ? _self.transports : transports // ignore: cast_nullable_to_non_nullable
as List<String>,backupEligible: null == backupEligible ? _self.backupEligible : backupEligible // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WebAuthnCredential].
extension WebAuthnCredentialPatterns on WebAuthnCredential {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WebAuthnCredential value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WebAuthnCredential() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WebAuthnCredential value)  $default,){
final _that = this;
switch (_that) {
case _WebAuthnCredential():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WebAuthnCredential value)?  $default,){
final _that = this;
switch (_that) {
case _WebAuthnCredential() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  DateTime createdAt,  DateTime? lastUsedAt,  List<String> transports,  bool backupEligible)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WebAuthnCredential() when $default != null:
return $default(_that.id,_that.name,_that.createdAt,_that.lastUsedAt,_that.transports,_that.backupEligible);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  DateTime createdAt,  DateTime? lastUsedAt,  List<String> transports,  bool backupEligible)  $default,) {final _that = this;
switch (_that) {
case _WebAuthnCredential():
return $default(_that.id,_that.name,_that.createdAt,_that.lastUsedAt,_that.transports,_that.backupEligible);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  DateTime createdAt,  DateTime? lastUsedAt,  List<String> transports,  bool backupEligible)?  $default,) {final _that = this;
switch (_that) {
case _WebAuthnCredential() when $default != null:
return $default(_that.id,_that.name,_that.createdAt,_that.lastUsedAt,_that.transports,_that.backupEligible);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WebAuthnCredential implements WebAuthnCredential {
  const _WebAuthnCredential({required this.id, this.name = '', required this.createdAt, this.lastUsedAt,  List<String> transports = const <String>[], this.backupEligible = false}): _transports = transports;
  factory _WebAuthnCredential.fromJson(Map<String, dynamic> json) => _$WebAuthnCredentialFromJson(json);

@override final  String id;
@override@JsonKey() final  String name;
@override final  DateTime createdAt;
@override final  DateTime? lastUsedAt;
 final  List<String> _transports;
@override@JsonKey() List<String> get transports {
  if (_transports is EqualUnmodifiableListView) return _transports;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_transports);
}

@override@JsonKey() final  bool backupEligible;

/// Create a copy of WebAuthnCredential
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WebAuthnCredentialCopyWith<_WebAuthnCredential> get copyWith => __$WebAuthnCredentialCopyWithImpl<_WebAuthnCredential>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WebAuthnCredentialToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WebAuthnCredential&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.lastUsedAt, lastUsedAt) || other.lastUsedAt == lastUsedAt)&&const DeepCollectionEquality().equals(other.transports, _transports)&&(identical(other.backupEligible, backupEligible) || other.backupEligible == backupEligible));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,createdAt,lastUsedAt,const DeepCollectionEquality().hash(_transports),backupEligible);
}

@override
String toString() {
    return 'WebAuthnCredential(id: $id, name: $name, createdAt: $createdAt, lastUsedAt: $lastUsedAt, transports: $transports, backupEligible: $backupEligible)';
}


}

/// @nodoc
abstract mixin class _$WebAuthnCredentialCopyWith<$Res> implements $WebAuthnCredentialCopyWith<$Res> {
  factory _$WebAuthnCredentialCopyWith(_WebAuthnCredential value, $Res Function(_WebAuthnCredential) _then) = __$WebAuthnCredentialCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, DateTime createdAt, DateTime? lastUsedAt, List<String> transports, bool backupEligible
});




}
/// @nodoc
class __$WebAuthnCredentialCopyWithImpl<$Res>
    implements _$WebAuthnCredentialCopyWith<$Res> {
  __$WebAuthnCredentialCopyWithImpl(this._self, this._then);

  final _WebAuthnCredential _self;
  final $Res Function(_WebAuthnCredential) _then;

/// Create a copy of WebAuthnCredential
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? createdAt = null,Object? lastUsedAt = freezed,Object? transports = null,Object? backupEligible = null,}) {
  return _then(_WebAuthnCredential(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastUsedAt: freezed == lastUsedAt ? _self.lastUsedAt : lastUsedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,transports: null == transports ? _self._transports : transports // ignore: cast_nullable_to_non_nullable
as List<String>,backupEligible: null == backupEligible ? _self.backupEligible : backupEligible // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$AvailableAuthProvider {

 String get slug; String get displayName;
/// Create a copy of AvailableAuthProvider
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AvailableAuthProviderCopyWith<AvailableAuthProvider> get copyWith => _$AvailableAuthProviderCopyWithImpl<AvailableAuthProvider>(this as AvailableAuthProvider, _$identity);

  /// Serializes this AvailableAuthProvider to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AvailableAuthProvider;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AvailableAuthProvider&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.displayName, _this.displayName) || other.displayName == _this.displayName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AvailableAuthProvider;
  return Object.hash(runtimeType,_this.slug,_this.displayName);
}

@override
String toString() {
  final _this = this as AvailableAuthProvider;
  return 'AvailableAuthProvider(slug: ${_this.slug}, displayName: ${_this.displayName})';
}


}

/// @nodoc
abstract mixin class $AvailableAuthProviderCopyWith<$Res>  {
  factory $AvailableAuthProviderCopyWith(AvailableAuthProvider value, $Res Function(AvailableAuthProvider) _then) = _$AvailableAuthProviderCopyWithImpl;
@useResult
$Res call({
 String slug, String displayName
});




}
/// @nodoc
class _$AvailableAuthProviderCopyWithImpl<$Res>
    implements $AvailableAuthProviderCopyWith<$Res> {
  _$AvailableAuthProviderCopyWithImpl(this._self, this._then);

  final AvailableAuthProvider _self;
  final $Res Function(AvailableAuthProvider) _then;

/// Create a copy of AvailableAuthProvider
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? slug = null,Object? displayName = null,}) {
  return _then(AvailableAuthProvider(
slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AvailableAuthProvider].
extension AvailableAuthProviderPatterns on AvailableAuthProvider {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AvailableAuthProvider value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AvailableAuthProvider() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AvailableAuthProvider value)  $default,){
final _that = this;
switch (_that) {
case _AvailableAuthProvider():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AvailableAuthProvider value)?  $default,){
final _that = this;
switch (_that) {
case _AvailableAuthProvider() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String slug,  String displayName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AvailableAuthProvider() when $default != null:
return $default(_that.slug,_that.displayName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String slug,  String displayName)  $default,) {final _that = this;
switch (_that) {
case _AvailableAuthProvider():
return $default(_that.slug,_that.displayName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String slug,  String displayName)?  $default,) {final _that = this;
switch (_that) {
case _AvailableAuthProvider() when $default != null:
return $default(_that.slug,_that.displayName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AvailableAuthProvider implements AvailableAuthProvider {
  const _AvailableAuthProvider({required this.slug, this.displayName = ''});
  factory _AvailableAuthProvider.fromJson(Map<String, dynamic> json) => _$AvailableAuthProviderFromJson(json);

@override final  String slug;
@override@JsonKey() final  String displayName;

/// Create a copy of AvailableAuthProvider
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AvailableAuthProviderCopyWith<_AvailableAuthProvider> get copyWith => __$AvailableAuthProviderCopyWithImpl<_AvailableAuthProvider>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AvailableAuthProviderToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AvailableAuthProvider&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.displayName, displayName) || other.displayName == displayName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,slug,displayName);
}

@override
String toString() {
    return 'AvailableAuthProvider(slug: $slug, displayName: $displayName)';
}


}

/// @nodoc
abstract mixin class _$AvailableAuthProviderCopyWith<$Res> implements $AvailableAuthProviderCopyWith<$Res> {
  factory _$AvailableAuthProviderCopyWith(_AvailableAuthProvider value, $Res Function(_AvailableAuthProvider) _then) = __$AvailableAuthProviderCopyWithImpl;
@override @useResult
$Res call({
 String slug, String displayName
});




}
/// @nodoc
class __$AvailableAuthProviderCopyWithImpl<$Res>
    implements _$AvailableAuthProviderCopyWith<$Res> {
  __$AvailableAuthProviderCopyWithImpl(this._self, this._then);

  final _AvailableAuthProvider _self;
  final $Res Function(_AvailableAuthProvider) _then;

/// Create a copy of AvailableAuthProvider
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? slug = null,Object? displayName = null,}) {
  return _then(_AvailableAuthProvider(
slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$UserSession {

 String get id; DateTime get createdAt; String? get deviceLabel; DateTime? get expiresAt; String get ipAddress; bool get isCurrent; String get userAgent;
/// Create a copy of UserSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserSessionCopyWith<UserSession> get copyWith => _$UserSessionCopyWithImpl<UserSession>(this as UserSession, _$identity);

  /// Serializes this UserSession to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserSession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserSession&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.deviceLabel, _this.deviceLabel) || other.deviceLabel == _this.deviceLabel)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt)&&(identical(other.ipAddress, _this.ipAddress) || other.ipAddress == _this.ipAddress)&&(identical(other.isCurrent, _this.isCurrent) || other.isCurrent == _this.isCurrent)&&(identical(other.userAgent, _this.userAgent) || other.userAgent == _this.userAgent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserSession;
  return Object.hash(runtimeType,_this.id,_this.createdAt,_this.deviceLabel,_this.expiresAt,_this.ipAddress,_this.isCurrent,_this.userAgent);
}

@override
String toString() {
  final _this = this as UserSession;
  return 'UserSession(id: ${_this.id}, createdAt: ${_this.createdAt}, deviceLabel: ${_this.deviceLabel}, expiresAt: ${_this.expiresAt}, ipAddress: ${_this.ipAddress}, isCurrent: ${_this.isCurrent}, userAgent: ${_this.userAgent})';
}


}

/// @nodoc
abstract mixin class $UserSessionCopyWith<$Res>  {
  factory $UserSessionCopyWith(UserSession value, $Res Function(UserSession) _then) = _$UserSessionCopyWithImpl;
@useResult
$Res call({
 String id, DateTime createdAt, String? deviceLabel, DateTime? expiresAt, String ipAddress, bool isCurrent, String userAgent
});




}
/// @nodoc
class _$UserSessionCopyWithImpl<$Res>
    implements $UserSessionCopyWith<$Res> {
  _$UserSessionCopyWithImpl(this._self, this._then);

  final UserSession _self;
  final $Res Function(UserSession) _then;

/// Create a copy of UserSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? createdAt = null,Object? deviceLabel = freezed,Object? expiresAt = freezed,Object? ipAddress = null,Object? isCurrent = null,Object? userAgent = null,}) {
  return _then(UserSession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,deviceLabel: freezed == deviceLabel ? _self.deviceLabel : deviceLabel // ignore: cast_nullable_to_non_nullable
as String?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,ipAddress: null == ipAddress ? _self.ipAddress : ipAddress // ignore: cast_nullable_to_non_nullable
as String,isCurrent: null == isCurrent ? _self.isCurrent : isCurrent // ignore: cast_nullable_to_non_nullable
as bool,userAgent: null == userAgent ? _self.userAgent : userAgent // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UserSession].
extension UserSessionPatterns on UserSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserSession value)  $default,){
final _that = this;
switch (_that) {
case _UserSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserSession value)?  $default,){
final _that = this;
switch (_that) {
case _UserSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  DateTime createdAt,  String? deviceLabel,  DateTime? expiresAt,  String ipAddress,  bool isCurrent,  String userAgent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserSession() when $default != null:
return $default(_that.id,_that.createdAt,_that.deviceLabel,_that.expiresAt,_that.ipAddress,_that.isCurrent,_that.userAgent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  DateTime createdAt,  String? deviceLabel,  DateTime? expiresAt,  String ipAddress,  bool isCurrent,  String userAgent)  $default,) {final _that = this;
switch (_that) {
case _UserSession():
return $default(_that.id,_that.createdAt,_that.deviceLabel,_that.expiresAt,_that.ipAddress,_that.isCurrent,_that.userAgent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  DateTime createdAt,  String? deviceLabel,  DateTime? expiresAt,  String ipAddress,  bool isCurrent,  String userAgent)?  $default,) {final _that = this;
switch (_that) {
case _UserSession() when $default != null:
return $default(_that.id,_that.createdAt,_that.deviceLabel,_that.expiresAt,_that.ipAddress,_that.isCurrent,_that.userAgent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserSession implements UserSession {
  const _UserSession({required this.id, required this.createdAt, this.deviceLabel, this.expiresAt, this.ipAddress = '', this.isCurrent = false, this.userAgent = ''});
  factory _UserSession.fromJson(Map<String, dynamic> json) => _$UserSessionFromJson(json);

@override final  String id;
@override final  DateTime createdAt;
@override final  String? deviceLabel;
@override final  DateTime? expiresAt;
@override@JsonKey() final  String ipAddress;
@override@JsonKey() final  bool isCurrent;
@override@JsonKey() final  String userAgent;

/// Create a copy of UserSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserSessionCopyWith<_UserSession> get copyWith => __$UserSessionCopyWithImpl<_UserSession>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserSessionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserSession&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.deviceLabel, deviceLabel) || other.deviceLabel == deviceLabel)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.ipAddress, ipAddress) || other.ipAddress == ipAddress)&&(identical(other.isCurrent, isCurrent) || other.isCurrent == isCurrent)&&(identical(other.userAgent, userAgent) || other.userAgent == userAgent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,createdAt,deviceLabel,expiresAt,ipAddress,isCurrent,userAgent);
}

@override
String toString() {
    return 'UserSession(id: $id, createdAt: $createdAt, deviceLabel: $deviceLabel, expiresAt: $expiresAt, ipAddress: $ipAddress, isCurrent: $isCurrent, userAgent: $userAgent)';
}


}

/// @nodoc
abstract mixin class _$UserSessionCopyWith<$Res> implements $UserSessionCopyWith<$Res> {
  factory _$UserSessionCopyWith(_UserSession value, $Res Function(_UserSession) _then) = __$UserSessionCopyWithImpl;
@override @useResult
$Res call({
 String id, DateTime createdAt, String? deviceLabel, DateTime? expiresAt, String ipAddress, bool isCurrent, String userAgent
});




}
/// @nodoc
class __$UserSessionCopyWithImpl<$Res>
    implements _$UserSessionCopyWith<$Res> {
  __$UserSessionCopyWithImpl(this._self, this._then);

  final _UserSession _self;
  final $Res Function(_UserSession) _then;

/// Create a copy of UserSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? createdAt = null,Object? deviceLabel = freezed,Object? expiresAt = freezed,Object? ipAddress = null,Object? isCurrent = null,Object? userAgent = null,}) {
  return _then(_UserSession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,deviceLabel: freezed == deviceLabel ? _self.deviceLabel : deviceLabel // ignore: cast_nullable_to_non_nullable
as String?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,ipAddress: null == ipAddress ? _self.ipAddress : ipAddress // ignore: cast_nullable_to_non_nullable
as String,isCurrent: null == isCurrent ? _self.isCurrent : isCurrent // ignore: cast_nullable_to_non_nullable
as bool,userAgent: null == userAgent ? _self.userAgent : userAgent // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SecurityEvent {

 String get id; DateTime get createdAt; String get eventType; String get ipAddress; Map<String, dynamic> get metadata;
/// Create a copy of SecurityEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SecurityEventCopyWith<SecurityEvent> get copyWith => _$SecurityEventCopyWithImpl<SecurityEvent>(this as SecurityEvent, _$identity);

  /// Serializes this SecurityEvent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SecurityEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SecurityEvent&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.eventType, _this.eventType) || other.eventType == _this.eventType)&&(identical(other.ipAddress, _this.ipAddress) || other.ipAddress == _this.ipAddress)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SecurityEvent;
  return Object.hash(runtimeType,_this.id,_this.createdAt,_this.eventType,_this.ipAddress,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as SecurityEvent;
  return 'SecurityEvent(id: ${_this.id}, createdAt: ${_this.createdAt}, eventType: ${_this.eventType}, ipAddress: ${_this.ipAddress}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $SecurityEventCopyWith<$Res>  {
  factory $SecurityEventCopyWith(SecurityEvent value, $Res Function(SecurityEvent) _then) = _$SecurityEventCopyWithImpl;
@useResult
$Res call({
 String id, DateTime createdAt, String eventType, String ipAddress, Map<String, dynamic> metadata
});




}
/// @nodoc
class _$SecurityEventCopyWithImpl<$Res>
    implements $SecurityEventCopyWith<$Res> {
  _$SecurityEventCopyWithImpl(this._self, this._then);

  final SecurityEvent _self;
  final $Res Function(SecurityEvent) _then;

/// Create a copy of SecurityEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? createdAt = null,Object? eventType = null,Object? ipAddress = null,Object? metadata = null,}) {
  return _then(SecurityEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,eventType: null == eventType ? _self.eventType : eventType // ignore: cast_nullable_to_non_nullable
as String,ipAddress: null == ipAddress ? _self.ipAddress : ipAddress // ignore: cast_nullable_to_non_nullable
as String,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [SecurityEvent].
extension SecurityEventPatterns on SecurityEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SecurityEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SecurityEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SecurityEvent value)  $default,){
final _that = this;
switch (_that) {
case _SecurityEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SecurityEvent value)?  $default,){
final _that = this;
switch (_that) {
case _SecurityEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  DateTime createdAt,  String eventType,  String ipAddress,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SecurityEvent() when $default != null:
return $default(_that.id,_that.createdAt,_that.eventType,_that.ipAddress,_that.metadata);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  DateTime createdAt,  String eventType,  String ipAddress,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _SecurityEvent():
return $default(_that.id,_that.createdAt,_that.eventType,_that.ipAddress,_that.metadata);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  DateTime createdAt,  String eventType,  String ipAddress,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _SecurityEvent() when $default != null:
return $default(_that.id,_that.createdAt,_that.eventType,_that.ipAddress,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SecurityEvent implements SecurityEvent {
  const _SecurityEvent({required this.id, required this.createdAt, required this.eventType, this.ipAddress = '',  Map<String, dynamic> metadata = const {}}): _metadata = metadata;
  factory _SecurityEvent.fromJson(Map<String, dynamic> json) => _$SecurityEventFromJson(json);

@override final  String id;
@override final  DateTime createdAt;
@override final  String eventType;
@override@JsonKey() final  String ipAddress;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of SecurityEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SecurityEventCopyWith<_SecurityEvent> get copyWith => __$SecurityEventCopyWithImpl<_SecurityEvent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SecurityEventToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SecurityEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.eventType, eventType) || other.eventType == eventType)&&(identical(other.ipAddress, ipAddress) || other.ipAddress == ipAddress)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,createdAt,eventType,ipAddress,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'SecurityEvent(id: $id, createdAt: $createdAt, eventType: $eventType, ipAddress: $ipAddress, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$SecurityEventCopyWith<$Res> implements $SecurityEventCopyWith<$Res> {
  factory _$SecurityEventCopyWith(_SecurityEvent value, $Res Function(_SecurityEvent) _then) = __$SecurityEventCopyWithImpl;
@override @useResult
$Res call({
 String id, DateTime createdAt, String eventType, String ipAddress, Map<String, dynamic> metadata
});




}
/// @nodoc
class __$SecurityEventCopyWithImpl<$Res>
    implements _$SecurityEventCopyWith<$Res> {
  __$SecurityEventCopyWithImpl(this._self, this._then);

  final _SecurityEvent _self;
  final $Res Function(_SecurityEvent) _then;

/// Create a copy of SecurityEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? createdAt = null,Object? eventType = null,Object? ipAddress = null,Object? metadata = null,}) {
  return _then(_SecurityEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,eventType: null == eventType ? _self.eventType : eventType // ignore: cast_nullable_to_non_nullable
as String,ipAddress: null == ipAddress ? _self.ipAddress : ipAddress // ignore: cast_nullable_to_non_nullable
as String,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

// dart format on
