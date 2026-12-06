// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LoginRequest {

@JsonKey(name: 'username') String get email; String get password; bool get stayLoggedIn;@JsonKey(includeIfNull: false) String? get deviceLabel;
/// Create a copy of LoginRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginRequestCopyWith<LoginRequest> get copyWith => _$LoginRequestCopyWithImpl<LoginRequest>(this as LoginRequest, _$identity);

  /// Serializes this LoginRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LoginRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginRequest&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.password, _this.password) || other.password == _this.password)&&(identical(other.stayLoggedIn, _this.stayLoggedIn) || other.stayLoggedIn == _this.stayLoggedIn)&&(identical(other.deviceLabel, _this.deviceLabel) || other.deviceLabel == _this.deviceLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LoginRequest;
  return Object.hash(runtimeType,_this.email,_this.password,_this.stayLoggedIn,_this.deviceLabel);
}

@override
String toString() {
  final _this = this as LoginRequest;
  return 'LoginRequest(email: ${_this.email}, password: ${_this.password}, stayLoggedIn: ${_this.stayLoggedIn}, deviceLabel: ${_this.deviceLabel})';
}


}

/// @nodoc
abstract mixin class $LoginRequestCopyWith<$Res>  {
  factory $LoginRequestCopyWith(LoginRequest value, $Res Function(LoginRequest) _then) = _$LoginRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'username') String email, String password, bool stayLoggedIn,@JsonKey(includeIfNull: false) String? deviceLabel
});




}
/// @nodoc
class _$LoginRequestCopyWithImpl<$Res>
    implements $LoginRequestCopyWith<$Res> {
  _$LoginRequestCopyWithImpl(this._self, this._then);

  final LoginRequest _self;
  final $Res Function(LoginRequest) _then;

/// Create a copy of LoginRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? email = null,Object? password = null,Object? stayLoggedIn = null,Object? deviceLabel = freezed,}) {
  return _then(LoginRequest(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,stayLoggedIn: null == stayLoggedIn ? _self.stayLoggedIn : stayLoggedIn // ignore: cast_nullable_to_non_nullable
as bool,deviceLabel: freezed == deviceLabel ? _self.deviceLabel : deviceLabel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LoginRequest].
extension LoginRequestPatterns on LoginRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoginRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoginRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoginRequest value)  $default,){
final _that = this;
switch (_that) {
case _LoginRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoginRequest value)?  $default,){
final _that = this;
switch (_that) {
case _LoginRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'username')  String email,  String password,  bool stayLoggedIn, @JsonKey(includeIfNull: false)  String? deviceLabel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoginRequest() when $default != null:
return $default(_that.email,_that.password,_that.stayLoggedIn,_that.deviceLabel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'username')  String email,  String password,  bool stayLoggedIn, @JsonKey(includeIfNull: false)  String? deviceLabel)  $default,) {final _that = this;
switch (_that) {
case _LoginRequest():
return $default(_that.email,_that.password,_that.stayLoggedIn,_that.deviceLabel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'username')  String email,  String password,  bool stayLoggedIn, @JsonKey(includeIfNull: false)  String? deviceLabel)?  $default,) {final _that = this;
switch (_that) {
case _LoginRequest() when $default != null:
return $default(_that.email,_that.password,_that.stayLoggedIn,_that.deviceLabel);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LoginRequest implements LoginRequest {
  const _LoginRequest({@JsonKey(name: 'username') required this.email, required this.password, required this.stayLoggedIn, @JsonKey(includeIfNull: false) this.deviceLabel});
  factory _LoginRequest.fromJson(Map<String, dynamic> json) => _$LoginRequestFromJson(json);

@override@JsonKey(name: 'username') final  String email;
@override final  String password;
@override final  bool stayLoggedIn;
@override@JsonKey(includeIfNull: false) final  String? deviceLabel;

/// Create a copy of LoginRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoginRequestCopyWith<_LoginRequest> get copyWith => __$LoginRequestCopyWithImpl<_LoginRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LoginRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoginRequest&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password)&&(identical(other.stayLoggedIn, stayLoggedIn) || other.stayLoggedIn == stayLoggedIn)&&(identical(other.deviceLabel, deviceLabel) || other.deviceLabel == deviceLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,email,password,stayLoggedIn,deviceLabel);
}

@override
String toString() {
    return 'LoginRequest(email: $email, password: $password, stayLoggedIn: $stayLoggedIn, deviceLabel: $deviceLabel)';
}


}

/// @nodoc
abstract mixin class _$LoginRequestCopyWith<$Res> implements $LoginRequestCopyWith<$Res> {
  factory _$LoginRequestCopyWith(_LoginRequest value, $Res Function(_LoginRequest) _then) = __$LoginRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'username') String email, String password, bool stayLoggedIn,@JsonKey(includeIfNull: false) String? deviceLabel
});




}
/// @nodoc
class __$LoginRequestCopyWithImpl<$Res>
    implements _$LoginRequestCopyWith<$Res> {
  __$LoginRequestCopyWithImpl(this._self, this._then);

  final _LoginRequest _self;
  final $Res Function(_LoginRequest) _then;

/// Create a copy of LoginRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? email = null,Object? password = null,Object? stayLoggedIn = null,Object? deviceLabel = freezed,}) {
  return _then(_LoginRequest(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,stayLoggedIn: null == stayLoggedIn ? _self.stayLoggedIn : stayLoggedIn // ignore: cast_nullable_to_non_nullable
as bool,deviceLabel: freezed == deviceLabel ? _self.deviceLabel : deviceLabel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$RegisterRequest {

 String? get token; String get name; String get email; String get password;
/// Create a copy of RegisterRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegisterRequestCopyWith<RegisterRequest> get copyWith => _$RegisterRequestCopyWithImpl<RegisterRequest>(this as RegisterRequest, _$identity);

  /// Serializes this RegisterRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RegisterRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisterRequest&&(identical(other.token, _this.token) || other.token == _this.token)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.password, _this.password) || other.password == _this.password));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RegisterRequest;
  return Object.hash(runtimeType,_this.token,_this.name,_this.email,_this.password);
}

@override
String toString() {
  final _this = this as RegisterRequest;
  return 'RegisterRequest(token: ${_this.token}, name: ${_this.name}, email: ${_this.email}, password: ${_this.password})';
}


}

/// @nodoc
abstract mixin class $RegisterRequestCopyWith<$Res>  {
  factory $RegisterRequestCopyWith(RegisterRequest value, $Res Function(RegisterRequest) _then) = _$RegisterRequestCopyWithImpl;
@useResult
$Res call({
 String? token, String name, String email, String password
});




}
/// @nodoc
class _$RegisterRequestCopyWithImpl<$Res>
    implements $RegisterRequestCopyWith<$Res> {
  _$RegisterRequestCopyWithImpl(this._self, this._then);

  final RegisterRequest _self;
  final $Res Function(RegisterRequest) _then;

/// Create a copy of RegisterRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? token = freezed,Object? name = null,Object? email = null,Object? password = null,}) {
  return _then(RegisterRequest(
token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RegisterRequest].
extension RegisterRequestPatterns on RegisterRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RegisterRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RegisterRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RegisterRequest value)  $default,){
final _that = this;
switch (_that) {
case _RegisterRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RegisterRequest value)?  $default,){
final _that = this;
switch (_that) {
case _RegisterRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? token,  String name,  String email,  String password)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RegisterRequest() when $default != null:
return $default(_that.token,_that.name,_that.email,_that.password);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? token,  String name,  String email,  String password)  $default,) {final _that = this;
switch (_that) {
case _RegisterRequest():
return $default(_that.token,_that.name,_that.email,_that.password);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? token,  String name,  String email,  String password)?  $default,) {final _that = this;
switch (_that) {
case _RegisterRequest() when $default != null:
return $default(_that.token,_that.name,_that.email,_that.password);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RegisterRequest implements RegisterRequest {
  const _RegisterRequest({this.token, required this.name, required this.email, required this.password});
  factory _RegisterRequest.fromJson(Map<String, dynamic> json) => _$RegisterRequestFromJson(json);

@override final  String? token;
@override final  String name;
@override final  String email;
@override final  String password;

/// Create a copy of RegisterRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RegisterRequestCopyWith<_RegisterRequest> get copyWith => __$RegisterRequestCopyWithImpl<_RegisterRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RegisterRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegisterRequest&&(identical(other.token, token) || other.token == token)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,token,name,email,password);
}

@override
String toString() {
    return 'RegisterRequest(token: $token, name: $name, email: $email, password: $password)';
}


}

/// @nodoc
abstract mixin class _$RegisterRequestCopyWith<$Res> implements $RegisterRequestCopyWith<$Res> {
  factory _$RegisterRequestCopyWith(_RegisterRequest value, $Res Function(_RegisterRequest) _then) = __$RegisterRequestCopyWithImpl;
@override @useResult
$Res call({
 String? token, String name, String email, String password
});




}
/// @nodoc
class __$RegisterRequestCopyWithImpl<$Res>
    implements _$RegisterRequestCopyWith<$Res> {
  __$RegisterRequestCopyWithImpl(this._self, this._then);

  final _RegisterRequest _self;
  final $Res Function(_RegisterRequest) _then;

/// Create a copy of RegisterRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? token = freezed,Object? name = null,Object? email = null,Object? password = null,}) {
  return _then(_RegisterRequest(
token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$TokenResponse {

 String get token; DateTime get expiresAt; String? get attachmentToken; bool get twoFactorRequired;
/// Create a copy of TokenResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TokenResponseCopyWith<TokenResponse> get copyWith => _$TokenResponseCopyWithImpl<TokenResponse>(this as TokenResponse, _$identity);

  /// Serializes this TokenResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TokenResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TokenResponse&&(identical(other.token, _this.token) || other.token == _this.token)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt)&&(identical(other.attachmentToken, _this.attachmentToken) || other.attachmentToken == _this.attachmentToken)&&(identical(other.twoFactorRequired, _this.twoFactorRequired) || other.twoFactorRequired == _this.twoFactorRequired));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TokenResponse;
  return Object.hash(runtimeType,_this.token,_this.expiresAt,_this.attachmentToken,_this.twoFactorRequired);
}

@override
String toString() {
  final _this = this as TokenResponse;
  return 'TokenResponse(token: ${_this.token}, expiresAt: ${_this.expiresAt}, attachmentToken: ${_this.attachmentToken}, twoFactorRequired: ${_this.twoFactorRequired})';
}


}

/// @nodoc
abstract mixin class $TokenResponseCopyWith<$Res>  {
  factory $TokenResponseCopyWith(TokenResponse value, $Res Function(TokenResponse) _then) = _$TokenResponseCopyWithImpl;
@useResult
$Res call({
 String token, DateTime expiresAt, String? attachmentToken, bool twoFactorRequired
});




}
/// @nodoc
class _$TokenResponseCopyWithImpl<$Res>
    implements $TokenResponseCopyWith<$Res> {
  _$TokenResponseCopyWithImpl(this._self, this._then);

  final TokenResponse _self;
  final $Res Function(TokenResponse) _then;

/// Create a copy of TokenResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? token = null,Object? expiresAt = null,Object? attachmentToken = freezed,Object? twoFactorRequired = null,}) {
  return _then(TokenResponse(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,attachmentToken: freezed == attachmentToken ? _self.attachmentToken : attachmentToken // ignore: cast_nullable_to_non_nullable
as String?,twoFactorRequired: null == twoFactorRequired ? _self.twoFactorRequired : twoFactorRequired // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [TokenResponse].
extension TokenResponsePatterns on TokenResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TokenResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TokenResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TokenResponse value)  $default,){
final _that = this;
switch (_that) {
case _TokenResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TokenResponse value)?  $default,){
final _that = this;
switch (_that) {
case _TokenResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String token,  DateTime expiresAt,  String? attachmentToken,  bool twoFactorRequired)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TokenResponse() when $default != null:
return $default(_that.token,_that.expiresAt,_that.attachmentToken,_that.twoFactorRequired);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String token,  DateTime expiresAt,  String? attachmentToken,  bool twoFactorRequired)  $default,) {final _that = this;
switch (_that) {
case _TokenResponse():
return $default(_that.token,_that.expiresAt,_that.attachmentToken,_that.twoFactorRequired);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String token,  DateTime expiresAt,  String? attachmentToken,  bool twoFactorRequired)?  $default,) {final _that = this;
switch (_that) {
case _TokenResponse() when $default != null:
return $default(_that.token,_that.expiresAt,_that.attachmentToken,_that.twoFactorRequired);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TokenResponse implements TokenResponse {
  const _TokenResponse({required this.token, required this.expiresAt, this.attachmentToken, this.twoFactorRequired = false});
  factory _TokenResponse.fromJson(Map<String, dynamic> json) => _$TokenResponseFromJson(json);

@override final  String token;
@override final  DateTime expiresAt;
@override final  String? attachmentToken;
@override@JsonKey() final  bool twoFactorRequired;

/// Create a copy of TokenResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TokenResponseCopyWith<_TokenResponse> get copyWith => __$TokenResponseCopyWithImpl<_TokenResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TokenResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TokenResponse&&(identical(other.token, token) || other.token == token)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.attachmentToken, attachmentToken) || other.attachmentToken == attachmentToken)&&(identical(other.twoFactorRequired, twoFactorRequired) || other.twoFactorRequired == twoFactorRequired));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,token,expiresAt,attachmentToken,twoFactorRequired);
}

@override
String toString() {
    return 'TokenResponse(token: $token, expiresAt: $expiresAt, attachmentToken: $attachmentToken, twoFactorRequired: $twoFactorRequired)';
}


}

/// @nodoc
abstract mixin class _$TokenResponseCopyWith<$Res> implements $TokenResponseCopyWith<$Res> {
  factory _$TokenResponseCopyWith(_TokenResponse value, $Res Function(_TokenResponse) _then) = __$TokenResponseCopyWithImpl;
@override @useResult
$Res call({
 String token, DateTime expiresAt, String? attachmentToken, bool twoFactorRequired
});




}
/// @nodoc
class __$TokenResponseCopyWithImpl<$Res>
    implements _$TokenResponseCopyWith<$Res> {
  __$TokenResponseCopyWithImpl(this._self, this._then);

  final _TokenResponse _self;
  final $Res Function(_TokenResponse) _then;

/// Create a copy of TokenResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? token = null,Object? expiresAt = null,Object? attachmentToken = freezed,Object? twoFactorRequired = null,}) {
  return _then(_TokenResponse(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,attachmentToken: freezed == attachmentToken ? _self.attachmentToken : attachmentToken // ignore: cast_nullable_to_non_nullable
as String?,twoFactorRequired: null == twoFactorRequired ? _self.twoFactorRequired : twoFactorRequired // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$AuthUser {

 String get id; String get name; String get email; bool get isSuperuser; bool get isBlocked; String get defaultGroupId; List<String> get groupIds; bool get isOwner; String? get oidcIssuer; String? get oidcSubject; List<String> get permissions; String get groupRole; bool get isCollectionOwner;
/// Create a copy of AuthUser
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthUserCopyWith<AuthUser> get copyWith => _$AuthUserCopyWithImpl<AuthUser>(this as AuthUser, _$identity);

  /// Serializes this AuthUser to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AuthUser;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthUser&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.isSuperuser, _this.isSuperuser) || other.isSuperuser == _this.isSuperuser)&&(identical(other.isBlocked, _this.isBlocked) || other.isBlocked == _this.isBlocked)&&(identical(other.defaultGroupId, _this.defaultGroupId) || other.defaultGroupId == _this.defaultGroupId)&&const DeepCollectionEquality().equals(other.groupIds, _this.groupIds)&&(identical(other.isOwner, _this.isOwner) || other.isOwner == _this.isOwner)&&(identical(other.oidcIssuer, _this.oidcIssuer) || other.oidcIssuer == _this.oidcIssuer)&&(identical(other.oidcSubject, _this.oidcSubject) || other.oidcSubject == _this.oidcSubject)&&const DeepCollectionEquality().equals(other.permissions, _this.permissions)&&(identical(other.groupRole, _this.groupRole) || other.groupRole == _this.groupRole)&&(identical(other.isCollectionOwner, _this.isCollectionOwner) || other.isCollectionOwner == _this.isCollectionOwner));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AuthUser;
  return Object.hash(runtimeType,_this.id,_this.name,_this.email,_this.isSuperuser,_this.isBlocked,_this.defaultGroupId,const DeepCollectionEquality().hash(_this.groupIds),_this.isOwner,_this.oidcIssuer,_this.oidcSubject,const DeepCollectionEquality().hash(_this.permissions),_this.groupRole,_this.isCollectionOwner);
}

@override
String toString() {
  final _this = this as AuthUser;
  return 'AuthUser(id: ${_this.id}, name: ${_this.name}, email: ${_this.email}, isSuperuser: ${_this.isSuperuser}, isBlocked: ${_this.isBlocked}, defaultGroupId: ${_this.defaultGroupId}, groupIds: ${_this.groupIds}, isOwner: ${_this.isOwner}, oidcIssuer: ${_this.oidcIssuer}, oidcSubject: ${_this.oidcSubject}, permissions: ${_this.permissions}, groupRole: ${_this.groupRole}, isCollectionOwner: ${_this.isCollectionOwner})';
}


}

/// @nodoc
abstract mixin class $AuthUserCopyWith<$Res>  {
  factory $AuthUserCopyWith(AuthUser value, $Res Function(AuthUser) _then) = _$AuthUserCopyWithImpl;
@useResult
$Res call({
 String id, String name, String email, bool isSuperuser, bool isBlocked, String defaultGroupId, List<String> groupIds, bool isOwner, String? oidcIssuer, String? oidcSubject, List<String> permissions, String groupRole, bool isCollectionOwner
});




}
/// @nodoc
class _$AuthUserCopyWithImpl<$Res>
    implements $AuthUserCopyWith<$Res> {
  _$AuthUserCopyWithImpl(this._self, this._then);

  final AuthUser _self;
  final $Res Function(AuthUser) _then;

/// Create a copy of AuthUser
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? email = null,Object? isSuperuser = null,Object? isBlocked = null,Object? defaultGroupId = null,Object? groupIds = null,Object? isOwner = null,Object? oidcIssuer = freezed,Object? oidcSubject = freezed,Object? permissions = null,Object? groupRole = null,Object? isCollectionOwner = null,}) {
  return _then(AuthUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,isSuperuser: null == isSuperuser ? _self.isSuperuser : isSuperuser // ignore: cast_nullable_to_non_nullable
as bool,isBlocked: null == isBlocked ? _self.isBlocked : isBlocked // ignore: cast_nullable_to_non_nullable
as bool,defaultGroupId: null == defaultGroupId ? _self.defaultGroupId : defaultGroupId // ignore: cast_nullable_to_non_nullable
as String,groupIds: null == groupIds ? _self.groupIds : groupIds // ignore: cast_nullable_to_non_nullable
as List<String>,isOwner: null == isOwner ? _self.isOwner : isOwner // ignore: cast_nullable_to_non_nullable
as bool,oidcIssuer: freezed == oidcIssuer ? _self.oidcIssuer : oidcIssuer // ignore: cast_nullable_to_non_nullable
as String?,oidcSubject: freezed == oidcSubject ? _self.oidcSubject : oidcSubject // ignore: cast_nullable_to_non_nullable
as String?,permissions: null == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as List<String>,groupRole: null == groupRole ? _self.groupRole : groupRole // ignore: cast_nullable_to_non_nullable
as String,isCollectionOwner: null == isCollectionOwner ? _self.isCollectionOwner : isCollectionOwner // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthUser].
extension AuthUserPatterns on AuthUser {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthUser value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthUser() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthUser value)  $default,){
final _that = this;
switch (_that) {
case _AuthUser():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthUser value)?  $default,){
final _that = this;
switch (_that) {
case _AuthUser() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String email,  bool isSuperuser,  bool isBlocked,  String defaultGroupId,  List<String> groupIds,  bool isOwner,  String? oidcIssuer,  String? oidcSubject,  List<String> permissions,  String groupRole,  bool isCollectionOwner)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthUser() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.isSuperuser,_that.isBlocked,_that.defaultGroupId,_that.groupIds,_that.isOwner,_that.oidcIssuer,_that.oidcSubject,_that.permissions,_that.groupRole,_that.isCollectionOwner);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String email,  bool isSuperuser,  bool isBlocked,  String defaultGroupId,  List<String> groupIds,  bool isOwner,  String? oidcIssuer,  String? oidcSubject,  List<String> permissions,  String groupRole,  bool isCollectionOwner)  $default,) {final _that = this;
switch (_that) {
case _AuthUser():
return $default(_that.id,_that.name,_that.email,_that.isSuperuser,_that.isBlocked,_that.defaultGroupId,_that.groupIds,_that.isOwner,_that.oidcIssuer,_that.oidcSubject,_that.permissions,_that.groupRole,_that.isCollectionOwner);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String email,  bool isSuperuser,  bool isBlocked,  String defaultGroupId,  List<String> groupIds,  bool isOwner,  String? oidcIssuer,  String? oidcSubject,  List<String> permissions,  String groupRole,  bool isCollectionOwner)?  $default,) {final _that = this;
switch (_that) {
case _AuthUser() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.isSuperuser,_that.isBlocked,_that.defaultGroupId,_that.groupIds,_that.isOwner,_that.oidcIssuer,_that.oidcSubject,_that.permissions,_that.groupRole,_that.isCollectionOwner);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthUser implements AuthUser {
  const _AuthUser({required this.id, required this.name, required this.email, required this.isSuperuser, required this.isBlocked, required this.defaultGroupId,  List<String> groupIds = const <String>[], required this.isOwner, this.oidcIssuer, this.oidcSubject,  List<String> permissions = const <String>[], this.groupRole = '', this.isCollectionOwner = false}): _groupIds = groupIds,_permissions = permissions;
  factory _AuthUser.fromJson(Map<String, dynamic> json) => _$AuthUserFromJson(json);

@override final  String id;
@override final  String name;
@override final  String email;
@override final  bool isSuperuser;
@override final  bool isBlocked;
@override final  String defaultGroupId;
 final  List<String> _groupIds;
@override@JsonKey() List<String> get groupIds {
  if (_groupIds is EqualUnmodifiableListView) return _groupIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_groupIds);
}

@override final  bool isOwner;
@override final  String? oidcIssuer;
@override final  String? oidcSubject;
 final  List<String> _permissions;
@override@JsonKey() List<String> get permissions {
  if (_permissions is EqualUnmodifiableListView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_permissions);
}

@override@JsonKey() final  String groupRole;
@override@JsonKey() final  bool isCollectionOwner;

/// Create a copy of AuthUser
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthUserCopyWith<_AuthUser> get copyWith => __$AuthUserCopyWithImpl<_AuthUser>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthUserToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthUser&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.isSuperuser, isSuperuser) || other.isSuperuser == isSuperuser)&&(identical(other.isBlocked, isBlocked) || other.isBlocked == isBlocked)&&(identical(other.defaultGroupId, defaultGroupId) || other.defaultGroupId == defaultGroupId)&&const DeepCollectionEquality().equals(other.groupIds, _groupIds)&&(identical(other.isOwner, isOwner) || other.isOwner == isOwner)&&(identical(other.oidcIssuer, oidcIssuer) || other.oidcIssuer == oidcIssuer)&&(identical(other.oidcSubject, oidcSubject) || other.oidcSubject == oidcSubject)&&const DeepCollectionEquality().equals(other.permissions, _permissions)&&(identical(other.groupRole, groupRole) || other.groupRole == groupRole)&&(identical(other.isCollectionOwner, isCollectionOwner) || other.isCollectionOwner == isCollectionOwner));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,email,isSuperuser,isBlocked,defaultGroupId,const DeepCollectionEquality().hash(_groupIds),isOwner,oidcIssuer,oidcSubject,const DeepCollectionEquality().hash(_permissions),groupRole,isCollectionOwner);
}

@override
String toString() {
    return 'AuthUser(id: $id, name: $name, email: $email, isSuperuser: $isSuperuser, isBlocked: $isBlocked, defaultGroupId: $defaultGroupId, groupIds: $groupIds, isOwner: $isOwner, oidcIssuer: $oidcIssuer, oidcSubject: $oidcSubject, permissions: $permissions, groupRole: $groupRole, isCollectionOwner: $isCollectionOwner)';
}


}

/// @nodoc
abstract mixin class _$AuthUserCopyWith<$Res> implements $AuthUserCopyWith<$Res> {
  factory _$AuthUserCopyWith(_AuthUser value, $Res Function(_AuthUser) _then) = __$AuthUserCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String email, bool isSuperuser, bool isBlocked, String defaultGroupId, List<String> groupIds, bool isOwner, String? oidcIssuer, String? oidcSubject, List<String> permissions, String groupRole, bool isCollectionOwner
});




}
/// @nodoc
class __$AuthUserCopyWithImpl<$Res>
    implements _$AuthUserCopyWith<$Res> {
  __$AuthUserCopyWithImpl(this._self, this._then);

  final _AuthUser _self;
  final $Res Function(_AuthUser) _then;

/// Create a copy of AuthUser
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? email = null,Object? isSuperuser = null,Object? isBlocked = null,Object? defaultGroupId = null,Object? groupIds = null,Object? isOwner = null,Object? oidcIssuer = freezed,Object? oidcSubject = freezed,Object? permissions = null,Object? groupRole = null,Object? isCollectionOwner = null,}) {
  return _then(_AuthUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,isSuperuser: null == isSuperuser ? _self.isSuperuser : isSuperuser // ignore: cast_nullable_to_non_nullable
as bool,isBlocked: null == isBlocked ? _self.isBlocked : isBlocked // ignore: cast_nullable_to_non_nullable
as bool,defaultGroupId: null == defaultGroupId ? _self.defaultGroupId : defaultGroupId // ignore: cast_nullable_to_non_nullable
as String,groupIds: null == groupIds ? _self._groupIds : groupIds // ignore: cast_nullable_to_non_nullable
as List<String>,isOwner: null == isOwner ? _self.isOwner : isOwner // ignore: cast_nullable_to_non_nullable
as bool,oidcIssuer: freezed == oidcIssuer ? _self.oidcIssuer : oidcIssuer // ignore: cast_nullable_to_non_nullable
as String?,oidcSubject: freezed == oidcSubject ? _self.oidcSubject : oidcSubject // ignore: cast_nullable_to_non_nullable
as String?,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as List<String>,groupRole: null == groupRole ? _self.groupRole : groupRole // ignore: cast_nullable_to_non_nullable
as String,isCollectionOwner: null == isCollectionOwner ? _self.isCollectionOwner : isCollectionOwner // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$WrappedAuthUser {

 AuthUser get item;
/// Create a copy of WrappedAuthUser
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WrappedAuthUserCopyWith<WrappedAuthUser> get copyWith => _$WrappedAuthUserCopyWithImpl<WrappedAuthUser>(this as WrappedAuthUser, _$identity);

  /// Serializes this WrappedAuthUser to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WrappedAuthUser;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WrappedAuthUser&&(identical(other.item, _this.item) || other.item == _this.item));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WrappedAuthUser;
  return Object.hash(runtimeType,_this.item);
}

@override
String toString() {
  final _this = this as WrappedAuthUser;
  return 'WrappedAuthUser(item: ${_this.item})';
}


}

/// @nodoc
abstract mixin class $WrappedAuthUserCopyWith<$Res>  {
  factory $WrappedAuthUserCopyWith(WrappedAuthUser value, $Res Function(WrappedAuthUser) _then) = _$WrappedAuthUserCopyWithImpl;
@useResult
$Res call({
 AuthUser item
});


$AuthUserCopyWith<$Res> get item;

}
/// @nodoc
class _$WrappedAuthUserCopyWithImpl<$Res>
    implements $WrappedAuthUserCopyWith<$Res> {
  _$WrappedAuthUserCopyWithImpl(this._self, this._then);

  final WrappedAuthUser _self;
  final $Res Function(WrappedAuthUser) _then;

/// Create a copy of WrappedAuthUser
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? item = null,}) {
  return _then(WrappedAuthUser(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as AuthUser,
  ));
}
/// Create a copy of WrappedAuthUser
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthUserCopyWith<$Res> get item {
  
  return $AuthUserCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}


/// Adds pattern-matching-related methods to [WrappedAuthUser].
extension WrappedAuthUserPatterns on WrappedAuthUser {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WrappedAuthUser value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WrappedAuthUser() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WrappedAuthUser value)  $default,){
final _that = this;
switch (_that) {
case _WrappedAuthUser():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WrappedAuthUser value)?  $default,){
final _that = this;
switch (_that) {
case _WrappedAuthUser() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AuthUser item)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WrappedAuthUser() when $default != null:
return $default(_that.item);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AuthUser item)  $default,) {final _that = this;
switch (_that) {
case _WrappedAuthUser():
return $default(_that.item);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AuthUser item)?  $default,) {final _that = this;
switch (_that) {
case _WrappedAuthUser() when $default != null:
return $default(_that.item);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WrappedAuthUser implements WrappedAuthUser {
  const _WrappedAuthUser({required this.item});
  factory _WrappedAuthUser.fromJson(Map<String, dynamic> json) => _$WrappedAuthUserFromJson(json);

@override final  AuthUser item;

/// Create a copy of WrappedAuthUser
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WrappedAuthUserCopyWith<_WrappedAuthUser> get copyWith => __$WrappedAuthUserCopyWithImpl<_WrappedAuthUser>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WrappedAuthUserToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WrappedAuthUser&&(identical(other.item, item) || other.item == item));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,item);
}

@override
String toString() {
    return 'WrappedAuthUser(item: $item)';
}


}

/// @nodoc
abstract mixin class _$WrappedAuthUserCopyWith<$Res> implements $WrappedAuthUserCopyWith<$Res> {
  factory _$WrappedAuthUserCopyWith(_WrappedAuthUser value, $Res Function(_WrappedAuthUser) _then) = __$WrappedAuthUserCopyWithImpl;
@override @useResult
$Res call({
 AuthUser item
});


@override $AuthUserCopyWith<$Res> get item;

}
/// @nodoc
class __$WrappedAuthUserCopyWithImpl<$Res>
    implements _$WrappedAuthUserCopyWith<$Res> {
  __$WrappedAuthUserCopyWithImpl(this._self, this._then);

  final _WrappedAuthUser _self;
  final $Res Function(_WrappedAuthUser) _then;

/// Create a copy of WrappedAuthUser
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? item = null,}) {
  return _then(_WrappedAuthUser(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as AuthUser,
  ));
}

/// Create a copy of WrappedAuthUser
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthUserCopyWith<$Res> get item {
  
  return $AuthUserCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}


/// @nodoc
mixin _$TwoFactorVerifyRequest {

 String get method; String get code;@JsonKey(includeIfNull: false) String? get deviceLabel;
/// Create a copy of TwoFactorVerifyRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TwoFactorVerifyRequestCopyWith<TwoFactorVerifyRequest> get copyWith => _$TwoFactorVerifyRequestCopyWithImpl<TwoFactorVerifyRequest>(this as TwoFactorVerifyRequest, _$identity);

  /// Serializes this TwoFactorVerifyRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TwoFactorVerifyRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TwoFactorVerifyRequest&&(identical(other.method, _this.method) || other.method == _this.method)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.deviceLabel, _this.deviceLabel) || other.deviceLabel == _this.deviceLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TwoFactorVerifyRequest;
  return Object.hash(runtimeType,_this.method,_this.code,_this.deviceLabel);
}

@override
String toString() {
  final _this = this as TwoFactorVerifyRequest;
  return 'TwoFactorVerifyRequest(method: ${_this.method}, code: ${_this.code}, deviceLabel: ${_this.deviceLabel})';
}


}

/// @nodoc
abstract mixin class $TwoFactorVerifyRequestCopyWith<$Res>  {
  factory $TwoFactorVerifyRequestCopyWith(TwoFactorVerifyRequest value, $Res Function(TwoFactorVerifyRequest) _then) = _$TwoFactorVerifyRequestCopyWithImpl;
@useResult
$Res call({
 String method, String code,@JsonKey(includeIfNull: false) String? deviceLabel
});




}
/// @nodoc
class _$TwoFactorVerifyRequestCopyWithImpl<$Res>
    implements $TwoFactorVerifyRequestCopyWith<$Res> {
  _$TwoFactorVerifyRequestCopyWithImpl(this._self, this._then);

  final TwoFactorVerifyRequest _self;
  final $Res Function(TwoFactorVerifyRequest) _then;

/// Create a copy of TwoFactorVerifyRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? method = null,Object? code = null,Object? deviceLabel = freezed,}) {
  return _then(TwoFactorVerifyRequest(
method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,deviceLabel: freezed == deviceLabel ? _self.deviceLabel : deviceLabel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TwoFactorVerifyRequest].
extension TwoFactorVerifyRequestPatterns on TwoFactorVerifyRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TwoFactorVerifyRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TwoFactorVerifyRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TwoFactorVerifyRequest value)  $default,){
final _that = this;
switch (_that) {
case _TwoFactorVerifyRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TwoFactorVerifyRequest value)?  $default,){
final _that = this;
switch (_that) {
case _TwoFactorVerifyRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String method,  String code, @JsonKey(includeIfNull: false)  String? deviceLabel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TwoFactorVerifyRequest() when $default != null:
return $default(_that.method,_that.code,_that.deviceLabel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String method,  String code, @JsonKey(includeIfNull: false)  String? deviceLabel)  $default,) {final _that = this;
switch (_that) {
case _TwoFactorVerifyRequest():
return $default(_that.method,_that.code,_that.deviceLabel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String method,  String code, @JsonKey(includeIfNull: false)  String? deviceLabel)?  $default,) {final _that = this;
switch (_that) {
case _TwoFactorVerifyRequest() when $default != null:
return $default(_that.method,_that.code,_that.deviceLabel);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TwoFactorVerifyRequest implements TwoFactorVerifyRequest {
  const _TwoFactorVerifyRequest({required this.method, required this.code, @JsonKey(includeIfNull: false) this.deviceLabel});
  factory _TwoFactorVerifyRequest.fromJson(Map<String, dynamic> json) => _$TwoFactorVerifyRequestFromJson(json);

@override final  String method;
@override final  String code;
@override@JsonKey(includeIfNull: false) final  String? deviceLabel;

/// Create a copy of TwoFactorVerifyRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TwoFactorVerifyRequestCopyWith<_TwoFactorVerifyRequest> get copyWith => __$TwoFactorVerifyRequestCopyWithImpl<_TwoFactorVerifyRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TwoFactorVerifyRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TwoFactorVerifyRequest&&(identical(other.method, method) || other.method == method)&&(identical(other.code, code) || other.code == code)&&(identical(other.deviceLabel, deviceLabel) || other.deviceLabel == deviceLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,method,code,deviceLabel);
}

@override
String toString() {
    return 'TwoFactorVerifyRequest(method: $method, code: $code, deviceLabel: $deviceLabel)';
}


}

/// @nodoc
abstract mixin class _$TwoFactorVerifyRequestCopyWith<$Res> implements $TwoFactorVerifyRequestCopyWith<$Res> {
  factory _$TwoFactorVerifyRequestCopyWith(_TwoFactorVerifyRequest value, $Res Function(_TwoFactorVerifyRequest) _then) = __$TwoFactorVerifyRequestCopyWithImpl;
@override @useResult
$Res call({
 String method, String code,@JsonKey(includeIfNull: false) String? deviceLabel
});




}
/// @nodoc
class __$TwoFactorVerifyRequestCopyWithImpl<$Res>
    implements _$TwoFactorVerifyRequestCopyWith<$Res> {
  __$TwoFactorVerifyRequestCopyWithImpl(this._self, this._then);

  final _TwoFactorVerifyRequest _self;
  final $Res Function(_TwoFactorVerifyRequest) _then;

/// Create a copy of TwoFactorVerifyRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? method = null,Object? code = null,Object? deviceLabel = freezed,}) {
  return _then(_TwoFactorVerifyRequest(
method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,deviceLabel: freezed == deviceLabel ? _self.deviceLabel : deviceLabel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AuthProviderInfo {

 String get slug; String get displayName; String? get buttonText;
/// Create a copy of AuthProviderInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthProviderInfoCopyWith<AuthProviderInfo> get copyWith => _$AuthProviderInfoCopyWithImpl<AuthProviderInfo>(this as AuthProviderInfo, _$identity);

  /// Serializes this AuthProviderInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AuthProviderInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthProviderInfo&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.displayName, _this.displayName) || other.displayName == _this.displayName)&&(identical(other.buttonText, _this.buttonText) || other.buttonText == _this.buttonText));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AuthProviderInfo;
  return Object.hash(runtimeType,_this.slug,_this.displayName,_this.buttonText);
}

@override
String toString() {
  final _this = this as AuthProviderInfo;
  return 'AuthProviderInfo(slug: ${_this.slug}, displayName: ${_this.displayName}, buttonText: ${_this.buttonText})';
}


}

/// @nodoc
abstract mixin class $AuthProviderInfoCopyWith<$Res>  {
  factory $AuthProviderInfoCopyWith(AuthProviderInfo value, $Res Function(AuthProviderInfo) _then) = _$AuthProviderInfoCopyWithImpl;
@useResult
$Res call({
 String slug, String displayName, String? buttonText
});




}
/// @nodoc
class _$AuthProviderInfoCopyWithImpl<$Res>
    implements $AuthProviderInfoCopyWith<$Res> {
  _$AuthProviderInfoCopyWithImpl(this._self, this._then);

  final AuthProviderInfo _self;
  final $Res Function(AuthProviderInfo) _then;

/// Create a copy of AuthProviderInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? slug = null,Object? displayName = null,Object? buttonText = freezed,}) {
  return _then(AuthProviderInfo(
slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,buttonText: freezed == buttonText ? _self.buttonText : buttonText // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthProviderInfo].
extension AuthProviderInfoPatterns on AuthProviderInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthProviderInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthProviderInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthProviderInfo value)  $default,){
final _that = this;
switch (_that) {
case _AuthProviderInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthProviderInfo value)?  $default,){
final _that = this;
switch (_that) {
case _AuthProviderInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String slug,  String displayName,  String? buttonText)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthProviderInfo() when $default != null:
return $default(_that.slug,_that.displayName,_that.buttonText);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String slug,  String displayName,  String? buttonText)  $default,) {final _that = this;
switch (_that) {
case _AuthProviderInfo():
return $default(_that.slug,_that.displayName,_that.buttonText);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String slug,  String displayName,  String? buttonText)?  $default,) {final _that = this;
switch (_that) {
case _AuthProviderInfo() when $default != null:
return $default(_that.slug,_that.displayName,_that.buttonText);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthProviderInfo implements AuthProviderInfo {
  const _AuthProviderInfo({required this.slug, this.displayName = '', this.buttonText});
  factory _AuthProviderInfo.fromJson(Map<String, dynamic> json) => _$AuthProviderInfoFromJson(json);

@override final  String slug;
@override@JsonKey() final  String displayName;
@override final  String? buttonText;

/// Create a copy of AuthProviderInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthProviderInfoCopyWith<_AuthProviderInfo> get copyWith => __$AuthProviderInfoCopyWithImpl<_AuthProviderInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthProviderInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthProviderInfo&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.buttonText, buttonText) || other.buttonText == buttonText));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,slug,displayName,buttonText);
}

@override
String toString() {
    return 'AuthProviderInfo(slug: $slug, displayName: $displayName, buttonText: $buttonText)';
}


}

/// @nodoc
abstract mixin class _$AuthProviderInfoCopyWith<$Res> implements $AuthProviderInfoCopyWith<$Res> {
  factory _$AuthProviderInfoCopyWith(_AuthProviderInfo value, $Res Function(_AuthProviderInfo) _then) = __$AuthProviderInfoCopyWithImpl;
@override @useResult
$Res call({
 String slug, String displayName, String? buttonText
});




}
/// @nodoc
class __$AuthProviderInfoCopyWithImpl<$Res>
    implements _$AuthProviderInfoCopyWith<$Res> {
  __$AuthProviderInfoCopyWithImpl(this._self, this._then);

  final _AuthProviderInfo _self;
  final $Res Function(_AuthProviderInfo) _then;

/// Create a copy of AuthProviderInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? slug = null,Object? displayName = null,Object? buttonText = freezed,}) {
  return _then(_AuthProviderInfo(
slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,buttonText: freezed == buttonText ? _self.buttonText : buttonText // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$UnblockRequest {

 UnblockStatus get status; String get message;@JsonKey(name: 'adminReason') String? get reason;
/// Create a copy of UnblockRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnblockRequestCopyWith<UnblockRequest> get copyWith => _$UnblockRequestCopyWithImpl<UnblockRequest>(this as UnblockRequest, _$identity);

  /// Serializes this UnblockRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UnblockRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnblockRequest&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UnblockRequest;
  return Object.hash(runtimeType,_this.status,_this.message,_this.reason);
}

@override
String toString() {
  final _this = this as UnblockRequest;
  return 'UnblockRequest(status: ${_this.status}, message: ${_this.message}, reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $UnblockRequestCopyWith<$Res>  {
  factory $UnblockRequestCopyWith(UnblockRequest value, $Res Function(UnblockRequest) _then) = _$UnblockRequestCopyWithImpl;
@useResult
$Res call({
 UnblockStatus status, String message,@JsonKey(name: 'adminReason') String? reason
});




}
/// @nodoc
class _$UnblockRequestCopyWithImpl<$Res>
    implements $UnblockRequestCopyWith<$Res> {
  _$UnblockRequestCopyWithImpl(this._self, this._then);

  final UnblockRequest _self;
  final $Res Function(UnblockRequest) _then;

/// Create a copy of UnblockRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? message = null,Object? reason = freezed,}) {
  return _then(UnblockRequest(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as UnblockStatus,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UnblockRequest].
extension UnblockRequestPatterns on UnblockRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UnblockRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UnblockRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UnblockRequest value)  $default,){
final _that = this;
switch (_that) {
case _UnblockRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UnblockRequest value)?  $default,){
final _that = this;
switch (_that) {
case _UnblockRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( UnblockStatus status,  String message, @JsonKey(name: 'adminReason')  String? reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UnblockRequest() when $default != null:
return $default(_that.status,_that.message,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( UnblockStatus status,  String message, @JsonKey(name: 'adminReason')  String? reason)  $default,) {final _that = this;
switch (_that) {
case _UnblockRequest():
return $default(_that.status,_that.message,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( UnblockStatus status,  String message, @JsonKey(name: 'adminReason')  String? reason)?  $default,) {final _that = this;
switch (_that) {
case _UnblockRequest() when $default != null:
return $default(_that.status,_that.message,_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UnblockRequest implements UnblockRequest {
  const _UnblockRequest({required this.status, this.message = '', @JsonKey(name: 'adminReason') this.reason});
  factory _UnblockRequest.fromJson(Map<String, dynamic> json) => _$UnblockRequestFromJson(json);

@override final  UnblockStatus status;
@override@JsonKey() final  String message;
@override@JsonKey(name: 'adminReason') final  String? reason;

/// Create a copy of UnblockRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnblockRequestCopyWith<_UnblockRequest> get copyWith => __$UnblockRequestCopyWithImpl<_UnblockRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UnblockRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnblockRequest&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status,message,reason);
}

@override
String toString() {
    return 'UnblockRequest(status: $status, message: $message, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$UnblockRequestCopyWith<$Res> implements $UnblockRequestCopyWith<$Res> {
  factory _$UnblockRequestCopyWith(_UnblockRequest value, $Res Function(_UnblockRequest) _then) = __$UnblockRequestCopyWithImpl;
@override @useResult
$Res call({
 UnblockStatus status, String message,@JsonKey(name: 'adminReason') String? reason
});




}
/// @nodoc
class __$UnblockRequestCopyWithImpl<$Res>
    implements _$UnblockRequestCopyWith<$Res> {
  __$UnblockRequestCopyWithImpl(this._self, this._then);

  final _UnblockRequest _self;
  final $Res Function(_UnblockRequest) _then;

/// Create a copy of UnblockRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? message = null,Object? reason = freezed,}) {
  return _then(_UnblockRequest(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as UnblockStatus,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
