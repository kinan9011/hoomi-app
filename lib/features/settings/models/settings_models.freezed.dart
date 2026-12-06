// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserUpdateRequest {

 String get name; String get email;@JsonKey(includeIfNull: false) String? get password;@JsonKey(includeIfNull: false) String? get code;
/// Create a copy of UserUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserUpdateRequestCopyWith<UserUpdateRequest> get copyWith => _$UserUpdateRequestCopyWithImpl<UserUpdateRequest>(this as UserUpdateRequest, _$identity);

  /// Serializes this UserUpdateRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserUpdateRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserUpdateRequest&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.password, _this.password) || other.password == _this.password)&&(identical(other.code, _this.code) || other.code == _this.code));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserUpdateRequest;
  return Object.hash(runtimeType,_this.name,_this.email,_this.password,_this.code);
}

@override
String toString() {
  final _this = this as UserUpdateRequest;
  return 'UserUpdateRequest(name: ${_this.name}, email: ${_this.email}, password: ${_this.password}, code: ${_this.code})';
}


}

/// @nodoc
abstract mixin class $UserUpdateRequestCopyWith<$Res>  {
  factory $UserUpdateRequestCopyWith(UserUpdateRequest value, $Res Function(UserUpdateRequest) _then) = _$UserUpdateRequestCopyWithImpl;
@useResult
$Res call({
 String name, String email,@JsonKey(includeIfNull: false) String? password,@JsonKey(includeIfNull: false) String? code
});




}
/// @nodoc
class _$UserUpdateRequestCopyWithImpl<$Res>
    implements $UserUpdateRequestCopyWith<$Res> {
  _$UserUpdateRequestCopyWithImpl(this._self, this._then);

  final UserUpdateRequest _self;
  final $Res Function(UserUpdateRequest) _then;

/// Create a copy of UserUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? email = null,Object? password = freezed,Object? code = freezed,}) {
  return _then(UserUpdateRequest(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,password: freezed == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserUpdateRequest].
extension UserUpdateRequestPatterns on UserUpdateRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserUpdateRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserUpdateRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserUpdateRequest value)  $default,){
final _that = this;
switch (_that) {
case _UserUpdateRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserUpdateRequest value)?  $default,){
final _that = this;
switch (_that) {
case _UserUpdateRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String email, @JsonKey(includeIfNull: false)  String? password, @JsonKey(includeIfNull: false)  String? code)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserUpdateRequest() when $default != null:
return $default(_that.name,_that.email,_that.password,_that.code);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String email, @JsonKey(includeIfNull: false)  String? password, @JsonKey(includeIfNull: false)  String? code)  $default,) {final _that = this;
switch (_that) {
case _UserUpdateRequest():
return $default(_that.name,_that.email,_that.password,_that.code);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String email, @JsonKey(includeIfNull: false)  String? password, @JsonKey(includeIfNull: false)  String? code)?  $default,) {final _that = this;
switch (_that) {
case _UserUpdateRequest() when $default != null:
return $default(_that.name,_that.email,_that.password,_that.code);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserUpdateRequest implements UserUpdateRequest {
  const _UserUpdateRequest({required this.name, required this.email, @JsonKey(includeIfNull: false) this.password, @JsonKey(includeIfNull: false) this.code});
  factory _UserUpdateRequest.fromJson(Map<String, dynamic> json) => _$UserUpdateRequestFromJson(json);

@override final  String name;
@override final  String email;
@override@JsonKey(includeIfNull: false) final  String? password;
@override@JsonKey(includeIfNull: false) final  String? code;

/// Create a copy of UserUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserUpdateRequestCopyWith<_UserUpdateRequest> get copyWith => __$UserUpdateRequestCopyWithImpl<_UserUpdateRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserUpdateRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserUpdateRequest&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password)&&(identical(other.code, code) || other.code == code));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,email,password,code);
}

@override
String toString() {
    return 'UserUpdateRequest(name: $name, email: $email, password: $password, code: $code)';
}


}

/// @nodoc
abstract mixin class _$UserUpdateRequestCopyWith<$Res> implements $UserUpdateRequestCopyWith<$Res> {
  factory _$UserUpdateRequestCopyWith(_UserUpdateRequest value, $Res Function(_UserUpdateRequest) _then) = __$UserUpdateRequestCopyWithImpl;
@override @useResult
$Res call({
 String name, String email,@JsonKey(includeIfNull: false) String? password,@JsonKey(includeIfNull: false) String? code
});




}
/// @nodoc
class __$UserUpdateRequestCopyWithImpl<$Res>
    implements _$UserUpdateRequestCopyWith<$Res> {
  __$UserUpdateRequestCopyWithImpl(this._self, this._then);

  final _UserUpdateRequest _self;
  final $Res Function(_UserUpdateRequest) _then;

/// Create a copy of UserUpdateRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? email = null,Object? password = freezed,Object? code = freezed,}) {
  return _then(_UserUpdateRequest(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,password: freezed == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$GroupInfo {

 String get id; String get name; String get currency; int get warrantyAlertDays;
/// Create a copy of GroupInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupInfoCopyWith<GroupInfo> get copyWith => _$GroupInfoCopyWithImpl<GroupInfo>(this as GroupInfo, _$identity);

  /// Serializes this GroupInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GroupInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupInfo&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.warrantyAlertDays, _this.warrantyAlertDays) || other.warrantyAlertDays == _this.warrantyAlertDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GroupInfo;
  return Object.hash(runtimeType,_this.id,_this.name,_this.currency,_this.warrantyAlertDays);
}

@override
String toString() {
  final _this = this as GroupInfo;
  return 'GroupInfo(id: ${_this.id}, name: ${_this.name}, currency: ${_this.currency}, warrantyAlertDays: ${_this.warrantyAlertDays})';
}


}

/// @nodoc
abstract mixin class $GroupInfoCopyWith<$Res>  {
  factory $GroupInfoCopyWith(GroupInfo value, $Res Function(GroupInfo) _then) = _$GroupInfoCopyWithImpl;
@useResult
$Res call({
 String id, String name, String currency, int warrantyAlertDays
});




}
/// @nodoc
class _$GroupInfoCopyWithImpl<$Res>
    implements $GroupInfoCopyWith<$Res> {
  _$GroupInfoCopyWithImpl(this._self, this._then);

  final GroupInfo _self;
  final $Res Function(GroupInfo) _then;

/// Create a copy of GroupInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? currency = null,Object? warrantyAlertDays = null,}) {
  return _then(GroupInfo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,warrantyAlertDays: null == warrantyAlertDays ? _self.warrantyAlertDays : warrantyAlertDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [GroupInfo].
extension GroupInfoPatterns on GroupInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GroupInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GroupInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GroupInfo value)  $default,){
final _that = this;
switch (_that) {
case _GroupInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GroupInfo value)?  $default,){
final _that = this;
switch (_that) {
case _GroupInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String currency,  int warrantyAlertDays)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GroupInfo() when $default != null:
return $default(_that.id,_that.name,_that.currency,_that.warrantyAlertDays);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String currency,  int warrantyAlertDays)  $default,) {final _that = this;
switch (_that) {
case _GroupInfo():
return $default(_that.id,_that.name,_that.currency,_that.warrantyAlertDays);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String currency,  int warrantyAlertDays)?  $default,) {final _that = this;
switch (_that) {
case _GroupInfo() when $default != null:
return $default(_that.id,_that.name,_that.currency,_that.warrantyAlertDays);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GroupInfo implements GroupInfo {
  const _GroupInfo({required this.id, required this.name, this.currency = '', this.warrantyAlertDays = 0});
  factory _GroupInfo.fromJson(Map<String, dynamic> json) => _$GroupInfoFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey() final  String currency;
@override@JsonKey() final  int warrantyAlertDays;

/// Create a copy of GroupInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GroupInfoCopyWith<_GroupInfo> get copyWith => __$GroupInfoCopyWithImpl<_GroupInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GroupInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GroupInfo&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.warrantyAlertDays, warrantyAlertDays) || other.warrantyAlertDays == warrantyAlertDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,currency,warrantyAlertDays);
}

@override
String toString() {
    return 'GroupInfo(id: $id, name: $name, currency: $currency, warrantyAlertDays: $warrantyAlertDays)';
}


}

/// @nodoc
abstract mixin class _$GroupInfoCopyWith<$Res> implements $GroupInfoCopyWith<$Res> {
  factory _$GroupInfoCopyWith(_GroupInfo value, $Res Function(_GroupInfo) _then) = __$GroupInfoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String currency, int warrantyAlertDays
});




}
/// @nodoc
class __$GroupInfoCopyWithImpl<$Res>
    implements _$GroupInfoCopyWith<$Res> {
  __$GroupInfoCopyWithImpl(this._self, this._then);

  final _GroupInfo _self;
  final $Res Function(_GroupInfo) _then;

/// Create a copy of GroupInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? currency = null,Object? warrantyAlertDays = null,}) {
  return _then(_GroupInfo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,warrantyAlertDays: null == warrantyAlertDays ? _self.warrantyAlertDays : warrantyAlertDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$GroupMember {

 String get id; String get name; String get email; bool get isOwner; String? get role; String get roleId; DateTime? get joinedAt;
/// Create a copy of GroupMember
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupMemberCopyWith<GroupMember> get copyWith => _$GroupMemberCopyWithImpl<GroupMember>(this as GroupMember, _$identity);

  /// Serializes this GroupMember to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GroupMember;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupMember&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.isOwner, _this.isOwner) || other.isOwner == _this.isOwner)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.roleId, _this.roleId) || other.roleId == _this.roleId)&&(identical(other.joinedAt, _this.joinedAt) || other.joinedAt == _this.joinedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GroupMember;
  return Object.hash(runtimeType,_this.id,_this.name,_this.email,_this.isOwner,_this.role,_this.roleId,_this.joinedAt);
}

@override
String toString() {
  final _this = this as GroupMember;
  return 'GroupMember(id: ${_this.id}, name: ${_this.name}, email: ${_this.email}, isOwner: ${_this.isOwner}, role: ${_this.role}, roleId: ${_this.roleId}, joinedAt: ${_this.joinedAt})';
}


}

/// @nodoc
abstract mixin class $GroupMemberCopyWith<$Res>  {
  factory $GroupMemberCopyWith(GroupMember value, $Res Function(GroupMember) _then) = _$GroupMemberCopyWithImpl;
@useResult
$Res call({
 String id, String name, String email, bool isOwner, String? role, String roleId, DateTime? joinedAt
});




}
/// @nodoc
class _$GroupMemberCopyWithImpl<$Res>
    implements $GroupMemberCopyWith<$Res> {
  _$GroupMemberCopyWithImpl(this._self, this._then);

  final GroupMember _self;
  final $Res Function(GroupMember) _then;

/// Create a copy of GroupMember
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? email = null,Object? isOwner = null,Object? role = freezed,Object? roleId = null,Object? joinedAt = freezed,}) {
  return _then(GroupMember(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,isOwner: null == isOwner ? _self.isOwner : isOwner // ignore: cast_nullable_to_non_nullable
as bool,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,roleId: null == roleId ? _self.roleId : roleId // ignore: cast_nullable_to_non_nullable
as String,joinedAt: freezed == joinedAt ? _self.joinedAt : joinedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [GroupMember].
extension GroupMemberPatterns on GroupMember {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GroupMember value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GroupMember() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GroupMember value)  $default,){
final _that = this;
switch (_that) {
case _GroupMember():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GroupMember value)?  $default,){
final _that = this;
switch (_that) {
case _GroupMember() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String email,  bool isOwner,  String? role,  String roleId,  DateTime? joinedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GroupMember() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.isOwner,_that.role,_that.roleId,_that.joinedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String email,  bool isOwner,  String? role,  String roleId,  DateTime? joinedAt)  $default,) {final _that = this;
switch (_that) {
case _GroupMember():
return $default(_that.id,_that.name,_that.email,_that.isOwner,_that.role,_that.roleId,_that.joinedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String email,  bool isOwner,  String? role,  String roleId,  DateTime? joinedAt)?  $default,) {final _that = this;
switch (_that) {
case _GroupMember() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.isOwner,_that.role,_that.roleId,_that.joinedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GroupMember implements GroupMember {
  const _GroupMember({required this.id, required this.name, required this.email, this.isOwner = false, this.role, this.roleId = '', this.joinedAt});
  factory _GroupMember.fromJson(Map<String, dynamic> json) => _$GroupMemberFromJson(json);

@override final  String id;
@override final  String name;
@override final  String email;
@override@JsonKey() final  bool isOwner;
@override final  String? role;
@override@JsonKey() final  String roleId;
@override final  DateTime? joinedAt;

/// Create a copy of GroupMember
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GroupMemberCopyWith<_GroupMember> get copyWith => __$GroupMemberCopyWithImpl<_GroupMember>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GroupMemberToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GroupMember&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.isOwner, isOwner) || other.isOwner == isOwner)&&(identical(other.role, role) || other.role == role)&&(identical(other.roleId, roleId) || other.roleId == roleId)&&(identical(other.joinedAt, joinedAt) || other.joinedAt == joinedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,email,isOwner,role,roleId,joinedAt);
}

@override
String toString() {
    return 'GroupMember(id: $id, name: $name, email: $email, isOwner: $isOwner, role: $role, roleId: $roleId, joinedAt: $joinedAt)';
}


}

/// @nodoc
abstract mixin class _$GroupMemberCopyWith<$Res> implements $GroupMemberCopyWith<$Res> {
  factory _$GroupMemberCopyWith(_GroupMember value, $Res Function(_GroupMember) _then) = __$GroupMemberCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String email, bool isOwner, String? role, String roleId, DateTime? joinedAt
});




}
/// @nodoc
class __$GroupMemberCopyWithImpl<$Res>
    implements _$GroupMemberCopyWith<$Res> {
  __$GroupMemberCopyWithImpl(this._self, this._then);

  final _GroupMember _self;
  final $Res Function(_GroupMember) _then;

/// Create a copy of GroupMember
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? email = null,Object? isOwner = null,Object? role = freezed,Object? roleId = null,Object? joinedAt = freezed,}) {
  return _then(_GroupMember(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,isOwner: null == isOwner ? _self.isOwner : isOwner // ignore: cast_nullable_to_non_nullable
as bool,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,roleId: null == roleId ? _self.roleId : roleId // ignore: cast_nullable_to_non_nullable
as String,joinedAt: freezed == joinedAt ? _self.joinedAt : joinedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$GroupStorageInfo {

 int get usedBytes; int get limitBytes; double get percentUsed;
/// Create a copy of GroupStorageInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupStorageInfoCopyWith<GroupStorageInfo> get copyWith => _$GroupStorageInfoCopyWithImpl<GroupStorageInfo>(this as GroupStorageInfo, _$identity);

  /// Serializes this GroupStorageInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GroupStorageInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupStorageInfo&&(identical(other.usedBytes, _this.usedBytes) || other.usedBytes == _this.usedBytes)&&(identical(other.limitBytes, _this.limitBytes) || other.limitBytes == _this.limitBytes)&&(identical(other.percentUsed, _this.percentUsed) || other.percentUsed == _this.percentUsed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GroupStorageInfo;
  return Object.hash(runtimeType,_this.usedBytes,_this.limitBytes,_this.percentUsed);
}

@override
String toString() {
  final _this = this as GroupStorageInfo;
  return 'GroupStorageInfo(usedBytes: ${_this.usedBytes}, limitBytes: ${_this.limitBytes}, percentUsed: ${_this.percentUsed})';
}


}

/// @nodoc
abstract mixin class $GroupStorageInfoCopyWith<$Res>  {
  factory $GroupStorageInfoCopyWith(GroupStorageInfo value, $Res Function(GroupStorageInfo) _then) = _$GroupStorageInfoCopyWithImpl;
@useResult
$Res call({
 int usedBytes, int limitBytes, double percentUsed
});




}
/// @nodoc
class _$GroupStorageInfoCopyWithImpl<$Res>
    implements $GroupStorageInfoCopyWith<$Res> {
  _$GroupStorageInfoCopyWithImpl(this._self, this._then);

  final GroupStorageInfo _self;
  final $Res Function(GroupStorageInfo) _then;

/// Create a copy of GroupStorageInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? usedBytes = null,Object? limitBytes = null,Object? percentUsed = null,}) {
  return _then(GroupStorageInfo(
usedBytes: null == usedBytes ? _self.usedBytes : usedBytes // ignore: cast_nullable_to_non_nullable
as int,limitBytes: null == limitBytes ? _self.limitBytes : limitBytes // ignore: cast_nullable_to_non_nullable
as int,percentUsed: null == percentUsed ? _self.percentUsed : percentUsed // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [GroupStorageInfo].
extension GroupStorageInfoPatterns on GroupStorageInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GroupStorageInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GroupStorageInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GroupStorageInfo value)  $default,){
final _that = this;
switch (_that) {
case _GroupStorageInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GroupStorageInfo value)?  $default,){
final _that = this;
switch (_that) {
case _GroupStorageInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int usedBytes,  int limitBytes,  double percentUsed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GroupStorageInfo() when $default != null:
return $default(_that.usedBytes,_that.limitBytes,_that.percentUsed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int usedBytes,  int limitBytes,  double percentUsed)  $default,) {final _that = this;
switch (_that) {
case _GroupStorageInfo():
return $default(_that.usedBytes,_that.limitBytes,_that.percentUsed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int usedBytes,  int limitBytes,  double percentUsed)?  $default,) {final _that = this;
switch (_that) {
case _GroupStorageInfo() when $default != null:
return $default(_that.usedBytes,_that.limitBytes,_that.percentUsed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GroupStorageInfo implements GroupStorageInfo {
  const _GroupStorageInfo({required this.usedBytes, this.limitBytes = 0, this.percentUsed = 0});
  factory _GroupStorageInfo.fromJson(Map<String, dynamic> json) => _$GroupStorageInfoFromJson(json);

@override final  int usedBytes;
@override@JsonKey() final  int limitBytes;
@override@JsonKey() final  double percentUsed;

/// Create a copy of GroupStorageInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GroupStorageInfoCopyWith<_GroupStorageInfo> get copyWith => __$GroupStorageInfoCopyWithImpl<_GroupStorageInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GroupStorageInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GroupStorageInfo&&(identical(other.usedBytes, usedBytes) || other.usedBytes == usedBytes)&&(identical(other.limitBytes, limitBytes) || other.limitBytes == limitBytes)&&(identical(other.percentUsed, percentUsed) || other.percentUsed == percentUsed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,usedBytes,limitBytes,percentUsed);
}

@override
String toString() {
    return 'GroupStorageInfo(usedBytes: $usedBytes, limitBytes: $limitBytes, percentUsed: $percentUsed)';
}


}

/// @nodoc
abstract mixin class _$GroupStorageInfoCopyWith<$Res> implements $GroupStorageInfoCopyWith<$Res> {
  factory _$GroupStorageInfoCopyWith(_GroupStorageInfo value, $Res Function(_GroupStorageInfo) _then) = __$GroupStorageInfoCopyWithImpl;
@override @useResult
$Res call({
 int usedBytes, int limitBytes, double percentUsed
});




}
/// @nodoc
class __$GroupStorageInfoCopyWithImpl<$Res>
    implements _$GroupStorageInfoCopyWith<$Res> {
  __$GroupStorageInfoCopyWithImpl(this._self, this._then);

  final _GroupStorageInfo _self;
  final $Res Function(_GroupStorageInfo) _then;

/// Create a copy of GroupStorageInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? usedBytes = null,Object? limitBytes = null,Object? percentUsed = null,}) {
  return _then(_GroupStorageInfo(
usedBytes: null == usedBytes ? _self.usedBytes : usedBytes // ignore: cast_nullable_to_non_nullable
as int,limitBytes: null == limitBytes ? _self.limitBytes : limitBytes // ignore: cast_nullable_to_non_nullable
as int,percentUsed: null == percentUsed ? _self.percentUsed : percentUsed // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$GroupInvitation {

 String get id; String get token; String get role; DateTime? get createdAt; DateTime? get expiresAt; int get uses;
/// Create a copy of GroupInvitation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupInvitationCopyWith<GroupInvitation> get copyWith => _$GroupInvitationCopyWithImpl<GroupInvitation>(this as GroupInvitation, _$identity);

  /// Serializes this GroupInvitation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GroupInvitation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupInvitation&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.token, _this.token) || other.token == _this.token)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt)&&(identical(other.uses, _this.uses) || other.uses == _this.uses));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GroupInvitation;
  return Object.hash(runtimeType,_this.id,_this.token,_this.role,_this.createdAt,_this.expiresAt,_this.uses);
}

@override
String toString() {
  final _this = this as GroupInvitation;
  return 'GroupInvitation(id: ${_this.id}, token: ${_this.token}, role: ${_this.role}, createdAt: ${_this.createdAt}, expiresAt: ${_this.expiresAt}, uses: ${_this.uses})';
}


}

/// @nodoc
abstract mixin class $GroupInvitationCopyWith<$Res>  {
  factory $GroupInvitationCopyWith(GroupInvitation value, $Res Function(GroupInvitation) _then) = _$GroupInvitationCopyWithImpl;
@useResult
$Res call({
 String id, String token, String role, DateTime? createdAt, DateTime? expiresAt, int uses
});




}
/// @nodoc
class _$GroupInvitationCopyWithImpl<$Res>
    implements $GroupInvitationCopyWith<$Res> {
  _$GroupInvitationCopyWithImpl(this._self, this._then);

  final GroupInvitation _self;
  final $Res Function(GroupInvitation) _then;

/// Create a copy of GroupInvitation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? token = null,Object? role = null,Object? createdAt = freezed,Object? expiresAt = freezed,Object? uses = null,}) {
  return _then(GroupInvitation(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,uses: null == uses ? _self.uses : uses // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [GroupInvitation].
extension GroupInvitationPatterns on GroupInvitation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GroupInvitation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GroupInvitation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GroupInvitation value)  $default,){
final _that = this;
switch (_that) {
case _GroupInvitation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GroupInvitation value)?  $default,){
final _that = this;
switch (_that) {
case _GroupInvitation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String token,  String role,  DateTime? createdAt,  DateTime? expiresAt,  int uses)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GroupInvitation() when $default != null:
return $default(_that.id,_that.token,_that.role,_that.createdAt,_that.expiresAt,_that.uses);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String token,  String role,  DateTime? createdAt,  DateTime? expiresAt,  int uses)  $default,) {final _that = this;
switch (_that) {
case _GroupInvitation():
return $default(_that.id,_that.token,_that.role,_that.createdAt,_that.expiresAt,_that.uses);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String token,  String role,  DateTime? createdAt,  DateTime? expiresAt,  int uses)?  $default,) {final _that = this;
switch (_that) {
case _GroupInvitation() when $default != null:
return $default(_that.id,_that.token,_that.role,_that.createdAt,_that.expiresAt,_that.uses);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GroupInvitation implements GroupInvitation {
  const _GroupInvitation({required this.id, this.token = '', this.role = '', this.createdAt, this.expiresAt, this.uses = 0});
  factory _GroupInvitation.fromJson(Map<String, dynamic> json) => _$GroupInvitationFromJson(json);

@override final  String id;
@override@JsonKey() final  String token;
@override@JsonKey() final  String role;
@override final  DateTime? createdAt;
@override final  DateTime? expiresAt;
@override@JsonKey() final  int uses;

/// Create a copy of GroupInvitation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GroupInvitationCopyWith<_GroupInvitation> get copyWith => __$GroupInvitationCopyWithImpl<_GroupInvitation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GroupInvitationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GroupInvitation&&(identical(other.id, id) || other.id == id)&&(identical(other.token, token) || other.token == token)&&(identical(other.role, role) || other.role == role)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.uses, uses) || other.uses == uses));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,token,role,createdAt,expiresAt,uses);
}

@override
String toString() {
    return 'GroupInvitation(id: $id, token: $token, role: $role, createdAt: $createdAt, expiresAt: $expiresAt, uses: $uses)';
}


}

/// @nodoc
abstract mixin class _$GroupInvitationCopyWith<$Res> implements $GroupInvitationCopyWith<$Res> {
  factory _$GroupInvitationCopyWith(_GroupInvitation value, $Res Function(_GroupInvitation) _then) = __$GroupInvitationCopyWithImpl;
@override @useResult
$Res call({
 String id, String token, String role, DateTime? createdAt, DateTime? expiresAt, int uses
});




}
/// @nodoc
class __$GroupInvitationCopyWithImpl<$Res>
    implements _$GroupInvitationCopyWith<$Res> {
  __$GroupInvitationCopyWithImpl(this._self, this._then);

  final _GroupInvitation _self;
  final $Res Function(_GroupInvitation) _then;

/// Create a copy of GroupInvitation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? token = null,Object? role = null,Object? createdAt = freezed,Object? expiresAt = freezed,Object? uses = null,}) {
  return _then(_GroupInvitation(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,uses: null == uses ? _self.uses : uses // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$RolePermissionCategory {

 String get name; List<String> get permissions;
/// Create a copy of RolePermissionCategory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RolePermissionCategoryCopyWith<RolePermissionCategory> get copyWith => _$RolePermissionCategoryCopyWithImpl<RolePermissionCategory>(this as RolePermissionCategory, _$identity);

  /// Serializes this RolePermissionCategory to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RolePermissionCategory;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RolePermissionCategory&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.permissions, _this.permissions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RolePermissionCategory;
  return Object.hash(runtimeType,_this.name,const DeepCollectionEquality().hash(_this.permissions));
}

@override
String toString() {
  final _this = this as RolePermissionCategory;
  return 'RolePermissionCategory(name: ${_this.name}, permissions: ${_this.permissions})';
}


}

/// @nodoc
abstract mixin class $RolePermissionCategoryCopyWith<$Res>  {
  factory $RolePermissionCategoryCopyWith(RolePermissionCategory value, $Res Function(RolePermissionCategory) _then) = _$RolePermissionCategoryCopyWithImpl;
@useResult
$Res call({
 String name, List<String> permissions
});




}
/// @nodoc
class _$RolePermissionCategoryCopyWithImpl<$Res>
    implements $RolePermissionCategoryCopyWith<$Res> {
  _$RolePermissionCategoryCopyWithImpl(this._self, this._then);

  final RolePermissionCategory _self;
  final $Res Function(RolePermissionCategory) _then;

/// Create a copy of RolePermissionCategory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? permissions = null,}) {
  return _then(RolePermissionCategory(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,permissions: null == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [RolePermissionCategory].
extension RolePermissionCategoryPatterns on RolePermissionCategory {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RolePermissionCategory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RolePermissionCategory() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RolePermissionCategory value)  $default,){
final _that = this;
switch (_that) {
case _RolePermissionCategory():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RolePermissionCategory value)?  $default,){
final _that = this;
switch (_that) {
case _RolePermissionCategory() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  List<String> permissions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RolePermissionCategory() when $default != null:
return $default(_that.name,_that.permissions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  List<String> permissions)  $default,) {final _that = this;
switch (_that) {
case _RolePermissionCategory():
return $default(_that.name,_that.permissions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  List<String> permissions)?  $default,) {final _that = this;
switch (_that) {
case _RolePermissionCategory() when $default != null:
return $default(_that.name,_that.permissions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RolePermissionCategory implements RolePermissionCategory {
  const _RolePermissionCategory({required this.name, required  List<String> permissions}): _permissions = permissions;
  factory _RolePermissionCategory.fromJson(Map<String, dynamic> json) => _$RolePermissionCategoryFromJson(json);

@override final  String name;
 final  List<String> _permissions;
@override List<String> get permissions {
  if (_permissions is EqualUnmodifiableListView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_permissions);
}


/// Create a copy of RolePermissionCategory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RolePermissionCategoryCopyWith<_RolePermissionCategory> get copyWith => __$RolePermissionCategoryCopyWithImpl<_RolePermissionCategory>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RolePermissionCategoryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RolePermissionCategory&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.permissions, _permissions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,const DeepCollectionEquality().hash(_permissions));
}

@override
String toString() {
    return 'RolePermissionCategory(name: $name, permissions: $permissions)';
}


}

/// @nodoc
abstract mixin class _$RolePermissionCategoryCopyWith<$Res> implements $RolePermissionCategoryCopyWith<$Res> {
  factory _$RolePermissionCategoryCopyWith(_RolePermissionCategory value, $Res Function(_RolePermissionCategory) _then) = __$RolePermissionCategoryCopyWithImpl;
@override @useResult
$Res call({
 String name, List<String> permissions
});




}
/// @nodoc
class __$RolePermissionCategoryCopyWithImpl<$Res>
    implements _$RolePermissionCategoryCopyWith<$Res> {
  __$RolePermissionCategoryCopyWithImpl(this._self, this._then);

  final _RolePermissionCategory _self;
  final $Res Function(_RolePermissionCategory) _then;

/// Create a copy of RolePermissionCategory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? permissions = null,}) {
  return _then(_RolePermissionCategory(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$GroupRole {

 String get id; String get name; String get description; List<String> get permissions; bool get isSystem; String get groupId; int get userCount;
/// Create a copy of GroupRole
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupRoleCopyWith<GroupRole> get copyWith => _$GroupRoleCopyWithImpl<GroupRole>(this as GroupRole, _$identity);

  /// Serializes this GroupRole to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GroupRole;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupRole&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&const DeepCollectionEquality().equals(other.permissions, _this.permissions)&&(identical(other.isSystem, _this.isSystem) || other.isSystem == _this.isSystem)&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&(identical(other.userCount, _this.userCount) || other.userCount == _this.userCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GroupRole;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,const DeepCollectionEquality().hash(_this.permissions),_this.isSystem,_this.groupId,_this.userCount);
}

@override
String toString() {
  final _this = this as GroupRole;
  return 'GroupRole(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, permissions: ${_this.permissions}, isSystem: ${_this.isSystem}, groupId: ${_this.groupId}, userCount: ${_this.userCount})';
}


}

/// @nodoc
abstract mixin class $GroupRoleCopyWith<$Res>  {
  factory $GroupRoleCopyWith(GroupRole value, $Res Function(GroupRole) _then) = _$GroupRoleCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, List<String> permissions, bool isSystem, String groupId, int userCount
});




}
/// @nodoc
class _$GroupRoleCopyWithImpl<$Res>
    implements $GroupRoleCopyWith<$Res> {
  _$GroupRoleCopyWithImpl(this._self, this._then);

  final GroupRole _self;
  final $Res Function(GroupRole) _then;

/// Create a copy of GroupRole
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? permissions = null,Object? isSystem = null,Object? groupId = null,Object? userCount = null,}) {
  return _then(GroupRole(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,permissions: null == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as List<String>,isSystem: null == isSystem ? _self.isSystem : isSystem // ignore: cast_nullable_to_non_nullable
as bool,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,userCount: null == userCount ? _self.userCount : userCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [GroupRole].
extension GroupRolePatterns on GroupRole {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GroupRole value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GroupRole() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GroupRole value)  $default,){
final _that = this;
switch (_that) {
case _GroupRole():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GroupRole value)?  $default,){
final _that = this;
switch (_that) {
case _GroupRole() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  List<String> permissions,  bool isSystem,  String groupId,  int userCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GroupRole() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.permissions,_that.isSystem,_that.groupId,_that.userCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  List<String> permissions,  bool isSystem,  String groupId,  int userCount)  $default,) {final _that = this;
switch (_that) {
case _GroupRole():
return $default(_that.id,_that.name,_that.description,_that.permissions,_that.isSystem,_that.groupId,_that.userCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  List<String> permissions,  bool isSystem,  String groupId,  int userCount)?  $default,) {final _that = this;
switch (_that) {
case _GroupRole() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.permissions,_that.isSystem,_that.groupId,_that.userCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GroupRole implements GroupRole {
  const _GroupRole({required this.id, required this.name, required this.description, required  List<String> permissions, required this.isSystem, required this.groupId, required this.userCount}): _permissions = permissions;
  factory _GroupRole.fromJson(Map<String, dynamic> json) => _$GroupRoleFromJson(json);

@override final  String id;
@override final  String name;
@override final  String description;
 final  List<String> _permissions;
@override List<String> get permissions {
  if (_permissions is EqualUnmodifiableListView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_permissions);
}

@override final  bool isSystem;
@override final  String groupId;
@override final  int userCount;

/// Create a copy of GroupRole
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GroupRoleCopyWith<_GroupRole> get copyWith => __$GroupRoleCopyWithImpl<_GroupRole>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GroupRoleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GroupRole&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.permissions, _permissions)&&(identical(other.isSystem, isSystem) || other.isSystem == isSystem)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.userCount, userCount) || other.userCount == userCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,const DeepCollectionEquality().hash(_permissions),isSystem,groupId,userCount);
}

@override
String toString() {
    return 'GroupRole(id: $id, name: $name, description: $description, permissions: $permissions, isSystem: $isSystem, groupId: $groupId, userCount: $userCount)';
}


}

/// @nodoc
abstract mixin class _$GroupRoleCopyWith<$Res> implements $GroupRoleCopyWith<$Res> {
  factory _$GroupRoleCopyWith(_GroupRole value, $Res Function(_GroupRole) _then) = __$GroupRoleCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, List<String> permissions, bool isSystem, String groupId, int userCount
});




}
/// @nodoc
class __$GroupRoleCopyWithImpl<$Res>
    implements _$GroupRoleCopyWith<$Res> {
  __$GroupRoleCopyWithImpl(this._self, this._then);

  final _GroupRole _self;
  final $Res Function(_GroupRole) _then;

/// Create a copy of GroupRole
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? permissions = null,Object? isSystem = null,Object? groupId = null,Object? userCount = null,}) {
  return _then(_GroupRole(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as List<String>,isSystem: null == isSystem ? _self.isSystem : isSystem // ignore: cast_nullable_to_non_nullable
as bool,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,userCount: null == userCount ? _self.userCount : userCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$GroupNotifier {

 String get id; String get userId; String get groupId; DateTime get createdAt; DateTime get updatedAt; String get name; bool get isActive; String get url;
/// Create a copy of GroupNotifier
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupNotifierCopyWith<GroupNotifier> get copyWith => _$GroupNotifierCopyWithImpl<GroupNotifier>(this as GroupNotifier, _$identity);

  /// Serializes this GroupNotifier to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GroupNotifier;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupNotifier&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive)&&(identical(other.url, _this.url) || other.url == _this.url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GroupNotifier;
  return Object.hash(runtimeType,_this.id,_this.userId,_this.groupId,_this.createdAt,_this.updatedAt,_this.name,_this.isActive,_this.url);
}

@override
String toString() {
  final _this = this as GroupNotifier;
  return 'GroupNotifier(id: ${_this.id}, userId: ${_this.userId}, groupId: ${_this.groupId}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, name: ${_this.name}, isActive: ${_this.isActive}, url: ${_this.url})';
}


}

/// @nodoc
abstract mixin class $GroupNotifierCopyWith<$Res>  {
  factory $GroupNotifierCopyWith(GroupNotifier value, $Res Function(GroupNotifier) _then) = _$GroupNotifierCopyWithImpl;
@useResult
$Res call({
 String id, String userId, String groupId, DateTime createdAt, DateTime updatedAt, String name, bool isActive, String url
});




}
/// @nodoc
class _$GroupNotifierCopyWithImpl<$Res>
    implements $GroupNotifierCopyWith<$Res> {
  _$GroupNotifierCopyWithImpl(this._self, this._then);

  final GroupNotifier _self;
  final $Res Function(GroupNotifier) _then;

/// Create a copy of GroupNotifier
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? groupId = null,Object? createdAt = null,Object? updatedAt = null,Object? name = null,Object? isActive = null,Object? url = null,}) {
  return _then(GroupNotifier(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [GroupNotifier].
extension GroupNotifierPatterns on GroupNotifier {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GroupNotifier value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GroupNotifier() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GroupNotifier value)  $default,){
final _that = this;
switch (_that) {
case _GroupNotifier():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GroupNotifier value)?  $default,){
final _that = this;
switch (_that) {
case _GroupNotifier() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String userId,  String groupId,  DateTime createdAt,  DateTime updatedAt,  String name,  bool isActive,  String url)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GroupNotifier() when $default != null:
return $default(_that.id,_that.userId,_that.groupId,_that.createdAt,_that.updatedAt,_that.name,_that.isActive,_that.url);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String userId,  String groupId,  DateTime createdAt,  DateTime updatedAt,  String name,  bool isActive,  String url)  $default,) {final _that = this;
switch (_that) {
case _GroupNotifier():
return $default(_that.id,_that.userId,_that.groupId,_that.createdAt,_that.updatedAt,_that.name,_that.isActive,_that.url);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String userId,  String groupId,  DateTime createdAt,  DateTime updatedAt,  String name,  bool isActive,  String url)?  $default,) {final _that = this;
switch (_that) {
case _GroupNotifier() when $default != null:
return $default(_that.id,_that.userId,_that.groupId,_that.createdAt,_that.updatedAt,_that.name,_that.isActive,_that.url);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GroupNotifier implements GroupNotifier {
  const _GroupNotifier({required this.id, required this.userId, required this.groupId, required this.createdAt, required this.updatedAt, required this.name, required this.isActive, required this.url});
  factory _GroupNotifier.fromJson(Map<String, dynamic> json) => _$GroupNotifierFromJson(json);

@override final  String id;
@override final  String userId;
@override final  String groupId;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  String name;
@override final  bool isActive;
@override final  String url;

/// Create a copy of GroupNotifier
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GroupNotifierCopyWith<_GroupNotifier> get copyWith => __$GroupNotifierCopyWithImpl<_GroupNotifier>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GroupNotifierToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GroupNotifier&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.name, name) || other.name == name)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,userId,groupId,createdAt,updatedAt,name,isActive,url);
}

@override
String toString() {
    return 'GroupNotifier(id: $id, userId: $userId, groupId: $groupId, createdAt: $createdAt, updatedAt: $updatedAt, name: $name, isActive: $isActive, url: $url)';
}


}

/// @nodoc
abstract mixin class _$GroupNotifierCopyWith<$Res> implements $GroupNotifierCopyWith<$Res> {
  factory _$GroupNotifierCopyWith(_GroupNotifier value, $Res Function(_GroupNotifier) _then) = __$GroupNotifierCopyWithImpl;
@override @useResult
$Res call({
 String id, String userId, String groupId, DateTime createdAt, DateTime updatedAt, String name, bool isActive, String url
});




}
/// @nodoc
class __$GroupNotifierCopyWithImpl<$Res>
    implements _$GroupNotifierCopyWith<$Res> {
  __$GroupNotifierCopyWithImpl(this._self, this._then);

  final _GroupNotifier _self;
  final $Res Function(_GroupNotifier) _then;

/// Create a copy of GroupNotifier
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? groupId = null,Object? createdAt = null,Object? updatedAt = null,Object? name = null,Object? isActive = null,Object? url = null,}) {
  return _then(_GroupNotifier(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$GroupShare {

 String get id; String get shareToken; DateTime get createdAt; String get groupId; DateTime? get expiresAt; String? get locationId;@JsonKey(fromJson: _idList) List<String> get tagIds;@JsonKey(fromJson: _idList) List<String> get itemIds; String get scope;
/// Create a copy of GroupShare
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupShareCopyWith<GroupShare> get copyWith => _$GroupShareCopyWithImpl<GroupShare>(this as GroupShare, _$identity);

  /// Serializes this GroupShare to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GroupShare;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupShare&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.shareToken, _this.shareToken) || other.shareToken == _this.shareToken)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt)&&(identical(other.locationId, _this.locationId) || other.locationId == _this.locationId)&&const DeepCollectionEquality().equals(other.tagIds, _this.tagIds)&&const DeepCollectionEquality().equals(other.itemIds, _this.itemIds)&&(identical(other.scope, _this.scope) || other.scope == _this.scope));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GroupShare;
  return Object.hash(runtimeType,_this.id,_this.shareToken,_this.createdAt,_this.groupId,_this.expiresAt,_this.locationId,const DeepCollectionEquality().hash(_this.tagIds),const DeepCollectionEquality().hash(_this.itemIds),_this.scope);
}

@override
String toString() {
  final _this = this as GroupShare;
  return 'GroupShare(id: ${_this.id}, shareToken: ${_this.shareToken}, createdAt: ${_this.createdAt}, groupId: ${_this.groupId}, expiresAt: ${_this.expiresAt}, locationId: ${_this.locationId}, tagIds: ${_this.tagIds}, itemIds: ${_this.itemIds}, scope: ${_this.scope})';
}


}

/// @nodoc
abstract mixin class $GroupShareCopyWith<$Res>  {
  factory $GroupShareCopyWith(GroupShare value, $Res Function(GroupShare) _then) = _$GroupShareCopyWithImpl;
@useResult
$Res call({
 String id, String shareToken, DateTime createdAt, String groupId, DateTime? expiresAt, String? locationId,@JsonKey(fromJson: _idList) List<String> tagIds,@JsonKey(fromJson: _idList) List<String> itemIds, String scope
});




}
/// @nodoc
class _$GroupShareCopyWithImpl<$Res>
    implements $GroupShareCopyWith<$Res> {
  _$GroupShareCopyWithImpl(this._self, this._then);

  final GroupShare _self;
  final $Res Function(GroupShare) _then;

/// Create a copy of GroupShare
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? shareToken = null,Object? createdAt = null,Object? groupId = null,Object? expiresAt = freezed,Object? locationId = freezed,Object? tagIds = null,Object? itemIds = null,Object? scope = null,}) {
  return _then(GroupShare(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,shareToken: null == shareToken ? _self.shareToken : shareToken // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,tagIds: null == tagIds ? _self.tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as List<String>,itemIds: null == itemIds ? _self.itemIds : itemIds // ignore: cast_nullable_to_non_nullable
as List<String>,scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [GroupShare].
extension GroupSharePatterns on GroupShare {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GroupShare value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GroupShare() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GroupShare value)  $default,){
final _that = this;
switch (_that) {
case _GroupShare():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GroupShare value)?  $default,){
final _that = this;
switch (_that) {
case _GroupShare() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String shareToken,  DateTime createdAt,  String groupId,  DateTime? expiresAt,  String? locationId, @JsonKey(fromJson: _idList)  List<String> tagIds, @JsonKey(fromJson: _idList)  List<String> itemIds,  String scope)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GroupShare() when $default != null:
return $default(_that.id,_that.shareToken,_that.createdAt,_that.groupId,_that.expiresAt,_that.locationId,_that.tagIds,_that.itemIds,_that.scope);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String shareToken,  DateTime createdAt,  String groupId,  DateTime? expiresAt,  String? locationId, @JsonKey(fromJson: _idList)  List<String> tagIds, @JsonKey(fromJson: _idList)  List<String> itemIds,  String scope)  $default,) {final _that = this;
switch (_that) {
case _GroupShare():
return $default(_that.id,_that.shareToken,_that.createdAt,_that.groupId,_that.expiresAt,_that.locationId,_that.tagIds,_that.itemIds,_that.scope);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String shareToken,  DateTime createdAt,  String groupId,  DateTime? expiresAt,  String? locationId, @JsonKey(fromJson: _idList)  List<String> tagIds, @JsonKey(fromJson: _idList)  List<String> itemIds,  String scope)?  $default,) {final _that = this;
switch (_that) {
case _GroupShare() when $default != null:
return $default(_that.id,_that.shareToken,_that.createdAt,_that.groupId,_that.expiresAt,_that.locationId,_that.tagIds,_that.itemIds,_that.scope);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GroupShare implements GroupShare {
  const _GroupShare({required this.id, required this.shareToken, required this.createdAt, required this.groupId, this.expiresAt, this.locationId, @JsonKey(fromJson: _idList)  List<String> tagIds = const [], @JsonKey(fromJson: _idList)  List<String> itemIds = const [], this.scope = 'all'}): _tagIds = tagIds,_itemIds = itemIds;
  factory _GroupShare.fromJson(Map<String, dynamic> json) => _$GroupShareFromJson(json);

@override final  String id;
@override final  String shareToken;
@override final  DateTime createdAt;
@override final  String groupId;
@override final  DateTime? expiresAt;
@override final  String? locationId;
 final  List<String> _tagIds;
@override@JsonKey(fromJson: _idList) List<String> get tagIds {
  if (_tagIds is EqualUnmodifiableListView) return _tagIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tagIds);
}

 final  List<String> _itemIds;
@override@JsonKey(fromJson: _idList) List<String> get itemIds {
  if (_itemIds is EqualUnmodifiableListView) return _itemIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_itemIds);
}

@override@JsonKey() final  String scope;

/// Create a copy of GroupShare
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GroupShareCopyWith<_GroupShare> get copyWith => __$GroupShareCopyWithImpl<_GroupShare>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GroupShareToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GroupShare&&(identical(other.id, id) || other.id == id)&&(identical(other.shareToken, shareToken) || other.shareToken == shareToken)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.locationId, locationId) || other.locationId == locationId)&&const DeepCollectionEquality().equals(other.tagIds, _tagIds)&&const DeepCollectionEquality().equals(other.itemIds, _itemIds)&&(identical(other.scope, scope) || other.scope == scope));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,shareToken,createdAt,groupId,expiresAt,locationId,const DeepCollectionEquality().hash(_tagIds),const DeepCollectionEquality().hash(_itemIds),scope);
}

@override
String toString() {
    return 'GroupShare(id: $id, shareToken: $shareToken, createdAt: $createdAt, groupId: $groupId, expiresAt: $expiresAt, locationId: $locationId, tagIds: $tagIds, itemIds: $itemIds, scope: $scope)';
}


}

/// @nodoc
abstract mixin class _$GroupShareCopyWith<$Res> implements $GroupShareCopyWith<$Res> {
  factory _$GroupShareCopyWith(_GroupShare value, $Res Function(_GroupShare) _then) = __$GroupShareCopyWithImpl;
@override @useResult
$Res call({
 String id, String shareToken, DateTime createdAt, String groupId, DateTime? expiresAt, String? locationId,@JsonKey(fromJson: _idList) List<String> tagIds,@JsonKey(fromJson: _idList) List<String> itemIds, String scope
});




}
/// @nodoc
class __$GroupShareCopyWithImpl<$Res>
    implements _$GroupShareCopyWith<$Res> {
  __$GroupShareCopyWithImpl(this._self, this._then);

  final _GroupShare _self;
  final $Res Function(_GroupShare) _then;

/// Create a copy of GroupShare
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? shareToken = null,Object? createdAt = null,Object? groupId = null,Object? expiresAt = freezed,Object? locationId = freezed,Object? tagIds = null,Object? itemIds = null,Object? scope = null,}) {
  return _then(_GroupShare(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,shareToken: null == shareToken ? _self.shareToken : shareToken // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,tagIds: null == tagIds ? _self._tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as List<String>,itemIds: null == itemIds ? _self._itemIds : itemIds // ignore: cast_nullable_to_non_nullable
as List<String>,scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$NotificationLogEntry {

 String get id; String get eventTopic; String get moduleId; String get notifierId; String get status; String? get errorMessage; String get sentAt;
/// Create a copy of NotificationLogEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationLogEntryCopyWith<NotificationLogEntry> get copyWith => _$NotificationLogEntryCopyWithImpl<NotificationLogEntry>(this as NotificationLogEntry, _$identity);

  /// Serializes this NotificationLogEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NotificationLogEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationLogEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.eventTopic, _this.eventTopic) || other.eventTopic == _this.eventTopic)&&(identical(other.moduleId, _this.moduleId) || other.moduleId == _this.moduleId)&&(identical(other.notifierId, _this.notifierId) || other.notifierId == _this.notifierId)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage)&&(identical(other.sentAt, _this.sentAt) || other.sentAt == _this.sentAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NotificationLogEntry;
  return Object.hash(runtimeType,_this.id,_this.eventTopic,_this.moduleId,_this.notifierId,_this.status,_this.errorMessage,_this.sentAt);
}

@override
String toString() {
  final _this = this as NotificationLogEntry;
  return 'NotificationLogEntry(id: ${_this.id}, eventTopic: ${_this.eventTopic}, moduleId: ${_this.moduleId}, notifierId: ${_this.notifierId}, status: ${_this.status}, errorMessage: ${_this.errorMessage}, sentAt: ${_this.sentAt})';
}


}

/// @nodoc
abstract mixin class $NotificationLogEntryCopyWith<$Res>  {
  factory $NotificationLogEntryCopyWith(NotificationLogEntry value, $Res Function(NotificationLogEntry) _then) = _$NotificationLogEntryCopyWithImpl;
@useResult
$Res call({
 String id, String eventTopic, String moduleId, String notifierId, String status, String? errorMessage, String sentAt
});




}
/// @nodoc
class _$NotificationLogEntryCopyWithImpl<$Res>
    implements $NotificationLogEntryCopyWith<$Res> {
  _$NotificationLogEntryCopyWithImpl(this._self, this._then);

  final NotificationLogEntry _self;
  final $Res Function(NotificationLogEntry) _then;

/// Create a copy of NotificationLogEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? eventTopic = null,Object? moduleId = null,Object? notifierId = null,Object? status = null,Object? errorMessage = freezed,Object? sentAt = null,}) {
  return _then(NotificationLogEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,eventTopic: null == eventTopic ? _self.eventTopic : eventTopic // ignore: cast_nullable_to_non_nullable
as String,moduleId: null == moduleId ? _self.moduleId : moduleId // ignore: cast_nullable_to_non_nullable
as String,notifierId: null == notifierId ? _self.notifierId : notifierId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,sentAt: null == sentAt ? _self.sentAt : sentAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationLogEntry].
extension NotificationLogEntryPatterns on NotificationLogEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationLogEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationLogEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationLogEntry value)  $default,){
final _that = this;
switch (_that) {
case _NotificationLogEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationLogEntry value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationLogEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String eventTopic,  String moduleId,  String notifierId,  String status,  String? errorMessage,  String sentAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationLogEntry() when $default != null:
return $default(_that.id,_that.eventTopic,_that.moduleId,_that.notifierId,_that.status,_that.errorMessage,_that.sentAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String eventTopic,  String moduleId,  String notifierId,  String status,  String? errorMessage,  String sentAt)  $default,) {final _that = this;
switch (_that) {
case _NotificationLogEntry():
return $default(_that.id,_that.eventTopic,_that.moduleId,_that.notifierId,_that.status,_that.errorMessage,_that.sentAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String eventTopic,  String moduleId,  String notifierId,  String status,  String? errorMessage,  String sentAt)?  $default,) {final _that = this;
switch (_that) {
case _NotificationLogEntry() when $default != null:
return $default(_that.id,_that.eventTopic,_that.moduleId,_that.notifierId,_that.status,_that.errorMessage,_that.sentAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotificationLogEntry implements NotificationLogEntry {
  const _NotificationLogEntry({required this.id, required this.eventTopic, required this.moduleId, required this.notifierId, required this.status, this.errorMessage, required this.sentAt});
  factory _NotificationLogEntry.fromJson(Map<String, dynamic> json) => _$NotificationLogEntryFromJson(json);

@override final  String id;
@override final  String eventTopic;
@override final  String moduleId;
@override final  String notifierId;
@override final  String status;
@override final  String? errorMessage;
@override final  String sentAt;

/// Create a copy of NotificationLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationLogEntryCopyWith<_NotificationLogEntry> get copyWith => __$NotificationLogEntryCopyWithImpl<_NotificationLogEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationLogEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationLogEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.eventTopic, eventTopic) || other.eventTopic == eventTopic)&&(identical(other.moduleId, moduleId) || other.moduleId == moduleId)&&(identical(other.notifierId, notifierId) || other.notifierId == notifierId)&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.sentAt, sentAt) || other.sentAt == sentAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,eventTopic,moduleId,notifierId,status,errorMessage,sentAt);
}

@override
String toString() {
    return 'NotificationLogEntry(id: $id, eventTopic: $eventTopic, moduleId: $moduleId, notifierId: $notifierId, status: $status, errorMessage: $errorMessage, sentAt: $sentAt)';
}


}

/// @nodoc
abstract mixin class _$NotificationLogEntryCopyWith<$Res> implements $NotificationLogEntryCopyWith<$Res> {
  factory _$NotificationLogEntryCopyWith(_NotificationLogEntry value, $Res Function(_NotificationLogEntry) _then) = __$NotificationLogEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, String eventTopic, String moduleId, String notifierId, String status, String? errorMessage, String sentAt
});




}
/// @nodoc
class __$NotificationLogEntryCopyWithImpl<$Res>
    implements _$NotificationLogEntryCopyWith<$Res> {
  __$NotificationLogEntryCopyWithImpl(this._self, this._then);

  final _NotificationLogEntry _self;
  final $Res Function(_NotificationLogEntry) _then;

/// Create a copy of NotificationLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? eventTopic = null,Object? moduleId = null,Object? notifierId = null,Object? status = null,Object? errorMessage = freezed,Object? sentAt = null,}) {
  return _then(_NotificationLogEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,eventTopic: null == eventTopic ? _self.eventTopic : eventTopic // ignore: cast_nullable_to_non_nullable
as String,moduleId: null == moduleId ? _self.moduleId : moduleId // ignore: cast_nullable_to_non_nullable
as String,notifierId: null == notifierId ? _self.notifierId : notifierId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,sentAt: null == sentAt ? _self.sentAt : sentAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$NotificationLogQuery {

 String? get topic; String? get status; int? get limit;
/// Create a copy of NotificationLogQuery
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationLogQueryCopyWith<NotificationLogQuery> get copyWith => _$NotificationLogQueryCopyWithImpl<NotificationLogQuery>(this as NotificationLogQuery, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NotificationLogQuery;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationLogQuery&&(identical(other.topic, _this.topic) || other.topic == _this.topic)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.limit, _this.limit) || other.limit == _this.limit));
}


@override
int get hashCode {
  final _this = this as NotificationLogQuery;
  return Object.hash(runtimeType,_this.topic,_this.status,_this.limit);
}

@override
String toString() {
  final _this = this as NotificationLogQuery;
  return 'NotificationLogQuery(topic: ${_this.topic}, status: ${_this.status}, limit: ${_this.limit})';
}


}

/// @nodoc
abstract mixin class $NotificationLogQueryCopyWith<$Res>  {
  factory $NotificationLogQueryCopyWith(NotificationLogQuery value, $Res Function(NotificationLogQuery) _then) = _$NotificationLogQueryCopyWithImpl;
@useResult
$Res call({
 String? topic, String? status, int? limit
});




}
/// @nodoc
class _$NotificationLogQueryCopyWithImpl<$Res>
    implements $NotificationLogQueryCopyWith<$Res> {
  _$NotificationLogQueryCopyWithImpl(this._self, this._then);

  final NotificationLogQuery _self;
  final $Res Function(NotificationLogQuery) _then;

/// Create a copy of NotificationLogQuery
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? topic = freezed,Object? status = freezed,Object? limit = freezed,}) {
  return _then(NotificationLogQuery(
topic: freezed == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,limit: freezed == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationLogQuery].
extension NotificationLogQueryPatterns on NotificationLogQuery {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationLogQuery value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationLogQuery() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationLogQuery value)  $default,){
final _that = this;
switch (_that) {
case _NotificationLogQuery():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationLogQuery value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationLogQuery() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? topic,  String? status,  int? limit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationLogQuery() when $default != null:
return $default(_that.topic,_that.status,_that.limit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? topic,  String? status,  int? limit)  $default,) {final _that = this;
switch (_that) {
case _NotificationLogQuery():
return $default(_that.topic,_that.status,_that.limit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? topic,  String? status,  int? limit)?  $default,) {final _that = this;
switch (_that) {
case _NotificationLogQuery() when $default != null:
return $default(_that.topic,_that.status,_that.limit);case _:
  return null;

}
}

}

/// @nodoc


class _NotificationLogQuery implements NotificationLogQuery {
  const _NotificationLogQuery({this.topic, this.status, this.limit});
  

@override final  String? topic;
@override final  String? status;
@override final  int? limit;

/// Create a copy of NotificationLogQuery
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationLogQueryCopyWith<_NotificationLogQuery> get copyWith => __$NotificationLogQueryCopyWithImpl<_NotificationLogQuery>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationLogQuery&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.status, status) || other.status == status)&&(identical(other.limit, limit) || other.limit == limit));
}


@override
int get hashCode {
    return Object.hash(runtimeType,topic,status,limit);
}

@override
String toString() {
    return 'NotificationLogQuery(topic: $topic, status: $status, limit: $limit)';
}


}

/// @nodoc
abstract mixin class _$NotificationLogQueryCopyWith<$Res> implements $NotificationLogQueryCopyWith<$Res> {
  factory _$NotificationLogQueryCopyWith(_NotificationLogQuery value, $Res Function(_NotificationLogQuery) _then) = __$NotificationLogQueryCopyWithImpl;
@override @useResult
$Res call({
 String? topic, String? status, int? limit
});




}
/// @nodoc
class __$NotificationLogQueryCopyWithImpl<$Res>
    implements _$NotificationLogQueryCopyWith<$Res> {
  __$NotificationLogQueryCopyWithImpl(this._self, this._then);

  final _NotificationLogQuery _self;
  final $Res Function(_NotificationLogQuery) _then;

/// Create a copy of NotificationLogQuery
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? topic = freezed,Object? status = freezed,Object? limit = freezed,}) {
  return _then(_NotificationLogQuery(
topic: freezed == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,limit: freezed == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$UserSubscriptionDetail {

 String get tierSlug;/// `active`, `trial`, `expired`, `cancelled` or `suspended`.
 String get status;/// `paid`, `past_due`, `unpaid` or null.
 String? get paymentStatus; DateTime? get expiresAt; DateTime? get currentPeriodEnd; bool get isInGracePeriod; String get assignedBy; int get maxCollections; int get maxMembersPerCollection; int get storageLimitMb; int get aiCallsPerMonth;
/// Create a copy of UserSubscriptionDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserSubscriptionDetailCopyWith<UserSubscriptionDetail> get copyWith => _$UserSubscriptionDetailCopyWithImpl<UserSubscriptionDetail>(this as UserSubscriptionDetail, _$identity);

  /// Serializes this UserSubscriptionDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserSubscriptionDetail;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserSubscriptionDetail&&(identical(other.tierSlug, _this.tierSlug) || other.tierSlug == _this.tierSlug)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.paymentStatus, _this.paymentStatus) || other.paymentStatus == _this.paymentStatus)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt)&&(identical(other.currentPeriodEnd, _this.currentPeriodEnd) || other.currentPeriodEnd == _this.currentPeriodEnd)&&(identical(other.isInGracePeriod, _this.isInGracePeriod) || other.isInGracePeriod == _this.isInGracePeriod)&&(identical(other.assignedBy, _this.assignedBy) || other.assignedBy == _this.assignedBy)&&(identical(other.maxCollections, _this.maxCollections) || other.maxCollections == _this.maxCollections)&&(identical(other.maxMembersPerCollection, _this.maxMembersPerCollection) || other.maxMembersPerCollection == _this.maxMembersPerCollection)&&(identical(other.storageLimitMb, _this.storageLimitMb) || other.storageLimitMb == _this.storageLimitMb)&&(identical(other.aiCallsPerMonth, _this.aiCallsPerMonth) || other.aiCallsPerMonth == _this.aiCallsPerMonth));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserSubscriptionDetail;
  return Object.hash(runtimeType,_this.tierSlug,_this.status,_this.paymentStatus,_this.expiresAt,_this.currentPeriodEnd,_this.isInGracePeriod,_this.assignedBy,_this.maxCollections,_this.maxMembersPerCollection,_this.storageLimitMb,_this.aiCallsPerMonth);
}

@override
String toString() {
  final _this = this as UserSubscriptionDetail;
  return 'UserSubscriptionDetail(tierSlug: ${_this.tierSlug}, status: ${_this.status}, paymentStatus: ${_this.paymentStatus}, expiresAt: ${_this.expiresAt}, currentPeriodEnd: ${_this.currentPeriodEnd}, isInGracePeriod: ${_this.isInGracePeriod}, assignedBy: ${_this.assignedBy}, maxCollections: ${_this.maxCollections}, maxMembersPerCollection: ${_this.maxMembersPerCollection}, storageLimitMb: ${_this.storageLimitMb}, aiCallsPerMonth: ${_this.aiCallsPerMonth})';
}


}

/// @nodoc
abstract mixin class $UserSubscriptionDetailCopyWith<$Res>  {
  factory $UserSubscriptionDetailCopyWith(UserSubscriptionDetail value, $Res Function(UserSubscriptionDetail) _then) = _$UserSubscriptionDetailCopyWithImpl;
@useResult
$Res call({
 String tierSlug, String status, String? paymentStatus, DateTime? expiresAt, DateTime? currentPeriodEnd, bool isInGracePeriod, String assignedBy, int maxCollections, int maxMembersPerCollection, int storageLimitMb, int aiCallsPerMonth
});




}
/// @nodoc
class _$UserSubscriptionDetailCopyWithImpl<$Res>
    implements $UserSubscriptionDetailCopyWith<$Res> {
  _$UserSubscriptionDetailCopyWithImpl(this._self, this._then);

  final UserSubscriptionDetail _self;
  final $Res Function(UserSubscriptionDetail) _then;

/// Create a copy of UserSubscriptionDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tierSlug = null,Object? status = null,Object? paymentStatus = freezed,Object? expiresAt = freezed,Object? currentPeriodEnd = freezed,Object? isInGracePeriod = null,Object? assignedBy = null,Object? maxCollections = null,Object? maxMembersPerCollection = null,Object? storageLimitMb = null,Object? aiCallsPerMonth = null,}) {
  return _then(UserSubscriptionDetail(
tierSlug: null == tierSlug ? _self.tierSlug : tierSlug // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,paymentStatus: freezed == paymentStatus ? _self.paymentStatus : paymentStatus // ignore: cast_nullable_to_non_nullable
as String?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,currentPeriodEnd: freezed == currentPeriodEnd ? _self.currentPeriodEnd : currentPeriodEnd // ignore: cast_nullable_to_non_nullable
as DateTime?,isInGracePeriod: null == isInGracePeriod ? _self.isInGracePeriod : isInGracePeriod // ignore: cast_nullable_to_non_nullable
as bool,assignedBy: null == assignedBy ? _self.assignedBy : assignedBy // ignore: cast_nullable_to_non_nullable
as String,maxCollections: null == maxCollections ? _self.maxCollections : maxCollections // ignore: cast_nullable_to_non_nullable
as int,maxMembersPerCollection: null == maxMembersPerCollection ? _self.maxMembersPerCollection : maxMembersPerCollection // ignore: cast_nullable_to_non_nullable
as int,storageLimitMb: null == storageLimitMb ? _self.storageLimitMb : storageLimitMb // ignore: cast_nullable_to_non_nullable
as int,aiCallsPerMonth: null == aiCallsPerMonth ? _self.aiCallsPerMonth : aiCallsPerMonth // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [UserSubscriptionDetail].
extension UserSubscriptionDetailPatterns on UserSubscriptionDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserSubscriptionDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserSubscriptionDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserSubscriptionDetail value)  $default,){
final _that = this;
switch (_that) {
case _UserSubscriptionDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserSubscriptionDetail value)?  $default,){
final _that = this;
switch (_that) {
case _UserSubscriptionDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String tierSlug,  String status,  String? paymentStatus,  DateTime? expiresAt,  DateTime? currentPeriodEnd,  bool isInGracePeriod,  String assignedBy,  int maxCollections,  int maxMembersPerCollection,  int storageLimitMb,  int aiCallsPerMonth)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserSubscriptionDetail() when $default != null:
return $default(_that.tierSlug,_that.status,_that.paymentStatus,_that.expiresAt,_that.currentPeriodEnd,_that.isInGracePeriod,_that.assignedBy,_that.maxCollections,_that.maxMembersPerCollection,_that.storageLimitMb,_that.aiCallsPerMonth);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String tierSlug,  String status,  String? paymentStatus,  DateTime? expiresAt,  DateTime? currentPeriodEnd,  bool isInGracePeriod,  String assignedBy,  int maxCollections,  int maxMembersPerCollection,  int storageLimitMb,  int aiCallsPerMonth)  $default,) {final _that = this;
switch (_that) {
case _UserSubscriptionDetail():
return $default(_that.tierSlug,_that.status,_that.paymentStatus,_that.expiresAt,_that.currentPeriodEnd,_that.isInGracePeriod,_that.assignedBy,_that.maxCollections,_that.maxMembersPerCollection,_that.storageLimitMb,_that.aiCallsPerMonth);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String tierSlug,  String status,  String? paymentStatus,  DateTime? expiresAt,  DateTime? currentPeriodEnd,  bool isInGracePeriod,  String assignedBy,  int maxCollections,  int maxMembersPerCollection,  int storageLimitMb,  int aiCallsPerMonth)?  $default,) {final _that = this;
switch (_that) {
case _UserSubscriptionDetail() when $default != null:
return $default(_that.tierSlug,_that.status,_that.paymentStatus,_that.expiresAt,_that.currentPeriodEnd,_that.isInGracePeriod,_that.assignedBy,_that.maxCollections,_that.maxMembersPerCollection,_that.storageLimitMb,_that.aiCallsPerMonth);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserSubscriptionDetail extends UserSubscriptionDetail {
  const _UserSubscriptionDetail({this.tierSlug = 'free', this.status = 'active', this.paymentStatus, this.expiresAt, this.currentPeriodEnd, this.isInGracePeriod = false, this.assignedBy = '', this.maxCollections = 0, this.maxMembersPerCollection = 0, this.storageLimitMb = 0, this.aiCallsPerMonth = 0}): super._();
  factory _UserSubscriptionDetail.fromJson(Map<String, dynamic> json) => _$UserSubscriptionDetailFromJson(json);

@override@JsonKey() final  String tierSlug;
/// `active`, `trial`, `expired`, `cancelled` or `suspended`.
@override@JsonKey() final  String status;
/// `paid`, `past_due`, `unpaid` or null.
@override final  String? paymentStatus;
@override final  DateTime? expiresAt;
@override final  DateTime? currentPeriodEnd;
@override@JsonKey() final  bool isInGracePeriod;
@override@JsonKey() final  String assignedBy;
@override@JsonKey() final  int maxCollections;
@override@JsonKey() final  int maxMembersPerCollection;
@override@JsonKey() final  int storageLimitMb;
@override@JsonKey() final  int aiCallsPerMonth;

/// Create a copy of UserSubscriptionDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserSubscriptionDetailCopyWith<_UserSubscriptionDetail> get copyWith => __$UserSubscriptionDetailCopyWithImpl<_UserSubscriptionDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserSubscriptionDetailToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserSubscriptionDetail&&(identical(other.tierSlug, tierSlug) || other.tierSlug == tierSlug)&&(identical(other.status, status) || other.status == status)&&(identical(other.paymentStatus, paymentStatus) || other.paymentStatus == paymentStatus)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.currentPeriodEnd, currentPeriodEnd) || other.currentPeriodEnd == currentPeriodEnd)&&(identical(other.isInGracePeriod, isInGracePeriod) || other.isInGracePeriod == isInGracePeriod)&&(identical(other.assignedBy, assignedBy) || other.assignedBy == assignedBy)&&(identical(other.maxCollections, maxCollections) || other.maxCollections == maxCollections)&&(identical(other.maxMembersPerCollection, maxMembersPerCollection) || other.maxMembersPerCollection == maxMembersPerCollection)&&(identical(other.storageLimitMb, storageLimitMb) || other.storageLimitMb == storageLimitMb)&&(identical(other.aiCallsPerMonth, aiCallsPerMonth) || other.aiCallsPerMonth == aiCallsPerMonth));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,tierSlug,status,paymentStatus,expiresAt,currentPeriodEnd,isInGracePeriod,assignedBy,maxCollections,maxMembersPerCollection,storageLimitMb,aiCallsPerMonth);
}

@override
String toString() {
    return 'UserSubscriptionDetail(tierSlug: $tierSlug, status: $status, paymentStatus: $paymentStatus, expiresAt: $expiresAt, currentPeriodEnd: $currentPeriodEnd, isInGracePeriod: $isInGracePeriod, assignedBy: $assignedBy, maxCollections: $maxCollections, maxMembersPerCollection: $maxMembersPerCollection, storageLimitMb: $storageLimitMb, aiCallsPerMonth: $aiCallsPerMonth)';
}


}

/// @nodoc
abstract mixin class _$UserSubscriptionDetailCopyWith<$Res> implements $UserSubscriptionDetailCopyWith<$Res> {
  factory _$UserSubscriptionDetailCopyWith(_UserSubscriptionDetail value, $Res Function(_UserSubscriptionDetail) _then) = __$UserSubscriptionDetailCopyWithImpl;
@override @useResult
$Res call({
 String tierSlug, String status, String? paymentStatus, DateTime? expiresAt, DateTime? currentPeriodEnd, bool isInGracePeriod, String assignedBy, int maxCollections, int maxMembersPerCollection, int storageLimitMb, int aiCallsPerMonth
});




}
/// @nodoc
class __$UserSubscriptionDetailCopyWithImpl<$Res>
    implements _$UserSubscriptionDetailCopyWith<$Res> {
  __$UserSubscriptionDetailCopyWithImpl(this._self, this._then);

  final _UserSubscriptionDetail _self;
  final $Res Function(_UserSubscriptionDetail) _then;

/// Create a copy of UserSubscriptionDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tierSlug = null,Object? status = null,Object? paymentStatus = freezed,Object? expiresAt = freezed,Object? currentPeriodEnd = freezed,Object? isInGracePeriod = null,Object? assignedBy = null,Object? maxCollections = null,Object? maxMembersPerCollection = null,Object? storageLimitMb = null,Object? aiCallsPerMonth = null,}) {
  return _then(_UserSubscriptionDetail(
tierSlug: null == tierSlug ? _self.tierSlug : tierSlug // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,paymentStatus: freezed == paymentStatus ? _self.paymentStatus : paymentStatus // ignore: cast_nullable_to_non_nullable
as String?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,currentPeriodEnd: freezed == currentPeriodEnd ? _self.currentPeriodEnd : currentPeriodEnd // ignore: cast_nullable_to_non_nullable
as DateTime?,isInGracePeriod: null == isInGracePeriod ? _self.isInGracePeriod : isInGracePeriod // ignore: cast_nullable_to_non_nullable
as bool,assignedBy: null == assignedBy ? _self.assignedBy : assignedBy // ignore: cast_nullable_to_non_nullable
as String,maxCollections: null == maxCollections ? _self.maxCollections : maxCollections // ignore: cast_nullable_to_non_nullable
as int,maxMembersPerCollection: null == maxMembersPerCollection ? _self.maxMembersPerCollection : maxMembersPerCollection // ignore: cast_nullable_to_non_nullable
as int,storageLimitMb: null == storageLimitMb ? _self.storageLimitMb : storageLimitMb // ignore: cast_nullable_to_non_nullable
as int,aiCallsPerMonth: null == aiCallsPerMonth ? _self.aiCallsPerMonth : aiCallsPerMonth // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$UserUsage {

 int get collectionCount; int get storageUsedMb; int get aiCallsThisPeriod;
/// Create a copy of UserUsage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserUsageCopyWith<UserUsage> get copyWith => _$UserUsageCopyWithImpl<UserUsage>(this as UserUsage, _$identity);

  /// Serializes this UserUsage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserUsage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserUsage&&(identical(other.collectionCount, _this.collectionCount) || other.collectionCount == _this.collectionCount)&&(identical(other.storageUsedMb, _this.storageUsedMb) || other.storageUsedMb == _this.storageUsedMb)&&(identical(other.aiCallsThisPeriod, _this.aiCallsThisPeriod) || other.aiCallsThisPeriod == _this.aiCallsThisPeriod));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserUsage;
  return Object.hash(runtimeType,_this.collectionCount,_this.storageUsedMb,_this.aiCallsThisPeriod);
}

@override
String toString() {
  final _this = this as UserUsage;
  return 'UserUsage(collectionCount: ${_this.collectionCount}, storageUsedMb: ${_this.storageUsedMb}, aiCallsThisPeriod: ${_this.aiCallsThisPeriod})';
}


}

/// @nodoc
abstract mixin class $UserUsageCopyWith<$Res>  {
  factory $UserUsageCopyWith(UserUsage value, $Res Function(UserUsage) _then) = _$UserUsageCopyWithImpl;
@useResult
$Res call({
 int collectionCount, int storageUsedMb, int aiCallsThisPeriod
});




}
/// @nodoc
class _$UserUsageCopyWithImpl<$Res>
    implements $UserUsageCopyWith<$Res> {
  _$UserUsageCopyWithImpl(this._self, this._then);

  final UserUsage _self;
  final $Res Function(UserUsage) _then;

/// Create a copy of UserUsage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? collectionCount = null,Object? storageUsedMb = null,Object? aiCallsThisPeriod = null,}) {
  return _then(UserUsage(
collectionCount: null == collectionCount ? _self.collectionCount : collectionCount // ignore: cast_nullable_to_non_nullable
as int,storageUsedMb: null == storageUsedMb ? _self.storageUsedMb : storageUsedMb // ignore: cast_nullable_to_non_nullable
as int,aiCallsThisPeriod: null == aiCallsThisPeriod ? _self.aiCallsThisPeriod : aiCallsThisPeriod // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [UserUsage].
extension UserUsagePatterns on UserUsage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserUsage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserUsage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserUsage value)  $default,){
final _that = this;
switch (_that) {
case _UserUsage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserUsage value)?  $default,){
final _that = this;
switch (_that) {
case _UserUsage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int collectionCount,  int storageUsedMb,  int aiCallsThisPeriod)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserUsage() when $default != null:
return $default(_that.collectionCount,_that.storageUsedMb,_that.aiCallsThisPeriod);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int collectionCount,  int storageUsedMb,  int aiCallsThisPeriod)  $default,) {final _that = this;
switch (_that) {
case _UserUsage():
return $default(_that.collectionCount,_that.storageUsedMb,_that.aiCallsThisPeriod);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int collectionCount,  int storageUsedMb,  int aiCallsThisPeriod)?  $default,) {final _that = this;
switch (_that) {
case _UserUsage() when $default != null:
return $default(_that.collectionCount,_that.storageUsedMb,_that.aiCallsThisPeriod);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserUsage implements UserUsage {
  const _UserUsage({this.collectionCount = 0, this.storageUsedMb = 0, this.aiCallsThisPeriod = 0});
  factory _UserUsage.fromJson(Map<String, dynamic> json) => _$UserUsageFromJson(json);

@override@JsonKey() final  int collectionCount;
@override@JsonKey() final  int storageUsedMb;
@override@JsonKey() final  int aiCallsThisPeriod;

/// Create a copy of UserUsage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserUsageCopyWith<_UserUsage> get copyWith => __$UserUsageCopyWithImpl<_UserUsage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserUsageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserUsage&&(identical(other.collectionCount, collectionCount) || other.collectionCount == collectionCount)&&(identical(other.storageUsedMb, storageUsedMb) || other.storageUsedMb == storageUsedMb)&&(identical(other.aiCallsThisPeriod, aiCallsThisPeriod) || other.aiCallsThisPeriod == aiCallsThisPeriod));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,collectionCount,storageUsedMb,aiCallsThisPeriod);
}

@override
String toString() {
    return 'UserUsage(collectionCount: $collectionCount, storageUsedMb: $storageUsedMb, aiCallsThisPeriod: $aiCallsThisPeriod)';
}


}

/// @nodoc
abstract mixin class _$UserUsageCopyWith<$Res> implements $UserUsageCopyWith<$Res> {
  factory _$UserUsageCopyWith(_UserUsage value, $Res Function(_UserUsage) _then) = __$UserUsageCopyWithImpl;
@override @useResult
$Res call({
 int collectionCount, int storageUsedMb, int aiCallsThisPeriod
});




}
/// @nodoc
class __$UserUsageCopyWithImpl<$Res>
    implements _$UserUsageCopyWith<$Res> {
  __$UserUsageCopyWithImpl(this._self, this._then);

  final _UserUsage _self;
  final $Res Function(_UserUsage) _then;

/// Create a copy of UserUsage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? collectionCount = null,Object? storageUsedMb = null,Object? aiCallsThisPeriod = null,}) {
  return _then(_UserUsage(
collectionCount: null == collectionCount ? _self.collectionCount : collectionCount // ignore: cast_nullable_to_non_nullable
as int,storageUsedMb: null == storageUsedMb ? _self.storageUsedMb : storageUsedMb // ignore: cast_nullable_to_non_nullable
as int,aiCallsThisPeriod: null == aiCallsThisPeriod ? _self.aiCallsThisPeriod : aiCallsThisPeriod // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$TrashItem {

 String get id; String get name;@JsonKey(name: 'itemType') String get type; DateTime get deletedAt; DateTime? get expiresAt;@JsonKey(readValue: _locationName) String? get locationName;
/// Create a copy of TrashItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrashItemCopyWith<TrashItem> get copyWith => _$TrashItemCopyWithImpl<TrashItem>(this as TrashItem, _$identity);

  /// Serializes this TrashItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TrashItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrashItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.deletedAt, _this.deletedAt) || other.deletedAt == _this.deletedAt)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt)&&(identical(other.locationName, _this.locationName) || other.locationName == _this.locationName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TrashItem;
  return Object.hash(runtimeType,_this.id,_this.name,_this.type,_this.deletedAt,_this.expiresAt,_this.locationName);
}

@override
String toString() {
  final _this = this as TrashItem;
  return 'TrashItem(id: ${_this.id}, name: ${_this.name}, type: ${_this.type}, deletedAt: ${_this.deletedAt}, expiresAt: ${_this.expiresAt}, locationName: ${_this.locationName})';
}


}

/// @nodoc
abstract mixin class $TrashItemCopyWith<$Res>  {
  factory $TrashItemCopyWith(TrashItem value, $Res Function(TrashItem) _then) = _$TrashItemCopyWithImpl;
@useResult
$Res call({
 String id, String name,@JsonKey(name: 'itemType') String type, DateTime deletedAt, DateTime? expiresAt,@JsonKey(readValue: _locationName) String? locationName
});




}
/// @nodoc
class _$TrashItemCopyWithImpl<$Res>
    implements $TrashItemCopyWith<$Res> {
  _$TrashItemCopyWithImpl(this._self, this._then);

  final TrashItem _self;
  final $Res Function(TrashItem) _then;

/// Create a copy of TrashItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? type = null,Object? deletedAt = null,Object? expiresAt = freezed,Object? locationName = freezed,}) {
  return _then(TrashItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,deletedAt: null == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,locationName: freezed == locationName ? _self.locationName : locationName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TrashItem].
extension TrashItemPatterns on TrashItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrashItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrashItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrashItem value)  $default,){
final _that = this;
switch (_that) {
case _TrashItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrashItem value)?  $default,){
final _that = this;
switch (_that) {
case _TrashItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(name: 'itemType')  String type,  DateTime deletedAt,  DateTime? expiresAt, @JsonKey(readValue: _locationName)  String? locationName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrashItem() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.deletedAt,_that.expiresAt,_that.locationName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(name: 'itemType')  String type,  DateTime deletedAt,  DateTime? expiresAt, @JsonKey(readValue: _locationName)  String? locationName)  $default,) {final _that = this;
switch (_that) {
case _TrashItem():
return $default(_that.id,_that.name,_that.type,_that.deletedAt,_that.expiresAt,_that.locationName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @JsonKey(name: 'itemType')  String type,  DateTime deletedAt,  DateTime? expiresAt, @JsonKey(readValue: _locationName)  String? locationName)?  $default,) {final _that = this;
switch (_that) {
case _TrashItem() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.deletedAt,_that.expiresAt,_that.locationName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TrashItem implements TrashItem {
  const _TrashItem({required this.id, required this.name, @JsonKey(name: 'itemType') this.type = '', required this.deletedAt, this.expiresAt, @JsonKey(readValue: _locationName) this.locationName});
  factory _TrashItem.fromJson(Map<String, dynamic> json) => _$TrashItemFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey(name: 'itemType') final  String type;
@override final  DateTime deletedAt;
@override final  DateTime? expiresAt;
@override@JsonKey(readValue: _locationName) final  String? locationName;

/// Create a copy of TrashItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrashItemCopyWith<_TrashItem> get copyWith => __$TrashItemCopyWithImpl<_TrashItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrashItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrashItem&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.locationName, locationName) || other.locationName == locationName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,type,deletedAt,expiresAt,locationName);
}

@override
String toString() {
    return 'TrashItem(id: $id, name: $name, type: $type, deletedAt: $deletedAt, expiresAt: $expiresAt, locationName: $locationName)';
}


}

/// @nodoc
abstract mixin class _$TrashItemCopyWith<$Res> implements $TrashItemCopyWith<$Res> {
  factory _$TrashItemCopyWith(_TrashItem value, $Res Function(_TrashItem) _then) = __$TrashItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@JsonKey(name: 'itemType') String type, DateTime deletedAt, DateTime? expiresAt,@JsonKey(readValue: _locationName) String? locationName
});




}
/// @nodoc
class __$TrashItemCopyWithImpl<$Res>
    implements _$TrashItemCopyWith<$Res> {
  __$TrashItemCopyWithImpl(this._self, this._then);

  final _TrashItem _self;
  final $Res Function(_TrashItem) _then;

/// Create a copy of TrashItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? type = null,Object? deletedAt = null,Object? expiresAt = freezed,Object? locationName = freezed,}) {
  return _then(_TrashItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,deletedAt: null == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,locationName: freezed == locationName ? _self.locationName : locationName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CreateShareRequest {

@JsonKey(toJson: _utcIso) DateTime? get expiresAt; String? get locationId; List<String>? get tagIds; String? get scope;
/// Create a copy of CreateShareRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateShareRequestCopyWith<CreateShareRequest> get copyWith => _$CreateShareRequestCopyWithImpl<CreateShareRequest>(this as CreateShareRequest, _$identity);

  /// Serializes this CreateShareRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreateShareRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateShareRequest&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt)&&(identical(other.locationId, _this.locationId) || other.locationId == _this.locationId)&&const DeepCollectionEquality().equals(other.tagIds, _this.tagIds)&&(identical(other.scope, _this.scope) || other.scope == _this.scope));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateShareRequest;
  return Object.hash(runtimeType,_this.expiresAt,_this.locationId,const DeepCollectionEquality().hash(_this.tagIds),_this.scope);
}

@override
String toString() {
  final _this = this as CreateShareRequest;
  return 'CreateShareRequest(expiresAt: ${_this.expiresAt}, locationId: ${_this.locationId}, tagIds: ${_this.tagIds}, scope: ${_this.scope})';
}


}

/// @nodoc
abstract mixin class $CreateShareRequestCopyWith<$Res>  {
  factory $CreateShareRequestCopyWith(CreateShareRequest value, $Res Function(CreateShareRequest) _then) = _$CreateShareRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(toJson: _utcIso) DateTime? expiresAt, String? locationId, List<String>? tagIds, String? scope
});




}
/// @nodoc
class _$CreateShareRequestCopyWithImpl<$Res>
    implements $CreateShareRequestCopyWith<$Res> {
  _$CreateShareRequestCopyWithImpl(this._self, this._then);

  final CreateShareRequest _self;
  final $Res Function(CreateShareRequest) _then;

/// Create a copy of CreateShareRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? expiresAt = freezed,Object? locationId = freezed,Object? tagIds = freezed,Object? scope = freezed,}) {
  return _then(CreateShareRequest(
expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,tagIds: freezed == tagIds ? _self.tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as List<String>?,scope: freezed == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateShareRequest].
extension CreateShareRequestPatterns on CreateShareRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateShareRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateShareRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateShareRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateShareRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateShareRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateShareRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(toJson: _utcIso)  DateTime? expiresAt,  String? locationId,  List<String>? tagIds,  String? scope)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateShareRequest() when $default != null:
return $default(_that.expiresAt,_that.locationId,_that.tagIds,_that.scope);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(toJson: _utcIso)  DateTime? expiresAt,  String? locationId,  List<String>? tagIds,  String? scope)  $default,) {final _that = this;
switch (_that) {
case _CreateShareRequest():
return $default(_that.expiresAt,_that.locationId,_that.tagIds,_that.scope);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(toJson: _utcIso)  DateTime? expiresAt,  String? locationId,  List<String>? tagIds,  String? scope)?  $default,) {final _that = this;
switch (_that) {
case _CreateShareRequest() when $default != null:
return $default(_that.expiresAt,_that.locationId,_that.tagIds,_that.scope);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateShareRequest implements CreateShareRequest {
  const _CreateShareRequest({@JsonKey(toJson: _utcIso) this.expiresAt, this.locationId,  List<String>? tagIds, this.scope}): _tagIds = tagIds;
  factory _CreateShareRequest.fromJson(Map<String, dynamic> json) => _$CreateShareRequestFromJson(json);

@override@JsonKey(toJson: _utcIso) final  DateTime? expiresAt;
@override final  String? locationId;
 final  List<String>? _tagIds;
@override List<String>? get tagIds {
  final value = _tagIds;
  if (value == null) return null;
  if (_tagIds is EqualUnmodifiableListView) return _tagIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? scope;

/// Create a copy of CreateShareRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateShareRequestCopyWith<_CreateShareRequest> get copyWith => __$CreateShareRequestCopyWithImpl<_CreateShareRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateShareRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateShareRequest&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.locationId, locationId) || other.locationId == locationId)&&const DeepCollectionEquality().equals(other.tagIds, _tagIds)&&(identical(other.scope, scope) || other.scope == scope));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,expiresAt,locationId,const DeepCollectionEquality().hash(_tagIds),scope);
}

@override
String toString() {
    return 'CreateShareRequest(expiresAt: $expiresAt, locationId: $locationId, tagIds: $tagIds, scope: $scope)';
}


}

/// @nodoc
abstract mixin class _$CreateShareRequestCopyWith<$Res> implements $CreateShareRequestCopyWith<$Res> {
  factory _$CreateShareRequestCopyWith(_CreateShareRequest value, $Res Function(_CreateShareRequest) _then) = __$CreateShareRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(toJson: _utcIso) DateTime? expiresAt, String? locationId, List<String>? tagIds, String? scope
});




}
/// @nodoc
class __$CreateShareRequestCopyWithImpl<$Res>
    implements _$CreateShareRequestCopyWith<$Res> {
  __$CreateShareRequestCopyWithImpl(this._self, this._then);

  final _CreateShareRequest _self;
  final $Res Function(_CreateShareRequest) _then;

/// Create a copy of CreateShareRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? expiresAt = freezed,Object? locationId = freezed,Object? tagIds = freezed,Object? scope = freezed,}) {
  return _then(_CreateShareRequest(
expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,tagIds: freezed == tagIds ? _self._tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as List<String>?,scope: freezed == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ApiKey {

 String get id; String get name;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'last_used_at') DateTime? get lastUsedAt;@JsonKey(name: 'expires_at') DateTime? get expiresAt;@JsonKey(name: 'key_prefix') String get keyPrefix;@JsonKey(name: 'raw_key') String? get value;
/// Create a copy of ApiKey
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApiKeyCopyWith<ApiKey> get copyWith => _$ApiKeyCopyWithImpl<ApiKey>(this as ApiKey, _$identity);

  /// Serializes this ApiKey to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ApiKey;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApiKey&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.lastUsedAt, _this.lastUsedAt) || other.lastUsedAt == _this.lastUsedAt)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt)&&(identical(other.keyPrefix, _this.keyPrefix) || other.keyPrefix == _this.keyPrefix)&&(identical(other.value, _this.value) || other.value == _this.value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ApiKey;
  return Object.hash(runtimeType,_this.id,_this.name,_this.createdAt,_this.lastUsedAt,_this.expiresAt,_this.keyPrefix,_this.value);
}

@override
String toString() {
  final _this = this as ApiKey;
  return 'ApiKey(id: ${_this.id}, name: ${_this.name}, createdAt: ${_this.createdAt}, lastUsedAt: ${_this.lastUsedAt}, expiresAt: ${_this.expiresAt}, keyPrefix: ${_this.keyPrefix}, value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $ApiKeyCopyWith<$Res>  {
  factory $ApiKeyCopyWith(ApiKey value, $Res Function(ApiKey) _then) = _$ApiKeyCopyWithImpl;
@useResult
$Res call({
 String id, String name,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'last_used_at') DateTime? lastUsedAt,@JsonKey(name: 'expires_at') DateTime? expiresAt,@JsonKey(name: 'key_prefix') String keyPrefix,@JsonKey(name: 'raw_key') String? value
});




}
/// @nodoc
class _$ApiKeyCopyWithImpl<$Res>
    implements $ApiKeyCopyWith<$Res> {
  _$ApiKeyCopyWithImpl(this._self, this._then);

  final ApiKey _self;
  final $Res Function(ApiKey) _then;

/// Create a copy of ApiKey
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? createdAt = null,Object? lastUsedAt = freezed,Object? expiresAt = freezed,Object? keyPrefix = null,Object? value = freezed,}) {
  return _then(ApiKey(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastUsedAt: freezed == lastUsedAt ? _self.lastUsedAt : lastUsedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,keyPrefix: null == keyPrefix ? _self.keyPrefix : keyPrefix // ignore: cast_nullable_to_non_nullable
as String,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ApiKey].
extension ApiKeyPatterns on ApiKey {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApiKey value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApiKey() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApiKey value)  $default,){
final _that = this;
switch (_that) {
case _ApiKey():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApiKey value)?  $default,){
final _that = this;
switch (_that) {
case _ApiKey() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'last_used_at')  DateTime? lastUsedAt, @JsonKey(name: 'expires_at')  DateTime? expiresAt, @JsonKey(name: 'key_prefix')  String keyPrefix, @JsonKey(name: 'raw_key')  String? value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApiKey() when $default != null:
return $default(_that.id,_that.name,_that.createdAt,_that.lastUsedAt,_that.expiresAt,_that.keyPrefix,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'last_used_at')  DateTime? lastUsedAt, @JsonKey(name: 'expires_at')  DateTime? expiresAt, @JsonKey(name: 'key_prefix')  String keyPrefix, @JsonKey(name: 'raw_key')  String? value)  $default,) {final _that = this;
switch (_that) {
case _ApiKey():
return $default(_that.id,_that.name,_that.createdAt,_that.lastUsedAt,_that.expiresAt,_that.keyPrefix,_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'last_used_at')  DateTime? lastUsedAt, @JsonKey(name: 'expires_at')  DateTime? expiresAt, @JsonKey(name: 'key_prefix')  String keyPrefix, @JsonKey(name: 'raw_key')  String? value)?  $default,) {final _that = this;
switch (_that) {
case _ApiKey() when $default != null:
return $default(_that.id,_that.name,_that.createdAt,_that.lastUsedAt,_that.expiresAt,_that.keyPrefix,_that.value);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApiKey extends ApiKey {
  const _ApiKey({required this.id, required this.name, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'last_used_at') this.lastUsedAt, @JsonKey(name: 'expires_at') this.expiresAt, @JsonKey(name: 'key_prefix') this.keyPrefix = '', @JsonKey(name: 'raw_key') this.value}): super._();
  factory _ApiKey.fromJson(Map<String, dynamic> json) => _$ApiKeyFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'last_used_at') final  DateTime? lastUsedAt;
@override@JsonKey(name: 'expires_at') final  DateTime? expiresAt;
@override@JsonKey(name: 'key_prefix') final  String keyPrefix;
@override@JsonKey(name: 'raw_key') final  String? value;

/// Create a copy of ApiKey
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApiKeyCopyWith<_ApiKey> get copyWith => __$ApiKeyCopyWithImpl<_ApiKey>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApiKeyToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApiKey&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.lastUsedAt, lastUsedAt) || other.lastUsedAt == lastUsedAt)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.keyPrefix, keyPrefix) || other.keyPrefix == keyPrefix)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,createdAt,lastUsedAt,expiresAt,keyPrefix,value);
}

@override
String toString() {
    return 'ApiKey(id: $id, name: $name, createdAt: $createdAt, lastUsedAt: $lastUsedAt, expiresAt: $expiresAt, keyPrefix: $keyPrefix, value: $value)';
}


}

/// @nodoc
abstract mixin class _$ApiKeyCopyWith<$Res> implements $ApiKeyCopyWith<$Res> {
  factory _$ApiKeyCopyWith(_ApiKey value, $Res Function(_ApiKey) _then) = __$ApiKeyCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'last_used_at') DateTime? lastUsedAt,@JsonKey(name: 'expires_at') DateTime? expiresAt,@JsonKey(name: 'key_prefix') String keyPrefix,@JsonKey(name: 'raw_key') String? value
});




}
/// @nodoc
class __$ApiKeyCopyWithImpl<$Res>
    implements _$ApiKeyCopyWith<$Res> {
  __$ApiKeyCopyWithImpl(this._self, this._then);

  final _ApiKey _self;
  final $Res Function(_ApiKey) _then;

/// Create a copy of ApiKey
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? createdAt = null,Object? lastUsedAt = freezed,Object? expiresAt = freezed,Object? keyPrefix = null,Object? value = freezed,}) {
  return _then(_ApiKey(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastUsedAt: freezed == lastUsedAt ? _self.lastUsedAt : lastUsedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,keyPrefix: null == keyPrefix ? _self.keyPrefix : keyPrefix // ignore: cast_nullable_to_non_nullable
as String,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BillingEntry {

 String get id; String get description; int? get amount; String? get currency; String get status; DateTime get paidAt;
/// Create a copy of BillingEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BillingEntryCopyWith<BillingEntry> get copyWith => _$BillingEntryCopyWithImpl<BillingEntry>(this as BillingEntry, _$identity);

  /// Serializes this BillingEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BillingEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BillingEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.paidAt, _this.paidAt) || other.paidAt == _this.paidAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BillingEntry;
  return Object.hash(runtimeType,_this.id,_this.description,_this.amount,_this.currency,_this.status,_this.paidAt);
}

@override
String toString() {
  final _this = this as BillingEntry;
  return 'BillingEntry(id: ${_this.id}, description: ${_this.description}, amount: ${_this.amount}, currency: ${_this.currency}, status: ${_this.status}, paidAt: ${_this.paidAt})';
}


}

/// @nodoc
abstract mixin class $BillingEntryCopyWith<$Res>  {
  factory $BillingEntryCopyWith(BillingEntry value, $Res Function(BillingEntry) _then) = _$BillingEntryCopyWithImpl;
@useResult
$Res call({
 String id, String description, int? amount, String? currency, String status, DateTime paidAt
});




}
/// @nodoc
class _$BillingEntryCopyWithImpl<$Res>
    implements $BillingEntryCopyWith<$Res> {
  _$BillingEntryCopyWithImpl(this._self, this._then);

  final BillingEntry _self;
  final $Res Function(BillingEntry) _then;

/// Create a copy of BillingEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? description = null,Object? amount = freezed,Object? currency = freezed,Object? status = null,Object? paidAt = null,}) {
  return _then(BillingEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,paidAt: null == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [BillingEntry].
extension BillingEntryPatterns on BillingEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BillingEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BillingEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BillingEntry value)  $default,){
final _that = this;
switch (_that) {
case _BillingEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BillingEntry value)?  $default,){
final _that = this;
switch (_that) {
case _BillingEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String description,  int? amount,  String? currency,  String status,  DateTime paidAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BillingEntry() when $default != null:
return $default(_that.id,_that.description,_that.amount,_that.currency,_that.status,_that.paidAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String description,  int? amount,  String? currency,  String status,  DateTime paidAt)  $default,) {final _that = this;
switch (_that) {
case _BillingEntry():
return $default(_that.id,_that.description,_that.amount,_that.currency,_that.status,_that.paidAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String description,  int? amount,  String? currency,  String status,  DateTime paidAt)?  $default,) {final _that = this;
switch (_that) {
case _BillingEntry() when $default != null:
return $default(_that.id,_that.description,_that.amount,_that.currency,_that.status,_that.paidAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BillingEntry implements BillingEntry {
  const _BillingEntry({required this.id, this.description = '', this.amount, this.currency, this.status = 'paid', required this.paidAt});
  factory _BillingEntry.fromJson(Map<String, dynamic> json) => _$BillingEntryFromJson(json);

@override final  String id;
@override@JsonKey() final  String description;
@override final  int? amount;
@override final  String? currency;
@override@JsonKey() final  String status;
@override final  DateTime paidAt;

/// Create a copy of BillingEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BillingEntryCopyWith<_BillingEntry> get copyWith => __$BillingEntryCopyWithImpl<_BillingEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BillingEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BillingEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.description, description) || other.description == description)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.status, status) || other.status == status)&&(identical(other.paidAt, paidAt) || other.paidAt == paidAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,description,amount,currency,status,paidAt);
}

@override
String toString() {
    return 'BillingEntry(id: $id, description: $description, amount: $amount, currency: $currency, status: $status, paidAt: $paidAt)';
}


}

/// @nodoc
abstract mixin class _$BillingEntryCopyWith<$Res> implements $BillingEntryCopyWith<$Res> {
  factory _$BillingEntryCopyWith(_BillingEntry value, $Res Function(_BillingEntry) _then) = __$BillingEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, String description, int? amount, String? currency, String status, DateTime paidAt
});




}
/// @nodoc
class __$BillingEntryCopyWithImpl<$Res>
    implements _$BillingEntryCopyWith<$Res> {
  __$BillingEntryCopyWithImpl(this._self, this._then);

  final _BillingEntry _self;
  final $Res Function(_BillingEntry) _then;

/// Create a copy of BillingEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? description = null,Object? amount = freezed,Object? currency = freezed,Object? status = null,Object? paidAt = null,}) {
  return _then(_BillingEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,paidAt: null == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
