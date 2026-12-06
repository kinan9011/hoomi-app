// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdminUser {

 String get id; String get name; String get email; bool get isBlocked; bool get isSuperuser; bool get has2fa; DateTime? get joinedAt; List<AdminUserMembership> get memberships;
/// Create a copy of AdminUser
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminUserCopyWith<AdminUser> get copyWith => _$AdminUserCopyWithImpl<AdminUser>(this as AdminUser, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AdminUser;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminUser&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.isBlocked, _this.isBlocked) || other.isBlocked == _this.isBlocked)&&(identical(other.isSuperuser, _this.isSuperuser) || other.isSuperuser == _this.isSuperuser)&&(identical(other.has2fa, _this.has2fa) || other.has2fa == _this.has2fa)&&(identical(other.joinedAt, _this.joinedAt) || other.joinedAt == _this.joinedAt)&&const DeepCollectionEquality().equals(other.memberships, _this.memberships));
}


@override
int get hashCode {
  final _this = this as AdminUser;
  return Object.hash(runtimeType,_this.id,_this.name,_this.email,_this.isBlocked,_this.isSuperuser,_this.has2fa,_this.joinedAt,const DeepCollectionEquality().hash(_this.memberships));
}

@override
String toString() {
  final _this = this as AdminUser;
  return 'AdminUser(id: ${_this.id}, name: ${_this.name}, email: ${_this.email}, isBlocked: ${_this.isBlocked}, isSuperuser: ${_this.isSuperuser}, has2fa: ${_this.has2fa}, joinedAt: ${_this.joinedAt}, memberships: ${_this.memberships})';
}


}

/// @nodoc
abstract mixin class $AdminUserCopyWith<$Res>  {
  factory $AdminUserCopyWith(AdminUser value, $Res Function(AdminUser) _then) = _$AdminUserCopyWithImpl;
@useResult
$Res call({
 String id, String name, String email, bool isBlocked, bool isSuperuser, bool has2fa, DateTime? joinedAt, List<AdminUserMembership> memberships
});




}
/// @nodoc
class _$AdminUserCopyWithImpl<$Res>
    implements $AdminUserCopyWith<$Res> {
  _$AdminUserCopyWithImpl(this._self, this._then);

  final AdminUser _self;
  final $Res Function(AdminUser) _then;

/// Create a copy of AdminUser
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? email = null,Object? isBlocked = null,Object? isSuperuser = null,Object? has2fa = null,Object? joinedAt = freezed,Object? memberships = null,}) {
  return _then(AdminUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,isBlocked: null == isBlocked ? _self.isBlocked : isBlocked // ignore: cast_nullable_to_non_nullable
as bool,isSuperuser: null == isSuperuser ? _self.isSuperuser : isSuperuser // ignore: cast_nullable_to_non_nullable
as bool,has2fa: null == has2fa ? _self.has2fa : has2fa // ignore: cast_nullable_to_non_nullable
as bool,joinedAt: freezed == joinedAt ? _self.joinedAt : joinedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,memberships: null == memberships ? _self.memberships : memberships // ignore: cast_nullable_to_non_nullable
as List<AdminUserMembership>,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminUser].
extension AdminUserPatterns on AdminUser {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminUser value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminUser() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminUser value)  $default,){
final _that = this;
switch (_that) {
case _AdminUser():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminUser value)?  $default,){
final _that = this;
switch (_that) {
case _AdminUser() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String email,  bool isBlocked,  bool isSuperuser,  bool has2fa,  DateTime? joinedAt,  List<AdminUserMembership> memberships)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminUser() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.isBlocked,_that.isSuperuser,_that.has2fa,_that.joinedAt,_that.memberships);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String email,  bool isBlocked,  bool isSuperuser,  bool has2fa,  DateTime? joinedAt,  List<AdminUserMembership> memberships)  $default,) {final _that = this;
switch (_that) {
case _AdminUser():
return $default(_that.id,_that.name,_that.email,_that.isBlocked,_that.isSuperuser,_that.has2fa,_that.joinedAt,_that.memberships);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String email,  bool isBlocked,  bool isSuperuser,  bool has2fa,  DateTime? joinedAt,  List<AdminUserMembership> memberships)?  $default,) {final _that = this;
switch (_that) {
case _AdminUser() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.isBlocked,_that.isSuperuser,_that.has2fa,_that.joinedAt,_that.memberships);case _:
  return null;

}
}

}

/// @nodoc


class _AdminUser implements AdminUser {
  const _AdminUser({required this.id, required this.name, required this.email, this.isBlocked = false, this.isSuperuser = false, this.has2fa = false, this.joinedAt,  List<AdminUserMembership> memberships = const []}): _memberships = memberships;
  

@override final  String id;
@override final  String name;
@override final  String email;
@override@JsonKey() final  bool isBlocked;
@override@JsonKey() final  bool isSuperuser;
@override@JsonKey() final  bool has2fa;
@override final  DateTime? joinedAt;
 final  List<AdminUserMembership> _memberships;
@override@JsonKey() List<AdminUserMembership> get memberships {
  if (_memberships is EqualUnmodifiableListView) return _memberships;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_memberships);
}


/// Create a copy of AdminUser
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminUserCopyWith<_AdminUser> get copyWith => __$AdminUserCopyWithImpl<_AdminUser>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminUser&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.isBlocked, isBlocked) || other.isBlocked == isBlocked)&&(identical(other.isSuperuser, isSuperuser) || other.isSuperuser == isSuperuser)&&(identical(other.has2fa, has2fa) || other.has2fa == has2fa)&&(identical(other.joinedAt, joinedAt) || other.joinedAt == joinedAt)&&const DeepCollectionEquality().equals(other.memberships, _memberships));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,email,isBlocked,isSuperuser,has2fa,joinedAt,const DeepCollectionEquality().hash(_memberships));
}

@override
String toString() {
    return 'AdminUser(id: $id, name: $name, email: $email, isBlocked: $isBlocked, isSuperuser: $isSuperuser, has2fa: $has2fa, joinedAt: $joinedAt, memberships: $memberships)';
}


}

/// @nodoc
abstract mixin class _$AdminUserCopyWith<$Res> implements $AdminUserCopyWith<$Res> {
  factory _$AdminUserCopyWith(_AdminUser value, $Res Function(_AdminUser) _then) = __$AdminUserCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String email, bool isBlocked, bool isSuperuser, bool has2fa, DateTime? joinedAt, List<AdminUserMembership> memberships
});




}
/// @nodoc
class __$AdminUserCopyWithImpl<$Res>
    implements _$AdminUserCopyWith<$Res> {
  __$AdminUserCopyWithImpl(this._self, this._then);

  final _AdminUser _self;
  final $Res Function(_AdminUser) _then;

/// Create a copy of AdminUser
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? email = null,Object? isBlocked = null,Object? isSuperuser = null,Object? has2fa = null,Object? joinedAt = freezed,Object? memberships = null,}) {
  return _then(_AdminUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,isBlocked: null == isBlocked ? _self.isBlocked : isBlocked // ignore: cast_nullable_to_non_nullable
as bool,isSuperuser: null == isSuperuser ? _self.isSuperuser : isSuperuser // ignore: cast_nullable_to_non_nullable
as bool,has2fa: null == has2fa ? _self.has2fa : has2fa // ignore: cast_nullable_to_non_nullable
as bool,joinedAt: freezed == joinedAt ? _self.joinedAt : joinedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,memberships: null == memberships ? _self._memberships : memberships // ignore: cast_nullable_to_non_nullable
as List<AdminUserMembership>,
  ));
}


}

/// @nodoc
mixin _$AdminUserMembership {

 String get groupId; String get groupName; String get roleId; String get roleName;
/// Create a copy of AdminUserMembership
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminUserMembershipCopyWith<AdminUserMembership> get copyWith => _$AdminUserMembershipCopyWithImpl<AdminUserMembership>(this as AdminUserMembership, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AdminUserMembership;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminUserMembership&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&(identical(other.groupName, _this.groupName) || other.groupName == _this.groupName)&&(identical(other.roleId, _this.roleId) || other.roleId == _this.roleId)&&(identical(other.roleName, _this.roleName) || other.roleName == _this.roleName));
}


@override
int get hashCode {
  final _this = this as AdminUserMembership;
  return Object.hash(runtimeType,_this.groupId,_this.groupName,_this.roleId,_this.roleName);
}

@override
String toString() {
  final _this = this as AdminUserMembership;
  return 'AdminUserMembership(groupId: ${_this.groupId}, groupName: ${_this.groupName}, roleId: ${_this.roleId}, roleName: ${_this.roleName})';
}


}

/// @nodoc
abstract mixin class $AdminUserMembershipCopyWith<$Res>  {
  factory $AdminUserMembershipCopyWith(AdminUserMembership value, $Res Function(AdminUserMembership) _then) = _$AdminUserMembershipCopyWithImpl;
@useResult
$Res call({
 String groupId, String groupName, String roleId, String roleName
});




}
/// @nodoc
class _$AdminUserMembershipCopyWithImpl<$Res>
    implements $AdminUserMembershipCopyWith<$Res> {
  _$AdminUserMembershipCopyWithImpl(this._self, this._then);

  final AdminUserMembership _self;
  final $Res Function(AdminUserMembership) _then;

/// Create a copy of AdminUserMembership
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? groupId = null,Object? groupName = null,Object? roleId = null,Object? roleName = null,}) {
  return _then(AdminUserMembership(
groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,groupName: null == groupName ? _self.groupName : groupName // ignore: cast_nullable_to_non_nullable
as String,roleId: null == roleId ? _self.roleId : roleId // ignore: cast_nullable_to_non_nullable
as String,roleName: null == roleName ? _self.roleName : roleName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminUserMembership].
extension AdminUserMembershipPatterns on AdminUserMembership {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminUserMembership value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminUserMembership() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminUserMembership value)  $default,){
final _that = this;
switch (_that) {
case _AdminUserMembership():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminUserMembership value)?  $default,){
final _that = this;
switch (_that) {
case _AdminUserMembership() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String groupId,  String groupName,  String roleId,  String roleName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminUserMembership() when $default != null:
return $default(_that.groupId,_that.groupName,_that.roleId,_that.roleName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String groupId,  String groupName,  String roleId,  String roleName)  $default,) {final _that = this;
switch (_that) {
case _AdminUserMembership():
return $default(_that.groupId,_that.groupName,_that.roleId,_that.roleName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String groupId,  String groupName,  String roleId,  String roleName)?  $default,) {final _that = this;
switch (_that) {
case _AdminUserMembership() when $default != null:
return $default(_that.groupId,_that.groupName,_that.roleId,_that.roleName);case _:
  return null;

}
}

}

/// @nodoc


class _AdminUserMembership implements AdminUserMembership {
  const _AdminUserMembership({required this.groupId, required this.groupName, required this.roleId, required this.roleName});
  

@override final  String groupId;
@override final  String groupName;
@override final  String roleId;
@override final  String roleName;

/// Create a copy of AdminUserMembership
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminUserMembershipCopyWith<_AdminUserMembership> get copyWith => __$AdminUserMembershipCopyWithImpl<_AdminUserMembership>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminUserMembership&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.groupName, groupName) || other.groupName == groupName)&&(identical(other.roleId, roleId) || other.roleId == roleId)&&(identical(other.roleName, roleName) || other.roleName == roleName));
}


@override
int get hashCode {
    return Object.hash(runtimeType,groupId,groupName,roleId,roleName);
}

@override
String toString() {
    return 'AdminUserMembership(groupId: $groupId, groupName: $groupName, roleId: $roleId, roleName: $roleName)';
}


}

/// @nodoc
abstract mixin class _$AdminUserMembershipCopyWith<$Res> implements $AdminUserMembershipCopyWith<$Res> {
  factory _$AdminUserMembershipCopyWith(_AdminUserMembership value, $Res Function(_AdminUserMembership) _then) = __$AdminUserMembershipCopyWithImpl;
@override @useResult
$Res call({
 String groupId, String groupName, String roleId, String roleName
});




}
/// @nodoc
class __$AdminUserMembershipCopyWithImpl<$Res>
    implements _$AdminUserMembershipCopyWith<$Res> {
  __$AdminUserMembershipCopyWithImpl(this._self, this._then);

  final _AdminUserMembership _self;
  final $Res Function(_AdminUserMembership) _then;

/// Create a copy of AdminUserMembership
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? groupId = null,Object? groupName = null,Object? roleId = null,Object? roleName = null,}) {
  return _then(_AdminUserMembership(
groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,groupName: null == groupName ? _self.groupName : groupName // ignore: cast_nullable_to_non_nullable
as String,roleId: null == roleId ? _self.roleId : roleId // ignore: cast_nullable_to_non_nullable
as String,roleName: null == roleName ? _self.roleName : roleName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$UnblockRequest {

 String get id; String get userId; String get userName; String get userEmail; String get message; String get status; String? get adminReason; DateTime get createdAt;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnblockRequest&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.userName, _this.userName) || other.userName == _this.userName)&&(identical(other.userEmail, _this.userEmail) || other.userEmail == _this.userEmail)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.adminReason, _this.adminReason) || other.adminReason == _this.adminReason)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UnblockRequest;
  return Object.hash(runtimeType,_this.id,_this.userId,_this.userName,_this.userEmail,_this.message,_this.status,_this.adminReason,_this.createdAt);
}

@override
String toString() {
  final _this = this as UnblockRequest;
  return 'UnblockRequest(id: ${_this.id}, userId: ${_this.userId}, userName: ${_this.userName}, userEmail: ${_this.userEmail}, message: ${_this.message}, status: ${_this.status}, adminReason: ${_this.adminReason}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $UnblockRequestCopyWith<$Res>  {
  factory $UnblockRequestCopyWith(UnblockRequest value, $Res Function(UnblockRequest) _then) = _$UnblockRequestCopyWithImpl;
@useResult
$Res call({
 String id, String userId, String userName, String userEmail, String message, String status, String? adminReason, DateTime createdAt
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
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? userName = null,Object? userEmail = null,Object? message = null,Object? status = null,Object? adminReason = freezed,Object? createdAt = null,}) {
  return _then(UnblockRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,userEmail: null == userEmail ? _self.userEmail : userEmail // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,adminReason: freezed == adminReason ? _self.adminReason : adminReason // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String userId,  String userName,  String userEmail,  String message,  String status,  String? adminReason,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UnblockRequest() when $default != null:
return $default(_that.id,_that.userId,_that.userName,_that.userEmail,_that.message,_that.status,_that.adminReason,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String userId,  String userName,  String userEmail,  String message,  String status,  String? adminReason,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _UnblockRequest():
return $default(_that.id,_that.userId,_that.userName,_that.userEmail,_that.message,_that.status,_that.adminReason,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String userId,  String userName,  String userEmail,  String message,  String status,  String? adminReason,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _UnblockRequest() when $default != null:
return $default(_that.id,_that.userId,_that.userName,_that.userEmail,_that.message,_that.status,_that.adminReason,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UnblockRequest implements UnblockRequest {
  const _UnblockRequest({required this.id, this.userId = '', this.userName = '', this.userEmail = '', this.message = '', this.status = 'pending', this.adminReason, required this.createdAt});
  factory _UnblockRequest.fromJson(Map<String, dynamic> json) => _$UnblockRequestFromJson(json);

@override final  String id;
@override@JsonKey() final  String userId;
@override@JsonKey() final  String userName;
@override@JsonKey() final  String userEmail;
@override@JsonKey() final  String message;
@override@JsonKey() final  String status;
@override final  String? adminReason;
@override final  DateTime createdAt;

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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnblockRequest&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.userEmail, userEmail) || other.userEmail == userEmail)&&(identical(other.message, message) || other.message == message)&&(identical(other.status, status) || other.status == status)&&(identical(other.adminReason, adminReason) || other.adminReason == adminReason)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,userId,userName,userEmail,message,status,adminReason,createdAt);
}

@override
String toString() {
    return 'UnblockRequest(id: $id, userId: $userId, userName: $userName, userEmail: $userEmail, message: $message, status: $status, adminReason: $adminReason, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$UnblockRequestCopyWith<$Res> implements $UnblockRequestCopyWith<$Res> {
  factory _$UnblockRequestCopyWith(_UnblockRequest value, $Res Function(_UnblockRequest) _then) = __$UnblockRequestCopyWithImpl;
@override @useResult
$Res call({
 String id, String userId, String userName, String userEmail, String message, String status, String? adminReason, DateTime createdAt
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
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? userName = null,Object? userEmail = null,Object? message = null,Object? status = null,Object? adminReason = freezed,Object? createdAt = null,}) {
  return _then(_UnblockRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,userEmail: null == userEmail ? _self.userEmail : userEmail // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,adminReason: freezed == adminReason ? _self.adminReason : adminReason // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$AdminSubscriptionTier {

 String get id; String get name; String get slug; String get description; int get sortOrder; bool get isDefault; bool get isTrial; bool get isActive; int get maxCollections; int get maxMembersPerCollection; int get maxGuestsPerCollection; int get storageLimitMb; int get aiCallsPerMonth; int get apiRequestsPerMinute; int get apiRequestsPerHour; int get trialDurationDays; String get stripeLink; String? get billingInterval; int get priceCents; String get currency;
/// Create a copy of AdminSubscriptionTier
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminSubscriptionTierCopyWith<AdminSubscriptionTier> get copyWith => _$AdminSubscriptionTierCopyWithImpl<AdminSubscriptionTier>(this as AdminSubscriptionTier, _$identity);

  /// Serializes this AdminSubscriptionTier to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AdminSubscriptionTier;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminSubscriptionTier&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.sortOrder, _this.sortOrder) || other.sortOrder == _this.sortOrder)&&(identical(other.isDefault, _this.isDefault) || other.isDefault == _this.isDefault)&&(identical(other.isTrial, _this.isTrial) || other.isTrial == _this.isTrial)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive)&&(identical(other.maxCollections, _this.maxCollections) || other.maxCollections == _this.maxCollections)&&(identical(other.maxMembersPerCollection, _this.maxMembersPerCollection) || other.maxMembersPerCollection == _this.maxMembersPerCollection)&&(identical(other.maxGuestsPerCollection, _this.maxGuestsPerCollection) || other.maxGuestsPerCollection == _this.maxGuestsPerCollection)&&(identical(other.storageLimitMb, _this.storageLimitMb) || other.storageLimitMb == _this.storageLimitMb)&&(identical(other.aiCallsPerMonth, _this.aiCallsPerMonth) || other.aiCallsPerMonth == _this.aiCallsPerMonth)&&(identical(other.apiRequestsPerMinute, _this.apiRequestsPerMinute) || other.apiRequestsPerMinute == _this.apiRequestsPerMinute)&&(identical(other.apiRequestsPerHour, _this.apiRequestsPerHour) || other.apiRequestsPerHour == _this.apiRequestsPerHour)&&(identical(other.trialDurationDays, _this.trialDurationDays) || other.trialDurationDays == _this.trialDurationDays)&&(identical(other.stripeLink, _this.stripeLink) || other.stripeLink == _this.stripeLink)&&(identical(other.billingInterval, _this.billingInterval) || other.billingInterval == _this.billingInterval)&&(identical(other.priceCents, _this.priceCents) || other.priceCents == _this.priceCents)&&(identical(other.currency, _this.currency) || other.currency == _this.currency));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AdminSubscriptionTier;
  return Object.hashAll([runtimeType,_this.id,_this.name,_this.slug,_this.description,_this.sortOrder,_this.isDefault,_this.isTrial,_this.isActive,_this.maxCollections,_this.maxMembersPerCollection,_this.maxGuestsPerCollection,_this.storageLimitMb,_this.aiCallsPerMonth,_this.apiRequestsPerMinute,_this.apiRequestsPerHour,_this.trialDurationDays,_this.stripeLink,_this.billingInterval,_this.priceCents,_this.currency]);
}

@override
String toString() {
  final _this = this as AdminSubscriptionTier;
  return 'AdminSubscriptionTier(id: ${_this.id}, name: ${_this.name}, slug: ${_this.slug}, description: ${_this.description}, sortOrder: ${_this.sortOrder}, isDefault: ${_this.isDefault}, isTrial: ${_this.isTrial}, isActive: ${_this.isActive}, maxCollections: ${_this.maxCollections}, maxMembersPerCollection: ${_this.maxMembersPerCollection}, maxGuestsPerCollection: ${_this.maxGuestsPerCollection}, storageLimitMb: ${_this.storageLimitMb}, aiCallsPerMonth: ${_this.aiCallsPerMonth}, apiRequestsPerMinute: ${_this.apiRequestsPerMinute}, apiRequestsPerHour: ${_this.apiRequestsPerHour}, trialDurationDays: ${_this.trialDurationDays}, stripeLink: ${_this.stripeLink}, billingInterval: ${_this.billingInterval}, priceCents: ${_this.priceCents}, currency: ${_this.currency})';
}


}

/// @nodoc
abstract mixin class $AdminSubscriptionTierCopyWith<$Res>  {
  factory $AdminSubscriptionTierCopyWith(AdminSubscriptionTier value, $Res Function(AdminSubscriptionTier) _then) = _$AdminSubscriptionTierCopyWithImpl;
@useResult
$Res call({
 String id, String name, String slug, String description, int sortOrder, bool isDefault, bool isTrial, bool isActive, int maxCollections, int maxMembersPerCollection, int maxGuestsPerCollection, int storageLimitMb, int aiCallsPerMonth, int apiRequestsPerMinute, int apiRequestsPerHour, int trialDurationDays, String stripeLink, String? billingInterval, int priceCents, String currency
});




}
/// @nodoc
class _$AdminSubscriptionTierCopyWithImpl<$Res>
    implements $AdminSubscriptionTierCopyWith<$Res> {
  _$AdminSubscriptionTierCopyWithImpl(this._self, this._then);

  final AdminSubscriptionTier _self;
  final $Res Function(AdminSubscriptionTier) _then;

/// Create a copy of AdminSubscriptionTier
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? slug = null,Object? description = null,Object? sortOrder = null,Object? isDefault = null,Object? isTrial = null,Object? isActive = null,Object? maxCollections = null,Object? maxMembersPerCollection = null,Object? maxGuestsPerCollection = null,Object? storageLimitMb = null,Object? aiCallsPerMonth = null,Object? apiRequestsPerMinute = null,Object? apiRequestsPerHour = null,Object? trialDurationDays = null,Object? stripeLink = null,Object? billingInterval = freezed,Object? priceCents = null,Object? currency = null,}) {
  return _then(AdminSubscriptionTier(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,isDefault: null == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool,isTrial: null == isTrial ? _self.isTrial : isTrial // ignore: cast_nullable_to_non_nullable
as bool,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,maxCollections: null == maxCollections ? _self.maxCollections : maxCollections // ignore: cast_nullable_to_non_nullable
as int,maxMembersPerCollection: null == maxMembersPerCollection ? _self.maxMembersPerCollection : maxMembersPerCollection // ignore: cast_nullable_to_non_nullable
as int,maxGuestsPerCollection: null == maxGuestsPerCollection ? _self.maxGuestsPerCollection : maxGuestsPerCollection // ignore: cast_nullable_to_non_nullable
as int,storageLimitMb: null == storageLimitMb ? _self.storageLimitMb : storageLimitMb // ignore: cast_nullable_to_non_nullable
as int,aiCallsPerMonth: null == aiCallsPerMonth ? _self.aiCallsPerMonth : aiCallsPerMonth // ignore: cast_nullable_to_non_nullable
as int,apiRequestsPerMinute: null == apiRequestsPerMinute ? _self.apiRequestsPerMinute : apiRequestsPerMinute // ignore: cast_nullable_to_non_nullable
as int,apiRequestsPerHour: null == apiRequestsPerHour ? _self.apiRequestsPerHour : apiRequestsPerHour // ignore: cast_nullable_to_non_nullable
as int,trialDurationDays: null == trialDurationDays ? _self.trialDurationDays : trialDurationDays // ignore: cast_nullable_to_non_nullable
as int,stripeLink: null == stripeLink ? _self.stripeLink : stripeLink // ignore: cast_nullable_to_non_nullable
as String,billingInterval: freezed == billingInterval ? _self.billingInterval : billingInterval // ignore: cast_nullable_to_non_nullable
as String?,priceCents: null == priceCents ? _self.priceCents : priceCents // ignore: cast_nullable_to_non_nullable
as int,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminSubscriptionTier].
extension AdminSubscriptionTierPatterns on AdminSubscriptionTier {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminSubscriptionTier value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminSubscriptionTier() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminSubscriptionTier value)  $default,){
final _that = this;
switch (_that) {
case _AdminSubscriptionTier():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminSubscriptionTier value)?  $default,){
final _that = this;
switch (_that) {
case _AdminSubscriptionTier() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String slug,  String description,  int sortOrder,  bool isDefault,  bool isTrial,  bool isActive,  int maxCollections,  int maxMembersPerCollection,  int maxGuestsPerCollection,  int storageLimitMb,  int aiCallsPerMonth,  int apiRequestsPerMinute,  int apiRequestsPerHour,  int trialDurationDays,  String stripeLink,  String? billingInterval,  int priceCents,  String currency)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminSubscriptionTier() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.description,_that.sortOrder,_that.isDefault,_that.isTrial,_that.isActive,_that.maxCollections,_that.maxMembersPerCollection,_that.maxGuestsPerCollection,_that.storageLimitMb,_that.aiCallsPerMonth,_that.apiRequestsPerMinute,_that.apiRequestsPerHour,_that.trialDurationDays,_that.stripeLink,_that.billingInterval,_that.priceCents,_that.currency);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String slug,  String description,  int sortOrder,  bool isDefault,  bool isTrial,  bool isActive,  int maxCollections,  int maxMembersPerCollection,  int maxGuestsPerCollection,  int storageLimitMb,  int aiCallsPerMonth,  int apiRequestsPerMinute,  int apiRequestsPerHour,  int trialDurationDays,  String stripeLink,  String? billingInterval,  int priceCents,  String currency)  $default,) {final _that = this;
switch (_that) {
case _AdminSubscriptionTier():
return $default(_that.id,_that.name,_that.slug,_that.description,_that.sortOrder,_that.isDefault,_that.isTrial,_that.isActive,_that.maxCollections,_that.maxMembersPerCollection,_that.maxGuestsPerCollection,_that.storageLimitMb,_that.aiCallsPerMonth,_that.apiRequestsPerMinute,_that.apiRequestsPerHour,_that.trialDurationDays,_that.stripeLink,_that.billingInterval,_that.priceCents,_that.currency);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String slug,  String description,  int sortOrder,  bool isDefault,  bool isTrial,  bool isActive,  int maxCollections,  int maxMembersPerCollection,  int maxGuestsPerCollection,  int storageLimitMb,  int aiCallsPerMonth,  int apiRequestsPerMinute,  int apiRequestsPerHour,  int trialDurationDays,  String stripeLink,  String? billingInterval,  int priceCents,  String currency)?  $default,) {final _that = this;
switch (_that) {
case _AdminSubscriptionTier() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.description,_that.sortOrder,_that.isDefault,_that.isTrial,_that.isActive,_that.maxCollections,_that.maxMembersPerCollection,_that.maxGuestsPerCollection,_that.storageLimitMb,_that.aiCallsPerMonth,_that.apiRequestsPerMinute,_that.apiRequestsPerHour,_that.trialDurationDays,_that.stripeLink,_that.billingInterval,_that.priceCents,_that.currency);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdminSubscriptionTier implements AdminSubscriptionTier {
  const _AdminSubscriptionTier({required this.id, required this.name, this.slug = '', this.description = '', this.sortOrder = 0, this.isDefault = false, this.isTrial = false, this.isActive = true, this.maxCollections = 0, this.maxMembersPerCollection = 0, this.maxGuestsPerCollection = 0, this.storageLimitMb = 0, this.aiCallsPerMonth = 0, this.apiRequestsPerMinute = 0, this.apiRequestsPerHour = 0, this.trialDurationDays = 0, this.stripeLink = '', this.billingInterval, this.priceCents = 0, this.currency = 'usd'});
  factory _AdminSubscriptionTier.fromJson(Map<String, dynamic> json) => _$AdminSubscriptionTierFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey() final  String slug;
@override@JsonKey() final  String description;
@override@JsonKey() final  int sortOrder;
@override@JsonKey() final  bool isDefault;
@override@JsonKey() final  bool isTrial;
@override@JsonKey() final  bool isActive;
@override@JsonKey() final  int maxCollections;
@override@JsonKey() final  int maxMembersPerCollection;
@override@JsonKey() final  int maxGuestsPerCollection;
@override@JsonKey() final  int storageLimitMb;
@override@JsonKey() final  int aiCallsPerMonth;
@override@JsonKey() final  int apiRequestsPerMinute;
@override@JsonKey() final  int apiRequestsPerHour;
@override@JsonKey() final  int trialDurationDays;
@override@JsonKey() final  String stripeLink;
@override final  String? billingInterval;
@override@JsonKey() final  int priceCents;
@override@JsonKey() final  String currency;

/// Create a copy of AdminSubscriptionTier
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminSubscriptionTierCopyWith<_AdminSubscriptionTier> get copyWith => __$AdminSubscriptionTierCopyWithImpl<_AdminSubscriptionTier>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdminSubscriptionTierToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminSubscriptionTier&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.description, description) || other.description == description)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.isDefault, isDefault) || other.isDefault == isDefault)&&(identical(other.isTrial, isTrial) || other.isTrial == isTrial)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.maxCollections, maxCollections) || other.maxCollections == maxCollections)&&(identical(other.maxMembersPerCollection, maxMembersPerCollection) || other.maxMembersPerCollection == maxMembersPerCollection)&&(identical(other.maxGuestsPerCollection, maxGuestsPerCollection) || other.maxGuestsPerCollection == maxGuestsPerCollection)&&(identical(other.storageLimitMb, storageLimitMb) || other.storageLimitMb == storageLimitMb)&&(identical(other.aiCallsPerMonth, aiCallsPerMonth) || other.aiCallsPerMonth == aiCallsPerMonth)&&(identical(other.apiRequestsPerMinute, apiRequestsPerMinute) || other.apiRequestsPerMinute == apiRequestsPerMinute)&&(identical(other.apiRequestsPerHour, apiRequestsPerHour) || other.apiRequestsPerHour == apiRequestsPerHour)&&(identical(other.trialDurationDays, trialDurationDays) || other.trialDurationDays == trialDurationDays)&&(identical(other.stripeLink, stripeLink) || other.stripeLink == stripeLink)&&(identical(other.billingInterval, billingInterval) || other.billingInterval == billingInterval)&&(identical(other.priceCents, priceCents) || other.priceCents == priceCents)&&(identical(other.currency, currency) || other.currency == currency));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,name,slug,description,sortOrder,isDefault,isTrial,isActive,maxCollections,maxMembersPerCollection,maxGuestsPerCollection,storageLimitMb,aiCallsPerMonth,apiRequestsPerMinute,apiRequestsPerHour,trialDurationDays,stripeLink,billingInterval,priceCents,currency]);
}

@override
String toString() {
    return 'AdminSubscriptionTier(id: $id, name: $name, slug: $slug, description: $description, sortOrder: $sortOrder, isDefault: $isDefault, isTrial: $isTrial, isActive: $isActive, maxCollections: $maxCollections, maxMembersPerCollection: $maxMembersPerCollection, maxGuestsPerCollection: $maxGuestsPerCollection, storageLimitMb: $storageLimitMb, aiCallsPerMonth: $aiCallsPerMonth, apiRequestsPerMinute: $apiRequestsPerMinute, apiRequestsPerHour: $apiRequestsPerHour, trialDurationDays: $trialDurationDays, stripeLink: $stripeLink, billingInterval: $billingInterval, priceCents: $priceCents, currency: $currency)';
}


}

/// @nodoc
abstract mixin class _$AdminSubscriptionTierCopyWith<$Res> implements $AdminSubscriptionTierCopyWith<$Res> {
  factory _$AdminSubscriptionTierCopyWith(_AdminSubscriptionTier value, $Res Function(_AdminSubscriptionTier) _then) = __$AdminSubscriptionTierCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String slug, String description, int sortOrder, bool isDefault, bool isTrial, bool isActive, int maxCollections, int maxMembersPerCollection, int maxGuestsPerCollection, int storageLimitMb, int aiCallsPerMonth, int apiRequestsPerMinute, int apiRequestsPerHour, int trialDurationDays, String stripeLink, String? billingInterval, int priceCents, String currency
});




}
/// @nodoc
class __$AdminSubscriptionTierCopyWithImpl<$Res>
    implements _$AdminSubscriptionTierCopyWith<$Res> {
  __$AdminSubscriptionTierCopyWithImpl(this._self, this._then);

  final _AdminSubscriptionTier _self;
  final $Res Function(_AdminSubscriptionTier) _then;

/// Create a copy of AdminSubscriptionTier
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? slug = null,Object? description = null,Object? sortOrder = null,Object? isDefault = null,Object? isTrial = null,Object? isActive = null,Object? maxCollections = null,Object? maxMembersPerCollection = null,Object? maxGuestsPerCollection = null,Object? storageLimitMb = null,Object? aiCallsPerMonth = null,Object? apiRequestsPerMinute = null,Object? apiRequestsPerHour = null,Object? trialDurationDays = null,Object? stripeLink = null,Object? billingInterval = freezed,Object? priceCents = null,Object? currency = null,}) {
  return _then(_AdminSubscriptionTier(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,isDefault: null == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool,isTrial: null == isTrial ? _self.isTrial : isTrial // ignore: cast_nullable_to_non_nullable
as bool,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,maxCollections: null == maxCollections ? _self.maxCollections : maxCollections // ignore: cast_nullable_to_non_nullable
as int,maxMembersPerCollection: null == maxMembersPerCollection ? _self.maxMembersPerCollection : maxMembersPerCollection // ignore: cast_nullable_to_non_nullable
as int,maxGuestsPerCollection: null == maxGuestsPerCollection ? _self.maxGuestsPerCollection : maxGuestsPerCollection // ignore: cast_nullable_to_non_nullable
as int,storageLimitMb: null == storageLimitMb ? _self.storageLimitMb : storageLimitMb // ignore: cast_nullable_to_non_nullable
as int,aiCallsPerMonth: null == aiCallsPerMonth ? _self.aiCallsPerMonth : aiCallsPerMonth // ignore: cast_nullable_to_non_nullable
as int,apiRequestsPerMinute: null == apiRequestsPerMinute ? _self.apiRequestsPerMinute : apiRequestsPerMinute // ignore: cast_nullable_to_non_nullable
as int,apiRequestsPerHour: null == apiRequestsPerHour ? _self.apiRequestsPerHour : apiRequestsPerHour // ignore: cast_nullable_to_non_nullable
as int,trialDurationDays: null == trialDurationDays ? _self.trialDurationDays : trialDurationDays // ignore: cast_nullable_to_non_nullable
as int,stripeLink: null == stripeLink ? _self.stripeLink : stripeLink // ignore: cast_nullable_to_non_nullable
as String,billingInterval: freezed == billingInterval ? _self.billingInterval : billingInterval // ignore: cast_nullable_to_non_nullable
as String?,priceCents: null == priceCents ? _self.priceCents : priceCents // ignore: cast_nullable_to_non_nullable
as int,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AdminSubscriptionTierInput {

 String get name; String get slug; String get description; int get sortOrder; bool get isDefault; bool get isTrial; bool get isActive; int get maxCollections; int get maxMembersPerCollection; int get maxGuestsPerCollection; int get storageLimitMb; int get aiCallsPerMonth; int get apiRequestsPerMinute; int get apiRequestsPerHour; int get trialDurationDays; String get stripeLink; String? get billingInterval; int get priceCents; String get currency;
/// Create a copy of AdminSubscriptionTierInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminSubscriptionTierInputCopyWith<AdminSubscriptionTierInput> get copyWith => _$AdminSubscriptionTierInputCopyWithImpl<AdminSubscriptionTierInput>(this as AdminSubscriptionTierInput, _$identity);

  /// Serializes this AdminSubscriptionTierInput to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AdminSubscriptionTierInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminSubscriptionTierInput&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.sortOrder, _this.sortOrder) || other.sortOrder == _this.sortOrder)&&(identical(other.isDefault, _this.isDefault) || other.isDefault == _this.isDefault)&&(identical(other.isTrial, _this.isTrial) || other.isTrial == _this.isTrial)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive)&&(identical(other.maxCollections, _this.maxCollections) || other.maxCollections == _this.maxCollections)&&(identical(other.maxMembersPerCollection, _this.maxMembersPerCollection) || other.maxMembersPerCollection == _this.maxMembersPerCollection)&&(identical(other.maxGuestsPerCollection, _this.maxGuestsPerCollection) || other.maxGuestsPerCollection == _this.maxGuestsPerCollection)&&(identical(other.storageLimitMb, _this.storageLimitMb) || other.storageLimitMb == _this.storageLimitMb)&&(identical(other.aiCallsPerMonth, _this.aiCallsPerMonth) || other.aiCallsPerMonth == _this.aiCallsPerMonth)&&(identical(other.apiRequestsPerMinute, _this.apiRequestsPerMinute) || other.apiRequestsPerMinute == _this.apiRequestsPerMinute)&&(identical(other.apiRequestsPerHour, _this.apiRequestsPerHour) || other.apiRequestsPerHour == _this.apiRequestsPerHour)&&(identical(other.trialDurationDays, _this.trialDurationDays) || other.trialDurationDays == _this.trialDurationDays)&&(identical(other.stripeLink, _this.stripeLink) || other.stripeLink == _this.stripeLink)&&(identical(other.billingInterval, _this.billingInterval) || other.billingInterval == _this.billingInterval)&&(identical(other.priceCents, _this.priceCents) || other.priceCents == _this.priceCents)&&(identical(other.currency, _this.currency) || other.currency == _this.currency));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AdminSubscriptionTierInput;
  return Object.hashAll([runtimeType,_this.name,_this.slug,_this.description,_this.sortOrder,_this.isDefault,_this.isTrial,_this.isActive,_this.maxCollections,_this.maxMembersPerCollection,_this.maxGuestsPerCollection,_this.storageLimitMb,_this.aiCallsPerMonth,_this.apiRequestsPerMinute,_this.apiRequestsPerHour,_this.trialDurationDays,_this.stripeLink,_this.billingInterval,_this.priceCents,_this.currency]);
}

@override
String toString() {
  final _this = this as AdminSubscriptionTierInput;
  return 'AdminSubscriptionTierInput(name: ${_this.name}, slug: ${_this.slug}, description: ${_this.description}, sortOrder: ${_this.sortOrder}, isDefault: ${_this.isDefault}, isTrial: ${_this.isTrial}, isActive: ${_this.isActive}, maxCollections: ${_this.maxCollections}, maxMembersPerCollection: ${_this.maxMembersPerCollection}, maxGuestsPerCollection: ${_this.maxGuestsPerCollection}, storageLimitMb: ${_this.storageLimitMb}, aiCallsPerMonth: ${_this.aiCallsPerMonth}, apiRequestsPerMinute: ${_this.apiRequestsPerMinute}, apiRequestsPerHour: ${_this.apiRequestsPerHour}, trialDurationDays: ${_this.trialDurationDays}, stripeLink: ${_this.stripeLink}, billingInterval: ${_this.billingInterval}, priceCents: ${_this.priceCents}, currency: ${_this.currency})';
}


}

/// @nodoc
abstract mixin class $AdminSubscriptionTierInputCopyWith<$Res>  {
  factory $AdminSubscriptionTierInputCopyWith(AdminSubscriptionTierInput value, $Res Function(AdminSubscriptionTierInput) _then) = _$AdminSubscriptionTierInputCopyWithImpl;
@useResult
$Res call({
 String name, String slug, String description, int sortOrder, bool isDefault, bool isTrial, bool isActive, int maxCollections, int maxMembersPerCollection, int maxGuestsPerCollection, int storageLimitMb, int aiCallsPerMonth, int apiRequestsPerMinute, int apiRequestsPerHour, int trialDurationDays, String stripeLink, String? billingInterval, int priceCents, String currency
});




}
/// @nodoc
class _$AdminSubscriptionTierInputCopyWithImpl<$Res>
    implements $AdminSubscriptionTierInputCopyWith<$Res> {
  _$AdminSubscriptionTierInputCopyWithImpl(this._self, this._then);

  final AdminSubscriptionTierInput _self;
  final $Res Function(AdminSubscriptionTierInput) _then;

/// Create a copy of AdminSubscriptionTierInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? slug = null,Object? description = null,Object? sortOrder = null,Object? isDefault = null,Object? isTrial = null,Object? isActive = null,Object? maxCollections = null,Object? maxMembersPerCollection = null,Object? maxGuestsPerCollection = null,Object? storageLimitMb = null,Object? aiCallsPerMonth = null,Object? apiRequestsPerMinute = null,Object? apiRequestsPerHour = null,Object? trialDurationDays = null,Object? stripeLink = null,Object? billingInterval = freezed,Object? priceCents = null,Object? currency = null,}) {
  return _then(AdminSubscriptionTierInput(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,isDefault: null == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool,isTrial: null == isTrial ? _self.isTrial : isTrial // ignore: cast_nullable_to_non_nullable
as bool,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,maxCollections: null == maxCollections ? _self.maxCollections : maxCollections // ignore: cast_nullable_to_non_nullable
as int,maxMembersPerCollection: null == maxMembersPerCollection ? _self.maxMembersPerCollection : maxMembersPerCollection // ignore: cast_nullable_to_non_nullable
as int,maxGuestsPerCollection: null == maxGuestsPerCollection ? _self.maxGuestsPerCollection : maxGuestsPerCollection // ignore: cast_nullable_to_non_nullable
as int,storageLimitMb: null == storageLimitMb ? _self.storageLimitMb : storageLimitMb // ignore: cast_nullable_to_non_nullable
as int,aiCallsPerMonth: null == aiCallsPerMonth ? _self.aiCallsPerMonth : aiCallsPerMonth // ignore: cast_nullable_to_non_nullable
as int,apiRequestsPerMinute: null == apiRequestsPerMinute ? _self.apiRequestsPerMinute : apiRequestsPerMinute // ignore: cast_nullable_to_non_nullable
as int,apiRequestsPerHour: null == apiRequestsPerHour ? _self.apiRequestsPerHour : apiRequestsPerHour // ignore: cast_nullable_to_non_nullable
as int,trialDurationDays: null == trialDurationDays ? _self.trialDurationDays : trialDurationDays // ignore: cast_nullable_to_non_nullable
as int,stripeLink: null == stripeLink ? _self.stripeLink : stripeLink // ignore: cast_nullable_to_non_nullable
as String,billingInterval: freezed == billingInterval ? _self.billingInterval : billingInterval // ignore: cast_nullable_to_non_nullable
as String?,priceCents: null == priceCents ? _self.priceCents : priceCents // ignore: cast_nullable_to_non_nullable
as int,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminSubscriptionTierInput].
extension AdminSubscriptionTierInputPatterns on AdminSubscriptionTierInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminSubscriptionTierInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminSubscriptionTierInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminSubscriptionTierInput value)  $default,){
final _that = this;
switch (_that) {
case _AdminSubscriptionTierInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminSubscriptionTierInput value)?  $default,){
final _that = this;
switch (_that) {
case _AdminSubscriptionTierInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String slug,  String description,  int sortOrder,  bool isDefault,  bool isTrial,  bool isActive,  int maxCollections,  int maxMembersPerCollection,  int maxGuestsPerCollection,  int storageLimitMb,  int aiCallsPerMonth,  int apiRequestsPerMinute,  int apiRequestsPerHour,  int trialDurationDays,  String stripeLink,  String? billingInterval,  int priceCents,  String currency)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminSubscriptionTierInput() when $default != null:
return $default(_that.name,_that.slug,_that.description,_that.sortOrder,_that.isDefault,_that.isTrial,_that.isActive,_that.maxCollections,_that.maxMembersPerCollection,_that.maxGuestsPerCollection,_that.storageLimitMb,_that.aiCallsPerMonth,_that.apiRequestsPerMinute,_that.apiRequestsPerHour,_that.trialDurationDays,_that.stripeLink,_that.billingInterval,_that.priceCents,_that.currency);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String slug,  String description,  int sortOrder,  bool isDefault,  bool isTrial,  bool isActive,  int maxCollections,  int maxMembersPerCollection,  int maxGuestsPerCollection,  int storageLimitMb,  int aiCallsPerMonth,  int apiRequestsPerMinute,  int apiRequestsPerHour,  int trialDurationDays,  String stripeLink,  String? billingInterval,  int priceCents,  String currency)  $default,) {final _that = this;
switch (_that) {
case _AdminSubscriptionTierInput():
return $default(_that.name,_that.slug,_that.description,_that.sortOrder,_that.isDefault,_that.isTrial,_that.isActive,_that.maxCollections,_that.maxMembersPerCollection,_that.maxGuestsPerCollection,_that.storageLimitMb,_that.aiCallsPerMonth,_that.apiRequestsPerMinute,_that.apiRequestsPerHour,_that.trialDurationDays,_that.stripeLink,_that.billingInterval,_that.priceCents,_that.currency);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String slug,  String description,  int sortOrder,  bool isDefault,  bool isTrial,  bool isActive,  int maxCollections,  int maxMembersPerCollection,  int maxGuestsPerCollection,  int storageLimitMb,  int aiCallsPerMonth,  int apiRequestsPerMinute,  int apiRequestsPerHour,  int trialDurationDays,  String stripeLink,  String? billingInterval,  int priceCents,  String currency)?  $default,) {final _that = this;
switch (_that) {
case _AdminSubscriptionTierInput() when $default != null:
return $default(_that.name,_that.slug,_that.description,_that.sortOrder,_that.isDefault,_that.isTrial,_that.isActive,_that.maxCollections,_that.maxMembersPerCollection,_that.maxGuestsPerCollection,_that.storageLimitMb,_that.aiCallsPerMonth,_that.apiRequestsPerMinute,_that.apiRequestsPerHour,_that.trialDurationDays,_that.stripeLink,_that.billingInterval,_that.priceCents,_that.currency);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdminSubscriptionTierInput implements AdminSubscriptionTierInput {
  const _AdminSubscriptionTierInput({required this.name, required this.slug, this.description = '', this.sortOrder = 0, this.isDefault = false, this.isTrial = false, this.isActive = true, this.maxCollections = 0, this.maxMembersPerCollection = 0, this.maxGuestsPerCollection = 0, this.storageLimitMb = 0, this.aiCallsPerMonth = 0, this.apiRequestsPerMinute = 0, this.apiRequestsPerHour = 0, this.trialDurationDays = 0, this.stripeLink = '', this.billingInterval, this.priceCents = 0, this.currency = 'usd'});
  factory _AdminSubscriptionTierInput.fromJson(Map<String, dynamic> json) => _$AdminSubscriptionTierInputFromJson(json);

@override final  String name;
@override final  String slug;
@override@JsonKey() final  String description;
@override@JsonKey() final  int sortOrder;
@override@JsonKey() final  bool isDefault;
@override@JsonKey() final  bool isTrial;
@override@JsonKey() final  bool isActive;
@override@JsonKey() final  int maxCollections;
@override@JsonKey() final  int maxMembersPerCollection;
@override@JsonKey() final  int maxGuestsPerCollection;
@override@JsonKey() final  int storageLimitMb;
@override@JsonKey() final  int aiCallsPerMonth;
@override@JsonKey() final  int apiRequestsPerMinute;
@override@JsonKey() final  int apiRequestsPerHour;
@override@JsonKey() final  int trialDurationDays;
@override@JsonKey() final  String stripeLink;
@override final  String? billingInterval;
@override@JsonKey() final  int priceCents;
@override@JsonKey() final  String currency;

/// Create a copy of AdminSubscriptionTierInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminSubscriptionTierInputCopyWith<_AdminSubscriptionTierInput> get copyWith => __$AdminSubscriptionTierInputCopyWithImpl<_AdminSubscriptionTierInput>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdminSubscriptionTierInputToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminSubscriptionTierInput&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.description, description) || other.description == description)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.isDefault, isDefault) || other.isDefault == isDefault)&&(identical(other.isTrial, isTrial) || other.isTrial == isTrial)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.maxCollections, maxCollections) || other.maxCollections == maxCollections)&&(identical(other.maxMembersPerCollection, maxMembersPerCollection) || other.maxMembersPerCollection == maxMembersPerCollection)&&(identical(other.maxGuestsPerCollection, maxGuestsPerCollection) || other.maxGuestsPerCollection == maxGuestsPerCollection)&&(identical(other.storageLimitMb, storageLimitMb) || other.storageLimitMb == storageLimitMb)&&(identical(other.aiCallsPerMonth, aiCallsPerMonth) || other.aiCallsPerMonth == aiCallsPerMonth)&&(identical(other.apiRequestsPerMinute, apiRequestsPerMinute) || other.apiRequestsPerMinute == apiRequestsPerMinute)&&(identical(other.apiRequestsPerHour, apiRequestsPerHour) || other.apiRequestsPerHour == apiRequestsPerHour)&&(identical(other.trialDurationDays, trialDurationDays) || other.trialDurationDays == trialDurationDays)&&(identical(other.stripeLink, stripeLink) || other.stripeLink == stripeLink)&&(identical(other.billingInterval, billingInterval) || other.billingInterval == billingInterval)&&(identical(other.priceCents, priceCents) || other.priceCents == priceCents)&&(identical(other.currency, currency) || other.currency == currency));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,name,slug,description,sortOrder,isDefault,isTrial,isActive,maxCollections,maxMembersPerCollection,maxGuestsPerCollection,storageLimitMb,aiCallsPerMonth,apiRequestsPerMinute,apiRequestsPerHour,trialDurationDays,stripeLink,billingInterval,priceCents,currency]);
}

@override
String toString() {
    return 'AdminSubscriptionTierInput(name: $name, slug: $slug, description: $description, sortOrder: $sortOrder, isDefault: $isDefault, isTrial: $isTrial, isActive: $isActive, maxCollections: $maxCollections, maxMembersPerCollection: $maxMembersPerCollection, maxGuestsPerCollection: $maxGuestsPerCollection, storageLimitMb: $storageLimitMb, aiCallsPerMonth: $aiCallsPerMonth, apiRequestsPerMinute: $apiRequestsPerMinute, apiRequestsPerHour: $apiRequestsPerHour, trialDurationDays: $trialDurationDays, stripeLink: $stripeLink, billingInterval: $billingInterval, priceCents: $priceCents, currency: $currency)';
}


}

/// @nodoc
abstract mixin class _$AdminSubscriptionTierInputCopyWith<$Res> implements $AdminSubscriptionTierInputCopyWith<$Res> {
  factory _$AdminSubscriptionTierInputCopyWith(_AdminSubscriptionTierInput value, $Res Function(_AdminSubscriptionTierInput) _then) = __$AdminSubscriptionTierInputCopyWithImpl;
@override @useResult
$Res call({
 String name, String slug, String description, int sortOrder, bool isDefault, bool isTrial, bool isActive, int maxCollections, int maxMembersPerCollection, int maxGuestsPerCollection, int storageLimitMb, int aiCallsPerMonth, int apiRequestsPerMinute, int apiRequestsPerHour, int trialDurationDays, String stripeLink, String? billingInterval, int priceCents, String currency
});




}
/// @nodoc
class __$AdminSubscriptionTierInputCopyWithImpl<$Res>
    implements _$AdminSubscriptionTierInputCopyWith<$Res> {
  __$AdminSubscriptionTierInputCopyWithImpl(this._self, this._then);

  final _AdminSubscriptionTierInput _self;
  final $Res Function(_AdminSubscriptionTierInput) _then;

/// Create a copy of AdminSubscriptionTierInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? slug = null,Object? description = null,Object? sortOrder = null,Object? isDefault = null,Object? isTrial = null,Object? isActive = null,Object? maxCollections = null,Object? maxMembersPerCollection = null,Object? maxGuestsPerCollection = null,Object? storageLimitMb = null,Object? aiCallsPerMonth = null,Object? apiRequestsPerMinute = null,Object? apiRequestsPerHour = null,Object? trialDurationDays = null,Object? stripeLink = null,Object? billingInterval = freezed,Object? priceCents = null,Object? currency = null,}) {
  return _then(_AdminSubscriptionTierInput(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,isDefault: null == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool,isTrial: null == isTrial ? _self.isTrial : isTrial // ignore: cast_nullable_to_non_nullable
as bool,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,maxCollections: null == maxCollections ? _self.maxCollections : maxCollections // ignore: cast_nullable_to_non_nullable
as int,maxMembersPerCollection: null == maxMembersPerCollection ? _self.maxMembersPerCollection : maxMembersPerCollection // ignore: cast_nullable_to_non_nullable
as int,maxGuestsPerCollection: null == maxGuestsPerCollection ? _self.maxGuestsPerCollection : maxGuestsPerCollection // ignore: cast_nullable_to_non_nullable
as int,storageLimitMb: null == storageLimitMb ? _self.storageLimitMb : storageLimitMb // ignore: cast_nullable_to_non_nullable
as int,aiCallsPerMonth: null == aiCallsPerMonth ? _self.aiCallsPerMonth : aiCallsPerMonth // ignore: cast_nullable_to_non_nullable
as int,apiRequestsPerMinute: null == apiRequestsPerMinute ? _self.apiRequestsPerMinute : apiRequestsPerMinute // ignore: cast_nullable_to_non_nullable
as int,apiRequestsPerHour: null == apiRequestsPerHour ? _self.apiRequestsPerHour : apiRequestsPerHour // ignore: cast_nullable_to_non_nullable
as int,trialDurationDays: null == trialDurationDays ? _self.trialDurationDays : trialDurationDays // ignore: cast_nullable_to_non_nullable
as int,stripeLink: null == stripeLink ? _self.stripeLink : stripeLink // ignore: cast_nullable_to_non_nullable
as String,billingInterval: freezed == billingInterval ? _self.billingInterval : billingInterval // ignore: cast_nullable_to_non_nullable
as String?,priceCents: null == priceCents ? _self.priceCents : priceCents // ignore: cast_nullable_to_non_nullable
as int,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$UserSubscription {

 String get userId; String get userName; String get userEmail; AdminUserSubscriptionDetail? get subscription;
/// Create a copy of UserSubscription
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserSubscriptionCopyWith<UserSubscription> get copyWith => _$UserSubscriptionCopyWithImpl<UserSubscription>(this as UserSubscription, _$identity);

  /// Serializes this UserSubscription to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserSubscription;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserSubscription&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.userName, _this.userName) || other.userName == _this.userName)&&(identical(other.userEmail, _this.userEmail) || other.userEmail == _this.userEmail)&&(identical(other.subscription, _this.subscription) || other.subscription == _this.subscription));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserSubscription;
  return Object.hash(runtimeType,_this.userId,_this.userName,_this.userEmail,_this.subscription);
}

@override
String toString() {
  final _this = this as UserSubscription;
  return 'UserSubscription(userId: ${_this.userId}, userName: ${_this.userName}, userEmail: ${_this.userEmail}, subscription: ${_this.subscription})';
}


}

/// @nodoc
abstract mixin class $UserSubscriptionCopyWith<$Res>  {
  factory $UserSubscriptionCopyWith(UserSubscription value, $Res Function(UserSubscription) _then) = _$UserSubscriptionCopyWithImpl;
@useResult
$Res call({
 String userId, String userName, String userEmail, AdminUserSubscriptionDetail? subscription
});


$AdminUserSubscriptionDetailCopyWith<$Res>? get subscription;

}
/// @nodoc
class _$UserSubscriptionCopyWithImpl<$Res>
    implements $UserSubscriptionCopyWith<$Res> {
  _$UserSubscriptionCopyWithImpl(this._self, this._then);

  final UserSubscription _self;
  final $Res Function(UserSubscription) _then;

/// Create a copy of UserSubscription
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? userName = null,Object? userEmail = null,Object? subscription = freezed,}) {
  return _then(UserSubscription(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,userEmail: null == userEmail ? _self.userEmail : userEmail // ignore: cast_nullable_to_non_nullable
as String,subscription: freezed == subscription ? _self.subscription : subscription // ignore: cast_nullable_to_non_nullable
as AdminUserSubscriptionDetail?,
  ));
}
/// Create a copy of UserSubscription
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdminUserSubscriptionDetailCopyWith<$Res>? get subscription {
    if (_self.subscription == null) {
    return null;
  }

  return $AdminUserSubscriptionDetailCopyWith<$Res>(_self.subscription!, (value) {
    return _then(_self.copyWith(subscription: value));
  });
}
}


/// Adds pattern-matching-related methods to [UserSubscription].
extension UserSubscriptionPatterns on UserSubscription {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserSubscription value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserSubscription() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserSubscription value)  $default,){
final _that = this;
switch (_that) {
case _UserSubscription():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserSubscription value)?  $default,){
final _that = this;
switch (_that) {
case _UserSubscription() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String userId,  String userName,  String userEmail,  AdminUserSubscriptionDetail? subscription)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserSubscription() when $default != null:
return $default(_that.userId,_that.userName,_that.userEmail,_that.subscription);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String userId,  String userName,  String userEmail,  AdminUserSubscriptionDetail? subscription)  $default,) {final _that = this;
switch (_that) {
case _UserSubscription():
return $default(_that.userId,_that.userName,_that.userEmail,_that.subscription);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String userId,  String userName,  String userEmail,  AdminUserSubscriptionDetail? subscription)?  $default,) {final _that = this;
switch (_that) {
case _UserSubscription() when $default != null:
return $default(_that.userId,_that.userName,_that.userEmail,_that.subscription);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserSubscription extends UserSubscription {
  const _UserSubscription({required this.userId, this.userName = '', this.userEmail = '', this.subscription}): super._();
  factory _UserSubscription.fromJson(Map<String, dynamic> json) => _$UserSubscriptionFromJson(json);

@override final  String userId;
@override@JsonKey() final  String userName;
@override@JsonKey() final  String userEmail;
@override final  AdminUserSubscriptionDetail? subscription;

/// Create a copy of UserSubscription
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserSubscriptionCopyWith<_UserSubscription> get copyWith => __$UserSubscriptionCopyWithImpl<_UserSubscription>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserSubscriptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserSubscription&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.userEmail, userEmail) || other.userEmail == userEmail)&&(identical(other.subscription, subscription) || other.subscription == subscription));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,userId,userName,userEmail,subscription);
}

@override
String toString() {
    return 'UserSubscription(userId: $userId, userName: $userName, userEmail: $userEmail, subscription: $subscription)';
}


}

/// @nodoc
abstract mixin class _$UserSubscriptionCopyWith<$Res> implements $UserSubscriptionCopyWith<$Res> {
  factory _$UserSubscriptionCopyWith(_UserSubscription value, $Res Function(_UserSubscription) _then) = __$UserSubscriptionCopyWithImpl;
@override @useResult
$Res call({
 String userId, String userName, String userEmail, AdminUserSubscriptionDetail? subscription
});


@override $AdminUserSubscriptionDetailCopyWith<$Res>? get subscription;

}
/// @nodoc
class __$UserSubscriptionCopyWithImpl<$Res>
    implements _$UserSubscriptionCopyWith<$Res> {
  __$UserSubscriptionCopyWithImpl(this._self, this._then);

  final _UserSubscription _self;
  final $Res Function(_UserSubscription) _then;

/// Create a copy of UserSubscription
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? userName = null,Object? userEmail = null,Object? subscription = freezed,}) {
  return _then(_UserSubscription(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,userEmail: null == userEmail ? _self.userEmail : userEmail // ignore: cast_nullable_to_non_nullable
as String,subscription: freezed == subscription ? _self.subscription : subscription // ignore: cast_nullable_to_non_nullable
as AdminUserSubscriptionDetail?,
  ));
}

/// Create a copy of UserSubscription
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdminUserSubscriptionDetailCopyWith<$Res>? get subscription {
    if (_self.subscription == null) {
    return null;
  }

  return $AdminUserSubscriptionDetailCopyWith<$Res>(_self.subscription!, (value) {
    return _then(_self.copyWith(subscription: value));
  });
}
}


/// @nodoc
mixin _$AdminUserSubscriptionDetail {

 String get tierId; String get status; DateTime? get expiresAt; String get assignedBy; String? get notes; AdminSubscriptionTier? get tier;
/// Create a copy of AdminUserSubscriptionDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminUserSubscriptionDetailCopyWith<AdminUserSubscriptionDetail> get copyWith => _$AdminUserSubscriptionDetailCopyWithImpl<AdminUserSubscriptionDetail>(this as AdminUserSubscriptionDetail, _$identity);

  /// Serializes this AdminUserSubscriptionDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AdminUserSubscriptionDetail;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminUserSubscriptionDetail&&(identical(other.tierId, _this.tierId) || other.tierId == _this.tierId)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt)&&(identical(other.assignedBy, _this.assignedBy) || other.assignedBy == _this.assignedBy)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.tier, _this.tier) || other.tier == _this.tier));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AdminUserSubscriptionDetail;
  return Object.hash(runtimeType,_this.tierId,_this.status,_this.expiresAt,_this.assignedBy,_this.notes,_this.tier);
}

@override
String toString() {
  final _this = this as AdminUserSubscriptionDetail;
  return 'AdminUserSubscriptionDetail(tierId: ${_this.tierId}, status: ${_this.status}, expiresAt: ${_this.expiresAt}, assignedBy: ${_this.assignedBy}, notes: ${_this.notes}, tier: ${_this.tier})';
}


}

/// @nodoc
abstract mixin class $AdminUserSubscriptionDetailCopyWith<$Res>  {
  factory $AdminUserSubscriptionDetailCopyWith(AdminUserSubscriptionDetail value, $Res Function(AdminUserSubscriptionDetail) _then) = _$AdminUserSubscriptionDetailCopyWithImpl;
@useResult
$Res call({
 String tierId, String status, DateTime? expiresAt, String assignedBy, String? notes, AdminSubscriptionTier? tier
});


$AdminSubscriptionTierCopyWith<$Res>? get tier;

}
/// @nodoc
class _$AdminUserSubscriptionDetailCopyWithImpl<$Res>
    implements $AdminUserSubscriptionDetailCopyWith<$Res> {
  _$AdminUserSubscriptionDetailCopyWithImpl(this._self, this._then);

  final AdminUserSubscriptionDetail _self;
  final $Res Function(AdminUserSubscriptionDetail) _then;

/// Create a copy of AdminUserSubscriptionDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tierId = null,Object? status = null,Object? expiresAt = freezed,Object? assignedBy = null,Object? notes = freezed,Object? tier = freezed,}) {
  return _then(AdminUserSubscriptionDetail(
tierId: null == tierId ? _self.tierId : tierId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,assignedBy: null == assignedBy ? _self.assignedBy : assignedBy // ignore: cast_nullable_to_non_nullable
as String,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,tier: freezed == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as AdminSubscriptionTier?,
  ));
}
/// Create a copy of AdminUserSubscriptionDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdminSubscriptionTierCopyWith<$Res>? get tier {
    if (_self.tier == null) {
    return null;
  }

  return $AdminSubscriptionTierCopyWith<$Res>(_self.tier!, (value) {
    return _then(_self.copyWith(tier: value));
  });
}
}


/// Adds pattern-matching-related methods to [AdminUserSubscriptionDetail].
extension AdminUserSubscriptionDetailPatterns on AdminUserSubscriptionDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminUserSubscriptionDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminUserSubscriptionDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminUserSubscriptionDetail value)  $default,){
final _that = this;
switch (_that) {
case _AdminUserSubscriptionDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminUserSubscriptionDetail value)?  $default,){
final _that = this;
switch (_that) {
case _AdminUserSubscriptionDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String tierId,  String status,  DateTime? expiresAt,  String assignedBy,  String? notes,  AdminSubscriptionTier? tier)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminUserSubscriptionDetail() when $default != null:
return $default(_that.tierId,_that.status,_that.expiresAt,_that.assignedBy,_that.notes,_that.tier);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String tierId,  String status,  DateTime? expiresAt,  String assignedBy,  String? notes,  AdminSubscriptionTier? tier)  $default,) {final _that = this;
switch (_that) {
case _AdminUserSubscriptionDetail():
return $default(_that.tierId,_that.status,_that.expiresAt,_that.assignedBy,_that.notes,_that.tier);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String tierId,  String status,  DateTime? expiresAt,  String assignedBy,  String? notes,  AdminSubscriptionTier? tier)?  $default,) {final _that = this;
switch (_that) {
case _AdminUserSubscriptionDetail() when $default != null:
return $default(_that.tierId,_that.status,_that.expiresAt,_that.assignedBy,_that.notes,_that.tier);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdminUserSubscriptionDetail implements AdminUserSubscriptionDetail {
  const _AdminUserSubscriptionDetail({required this.tierId, this.status = '', this.expiresAt, this.assignedBy = '', this.notes, this.tier});
  factory _AdminUserSubscriptionDetail.fromJson(Map<String, dynamic> json) => _$AdminUserSubscriptionDetailFromJson(json);

@override final  String tierId;
@override@JsonKey() final  String status;
@override final  DateTime? expiresAt;
@override@JsonKey() final  String assignedBy;
@override final  String? notes;
@override final  AdminSubscriptionTier? tier;

/// Create a copy of AdminUserSubscriptionDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminUserSubscriptionDetailCopyWith<_AdminUserSubscriptionDetail> get copyWith => __$AdminUserSubscriptionDetailCopyWithImpl<_AdminUserSubscriptionDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdminUserSubscriptionDetailToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminUserSubscriptionDetail&&(identical(other.tierId, tierId) || other.tierId == tierId)&&(identical(other.status, status) || other.status == status)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.assignedBy, assignedBy) || other.assignedBy == assignedBy)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.tier, tier) || other.tier == tier));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,tierId,status,expiresAt,assignedBy,notes,tier);
}

@override
String toString() {
    return 'AdminUserSubscriptionDetail(tierId: $tierId, status: $status, expiresAt: $expiresAt, assignedBy: $assignedBy, notes: $notes, tier: $tier)';
}


}

/// @nodoc
abstract mixin class _$AdminUserSubscriptionDetailCopyWith<$Res> implements $AdminUserSubscriptionDetailCopyWith<$Res> {
  factory _$AdminUserSubscriptionDetailCopyWith(_AdminUserSubscriptionDetail value, $Res Function(_AdminUserSubscriptionDetail) _then) = __$AdminUserSubscriptionDetailCopyWithImpl;
@override @useResult
$Res call({
 String tierId, String status, DateTime? expiresAt, String assignedBy, String? notes, AdminSubscriptionTier? tier
});


@override $AdminSubscriptionTierCopyWith<$Res>? get tier;

}
/// @nodoc
class __$AdminUserSubscriptionDetailCopyWithImpl<$Res>
    implements _$AdminUserSubscriptionDetailCopyWith<$Res> {
  __$AdminUserSubscriptionDetailCopyWithImpl(this._self, this._then);

  final _AdminUserSubscriptionDetail _self;
  final $Res Function(_AdminUserSubscriptionDetail) _then;

/// Create a copy of AdminUserSubscriptionDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tierId = null,Object? status = null,Object? expiresAt = freezed,Object? assignedBy = null,Object? notes = freezed,Object? tier = freezed,}) {
  return _then(_AdminUserSubscriptionDetail(
tierId: null == tierId ? _self.tierId : tierId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,assignedBy: null == assignedBy ? _self.assignedBy : assignedBy // ignore: cast_nullable_to_non_nullable
as String,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,tier: freezed == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as AdminSubscriptionTier?,
  ));
}

/// Create a copy of AdminUserSubscriptionDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdminSubscriptionTierCopyWith<$Res>? get tier {
    if (_self.tier == null) {
    return null;
  }

  return $AdminSubscriptionTierCopyWith<$Res>(_self.tier!, (value) {
    return _then(_self.copyWith(tier: value));
  });
}
}


/// @nodoc
mixin _$AdminCollection {

 String get id; String get name; List<String> get owners; int get memberCount; bool get require2fa; DateTime get createdAt;
/// Create a copy of AdminCollection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminCollectionCopyWith<AdminCollection> get copyWith => _$AdminCollectionCopyWithImpl<AdminCollection>(this as AdminCollection, _$identity);

  /// Serializes this AdminCollection to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AdminCollection;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminCollection&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.owners, _this.owners)&&(identical(other.memberCount, _this.memberCount) || other.memberCount == _this.memberCount)&&(identical(other.require2fa, _this.require2fa) || other.require2fa == _this.require2fa)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AdminCollection;
  return Object.hash(runtimeType,_this.id,_this.name,const DeepCollectionEquality().hash(_this.owners),_this.memberCount,_this.require2fa,_this.createdAt);
}

@override
String toString() {
  final _this = this as AdminCollection;
  return 'AdminCollection(id: ${_this.id}, name: ${_this.name}, owners: ${_this.owners}, memberCount: ${_this.memberCount}, require2fa: ${_this.require2fa}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $AdminCollectionCopyWith<$Res>  {
  factory $AdminCollectionCopyWith(AdminCollection value, $Res Function(AdminCollection) _then) = _$AdminCollectionCopyWithImpl;
@useResult
$Res call({
 String id, String name, List<String> owners, int memberCount, bool require2fa, DateTime createdAt
});




}
/// @nodoc
class _$AdminCollectionCopyWithImpl<$Res>
    implements $AdminCollectionCopyWith<$Res> {
  _$AdminCollectionCopyWithImpl(this._self, this._then);

  final AdminCollection _self;
  final $Res Function(AdminCollection) _then;

/// Create a copy of AdminCollection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? owners = null,Object? memberCount = null,Object? require2fa = null,Object? createdAt = null,}) {
  return _then(AdminCollection(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,owners: null == owners ? _self.owners : owners // ignore: cast_nullable_to_non_nullable
as List<String>,memberCount: null == memberCount ? _self.memberCount : memberCount // ignore: cast_nullable_to_non_nullable
as int,require2fa: null == require2fa ? _self.require2fa : require2fa // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminCollection].
extension AdminCollectionPatterns on AdminCollection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminCollection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminCollection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminCollection value)  $default,){
final _that = this;
switch (_that) {
case _AdminCollection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminCollection value)?  $default,){
final _that = this;
switch (_that) {
case _AdminCollection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  List<String> owners,  int memberCount,  bool require2fa,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminCollection() when $default != null:
return $default(_that.id,_that.name,_that.owners,_that.memberCount,_that.require2fa,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  List<String> owners,  int memberCount,  bool require2fa,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _AdminCollection():
return $default(_that.id,_that.name,_that.owners,_that.memberCount,_that.require2fa,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  List<String> owners,  int memberCount,  bool require2fa,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _AdminCollection() when $default != null:
return $default(_that.id,_that.name,_that.owners,_that.memberCount,_that.require2fa,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdminCollection implements AdminCollection {
  const _AdminCollection({required this.id, required this.name,  List<String> owners = const [], this.memberCount = 0, this.require2fa = false, required this.createdAt}): _owners = owners;
  factory _AdminCollection.fromJson(Map<String, dynamic> json) => _$AdminCollectionFromJson(json);

@override final  String id;
@override final  String name;
 final  List<String> _owners;
@override@JsonKey() List<String> get owners {
  if (_owners is EqualUnmodifiableListView) return _owners;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_owners);
}

@override@JsonKey() final  int memberCount;
@override@JsonKey() final  bool require2fa;
@override final  DateTime createdAt;

/// Create a copy of AdminCollection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminCollectionCopyWith<_AdminCollection> get copyWith => __$AdminCollectionCopyWithImpl<_AdminCollection>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdminCollectionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminCollection&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.owners, _owners)&&(identical(other.memberCount, memberCount) || other.memberCount == memberCount)&&(identical(other.require2fa, require2fa) || other.require2fa == require2fa)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(_owners),memberCount,require2fa,createdAt);
}

@override
String toString() {
    return 'AdminCollection(id: $id, name: $name, owners: $owners, memberCount: $memberCount, require2fa: $require2fa, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$AdminCollectionCopyWith<$Res> implements $AdminCollectionCopyWith<$Res> {
  factory _$AdminCollectionCopyWith(_AdminCollection value, $Res Function(_AdminCollection) _then) = __$AdminCollectionCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, List<String> owners, int memberCount, bool require2fa, DateTime createdAt
});




}
/// @nodoc
class __$AdminCollectionCopyWithImpl<$Res>
    implements _$AdminCollectionCopyWith<$Res> {
  __$AdminCollectionCopyWithImpl(this._self, this._then);

  final _AdminCollection _self;
  final $Res Function(_AdminCollection) _then;

/// Create a copy of AdminCollection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? owners = null,Object? memberCount = null,Object? require2fa = null,Object? createdAt = null,}) {
  return _then(_AdminCollection(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,owners: null == owners ? _self._owners : owners // ignore: cast_nullable_to_non_nullable
as List<String>,memberCount: null == memberCount ? _self.memberCount : memberCount // ignore: cast_nullable_to_non_nullable
as int,require2fa: null == require2fa ? _self.require2fa : require2fa // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$BrandingInput {

 String get appName;
/// Create a copy of BrandingInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BrandingInputCopyWith<BrandingInput> get copyWith => _$BrandingInputCopyWithImpl<BrandingInput>(this as BrandingInput, _$identity);

  /// Serializes this BrandingInput to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BrandingInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BrandingInput&&(identical(other.appName, _this.appName) || other.appName == _this.appName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BrandingInput;
  return Object.hash(runtimeType,_this.appName);
}

@override
String toString() {
  final _this = this as BrandingInput;
  return 'BrandingInput(appName: ${_this.appName})';
}


}

/// @nodoc
abstract mixin class $BrandingInputCopyWith<$Res>  {
  factory $BrandingInputCopyWith(BrandingInput value, $Res Function(BrandingInput) _then) = _$BrandingInputCopyWithImpl;
@useResult
$Res call({
 String appName
});




}
/// @nodoc
class _$BrandingInputCopyWithImpl<$Res>
    implements $BrandingInputCopyWith<$Res> {
  _$BrandingInputCopyWithImpl(this._self, this._then);

  final BrandingInput _self;
  final $Res Function(BrandingInput) _then;

/// Create a copy of BrandingInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? appName = null,}) {
  return _then(BrandingInput(
appName: null == appName ? _self.appName : appName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BrandingInput].
extension BrandingInputPatterns on BrandingInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BrandingInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BrandingInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BrandingInput value)  $default,){
final _that = this;
switch (_that) {
case _BrandingInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BrandingInput value)?  $default,){
final _that = this;
switch (_that) {
case _BrandingInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String appName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BrandingInput() when $default != null:
return $default(_that.appName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String appName)  $default,) {final _that = this;
switch (_that) {
case _BrandingInput():
return $default(_that.appName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String appName)?  $default,) {final _that = this;
switch (_that) {
case _BrandingInput() when $default != null:
return $default(_that.appName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BrandingInput implements BrandingInput {
  const _BrandingInput({required this.appName});
  factory _BrandingInput.fromJson(Map<String, dynamic> json) => _$BrandingInputFromJson(json);

@override final  String appName;

/// Create a copy of BrandingInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BrandingInputCopyWith<_BrandingInput> get copyWith => __$BrandingInputCopyWithImpl<_BrandingInput>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BrandingInputToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BrandingInput&&(identical(other.appName, appName) || other.appName == appName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,appName);
}

@override
String toString() {
    return 'BrandingInput(appName: $appName)';
}


}

/// @nodoc
abstract mixin class _$BrandingInputCopyWith<$Res> implements $BrandingInputCopyWith<$Res> {
  factory _$BrandingInputCopyWith(_BrandingInput value, $Res Function(_BrandingInput) _then) = __$BrandingInputCopyWithImpl;
@override @useResult
$Res call({
 String appName
});




}
/// @nodoc
class __$BrandingInputCopyWithImpl<$Res>
    implements _$BrandingInputCopyWith<$Res> {
  __$BrandingInputCopyWithImpl(this._self, this._then);

  final _BrandingInput _self;
  final $Res Function(_BrandingInput) _then;

/// Create a copy of BrandingInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? appName = null,}) {
  return _then(_BrandingInput(
appName: null == appName ? _self.appName : appName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$LandingPageContent {

 String get mode; String get customHtml;@JsonKey(includeFromJson: false, includeToJson: false) Map<String, dynamic> get source;
/// Create a copy of LandingPageContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LandingPageContentCopyWith<LandingPageContent> get copyWith => _$LandingPageContentCopyWithImpl<LandingPageContent>(this as LandingPageContent, _$identity);

  /// Serializes this LandingPageContent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LandingPageContent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LandingPageContent&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&(identical(other.customHtml, _this.customHtml) || other.customHtml == _this.customHtml)&&const DeepCollectionEquality().equals(other.source, _this.source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LandingPageContent;
  return Object.hash(runtimeType,_this.mode,_this.customHtml,const DeepCollectionEquality().hash(_this.source));
}

@override
String toString() {
  final _this = this as LandingPageContent;
  return 'LandingPageContent(mode: ${_this.mode}, customHtml: ${_this.customHtml}, source: ${_this.source})';
}


}

/// @nodoc
abstract mixin class $LandingPageContentCopyWith<$Res>  {
  factory $LandingPageContentCopyWith(LandingPageContent value, $Res Function(LandingPageContent) _then) = _$LandingPageContentCopyWithImpl;
@useResult
$Res call({
 String mode, String customHtml,@JsonKey(includeFromJson: false, includeToJson: false) Map<String, dynamic> source
});




}
/// @nodoc
class _$LandingPageContentCopyWithImpl<$Res>
    implements $LandingPageContentCopyWith<$Res> {
  _$LandingPageContentCopyWithImpl(this._self, this._then);

  final LandingPageContent _self;
  final $Res Function(LandingPageContent) _then;

/// Create a copy of LandingPageContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mode = null,Object? customHtml = null,Object? source = null,}) {
  return _then(LandingPageContent(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as String,customHtml: null == customHtml ? _self.customHtml : customHtml // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [LandingPageContent].
extension LandingPageContentPatterns on LandingPageContent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LandingPageContent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LandingPageContent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LandingPageContent value)  $default,){
final _that = this;
switch (_that) {
case _LandingPageContent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LandingPageContent value)?  $default,){
final _that = this;
switch (_that) {
case _LandingPageContent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String mode,  String customHtml, @JsonKey(includeFromJson: false, includeToJson: false)  Map<String, dynamic> source)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LandingPageContent() when $default != null:
return $default(_that.mode,_that.customHtml,_that.source);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String mode,  String customHtml, @JsonKey(includeFromJson: false, includeToJson: false)  Map<String, dynamic> source)  $default,) {final _that = this;
switch (_that) {
case _LandingPageContent():
return $default(_that.mode,_that.customHtml,_that.source);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String mode,  String customHtml, @JsonKey(includeFromJson: false, includeToJson: false)  Map<String, dynamic> source)?  $default,) {final _that = this;
switch (_that) {
case _LandingPageContent() when $default != null:
return $default(_that.mode,_that.customHtml,_that.source);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LandingPageContent implements LandingPageContent {
  const _LandingPageContent({this.mode = 'visual', this.customHtml = '', @JsonKey(includeFromJson: false, includeToJson: false)  Map<String, dynamic> source = const {}}): _source = source;
  factory _LandingPageContent.fromJson(Map<String, dynamic> json) => _$LandingPageContentFromJson(json);

@override@JsonKey() final  String mode;
@override@JsonKey() final  String customHtml;
 final  Map<String, dynamic> _source;
@override@JsonKey(includeFromJson: false, includeToJson: false) Map<String, dynamic> get source {
  if (_source is EqualUnmodifiableMapView) return _source;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_source);
}


/// Create a copy of LandingPageContent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LandingPageContentCopyWith<_LandingPageContent> get copyWith => __$LandingPageContentCopyWithImpl<_LandingPageContent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LandingPageContentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LandingPageContent&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.customHtml, customHtml) || other.customHtml == customHtml)&&const DeepCollectionEquality().equals(other.source, _source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,mode,customHtml,const DeepCollectionEquality().hash(_source));
}

@override
String toString() {
    return 'LandingPageContent(mode: $mode, customHtml: $customHtml, source: $source)';
}


}

/// @nodoc
abstract mixin class _$LandingPageContentCopyWith<$Res> implements $LandingPageContentCopyWith<$Res> {
  factory _$LandingPageContentCopyWith(_LandingPageContent value, $Res Function(_LandingPageContent) _then) = __$LandingPageContentCopyWithImpl;
@override @useResult
$Res call({
 String mode, String customHtml,@JsonKey(includeFromJson: false, includeToJson: false) Map<String, dynamic> source
});




}
/// @nodoc
class __$LandingPageContentCopyWithImpl<$Res>
    implements _$LandingPageContentCopyWith<$Res> {
  __$LandingPageContentCopyWithImpl(this._self, this._then);

  final _LandingPageContent _self;
  final $Res Function(_LandingPageContent) _then;

/// Create a copy of LandingPageContent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mode = null,Object? customHtml = null,Object? source = null,}) {
  return _then(_LandingPageContent(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as String,customHtml: null == customHtml ? _self.customHtml : customHtml // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self._source : source // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$AuthProvider {

 String get id; String get slug; String get type; String? get preset; bool get enabled; String get displayName; String get clientId; String? get issuerUrl; String? get authUrl; String? get tokenUrl; String? get userinfoUrl; List<String> get scopes; bool get autoRegister; bool get autoRedirect; List<String> get allowedDomains; List<String> get allowedGroups; String? get groupClaim; String get emailClaim; String get nameClaim; String? get buttonText;
/// Create a copy of AuthProvider
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthProviderCopyWith<AuthProvider> get copyWith => _$AuthProviderCopyWithImpl<AuthProvider>(this as AuthProvider, _$identity);

  /// Serializes this AuthProvider to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AuthProvider;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthProvider&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.preset, _this.preset) || other.preset == _this.preset)&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.displayName, _this.displayName) || other.displayName == _this.displayName)&&(identical(other.clientId, _this.clientId) || other.clientId == _this.clientId)&&(identical(other.issuerUrl, _this.issuerUrl) || other.issuerUrl == _this.issuerUrl)&&(identical(other.authUrl, _this.authUrl) || other.authUrl == _this.authUrl)&&(identical(other.tokenUrl, _this.tokenUrl) || other.tokenUrl == _this.tokenUrl)&&(identical(other.userinfoUrl, _this.userinfoUrl) || other.userinfoUrl == _this.userinfoUrl)&&const DeepCollectionEquality().equals(other.scopes, _this.scopes)&&(identical(other.autoRegister, _this.autoRegister) || other.autoRegister == _this.autoRegister)&&(identical(other.autoRedirect, _this.autoRedirect) || other.autoRedirect == _this.autoRedirect)&&const DeepCollectionEquality().equals(other.allowedDomains, _this.allowedDomains)&&const DeepCollectionEquality().equals(other.allowedGroups, _this.allowedGroups)&&(identical(other.groupClaim, _this.groupClaim) || other.groupClaim == _this.groupClaim)&&(identical(other.emailClaim, _this.emailClaim) || other.emailClaim == _this.emailClaim)&&(identical(other.nameClaim, _this.nameClaim) || other.nameClaim == _this.nameClaim)&&(identical(other.buttonText, _this.buttonText) || other.buttonText == _this.buttonText));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AuthProvider;
  return Object.hashAll([runtimeType,_this.id,_this.slug,_this.type,_this.preset,_this.enabled,_this.displayName,_this.clientId,_this.issuerUrl,_this.authUrl,_this.tokenUrl,_this.userinfoUrl,const DeepCollectionEquality().hash(_this.scopes),_this.autoRegister,_this.autoRedirect,const DeepCollectionEquality().hash(_this.allowedDomains),const DeepCollectionEquality().hash(_this.allowedGroups),_this.groupClaim,_this.emailClaim,_this.nameClaim,_this.buttonText]);
}

@override
String toString() {
  final _this = this as AuthProvider;
  return 'AuthProvider(id: ${_this.id}, slug: ${_this.slug}, type: ${_this.type}, preset: ${_this.preset}, enabled: ${_this.enabled}, displayName: ${_this.displayName}, clientId: ${_this.clientId}, issuerUrl: ${_this.issuerUrl}, authUrl: ${_this.authUrl}, tokenUrl: ${_this.tokenUrl}, userinfoUrl: ${_this.userinfoUrl}, scopes: ${_this.scopes}, autoRegister: ${_this.autoRegister}, autoRedirect: ${_this.autoRedirect}, allowedDomains: ${_this.allowedDomains}, allowedGroups: ${_this.allowedGroups}, groupClaim: ${_this.groupClaim}, emailClaim: ${_this.emailClaim}, nameClaim: ${_this.nameClaim}, buttonText: ${_this.buttonText})';
}


}

/// @nodoc
abstract mixin class $AuthProviderCopyWith<$Res>  {
  factory $AuthProviderCopyWith(AuthProvider value, $Res Function(AuthProvider) _then) = _$AuthProviderCopyWithImpl;
@useResult
$Res call({
 String id, String slug, String type, String? preset, bool enabled, String displayName, String clientId, String? issuerUrl, String? authUrl, String? tokenUrl, String? userinfoUrl, List<String> scopes, bool autoRegister, bool autoRedirect, List<String> allowedDomains, List<String> allowedGroups, String? groupClaim, String emailClaim, String nameClaim, String? buttonText
});




}
/// @nodoc
class _$AuthProviderCopyWithImpl<$Res>
    implements $AuthProviderCopyWith<$Res> {
  _$AuthProviderCopyWithImpl(this._self, this._then);

  final AuthProvider _self;
  final $Res Function(AuthProvider) _then;

/// Create a copy of AuthProvider
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? slug = null,Object? type = null,Object? preset = freezed,Object? enabled = null,Object? displayName = null,Object? clientId = null,Object? issuerUrl = freezed,Object? authUrl = freezed,Object? tokenUrl = freezed,Object? userinfoUrl = freezed,Object? scopes = null,Object? autoRegister = null,Object? autoRedirect = null,Object? allowedDomains = null,Object? allowedGroups = null,Object? groupClaim = freezed,Object? emailClaim = null,Object? nameClaim = null,Object? buttonText = freezed,}) {
  return _then(AuthProvider(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,preset: freezed == preset ? _self.preset : preset // ignore: cast_nullable_to_non_nullable
as String?,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,clientId: null == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String,issuerUrl: freezed == issuerUrl ? _self.issuerUrl : issuerUrl // ignore: cast_nullable_to_non_nullable
as String?,authUrl: freezed == authUrl ? _self.authUrl : authUrl // ignore: cast_nullable_to_non_nullable
as String?,tokenUrl: freezed == tokenUrl ? _self.tokenUrl : tokenUrl // ignore: cast_nullable_to_non_nullable
as String?,userinfoUrl: freezed == userinfoUrl ? _self.userinfoUrl : userinfoUrl // ignore: cast_nullable_to_non_nullable
as String?,scopes: null == scopes ? _self.scopes : scopes // ignore: cast_nullable_to_non_nullable
as List<String>,autoRegister: null == autoRegister ? _self.autoRegister : autoRegister // ignore: cast_nullable_to_non_nullable
as bool,autoRedirect: null == autoRedirect ? _self.autoRedirect : autoRedirect // ignore: cast_nullable_to_non_nullable
as bool,allowedDomains: null == allowedDomains ? _self.allowedDomains : allowedDomains // ignore: cast_nullable_to_non_nullable
as List<String>,allowedGroups: null == allowedGroups ? _self.allowedGroups : allowedGroups // ignore: cast_nullable_to_non_nullable
as List<String>,groupClaim: freezed == groupClaim ? _self.groupClaim : groupClaim // ignore: cast_nullable_to_non_nullable
as String?,emailClaim: null == emailClaim ? _self.emailClaim : emailClaim // ignore: cast_nullable_to_non_nullable
as String,nameClaim: null == nameClaim ? _self.nameClaim : nameClaim // ignore: cast_nullable_to_non_nullable
as String,buttonText: freezed == buttonText ? _self.buttonText : buttonText // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthProvider].
extension AuthProviderPatterns on AuthProvider {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthProvider value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthProvider() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthProvider value)  $default,){
final _that = this;
switch (_that) {
case _AuthProvider():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthProvider value)?  $default,){
final _that = this;
switch (_that) {
case _AuthProvider() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String slug,  String type,  String? preset,  bool enabled,  String displayName,  String clientId,  String? issuerUrl,  String? authUrl,  String? tokenUrl,  String? userinfoUrl,  List<String> scopes,  bool autoRegister,  bool autoRedirect,  List<String> allowedDomains,  List<String> allowedGroups,  String? groupClaim,  String emailClaim,  String nameClaim,  String? buttonText)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthProvider() when $default != null:
return $default(_that.id,_that.slug,_that.type,_that.preset,_that.enabled,_that.displayName,_that.clientId,_that.issuerUrl,_that.authUrl,_that.tokenUrl,_that.userinfoUrl,_that.scopes,_that.autoRegister,_that.autoRedirect,_that.allowedDomains,_that.allowedGroups,_that.groupClaim,_that.emailClaim,_that.nameClaim,_that.buttonText);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String slug,  String type,  String? preset,  bool enabled,  String displayName,  String clientId,  String? issuerUrl,  String? authUrl,  String? tokenUrl,  String? userinfoUrl,  List<String> scopes,  bool autoRegister,  bool autoRedirect,  List<String> allowedDomains,  List<String> allowedGroups,  String? groupClaim,  String emailClaim,  String nameClaim,  String? buttonText)  $default,) {final _that = this;
switch (_that) {
case _AuthProvider():
return $default(_that.id,_that.slug,_that.type,_that.preset,_that.enabled,_that.displayName,_that.clientId,_that.issuerUrl,_that.authUrl,_that.tokenUrl,_that.userinfoUrl,_that.scopes,_that.autoRegister,_that.autoRedirect,_that.allowedDomains,_that.allowedGroups,_that.groupClaim,_that.emailClaim,_that.nameClaim,_that.buttonText);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String slug,  String type,  String? preset,  bool enabled,  String displayName,  String clientId,  String? issuerUrl,  String? authUrl,  String? tokenUrl,  String? userinfoUrl,  List<String> scopes,  bool autoRegister,  bool autoRedirect,  List<String> allowedDomains,  List<String> allowedGroups,  String? groupClaim,  String emailClaim,  String nameClaim,  String? buttonText)?  $default,) {final _that = this;
switch (_that) {
case _AuthProvider() when $default != null:
return $default(_that.id,_that.slug,_that.type,_that.preset,_that.enabled,_that.displayName,_that.clientId,_that.issuerUrl,_that.authUrl,_that.tokenUrl,_that.userinfoUrl,_that.scopes,_that.autoRegister,_that.autoRedirect,_that.allowedDomains,_that.allowedGroups,_that.groupClaim,_that.emailClaim,_that.nameClaim,_that.buttonText);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthProvider implements AuthProvider {
  const _AuthProvider({this.id = '', required this.slug, this.type = 'oidc', this.preset, this.enabled = false, this.displayName = '', this.clientId = '', this.issuerUrl, this.authUrl, this.tokenUrl, this.userinfoUrl,  List<String> scopes = const [], this.autoRegister = false, this.autoRedirect = false,  List<String> allowedDomains = const [],  List<String> allowedGroups = const [], this.groupClaim, this.emailClaim = 'email', this.nameClaim = 'name', this.buttonText}): _scopes = scopes,_allowedDomains = allowedDomains,_allowedGroups = allowedGroups;
  factory _AuthProvider.fromJson(Map<String, dynamic> json) => _$AuthProviderFromJson(json);

@override@JsonKey() final  String id;
@override final  String slug;
@override@JsonKey() final  String type;
@override final  String? preset;
@override@JsonKey() final  bool enabled;
@override@JsonKey() final  String displayName;
@override@JsonKey() final  String clientId;
@override final  String? issuerUrl;
@override final  String? authUrl;
@override final  String? tokenUrl;
@override final  String? userinfoUrl;
 final  List<String> _scopes;
@override@JsonKey() List<String> get scopes {
  if (_scopes is EqualUnmodifiableListView) return _scopes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_scopes);
}

@override@JsonKey() final  bool autoRegister;
@override@JsonKey() final  bool autoRedirect;
 final  List<String> _allowedDomains;
@override@JsonKey() List<String> get allowedDomains {
  if (_allowedDomains is EqualUnmodifiableListView) return _allowedDomains;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allowedDomains);
}

 final  List<String> _allowedGroups;
@override@JsonKey() List<String> get allowedGroups {
  if (_allowedGroups is EqualUnmodifiableListView) return _allowedGroups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allowedGroups);
}

@override final  String? groupClaim;
@override@JsonKey() final  String emailClaim;
@override@JsonKey() final  String nameClaim;
@override final  String? buttonText;

/// Create a copy of AuthProvider
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthProviderCopyWith<_AuthProvider> get copyWith => __$AuthProviderCopyWithImpl<_AuthProvider>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthProviderToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthProvider&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.type, type) || other.type == type)&&(identical(other.preset, preset) || other.preset == preset)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.issuerUrl, issuerUrl) || other.issuerUrl == issuerUrl)&&(identical(other.authUrl, authUrl) || other.authUrl == authUrl)&&(identical(other.tokenUrl, tokenUrl) || other.tokenUrl == tokenUrl)&&(identical(other.userinfoUrl, userinfoUrl) || other.userinfoUrl == userinfoUrl)&&const DeepCollectionEquality().equals(other.scopes, _scopes)&&(identical(other.autoRegister, autoRegister) || other.autoRegister == autoRegister)&&(identical(other.autoRedirect, autoRedirect) || other.autoRedirect == autoRedirect)&&const DeepCollectionEquality().equals(other.allowedDomains, _allowedDomains)&&const DeepCollectionEquality().equals(other.allowedGroups, _allowedGroups)&&(identical(other.groupClaim, groupClaim) || other.groupClaim == groupClaim)&&(identical(other.emailClaim, emailClaim) || other.emailClaim == emailClaim)&&(identical(other.nameClaim, nameClaim) || other.nameClaim == nameClaim)&&(identical(other.buttonText, buttonText) || other.buttonText == buttonText));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,slug,type,preset,enabled,displayName,clientId,issuerUrl,authUrl,tokenUrl,userinfoUrl,const DeepCollectionEquality().hash(_scopes),autoRegister,autoRedirect,const DeepCollectionEquality().hash(_allowedDomains),const DeepCollectionEquality().hash(_allowedGroups),groupClaim,emailClaim,nameClaim,buttonText]);
}

@override
String toString() {
    return 'AuthProvider(id: $id, slug: $slug, type: $type, preset: $preset, enabled: $enabled, displayName: $displayName, clientId: $clientId, issuerUrl: $issuerUrl, authUrl: $authUrl, tokenUrl: $tokenUrl, userinfoUrl: $userinfoUrl, scopes: $scopes, autoRegister: $autoRegister, autoRedirect: $autoRedirect, allowedDomains: $allowedDomains, allowedGroups: $allowedGroups, groupClaim: $groupClaim, emailClaim: $emailClaim, nameClaim: $nameClaim, buttonText: $buttonText)';
}


}

/// @nodoc
abstract mixin class _$AuthProviderCopyWith<$Res> implements $AuthProviderCopyWith<$Res> {
  factory _$AuthProviderCopyWith(_AuthProvider value, $Res Function(_AuthProvider) _then) = __$AuthProviderCopyWithImpl;
@override @useResult
$Res call({
 String id, String slug, String type, String? preset, bool enabled, String displayName, String clientId, String? issuerUrl, String? authUrl, String? tokenUrl, String? userinfoUrl, List<String> scopes, bool autoRegister, bool autoRedirect, List<String> allowedDomains, List<String> allowedGroups, String? groupClaim, String emailClaim, String nameClaim, String? buttonText
});




}
/// @nodoc
class __$AuthProviderCopyWithImpl<$Res>
    implements _$AuthProviderCopyWith<$Res> {
  __$AuthProviderCopyWithImpl(this._self, this._then);

  final _AuthProvider _self;
  final $Res Function(_AuthProvider) _then;

/// Create a copy of AuthProvider
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? slug = null,Object? type = null,Object? preset = freezed,Object? enabled = null,Object? displayName = null,Object? clientId = null,Object? issuerUrl = freezed,Object? authUrl = freezed,Object? tokenUrl = freezed,Object? userinfoUrl = freezed,Object? scopes = null,Object? autoRegister = null,Object? autoRedirect = null,Object? allowedDomains = null,Object? allowedGroups = null,Object? groupClaim = freezed,Object? emailClaim = null,Object? nameClaim = null,Object? buttonText = freezed,}) {
  return _then(_AuthProvider(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,preset: freezed == preset ? _self.preset : preset // ignore: cast_nullable_to_non_nullable
as String?,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,clientId: null == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String,issuerUrl: freezed == issuerUrl ? _self.issuerUrl : issuerUrl // ignore: cast_nullable_to_non_nullable
as String?,authUrl: freezed == authUrl ? _self.authUrl : authUrl // ignore: cast_nullable_to_non_nullable
as String?,tokenUrl: freezed == tokenUrl ? _self.tokenUrl : tokenUrl // ignore: cast_nullable_to_non_nullable
as String?,userinfoUrl: freezed == userinfoUrl ? _self.userinfoUrl : userinfoUrl // ignore: cast_nullable_to_non_nullable
as String?,scopes: null == scopes ? _self._scopes : scopes // ignore: cast_nullable_to_non_nullable
as List<String>,autoRegister: null == autoRegister ? _self.autoRegister : autoRegister // ignore: cast_nullable_to_non_nullable
as bool,autoRedirect: null == autoRedirect ? _self.autoRedirect : autoRedirect // ignore: cast_nullable_to_non_nullable
as bool,allowedDomains: null == allowedDomains ? _self._allowedDomains : allowedDomains // ignore: cast_nullable_to_non_nullable
as List<String>,allowedGroups: null == allowedGroups ? _self._allowedGroups : allowedGroups // ignore: cast_nullable_to_non_nullable
as List<String>,groupClaim: freezed == groupClaim ? _self.groupClaim : groupClaim // ignore: cast_nullable_to_non_nullable
as String?,emailClaim: null == emailClaim ? _self.emailClaim : emailClaim // ignore: cast_nullable_to_non_nullable
as String,nameClaim: null == nameClaim ? _self.nameClaim : nameClaim // ignore: cast_nullable_to_non_nullable
as String,buttonText: freezed == buttonText ? _self.buttonText : buttonText // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AuthProviderInput {

 String get slug; String get type; String? get preset; bool get enabled; String get displayName; String get clientId; String get clientSecret; String? get issuerUrl; String? get authUrl; String? get tokenUrl; String? get userinfoUrl; List<String> get scopes; bool get autoRegister; bool get autoRedirect; List<String> get allowedDomains; List<String> get allowedGroups; String? get groupClaim; String get emailClaim; String get nameClaim; String? get buttonText;
/// Create a copy of AuthProviderInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthProviderInputCopyWith<AuthProviderInput> get copyWith => _$AuthProviderInputCopyWithImpl<AuthProviderInput>(this as AuthProviderInput, _$identity);

  /// Serializes this AuthProviderInput to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AuthProviderInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthProviderInput&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.preset, _this.preset) || other.preset == _this.preset)&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.displayName, _this.displayName) || other.displayName == _this.displayName)&&(identical(other.clientId, _this.clientId) || other.clientId == _this.clientId)&&(identical(other.clientSecret, _this.clientSecret) || other.clientSecret == _this.clientSecret)&&(identical(other.issuerUrl, _this.issuerUrl) || other.issuerUrl == _this.issuerUrl)&&(identical(other.authUrl, _this.authUrl) || other.authUrl == _this.authUrl)&&(identical(other.tokenUrl, _this.tokenUrl) || other.tokenUrl == _this.tokenUrl)&&(identical(other.userinfoUrl, _this.userinfoUrl) || other.userinfoUrl == _this.userinfoUrl)&&const DeepCollectionEquality().equals(other.scopes, _this.scopes)&&(identical(other.autoRegister, _this.autoRegister) || other.autoRegister == _this.autoRegister)&&(identical(other.autoRedirect, _this.autoRedirect) || other.autoRedirect == _this.autoRedirect)&&const DeepCollectionEquality().equals(other.allowedDomains, _this.allowedDomains)&&const DeepCollectionEquality().equals(other.allowedGroups, _this.allowedGroups)&&(identical(other.groupClaim, _this.groupClaim) || other.groupClaim == _this.groupClaim)&&(identical(other.emailClaim, _this.emailClaim) || other.emailClaim == _this.emailClaim)&&(identical(other.nameClaim, _this.nameClaim) || other.nameClaim == _this.nameClaim)&&(identical(other.buttonText, _this.buttonText) || other.buttonText == _this.buttonText));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AuthProviderInput;
  return Object.hashAll([runtimeType,_this.slug,_this.type,_this.preset,_this.enabled,_this.displayName,_this.clientId,_this.clientSecret,_this.issuerUrl,_this.authUrl,_this.tokenUrl,_this.userinfoUrl,const DeepCollectionEquality().hash(_this.scopes),_this.autoRegister,_this.autoRedirect,const DeepCollectionEquality().hash(_this.allowedDomains),const DeepCollectionEquality().hash(_this.allowedGroups),_this.groupClaim,_this.emailClaim,_this.nameClaim,_this.buttonText]);
}

@override
String toString() {
  final _this = this as AuthProviderInput;
  return 'AuthProviderInput(slug: ${_this.slug}, type: ${_this.type}, preset: ${_this.preset}, enabled: ${_this.enabled}, displayName: ${_this.displayName}, clientId: ${_this.clientId}, clientSecret: ${_this.clientSecret}, issuerUrl: ${_this.issuerUrl}, authUrl: ${_this.authUrl}, tokenUrl: ${_this.tokenUrl}, userinfoUrl: ${_this.userinfoUrl}, scopes: ${_this.scopes}, autoRegister: ${_this.autoRegister}, autoRedirect: ${_this.autoRedirect}, allowedDomains: ${_this.allowedDomains}, allowedGroups: ${_this.allowedGroups}, groupClaim: ${_this.groupClaim}, emailClaim: ${_this.emailClaim}, nameClaim: ${_this.nameClaim}, buttonText: ${_this.buttonText})';
}


}

/// @nodoc
abstract mixin class $AuthProviderInputCopyWith<$Res>  {
  factory $AuthProviderInputCopyWith(AuthProviderInput value, $Res Function(AuthProviderInput) _then) = _$AuthProviderInputCopyWithImpl;
@useResult
$Res call({
 String slug, String type, String? preset, bool enabled, String displayName, String clientId, String clientSecret, String? issuerUrl, String? authUrl, String? tokenUrl, String? userinfoUrl, List<String> scopes, bool autoRegister, bool autoRedirect, List<String> allowedDomains, List<String> allowedGroups, String? groupClaim, String emailClaim, String nameClaim, String? buttonText
});




}
/// @nodoc
class _$AuthProviderInputCopyWithImpl<$Res>
    implements $AuthProviderInputCopyWith<$Res> {
  _$AuthProviderInputCopyWithImpl(this._self, this._then);

  final AuthProviderInput _self;
  final $Res Function(AuthProviderInput) _then;

/// Create a copy of AuthProviderInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? slug = null,Object? type = null,Object? preset = freezed,Object? enabled = null,Object? displayName = null,Object? clientId = null,Object? clientSecret = null,Object? issuerUrl = freezed,Object? authUrl = freezed,Object? tokenUrl = freezed,Object? userinfoUrl = freezed,Object? scopes = null,Object? autoRegister = null,Object? autoRedirect = null,Object? allowedDomains = null,Object? allowedGroups = null,Object? groupClaim = freezed,Object? emailClaim = null,Object? nameClaim = null,Object? buttonText = freezed,}) {
  return _then(AuthProviderInput(
slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,preset: freezed == preset ? _self.preset : preset // ignore: cast_nullable_to_non_nullable
as String?,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,clientId: null == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String,clientSecret: null == clientSecret ? _self.clientSecret : clientSecret // ignore: cast_nullable_to_non_nullable
as String,issuerUrl: freezed == issuerUrl ? _self.issuerUrl : issuerUrl // ignore: cast_nullable_to_non_nullable
as String?,authUrl: freezed == authUrl ? _self.authUrl : authUrl // ignore: cast_nullable_to_non_nullable
as String?,tokenUrl: freezed == tokenUrl ? _self.tokenUrl : tokenUrl // ignore: cast_nullable_to_non_nullable
as String?,userinfoUrl: freezed == userinfoUrl ? _self.userinfoUrl : userinfoUrl // ignore: cast_nullable_to_non_nullable
as String?,scopes: null == scopes ? _self.scopes : scopes // ignore: cast_nullable_to_non_nullable
as List<String>,autoRegister: null == autoRegister ? _self.autoRegister : autoRegister // ignore: cast_nullable_to_non_nullable
as bool,autoRedirect: null == autoRedirect ? _self.autoRedirect : autoRedirect // ignore: cast_nullable_to_non_nullable
as bool,allowedDomains: null == allowedDomains ? _self.allowedDomains : allowedDomains // ignore: cast_nullable_to_non_nullable
as List<String>,allowedGroups: null == allowedGroups ? _self.allowedGroups : allowedGroups // ignore: cast_nullable_to_non_nullable
as List<String>,groupClaim: freezed == groupClaim ? _self.groupClaim : groupClaim // ignore: cast_nullable_to_non_nullable
as String?,emailClaim: null == emailClaim ? _self.emailClaim : emailClaim // ignore: cast_nullable_to_non_nullable
as String,nameClaim: null == nameClaim ? _self.nameClaim : nameClaim // ignore: cast_nullable_to_non_nullable
as String,buttonText: freezed == buttonText ? _self.buttonText : buttonText // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthProviderInput].
extension AuthProviderInputPatterns on AuthProviderInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthProviderInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthProviderInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthProviderInput value)  $default,){
final _that = this;
switch (_that) {
case _AuthProviderInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthProviderInput value)?  $default,){
final _that = this;
switch (_that) {
case _AuthProviderInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String slug,  String type,  String? preset,  bool enabled,  String displayName,  String clientId,  String clientSecret,  String? issuerUrl,  String? authUrl,  String? tokenUrl,  String? userinfoUrl,  List<String> scopes,  bool autoRegister,  bool autoRedirect,  List<String> allowedDomains,  List<String> allowedGroups,  String? groupClaim,  String emailClaim,  String nameClaim,  String? buttonText)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthProviderInput() when $default != null:
return $default(_that.slug,_that.type,_that.preset,_that.enabled,_that.displayName,_that.clientId,_that.clientSecret,_that.issuerUrl,_that.authUrl,_that.tokenUrl,_that.userinfoUrl,_that.scopes,_that.autoRegister,_that.autoRedirect,_that.allowedDomains,_that.allowedGroups,_that.groupClaim,_that.emailClaim,_that.nameClaim,_that.buttonText);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String slug,  String type,  String? preset,  bool enabled,  String displayName,  String clientId,  String clientSecret,  String? issuerUrl,  String? authUrl,  String? tokenUrl,  String? userinfoUrl,  List<String> scopes,  bool autoRegister,  bool autoRedirect,  List<String> allowedDomains,  List<String> allowedGroups,  String? groupClaim,  String emailClaim,  String nameClaim,  String? buttonText)  $default,) {final _that = this;
switch (_that) {
case _AuthProviderInput():
return $default(_that.slug,_that.type,_that.preset,_that.enabled,_that.displayName,_that.clientId,_that.clientSecret,_that.issuerUrl,_that.authUrl,_that.tokenUrl,_that.userinfoUrl,_that.scopes,_that.autoRegister,_that.autoRedirect,_that.allowedDomains,_that.allowedGroups,_that.groupClaim,_that.emailClaim,_that.nameClaim,_that.buttonText);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String slug,  String type,  String? preset,  bool enabled,  String displayName,  String clientId,  String clientSecret,  String? issuerUrl,  String? authUrl,  String? tokenUrl,  String? userinfoUrl,  List<String> scopes,  bool autoRegister,  bool autoRedirect,  List<String> allowedDomains,  List<String> allowedGroups,  String? groupClaim,  String emailClaim,  String nameClaim,  String? buttonText)?  $default,) {final _that = this;
switch (_that) {
case _AuthProviderInput() when $default != null:
return $default(_that.slug,_that.type,_that.preset,_that.enabled,_that.displayName,_that.clientId,_that.clientSecret,_that.issuerUrl,_that.authUrl,_that.tokenUrl,_that.userinfoUrl,_that.scopes,_that.autoRegister,_that.autoRedirect,_that.allowedDomains,_that.allowedGroups,_that.groupClaim,_that.emailClaim,_that.nameClaim,_that.buttonText);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthProviderInput implements AuthProviderInput {
  const _AuthProviderInput({required this.slug, this.type = 'oidc', this.preset, this.enabled = true, required this.displayName, required this.clientId, this.clientSecret = '', this.issuerUrl, this.authUrl, this.tokenUrl, this.userinfoUrl,  List<String> scopes = const [], this.autoRegister = false, this.autoRedirect = false,  List<String> allowedDomains = const [],  List<String> allowedGroups = const [], this.groupClaim, this.emailClaim = 'email', this.nameClaim = 'name', this.buttonText}): _scopes = scopes,_allowedDomains = allowedDomains,_allowedGroups = allowedGroups;
  factory _AuthProviderInput.fromJson(Map<String, dynamic> json) => _$AuthProviderInputFromJson(json);

@override final  String slug;
@override@JsonKey() final  String type;
@override final  String? preset;
@override@JsonKey() final  bool enabled;
@override final  String displayName;
@override final  String clientId;
@override@JsonKey() final  String clientSecret;
@override final  String? issuerUrl;
@override final  String? authUrl;
@override final  String? tokenUrl;
@override final  String? userinfoUrl;
 final  List<String> _scopes;
@override@JsonKey() List<String> get scopes {
  if (_scopes is EqualUnmodifiableListView) return _scopes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_scopes);
}

@override@JsonKey() final  bool autoRegister;
@override@JsonKey() final  bool autoRedirect;
 final  List<String> _allowedDomains;
@override@JsonKey() List<String> get allowedDomains {
  if (_allowedDomains is EqualUnmodifiableListView) return _allowedDomains;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allowedDomains);
}

 final  List<String> _allowedGroups;
@override@JsonKey() List<String> get allowedGroups {
  if (_allowedGroups is EqualUnmodifiableListView) return _allowedGroups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allowedGroups);
}

@override final  String? groupClaim;
@override@JsonKey() final  String emailClaim;
@override@JsonKey() final  String nameClaim;
@override final  String? buttonText;

/// Create a copy of AuthProviderInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthProviderInputCopyWith<_AuthProviderInput> get copyWith => __$AuthProviderInputCopyWithImpl<_AuthProviderInput>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthProviderInputToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthProviderInput&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.type, type) || other.type == type)&&(identical(other.preset, preset) || other.preset == preset)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.clientSecret, clientSecret) || other.clientSecret == clientSecret)&&(identical(other.issuerUrl, issuerUrl) || other.issuerUrl == issuerUrl)&&(identical(other.authUrl, authUrl) || other.authUrl == authUrl)&&(identical(other.tokenUrl, tokenUrl) || other.tokenUrl == tokenUrl)&&(identical(other.userinfoUrl, userinfoUrl) || other.userinfoUrl == userinfoUrl)&&const DeepCollectionEquality().equals(other.scopes, _scopes)&&(identical(other.autoRegister, autoRegister) || other.autoRegister == autoRegister)&&(identical(other.autoRedirect, autoRedirect) || other.autoRedirect == autoRedirect)&&const DeepCollectionEquality().equals(other.allowedDomains, _allowedDomains)&&const DeepCollectionEquality().equals(other.allowedGroups, _allowedGroups)&&(identical(other.groupClaim, groupClaim) || other.groupClaim == groupClaim)&&(identical(other.emailClaim, emailClaim) || other.emailClaim == emailClaim)&&(identical(other.nameClaim, nameClaim) || other.nameClaim == nameClaim)&&(identical(other.buttonText, buttonText) || other.buttonText == buttonText));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,slug,type,preset,enabled,displayName,clientId,clientSecret,issuerUrl,authUrl,tokenUrl,userinfoUrl,const DeepCollectionEquality().hash(_scopes),autoRegister,autoRedirect,const DeepCollectionEquality().hash(_allowedDomains),const DeepCollectionEquality().hash(_allowedGroups),groupClaim,emailClaim,nameClaim,buttonText]);
}

@override
String toString() {
    return 'AuthProviderInput(slug: $slug, type: $type, preset: $preset, enabled: $enabled, displayName: $displayName, clientId: $clientId, clientSecret: $clientSecret, issuerUrl: $issuerUrl, authUrl: $authUrl, tokenUrl: $tokenUrl, userinfoUrl: $userinfoUrl, scopes: $scopes, autoRegister: $autoRegister, autoRedirect: $autoRedirect, allowedDomains: $allowedDomains, allowedGroups: $allowedGroups, groupClaim: $groupClaim, emailClaim: $emailClaim, nameClaim: $nameClaim, buttonText: $buttonText)';
}


}

/// @nodoc
abstract mixin class _$AuthProviderInputCopyWith<$Res> implements $AuthProviderInputCopyWith<$Res> {
  factory _$AuthProviderInputCopyWith(_AuthProviderInput value, $Res Function(_AuthProviderInput) _then) = __$AuthProviderInputCopyWithImpl;
@override @useResult
$Res call({
 String slug, String type, String? preset, bool enabled, String displayName, String clientId, String clientSecret, String? issuerUrl, String? authUrl, String? tokenUrl, String? userinfoUrl, List<String> scopes, bool autoRegister, bool autoRedirect, List<String> allowedDomains, List<String> allowedGroups, String? groupClaim, String emailClaim, String nameClaim, String? buttonText
});




}
/// @nodoc
class __$AuthProviderInputCopyWithImpl<$Res>
    implements _$AuthProviderInputCopyWith<$Res> {
  __$AuthProviderInputCopyWithImpl(this._self, this._then);

  final _AuthProviderInput _self;
  final $Res Function(_AuthProviderInput) _then;

/// Create a copy of AuthProviderInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? slug = null,Object? type = null,Object? preset = freezed,Object? enabled = null,Object? displayName = null,Object? clientId = null,Object? clientSecret = null,Object? issuerUrl = freezed,Object? authUrl = freezed,Object? tokenUrl = freezed,Object? userinfoUrl = freezed,Object? scopes = null,Object? autoRegister = null,Object? autoRedirect = null,Object? allowedDomains = null,Object? allowedGroups = null,Object? groupClaim = freezed,Object? emailClaim = null,Object? nameClaim = null,Object? buttonText = freezed,}) {
  return _then(_AuthProviderInput(
slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,preset: freezed == preset ? _self.preset : preset // ignore: cast_nullable_to_non_nullable
as String?,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,clientId: null == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String,clientSecret: null == clientSecret ? _self.clientSecret : clientSecret // ignore: cast_nullable_to_non_nullable
as String,issuerUrl: freezed == issuerUrl ? _self.issuerUrl : issuerUrl // ignore: cast_nullable_to_non_nullable
as String?,authUrl: freezed == authUrl ? _self.authUrl : authUrl // ignore: cast_nullable_to_non_nullable
as String?,tokenUrl: freezed == tokenUrl ? _self.tokenUrl : tokenUrl // ignore: cast_nullable_to_non_nullable
as String?,userinfoUrl: freezed == userinfoUrl ? _self.userinfoUrl : userinfoUrl // ignore: cast_nullable_to_non_nullable
as String?,scopes: null == scopes ? _self._scopes : scopes // ignore: cast_nullable_to_non_nullable
as List<String>,autoRegister: null == autoRegister ? _self.autoRegister : autoRegister // ignore: cast_nullable_to_non_nullable
as bool,autoRedirect: null == autoRedirect ? _self.autoRedirect : autoRedirect // ignore: cast_nullable_to_non_nullable
as bool,allowedDomains: null == allowedDomains ? _self._allowedDomains : allowedDomains // ignore: cast_nullable_to_non_nullable
as List<String>,allowedGroups: null == allowedGroups ? _self._allowedGroups : allowedGroups // ignore: cast_nullable_to_non_nullable
as List<String>,groupClaim: freezed == groupClaim ? _self.groupClaim : groupClaim // ignore: cast_nullable_to_non_nullable
as String?,emailClaim: null == emailClaim ? _self.emailClaim : emailClaim // ignore: cast_nullable_to_non_nullable
as String,nameClaim: null == nameClaim ? _self.nameClaim : nameClaim // ignore: cast_nullable_to_non_nullable
as String,buttonText: freezed == buttonText ? _self.buttonText : buttonText // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$McpConfig {

 int get version; bool get enabled;@JsonKey(name: 'access_level') String get accessLevel; Map<String, dynamic> get modules;@JsonKey(name: 'admin_operations') bool get adminOperations;
/// Create a copy of McpConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$McpConfigCopyWith<McpConfig> get copyWith => _$McpConfigCopyWithImpl<McpConfig>(this as McpConfig, _$identity);

  /// Serializes this McpConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as McpConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is McpConfig&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.accessLevel, _this.accessLevel) || other.accessLevel == _this.accessLevel)&&const DeepCollectionEquality().equals(other.modules, _this.modules)&&(identical(other.adminOperations, _this.adminOperations) || other.adminOperations == _this.adminOperations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as McpConfig;
  return Object.hash(runtimeType,_this.version,_this.enabled,_this.accessLevel,const DeepCollectionEquality().hash(_this.modules),_this.adminOperations);
}

@override
String toString() {
  final _this = this as McpConfig;
  return 'McpConfig(version: ${_this.version}, enabled: ${_this.enabled}, accessLevel: ${_this.accessLevel}, modules: ${_this.modules}, adminOperations: ${_this.adminOperations})';
}


}

/// @nodoc
abstract mixin class $McpConfigCopyWith<$Res>  {
  factory $McpConfigCopyWith(McpConfig value, $Res Function(McpConfig) _then) = _$McpConfigCopyWithImpl;
@useResult
$Res call({
 int version, bool enabled,@JsonKey(name: 'access_level') String accessLevel, Map<String, dynamic> modules,@JsonKey(name: 'admin_operations') bool adminOperations
});




}
/// @nodoc
class _$McpConfigCopyWithImpl<$Res>
    implements $McpConfigCopyWith<$Res> {
  _$McpConfigCopyWithImpl(this._self, this._then);

  final McpConfig _self;
  final $Res Function(McpConfig) _then;

/// Create a copy of McpConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? version = null,Object? enabled = null,Object? accessLevel = null,Object? modules = null,Object? adminOperations = null,}) {
  return _then(McpConfig(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,accessLevel: null == accessLevel ? _self.accessLevel : accessLevel // ignore: cast_nullable_to_non_nullable
as String,modules: null == modules ? _self.modules : modules // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,adminOperations: null == adminOperations ? _self.adminOperations : adminOperations // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [McpConfig].
extension McpConfigPatterns on McpConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _McpConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _McpConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _McpConfig value)  $default,){
final _that = this;
switch (_that) {
case _McpConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _McpConfig value)?  $default,){
final _that = this;
switch (_that) {
case _McpConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int version,  bool enabled, @JsonKey(name: 'access_level')  String accessLevel,  Map<String, dynamic> modules, @JsonKey(name: 'admin_operations')  bool adminOperations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _McpConfig() when $default != null:
return $default(_that.version,_that.enabled,_that.accessLevel,_that.modules,_that.adminOperations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int version,  bool enabled, @JsonKey(name: 'access_level')  String accessLevel,  Map<String, dynamic> modules, @JsonKey(name: 'admin_operations')  bool adminOperations)  $default,) {final _that = this;
switch (_that) {
case _McpConfig():
return $default(_that.version,_that.enabled,_that.accessLevel,_that.modules,_that.adminOperations);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int version,  bool enabled, @JsonKey(name: 'access_level')  String accessLevel,  Map<String, dynamic> modules, @JsonKey(name: 'admin_operations')  bool adminOperations)?  $default,) {final _that = this;
switch (_that) {
case _McpConfig() when $default != null:
return $default(_that.version,_that.enabled,_that.accessLevel,_that.modules,_that.adminOperations);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _McpConfig implements McpConfig {
  const _McpConfig({this.version = 1, this.enabled = false, @JsonKey(name: 'access_level') this.accessLevel = 'read_only',  Map<String, dynamic> modules = const {}, @JsonKey(name: 'admin_operations') this.adminOperations = false}): _modules = modules;
  factory _McpConfig.fromJson(Map<String, dynamic> json) => _$McpConfigFromJson(json);

@override@JsonKey() final  int version;
@override@JsonKey() final  bool enabled;
@override@JsonKey(name: 'access_level') final  String accessLevel;
 final  Map<String, dynamic> _modules;
@override@JsonKey() Map<String, dynamic> get modules {
  if (_modules is EqualUnmodifiableMapView) return _modules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_modules);
}

@override@JsonKey(name: 'admin_operations') final  bool adminOperations;

/// Create a copy of McpConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$McpConfigCopyWith<_McpConfig> get copyWith => __$McpConfigCopyWithImpl<_McpConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$McpConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _McpConfig&&(identical(other.version, version) || other.version == version)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.accessLevel, accessLevel) || other.accessLevel == accessLevel)&&const DeepCollectionEquality().equals(other.modules, _modules)&&(identical(other.adminOperations, adminOperations) || other.adminOperations == adminOperations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,version,enabled,accessLevel,const DeepCollectionEquality().hash(_modules),adminOperations);
}

@override
String toString() {
    return 'McpConfig(version: $version, enabled: $enabled, accessLevel: $accessLevel, modules: $modules, adminOperations: $adminOperations)';
}


}

/// @nodoc
abstract mixin class _$McpConfigCopyWith<$Res> implements $McpConfigCopyWith<$Res> {
  factory _$McpConfigCopyWith(_McpConfig value, $Res Function(_McpConfig) _then) = __$McpConfigCopyWithImpl;
@override @useResult
$Res call({
 int version, bool enabled,@JsonKey(name: 'access_level') String accessLevel, Map<String, dynamic> modules,@JsonKey(name: 'admin_operations') bool adminOperations
});




}
/// @nodoc
class __$McpConfigCopyWithImpl<$Res>
    implements _$McpConfigCopyWith<$Res> {
  __$McpConfigCopyWithImpl(this._self, this._then);

  final _McpConfig _self;
  final $Res Function(_McpConfig) _then;

/// Create a copy of McpConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? version = null,Object? enabled = null,Object? accessLevel = null,Object? modules = null,Object? adminOperations = null,}) {
  return _then(_McpConfig(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,accessLevel: null == accessLevel ? _self.accessLevel : accessLevel // ignore: cast_nullable_to_non_nullable
as String,modules: null == modules ? _self._modules : modules // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,adminOperations: null == adminOperations ? _self.adminOperations : adminOperations // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$BackupFile {

 String get id; String get status; String get mode; List<String> get modules;@JsonKey(name: 'file_size') int get size; String get source; String? get error;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'completed_at') DateTime? get completedAt;
/// Create a copy of BackupFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupFileCopyWith<BackupFile> get copyWith => _$BackupFileCopyWithImpl<BackupFile>(this as BackupFile, _$identity);

  /// Serializes this BackupFile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BackupFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupFile&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&const DeepCollectionEquality().equals(other.modules, _this.modules)&&(identical(other.size, _this.size) || other.size == _this.size)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.completedAt, _this.completedAt) || other.completedAt == _this.completedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BackupFile;
  return Object.hash(runtimeType,_this.id,_this.status,_this.mode,const DeepCollectionEquality().hash(_this.modules),_this.size,_this.source,_this.error,_this.createdAt,_this.completedAt);
}

@override
String toString() {
  final _this = this as BackupFile;
  return 'BackupFile(id: ${_this.id}, status: ${_this.status}, mode: ${_this.mode}, modules: ${_this.modules}, size: ${_this.size}, source: ${_this.source}, error: ${_this.error}, createdAt: ${_this.createdAt}, completedAt: ${_this.completedAt})';
}


}

/// @nodoc
abstract mixin class $BackupFileCopyWith<$Res>  {
  factory $BackupFileCopyWith(BackupFile value, $Res Function(BackupFile) _then) = _$BackupFileCopyWithImpl;
@useResult
$Res call({
 String id, String status, String mode, List<String> modules,@JsonKey(name: 'file_size') int size, String source, String? error,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'completed_at') DateTime? completedAt
});




}
/// @nodoc
class _$BackupFileCopyWithImpl<$Res>
    implements $BackupFileCopyWith<$Res> {
  _$BackupFileCopyWithImpl(this._self, this._then);

  final BackupFile _self;
  final $Res Function(BackupFile) _then;

/// Create a copy of BackupFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? status = null,Object? mode = null,Object? modules = null,Object? size = null,Object? source = null,Object? error = freezed,Object? createdAt = null,Object? completedAt = freezed,}) {
  return _then(BackupFile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as String,modules: null == modules ? _self.modules : modules // ignore: cast_nullable_to_non_nullable
as List<String>,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [BackupFile].
extension BackupFilePatterns on BackupFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackupFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackupFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackupFile value)  $default,){
final _that = this;
switch (_that) {
case _BackupFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackupFile value)?  $default,){
final _that = this;
switch (_that) {
case _BackupFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String status,  String mode,  List<String> modules, @JsonKey(name: 'file_size')  int size,  String source,  String? error, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'completed_at')  DateTime? completedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackupFile() when $default != null:
return $default(_that.id,_that.status,_that.mode,_that.modules,_that.size,_that.source,_that.error,_that.createdAt,_that.completedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String status,  String mode,  List<String> modules, @JsonKey(name: 'file_size')  int size,  String source,  String? error, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'completed_at')  DateTime? completedAt)  $default,) {final _that = this;
switch (_that) {
case _BackupFile():
return $default(_that.id,_that.status,_that.mode,_that.modules,_that.size,_that.source,_that.error,_that.createdAt,_that.completedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String status,  String mode,  List<String> modules, @JsonKey(name: 'file_size')  int size,  String source,  String? error, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'completed_at')  DateTime? completedAt)?  $default,) {final _that = this;
switch (_that) {
case _BackupFile() when $default != null:
return $default(_that.id,_that.status,_that.mode,_that.modules,_that.size,_that.source,_that.error,_that.createdAt,_that.completedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BackupFile extends BackupFile {
  const _BackupFile({required this.id, this.status = 'completed', this.mode = 'full',  List<String> modules = const [], @JsonKey(name: 'file_size') this.size = 0, this.source = 'manual', this.error, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'completed_at') this.completedAt}): _modules = modules,super._();
  factory _BackupFile.fromJson(Map<String, dynamic> json) => _$BackupFileFromJson(json);

@override final  String id;
@override@JsonKey() final  String status;
@override@JsonKey() final  String mode;
 final  List<String> _modules;
@override@JsonKey() List<String> get modules {
  if (_modules is EqualUnmodifiableListView) return _modules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_modules);
}

@override@JsonKey(name: 'file_size') final  int size;
@override@JsonKey() final  String source;
@override final  String? error;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'completed_at') final  DateTime? completedAt;

/// Create a copy of BackupFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackupFileCopyWith<_BackupFile> get copyWith => __$BackupFileCopyWithImpl<_BackupFile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BackupFileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackupFile&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.mode, mode) || other.mode == mode)&&const DeepCollectionEquality().equals(other.modules, _modules)&&(identical(other.size, size) || other.size == size)&&(identical(other.source, source) || other.source == source)&&(identical(other.error, error) || other.error == error)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,status,mode,const DeepCollectionEquality().hash(_modules),size,source,error,createdAt,completedAt);
}

@override
String toString() {
    return 'BackupFile(id: $id, status: $status, mode: $mode, modules: $modules, size: $size, source: $source, error: $error, createdAt: $createdAt, completedAt: $completedAt)';
}


}

/// @nodoc
abstract mixin class _$BackupFileCopyWith<$Res> implements $BackupFileCopyWith<$Res> {
  factory _$BackupFileCopyWith(_BackupFile value, $Res Function(_BackupFile) _then) = __$BackupFileCopyWithImpl;
@override @useResult
$Res call({
 String id, String status, String mode, List<String> modules,@JsonKey(name: 'file_size') int size, String source, String? error,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'completed_at') DateTime? completedAt
});




}
/// @nodoc
class __$BackupFileCopyWithImpl<$Res>
    implements _$BackupFileCopyWith<$Res> {
  __$BackupFileCopyWithImpl(this._self, this._then);

  final _BackupFile _self;
  final $Res Function(_BackupFile) _then;

/// Create a copy of BackupFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? status = null,Object? mode = null,Object? modules = null,Object? size = null,Object? source = null,Object? error = freezed,Object? createdAt = null,Object? completedAt = freezed,}) {
  return _then(_BackupFile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as String,modules: null == modules ? _self._modules : modules // ignore: cast_nullable_to_non_nullable
as List<String>,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$BackupJob {

 String get id; String get type; String get status; Map<String, dynamic>? get progress; String? get error;
/// Create a copy of BackupJob
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupJobCopyWith<BackupJob> get copyWith => _$BackupJobCopyWithImpl<BackupJob>(this as BackupJob, _$identity);

  /// Serializes this BackupJob to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BackupJob;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupJob&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.progress, _this.progress)&&(identical(other.error, _this.error) || other.error == _this.error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BackupJob;
  return Object.hash(runtimeType,_this.id,_this.type,_this.status,const DeepCollectionEquality().hash(_this.progress),_this.error);
}

@override
String toString() {
  final _this = this as BackupJob;
  return 'BackupJob(id: ${_this.id}, type: ${_this.type}, status: ${_this.status}, progress: ${_this.progress}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $BackupJobCopyWith<$Res>  {
  factory $BackupJobCopyWith(BackupJob value, $Res Function(BackupJob) _then) = _$BackupJobCopyWithImpl;
@useResult
$Res call({
 String id, String type, String status, Map<String, dynamic>? progress, String? error
});




}
/// @nodoc
class _$BackupJobCopyWithImpl<$Res>
    implements $BackupJobCopyWith<$Res> {
  _$BackupJobCopyWithImpl(this._self, this._then);

  final BackupJob _self;
  final $Res Function(BackupJob) _then;

/// Create a copy of BackupJob
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? status = null,Object? progress = freezed,Object? error = freezed,}) {
  return _then(BackupJob(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BackupJob].
extension BackupJobPatterns on BackupJob {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackupJob value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackupJob() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackupJob value)  $default,){
final _that = this;
switch (_that) {
case _BackupJob():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackupJob value)?  $default,){
final _that = this;
switch (_that) {
case _BackupJob() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String type,  String status,  Map<String, dynamic>? progress,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackupJob() when $default != null:
return $default(_that.id,_that.type,_that.status,_that.progress,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String type,  String status,  Map<String, dynamic>? progress,  String? error)  $default,) {final _that = this;
switch (_that) {
case _BackupJob():
return $default(_that.id,_that.type,_that.status,_that.progress,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String type,  String status,  Map<String, dynamic>? progress,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _BackupJob() when $default != null:
return $default(_that.id,_that.type,_that.status,_that.progress,_that.error);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BackupJob extends BackupJob {
  const _BackupJob({required this.id, this.type = 'export', this.status = 'pending',  Map<String, dynamic>? progress, this.error}): _progress = progress,super._();
  factory _BackupJob.fromJson(Map<String, dynamic> json) => _$BackupJobFromJson(json);

@override final  String id;
@override@JsonKey() final  String type;
@override@JsonKey() final  String status;
 final  Map<String, dynamic>? _progress;
@override Map<String, dynamic>? get progress {
  final value = _progress;
  if (value == null) return null;
  if (_progress is EqualUnmodifiableMapView) return _progress;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override final  String? error;

/// Create a copy of BackupJob
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackupJobCopyWith<_BackupJob> get copyWith => __$BackupJobCopyWithImpl<_BackupJob>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BackupJobToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackupJob&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.progress, _progress)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,type,status,const DeepCollectionEquality().hash(_progress),error);
}

@override
String toString() {
    return 'BackupJob(id: $id, type: $type, status: $status, progress: $progress, error: $error)';
}


}

/// @nodoc
abstract mixin class _$BackupJobCopyWith<$Res> implements $BackupJobCopyWith<$Res> {
  factory _$BackupJobCopyWith(_BackupJob value, $Res Function(_BackupJob) _then) = __$BackupJobCopyWithImpl;
@override @useResult
$Res call({
 String id, String type, String status, Map<String, dynamic>? progress, String? error
});




}
/// @nodoc
class __$BackupJobCopyWithImpl<$Res>
    implements _$BackupJobCopyWith<$Res> {
  __$BackupJobCopyWithImpl(this._self, this._then);

  final _BackupJob _self;
  final $Res Function(_BackupJob) _then;

/// Create a copy of BackupJob
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? status = null,Object? progress = freezed,Object? error = freezed,}) {
  return _then(_BackupJob(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,progress: freezed == progress ? _self._progress : progress // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BackupSchedule {

 String get id; String get name; bool get enabled; String get frequency;@JsonKey(name: 'time_of_day') String get timeOfDay;@JsonKey(name: 'day_of_week') int? get dayOfWeek;@JsonKey(name: 'day_of_month') int? get dayOfMonth; List<String> get modules;@JsonKey(name: 'include_attachments') bool get includeAttachments;@JsonKey(name: 'retention_count') int get retentionCount; List<Map<String, dynamic>> get destinations;@JsonKey(name: 'last_run_at') DateTime? get lastRunAt;@JsonKey(name: 'last_run_status') String? get lastRunStatus;
/// Create a copy of BackupSchedule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupScheduleCopyWith<BackupSchedule> get copyWith => _$BackupScheduleCopyWithImpl<BackupSchedule>(this as BackupSchedule, _$identity);

  /// Serializes this BackupSchedule to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BackupSchedule;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupSchedule&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.frequency, _this.frequency) || other.frequency == _this.frequency)&&(identical(other.timeOfDay, _this.timeOfDay) || other.timeOfDay == _this.timeOfDay)&&(identical(other.dayOfWeek, _this.dayOfWeek) || other.dayOfWeek == _this.dayOfWeek)&&(identical(other.dayOfMonth, _this.dayOfMonth) || other.dayOfMonth == _this.dayOfMonth)&&const DeepCollectionEquality().equals(other.modules, _this.modules)&&(identical(other.includeAttachments, _this.includeAttachments) || other.includeAttachments == _this.includeAttachments)&&(identical(other.retentionCount, _this.retentionCount) || other.retentionCount == _this.retentionCount)&&const DeepCollectionEquality().equals(other.destinations, _this.destinations)&&(identical(other.lastRunAt, _this.lastRunAt) || other.lastRunAt == _this.lastRunAt)&&(identical(other.lastRunStatus, _this.lastRunStatus) || other.lastRunStatus == _this.lastRunStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BackupSchedule;
  return Object.hash(runtimeType,_this.id,_this.name,_this.enabled,_this.frequency,_this.timeOfDay,_this.dayOfWeek,_this.dayOfMonth,const DeepCollectionEquality().hash(_this.modules),_this.includeAttachments,_this.retentionCount,const DeepCollectionEquality().hash(_this.destinations),_this.lastRunAt,_this.lastRunStatus);
}

@override
String toString() {
  final _this = this as BackupSchedule;
  return 'BackupSchedule(id: ${_this.id}, name: ${_this.name}, enabled: ${_this.enabled}, frequency: ${_this.frequency}, timeOfDay: ${_this.timeOfDay}, dayOfWeek: ${_this.dayOfWeek}, dayOfMonth: ${_this.dayOfMonth}, modules: ${_this.modules}, includeAttachments: ${_this.includeAttachments}, retentionCount: ${_this.retentionCount}, destinations: ${_this.destinations}, lastRunAt: ${_this.lastRunAt}, lastRunStatus: ${_this.lastRunStatus})';
}


}

/// @nodoc
abstract mixin class $BackupScheduleCopyWith<$Res>  {
  factory $BackupScheduleCopyWith(BackupSchedule value, $Res Function(BackupSchedule) _then) = _$BackupScheduleCopyWithImpl;
@useResult
$Res call({
 String id, String name, bool enabled, String frequency,@JsonKey(name: 'time_of_day') String timeOfDay,@JsonKey(name: 'day_of_week') int? dayOfWeek,@JsonKey(name: 'day_of_month') int? dayOfMonth, List<String> modules,@JsonKey(name: 'include_attachments') bool includeAttachments,@JsonKey(name: 'retention_count') int retentionCount, List<Map<String, dynamic>> destinations,@JsonKey(name: 'last_run_at') DateTime? lastRunAt,@JsonKey(name: 'last_run_status') String? lastRunStatus
});




}
/// @nodoc
class _$BackupScheduleCopyWithImpl<$Res>
    implements $BackupScheduleCopyWith<$Res> {
  _$BackupScheduleCopyWithImpl(this._self, this._then);

  final BackupSchedule _self;
  final $Res Function(BackupSchedule) _then;

/// Create a copy of BackupSchedule
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? enabled = null,Object? frequency = null,Object? timeOfDay = null,Object? dayOfWeek = freezed,Object? dayOfMonth = freezed,Object? modules = null,Object? includeAttachments = null,Object? retentionCount = null,Object? destinations = null,Object? lastRunAt = freezed,Object? lastRunStatus = freezed,}) {
  return _then(BackupSchedule(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,frequency: null == frequency ? _self.frequency : frequency // ignore: cast_nullable_to_non_nullable
as String,timeOfDay: null == timeOfDay ? _self.timeOfDay : timeOfDay // ignore: cast_nullable_to_non_nullable
as String,dayOfWeek: freezed == dayOfWeek ? _self.dayOfWeek : dayOfWeek // ignore: cast_nullable_to_non_nullable
as int?,dayOfMonth: freezed == dayOfMonth ? _self.dayOfMonth : dayOfMonth // ignore: cast_nullable_to_non_nullable
as int?,modules: null == modules ? _self.modules : modules // ignore: cast_nullable_to_non_nullable
as List<String>,includeAttachments: null == includeAttachments ? _self.includeAttachments : includeAttachments // ignore: cast_nullable_to_non_nullable
as bool,retentionCount: null == retentionCount ? _self.retentionCount : retentionCount // ignore: cast_nullable_to_non_nullable
as int,destinations: null == destinations ? _self.destinations : destinations // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,lastRunAt: freezed == lastRunAt ? _self.lastRunAt : lastRunAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastRunStatus: freezed == lastRunStatus ? _self.lastRunStatus : lastRunStatus // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BackupSchedule].
extension BackupSchedulePatterns on BackupSchedule {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackupSchedule value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackupSchedule() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackupSchedule value)  $default,){
final _that = this;
switch (_that) {
case _BackupSchedule():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackupSchedule value)?  $default,){
final _that = this;
switch (_that) {
case _BackupSchedule() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  bool enabled,  String frequency, @JsonKey(name: 'time_of_day')  String timeOfDay, @JsonKey(name: 'day_of_week')  int? dayOfWeek, @JsonKey(name: 'day_of_month')  int? dayOfMonth,  List<String> modules, @JsonKey(name: 'include_attachments')  bool includeAttachments, @JsonKey(name: 'retention_count')  int retentionCount,  List<Map<String, dynamic>> destinations, @JsonKey(name: 'last_run_at')  DateTime? lastRunAt, @JsonKey(name: 'last_run_status')  String? lastRunStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackupSchedule() when $default != null:
return $default(_that.id,_that.name,_that.enabled,_that.frequency,_that.timeOfDay,_that.dayOfWeek,_that.dayOfMonth,_that.modules,_that.includeAttachments,_that.retentionCount,_that.destinations,_that.lastRunAt,_that.lastRunStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  bool enabled,  String frequency, @JsonKey(name: 'time_of_day')  String timeOfDay, @JsonKey(name: 'day_of_week')  int? dayOfWeek, @JsonKey(name: 'day_of_month')  int? dayOfMonth,  List<String> modules, @JsonKey(name: 'include_attachments')  bool includeAttachments, @JsonKey(name: 'retention_count')  int retentionCount,  List<Map<String, dynamic>> destinations, @JsonKey(name: 'last_run_at')  DateTime? lastRunAt, @JsonKey(name: 'last_run_status')  String? lastRunStatus)  $default,) {final _that = this;
switch (_that) {
case _BackupSchedule():
return $default(_that.id,_that.name,_that.enabled,_that.frequency,_that.timeOfDay,_that.dayOfWeek,_that.dayOfMonth,_that.modules,_that.includeAttachments,_that.retentionCount,_that.destinations,_that.lastRunAt,_that.lastRunStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  bool enabled,  String frequency, @JsonKey(name: 'time_of_day')  String timeOfDay, @JsonKey(name: 'day_of_week')  int? dayOfWeek, @JsonKey(name: 'day_of_month')  int? dayOfMonth,  List<String> modules, @JsonKey(name: 'include_attachments')  bool includeAttachments, @JsonKey(name: 'retention_count')  int retentionCount,  List<Map<String, dynamic>> destinations, @JsonKey(name: 'last_run_at')  DateTime? lastRunAt, @JsonKey(name: 'last_run_status')  String? lastRunStatus)?  $default,) {final _that = this;
switch (_that) {
case _BackupSchedule() when $default != null:
return $default(_that.id,_that.name,_that.enabled,_that.frequency,_that.timeOfDay,_that.dayOfWeek,_that.dayOfMonth,_that.modules,_that.includeAttachments,_that.retentionCount,_that.destinations,_that.lastRunAt,_that.lastRunStatus);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BackupSchedule implements BackupSchedule {
  const _BackupSchedule({required this.id, required this.name, this.enabled = false, this.frequency = 'daily', @JsonKey(name: 'time_of_day') this.timeOfDay = '02:00', @JsonKey(name: 'day_of_week') this.dayOfWeek, @JsonKey(name: 'day_of_month') this.dayOfMonth,  List<String> modules = const [], @JsonKey(name: 'include_attachments') this.includeAttachments = true, @JsonKey(name: 'retention_count') this.retentionCount = 5,  List<Map<String, dynamic>> destinations = const [], @JsonKey(name: 'last_run_at') this.lastRunAt, @JsonKey(name: 'last_run_status') this.lastRunStatus}): _modules = modules,_destinations = destinations;
  factory _BackupSchedule.fromJson(Map<String, dynamic> json) => _$BackupScheduleFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey() final  bool enabled;
@override@JsonKey() final  String frequency;
@override@JsonKey(name: 'time_of_day') final  String timeOfDay;
@override@JsonKey(name: 'day_of_week') final  int? dayOfWeek;
@override@JsonKey(name: 'day_of_month') final  int? dayOfMonth;
 final  List<String> _modules;
@override@JsonKey() List<String> get modules {
  if (_modules is EqualUnmodifiableListView) return _modules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_modules);
}

@override@JsonKey(name: 'include_attachments') final  bool includeAttachments;
@override@JsonKey(name: 'retention_count') final  int retentionCount;
 final  List<Map<String, dynamic>> _destinations;
@override@JsonKey() List<Map<String, dynamic>> get destinations {
  if (_destinations is EqualUnmodifiableListView) return _destinations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_destinations);
}

@override@JsonKey(name: 'last_run_at') final  DateTime? lastRunAt;
@override@JsonKey(name: 'last_run_status') final  String? lastRunStatus;

/// Create a copy of BackupSchedule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackupScheduleCopyWith<_BackupSchedule> get copyWith => __$BackupScheduleCopyWithImpl<_BackupSchedule>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BackupScheduleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackupSchedule&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.frequency, frequency) || other.frequency == frequency)&&(identical(other.timeOfDay, timeOfDay) || other.timeOfDay == timeOfDay)&&(identical(other.dayOfWeek, dayOfWeek) || other.dayOfWeek == dayOfWeek)&&(identical(other.dayOfMonth, dayOfMonth) || other.dayOfMonth == dayOfMonth)&&const DeepCollectionEquality().equals(other.modules, _modules)&&(identical(other.includeAttachments, includeAttachments) || other.includeAttachments == includeAttachments)&&(identical(other.retentionCount, retentionCount) || other.retentionCount == retentionCount)&&const DeepCollectionEquality().equals(other.destinations, _destinations)&&(identical(other.lastRunAt, lastRunAt) || other.lastRunAt == lastRunAt)&&(identical(other.lastRunStatus, lastRunStatus) || other.lastRunStatus == lastRunStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,enabled,frequency,timeOfDay,dayOfWeek,dayOfMonth,const DeepCollectionEquality().hash(_modules),includeAttachments,retentionCount,const DeepCollectionEquality().hash(_destinations),lastRunAt,lastRunStatus);
}

@override
String toString() {
    return 'BackupSchedule(id: $id, name: $name, enabled: $enabled, frequency: $frequency, timeOfDay: $timeOfDay, dayOfWeek: $dayOfWeek, dayOfMonth: $dayOfMonth, modules: $modules, includeAttachments: $includeAttachments, retentionCount: $retentionCount, destinations: $destinations, lastRunAt: $lastRunAt, lastRunStatus: $lastRunStatus)';
}


}

/// @nodoc
abstract mixin class _$BackupScheduleCopyWith<$Res> implements $BackupScheduleCopyWith<$Res> {
  factory _$BackupScheduleCopyWith(_BackupSchedule value, $Res Function(_BackupSchedule) _then) = __$BackupScheduleCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, bool enabled, String frequency,@JsonKey(name: 'time_of_day') String timeOfDay,@JsonKey(name: 'day_of_week') int? dayOfWeek,@JsonKey(name: 'day_of_month') int? dayOfMonth, List<String> modules,@JsonKey(name: 'include_attachments') bool includeAttachments,@JsonKey(name: 'retention_count') int retentionCount, List<Map<String, dynamic>> destinations,@JsonKey(name: 'last_run_at') DateTime? lastRunAt,@JsonKey(name: 'last_run_status') String? lastRunStatus
});




}
/// @nodoc
class __$BackupScheduleCopyWithImpl<$Res>
    implements _$BackupScheduleCopyWith<$Res> {
  __$BackupScheduleCopyWithImpl(this._self, this._then);

  final _BackupSchedule _self;
  final $Res Function(_BackupSchedule) _then;

/// Create a copy of BackupSchedule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? enabled = null,Object? frequency = null,Object? timeOfDay = null,Object? dayOfWeek = freezed,Object? dayOfMonth = freezed,Object? modules = null,Object? includeAttachments = null,Object? retentionCount = null,Object? destinations = null,Object? lastRunAt = freezed,Object? lastRunStatus = freezed,}) {
  return _then(_BackupSchedule(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,frequency: null == frequency ? _self.frequency : frequency // ignore: cast_nullable_to_non_nullable
as String,timeOfDay: null == timeOfDay ? _self.timeOfDay : timeOfDay // ignore: cast_nullable_to_non_nullable
as String,dayOfWeek: freezed == dayOfWeek ? _self.dayOfWeek : dayOfWeek // ignore: cast_nullable_to_non_nullable
as int?,dayOfMonth: freezed == dayOfMonth ? _self.dayOfMonth : dayOfMonth // ignore: cast_nullable_to_non_nullable
as int?,modules: null == modules ? _self._modules : modules // ignore: cast_nullable_to_non_nullable
as List<String>,includeAttachments: null == includeAttachments ? _self.includeAttachments : includeAttachments // ignore: cast_nullable_to_non_nullable
as bool,retentionCount: null == retentionCount ? _self.retentionCount : retentionCount // ignore: cast_nullable_to_non_nullable
as int,destinations: null == destinations ? _self._destinations : destinations // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,lastRunAt: freezed == lastRunAt ? _self.lastRunAt : lastRunAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastRunStatus: freezed == lastRunStatus ? _self.lastRunStatus : lastRunStatus // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BackupScheduleInput {

 String get name; bool get enabled; String get frequency;@JsonKey(name: 'time_of_day') String get timeOfDay;@JsonKey(name: 'day_of_week') int? get dayOfWeek;@JsonKey(name: 'day_of_month') int? get dayOfMonth; List<String> get modules;@JsonKey(name: 'include_attachments') bool get includeAttachments;@JsonKey(name: 'retention_count') int get retentionCount; List<Map<String, dynamic>> get destinations;
/// Create a copy of BackupScheduleInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupScheduleInputCopyWith<BackupScheduleInput> get copyWith => _$BackupScheduleInputCopyWithImpl<BackupScheduleInput>(this as BackupScheduleInput, _$identity);

  /// Serializes this BackupScheduleInput to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BackupScheduleInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupScheduleInput&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.frequency, _this.frequency) || other.frequency == _this.frequency)&&(identical(other.timeOfDay, _this.timeOfDay) || other.timeOfDay == _this.timeOfDay)&&(identical(other.dayOfWeek, _this.dayOfWeek) || other.dayOfWeek == _this.dayOfWeek)&&(identical(other.dayOfMonth, _this.dayOfMonth) || other.dayOfMonth == _this.dayOfMonth)&&const DeepCollectionEquality().equals(other.modules, _this.modules)&&(identical(other.includeAttachments, _this.includeAttachments) || other.includeAttachments == _this.includeAttachments)&&(identical(other.retentionCount, _this.retentionCount) || other.retentionCount == _this.retentionCount)&&const DeepCollectionEquality().equals(other.destinations, _this.destinations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BackupScheduleInput;
  return Object.hash(runtimeType,_this.name,_this.enabled,_this.frequency,_this.timeOfDay,_this.dayOfWeek,_this.dayOfMonth,const DeepCollectionEquality().hash(_this.modules),_this.includeAttachments,_this.retentionCount,const DeepCollectionEquality().hash(_this.destinations));
}

@override
String toString() {
  final _this = this as BackupScheduleInput;
  return 'BackupScheduleInput(name: ${_this.name}, enabled: ${_this.enabled}, frequency: ${_this.frequency}, timeOfDay: ${_this.timeOfDay}, dayOfWeek: ${_this.dayOfWeek}, dayOfMonth: ${_this.dayOfMonth}, modules: ${_this.modules}, includeAttachments: ${_this.includeAttachments}, retentionCount: ${_this.retentionCount}, destinations: ${_this.destinations})';
}


}

/// @nodoc
abstract mixin class $BackupScheduleInputCopyWith<$Res>  {
  factory $BackupScheduleInputCopyWith(BackupScheduleInput value, $Res Function(BackupScheduleInput) _then) = _$BackupScheduleInputCopyWithImpl;
@useResult
$Res call({
 String name, bool enabled, String frequency,@JsonKey(name: 'time_of_day') String timeOfDay,@JsonKey(name: 'day_of_week') int? dayOfWeek,@JsonKey(name: 'day_of_month') int? dayOfMonth, List<String> modules,@JsonKey(name: 'include_attachments') bool includeAttachments,@JsonKey(name: 'retention_count') int retentionCount, List<Map<String, dynamic>> destinations
});




}
/// @nodoc
class _$BackupScheduleInputCopyWithImpl<$Res>
    implements $BackupScheduleInputCopyWith<$Res> {
  _$BackupScheduleInputCopyWithImpl(this._self, this._then);

  final BackupScheduleInput _self;
  final $Res Function(BackupScheduleInput) _then;

/// Create a copy of BackupScheduleInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? enabled = null,Object? frequency = null,Object? timeOfDay = null,Object? dayOfWeek = freezed,Object? dayOfMonth = freezed,Object? modules = null,Object? includeAttachments = null,Object? retentionCount = null,Object? destinations = null,}) {
  return _then(BackupScheduleInput(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,frequency: null == frequency ? _self.frequency : frequency // ignore: cast_nullable_to_non_nullable
as String,timeOfDay: null == timeOfDay ? _self.timeOfDay : timeOfDay // ignore: cast_nullable_to_non_nullable
as String,dayOfWeek: freezed == dayOfWeek ? _self.dayOfWeek : dayOfWeek // ignore: cast_nullable_to_non_nullable
as int?,dayOfMonth: freezed == dayOfMonth ? _self.dayOfMonth : dayOfMonth // ignore: cast_nullable_to_non_nullable
as int?,modules: null == modules ? _self.modules : modules // ignore: cast_nullable_to_non_nullable
as List<String>,includeAttachments: null == includeAttachments ? _self.includeAttachments : includeAttachments // ignore: cast_nullable_to_non_nullable
as bool,retentionCount: null == retentionCount ? _self.retentionCount : retentionCount // ignore: cast_nullable_to_non_nullable
as int,destinations: null == destinations ? _self.destinations : destinations // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,
  ));
}

}


/// Adds pattern-matching-related methods to [BackupScheduleInput].
extension BackupScheduleInputPatterns on BackupScheduleInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackupScheduleInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackupScheduleInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackupScheduleInput value)  $default,){
final _that = this;
switch (_that) {
case _BackupScheduleInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackupScheduleInput value)?  $default,){
final _that = this;
switch (_that) {
case _BackupScheduleInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  bool enabled,  String frequency, @JsonKey(name: 'time_of_day')  String timeOfDay, @JsonKey(name: 'day_of_week')  int? dayOfWeek, @JsonKey(name: 'day_of_month')  int? dayOfMonth,  List<String> modules, @JsonKey(name: 'include_attachments')  bool includeAttachments, @JsonKey(name: 'retention_count')  int retentionCount,  List<Map<String, dynamic>> destinations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackupScheduleInput() when $default != null:
return $default(_that.name,_that.enabled,_that.frequency,_that.timeOfDay,_that.dayOfWeek,_that.dayOfMonth,_that.modules,_that.includeAttachments,_that.retentionCount,_that.destinations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  bool enabled,  String frequency, @JsonKey(name: 'time_of_day')  String timeOfDay, @JsonKey(name: 'day_of_week')  int? dayOfWeek, @JsonKey(name: 'day_of_month')  int? dayOfMonth,  List<String> modules, @JsonKey(name: 'include_attachments')  bool includeAttachments, @JsonKey(name: 'retention_count')  int retentionCount,  List<Map<String, dynamic>> destinations)  $default,) {final _that = this;
switch (_that) {
case _BackupScheduleInput():
return $default(_that.name,_that.enabled,_that.frequency,_that.timeOfDay,_that.dayOfWeek,_that.dayOfMonth,_that.modules,_that.includeAttachments,_that.retentionCount,_that.destinations);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  bool enabled,  String frequency, @JsonKey(name: 'time_of_day')  String timeOfDay, @JsonKey(name: 'day_of_week')  int? dayOfWeek, @JsonKey(name: 'day_of_month')  int? dayOfMonth,  List<String> modules, @JsonKey(name: 'include_attachments')  bool includeAttachments, @JsonKey(name: 'retention_count')  int retentionCount,  List<Map<String, dynamic>> destinations)?  $default,) {final _that = this;
switch (_that) {
case _BackupScheduleInput() when $default != null:
return $default(_that.name,_that.enabled,_that.frequency,_that.timeOfDay,_that.dayOfWeek,_that.dayOfMonth,_that.modules,_that.includeAttachments,_that.retentionCount,_that.destinations);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BackupScheduleInput implements BackupScheduleInput {
  const _BackupScheduleInput({required this.name, this.enabled = true, this.frequency = 'daily', @JsonKey(name: 'time_of_day') this.timeOfDay = '02:00', @JsonKey(name: 'day_of_week') this.dayOfWeek, @JsonKey(name: 'day_of_month') this.dayOfMonth,  List<String> modules = const [], @JsonKey(name: 'include_attachments') this.includeAttachments = true, @JsonKey(name: 'retention_count') this.retentionCount = 5,  List<Map<String, dynamic>> destinations = const []}): _modules = modules,_destinations = destinations;
  factory _BackupScheduleInput.fromJson(Map<String, dynamic> json) => _$BackupScheduleInputFromJson(json);

@override final  String name;
@override@JsonKey() final  bool enabled;
@override@JsonKey() final  String frequency;
@override@JsonKey(name: 'time_of_day') final  String timeOfDay;
@override@JsonKey(name: 'day_of_week') final  int? dayOfWeek;
@override@JsonKey(name: 'day_of_month') final  int? dayOfMonth;
 final  List<String> _modules;
@override@JsonKey() List<String> get modules {
  if (_modules is EqualUnmodifiableListView) return _modules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_modules);
}

@override@JsonKey(name: 'include_attachments') final  bool includeAttachments;
@override@JsonKey(name: 'retention_count') final  int retentionCount;
 final  List<Map<String, dynamic>> _destinations;
@override@JsonKey() List<Map<String, dynamic>> get destinations {
  if (_destinations is EqualUnmodifiableListView) return _destinations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_destinations);
}


/// Create a copy of BackupScheduleInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackupScheduleInputCopyWith<_BackupScheduleInput> get copyWith => __$BackupScheduleInputCopyWithImpl<_BackupScheduleInput>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BackupScheduleInputToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackupScheduleInput&&(identical(other.name, name) || other.name == name)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.frequency, frequency) || other.frequency == frequency)&&(identical(other.timeOfDay, timeOfDay) || other.timeOfDay == timeOfDay)&&(identical(other.dayOfWeek, dayOfWeek) || other.dayOfWeek == dayOfWeek)&&(identical(other.dayOfMonth, dayOfMonth) || other.dayOfMonth == dayOfMonth)&&const DeepCollectionEquality().equals(other.modules, _modules)&&(identical(other.includeAttachments, includeAttachments) || other.includeAttachments == includeAttachments)&&(identical(other.retentionCount, retentionCount) || other.retentionCount == retentionCount)&&const DeepCollectionEquality().equals(other.destinations, _destinations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,enabled,frequency,timeOfDay,dayOfWeek,dayOfMonth,const DeepCollectionEquality().hash(_modules),includeAttachments,retentionCount,const DeepCollectionEquality().hash(_destinations));
}

@override
String toString() {
    return 'BackupScheduleInput(name: $name, enabled: $enabled, frequency: $frequency, timeOfDay: $timeOfDay, dayOfWeek: $dayOfWeek, dayOfMonth: $dayOfMonth, modules: $modules, includeAttachments: $includeAttachments, retentionCount: $retentionCount, destinations: $destinations)';
}


}

/// @nodoc
abstract mixin class _$BackupScheduleInputCopyWith<$Res> implements $BackupScheduleInputCopyWith<$Res> {
  factory _$BackupScheduleInputCopyWith(_BackupScheduleInput value, $Res Function(_BackupScheduleInput) _then) = __$BackupScheduleInputCopyWithImpl;
@override @useResult
$Res call({
 String name, bool enabled, String frequency,@JsonKey(name: 'time_of_day') String timeOfDay,@JsonKey(name: 'day_of_week') int? dayOfWeek,@JsonKey(name: 'day_of_month') int? dayOfMonth, List<String> modules,@JsonKey(name: 'include_attachments') bool includeAttachments,@JsonKey(name: 'retention_count') int retentionCount, List<Map<String, dynamic>> destinations
});




}
/// @nodoc
class __$BackupScheduleInputCopyWithImpl<$Res>
    implements _$BackupScheduleInputCopyWith<$Res> {
  __$BackupScheduleInputCopyWithImpl(this._self, this._then);

  final _BackupScheduleInput _self;
  final $Res Function(_BackupScheduleInput) _then;

/// Create a copy of BackupScheduleInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? enabled = null,Object? frequency = null,Object? timeOfDay = null,Object? dayOfWeek = freezed,Object? dayOfMonth = freezed,Object? modules = null,Object? includeAttachments = null,Object? retentionCount = null,Object? destinations = null,}) {
  return _then(_BackupScheduleInput(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,frequency: null == frequency ? _self.frequency : frequency // ignore: cast_nullable_to_non_nullable
as String,timeOfDay: null == timeOfDay ? _self.timeOfDay : timeOfDay // ignore: cast_nullable_to_non_nullable
as String,dayOfWeek: freezed == dayOfWeek ? _self.dayOfWeek : dayOfWeek // ignore: cast_nullable_to_non_nullable
as int?,dayOfMonth: freezed == dayOfMonth ? _self.dayOfMonth : dayOfMonth // ignore: cast_nullable_to_non_nullable
as int?,modules: null == modules ? _self._modules : modules // ignore: cast_nullable_to_non_nullable
as List<String>,includeAttachments: null == includeAttachments ? _self.includeAttachments : includeAttachments // ignore: cast_nullable_to_non_nullable
as bool,retentionCount: null == retentionCount ? _self.retentionCount : retentionCount // ignore: cast_nullable_to_non_nullable
as int,destinations: null == destinations ? _self._destinations : destinations // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,
  ));
}


}


/// @nodoc
mixin _$AppModule {

 String get id; String get name; String get description; String get icon; String get version; bool get critical; bool get enabled; bool get allowed; bool get warning;
/// Create a copy of AppModule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppModuleCopyWith<AppModule> get copyWith => _$AppModuleCopyWithImpl<AppModule>(this as AppModule, _$identity);

  /// Serializes this AppModule to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AppModule;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppModule&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.critical, _this.critical) || other.critical == _this.critical)&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.allowed, _this.allowed) || other.allowed == _this.allowed)&&(identical(other.warning, _this.warning) || other.warning == _this.warning));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AppModule;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.icon,_this.version,_this.critical,_this.enabled,_this.allowed,_this.warning);
}

@override
String toString() {
  final _this = this as AppModule;
  return 'AppModule(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, icon: ${_this.icon}, version: ${_this.version}, critical: ${_this.critical}, enabled: ${_this.enabled}, allowed: ${_this.allowed}, warning: ${_this.warning})';
}


}

/// @nodoc
abstract mixin class $AppModuleCopyWith<$Res>  {
  factory $AppModuleCopyWith(AppModule value, $Res Function(AppModule) _then) = _$AppModuleCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, String icon, String version, bool critical, bool enabled, bool allowed, bool warning
});




}
/// @nodoc
class _$AppModuleCopyWithImpl<$Res>
    implements $AppModuleCopyWith<$Res> {
  _$AppModuleCopyWithImpl(this._self, this._then);

  final AppModule _self;
  final $Res Function(AppModule) _then;

/// Create a copy of AppModule
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? icon = null,Object? version = null,Object? critical = null,Object? enabled = null,Object? allowed = null,Object? warning = null,}) {
  return _then(AppModule(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,critical: null == critical ? _self.critical : critical // ignore: cast_nullable_to_non_nullable
as bool,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,allowed: null == allowed ? _self.allowed : allowed // ignore: cast_nullable_to_non_nullable
as bool,warning: null == warning ? _self.warning : warning // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AppModule].
extension AppModulePatterns on AppModule {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppModule value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppModule() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppModule value)  $default,){
final _that = this;
switch (_that) {
case _AppModule():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppModule value)?  $default,){
final _that = this;
switch (_that) {
case _AppModule() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String icon,  String version,  bool critical,  bool enabled,  bool allowed,  bool warning)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppModule() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.icon,_that.version,_that.critical,_that.enabled,_that.allowed,_that.warning);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String icon,  String version,  bool critical,  bool enabled,  bool allowed,  bool warning)  $default,) {final _that = this;
switch (_that) {
case _AppModule():
return $default(_that.id,_that.name,_that.description,_that.icon,_that.version,_that.critical,_that.enabled,_that.allowed,_that.warning);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  String icon,  String version,  bool critical,  bool enabled,  bool allowed,  bool warning)?  $default,) {final _that = this;
switch (_that) {
case _AppModule() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.icon,_that.version,_that.critical,_that.enabled,_that.allowed,_that.warning);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppModule implements AppModule {
  const _AppModule({required this.id, required this.name, this.description = '', this.icon = '', this.version = '', this.critical = false, this.enabled = false, this.allowed = true, this.warning = false});
  factory _AppModule.fromJson(Map<String, dynamic> json) => _$AppModuleFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey() final  String description;
@override@JsonKey() final  String icon;
@override@JsonKey() final  String version;
@override@JsonKey() final  bool critical;
@override@JsonKey() final  bool enabled;
@override@JsonKey() final  bool allowed;
@override@JsonKey() final  bool warning;

/// Create a copy of AppModule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppModuleCopyWith<_AppModule> get copyWith => __$AppModuleCopyWithImpl<_AppModule>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppModuleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppModule&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.version, version) || other.version == version)&&(identical(other.critical, critical) || other.critical == critical)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.allowed, allowed) || other.allowed == allowed)&&(identical(other.warning, warning) || other.warning == warning));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,icon,version,critical,enabled,allowed,warning);
}

@override
String toString() {
    return 'AppModule(id: $id, name: $name, description: $description, icon: $icon, version: $version, critical: $critical, enabled: $enabled, allowed: $allowed, warning: $warning)';
}


}

/// @nodoc
abstract mixin class _$AppModuleCopyWith<$Res> implements $AppModuleCopyWith<$Res> {
  factory _$AppModuleCopyWith(_AppModule value, $Res Function(_AppModule) _then) = __$AppModuleCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, String icon, String version, bool critical, bool enabled, bool allowed, bool warning
});




}
/// @nodoc
class __$AppModuleCopyWithImpl<$Res>
    implements _$AppModuleCopyWith<$Res> {
  __$AppModuleCopyWithImpl(this._self, this._then);

  final _AppModule _self;
  final $Res Function(_AppModule) _then;

/// Create a copy of AppModule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? icon = null,Object? version = null,Object? critical = null,Object? enabled = null,Object? allowed = null,Object? warning = null,}) {
  return _then(_AppModule(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,critical: null == critical ? _self.critical : critical // ignore: cast_nullable_to_non_nullable
as bool,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,allowed: null == allowed ? _self.allowed : allowed // ignore: cast_nullable_to_non_nullable
as bool,warning: null == warning ? _self.warning : warning // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$MemberDetail {

 String get id; String get userId; String get userName; String get userEmail; String get groupId; String get groupName; String get roleId; String get roleName; DateTime get joinedAt; bool get has2fa; bool get isSuperuser; bool get isBlocked;
/// Create a copy of MemberDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberDetailCopyWith<MemberDetail> get copyWith => _$MemberDetailCopyWithImpl<MemberDetail>(this as MemberDetail, _$identity);

  /// Serializes this MemberDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MemberDetail;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberDetail&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.userName, _this.userName) || other.userName == _this.userName)&&(identical(other.userEmail, _this.userEmail) || other.userEmail == _this.userEmail)&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&(identical(other.groupName, _this.groupName) || other.groupName == _this.groupName)&&(identical(other.roleId, _this.roleId) || other.roleId == _this.roleId)&&(identical(other.roleName, _this.roleName) || other.roleName == _this.roleName)&&(identical(other.joinedAt, _this.joinedAt) || other.joinedAt == _this.joinedAt)&&(identical(other.has2fa, _this.has2fa) || other.has2fa == _this.has2fa)&&(identical(other.isSuperuser, _this.isSuperuser) || other.isSuperuser == _this.isSuperuser)&&(identical(other.isBlocked, _this.isBlocked) || other.isBlocked == _this.isBlocked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MemberDetail;
  return Object.hash(runtimeType,_this.id,_this.userId,_this.userName,_this.userEmail,_this.groupId,_this.groupName,_this.roleId,_this.roleName,_this.joinedAt,_this.has2fa,_this.isSuperuser,_this.isBlocked);
}

@override
String toString() {
  final _this = this as MemberDetail;
  return 'MemberDetail(id: ${_this.id}, userId: ${_this.userId}, userName: ${_this.userName}, userEmail: ${_this.userEmail}, groupId: ${_this.groupId}, groupName: ${_this.groupName}, roleId: ${_this.roleId}, roleName: ${_this.roleName}, joinedAt: ${_this.joinedAt}, has2fa: ${_this.has2fa}, isSuperuser: ${_this.isSuperuser}, isBlocked: ${_this.isBlocked})';
}


}

/// @nodoc
abstract mixin class $MemberDetailCopyWith<$Res>  {
  factory $MemberDetailCopyWith(MemberDetail value, $Res Function(MemberDetail) _then) = _$MemberDetailCopyWithImpl;
@useResult
$Res call({
 String id, String userId, String userName, String userEmail, String groupId, String groupName, String roleId, String roleName, DateTime joinedAt, bool has2fa, bool isSuperuser, bool isBlocked
});




}
/// @nodoc
class _$MemberDetailCopyWithImpl<$Res>
    implements $MemberDetailCopyWith<$Res> {
  _$MemberDetailCopyWithImpl(this._self, this._then);

  final MemberDetail _self;
  final $Res Function(MemberDetail) _then;

/// Create a copy of MemberDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? userName = null,Object? userEmail = null,Object? groupId = null,Object? groupName = null,Object? roleId = null,Object? roleName = null,Object? joinedAt = null,Object? has2fa = null,Object? isSuperuser = null,Object? isBlocked = null,}) {
  return _then(MemberDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,userEmail: null == userEmail ? _self.userEmail : userEmail // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,groupName: null == groupName ? _self.groupName : groupName // ignore: cast_nullable_to_non_nullable
as String,roleId: null == roleId ? _self.roleId : roleId // ignore: cast_nullable_to_non_nullable
as String,roleName: null == roleName ? _self.roleName : roleName // ignore: cast_nullable_to_non_nullable
as String,joinedAt: null == joinedAt ? _self.joinedAt : joinedAt // ignore: cast_nullable_to_non_nullable
as DateTime,has2fa: null == has2fa ? _self.has2fa : has2fa // ignore: cast_nullable_to_non_nullable
as bool,isSuperuser: null == isSuperuser ? _self.isSuperuser : isSuperuser // ignore: cast_nullable_to_non_nullable
as bool,isBlocked: null == isBlocked ? _self.isBlocked : isBlocked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberDetail].
extension MemberDetailPatterns on MemberDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberDetail value)  $default,){
final _that = this;
switch (_that) {
case _MemberDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberDetail value)?  $default,){
final _that = this;
switch (_that) {
case _MemberDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String userId,  String userName,  String userEmail,  String groupId,  String groupName,  String roleId,  String roleName,  DateTime joinedAt,  bool has2fa,  bool isSuperuser,  bool isBlocked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberDetail() when $default != null:
return $default(_that.id,_that.userId,_that.userName,_that.userEmail,_that.groupId,_that.groupName,_that.roleId,_that.roleName,_that.joinedAt,_that.has2fa,_that.isSuperuser,_that.isBlocked);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String userId,  String userName,  String userEmail,  String groupId,  String groupName,  String roleId,  String roleName,  DateTime joinedAt,  bool has2fa,  bool isSuperuser,  bool isBlocked)  $default,) {final _that = this;
switch (_that) {
case _MemberDetail():
return $default(_that.id,_that.userId,_that.userName,_that.userEmail,_that.groupId,_that.groupName,_that.roleId,_that.roleName,_that.joinedAt,_that.has2fa,_that.isSuperuser,_that.isBlocked);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String userId,  String userName,  String userEmail,  String groupId,  String groupName,  String roleId,  String roleName,  DateTime joinedAt,  bool has2fa,  bool isSuperuser,  bool isBlocked)?  $default,) {final _that = this;
switch (_that) {
case _MemberDetail() when $default != null:
return $default(_that.id,_that.userId,_that.userName,_that.userEmail,_that.groupId,_that.groupName,_that.roleId,_that.roleName,_that.joinedAt,_that.has2fa,_that.isSuperuser,_that.isBlocked);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MemberDetail implements MemberDetail {
  const _MemberDetail({required this.id, required this.userId, required this.userName, required this.userEmail, required this.groupId, required this.groupName, required this.roleId, required this.roleName, required this.joinedAt, this.has2fa = false, this.isSuperuser = false, this.isBlocked = false});
  factory _MemberDetail.fromJson(Map<String, dynamic> json) => _$MemberDetailFromJson(json);

@override final  String id;
@override final  String userId;
@override final  String userName;
@override final  String userEmail;
@override final  String groupId;
@override final  String groupName;
@override final  String roleId;
@override final  String roleName;
@override final  DateTime joinedAt;
@override@JsonKey() final  bool has2fa;
@override@JsonKey() final  bool isSuperuser;
@override@JsonKey() final  bool isBlocked;

/// Create a copy of MemberDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberDetailCopyWith<_MemberDetail> get copyWith => __$MemberDetailCopyWithImpl<_MemberDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemberDetailToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.userEmail, userEmail) || other.userEmail == userEmail)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.groupName, groupName) || other.groupName == groupName)&&(identical(other.roleId, roleId) || other.roleId == roleId)&&(identical(other.roleName, roleName) || other.roleName == roleName)&&(identical(other.joinedAt, joinedAt) || other.joinedAt == joinedAt)&&(identical(other.has2fa, has2fa) || other.has2fa == has2fa)&&(identical(other.isSuperuser, isSuperuser) || other.isSuperuser == isSuperuser)&&(identical(other.isBlocked, isBlocked) || other.isBlocked == isBlocked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,userId,userName,userEmail,groupId,groupName,roleId,roleName,joinedAt,has2fa,isSuperuser,isBlocked);
}

@override
String toString() {
    return 'MemberDetail(id: $id, userId: $userId, userName: $userName, userEmail: $userEmail, groupId: $groupId, groupName: $groupName, roleId: $roleId, roleName: $roleName, joinedAt: $joinedAt, has2fa: $has2fa, isSuperuser: $isSuperuser, isBlocked: $isBlocked)';
}


}

/// @nodoc
abstract mixin class _$MemberDetailCopyWith<$Res> implements $MemberDetailCopyWith<$Res> {
  factory _$MemberDetailCopyWith(_MemberDetail value, $Res Function(_MemberDetail) _then) = __$MemberDetailCopyWithImpl;
@override @useResult
$Res call({
 String id, String userId, String userName, String userEmail, String groupId, String groupName, String roleId, String roleName, DateTime joinedAt, bool has2fa, bool isSuperuser, bool isBlocked
});




}
/// @nodoc
class __$MemberDetailCopyWithImpl<$Res>
    implements _$MemberDetailCopyWith<$Res> {
  __$MemberDetailCopyWithImpl(this._self, this._then);

  final _MemberDetail _self;
  final $Res Function(_MemberDetail) _then;

/// Create a copy of MemberDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? userName = null,Object? userEmail = null,Object? groupId = null,Object? groupName = null,Object? roleId = null,Object? roleName = null,Object? joinedAt = null,Object? has2fa = null,Object? isSuperuser = null,Object? isBlocked = null,}) {
  return _then(_MemberDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,userEmail: null == userEmail ? _self.userEmail : userEmail // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,groupName: null == groupName ? _self.groupName : groupName // ignore: cast_nullable_to_non_nullable
as String,roleId: null == roleId ? _self.roleId : roleId // ignore: cast_nullable_to_non_nullable
as String,roleName: null == roleName ? _self.roleName : roleName // ignore: cast_nullable_to_non_nullable
as String,joinedAt: null == joinedAt ? _self.joinedAt : joinedAt // ignore: cast_nullable_to_non_nullable
as DateTime,has2fa: null == has2fa ? _self.has2fa : has2fa // ignore: cast_nullable_to_non_nullable
as bool,isSuperuser: null == isSuperuser ? _self.isSuperuser : isSuperuser // ignore: cast_nullable_to_non_nullable
as bool,isBlocked: null == isBlocked ? _self.isBlocked : isBlocked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
