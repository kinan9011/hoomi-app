// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$AdminUser {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  bool get isBlocked => throw _privateConstructorUsedError;
  bool get isSuperuser => throw _privateConstructorUsedError;
  bool get has2fa => throw _privateConstructorUsedError;
  DateTime? get joinedAt => throw _privateConstructorUsedError;
  List<AdminUserMembership> get memberships =>
      throw _privateConstructorUsedError;

  /// Create a copy of AdminUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdminUserCopyWith<AdminUser> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminUserCopyWith<$Res> {
  factory $AdminUserCopyWith(AdminUser value, $Res Function(AdminUser) then) =
      _$AdminUserCopyWithImpl<$Res, AdminUser>;
  @useResult
  $Res call({
    String id,
    String name,
    String email,
    bool isBlocked,
    bool isSuperuser,
    bool has2fa,
    DateTime? joinedAt,
    List<AdminUserMembership> memberships,
  });
}

/// @nodoc
class _$AdminUserCopyWithImpl<$Res, $Val extends AdminUser>
    implements $AdminUserCopyWith<$Res> {
  _$AdminUserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdminUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? email = null,
    Object? isBlocked = null,
    Object? isSuperuser = null,
    Object? has2fa = null,
    Object? joinedAt = freezed,
    Object? memberships = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            email: null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String,
            isBlocked: null == isBlocked
                ? _value.isBlocked
                : isBlocked // ignore: cast_nullable_to_non_nullable
                      as bool,
            isSuperuser: null == isSuperuser
                ? _value.isSuperuser
                : isSuperuser // ignore: cast_nullable_to_non_nullable
                      as bool,
            has2fa: null == has2fa
                ? _value.has2fa
                : has2fa // ignore: cast_nullable_to_non_nullable
                      as bool,
            joinedAt: freezed == joinedAt
                ? _value.joinedAt
                : joinedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            memberships: null == memberships
                ? _value.memberships
                : memberships // ignore: cast_nullable_to_non_nullable
                      as List<AdminUserMembership>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AdminUserImplCopyWith<$Res>
    implements $AdminUserCopyWith<$Res> {
  factory _$$AdminUserImplCopyWith(
    _$AdminUserImpl value,
    $Res Function(_$AdminUserImpl) then,
  ) = __$$AdminUserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String email,
    bool isBlocked,
    bool isSuperuser,
    bool has2fa,
    DateTime? joinedAt,
    List<AdminUserMembership> memberships,
  });
}

/// @nodoc
class __$$AdminUserImplCopyWithImpl<$Res>
    extends _$AdminUserCopyWithImpl<$Res, _$AdminUserImpl>
    implements _$$AdminUserImplCopyWith<$Res> {
  __$$AdminUserImplCopyWithImpl(
    _$AdminUserImpl _value,
    $Res Function(_$AdminUserImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdminUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? email = null,
    Object? isBlocked = null,
    Object? isSuperuser = null,
    Object? has2fa = null,
    Object? joinedAt = freezed,
    Object? memberships = null,
  }) {
    return _then(
      _$AdminUserImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        isBlocked: null == isBlocked
            ? _value.isBlocked
            : isBlocked // ignore: cast_nullable_to_non_nullable
                  as bool,
        isSuperuser: null == isSuperuser
            ? _value.isSuperuser
            : isSuperuser // ignore: cast_nullable_to_non_nullable
                  as bool,
        has2fa: null == has2fa
            ? _value.has2fa
            : has2fa // ignore: cast_nullable_to_non_nullable
                  as bool,
        joinedAt: freezed == joinedAt
            ? _value.joinedAt
            : joinedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        memberships: null == memberships
            ? _value._memberships
            : memberships // ignore: cast_nullable_to_non_nullable
                  as List<AdminUserMembership>,
      ),
    );
  }
}

/// @nodoc

class _$AdminUserImpl implements _AdminUser {
  const _$AdminUserImpl({
    required this.id,
    required this.name,
    required this.email,
    this.isBlocked = false,
    this.isSuperuser = false,
    this.has2fa = false,
    this.joinedAt,
    final List<AdminUserMembership> memberships = const [],
  }) : _memberships = memberships;

  @override
  final String id;
  @override
  final String name;
  @override
  final String email;
  @override
  @JsonKey()
  final bool isBlocked;
  @override
  @JsonKey()
  final bool isSuperuser;
  @override
  @JsonKey()
  final bool has2fa;
  @override
  final DateTime? joinedAt;
  final List<AdminUserMembership> _memberships;
  @override
  @JsonKey()
  List<AdminUserMembership> get memberships {
    if (_memberships is EqualUnmodifiableListView) return _memberships;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_memberships);
  }

  @override
  String toString() {
    return 'AdminUser(id: $id, name: $name, email: $email, isBlocked: $isBlocked, isSuperuser: $isSuperuser, has2fa: $has2fa, joinedAt: $joinedAt, memberships: $memberships)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminUserImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.isBlocked, isBlocked) ||
                other.isBlocked == isBlocked) &&
            (identical(other.isSuperuser, isSuperuser) ||
                other.isSuperuser == isSuperuser) &&
            (identical(other.has2fa, has2fa) || other.has2fa == has2fa) &&
            (identical(other.joinedAt, joinedAt) ||
                other.joinedAt == joinedAt) &&
            const DeepCollectionEquality().equals(
              other._memberships,
              _memberships,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    email,
    isBlocked,
    isSuperuser,
    has2fa,
    joinedAt,
    const DeepCollectionEquality().hash(_memberships),
  );

  /// Create a copy of AdminUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminUserImplCopyWith<_$AdminUserImpl> get copyWith =>
      __$$AdminUserImplCopyWithImpl<_$AdminUserImpl>(this, _$identity);
}

abstract class _AdminUser implements AdminUser {
  const factory _AdminUser({
    required final String id,
    required final String name,
    required final String email,
    final bool isBlocked,
    final bool isSuperuser,
    final bool has2fa,
    final DateTime? joinedAt,
    final List<AdminUserMembership> memberships,
  }) = _$AdminUserImpl;

  @override
  String get id;
  @override
  String get name;
  @override
  String get email;
  @override
  bool get isBlocked;
  @override
  bool get isSuperuser;
  @override
  bool get has2fa;
  @override
  DateTime? get joinedAt;
  @override
  List<AdminUserMembership> get memberships;

  /// Create a copy of AdminUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminUserImplCopyWith<_$AdminUserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$AdminUserMembership {
  String get groupId => throw _privateConstructorUsedError;
  String get groupName => throw _privateConstructorUsedError;
  String get roleId => throw _privateConstructorUsedError;
  String get roleName => throw _privateConstructorUsedError;

  /// Create a copy of AdminUserMembership
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdminUserMembershipCopyWith<AdminUserMembership> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminUserMembershipCopyWith<$Res> {
  factory $AdminUserMembershipCopyWith(
    AdminUserMembership value,
    $Res Function(AdminUserMembership) then,
  ) = _$AdminUserMembershipCopyWithImpl<$Res, AdminUserMembership>;
  @useResult
  $Res call({String groupId, String groupName, String roleId, String roleName});
}

/// @nodoc
class _$AdminUserMembershipCopyWithImpl<$Res, $Val extends AdminUserMembership>
    implements $AdminUserMembershipCopyWith<$Res> {
  _$AdminUserMembershipCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdminUserMembership
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? groupId = null,
    Object? groupName = null,
    Object? roleId = null,
    Object? roleName = null,
  }) {
    return _then(
      _value.copyWith(
            groupId: null == groupId
                ? _value.groupId
                : groupId // ignore: cast_nullable_to_non_nullable
                      as String,
            groupName: null == groupName
                ? _value.groupName
                : groupName // ignore: cast_nullable_to_non_nullable
                      as String,
            roleId: null == roleId
                ? _value.roleId
                : roleId // ignore: cast_nullable_to_non_nullable
                      as String,
            roleName: null == roleName
                ? _value.roleName
                : roleName // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AdminUserMembershipImplCopyWith<$Res>
    implements $AdminUserMembershipCopyWith<$Res> {
  factory _$$AdminUserMembershipImplCopyWith(
    _$AdminUserMembershipImpl value,
    $Res Function(_$AdminUserMembershipImpl) then,
  ) = __$$AdminUserMembershipImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String groupId, String groupName, String roleId, String roleName});
}

/// @nodoc
class __$$AdminUserMembershipImplCopyWithImpl<$Res>
    extends _$AdminUserMembershipCopyWithImpl<$Res, _$AdminUserMembershipImpl>
    implements _$$AdminUserMembershipImplCopyWith<$Res> {
  __$$AdminUserMembershipImplCopyWithImpl(
    _$AdminUserMembershipImpl _value,
    $Res Function(_$AdminUserMembershipImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdminUserMembership
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? groupId = null,
    Object? groupName = null,
    Object? roleId = null,
    Object? roleName = null,
  }) {
    return _then(
      _$AdminUserMembershipImpl(
        groupId: null == groupId
            ? _value.groupId
            : groupId // ignore: cast_nullable_to_non_nullable
                  as String,
        groupName: null == groupName
            ? _value.groupName
            : groupName // ignore: cast_nullable_to_non_nullable
                  as String,
        roleId: null == roleId
            ? _value.roleId
            : roleId // ignore: cast_nullable_to_non_nullable
                  as String,
        roleName: null == roleName
            ? _value.roleName
            : roleName // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$AdminUserMembershipImpl implements _AdminUserMembership {
  const _$AdminUserMembershipImpl({
    required this.groupId,
    required this.groupName,
    required this.roleId,
    required this.roleName,
  });

  @override
  final String groupId;
  @override
  final String groupName;
  @override
  final String roleId;
  @override
  final String roleName;

  @override
  String toString() {
    return 'AdminUserMembership(groupId: $groupId, groupName: $groupName, roleId: $roleId, roleName: $roleName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminUserMembershipImpl &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.groupName, groupName) ||
                other.groupName == groupName) &&
            (identical(other.roleId, roleId) || other.roleId == roleId) &&
            (identical(other.roleName, roleName) ||
                other.roleName == roleName));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, groupId, groupName, roleId, roleName);

  /// Create a copy of AdminUserMembership
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminUserMembershipImplCopyWith<_$AdminUserMembershipImpl> get copyWith =>
      __$$AdminUserMembershipImplCopyWithImpl<_$AdminUserMembershipImpl>(
        this,
        _$identity,
      );
}

abstract class _AdminUserMembership implements AdminUserMembership {
  const factory _AdminUserMembership({
    required final String groupId,
    required final String groupName,
    required final String roleId,
    required final String roleName,
  }) = _$AdminUserMembershipImpl;

  @override
  String get groupId;
  @override
  String get groupName;
  @override
  String get roleId;
  @override
  String get roleName;

  /// Create a copy of AdminUserMembership
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminUserMembershipImplCopyWith<_$AdminUserMembershipImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UnblockRequest _$UnblockRequestFromJson(Map<String, dynamic> json) {
  return _UnblockRequest.fromJson(json);
}

/// @nodoc
mixin _$UnblockRequest {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String get userName => throw _privateConstructorUsedError;
  String get userEmail => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String? get adminReason => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;

  /// Serializes this UnblockRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UnblockRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UnblockRequestCopyWith<UnblockRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UnblockRequestCopyWith<$Res> {
  factory $UnblockRequestCopyWith(
    UnblockRequest value,
    $Res Function(UnblockRequest) then,
  ) = _$UnblockRequestCopyWithImpl<$Res, UnblockRequest>;
  @useResult
  $Res call({
    String id,
    String userId,
    String userName,
    String userEmail,
    String message,
    String status,
    String? adminReason,
    DateTime createdAt,
  });
}

/// @nodoc
class _$UnblockRequestCopyWithImpl<$Res, $Val extends UnblockRequest>
    implements $UnblockRequestCopyWith<$Res> {
  _$UnblockRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UnblockRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? userName = null,
    Object? userEmail = null,
    Object? message = null,
    Object? status = null,
    Object? adminReason = freezed,
    Object? createdAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            userName: null == userName
                ? _value.userName
                : userName // ignore: cast_nullable_to_non_nullable
                      as String,
            userEmail: null == userEmail
                ? _value.userEmail
                : userEmail // ignore: cast_nullable_to_non_nullable
                      as String,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            adminReason: freezed == adminReason
                ? _value.adminReason
                : adminReason // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UnblockRequestImplCopyWith<$Res>
    implements $UnblockRequestCopyWith<$Res> {
  factory _$$UnblockRequestImplCopyWith(
    _$UnblockRequestImpl value,
    $Res Function(_$UnblockRequestImpl) then,
  ) = __$$UnblockRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String userId,
    String userName,
    String userEmail,
    String message,
    String status,
    String? adminReason,
    DateTime createdAt,
  });
}

/// @nodoc
class __$$UnblockRequestImplCopyWithImpl<$Res>
    extends _$UnblockRequestCopyWithImpl<$Res, _$UnblockRequestImpl>
    implements _$$UnblockRequestImplCopyWith<$Res> {
  __$$UnblockRequestImplCopyWithImpl(
    _$UnblockRequestImpl _value,
    $Res Function(_$UnblockRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UnblockRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? userName = null,
    Object? userEmail = null,
    Object? message = null,
    Object? status = null,
    Object? adminReason = freezed,
    Object? createdAt = null,
  }) {
    return _then(
      _$UnblockRequestImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        userName: null == userName
            ? _value.userName
            : userName // ignore: cast_nullable_to_non_nullable
                  as String,
        userEmail: null == userEmail
            ? _value.userEmail
            : userEmail // ignore: cast_nullable_to_non_nullable
                  as String,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        adminReason: freezed == adminReason
            ? _value.adminReason
            : adminReason // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UnblockRequestImpl implements _UnblockRequest {
  const _$UnblockRequestImpl({
    required this.id,
    this.userId = '',
    this.userName = '',
    this.userEmail = '',
    this.message = '',
    this.status = 'pending',
    this.adminReason,
    required this.createdAt,
  });

  factory _$UnblockRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$UnblockRequestImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey()
  final String userId;
  @override
  @JsonKey()
  final String userName;
  @override
  @JsonKey()
  final String userEmail;
  @override
  @JsonKey()
  final String message;
  @override
  @JsonKey()
  final String status;
  @override
  final String? adminReason;
  @override
  final DateTime createdAt;

  @override
  String toString() {
    return 'UnblockRequest(id: $id, userId: $userId, userName: $userName, userEmail: $userEmail, message: $message, status: $status, adminReason: $adminReason, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UnblockRequestImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.userEmail, userEmail) ||
                other.userEmail == userEmail) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.adminReason, adminReason) ||
                other.adminReason == adminReason) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    userId,
    userName,
    userEmail,
    message,
    status,
    adminReason,
    createdAt,
  );

  /// Create a copy of UnblockRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UnblockRequestImplCopyWith<_$UnblockRequestImpl> get copyWith =>
      __$$UnblockRequestImplCopyWithImpl<_$UnblockRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$UnblockRequestImplToJson(this);
  }
}

abstract class _UnblockRequest implements UnblockRequest {
  const factory _UnblockRequest({
    required final String id,
    final String userId,
    final String userName,
    final String userEmail,
    final String message,
    final String status,
    final String? adminReason,
    required final DateTime createdAt,
  }) = _$UnblockRequestImpl;

  factory _UnblockRequest.fromJson(Map<String, dynamic> json) =
      _$UnblockRequestImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  String get userName;
  @override
  String get userEmail;
  @override
  String get message;
  @override
  String get status;
  @override
  String? get adminReason;
  @override
  DateTime get createdAt;

  /// Create a copy of UnblockRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UnblockRequestImplCopyWith<_$UnblockRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AdminSubscriptionTier _$AdminSubscriptionTierFromJson(
  Map<String, dynamic> json,
) {
  return _AdminSubscriptionTier.fromJson(json);
}

/// @nodoc
mixin _$AdminSubscriptionTier {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get slug => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  int get sortOrder => throw _privateConstructorUsedError;
  bool get isDefault => throw _privateConstructorUsedError;
  bool get isTrial => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  int get maxCollections => throw _privateConstructorUsedError;
  int get maxMembersPerCollection => throw _privateConstructorUsedError;
  int get maxGuestsPerCollection => throw _privateConstructorUsedError;
  int get storageLimitMb => throw _privateConstructorUsedError;
  int get aiCallsPerMonth => throw _privateConstructorUsedError;
  int get apiRequestsPerMinute => throw _privateConstructorUsedError;
  int get apiRequestsPerHour => throw _privateConstructorUsedError;
  int get trialDurationDays => throw _privateConstructorUsedError;
  String get stripeLink => throw _privateConstructorUsedError;
  String? get billingInterval => throw _privateConstructorUsedError;
  int get priceCents => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;

  /// Serializes this AdminSubscriptionTier to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdminSubscriptionTier
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdminSubscriptionTierCopyWith<AdminSubscriptionTier> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminSubscriptionTierCopyWith<$Res> {
  factory $AdminSubscriptionTierCopyWith(
    AdminSubscriptionTier value,
    $Res Function(AdminSubscriptionTier) then,
  ) = _$AdminSubscriptionTierCopyWithImpl<$Res, AdminSubscriptionTier>;
  @useResult
  $Res call({
    String id,
    String name,
    String slug,
    String description,
    int sortOrder,
    bool isDefault,
    bool isTrial,
    bool isActive,
    int maxCollections,
    int maxMembersPerCollection,
    int maxGuestsPerCollection,
    int storageLimitMb,
    int aiCallsPerMonth,
    int apiRequestsPerMinute,
    int apiRequestsPerHour,
    int trialDurationDays,
    String stripeLink,
    String? billingInterval,
    int priceCents,
    String currency,
  });
}

/// @nodoc
class _$AdminSubscriptionTierCopyWithImpl<
  $Res,
  $Val extends AdminSubscriptionTier
>
    implements $AdminSubscriptionTierCopyWith<$Res> {
  _$AdminSubscriptionTierCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdminSubscriptionTier
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? slug = null,
    Object? description = null,
    Object? sortOrder = null,
    Object? isDefault = null,
    Object? isTrial = null,
    Object? isActive = null,
    Object? maxCollections = null,
    Object? maxMembersPerCollection = null,
    Object? maxGuestsPerCollection = null,
    Object? storageLimitMb = null,
    Object? aiCallsPerMonth = null,
    Object? apiRequestsPerMinute = null,
    Object? apiRequestsPerHour = null,
    Object? trialDurationDays = null,
    Object? stripeLink = null,
    Object? billingInterval = freezed,
    Object? priceCents = null,
    Object? currency = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            slug: null == slug
                ? _value.slug
                : slug // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            sortOrder: null == sortOrder
                ? _value.sortOrder
                : sortOrder // ignore: cast_nullable_to_non_nullable
                      as int,
            isDefault: null == isDefault
                ? _value.isDefault
                : isDefault // ignore: cast_nullable_to_non_nullable
                      as bool,
            isTrial: null == isTrial
                ? _value.isTrial
                : isTrial // ignore: cast_nullable_to_non_nullable
                      as bool,
            isActive: null == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool,
            maxCollections: null == maxCollections
                ? _value.maxCollections
                : maxCollections // ignore: cast_nullable_to_non_nullable
                      as int,
            maxMembersPerCollection: null == maxMembersPerCollection
                ? _value.maxMembersPerCollection
                : maxMembersPerCollection // ignore: cast_nullable_to_non_nullable
                      as int,
            maxGuestsPerCollection: null == maxGuestsPerCollection
                ? _value.maxGuestsPerCollection
                : maxGuestsPerCollection // ignore: cast_nullable_to_non_nullable
                      as int,
            storageLimitMb: null == storageLimitMb
                ? _value.storageLimitMb
                : storageLimitMb // ignore: cast_nullable_to_non_nullable
                      as int,
            aiCallsPerMonth: null == aiCallsPerMonth
                ? _value.aiCallsPerMonth
                : aiCallsPerMonth // ignore: cast_nullable_to_non_nullable
                      as int,
            apiRequestsPerMinute: null == apiRequestsPerMinute
                ? _value.apiRequestsPerMinute
                : apiRequestsPerMinute // ignore: cast_nullable_to_non_nullable
                      as int,
            apiRequestsPerHour: null == apiRequestsPerHour
                ? _value.apiRequestsPerHour
                : apiRequestsPerHour // ignore: cast_nullable_to_non_nullable
                      as int,
            trialDurationDays: null == trialDurationDays
                ? _value.trialDurationDays
                : trialDurationDays // ignore: cast_nullable_to_non_nullable
                      as int,
            stripeLink: null == stripeLink
                ? _value.stripeLink
                : stripeLink // ignore: cast_nullable_to_non_nullable
                      as String,
            billingInterval: freezed == billingInterval
                ? _value.billingInterval
                : billingInterval // ignore: cast_nullable_to_non_nullable
                      as String?,
            priceCents: null == priceCents
                ? _value.priceCents
                : priceCents // ignore: cast_nullable_to_non_nullable
                      as int,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AdminSubscriptionTierImplCopyWith<$Res>
    implements $AdminSubscriptionTierCopyWith<$Res> {
  factory _$$AdminSubscriptionTierImplCopyWith(
    _$AdminSubscriptionTierImpl value,
    $Res Function(_$AdminSubscriptionTierImpl) then,
  ) = __$$AdminSubscriptionTierImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String slug,
    String description,
    int sortOrder,
    bool isDefault,
    bool isTrial,
    bool isActive,
    int maxCollections,
    int maxMembersPerCollection,
    int maxGuestsPerCollection,
    int storageLimitMb,
    int aiCallsPerMonth,
    int apiRequestsPerMinute,
    int apiRequestsPerHour,
    int trialDurationDays,
    String stripeLink,
    String? billingInterval,
    int priceCents,
    String currency,
  });
}

/// @nodoc
class __$$AdminSubscriptionTierImplCopyWithImpl<$Res>
    extends
        _$AdminSubscriptionTierCopyWithImpl<$Res, _$AdminSubscriptionTierImpl>
    implements _$$AdminSubscriptionTierImplCopyWith<$Res> {
  __$$AdminSubscriptionTierImplCopyWithImpl(
    _$AdminSubscriptionTierImpl _value,
    $Res Function(_$AdminSubscriptionTierImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdminSubscriptionTier
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? slug = null,
    Object? description = null,
    Object? sortOrder = null,
    Object? isDefault = null,
    Object? isTrial = null,
    Object? isActive = null,
    Object? maxCollections = null,
    Object? maxMembersPerCollection = null,
    Object? maxGuestsPerCollection = null,
    Object? storageLimitMb = null,
    Object? aiCallsPerMonth = null,
    Object? apiRequestsPerMinute = null,
    Object? apiRequestsPerHour = null,
    Object? trialDurationDays = null,
    Object? stripeLink = null,
    Object? billingInterval = freezed,
    Object? priceCents = null,
    Object? currency = null,
  }) {
    return _then(
      _$AdminSubscriptionTierImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        slug: null == slug
            ? _value.slug
            : slug // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        sortOrder: null == sortOrder
            ? _value.sortOrder
            : sortOrder // ignore: cast_nullable_to_non_nullable
                  as int,
        isDefault: null == isDefault
            ? _value.isDefault
            : isDefault // ignore: cast_nullable_to_non_nullable
                  as bool,
        isTrial: null == isTrial
            ? _value.isTrial
            : isTrial // ignore: cast_nullable_to_non_nullable
                  as bool,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        maxCollections: null == maxCollections
            ? _value.maxCollections
            : maxCollections // ignore: cast_nullable_to_non_nullable
                  as int,
        maxMembersPerCollection: null == maxMembersPerCollection
            ? _value.maxMembersPerCollection
            : maxMembersPerCollection // ignore: cast_nullable_to_non_nullable
                  as int,
        maxGuestsPerCollection: null == maxGuestsPerCollection
            ? _value.maxGuestsPerCollection
            : maxGuestsPerCollection // ignore: cast_nullable_to_non_nullable
                  as int,
        storageLimitMb: null == storageLimitMb
            ? _value.storageLimitMb
            : storageLimitMb // ignore: cast_nullable_to_non_nullable
                  as int,
        aiCallsPerMonth: null == aiCallsPerMonth
            ? _value.aiCallsPerMonth
            : aiCallsPerMonth // ignore: cast_nullable_to_non_nullable
                  as int,
        apiRequestsPerMinute: null == apiRequestsPerMinute
            ? _value.apiRequestsPerMinute
            : apiRequestsPerMinute // ignore: cast_nullable_to_non_nullable
                  as int,
        apiRequestsPerHour: null == apiRequestsPerHour
            ? _value.apiRequestsPerHour
            : apiRequestsPerHour // ignore: cast_nullable_to_non_nullable
                  as int,
        trialDurationDays: null == trialDurationDays
            ? _value.trialDurationDays
            : trialDurationDays // ignore: cast_nullable_to_non_nullable
                  as int,
        stripeLink: null == stripeLink
            ? _value.stripeLink
            : stripeLink // ignore: cast_nullable_to_non_nullable
                  as String,
        billingInterval: freezed == billingInterval
            ? _value.billingInterval
            : billingInterval // ignore: cast_nullable_to_non_nullable
                  as String?,
        priceCents: null == priceCents
            ? _value.priceCents
            : priceCents // ignore: cast_nullable_to_non_nullable
                  as int,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminSubscriptionTierImpl implements _AdminSubscriptionTier {
  const _$AdminSubscriptionTierImpl({
    required this.id,
    required this.name,
    this.slug = '',
    this.description = '',
    this.sortOrder = 0,
    this.isDefault = false,
    this.isTrial = false,
    this.isActive = true,
    this.maxCollections = 0,
    this.maxMembersPerCollection = 0,
    this.maxGuestsPerCollection = 0,
    this.storageLimitMb = 0,
    this.aiCallsPerMonth = 0,
    this.apiRequestsPerMinute = 0,
    this.apiRequestsPerHour = 0,
    this.trialDurationDays = 0,
    this.stripeLink = '',
    this.billingInterval,
    this.priceCents = 0,
    this.currency = 'usd',
  });

  factory _$AdminSubscriptionTierImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdminSubscriptionTierImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey()
  final String slug;
  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey()
  final int sortOrder;
  @override
  @JsonKey()
  final bool isDefault;
  @override
  @JsonKey()
  final bool isTrial;
  @override
  @JsonKey()
  final bool isActive;
  @override
  @JsonKey()
  final int maxCollections;
  @override
  @JsonKey()
  final int maxMembersPerCollection;
  @override
  @JsonKey()
  final int maxGuestsPerCollection;
  @override
  @JsonKey()
  final int storageLimitMb;
  @override
  @JsonKey()
  final int aiCallsPerMonth;
  @override
  @JsonKey()
  final int apiRequestsPerMinute;
  @override
  @JsonKey()
  final int apiRequestsPerHour;
  @override
  @JsonKey()
  final int trialDurationDays;
  @override
  @JsonKey()
  final String stripeLink;
  @override
  final String? billingInterval;
  @override
  @JsonKey()
  final int priceCents;
  @override
  @JsonKey()
  final String currency;

  @override
  String toString() {
    return 'AdminSubscriptionTier(id: $id, name: $name, slug: $slug, description: $description, sortOrder: $sortOrder, isDefault: $isDefault, isTrial: $isTrial, isActive: $isActive, maxCollections: $maxCollections, maxMembersPerCollection: $maxMembersPerCollection, maxGuestsPerCollection: $maxGuestsPerCollection, storageLimitMb: $storageLimitMb, aiCallsPerMonth: $aiCallsPerMonth, apiRequestsPerMinute: $apiRequestsPerMinute, apiRequestsPerHour: $apiRequestsPerHour, trialDurationDays: $trialDurationDays, stripeLink: $stripeLink, billingInterval: $billingInterval, priceCents: $priceCents, currency: $currency)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminSubscriptionTierImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.slug, slug) || other.slug == slug) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder) &&
            (identical(other.isDefault, isDefault) ||
                other.isDefault == isDefault) &&
            (identical(other.isTrial, isTrial) || other.isTrial == isTrial) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.maxCollections, maxCollections) ||
                other.maxCollections == maxCollections) &&
            (identical(
                  other.maxMembersPerCollection,
                  maxMembersPerCollection,
                ) ||
                other.maxMembersPerCollection == maxMembersPerCollection) &&
            (identical(other.maxGuestsPerCollection, maxGuestsPerCollection) ||
                other.maxGuestsPerCollection == maxGuestsPerCollection) &&
            (identical(other.storageLimitMb, storageLimitMb) ||
                other.storageLimitMb == storageLimitMb) &&
            (identical(other.aiCallsPerMonth, aiCallsPerMonth) ||
                other.aiCallsPerMonth == aiCallsPerMonth) &&
            (identical(other.apiRequestsPerMinute, apiRequestsPerMinute) ||
                other.apiRequestsPerMinute == apiRequestsPerMinute) &&
            (identical(other.apiRequestsPerHour, apiRequestsPerHour) ||
                other.apiRequestsPerHour == apiRequestsPerHour) &&
            (identical(other.trialDurationDays, trialDurationDays) ||
                other.trialDurationDays == trialDurationDays) &&
            (identical(other.stripeLink, stripeLink) ||
                other.stripeLink == stripeLink) &&
            (identical(other.billingInterval, billingInterval) ||
                other.billingInterval == billingInterval) &&
            (identical(other.priceCents, priceCents) ||
                other.priceCents == priceCents) &&
            (identical(other.currency, currency) ||
                other.currency == currency));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    name,
    slug,
    description,
    sortOrder,
    isDefault,
    isTrial,
    isActive,
    maxCollections,
    maxMembersPerCollection,
    maxGuestsPerCollection,
    storageLimitMb,
    aiCallsPerMonth,
    apiRequestsPerMinute,
    apiRequestsPerHour,
    trialDurationDays,
    stripeLink,
    billingInterval,
    priceCents,
    currency,
  ]);

  /// Create a copy of AdminSubscriptionTier
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminSubscriptionTierImplCopyWith<_$AdminSubscriptionTierImpl>
  get copyWith =>
      __$$AdminSubscriptionTierImplCopyWithImpl<_$AdminSubscriptionTierImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminSubscriptionTierImplToJson(this);
  }
}

abstract class _AdminSubscriptionTier implements AdminSubscriptionTier {
  const factory _AdminSubscriptionTier({
    required final String id,
    required final String name,
    final String slug,
    final String description,
    final int sortOrder,
    final bool isDefault,
    final bool isTrial,
    final bool isActive,
    final int maxCollections,
    final int maxMembersPerCollection,
    final int maxGuestsPerCollection,
    final int storageLimitMb,
    final int aiCallsPerMonth,
    final int apiRequestsPerMinute,
    final int apiRequestsPerHour,
    final int trialDurationDays,
    final String stripeLink,
    final String? billingInterval,
    final int priceCents,
    final String currency,
  }) = _$AdminSubscriptionTierImpl;

  factory _AdminSubscriptionTier.fromJson(Map<String, dynamic> json) =
      _$AdminSubscriptionTierImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get slug;
  @override
  String get description;
  @override
  int get sortOrder;
  @override
  bool get isDefault;
  @override
  bool get isTrial;
  @override
  bool get isActive;
  @override
  int get maxCollections;
  @override
  int get maxMembersPerCollection;
  @override
  int get maxGuestsPerCollection;
  @override
  int get storageLimitMb;
  @override
  int get aiCallsPerMonth;
  @override
  int get apiRequestsPerMinute;
  @override
  int get apiRequestsPerHour;
  @override
  int get trialDurationDays;
  @override
  String get stripeLink;
  @override
  String? get billingInterval;
  @override
  int get priceCents;
  @override
  String get currency;

  /// Create a copy of AdminSubscriptionTier
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminSubscriptionTierImplCopyWith<_$AdminSubscriptionTierImpl>
  get copyWith => throw _privateConstructorUsedError;
}

AdminSubscriptionTierInput _$AdminSubscriptionTierInputFromJson(
  Map<String, dynamic> json,
) {
  return _AdminSubscriptionTierInput.fromJson(json);
}

/// @nodoc
mixin _$AdminSubscriptionTierInput {
  String get name => throw _privateConstructorUsedError;
  String get slug => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  int get sortOrder => throw _privateConstructorUsedError;
  bool get isDefault => throw _privateConstructorUsedError;
  bool get isTrial => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  int get maxCollections => throw _privateConstructorUsedError;
  int get maxMembersPerCollection => throw _privateConstructorUsedError;
  int get maxGuestsPerCollection => throw _privateConstructorUsedError;
  int get storageLimitMb => throw _privateConstructorUsedError;
  int get aiCallsPerMonth => throw _privateConstructorUsedError;
  int get apiRequestsPerMinute => throw _privateConstructorUsedError;
  int get apiRequestsPerHour => throw _privateConstructorUsedError;
  int get trialDurationDays => throw _privateConstructorUsedError;
  String get stripeLink =>
      throw _privateConstructorUsedError; // null = no interval on create; the Go *pointer leaves it unchanged on
  // update (the backend cannot clear it).
  String? get billingInterval => throw _privateConstructorUsedError;
  int get priceCents => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;

  /// Serializes this AdminSubscriptionTierInput to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdminSubscriptionTierInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdminSubscriptionTierInputCopyWith<AdminSubscriptionTierInput>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminSubscriptionTierInputCopyWith<$Res> {
  factory $AdminSubscriptionTierInputCopyWith(
    AdminSubscriptionTierInput value,
    $Res Function(AdminSubscriptionTierInput) then,
  ) =
      _$AdminSubscriptionTierInputCopyWithImpl<
        $Res,
        AdminSubscriptionTierInput
      >;
  @useResult
  $Res call({
    String name,
    String slug,
    String description,
    int sortOrder,
    bool isDefault,
    bool isTrial,
    bool isActive,
    int maxCollections,
    int maxMembersPerCollection,
    int maxGuestsPerCollection,
    int storageLimitMb,
    int aiCallsPerMonth,
    int apiRequestsPerMinute,
    int apiRequestsPerHour,
    int trialDurationDays,
    String stripeLink,
    String? billingInterval,
    int priceCents,
    String currency,
  });
}

/// @nodoc
class _$AdminSubscriptionTierInputCopyWithImpl<
  $Res,
  $Val extends AdminSubscriptionTierInput
>
    implements $AdminSubscriptionTierInputCopyWith<$Res> {
  _$AdminSubscriptionTierInputCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdminSubscriptionTierInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? slug = null,
    Object? description = null,
    Object? sortOrder = null,
    Object? isDefault = null,
    Object? isTrial = null,
    Object? isActive = null,
    Object? maxCollections = null,
    Object? maxMembersPerCollection = null,
    Object? maxGuestsPerCollection = null,
    Object? storageLimitMb = null,
    Object? aiCallsPerMonth = null,
    Object? apiRequestsPerMinute = null,
    Object? apiRequestsPerHour = null,
    Object? trialDurationDays = null,
    Object? stripeLink = null,
    Object? billingInterval = freezed,
    Object? priceCents = null,
    Object? currency = null,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            slug: null == slug
                ? _value.slug
                : slug // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            sortOrder: null == sortOrder
                ? _value.sortOrder
                : sortOrder // ignore: cast_nullable_to_non_nullable
                      as int,
            isDefault: null == isDefault
                ? _value.isDefault
                : isDefault // ignore: cast_nullable_to_non_nullable
                      as bool,
            isTrial: null == isTrial
                ? _value.isTrial
                : isTrial // ignore: cast_nullable_to_non_nullable
                      as bool,
            isActive: null == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool,
            maxCollections: null == maxCollections
                ? _value.maxCollections
                : maxCollections // ignore: cast_nullable_to_non_nullable
                      as int,
            maxMembersPerCollection: null == maxMembersPerCollection
                ? _value.maxMembersPerCollection
                : maxMembersPerCollection // ignore: cast_nullable_to_non_nullable
                      as int,
            maxGuestsPerCollection: null == maxGuestsPerCollection
                ? _value.maxGuestsPerCollection
                : maxGuestsPerCollection // ignore: cast_nullable_to_non_nullable
                      as int,
            storageLimitMb: null == storageLimitMb
                ? _value.storageLimitMb
                : storageLimitMb // ignore: cast_nullable_to_non_nullable
                      as int,
            aiCallsPerMonth: null == aiCallsPerMonth
                ? _value.aiCallsPerMonth
                : aiCallsPerMonth // ignore: cast_nullable_to_non_nullable
                      as int,
            apiRequestsPerMinute: null == apiRequestsPerMinute
                ? _value.apiRequestsPerMinute
                : apiRequestsPerMinute // ignore: cast_nullable_to_non_nullable
                      as int,
            apiRequestsPerHour: null == apiRequestsPerHour
                ? _value.apiRequestsPerHour
                : apiRequestsPerHour // ignore: cast_nullable_to_non_nullable
                      as int,
            trialDurationDays: null == trialDurationDays
                ? _value.trialDurationDays
                : trialDurationDays // ignore: cast_nullable_to_non_nullable
                      as int,
            stripeLink: null == stripeLink
                ? _value.stripeLink
                : stripeLink // ignore: cast_nullable_to_non_nullable
                      as String,
            billingInterval: freezed == billingInterval
                ? _value.billingInterval
                : billingInterval // ignore: cast_nullable_to_non_nullable
                      as String?,
            priceCents: null == priceCents
                ? _value.priceCents
                : priceCents // ignore: cast_nullable_to_non_nullable
                      as int,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AdminSubscriptionTierInputImplCopyWith<$Res>
    implements $AdminSubscriptionTierInputCopyWith<$Res> {
  factory _$$AdminSubscriptionTierInputImplCopyWith(
    _$AdminSubscriptionTierInputImpl value,
    $Res Function(_$AdminSubscriptionTierInputImpl) then,
  ) = __$$AdminSubscriptionTierInputImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    String slug,
    String description,
    int sortOrder,
    bool isDefault,
    bool isTrial,
    bool isActive,
    int maxCollections,
    int maxMembersPerCollection,
    int maxGuestsPerCollection,
    int storageLimitMb,
    int aiCallsPerMonth,
    int apiRequestsPerMinute,
    int apiRequestsPerHour,
    int trialDurationDays,
    String stripeLink,
    String? billingInterval,
    int priceCents,
    String currency,
  });
}

/// @nodoc
class __$$AdminSubscriptionTierInputImplCopyWithImpl<$Res>
    extends
        _$AdminSubscriptionTierInputCopyWithImpl<
          $Res,
          _$AdminSubscriptionTierInputImpl
        >
    implements _$$AdminSubscriptionTierInputImplCopyWith<$Res> {
  __$$AdminSubscriptionTierInputImplCopyWithImpl(
    _$AdminSubscriptionTierInputImpl _value,
    $Res Function(_$AdminSubscriptionTierInputImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdminSubscriptionTierInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? slug = null,
    Object? description = null,
    Object? sortOrder = null,
    Object? isDefault = null,
    Object? isTrial = null,
    Object? isActive = null,
    Object? maxCollections = null,
    Object? maxMembersPerCollection = null,
    Object? maxGuestsPerCollection = null,
    Object? storageLimitMb = null,
    Object? aiCallsPerMonth = null,
    Object? apiRequestsPerMinute = null,
    Object? apiRequestsPerHour = null,
    Object? trialDurationDays = null,
    Object? stripeLink = null,
    Object? billingInterval = freezed,
    Object? priceCents = null,
    Object? currency = null,
  }) {
    return _then(
      _$AdminSubscriptionTierInputImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        slug: null == slug
            ? _value.slug
            : slug // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        sortOrder: null == sortOrder
            ? _value.sortOrder
            : sortOrder // ignore: cast_nullable_to_non_nullable
                  as int,
        isDefault: null == isDefault
            ? _value.isDefault
            : isDefault // ignore: cast_nullable_to_non_nullable
                  as bool,
        isTrial: null == isTrial
            ? _value.isTrial
            : isTrial // ignore: cast_nullable_to_non_nullable
                  as bool,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        maxCollections: null == maxCollections
            ? _value.maxCollections
            : maxCollections // ignore: cast_nullable_to_non_nullable
                  as int,
        maxMembersPerCollection: null == maxMembersPerCollection
            ? _value.maxMembersPerCollection
            : maxMembersPerCollection // ignore: cast_nullable_to_non_nullable
                  as int,
        maxGuestsPerCollection: null == maxGuestsPerCollection
            ? _value.maxGuestsPerCollection
            : maxGuestsPerCollection // ignore: cast_nullable_to_non_nullable
                  as int,
        storageLimitMb: null == storageLimitMb
            ? _value.storageLimitMb
            : storageLimitMb // ignore: cast_nullable_to_non_nullable
                  as int,
        aiCallsPerMonth: null == aiCallsPerMonth
            ? _value.aiCallsPerMonth
            : aiCallsPerMonth // ignore: cast_nullable_to_non_nullable
                  as int,
        apiRequestsPerMinute: null == apiRequestsPerMinute
            ? _value.apiRequestsPerMinute
            : apiRequestsPerMinute // ignore: cast_nullable_to_non_nullable
                  as int,
        apiRequestsPerHour: null == apiRequestsPerHour
            ? _value.apiRequestsPerHour
            : apiRequestsPerHour // ignore: cast_nullable_to_non_nullable
                  as int,
        trialDurationDays: null == trialDurationDays
            ? _value.trialDurationDays
            : trialDurationDays // ignore: cast_nullable_to_non_nullable
                  as int,
        stripeLink: null == stripeLink
            ? _value.stripeLink
            : stripeLink // ignore: cast_nullable_to_non_nullable
                  as String,
        billingInterval: freezed == billingInterval
            ? _value.billingInterval
            : billingInterval // ignore: cast_nullable_to_non_nullable
                  as String?,
        priceCents: null == priceCents
            ? _value.priceCents
            : priceCents // ignore: cast_nullable_to_non_nullable
                  as int,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminSubscriptionTierInputImpl implements _AdminSubscriptionTierInput {
  const _$AdminSubscriptionTierInputImpl({
    required this.name,
    required this.slug,
    this.description = '',
    this.sortOrder = 0,
    this.isDefault = false,
    this.isTrial = false,
    this.isActive = true,
    this.maxCollections = 0,
    this.maxMembersPerCollection = 0,
    this.maxGuestsPerCollection = 0,
    this.storageLimitMb = 0,
    this.aiCallsPerMonth = 0,
    this.apiRequestsPerMinute = 0,
    this.apiRequestsPerHour = 0,
    this.trialDurationDays = 0,
    this.stripeLink = '',
    this.billingInterval,
    this.priceCents = 0,
    this.currency = 'usd',
  });

  factory _$AdminSubscriptionTierInputImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$AdminSubscriptionTierInputImplFromJson(json);

  @override
  final String name;
  @override
  final String slug;
  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey()
  final int sortOrder;
  @override
  @JsonKey()
  final bool isDefault;
  @override
  @JsonKey()
  final bool isTrial;
  @override
  @JsonKey()
  final bool isActive;
  @override
  @JsonKey()
  final int maxCollections;
  @override
  @JsonKey()
  final int maxMembersPerCollection;
  @override
  @JsonKey()
  final int maxGuestsPerCollection;
  @override
  @JsonKey()
  final int storageLimitMb;
  @override
  @JsonKey()
  final int aiCallsPerMonth;
  @override
  @JsonKey()
  final int apiRequestsPerMinute;
  @override
  @JsonKey()
  final int apiRequestsPerHour;
  @override
  @JsonKey()
  final int trialDurationDays;
  @override
  @JsonKey()
  final String stripeLink;
  // null = no interval on create; the Go *pointer leaves it unchanged on
  // update (the backend cannot clear it).
  @override
  final String? billingInterval;
  @override
  @JsonKey()
  final int priceCents;
  @override
  @JsonKey()
  final String currency;

  @override
  String toString() {
    return 'AdminSubscriptionTierInput(name: $name, slug: $slug, description: $description, sortOrder: $sortOrder, isDefault: $isDefault, isTrial: $isTrial, isActive: $isActive, maxCollections: $maxCollections, maxMembersPerCollection: $maxMembersPerCollection, maxGuestsPerCollection: $maxGuestsPerCollection, storageLimitMb: $storageLimitMb, aiCallsPerMonth: $aiCallsPerMonth, apiRequestsPerMinute: $apiRequestsPerMinute, apiRequestsPerHour: $apiRequestsPerHour, trialDurationDays: $trialDurationDays, stripeLink: $stripeLink, billingInterval: $billingInterval, priceCents: $priceCents, currency: $currency)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminSubscriptionTierInputImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.slug, slug) || other.slug == slug) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder) &&
            (identical(other.isDefault, isDefault) ||
                other.isDefault == isDefault) &&
            (identical(other.isTrial, isTrial) || other.isTrial == isTrial) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.maxCollections, maxCollections) ||
                other.maxCollections == maxCollections) &&
            (identical(
                  other.maxMembersPerCollection,
                  maxMembersPerCollection,
                ) ||
                other.maxMembersPerCollection == maxMembersPerCollection) &&
            (identical(other.maxGuestsPerCollection, maxGuestsPerCollection) ||
                other.maxGuestsPerCollection == maxGuestsPerCollection) &&
            (identical(other.storageLimitMb, storageLimitMb) ||
                other.storageLimitMb == storageLimitMb) &&
            (identical(other.aiCallsPerMonth, aiCallsPerMonth) ||
                other.aiCallsPerMonth == aiCallsPerMonth) &&
            (identical(other.apiRequestsPerMinute, apiRequestsPerMinute) ||
                other.apiRequestsPerMinute == apiRequestsPerMinute) &&
            (identical(other.apiRequestsPerHour, apiRequestsPerHour) ||
                other.apiRequestsPerHour == apiRequestsPerHour) &&
            (identical(other.trialDurationDays, trialDurationDays) ||
                other.trialDurationDays == trialDurationDays) &&
            (identical(other.stripeLink, stripeLink) ||
                other.stripeLink == stripeLink) &&
            (identical(other.billingInterval, billingInterval) ||
                other.billingInterval == billingInterval) &&
            (identical(other.priceCents, priceCents) ||
                other.priceCents == priceCents) &&
            (identical(other.currency, currency) ||
                other.currency == currency));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    name,
    slug,
    description,
    sortOrder,
    isDefault,
    isTrial,
    isActive,
    maxCollections,
    maxMembersPerCollection,
    maxGuestsPerCollection,
    storageLimitMb,
    aiCallsPerMonth,
    apiRequestsPerMinute,
    apiRequestsPerHour,
    trialDurationDays,
    stripeLink,
    billingInterval,
    priceCents,
    currency,
  ]);

  /// Create a copy of AdminSubscriptionTierInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminSubscriptionTierInputImplCopyWith<_$AdminSubscriptionTierInputImpl>
  get copyWith =>
      __$$AdminSubscriptionTierInputImplCopyWithImpl<
        _$AdminSubscriptionTierInputImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminSubscriptionTierInputImplToJson(this);
  }
}

abstract class _AdminSubscriptionTierInput
    implements AdminSubscriptionTierInput {
  const factory _AdminSubscriptionTierInput({
    required final String name,
    required final String slug,
    final String description,
    final int sortOrder,
    final bool isDefault,
    final bool isTrial,
    final bool isActive,
    final int maxCollections,
    final int maxMembersPerCollection,
    final int maxGuestsPerCollection,
    final int storageLimitMb,
    final int aiCallsPerMonth,
    final int apiRequestsPerMinute,
    final int apiRequestsPerHour,
    final int trialDurationDays,
    final String stripeLink,
    final String? billingInterval,
    final int priceCents,
    final String currency,
  }) = _$AdminSubscriptionTierInputImpl;

  factory _AdminSubscriptionTierInput.fromJson(Map<String, dynamic> json) =
      _$AdminSubscriptionTierInputImpl.fromJson;

  @override
  String get name;
  @override
  String get slug;
  @override
  String get description;
  @override
  int get sortOrder;
  @override
  bool get isDefault;
  @override
  bool get isTrial;
  @override
  bool get isActive;
  @override
  int get maxCollections;
  @override
  int get maxMembersPerCollection;
  @override
  int get maxGuestsPerCollection;
  @override
  int get storageLimitMb;
  @override
  int get aiCallsPerMonth;
  @override
  int get apiRequestsPerMinute;
  @override
  int get apiRequestsPerHour;
  @override
  int get trialDurationDays;
  @override
  String get stripeLink; // null = no interval on create; the Go *pointer leaves it unchanged on
  // update (the backend cannot clear it).
  @override
  String? get billingInterval;
  @override
  int get priceCents;
  @override
  String get currency;

  /// Create a copy of AdminSubscriptionTierInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminSubscriptionTierInputImplCopyWith<_$AdminSubscriptionTierInputImpl>
  get copyWith => throw _privateConstructorUsedError;
}

UserSubscription _$UserSubscriptionFromJson(Map<String, dynamic> json) {
  return _UserSubscription.fromJson(json);
}

/// @nodoc
mixin _$UserSubscription {
  String get userId => throw _privateConstructorUsedError;
  String get userName => throw _privateConstructorUsedError;
  String get userEmail => throw _privateConstructorUsedError;
  AdminUserSubscriptionDetail? get subscription =>
      throw _privateConstructorUsedError;

  /// Serializes this UserSubscription to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserSubscription
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserSubscriptionCopyWith<UserSubscription> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserSubscriptionCopyWith<$Res> {
  factory $UserSubscriptionCopyWith(
    UserSubscription value,
    $Res Function(UserSubscription) then,
  ) = _$UserSubscriptionCopyWithImpl<$Res, UserSubscription>;
  @useResult
  $Res call({
    String userId,
    String userName,
    String userEmail,
    AdminUserSubscriptionDetail? subscription,
  });

  $AdminUserSubscriptionDetailCopyWith<$Res>? get subscription;
}

/// @nodoc
class _$UserSubscriptionCopyWithImpl<$Res, $Val extends UserSubscription>
    implements $UserSubscriptionCopyWith<$Res> {
  _$UserSubscriptionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserSubscription
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? userName = null,
    Object? userEmail = null,
    Object? subscription = freezed,
  }) {
    return _then(
      _value.copyWith(
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            userName: null == userName
                ? _value.userName
                : userName // ignore: cast_nullable_to_non_nullable
                      as String,
            userEmail: null == userEmail
                ? _value.userEmail
                : userEmail // ignore: cast_nullable_to_non_nullable
                      as String,
            subscription: freezed == subscription
                ? _value.subscription
                : subscription // ignore: cast_nullable_to_non_nullable
                      as AdminUserSubscriptionDetail?,
          )
          as $Val,
    );
  }

  /// Create a copy of UserSubscription
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AdminUserSubscriptionDetailCopyWith<$Res>? get subscription {
    if (_value.subscription == null) {
      return null;
    }

    return $AdminUserSubscriptionDetailCopyWith<$Res>(_value.subscription!, (
      value,
    ) {
      return _then(_value.copyWith(subscription: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UserSubscriptionImplCopyWith<$Res>
    implements $UserSubscriptionCopyWith<$Res> {
  factory _$$UserSubscriptionImplCopyWith(
    _$UserSubscriptionImpl value,
    $Res Function(_$UserSubscriptionImpl) then,
  ) = __$$UserSubscriptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String userId,
    String userName,
    String userEmail,
    AdminUserSubscriptionDetail? subscription,
  });

  @override
  $AdminUserSubscriptionDetailCopyWith<$Res>? get subscription;
}

/// @nodoc
class __$$UserSubscriptionImplCopyWithImpl<$Res>
    extends _$UserSubscriptionCopyWithImpl<$Res, _$UserSubscriptionImpl>
    implements _$$UserSubscriptionImplCopyWith<$Res> {
  __$$UserSubscriptionImplCopyWithImpl(
    _$UserSubscriptionImpl _value,
    $Res Function(_$UserSubscriptionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UserSubscription
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? userName = null,
    Object? userEmail = null,
    Object? subscription = freezed,
  }) {
    return _then(
      _$UserSubscriptionImpl(
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        userName: null == userName
            ? _value.userName
            : userName // ignore: cast_nullable_to_non_nullable
                  as String,
        userEmail: null == userEmail
            ? _value.userEmail
            : userEmail // ignore: cast_nullable_to_non_nullable
                  as String,
        subscription: freezed == subscription
            ? _value.subscription
            : subscription // ignore: cast_nullable_to_non_nullable
                  as AdminUserSubscriptionDetail?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UserSubscriptionImpl extends _UserSubscription {
  const _$UserSubscriptionImpl({
    required this.userId,
    this.userName = '',
    this.userEmail = '',
    this.subscription,
  }) : super._();

  factory _$UserSubscriptionImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserSubscriptionImplFromJson(json);

  @override
  final String userId;
  @override
  @JsonKey()
  final String userName;
  @override
  @JsonKey()
  final String userEmail;
  @override
  final AdminUserSubscriptionDetail? subscription;

  @override
  String toString() {
    return 'UserSubscription(userId: $userId, userName: $userName, userEmail: $userEmail, subscription: $subscription)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserSubscriptionImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.userEmail, userEmail) ||
                other.userEmail == userEmail) &&
            (identical(other.subscription, subscription) ||
                other.subscription == subscription));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, userId, userName, userEmail, subscription);

  /// Create a copy of UserSubscription
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserSubscriptionImplCopyWith<_$UserSubscriptionImpl> get copyWith =>
      __$$UserSubscriptionImplCopyWithImpl<_$UserSubscriptionImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$UserSubscriptionImplToJson(this);
  }
}

abstract class _UserSubscription extends UserSubscription {
  const factory _UserSubscription({
    required final String userId,
    final String userName,
    final String userEmail,
    final AdminUserSubscriptionDetail? subscription,
  }) = _$UserSubscriptionImpl;
  const _UserSubscription._() : super._();

  factory _UserSubscription.fromJson(Map<String, dynamic> json) =
      _$UserSubscriptionImpl.fromJson;

  @override
  String get userId;
  @override
  String get userName;
  @override
  String get userEmail;
  @override
  AdminUserSubscriptionDetail? get subscription;

  /// Create a copy of UserSubscription
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserSubscriptionImplCopyWith<_$UserSubscriptionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AdminUserSubscriptionDetail _$AdminUserSubscriptionDetailFromJson(
  Map<String, dynamic> json,
) {
  return _AdminUserSubscriptionDetail.fromJson(json);
}

/// @nodoc
mixin _$AdminUserSubscriptionDetail {
  String get tierId => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  DateTime? get expiresAt => throw _privateConstructorUsedError;
  String get assignedBy => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  AdminSubscriptionTier? get tier => throw _privateConstructorUsedError;

  /// Serializes this AdminUserSubscriptionDetail to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdminUserSubscriptionDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdminUserSubscriptionDetailCopyWith<AdminUserSubscriptionDetail>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminUserSubscriptionDetailCopyWith<$Res> {
  factory $AdminUserSubscriptionDetailCopyWith(
    AdminUserSubscriptionDetail value,
    $Res Function(AdminUserSubscriptionDetail) then,
  ) =
      _$AdminUserSubscriptionDetailCopyWithImpl<
        $Res,
        AdminUserSubscriptionDetail
      >;
  @useResult
  $Res call({
    String tierId,
    String status,
    DateTime? expiresAt,
    String assignedBy,
    String? notes,
    AdminSubscriptionTier? tier,
  });

  $AdminSubscriptionTierCopyWith<$Res>? get tier;
}

/// @nodoc
class _$AdminUserSubscriptionDetailCopyWithImpl<
  $Res,
  $Val extends AdminUserSubscriptionDetail
>
    implements $AdminUserSubscriptionDetailCopyWith<$Res> {
  _$AdminUserSubscriptionDetailCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdminUserSubscriptionDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tierId = null,
    Object? status = null,
    Object? expiresAt = freezed,
    Object? assignedBy = null,
    Object? notes = freezed,
    Object? tier = freezed,
  }) {
    return _then(
      _value.copyWith(
            tierId: null == tierId
                ? _value.tierId
                : tierId // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            expiresAt: freezed == expiresAt
                ? _value.expiresAt
                : expiresAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            assignedBy: null == assignedBy
                ? _value.assignedBy
                : assignedBy // ignore: cast_nullable_to_non_nullable
                      as String,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            tier: freezed == tier
                ? _value.tier
                : tier // ignore: cast_nullable_to_non_nullable
                      as AdminSubscriptionTier?,
          )
          as $Val,
    );
  }

  /// Create a copy of AdminUserSubscriptionDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AdminSubscriptionTierCopyWith<$Res>? get tier {
    if (_value.tier == null) {
      return null;
    }

    return $AdminSubscriptionTierCopyWith<$Res>(_value.tier!, (value) {
      return _then(_value.copyWith(tier: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AdminUserSubscriptionDetailImplCopyWith<$Res>
    implements $AdminUserSubscriptionDetailCopyWith<$Res> {
  factory _$$AdminUserSubscriptionDetailImplCopyWith(
    _$AdminUserSubscriptionDetailImpl value,
    $Res Function(_$AdminUserSubscriptionDetailImpl) then,
  ) = __$$AdminUserSubscriptionDetailImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String tierId,
    String status,
    DateTime? expiresAt,
    String assignedBy,
    String? notes,
    AdminSubscriptionTier? tier,
  });

  @override
  $AdminSubscriptionTierCopyWith<$Res>? get tier;
}

/// @nodoc
class __$$AdminUserSubscriptionDetailImplCopyWithImpl<$Res>
    extends
        _$AdminUserSubscriptionDetailCopyWithImpl<
          $Res,
          _$AdminUserSubscriptionDetailImpl
        >
    implements _$$AdminUserSubscriptionDetailImplCopyWith<$Res> {
  __$$AdminUserSubscriptionDetailImplCopyWithImpl(
    _$AdminUserSubscriptionDetailImpl _value,
    $Res Function(_$AdminUserSubscriptionDetailImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdminUserSubscriptionDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tierId = null,
    Object? status = null,
    Object? expiresAt = freezed,
    Object? assignedBy = null,
    Object? notes = freezed,
    Object? tier = freezed,
  }) {
    return _then(
      _$AdminUserSubscriptionDetailImpl(
        tierId: null == tierId
            ? _value.tierId
            : tierId // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        expiresAt: freezed == expiresAt
            ? _value.expiresAt
            : expiresAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        assignedBy: null == assignedBy
            ? _value.assignedBy
            : assignedBy // ignore: cast_nullable_to_non_nullable
                  as String,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        tier: freezed == tier
            ? _value.tier
            : tier // ignore: cast_nullable_to_non_nullable
                  as AdminSubscriptionTier?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminUserSubscriptionDetailImpl
    implements _AdminUserSubscriptionDetail {
  const _$AdminUserSubscriptionDetailImpl({
    required this.tierId,
    this.status = '',
    this.expiresAt,
    this.assignedBy = '',
    this.notes,
    this.tier,
  });

  factory _$AdminUserSubscriptionDetailImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$AdminUserSubscriptionDetailImplFromJson(json);

  @override
  final String tierId;
  @override
  @JsonKey()
  final String status;
  @override
  final DateTime? expiresAt;
  @override
  @JsonKey()
  final String assignedBy;
  @override
  final String? notes;
  @override
  final AdminSubscriptionTier? tier;

  @override
  String toString() {
    return 'AdminUserSubscriptionDetail(tierId: $tierId, status: $status, expiresAt: $expiresAt, assignedBy: $assignedBy, notes: $notes, tier: $tier)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminUserSubscriptionDetailImpl &&
            (identical(other.tierId, tierId) || other.tierId == tierId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.assignedBy, assignedBy) ||
                other.assignedBy == assignedBy) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.tier, tier) || other.tier == tier));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    tierId,
    status,
    expiresAt,
    assignedBy,
    notes,
    tier,
  );

  /// Create a copy of AdminUserSubscriptionDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminUserSubscriptionDetailImplCopyWith<_$AdminUserSubscriptionDetailImpl>
  get copyWith =>
      __$$AdminUserSubscriptionDetailImplCopyWithImpl<
        _$AdminUserSubscriptionDetailImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminUserSubscriptionDetailImplToJson(this);
  }
}

abstract class _AdminUserSubscriptionDetail
    implements AdminUserSubscriptionDetail {
  const factory _AdminUserSubscriptionDetail({
    required final String tierId,
    final String status,
    final DateTime? expiresAt,
    final String assignedBy,
    final String? notes,
    final AdminSubscriptionTier? tier,
  }) = _$AdminUserSubscriptionDetailImpl;

  factory _AdminUserSubscriptionDetail.fromJson(Map<String, dynamic> json) =
      _$AdminUserSubscriptionDetailImpl.fromJson;

  @override
  String get tierId;
  @override
  String get status;
  @override
  DateTime? get expiresAt;
  @override
  String get assignedBy;
  @override
  String? get notes;
  @override
  AdminSubscriptionTier? get tier;

  /// Create a copy of AdminUserSubscriptionDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminUserSubscriptionDetailImplCopyWith<_$AdminUserSubscriptionDetailImpl>
  get copyWith => throw _privateConstructorUsedError;
}

AdminCollection _$AdminCollectionFromJson(Map<String, dynamic> json) {
  return _AdminCollection.fromJson(json);
}

/// @nodoc
mixin _$AdminCollection {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  List<String> get owners => throw _privateConstructorUsedError;
  int get memberCount => throw _privateConstructorUsedError;
  bool get require2fa => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;

  /// Serializes this AdminCollection to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdminCollection
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdminCollectionCopyWith<AdminCollection> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminCollectionCopyWith<$Res> {
  factory $AdminCollectionCopyWith(
    AdminCollection value,
    $Res Function(AdminCollection) then,
  ) = _$AdminCollectionCopyWithImpl<$Res, AdminCollection>;
  @useResult
  $Res call({
    String id,
    String name,
    List<String> owners,
    int memberCount,
    bool require2fa,
    DateTime createdAt,
  });
}

/// @nodoc
class _$AdminCollectionCopyWithImpl<$Res, $Val extends AdminCollection>
    implements $AdminCollectionCopyWith<$Res> {
  _$AdminCollectionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdminCollection
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? owners = null,
    Object? memberCount = null,
    Object? require2fa = null,
    Object? createdAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            owners: null == owners
                ? _value.owners
                : owners // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            memberCount: null == memberCount
                ? _value.memberCount
                : memberCount // ignore: cast_nullable_to_non_nullable
                      as int,
            require2fa: null == require2fa
                ? _value.require2fa
                : require2fa // ignore: cast_nullable_to_non_nullable
                      as bool,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AdminCollectionImplCopyWith<$Res>
    implements $AdminCollectionCopyWith<$Res> {
  factory _$$AdminCollectionImplCopyWith(
    _$AdminCollectionImpl value,
    $Res Function(_$AdminCollectionImpl) then,
  ) = __$$AdminCollectionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    List<String> owners,
    int memberCount,
    bool require2fa,
    DateTime createdAt,
  });
}

/// @nodoc
class __$$AdminCollectionImplCopyWithImpl<$Res>
    extends _$AdminCollectionCopyWithImpl<$Res, _$AdminCollectionImpl>
    implements _$$AdminCollectionImplCopyWith<$Res> {
  __$$AdminCollectionImplCopyWithImpl(
    _$AdminCollectionImpl _value,
    $Res Function(_$AdminCollectionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdminCollection
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? owners = null,
    Object? memberCount = null,
    Object? require2fa = null,
    Object? createdAt = null,
  }) {
    return _then(
      _$AdminCollectionImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        owners: null == owners
            ? _value._owners
            : owners // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        memberCount: null == memberCount
            ? _value.memberCount
            : memberCount // ignore: cast_nullable_to_non_nullable
                  as int,
        require2fa: null == require2fa
            ? _value.require2fa
            : require2fa // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminCollectionImpl implements _AdminCollection {
  const _$AdminCollectionImpl({
    required this.id,
    required this.name,
    final List<String> owners = const [],
    this.memberCount = 0,
    this.require2fa = false,
    required this.createdAt,
  }) : _owners = owners;

  factory _$AdminCollectionImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdminCollectionImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  final List<String> _owners;
  @override
  @JsonKey()
  List<String> get owners {
    if (_owners is EqualUnmodifiableListView) return _owners;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_owners);
  }

  @override
  @JsonKey()
  final int memberCount;
  @override
  @JsonKey()
  final bool require2fa;
  @override
  final DateTime createdAt;

  @override
  String toString() {
    return 'AdminCollection(id: $id, name: $name, owners: $owners, memberCount: $memberCount, require2fa: $require2fa, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminCollectionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality().equals(other._owners, _owners) &&
            (identical(other.memberCount, memberCount) ||
                other.memberCount == memberCount) &&
            (identical(other.require2fa, require2fa) ||
                other.require2fa == require2fa) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    const DeepCollectionEquality().hash(_owners),
    memberCount,
    require2fa,
    createdAt,
  );

  /// Create a copy of AdminCollection
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminCollectionImplCopyWith<_$AdminCollectionImpl> get copyWith =>
      __$$AdminCollectionImplCopyWithImpl<_$AdminCollectionImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminCollectionImplToJson(this);
  }
}

abstract class _AdminCollection implements AdminCollection {
  const factory _AdminCollection({
    required final String id,
    required final String name,
    final List<String> owners,
    final int memberCount,
    final bool require2fa,
    required final DateTime createdAt,
  }) = _$AdminCollectionImpl;

  factory _AdminCollection.fromJson(Map<String, dynamic> json) =
      _$AdminCollectionImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  List<String> get owners;
  @override
  int get memberCount;
  @override
  bool get require2fa;
  @override
  DateTime get createdAt;

  /// Create a copy of AdminCollection
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminCollectionImplCopyWith<_$AdminCollectionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BrandingSettings _$BrandingSettingsFromJson(Map<String, dynamic> json) {
  return _BrandingSettings.fromJson(json);
}

/// @nodoc
mixin _$BrandingSettings {
  String get appName => throw _privateConstructorUsedError;
  String? get logoUrl => throw _privateConstructorUsedError;
  bool get hasCustomLogo => throw _privateConstructorUsedError;
  List<SupportLink> get supportLinks => throw _privateConstructorUsedError;
  HelpLinks? get helpLinks => throw _privateConstructorUsedError;

  /// Serializes this BrandingSettings to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BrandingSettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BrandingSettingsCopyWith<BrandingSettings> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BrandingSettingsCopyWith<$Res> {
  factory $BrandingSettingsCopyWith(
    BrandingSettings value,
    $Res Function(BrandingSettings) then,
  ) = _$BrandingSettingsCopyWithImpl<$Res, BrandingSettings>;
  @useResult
  $Res call({
    String appName,
    String? logoUrl,
    bool hasCustomLogo,
    List<SupportLink> supportLinks,
    HelpLinks? helpLinks,
  });

  $HelpLinksCopyWith<$Res>? get helpLinks;
}

/// @nodoc
class _$BrandingSettingsCopyWithImpl<$Res, $Val extends BrandingSettings>
    implements $BrandingSettingsCopyWith<$Res> {
  _$BrandingSettingsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BrandingSettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? appName = null,
    Object? logoUrl = freezed,
    Object? hasCustomLogo = null,
    Object? supportLinks = null,
    Object? helpLinks = freezed,
  }) {
    return _then(
      _value.copyWith(
            appName: null == appName
                ? _value.appName
                : appName // ignore: cast_nullable_to_non_nullable
                      as String,
            logoUrl: freezed == logoUrl
                ? _value.logoUrl
                : logoUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            hasCustomLogo: null == hasCustomLogo
                ? _value.hasCustomLogo
                : hasCustomLogo // ignore: cast_nullable_to_non_nullable
                      as bool,
            supportLinks: null == supportLinks
                ? _value.supportLinks
                : supportLinks // ignore: cast_nullable_to_non_nullable
                      as List<SupportLink>,
            helpLinks: freezed == helpLinks
                ? _value.helpLinks
                : helpLinks // ignore: cast_nullable_to_non_nullable
                      as HelpLinks?,
          )
          as $Val,
    );
  }

  /// Create a copy of BrandingSettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $HelpLinksCopyWith<$Res>? get helpLinks {
    if (_value.helpLinks == null) {
      return null;
    }

    return $HelpLinksCopyWith<$Res>(_value.helpLinks!, (value) {
      return _then(_value.copyWith(helpLinks: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$BrandingSettingsImplCopyWith<$Res>
    implements $BrandingSettingsCopyWith<$Res> {
  factory _$$BrandingSettingsImplCopyWith(
    _$BrandingSettingsImpl value,
    $Res Function(_$BrandingSettingsImpl) then,
  ) = __$$BrandingSettingsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String appName,
    String? logoUrl,
    bool hasCustomLogo,
    List<SupportLink> supportLinks,
    HelpLinks? helpLinks,
  });

  @override
  $HelpLinksCopyWith<$Res>? get helpLinks;
}

/// @nodoc
class __$$BrandingSettingsImplCopyWithImpl<$Res>
    extends _$BrandingSettingsCopyWithImpl<$Res, _$BrandingSettingsImpl>
    implements _$$BrandingSettingsImplCopyWith<$Res> {
  __$$BrandingSettingsImplCopyWithImpl(
    _$BrandingSettingsImpl _value,
    $Res Function(_$BrandingSettingsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BrandingSettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? appName = null,
    Object? logoUrl = freezed,
    Object? hasCustomLogo = null,
    Object? supportLinks = null,
    Object? helpLinks = freezed,
  }) {
    return _then(
      _$BrandingSettingsImpl(
        appName: null == appName
            ? _value.appName
            : appName // ignore: cast_nullable_to_non_nullable
                  as String,
        logoUrl: freezed == logoUrl
            ? _value.logoUrl
            : logoUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        hasCustomLogo: null == hasCustomLogo
            ? _value.hasCustomLogo
            : hasCustomLogo // ignore: cast_nullable_to_non_nullable
                  as bool,
        supportLinks: null == supportLinks
            ? _value._supportLinks
            : supportLinks // ignore: cast_nullable_to_non_nullable
                  as List<SupportLink>,
        helpLinks: freezed == helpLinks
            ? _value.helpLinks
            : helpLinks // ignore: cast_nullable_to_non_nullable
                  as HelpLinks?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BrandingSettingsImpl implements _BrandingSettings {
  const _$BrandingSettingsImpl({
    this.appName = '',
    this.logoUrl,
    this.hasCustomLogo = false,
    final List<SupportLink> supportLinks = const [],
    this.helpLinks,
  }) : _supportLinks = supportLinks;

  factory _$BrandingSettingsImpl.fromJson(Map<String, dynamic> json) =>
      _$$BrandingSettingsImplFromJson(json);

  @override
  @JsonKey()
  final String appName;
  @override
  final String? logoUrl;
  @override
  @JsonKey()
  final bool hasCustomLogo;
  final List<SupportLink> _supportLinks;
  @override
  @JsonKey()
  List<SupportLink> get supportLinks {
    if (_supportLinks is EqualUnmodifiableListView) return _supportLinks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_supportLinks);
  }

  @override
  final HelpLinks? helpLinks;

  @override
  String toString() {
    return 'BrandingSettings(appName: $appName, logoUrl: $logoUrl, hasCustomLogo: $hasCustomLogo, supportLinks: $supportLinks, helpLinks: $helpLinks)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BrandingSettingsImpl &&
            (identical(other.appName, appName) || other.appName == appName) &&
            (identical(other.logoUrl, logoUrl) || other.logoUrl == logoUrl) &&
            (identical(other.hasCustomLogo, hasCustomLogo) ||
                other.hasCustomLogo == hasCustomLogo) &&
            const DeepCollectionEquality().equals(
              other._supportLinks,
              _supportLinks,
            ) &&
            (identical(other.helpLinks, helpLinks) ||
                other.helpLinks == helpLinks));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    appName,
    logoUrl,
    hasCustomLogo,
    const DeepCollectionEquality().hash(_supportLinks),
    helpLinks,
  );

  /// Create a copy of BrandingSettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BrandingSettingsImplCopyWith<_$BrandingSettingsImpl> get copyWith =>
      __$$BrandingSettingsImplCopyWithImpl<_$BrandingSettingsImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$BrandingSettingsImplToJson(this);
  }
}

abstract class _BrandingSettings implements BrandingSettings {
  const factory _BrandingSettings({
    final String appName,
    final String? logoUrl,
    final bool hasCustomLogo,
    final List<SupportLink> supportLinks,
    final HelpLinks? helpLinks,
  }) = _$BrandingSettingsImpl;

  factory _BrandingSettings.fromJson(Map<String, dynamic> json) =
      _$BrandingSettingsImpl.fromJson;

  @override
  String get appName;
  @override
  String? get logoUrl;
  @override
  bool get hasCustomLogo;
  @override
  List<SupportLink> get supportLinks;
  @override
  HelpLinks? get helpLinks;

  /// Create a copy of BrandingSettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BrandingSettingsImplCopyWith<_$BrandingSettingsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SupportLink _$SupportLinkFromJson(Map<String, dynamic> json) {
  return _SupportLink.fromJson(json);
}

/// @nodoc
mixin _$SupportLink {
  String get label => throw _privateConstructorUsedError;
  String get url => throw _privateConstructorUsedError;
  String get icon => throw _privateConstructorUsedError;

  /// Serializes this SupportLink to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SupportLink
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SupportLinkCopyWith<SupportLink> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SupportLinkCopyWith<$Res> {
  factory $SupportLinkCopyWith(
    SupportLink value,
    $Res Function(SupportLink) then,
  ) = _$SupportLinkCopyWithImpl<$Res, SupportLink>;
  @useResult
  $Res call({String label, String url, String icon});
}

/// @nodoc
class _$SupportLinkCopyWithImpl<$Res, $Val extends SupportLink>
    implements $SupportLinkCopyWith<$Res> {
  _$SupportLinkCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SupportLink
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? label = null, Object? url = null, Object? icon = null}) {
    return _then(
      _value.copyWith(
            label: null == label
                ? _value.label
                : label // ignore: cast_nullable_to_non_nullable
                      as String,
            url: null == url
                ? _value.url
                : url // ignore: cast_nullable_to_non_nullable
                      as String,
            icon: null == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SupportLinkImplCopyWith<$Res>
    implements $SupportLinkCopyWith<$Res> {
  factory _$$SupportLinkImplCopyWith(
    _$SupportLinkImpl value,
    $Res Function(_$SupportLinkImpl) then,
  ) = __$$SupportLinkImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String label, String url, String icon});
}

/// @nodoc
class __$$SupportLinkImplCopyWithImpl<$Res>
    extends _$SupportLinkCopyWithImpl<$Res, _$SupportLinkImpl>
    implements _$$SupportLinkImplCopyWith<$Res> {
  __$$SupportLinkImplCopyWithImpl(
    _$SupportLinkImpl _value,
    $Res Function(_$SupportLinkImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SupportLink
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? label = null, Object? url = null, Object? icon = null}) {
    return _then(
      _$SupportLinkImpl(
        label: null == label
            ? _value.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String,
        url: null == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String,
        icon: null == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SupportLinkImpl implements _SupportLink {
  const _$SupportLinkImpl({
    required this.label,
    required this.url,
    this.icon = 'link',
  });

  factory _$SupportLinkImpl.fromJson(Map<String, dynamic> json) =>
      _$$SupportLinkImplFromJson(json);

  @override
  final String label;
  @override
  final String url;
  @override
  @JsonKey()
  final String icon;

  @override
  String toString() {
    return 'SupportLink(label: $label, url: $url, icon: $icon)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SupportLinkImpl &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.icon, icon) || other.icon == icon));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, label, url, icon);

  /// Create a copy of SupportLink
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SupportLinkImplCopyWith<_$SupportLinkImpl> get copyWith =>
      __$$SupportLinkImplCopyWithImpl<_$SupportLinkImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SupportLinkImplToJson(this);
  }
}

abstract class _SupportLink implements SupportLink {
  const factory _SupportLink({
    required final String label,
    required final String url,
    final String icon,
  }) = _$SupportLinkImpl;

  factory _SupportLink.fromJson(Map<String, dynamic> json) =
      _$SupportLinkImpl.fromJson;

  @override
  String get label;
  @override
  String get url;
  @override
  String get icon;

  /// Create a copy of SupportLink
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SupportLinkImplCopyWith<_$SupportLinkImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

HelpLinks _$HelpLinksFromJson(Map<String, dynamic> json) {
  return _HelpLinks.fromJson(json);
}

/// @nodoc
mixin _$HelpLinks {
  String get documentation => throw _privateConstructorUsedError;
  String get reportBug => throw _privateConstructorUsedError;
  String get requestFeature => throw _privateConstructorUsedError;

  /// Serializes this HelpLinks to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HelpLinks
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HelpLinksCopyWith<HelpLinks> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HelpLinksCopyWith<$Res> {
  factory $HelpLinksCopyWith(HelpLinks value, $Res Function(HelpLinks) then) =
      _$HelpLinksCopyWithImpl<$Res, HelpLinks>;
  @useResult
  $Res call({String documentation, String reportBug, String requestFeature});
}

/// @nodoc
class _$HelpLinksCopyWithImpl<$Res, $Val extends HelpLinks>
    implements $HelpLinksCopyWith<$Res> {
  _$HelpLinksCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HelpLinks
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? documentation = null,
    Object? reportBug = null,
    Object? requestFeature = null,
  }) {
    return _then(
      _value.copyWith(
            documentation: null == documentation
                ? _value.documentation
                : documentation // ignore: cast_nullable_to_non_nullable
                      as String,
            reportBug: null == reportBug
                ? _value.reportBug
                : reportBug // ignore: cast_nullable_to_non_nullable
                      as String,
            requestFeature: null == requestFeature
                ? _value.requestFeature
                : requestFeature // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$HelpLinksImplCopyWith<$Res>
    implements $HelpLinksCopyWith<$Res> {
  factory _$$HelpLinksImplCopyWith(
    _$HelpLinksImpl value,
    $Res Function(_$HelpLinksImpl) then,
  ) = __$$HelpLinksImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String documentation, String reportBug, String requestFeature});
}

/// @nodoc
class __$$HelpLinksImplCopyWithImpl<$Res>
    extends _$HelpLinksCopyWithImpl<$Res, _$HelpLinksImpl>
    implements _$$HelpLinksImplCopyWith<$Res> {
  __$$HelpLinksImplCopyWithImpl(
    _$HelpLinksImpl _value,
    $Res Function(_$HelpLinksImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HelpLinks
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? documentation = null,
    Object? reportBug = null,
    Object? requestFeature = null,
  }) {
    return _then(
      _$HelpLinksImpl(
        documentation: null == documentation
            ? _value.documentation
            : documentation // ignore: cast_nullable_to_non_nullable
                  as String,
        reportBug: null == reportBug
            ? _value.reportBug
            : reportBug // ignore: cast_nullable_to_non_nullable
                  as String,
        requestFeature: null == requestFeature
            ? _value.requestFeature
            : requestFeature // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$HelpLinksImpl implements _HelpLinks {
  const _$HelpLinksImpl({
    this.documentation = '',
    this.reportBug = '',
    this.requestFeature = '',
  });

  factory _$HelpLinksImpl.fromJson(Map<String, dynamic> json) =>
      _$$HelpLinksImplFromJson(json);

  @override
  @JsonKey()
  final String documentation;
  @override
  @JsonKey()
  final String reportBug;
  @override
  @JsonKey()
  final String requestFeature;

  @override
  String toString() {
    return 'HelpLinks(documentation: $documentation, reportBug: $reportBug, requestFeature: $requestFeature)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HelpLinksImpl &&
            (identical(other.documentation, documentation) ||
                other.documentation == documentation) &&
            (identical(other.reportBug, reportBug) ||
                other.reportBug == reportBug) &&
            (identical(other.requestFeature, requestFeature) ||
                other.requestFeature == requestFeature));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, documentation, reportBug, requestFeature);

  /// Create a copy of HelpLinks
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HelpLinksImplCopyWith<_$HelpLinksImpl> get copyWith =>
      __$$HelpLinksImplCopyWithImpl<_$HelpLinksImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HelpLinksImplToJson(this);
  }
}

abstract class _HelpLinks implements HelpLinks {
  const factory _HelpLinks({
    final String documentation,
    final String reportBug,
    final String requestFeature,
  }) = _$HelpLinksImpl;

  factory _HelpLinks.fromJson(Map<String, dynamic> json) =
      _$HelpLinksImpl.fromJson;

  @override
  String get documentation;
  @override
  String get reportBug;
  @override
  String get requestFeature;

  /// Create a copy of HelpLinks
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HelpLinksImplCopyWith<_$HelpLinksImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BrandingInput _$BrandingInputFromJson(Map<String, dynamic> json) {
  return _BrandingInput.fromJson(json);
}

/// @nodoc
mixin _$BrandingInput {
  String get appName => throw _privateConstructorUsedError;

  /// Serializes this BrandingInput to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BrandingInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BrandingInputCopyWith<BrandingInput> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BrandingInputCopyWith<$Res> {
  factory $BrandingInputCopyWith(
    BrandingInput value,
    $Res Function(BrandingInput) then,
  ) = _$BrandingInputCopyWithImpl<$Res, BrandingInput>;
  @useResult
  $Res call({String appName});
}

/// @nodoc
class _$BrandingInputCopyWithImpl<$Res, $Val extends BrandingInput>
    implements $BrandingInputCopyWith<$Res> {
  _$BrandingInputCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BrandingInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? appName = null}) {
    return _then(
      _value.copyWith(
            appName: null == appName
                ? _value.appName
                : appName // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BrandingInputImplCopyWith<$Res>
    implements $BrandingInputCopyWith<$Res> {
  factory _$$BrandingInputImplCopyWith(
    _$BrandingInputImpl value,
    $Res Function(_$BrandingInputImpl) then,
  ) = __$$BrandingInputImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String appName});
}

/// @nodoc
class __$$BrandingInputImplCopyWithImpl<$Res>
    extends _$BrandingInputCopyWithImpl<$Res, _$BrandingInputImpl>
    implements _$$BrandingInputImplCopyWith<$Res> {
  __$$BrandingInputImplCopyWithImpl(
    _$BrandingInputImpl _value,
    $Res Function(_$BrandingInputImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BrandingInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? appName = null}) {
    return _then(
      _$BrandingInputImpl(
        appName: null == appName
            ? _value.appName
            : appName // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BrandingInputImpl implements _BrandingInput {
  const _$BrandingInputImpl({required this.appName});

  factory _$BrandingInputImpl.fromJson(Map<String, dynamic> json) =>
      _$$BrandingInputImplFromJson(json);

  @override
  final String appName;

  @override
  String toString() {
    return 'BrandingInput(appName: $appName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BrandingInputImpl &&
            (identical(other.appName, appName) || other.appName == appName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, appName);

  /// Create a copy of BrandingInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BrandingInputImplCopyWith<_$BrandingInputImpl> get copyWith =>
      __$$BrandingInputImplCopyWithImpl<_$BrandingInputImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BrandingInputImplToJson(this);
  }
}

abstract class _BrandingInput implements BrandingInput {
  const factory _BrandingInput({required final String appName}) =
      _$BrandingInputImpl;

  factory _BrandingInput.fromJson(Map<String, dynamic> json) =
      _$BrandingInputImpl.fromJson;

  @override
  String get appName;

  /// Create a copy of BrandingInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BrandingInputImplCopyWith<_$BrandingInputImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LandingPageContent _$LandingPageContentFromJson(Map<String, dynamic> json) {
  return _LandingPageContent.fromJson(json);
}

/// @nodoc
mixin _$LandingPageContent {
  String get mode => throw _privateConstructorUsedError;
  String get customHtml => throw _privateConstructorUsedError;
  @JsonKey(includeFromJson: false, includeToJson: false)
  Map<String, dynamic> get source => throw _privateConstructorUsedError;

  /// Serializes this LandingPageContent to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LandingPageContent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LandingPageContentCopyWith<LandingPageContent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LandingPageContentCopyWith<$Res> {
  factory $LandingPageContentCopyWith(
    LandingPageContent value,
    $Res Function(LandingPageContent) then,
  ) = _$LandingPageContentCopyWithImpl<$Res, LandingPageContent>;
  @useResult
  $Res call({
    String mode,
    String customHtml,
    @JsonKey(includeFromJson: false, includeToJson: false)
    Map<String, dynamic> source,
  });
}

/// @nodoc
class _$LandingPageContentCopyWithImpl<$Res, $Val extends LandingPageContent>
    implements $LandingPageContentCopyWith<$Res> {
  _$LandingPageContentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LandingPageContent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mode = null,
    Object? customHtml = null,
    Object? source = null,
  }) {
    return _then(
      _value.copyWith(
            mode: null == mode
                ? _value.mode
                : mode // ignore: cast_nullable_to_non_nullable
                      as String,
            customHtml: null == customHtml
                ? _value.customHtml
                : customHtml // ignore: cast_nullable_to_non_nullable
                      as String,
            source: null == source
                ? _value.source
                : source // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LandingPageContentImplCopyWith<$Res>
    implements $LandingPageContentCopyWith<$Res> {
  factory _$$LandingPageContentImplCopyWith(
    _$LandingPageContentImpl value,
    $Res Function(_$LandingPageContentImpl) then,
  ) = __$$LandingPageContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String mode,
    String customHtml,
    @JsonKey(includeFromJson: false, includeToJson: false)
    Map<String, dynamic> source,
  });
}

/// @nodoc
class __$$LandingPageContentImplCopyWithImpl<$Res>
    extends _$LandingPageContentCopyWithImpl<$Res, _$LandingPageContentImpl>
    implements _$$LandingPageContentImplCopyWith<$Res> {
  __$$LandingPageContentImplCopyWithImpl(
    _$LandingPageContentImpl _value,
    $Res Function(_$LandingPageContentImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LandingPageContent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mode = null,
    Object? customHtml = null,
    Object? source = null,
  }) {
    return _then(
      _$LandingPageContentImpl(
        mode: null == mode
            ? _value.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as String,
        customHtml: null == customHtml
            ? _value.customHtml
            : customHtml // ignore: cast_nullable_to_non_nullable
                  as String,
        source: null == source
            ? _value._source
            : source // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LandingPageContentImpl implements _LandingPageContent {
  const _$LandingPageContentImpl({
    this.mode = 'visual',
    this.customHtml = '',
    @JsonKey(includeFromJson: false, includeToJson: false)
    final Map<String, dynamic> source = const {},
  }) : _source = source;

  factory _$LandingPageContentImpl.fromJson(Map<String, dynamic> json) =>
      _$$LandingPageContentImplFromJson(json);

  @override
  @JsonKey()
  final String mode;
  @override
  @JsonKey()
  final String customHtml;
  final Map<String, dynamic> _source;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  Map<String, dynamic> get source {
    if (_source is EqualUnmodifiableMapView) return _source;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_source);
  }

  @override
  String toString() {
    return 'LandingPageContent(mode: $mode, customHtml: $customHtml, source: $source)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LandingPageContentImpl &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.customHtml, customHtml) ||
                other.customHtml == customHtml) &&
            const DeepCollectionEquality().equals(other._source, _source));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    mode,
    customHtml,
    const DeepCollectionEquality().hash(_source),
  );

  /// Create a copy of LandingPageContent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LandingPageContentImplCopyWith<_$LandingPageContentImpl> get copyWith =>
      __$$LandingPageContentImplCopyWithImpl<_$LandingPageContentImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$LandingPageContentImplToJson(this);
  }
}

abstract class _LandingPageContent implements LandingPageContent {
  const factory _LandingPageContent({
    final String mode,
    final String customHtml,
    @JsonKey(includeFromJson: false, includeToJson: false)
    final Map<String, dynamic> source,
  }) = _$LandingPageContentImpl;

  factory _LandingPageContent.fromJson(Map<String, dynamic> json) =
      _$LandingPageContentImpl.fromJson;

  @override
  String get mode;
  @override
  String get customHtml;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  Map<String, dynamic> get source;

  /// Create a copy of LandingPageContent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LandingPageContentImplCopyWith<_$LandingPageContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AuthProvider _$AuthProviderFromJson(Map<String, dynamic> json) {
  return _AuthProvider.fromJson(json);
}

/// @nodoc
mixin _$AuthProvider {
  String get id => throw _privateConstructorUsedError;
  String get slug => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  String? get preset => throw _privateConstructorUsedError;
  bool get enabled => throw _privateConstructorUsedError;
  String get displayName => throw _privateConstructorUsedError;
  String get clientId => throw _privateConstructorUsedError;
  String? get issuerUrl => throw _privateConstructorUsedError;
  String? get authUrl => throw _privateConstructorUsedError;
  String? get tokenUrl => throw _privateConstructorUsedError;
  String? get userinfoUrl => throw _privateConstructorUsedError;
  List<String> get scopes => throw _privateConstructorUsedError;
  bool get autoRegister => throw _privateConstructorUsedError;
  bool get autoRedirect => throw _privateConstructorUsedError;
  List<String> get allowedDomains => throw _privateConstructorUsedError;
  List<String> get allowedGroups => throw _privateConstructorUsedError;
  String? get groupClaim => throw _privateConstructorUsedError;
  String get emailClaim => throw _privateConstructorUsedError;
  String get nameClaim => throw _privateConstructorUsedError;
  String? get buttonText => throw _privateConstructorUsedError;

  /// Serializes this AuthProvider to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AuthProvider
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AuthProviderCopyWith<AuthProvider> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthProviderCopyWith<$Res> {
  factory $AuthProviderCopyWith(
    AuthProvider value,
    $Res Function(AuthProvider) then,
  ) = _$AuthProviderCopyWithImpl<$Res, AuthProvider>;
  @useResult
  $Res call({
    String id,
    String slug,
    String type,
    String? preset,
    bool enabled,
    String displayName,
    String clientId,
    String? issuerUrl,
    String? authUrl,
    String? tokenUrl,
    String? userinfoUrl,
    List<String> scopes,
    bool autoRegister,
    bool autoRedirect,
    List<String> allowedDomains,
    List<String> allowedGroups,
    String? groupClaim,
    String emailClaim,
    String nameClaim,
    String? buttonText,
  });
}

/// @nodoc
class _$AuthProviderCopyWithImpl<$Res, $Val extends AuthProvider>
    implements $AuthProviderCopyWith<$Res> {
  _$AuthProviderCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthProvider
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? slug = null,
    Object? type = null,
    Object? preset = freezed,
    Object? enabled = null,
    Object? displayName = null,
    Object? clientId = null,
    Object? issuerUrl = freezed,
    Object? authUrl = freezed,
    Object? tokenUrl = freezed,
    Object? userinfoUrl = freezed,
    Object? scopes = null,
    Object? autoRegister = null,
    Object? autoRedirect = null,
    Object? allowedDomains = null,
    Object? allowedGroups = null,
    Object? groupClaim = freezed,
    Object? emailClaim = null,
    Object? nameClaim = null,
    Object? buttonText = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            slug: null == slug
                ? _value.slug
                : slug // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            preset: freezed == preset
                ? _value.preset
                : preset // ignore: cast_nullable_to_non_nullable
                      as String?,
            enabled: null == enabled
                ? _value.enabled
                : enabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            displayName: null == displayName
                ? _value.displayName
                : displayName // ignore: cast_nullable_to_non_nullable
                      as String,
            clientId: null == clientId
                ? _value.clientId
                : clientId // ignore: cast_nullable_to_non_nullable
                      as String,
            issuerUrl: freezed == issuerUrl
                ? _value.issuerUrl
                : issuerUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            authUrl: freezed == authUrl
                ? _value.authUrl
                : authUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            tokenUrl: freezed == tokenUrl
                ? _value.tokenUrl
                : tokenUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            userinfoUrl: freezed == userinfoUrl
                ? _value.userinfoUrl
                : userinfoUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            scopes: null == scopes
                ? _value.scopes
                : scopes // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            autoRegister: null == autoRegister
                ? _value.autoRegister
                : autoRegister // ignore: cast_nullable_to_non_nullable
                      as bool,
            autoRedirect: null == autoRedirect
                ? _value.autoRedirect
                : autoRedirect // ignore: cast_nullable_to_non_nullable
                      as bool,
            allowedDomains: null == allowedDomains
                ? _value.allowedDomains
                : allowedDomains // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            allowedGroups: null == allowedGroups
                ? _value.allowedGroups
                : allowedGroups // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            groupClaim: freezed == groupClaim
                ? _value.groupClaim
                : groupClaim // ignore: cast_nullable_to_non_nullable
                      as String?,
            emailClaim: null == emailClaim
                ? _value.emailClaim
                : emailClaim // ignore: cast_nullable_to_non_nullable
                      as String,
            nameClaim: null == nameClaim
                ? _value.nameClaim
                : nameClaim // ignore: cast_nullable_to_non_nullable
                      as String,
            buttonText: freezed == buttonText
                ? _value.buttonText
                : buttonText // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AuthProviderImplCopyWith<$Res>
    implements $AuthProviderCopyWith<$Res> {
  factory _$$AuthProviderImplCopyWith(
    _$AuthProviderImpl value,
    $Res Function(_$AuthProviderImpl) then,
  ) = __$$AuthProviderImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String slug,
    String type,
    String? preset,
    bool enabled,
    String displayName,
    String clientId,
    String? issuerUrl,
    String? authUrl,
    String? tokenUrl,
    String? userinfoUrl,
    List<String> scopes,
    bool autoRegister,
    bool autoRedirect,
    List<String> allowedDomains,
    List<String> allowedGroups,
    String? groupClaim,
    String emailClaim,
    String nameClaim,
    String? buttonText,
  });
}

/// @nodoc
class __$$AuthProviderImplCopyWithImpl<$Res>
    extends _$AuthProviderCopyWithImpl<$Res, _$AuthProviderImpl>
    implements _$$AuthProviderImplCopyWith<$Res> {
  __$$AuthProviderImplCopyWithImpl(
    _$AuthProviderImpl _value,
    $Res Function(_$AuthProviderImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthProvider
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? slug = null,
    Object? type = null,
    Object? preset = freezed,
    Object? enabled = null,
    Object? displayName = null,
    Object? clientId = null,
    Object? issuerUrl = freezed,
    Object? authUrl = freezed,
    Object? tokenUrl = freezed,
    Object? userinfoUrl = freezed,
    Object? scopes = null,
    Object? autoRegister = null,
    Object? autoRedirect = null,
    Object? allowedDomains = null,
    Object? allowedGroups = null,
    Object? groupClaim = freezed,
    Object? emailClaim = null,
    Object? nameClaim = null,
    Object? buttonText = freezed,
  }) {
    return _then(
      _$AuthProviderImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        slug: null == slug
            ? _value.slug
            : slug // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        preset: freezed == preset
            ? _value.preset
            : preset // ignore: cast_nullable_to_non_nullable
                  as String?,
        enabled: null == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        displayName: null == displayName
            ? _value.displayName
            : displayName // ignore: cast_nullable_to_non_nullable
                  as String,
        clientId: null == clientId
            ? _value.clientId
            : clientId // ignore: cast_nullable_to_non_nullable
                  as String,
        issuerUrl: freezed == issuerUrl
            ? _value.issuerUrl
            : issuerUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        authUrl: freezed == authUrl
            ? _value.authUrl
            : authUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        tokenUrl: freezed == tokenUrl
            ? _value.tokenUrl
            : tokenUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        userinfoUrl: freezed == userinfoUrl
            ? _value.userinfoUrl
            : userinfoUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        scopes: null == scopes
            ? _value._scopes
            : scopes // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        autoRegister: null == autoRegister
            ? _value.autoRegister
            : autoRegister // ignore: cast_nullable_to_non_nullable
                  as bool,
        autoRedirect: null == autoRedirect
            ? _value.autoRedirect
            : autoRedirect // ignore: cast_nullable_to_non_nullable
                  as bool,
        allowedDomains: null == allowedDomains
            ? _value._allowedDomains
            : allowedDomains // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        allowedGroups: null == allowedGroups
            ? _value._allowedGroups
            : allowedGroups // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        groupClaim: freezed == groupClaim
            ? _value.groupClaim
            : groupClaim // ignore: cast_nullable_to_non_nullable
                  as String?,
        emailClaim: null == emailClaim
            ? _value.emailClaim
            : emailClaim // ignore: cast_nullable_to_non_nullable
                  as String,
        nameClaim: null == nameClaim
            ? _value.nameClaim
            : nameClaim // ignore: cast_nullable_to_non_nullable
                  as String,
        buttonText: freezed == buttonText
            ? _value.buttonText
            : buttonText // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AuthProviderImpl implements _AuthProvider {
  const _$AuthProviderImpl({
    this.id = '',
    required this.slug,
    this.type = 'oidc',
    this.preset,
    this.enabled = false,
    this.displayName = '',
    this.clientId = '',
    this.issuerUrl,
    this.authUrl,
    this.tokenUrl,
    this.userinfoUrl,
    final List<String> scopes = const [],
    this.autoRegister = false,
    this.autoRedirect = false,
    final List<String> allowedDomains = const [],
    final List<String> allowedGroups = const [],
    this.groupClaim,
    this.emailClaim = 'email',
    this.nameClaim = 'name',
    this.buttonText,
  }) : _scopes = scopes,
       _allowedDomains = allowedDomains,
       _allowedGroups = allowedGroups;

  factory _$AuthProviderImpl.fromJson(Map<String, dynamic> json) =>
      _$$AuthProviderImplFromJson(json);

  @override
  @JsonKey()
  final String id;
  @override
  final String slug;
  @override
  @JsonKey()
  final String type;
  @override
  final String? preset;
  @override
  @JsonKey()
  final bool enabled;
  @override
  @JsonKey()
  final String displayName;
  @override
  @JsonKey()
  final String clientId;
  @override
  final String? issuerUrl;
  @override
  final String? authUrl;
  @override
  final String? tokenUrl;
  @override
  final String? userinfoUrl;
  final List<String> _scopes;
  @override
  @JsonKey()
  List<String> get scopes {
    if (_scopes is EqualUnmodifiableListView) return _scopes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_scopes);
  }

  @override
  @JsonKey()
  final bool autoRegister;
  @override
  @JsonKey()
  final bool autoRedirect;
  final List<String> _allowedDomains;
  @override
  @JsonKey()
  List<String> get allowedDomains {
    if (_allowedDomains is EqualUnmodifiableListView) return _allowedDomains;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_allowedDomains);
  }

  final List<String> _allowedGroups;
  @override
  @JsonKey()
  List<String> get allowedGroups {
    if (_allowedGroups is EqualUnmodifiableListView) return _allowedGroups;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_allowedGroups);
  }

  @override
  final String? groupClaim;
  @override
  @JsonKey()
  final String emailClaim;
  @override
  @JsonKey()
  final String nameClaim;
  @override
  final String? buttonText;

  @override
  String toString() {
    return 'AuthProvider(id: $id, slug: $slug, type: $type, preset: $preset, enabled: $enabled, displayName: $displayName, clientId: $clientId, issuerUrl: $issuerUrl, authUrl: $authUrl, tokenUrl: $tokenUrl, userinfoUrl: $userinfoUrl, scopes: $scopes, autoRegister: $autoRegister, autoRedirect: $autoRedirect, allowedDomains: $allowedDomains, allowedGroups: $allowedGroups, groupClaim: $groupClaim, emailClaim: $emailClaim, nameClaim: $nameClaim, buttonText: $buttonText)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthProviderImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.slug, slug) || other.slug == slug) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.preset, preset) || other.preset == preset) &&
            (identical(other.enabled, enabled) || other.enabled == enabled) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.clientId, clientId) ||
                other.clientId == clientId) &&
            (identical(other.issuerUrl, issuerUrl) ||
                other.issuerUrl == issuerUrl) &&
            (identical(other.authUrl, authUrl) || other.authUrl == authUrl) &&
            (identical(other.tokenUrl, tokenUrl) ||
                other.tokenUrl == tokenUrl) &&
            (identical(other.userinfoUrl, userinfoUrl) ||
                other.userinfoUrl == userinfoUrl) &&
            const DeepCollectionEquality().equals(other._scopes, _scopes) &&
            (identical(other.autoRegister, autoRegister) ||
                other.autoRegister == autoRegister) &&
            (identical(other.autoRedirect, autoRedirect) ||
                other.autoRedirect == autoRedirect) &&
            const DeepCollectionEquality().equals(
              other._allowedDomains,
              _allowedDomains,
            ) &&
            const DeepCollectionEquality().equals(
              other._allowedGroups,
              _allowedGroups,
            ) &&
            (identical(other.groupClaim, groupClaim) ||
                other.groupClaim == groupClaim) &&
            (identical(other.emailClaim, emailClaim) ||
                other.emailClaim == emailClaim) &&
            (identical(other.nameClaim, nameClaim) ||
                other.nameClaim == nameClaim) &&
            (identical(other.buttonText, buttonText) ||
                other.buttonText == buttonText));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    slug,
    type,
    preset,
    enabled,
    displayName,
    clientId,
    issuerUrl,
    authUrl,
    tokenUrl,
    userinfoUrl,
    const DeepCollectionEquality().hash(_scopes),
    autoRegister,
    autoRedirect,
    const DeepCollectionEquality().hash(_allowedDomains),
    const DeepCollectionEquality().hash(_allowedGroups),
    groupClaim,
    emailClaim,
    nameClaim,
    buttonText,
  ]);

  /// Create a copy of AuthProvider
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthProviderImplCopyWith<_$AuthProviderImpl> get copyWith =>
      __$$AuthProviderImplCopyWithImpl<_$AuthProviderImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AuthProviderImplToJson(this);
  }
}

abstract class _AuthProvider implements AuthProvider {
  const factory _AuthProvider({
    final String id,
    required final String slug,
    final String type,
    final String? preset,
    final bool enabled,
    final String displayName,
    final String clientId,
    final String? issuerUrl,
    final String? authUrl,
    final String? tokenUrl,
    final String? userinfoUrl,
    final List<String> scopes,
    final bool autoRegister,
    final bool autoRedirect,
    final List<String> allowedDomains,
    final List<String> allowedGroups,
    final String? groupClaim,
    final String emailClaim,
    final String nameClaim,
    final String? buttonText,
  }) = _$AuthProviderImpl;

  factory _AuthProvider.fromJson(Map<String, dynamic> json) =
      _$AuthProviderImpl.fromJson;

  @override
  String get id;
  @override
  String get slug;
  @override
  String get type;
  @override
  String? get preset;
  @override
  bool get enabled;
  @override
  String get displayName;
  @override
  String get clientId;
  @override
  String? get issuerUrl;
  @override
  String? get authUrl;
  @override
  String? get tokenUrl;
  @override
  String? get userinfoUrl;
  @override
  List<String> get scopes;
  @override
  bool get autoRegister;
  @override
  bool get autoRedirect;
  @override
  List<String> get allowedDomains;
  @override
  List<String> get allowedGroups;
  @override
  String? get groupClaim;
  @override
  String get emailClaim;
  @override
  String get nameClaim;
  @override
  String? get buttonText;

  /// Create a copy of AuthProvider
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthProviderImplCopyWith<_$AuthProviderImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AuthProviderInput _$AuthProviderInputFromJson(Map<String, dynamic> json) {
  return _AuthProviderInput.fromJson(json);
}

/// @nodoc
mixin _$AuthProviderInput {
  String get slug => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  String? get preset => throw _privateConstructorUsedError;
  bool get enabled => throw _privateConstructorUsedError;
  String get displayName => throw _privateConstructorUsedError;
  String get clientId => throw _privateConstructorUsedError;
  String get clientSecret => throw _privateConstructorUsedError;
  String? get issuerUrl => throw _privateConstructorUsedError;
  String? get authUrl => throw _privateConstructorUsedError;
  String? get tokenUrl => throw _privateConstructorUsedError;
  String? get userinfoUrl => throw _privateConstructorUsedError;
  List<String> get scopes => throw _privateConstructorUsedError;
  bool get autoRegister => throw _privateConstructorUsedError;
  bool get autoRedirect => throw _privateConstructorUsedError;
  List<String> get allowedDomains => throw _privateConstructorUsedError;
  List<String> get allowedGroups => throw _privateConstructorUsedError;
  String? get groupClaim => throw _privateConstructorUsedError;
  String get emailClaim => throw _privateConstructorUsedError;
  String get nameClaim => throw _privateConstructorUsedError;
  String? get buttonText => throw _privateConstructorUsedError;

  /// Serializes this AuthProviderInput to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AuthProviderInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AuthProviderInputCopyWith<AuthProviderInput> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthProviderInputCopyWith<$Res> {
  factory $AuthProviderInputCopyWith(
    AuthProviderInput value,
    $Res Function(AuthProviderInput) then,
  ) = _$AuthProviderInputCopyWithImpl<$Res, AuthProviderInput>;
  @useResult
  $Res call({
    String slug,
    String type,
    String? preset,
    bool enabled,
    String displayName,
    String clientId,
    String clientSecret,
    String? issuerUrl,
    String? authUrl,
    String? tokenUrl,
    String? userinfoUrl,
    List<String> scopes,
    bool autoRegister,
    bool autoRedirect,
    List<String> allowedDomains,
    List<String> allowedGroups,
    String? groupClaim,
    String emailClaim,
    String nameClaim,
    String? buttonText,
  });
}

/// @nodoc
class _$AuthProviderInputCopyWithImpl<$Res, $Val extends AuthProviderInput>
    implements $AuthProviderInputCopyWith<$Res> {
  _$AuthProviderInputCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthProviderInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? slug = null,
    Object? type = null,
    Object? preset = freezed,
    Object? enabled = null,
    Object? displayName = null,
    Object? clientId = null,
    Object? clientSecret = null,
    Object? issuerUrl = freezed,
    Object? authUrl = freezed,
    Object? tokenUrl = freezed,
    Object? userinfoUrl = freezed,
    Object? scopes = null,
    Object? autoRegister = null,
    Object? autoRedirect = null,
    Object? allowedDomains = null,
    Object? allowedGroups = null,
    Object? groupClaim = freezed,
    Object? emailClaim = null,
    Object? nameClaim = null,
    Object? buttonText = freezed,
  }) {
    return _then(
      _value.copyWith(
            slug: null == slug
                ? _value.slug
                : slug // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            preset: freezed == preset
                ? _value.preset
                : preset // ignore: cast_nullable_to_non_nullable
                      as String?,
            enabled: null == enabled
                ? _value.enabled
                : enabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            displayName: null == displayName
                ? _value.displayName
                : displayName // ignore: cast_nullable_to_non_nullable
                      as String,
            clientId: null == clientId
                ? _value.clientId
                : clientId // ignore: cast_nullable_to_non_nullable
                      as String,
            clientSecret: null == clientSecret
                ? _value.clientSecret
                : clientSecret // ignore: cast_nullable_to_non_nullable
                      as String,
            issuerUrl: freezed == issuerUrl
                ? _value.issuerUrl
                : issuerUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            authUrl: freezed == authUrl
                ? _value.authUrl
                : authUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            tokenUrl: freezed == tokenUrl
                ? _value.tokenUrl
                : tokenUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            userinfoUrl: freezed == userinfoUrl
                ? _value.userinfoUrl
                : userinfoUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            scopes: null == scopes
                ? _value.scopes
                : scopes // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            autoRegister: null == autoRegister
                ? _value.autoRegister
                : autoRegister // ignore: cast_nullable_to_non_nullable
                      as bool,
            autoRedirect: null == autoRedirect
                ? _value.autoRedirect
                : autoRedirect // ignore: cast_nullable_to_non_nullable
                      as bool,
            allowedDomains: null == allowedDomains
                ? _value.allowedDomains
                : allowedDomains // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            allowedGroups: null == allowedGroups
                ? _value.allowedGroups
                : allowedGroups // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            groupClaim: freezed == groupClaim
                ? _value.groupClaim
                : groupClaim // ignore: cast_nullable_to_non_nullable
                      as String?,
            emailClaim: null == emailClaim
                ? _value.emailClaim
                : emailClaim // ignore: cast_nullable_to_non_nullable
                      as String,
            nameClaim: null == nameClaim
                ? _value.nameClaim
                : nameClaim // ignore: cast_nullable_to_non_nullable
                      as String,
            buttonText: freezed == buttonText
                ? _value.buttonText
                : buttonText // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AuthProviderInputImplCopyWith<$Res>
    implements $AuthProviderInputCopyWith<$Res> {
  factory _$$AuthProviderInputImplCopyWith(
    _$AuthProviderInputImpl value,
    $Res Function(_$AuthProviderInputImpl) then,
  ) = __$$AuthProviderInputImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String slug,
    String type,
    String? preset,
    bool enabled,
    String displayName,
    String clientId,
    String clientSecret,
    String? issuerUrl,
    String? authUrl,
    String? tokenUrl,
    String? userinfoUrl,
    List<String> scopes,
    bool autoRegister,
    bool autoRedirect,
    List<String> allowedDomains,
    List<String> allowedGroups,
    String? groupClaim,
    String emailClaim,
    String nameClaim,
    String? buttonText,
  });
}

/// @nodoc
class __$$AuthProviderInputImplCopyWithImpl<$Res>
    extends _$AuthProviderInputCopyWithImpl<$Res, _$AuthProviderInputImpl>
    implements _$$AuthProviderInputImplCopyWith<$Res> {
  __$$AuthProviderInputImplCopyWithImpl(
    _$AuthProviderInputImpl _value,
    $Res Function(_$AuthProviderInputImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthProviderInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? slug = null,
    Object? type = null,
    Object? preset = freezed,
    Object? enabled = null,
    Object? displayName = null,
    Object? clientId = null,
    Object? clientSecret = null,
    Object? issuerUrl = freezed,
    Object? authUrl = freezed,
    Object? tokenUrl = freezed,
    Object? userinfoUrl = freezed,
    Object? scopes = null,
    Object? autoRegister = null,
    Object? autoRedirect = null,
    Object? allowedDomains = null,
    Object? allowedGroups = null,
    Object? groupClaim = freezed,
    Object? emailClaim = null,
    Object? nameClaim = null,
    Object? buttonText = freezed,
  }) {
    return _then(
      _$AuthProviderInputImpl(
        slug: null == slug
            ? _value.slug
            : slug // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        preset: freezed == preset
            ? _value.preset
            : preset // ignore: cast_nullable_to_non_nullable
                  as String?,
        enabled: null == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        displayName: null == displayName
            ? _value.displayName
            : displayName // ignore: cast_nullable_to_non_nullable
                  as String,
        clientId: null == clientId
            ? _value.clientId
            : clientId // ignore: cast_nullable_to_non_nullable
                  as String,
        clientSecret: null == clientSecret
            ? _value.clientSecret
            : clientSecret // ignore: cast_nullable_to_non_nullable
                  as String,
        issuerUrl: freezed == issuerUrl
            ? _value.issuerUrl
            : issuerUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        authUrl: freezed == authUrl
            ? _value.authUrl
            : authUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        tokenUrl: freezed == tokenUrl
            ? _value.tokenUrl
            : tokenUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        userinfoUrl: freezed == userinfoUrl
            ? _value.userinfoUrl
            : userinfoUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        scopes: null == scopes
            ? _value._scopes
            : scopes // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        autoRegister: null == autoRegister
            ? _value.autoRegister
            : autoRegister // ignore: cast_nullable_to_non_nullable
                  as bool,
        autoRedirect: null == autoRedirect
            ? _value.autoRedirect
            : autoRedirect // ignore: cast_nullable_to_non_nullable
                  as bool,
        allowedDomains: null == allowedDomains
            ? _value._allowedDomains
            : allowedDomains // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        allowedGroups: null == allowedGroups
            ? _value._allowedGroups
            : allowedGroups // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        groupClaim: freezed == groupClaim
            ? _value.groupClaim
            : groupClaim // ignore: cast_nullable_to_non_nullable
                  as String?,
        emailClaim: null == emailClaim
            ? _value.emailClaim
            : emailClaim // ignore: cast_nullable_to_non_nullable
                  as String,
        nameClaim: null == nameClaim
            ? _value.nameClaim
            : nameClaim // ignore: cast_nullable_to_non_nullable
                  as String,
        buttonText: freezed == buttonText
            ? _value.buttonText
            : buttonText // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AuthProviderInputImpl implements _AuthProviderInput {
  const _$AuthProviderInputImpl({
    required this.slug,
    this.type = 'oidc',
    this.preset,
    this.enabled = true,
    required this.displayName,
    required this.clientId,
    this.clientSecret = '',
    this.issuerUrl,
    this.authUrl,
    this.tokenUrl,
    this.userinfoUrl,
    final List<String> scopes = const [],
    this.autoRegister = false,
    this.autoRedirect = false,
    final List<String> allowedDomains = const [],
    final List<String> allowedGroups = const [],
    this.groupClaim,
    this.emailClaim = 'email',
    this.nameClaim = 'name',
    this.buttonText,
  }) : _scopes = scopes,
       _allowedDomains = allowedDomains,
       _allowedGroups = allowedGroups;

  factory _$AuthProviderInputImpl.fromJson(Map<String, dynamic> json) =>
      _$$AuthProviderInputImplFromJson(json);

  @override
  final String slug;
  @override
  @JsonKey()
  final String type;
  @override
  final String? preset;
  @override
  @JsonKey()
  final bool enabled;
  @override
  final String displayName;
  @override
  final String clientId;
  @override
  @JsonKey()
  final String clientSecret;
  @override
  final String? issuerUrl;
  @override
  final String? authUrl;
  @override
  final String? tokenUrl;
  @override
  final String? userinfoUrl;
  final List<String> _scopes;
  @override
  @JsonKey()
  List<String> get scopes {
    if (_scopes is EqualUnmodifiableListView) return _scopes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_scopes);
  }

  @override
  @JsonKey()
  final bool autoRegister;
  @override
  @JsonKey()
  final bool autoRedirect;
  final List<String> _allowedDomains;
  @override
  @JsonKey()
  List<String> get allowedDomains {
    if (_allowedDomains is EqualUnmodifiableListView) return _allowedDomains;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_allowedDomains);
  }

  final List<String> _allowedGroups;
  @override
  @JsonKey()
  List<String> get allowedGroups {
    if (_allowedGroups is EqualUnmodifiableListView) return _allowedGroups;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_allowedGroups);
  }

  @override
  final String? groupClaim;
  @override
  @JsonKey()
  final String emailClaim;
  @override
  @JsonKey()
  final String nameClaim;
  @override
  final String? buttonText;

  @override
  String toString() {
    return 'AuthProviderInput(slug: $slug, type: $type, preset: $preset, enabled: $enabled, displayName: $displayName, clientId: $clientId, clientSecret: $clientSecret, issuerUrl: $issuerUrl, authUrl: $authUrl, tokenUrl: $tokenUrl, userinfoUrl: $userinfoUrl, scopes: $scopes, autoRegister: $autoRegister, autoRedirect: $autoRedirect, allowedDomains: $allowedDomains, allowedGroups: $allowedGroups, groupClaim: $groupClaim, emailClaim: $emailClaim, nameClaim: $nameClaim, buttonText: $buttonText)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthProviderInputImpl &&
            (identical(other.slug, slug) || other.slug == slug) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.preset, preset) || other.preset == preset) &&
            (identical(other.enabled, enabled) || other.enabled == enabled) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.clientId, clientId) ||
                other.clientId == clientId) &&
            (identical(other.clientSecret, clientSecret) ||
                other.clientSecret == clientSecret) &&
            (identical(other.issuerUrl, issuerUrl) ||
                other.issuerUrl == issuerUrl) &&
            (identical(other.authUrl, authUrl) || other.authUrl == authUrl) &&
            (identical(other.tokenUrl, tokenUrl) ||
                other.tokenUrl == tokenUrl) &&
            (identical(other.userinfoUrl, userinfoUrl) ||
                other.userinfoUrl == userinfoUrl) &&
            const DeepCollectionEquality().equals(other._scopes, _scopes) &&
            (identical(other.autoRegister, autoRegister) ||
                other.autoRegister == autoRegister) &&
            (identical(other.autoRedirect, autoRedirect) ||
                other.autoRedirect == autoRedirect) &&
            const DeepCollectionEquality().equals(
              other._allowedDomains,
              _allowedDomains,
            ) &&
            const DeepCollectionEquality().equals(
              other._allowedGroups,
              _allowedGroups,
            ) &&
            (identical(other.groupClaim, groupClaim) ||
                other.groupClaim == groupClaim) &&
            (identical(other.emailClaim, emailClaim) ||
                other.emailClaim == emailClaim) &&
            (identical(other.nameClaim, nameClaim) ||
                other.nameClaim == nameClaim) &&
            (identical(other.buttonText, buttonText) ||
                other.buttonText == buttonText));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    slug,
    type,
    preset,
    enabled,
    displayName,
    clientId,
    clientSecret,
    issuerUrl,
    authUrl,
    tokenUrl,
    userinfoUrl,
    const DeepCollectionEquality().hash(_scopes),
    autoRegister,
    autoRedirect,
    const DeepCollectionEquality().hash(_allowedDomains),
    const DeepCollectionEquality().hash(_allowedGroups),
    groupClaim,
    emailClaim,
    nameClaim,
    buttonText,
  ]);

  /// Create a copy of AuthProviderInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthProviderInputImplCopyWith<_$AuthProviderInputImpl> get copyWith =>
      __$$AuthProviderInputImplCopyWithImpl<_$AuthProviderInputImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AuthProviderInputImplToJson(this);
  }
}

abstract class _AuthProviderInput implements AuthProviderInput {
  const factory _AuthProviderInput({
    required final String slug,
    final String type,
    final String? preset,
    final bool enabled,
    required final String displayName,
    required final String clientId,
    final String clientSecret,
    final String? issuerUrl,
    final String? authUrl,
    final String? tokenUrl,
    final String? userinfoUrl,
    final List<String> scopes,
    final bool autoRegister,
    final bool autoRedirect,
    final List<String> allowedDomains,
    final List<String> allowedGroups,
    final String? groupClaim,
    final String emailClaim,
    final String nameClaim,
    final String? buttonText,
  }) = _$AuthProviderInputImpl;

  factory _AuthProviderInput.fromJson(Map<String, dynamic> json) =
      _$AuthProviderInputImpl.fromJson;

  @override
  String get slug;
  @override
  String get type;
  @override
  String? get preset;
  @override
  bool get enabled;
  @override
  String get displayName;
  @override
  String get clientId;
  @override
  String get clientSecret;
  @override
  String? get issuerUrl;
  @override
  String? get authUrl;
  @override
  String? get tokenUrl;
  @override
  String? get userinfoUrl;
  @override
  List<String> get scopes;
  @override
  bool get autoRegister;
  @override
  bool get autoRedirect;
  @override
  List<String> get allowedDomains;
  @override
  List<String> get allowedGroups;
  @override
  String? get groupClaim;
  @override
  String get emailClaim;
  @override
  String get nameClaim;
  @override
  String? get buttonText;

  /// Create a copy of AuthProviderInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthProviderInputImplCopyWith<_$AuthProviderInputImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

McpConfig _$McpConfigFromJson(Map<String, dynamic> json) {
  return _McpConfig.fromJson(json);
}

/// @nodoc
mixin _$McpConfig {
  int get version => throw _privateConstructorUsedError;
  bool get enabled => throw _privateConstructorUsedError;
  @JsonKey(name: 'access_level')
  String get accessLevel => throw _privateConstructorUsedError;
  Map<String, dynamic> get modules => throw _privateConstructorUsedError;
  @JsonKey(name: 'admin_operations')
  bool get adminOperations => throw _privateConstructorUsedError;

  /// Serializes this McpConfig to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of McpConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $McpConfigCopyWith<McpConfig> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $McpConfigCopyWith<$Res> {
  factory $McpConfigCopyWith(McpConfig value, $Res Function(McpConfig) then) =
      _$McpConfigCopyWithImpl<$Res, McpConfig>;
  @useResult
  $Res call({
    int version,
    bool enabled,
    @JsonKey(name: 'access_level') String accessLevel,
    Map<String, dynamic> modules,
    @JsonKey(name: 'admin_operations') bool adminOperations,
  });
}

/// @nodoc
class _$McpConfigCopyWithImpl<$Res, $Val extends McpConfig>
    implements $McpConfigCopyWith<$Res> {
  _$McpConfigCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of McpConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? version = null,
    Object? enabled = null,
    Object? accessLevel = null,
    Object? modules = null,
    Object? adminOperations = null,
  }) {
    return _then(
      _value.copyWith(
            version: null == version
                ? _value.version
                : version // ignore: cast_nullable_to_non_nullable
                      as int,
            enabled: null == enabled
                ? _value.enabled
                : enabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            accessLevel: null == accessLevel
                ? _value.accessLevel
                : accessLevel // ignore: cast_nullable_to_non_nullable
                      as String,
            modules: null == modules
                ? _value.modules
                : modules // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
            adminOperations: null == adminOperations
                ? _value.adminOperations
                : adminOperations // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$McpConfigImplCopyWith<$Res>
    implements $McpConfigCopyWith<$Res> {
  factory _$$McpConfigImplCopyWith(
    _$McpConfigImpl value,
    $Res Function(_$McpConfigImpl) then,
  ) = __$$McpConfigImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int version,
    bool enabled,
    @JsonKey(name: 'access_level') String accessLevel,
    Map<String, dynamic> modules,
    @JsonKey(name: 'admin_operations') bool adminOperations,
  });
}

/// @nodoc
class __$$McpConfigImplCopyWithImpl<$Res>
    extends _$McpConfigCopyWithImpl<$Res, _$McpConfigImpl>
    implements _$$McpConfigImplCopyWith<$Res> {
  __$$McpConfigImplCopyWithImpl(
    _$McpConfigImpl _value,
    $Res Function(_$McpConfigImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of McpConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? version = null,
    Object? enabled = null,
    Object? accessLevel = null,
    Object? modules = null,
    Object? adminOperations = null,
  }) {
    return _then(
      _$McpConfigImpl(
        version: null == version
            ? _value.version
            : version // ignore: cast_nullable_to_non_nullable
                  as int,
        enabled: null == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        accessLevel: null == accessLevel
            ? _value.accessLevel
            : accessLevel // ignore: cast_nullable_to_non_nullable
                  as String,
        modules: null == modules
            ? _value._modules
            : modules // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
        adminOperations: null == adminOperations
            ? _value.adminOperations
            : adminOperations // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$McpConfigImpl implements _McpConfig {
  const _$McpConfigImpl({
    this.version = 1,
    this.enabled = false,
    @JsonKey(name: 'access_level') this.accessLevel = 'read_only',
    final Map<String, dynamic> modules = const {},
    @JsonKey(name: 'admin_operations') this.adminOperations = false,
  }) : _modules = modules;

  factory _$McpConfigImpl.fromJson(Map<String, dynamic> json) =>
      _$$McpConfigImplFromJson(json);

  @override
  @JsonKey()
  final int version;
  @override
  @JsonKey()
  final bool enabled;
  @override
  @JsonKey(name: 'access_level')
  final String accessLevel;
  final Map<String, dynamic> _modules;
  @override
  @JsonKey()
  Map<String, dynamic> get modules {
    if (_modules is EqualUnmodifiableMapView) return _modules;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_modules);
  }

  @override
  @JsonKey(name: 'admin_operations')
  final bool adminOperations;

  @override
  String toString() {
    return 'McpConfig(version: $version, enabled: $enabled, accessLevel: $accessLevel, modules: $modules, adminOperations: $adminOperations)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$McpConfigImpl &&
            (identical(other.version, version) || other.version == version) &&
            (identical(other.enabled, enabled) || other.enabled == enabled) &&
            (identical(other.accessLevel, accessLevel) ||
                other.accessLevel == accessLevel) &&
            const DeepCollectionEquality().equals(other._modules, _modules) &&
            (identical(other.adminOperations, adminOperations) ||
                other.adminOperations == adminOperations));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    version,
    enabled,
    accessLevel,
    const DeepCollectionEquality().hash(_modules),
    adminOperations,
  );

  /// Create a copy of McpConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$McpConfigImplCopyWith<_$McpConfigImpl> get copyWith =>
      __$$McpConfigImplCopyWithImpl<_$McpConfigImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$McpConfigImplToJson(this);
  }
}

abstract class _McpConfig implements McpConfig {
  const factory _McpConfig({
    final int version,
    final bool enabled,
    @JsonKey(name: 'access_level') final String accessLevel,
    final Map<String, dynamic> modules,
    @JsonKey(name: 'admin_operations') final bool adminOperations,
  }) = _$McpConfigImpl;

  factory _McpConfig.fromJson(Map<String, dynamic> json) =
      _$McpConfigImpl.fromJson;

  @override
  int get version;
  @override
  bool get enabled;
  @override
  @JsonKey(name: 'access_level')
  String get accessLevel;
  @override
  Map<String, dynamic> get modules;
  @override
  @JsonKey(name: 'admin_operations')
  bool get adminOperations;

  /// Create a copy of McpConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$McpConfigImplCopyWith<_$McpConfigImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BackupFile _$BackupFileFromJson(Map<String, dynamic> json) {
  return _BackupFile.fromJson(json);
}

/// @nodoc
mixin _$BackupFile {
  String get id => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get mode => throw _privateConstructorUsedError;
  List<String> get modules => throw _privateConstructorUsedError;
  @JsonKey(name: 'file_size')
  int get size => throw _privateConstructorUsedError;
  String get source => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'completed_at')
  DateTime? get completedAt => throw _privateConstructorUsedError;

  /// Serializes this BackupFile to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BackupFile
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BackupFileCopyWith<BackupFile> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BackupFileCopyWith<$Res> {
  factory $BackupFileCopyWith(
    BackupFile value,
    $Res Function(BackupFile) then,
  ) = _$BackupFileCopyWithImpl<$Res, BackupFile>;
  @useResult
  $Res call({
    String id,
    String status,
    String mode,
    List<String> modules,
    @JsonKey(name: 'file_size') int size,
    String source,
    String? error,
    @JsonKey(name: 'created_at') DateTime createdAt,
    @JsonKey(name: 'completed_at') DateTime? completedAt,
  });
}

/// @nodoc
class _$BackupFileCopyWithImpl<$Res, $Val extends BackupFile>
    implements $BackupFileCopyWith<$Res> {
  _$BackupFileCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BackupFile
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? status = null,
    Object? mode = null,
    Object? modules = null,
    Object? size = null,
    Object? source = null,
    Object? error = freezed,
    Object? createdAt = null,
    Object? completedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            mode: null == mode
                ? _value.mode
                : mode // ignore: cast_nullable_to_non_nullable
                      as String,
            modules: null == modules
                ? _value.modules
                : modules // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            size: null == size
                ? _value.size
                : size // ignore: cast_nullable_to_non_nullable
                      as int,
            source: null == source
                ? _value.source
                : source // ignore: cast_nullable_to_non_nullable
                      as String,
            error: freezed == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            completedAt: freezed == completedAt
                ? _value.completedAt
                : completedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BackupFileImplCopyWith<$Res>
    implements $BackupFileCopyWith<$Res> {
  factory _$$BackupFileImplCopyWith(
    _$BackupFileImpl value,
    $Res Function(_$BackupFileImpl) then,
  ) = __$$BackupFileImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String status,
    String mode,
    List<String> modules,
    @JsonKey(name: 'file_size') int size,
    String source,
    String? error,
    @JsonKey(name: 'created_at') DateTime createdAt,
    @JsonKey(name: 'completed_at') DateTime? completedAt,
  });
}

/// @nodoc
class __$$BackupFileImplCopyWithImpl<$Res>
    extends _$BackupFileCopyWithImpl<$Res, _$BackupFileImpl>
    implements _$$BackupFileImplCopyWith<$Res> {
  __$$BackupFileImplCopyWithImpl(
    _$BackupFileImpl _value,
    $Res Function(_$BackupFileImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BackupFile
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? status = null,
    Object? mode = null,
    Object? modules = null,
    Object? size = null,
    Object? source = null,
    Object? error = freezed,
    Object? createdAt = null,
    Object? completedAt = freezed,
  }) {
    return _then(
      _$BackupFileImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        mode: null == mode
            ? _value.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as String,
        modules: null == modules
            ? _value._modules
            : modules // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        size: null == size
            ? _value.size
            : size // ignore: cast_nullable_to_non_nullable
                  as int,
        source: null == source
            ? _value.source
            : source // ignore: cast_nullable_to_non_nullable
                  as String,
        error: freezed == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        completedAt: freezed == completedAt
            ? _value.completedAt
            : completedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BackupFileImpl extends _BackupFile {
  const _$BackupFileImpl({
    required this.id,
    this.status = 'completed',
    this.mode = 'full',
    final List<String> modules = const [],
    @JsonKey(name: 'file_size') this.size = 0,
    this.source = 'manual',
    this.error,
    @JsonKey(name: 'created_at') required this.createdAt,
    @JsonKey(name: 'completed_at') this.completedAt,
  }) : _modules = modules,
       super._();

  factory _$BackupFileImpl.fromJson(Map<String, dynamic> json) =>
      _$$BackupFileImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey()
  final String mode;
  final List<String> _modules;
  @override
  @JsonKey()
  List<String> get modules {
    if (_modules is EqualUnmodifiableListView) return _modules;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_modules);
  }

  @override
  @JsonKey(name: 'file_size')
  final int size;
  @override
  @JsonKey()
  final String source;
  @override
  final String? error;
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @override
  @JsonKey(name: 'completed_at')
  final DateTime? completedAt;

  @override
  String toString() {
    return 'BackupFile(id: $id, status: $status, mode: $mode, modules: $modules, size: $size, source: $source, error: $error, createdAt: $createdAt, completedAt: $completedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BackupFileImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            const DeepCollectionEquality().equals(other._modules, _modules) &&
            (identical(other.size, size) || other.size == size) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    status,
    mode,
    const DeepCollectionEquality().hash(_modules),
    size,
    source,
    error,
    createdAt,
    completedAt,
  );

  /// Create a copy of BackupFile
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BackupFileImplCopyWith<_$BackupFileImpl> get copyWith =>
      __$$BackupFileImplCopyWithImpl<_$BackupFileImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BackupFileImplToJson(this);
  }
}

abstract class _BackupFile extends BackupFile {
  const factory _BackupFile({
    required final String id,
    final String status,
    final String mode,
    final List<String> modules,
    @JsonKey(name: 'file_size') final int size,
    final String source,
    final String? error,
    @JsonKey(name: 'created_at') required final DateTime createdAt,
    @JsonKey(name: 'completed_at') final DateTime? completedAt,
  }) = _$BackupFileImpl;
  const _BackupFile._() : super._();

  factory _BackupFile.fromJson(Map<String, dynamic> json) =
      _$BackupFileImpl.fromJson;

  @override
  String get id;
  @override
  String get status;
  @override
  String get mode;
  @override
  List<String> get modules;
  @override
  @JsonKey(name: 'file_size')
  int get size;
  @override
  String get source;
  @override
  String? get error;
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;
  @override
  @JsonKey(name: 'completed_at')
  DateTime? get completedAt;

  /// Create a copy of BackupFile
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BackupFileImplCopyWith<_$BackupFileImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BackupJob _$BackupJobFromJson(Map<String, dynamic> json) {
  return _BackupJob.fromJson(json);
}

/// @nodoc
mixin _$BackupJob {
  String get id => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  Map<String, dynamic>? get progress => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;

  /// Serializes this BackupJob to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BackupJob
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BackupJobCopyWith<BackupJob> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BackupJobCopyWith<$Res> {
  factory $BackupJobCopyWith(BackupJob value, $Res Function(BackupJob) then) =
      _$BackupJobCopyWithImpl<$Res, BackupJob>;
  @useResult
  $Res call({
    String id,
    String type,
    String status,
    Map<String, dynamic>? progress,
    String? error,
  });
}

/// @nodoc
class _$BackupJobCopyWithImpl<$Res, $Val extends BackupJob>
    implements $BackupJobCopyWith<$Res> {
  _$BackupJobCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BackupJob
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? status = null,
    Object? progress = freezed,
    Object? error = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            progress: freezed == progress
                ? _value.progress
                : progress // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
            error: freezed == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BackupJobImplCopyWith<$Res>
    implements $BackupJobCopyWith<$Res> {
  factory _$$BackupJobImplCopyWith(
    _$BackupJobImpl value,
    $Res Function(_$BackupJobImpl) then,
  ) = __$$BackupJobImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String type,
    String status,
    Map<String, dynamic>? progress,
    String? error,
  });
}

/// @nodoc
class __$$BackupJobImplCopyWithImpl<$Res>
    extends _$BackupJobCopyWithImpl<$Res, _$BackupJobImpl>
    implements _$$BackupJobImplCopyWith<$Res> {
  __$$BackupJobImplCopyWithImpl(
    _$BackupJobImpl _value,
    $Res Function(_$BackupJobImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BackupJob
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? status = null,
    Object? progress = freezed,
    Object? error = freezed,
  }) {
    return _then(
      _$BackupJobImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        progress: freezed == progress
            ? _value._progress
            : progress // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
        error: freezed == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BackupJobImpl extends _BackupJob {
  const _$BackupJobImpl({
    required this.id,
    this.type = 'export',
    this.status = 'pending',
    final Map<String, dynamic>? progress,
    this.error,
  }) : _progress = progress,
       super._();

  factory _$BackupJobImpl.fromJson(Map<String, dynamic> json) =>
      _$$BackupJobImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey()
  final String type;
  @override
  @JsonKey()
  final String status;
  final Map<String, dynamic>? _progress;
  @override
  Map<String, dynamic>? get progress {
    final value = _progress;
    if (value == null) return null;
    if (_progress is EqualUnmodifiableMapView) return _progress;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  final String? error;

  @override
  String toString() {
    return 'BackupJob(id: $id, type: $type, status: $status, progress: $progress, error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BackupJobImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other._progress, _progress) &&
            (identical(other.error, error) || other.error == error));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    type,
    status,
    const DeepCollectionEquality().hash(_progress),
    error,
  );

  /// Create a copy of BackupJob
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BackupJobImplCopyWith<_$BackupJobImpl> get copyWith =>
      __$$BackupJobImplCopyWithImpl<_$BackupJobImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BackupJobImplToJson(this);
  }
}

abstract class _BackupJob extends BackupJob {
  const factory _BackupJob({
    required final String id,
    final String type,
    final String status,
    final Map<String, dynamic>? progress,
    final String? error,
  }) = _$BackupJobImpl;
  const _BackupJob._() : super._();

  factory _BackupJob.fromJson(Map<String, dynamic> json) =
      _$BackupJobImpl.fromJson;

  @override
  String get id;
  @override
  String get type;
  @override
  String get status;
  @override
  Map<String, dynamic>? get progress;
  @override
  String? get error;

  /// Create a copy of BackupJob
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BackupJobImplCopyWith<_$BackupJobImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BackupSchedule _$BackupScheduleFromJson(Map<String, dynamic> json) {
  return _BackupSchedule.fromJson(json);
}

/// @nodoc
mixin _$BackupSchedule {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  bool get enabled => throw _privateConstructorUsedError;
  String get frequency => throw _privateConstructorUsedError;
  @JsonKey(name: 'time_of_day')
  String get timeOfDay => throw _privateConstructorUsedError;
  @JsonKey(name: 'day_of_week')
  int? get dayOfWeek => throw _privateConstructorUsedError;
  @JsonKey(name: 'day_of_month')
  int? get dayOfMonth => throw _privateConstructorUsedError;
  List<String> get modules => throw _privateConstructorUsedError;
  @JsonKey(name: 'include_attachments')
  bool get includeAttachments => throw _privateConstructorUsedError;
  @JsonKey(name: 'retention_count')
  int get retentionCount => throw _privateConstructorUsedError;
  List<Map<String, dynamic>> get destinations =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'last_run_at')
  DateTime? get lastRunAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_run_status')
  String? get lastRunStatus => throw _privateConstructorUsedError;

  /// Serializes this BackupSchedule to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BackupSchedule
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BackupScheduleCopyWith<BackupSchedule> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BackupScheduleCopyWith<$Res> {
  factory $BackupScheduleCopyWith(
    BackupSchedule value,
    $Res Function(BackupSchedule) then,
  ) = _$BackupScheduleCopyWithImpl<$Res, BackupSchedule>;
  @useResult
  $Res call({
    String id,
    String name,
    bool enabled,
    String frequency,
    @JsonKey(name: 'time_of_day') String timeOfDay,
    @JsonKey(name: 'day_of_week') int? dayOfWeek,
    @JsonKey(name: 'day_of_month') int? dayOfMonth,
    List<String> modules,
    @JsonKey(name: 'include_attachments') bool includeAttachments,
    @JsonKey(name: 'retention_count') int retentionCount,
    List<Map<String, dynamic>> destinations,
    @JsonKey(name: 'last_run_at') DateTime? lastRunAt,
    @JsonKey(name: 'last_run_status') String? lastRunStatus,
  });
}

/// @nodoc
class _$BackupScheduleCopyWithImpl<$Res, $Val extends BackupSchedule>
    implements $BackupScheduleCopyWith<$Res> {
  _$BackupScheduleCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BackupSchedule
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? enabled = null,
    Object? frequency = null,
    Object? timeOfDay = null,
    Object? dayOfWeek = freezed,
    Object? dayOfMonth = freezed,
    Object? modules = null,
    Object? includeAttachments = null,
    Object? retentionCount = null,
    Object? destinations = null,
    Object? lastRunAt = freezed,
    Object? lastRunStatus = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            enabled: null == enabled
                ? _value.enabled
                : enabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            frequency: null == frequency
                ? _value.frequency
                : frequency // ignore: cast_nullable_to_non_nullable
                      as String,
            timeOfDay: null == timeOfDay
                ? _value.timeOfDay
                : timeOfDay // ignore: cast_nullable_to_non_nullable
                      as String,
            dayOfWeek: freezed == dayOfWeek
                ? _value.dayOfWeek
                : dayOfWeek // ignore: cast_nullable_to_non_nullable
                      as int?,
            dayOfMonth: freezed == dayOfMonth
                ? _value.dayOfMonth
                : dayOfMonth // ignore: cast_nullable_to_non_nullable
                      as int?,
            modules: null == modules
                ? _value.modules
                : modules // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            includeAttachments: null == includeAttachments
                ? _value.includeAttachments
                : includeAttachments // ignore: cast_nullable_to_non_nullable
                      as bool,
            retentionCount: null == retentionCount
                ? _value.retentionCount
                : retentionCount // ignore: cast_nullable_to_non_nullable
                      as int,
            destinations: null == destinations
                ? _value.destinations
                : destinations // ignore: cast_nullable_to_non_nullable
                      as List<Map<String, dynamic>>,
            lastRunAt: freezed == lastRunAt
                ? _value.lastRunAt
                : lastRunAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            lastRunStatus: freezed == lastRunStatus
                ? _value.lastRunStatus
                : lastRunStatus // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BackupScheduleImplCopyWith<$Res>
    implements $BackupScheduleCopyWith<$Res> {
  factory _$$BackupScheduleImplCopyWith(
    _$BackupScheduleImpl value,
    $Res Function(_$BackupScheduleImpl) then,
  ) = __$$BackupScheduleImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    bool enabled,
    String frequency,
    @JsonKey(name: 'time_of_day') String timeOfDay,
    @JsonKey(name: 'day_of_week') int? dayOfWeek,
    @JsonKey(name: 'day_of_month') int? dayOfMonth,
    List<String> modules,
    @JsonKey(name: 'include_attachments') bool includeAttachments,
    @JsonKey(name: 'retention_count') int retentionCount,
    List<Map<String, dynamic>> destinations,
    @JsonKey(name: 'last_run_at') DateTime? lastRunAt,
    @JsonKey(name: 'last_run_status') String? lastRunStatus,
  });
}

/// @nodoc
class __$$BackupScheduleImplCopyWithImpl<$Res>
    extends _$BackupScheduleCopyWithImpl<$Res, _$BackupScheduleImpl>
    implements _$$BackupScheduleImplCopyWith<$Res> {
  __$$BackupScheduleImplCopyWithImpl(
    _$BackupScheduleImpl _value,
    $Res Function(_$BackupScheduleImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BackupSchedule
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? enabled = null,
    Object? frequency = null,
    Object? timeOfDay = null,
    Object? dayOfWeek = freezed,
    Object? dayOfMonth = freezed,
    Object? modules = null,
    Object? includeAttachments = null,
    Object? retentionCount = null,
    Object? destinations = null,
    Object? lastRunAt = freezed,
    Object? lastRunStatus = freezed,
  }) {
    return _then(
      _$BackupScheduleImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        enabled: null == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        frequency: null == frequency
            ? _value.frequency
            : frequency // ignore: cast_nullable_to_non_nullable
                  as String,
        timeOfDay: null == timeOfDay
            ? _value.timeOfDay
            : timeOfDay // ignore: cast_nullable_to_non_nullable
                  as String,
        dayOfWeek: freezed == dayOfWeek
            ? _value.dayOfWeek
            : dayOfWeek // ignore: cast_nullable_to_non_nullable
                  as int?,
        dayOfMonth: freezed == dayOfMonth
            ? _value.dayOfMonth
            : dayOfMonth // ignore: cast_nullable_to_non_nullable
                  as int?,
        modules: null == modules
            ? _value._modules
            : modules // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        includeAttachments: null == includeAttachments
            ? _value.includeAttachments
            : includeAttachments // ignore: cast_nullable_to_non_nullable
                  as bool,
        retentionCount: null == retentionCount
            ? _value.retentionCount
            : retentionCount // ignore: cast_nullable_to_non_nullable
                  as int,
        destinations: null == destinations
            ? _value._destinations
            : destinations // ignore: cast_nullable_to_non_nullable
                  as List<Map<String, dynamic>>,
        lastRunAt: freezed == lastRunAt
            ? _value.lastRunAt
            : lastRunAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        lastRunStatus: freezed == lastRunStatus
            ? _value.lastRunStatus
            : lastRunStatus // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BackupScheduleImpl implements _BackupSchedule {
  const _$BackupScheduleImpl({
    required this.id,
    required this.name,
    this.enabled = false,
    this.frequency = 'daily',
    @JsonKey(name: 'time_of_day') this.timeOfDay = '02:00',
    @JsonKey(name: 'day_of_week') this.dayOfWeek,
    @JsonKey(name: 'day_of_month') this.dayOfMonth,
    final List<String> modules = const [],
    @JsonKey(name: 'include_attachments') this.includeAttachments = true,
    @JsonKey(name: 'retention_count') this.retentionCount = 5,
    final List<Map<String, dynamic>> destinations = const [],
    @JsonKey(name: 'last_run_at') this.lastRunAt,
    @JsonKey(name: 'last_run_status') this.lastRunStatus,
  }) : _modules = modules,
       _destinations = destinations;

  factory _$BackupScheduleImpl.fromJson(Map<String, dynamic> json) =>
      _$$BackupScheduleImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey()
  final bool enabled;
  @override
  @JsonKey()
  final String frequency;
  @override
  @JsonKey(name: 'time_of_day')
  final String timeOfDay;
  @override
  @JsonKey(name: 'day_of_week')
  final int? dayOfWeek;
  @override
  @JsonKey(name: 'day_of_month')
  final int? dayOfMonth;
  final List<String> _modules;
  @override
  @JsonKey()
  List<String> get modules {
    if (_modules is EqualUnmodifiableListView) return _modules;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_modules);
  }

  @override
  @JsonKey(name: 'include_attachments')
  final bool includeAttachments;
  @override
  @JsonKey(name: 'retention_count')
  final int retentionCount;
  final List<Map<String, dynamic>> _destinations;
  @override
  @JsonKey()
  List<Map<String, dynamic>> get destinations {
    if (_destinations is EqualUnmodifiableListView) return _destinations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_destinations);
  }

  @override
  @JsonKey(name: 'last_run_at')
  final DateTime? lastRunAt;
  @override
  @JsonKey(name: 'last_run_status')
  final String? lastRunStatus;

  @override
  String toString() {
    return 'BackupSchedule(id: $id, name: $name, enabled: $enabled, frequency: $frequency, timeOfDay: $timeOfDay, dayOfWeek: $dayOfWeek, dayOfMonth: $dayOfMonth, modules: $modules, includeAttachments: $includeAttachments, retentionCount: $retentionCount, destinations: $destinations, lastRunAt: $lastRunAt, lastRunStatus: $lastRunStatus)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BackupScheduleImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.enabled, enabled) || other.enabled == enabled) &&
            (identical(other.frequency, frequency) ||
                other.frequency == frequency) &&
            (identical(other.timeOfDay, timeOfDay) ||
                other.timeOfDay == timeOfDay) &&
            (identical(other.dayOfWeek, dayOfWeek) ||
                other.dayOfWeek == dayOfWeek) &&
            (identical(other.dayOfMonth, dayOfMonth) ||
                other.dayOfMonth == dayOfMonth) &&
            const DeepCollectionEquality().equals(other._modules, _modules) &&
            (identical(other.includeAttachments, includeAttachments) ||
                other.includeAttachments == includeAttachments) &&
            (identical(other.retentionCount, retentionCount) ||
                other.retentionCount == retentionCount) &&
            const DeepCollectionEquality().equals(
              other._destinations,
              _destinations,
            ) &&
            (identical(other.lastRunAt, lastRunAt) ||
                other.lastRunAt == lastRunAt) &&
            (identical(other.lastRunStatus, lastRunStatus) ||
                other.lastRunStatus == lastRunStatus));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    enabled,
    frequency,
    timeOfDay,
    dayOfWeek,
    dayOfMonth,
    const DeepCollectionEquality().hash(_modules),
    includeAttachments,
    retentionCount,
    const DeepCollectionEquality().hash(_destinations),
    lastRunAt,
    lastRunStatus,
  );

  /// Create a copy of BackupSchedule
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BackupScheduleImplCopyWith<_$BackupScheduleImpl> get copyWith =>
      __$$BackupScheduleImplCopyWithImpl<_$BackupScheduleImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$BackupScheduleImplToJson(this);
  }
}

abstract class _BackupSchedule implements BackupSchedule {
  const factory _BackupSchedule({
    required final String id,
    required final String name,
    final bool enabled,
    final String frequency,
    @JsonKey(name: 'time_of_day') final String timeOfDay,
    @JsonKey(name: 'day_of_week') final int? dayOfWeek,
    @JsonKey(name: 'day_of_month') final int? dayOfMonth,
    final List<String> modules,
    @JsonKey(name: 'include_attachments') final bool includeAttachments,
    @JsonKey(name: 'retention_count') final int retentionCount,
    final List<Map<String, dynamic>> destinations,
    @JsonKey(name: 'last_run_at') final DateTime? lastRunAt,
    @JsonKey(name: 'last_run_status') final String? lastRunStatus,
  }) = _$BackupScheduleImpl;

  factory _BackupSchedule.fromJson(Map<String, dynamic> json) =
      _$BackupScheduleImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  bool get enabled;
  @override
  String get frequency;
  @override
  @JsonKey(name: 'time_of_day')
  String get timeOfDay;
  @override
  @JsonKey(name: 'day_of_week')
  int? get dayOfWeek;
  @override
  @JsonKey(name: 'day_of_month')
  int? get dayOfMonth;
  @override
  List<String> get modules;
  @override
  @JsonKey(name: 'include_attachments')
  bool get includeAttachments;
  @override
  @JsonKey(name: 'retention_count')
  int get retentionCount;
  @override
  List<Map<String, dynamic>> get destinations;
  @override
  @JsonKey(name: 'last_run_at')
  DateTime? get lastRunAt;
  @override
  @JsonKey(name: 'last_run_status')
  String? get lastRunStatus;

  /// Create a copy of BackupSchedule
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BackupScheduleImplCopyWith<_$BackupScheduleImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BackupScheduleInput _$BackupScheduleInputFromJson(Map<String, dynamic> json) {
  return _BackupScheduleInput.fromJson(json);
}

/// @nodoc
mixin _$BackupScheduleInput {
  String get name => throw _privateConstructorUsedError;
  bool get enabled => throw _privateConstructorUsedError;
  String get frequency => throw _privateConstructorUsedError;
  @JsonKey(name: 'time_of_day')
  String get timeOfDay => throw _privateConstructorUsedError;
  @JsonKey(name: 'day_of_week')
  int? get dayOfWeek => throw _privateConstructorUsedError;
  @JsonKey(name: 'day_of_month')
  int? get dayOfMonth => throw _privateConstructorUsedError;
  List<String> get modules => throw _privateConstructorUsedError;
  @JsonKey(name: 'include_attachments')
  bool get includeAttachments => throw _privateConstructorUsedError;
  @JsonKey(name: 'retention_count')
  int get retentionCount => throw _privateConstructorUsedError;
  List<Map<String, dynamic>> get destinations =>
      throw _privateConstructorUsedError;

  /// Serializes this BackupScheduleInput to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BackupScheduleInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BackupScheduleInputCopyWith<BackupScheduleInput> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BackupScheduleInputCopyWith<$Res> {
  factory $BackupScheduleInputCopyWith(
    BackupScheduleInput value,
    $Res Function(BackupScheduleInput) then,
  ) = _$BackupScheduleInputCopyWithImpl<$Res, BackupScheduleInput>;
  @useResult
  $Res call({
    String name,
    bool enabled,
    String frequency,
    @JsonKey(name: 'time_of_day') String timeOfDay,
    @JsonKey(name: 'day_of_week') int? dayOfWeek,
    @JsonKey(name: 'day_of_month') int? dayOfMonth,
    List<String> modules,
    @JsonKey(name: 'include_attachments') bool includeAttachments,
    @JsonKey(name: 'retention_count') int retentionCount,
    List<Map<String, dynamic>> destinations,
  });
}

/// @nodoc
class _$BackupScheduleInputCopyWithImpl<$Res, $Val extends BackupScheduleInput>
    implements $BackupScheduleInputCopyWith<$Res> {
  _$BackupScheduleInputCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BackupScheduleInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? enabled = null,
    Object? frequency = null,
    Object? timeOfDay = null,
    Object? dayOfWeek = freezed,
    Object? dayOfMonth = freezed,
    Object? modules = null,
    Object? includeAttachments = null,
    Object? retentionCount = null,
    Object? destinations = null,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            enabled: null == enabled
                ? _value.enabled
                : enabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            frequency: null == frequency
                ? _value.frequency
                : frequency // ignore: cast_nullable_to_non_nullable
                      as String,
            timeOfDay: null == timeOfDay
                ? _value.timeOfDay
                : timeOfDay // ignore: cast_nullable_to_non_nullable
                      as String,
            dayOfWeek: freezed == dayOfWeek
                ? _value.dayOfWeek
                : dayOfWeek // ignore: cast_nullable_to_non_nullable
                      as int?,
            dayOfMonth: freezed == dayOfMonth
                ? _value.dayOfMonth
                : dayOfMonth // ignore: cast_nullable_to_non_nullable
                      as int?,
            modules: null == modules
                ? _value.modules
                : modules // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            includeAttachments: null == includeAttachments
                ? _value.includeAttachments
                : includeAttachments // ignore: cast_nullable_to_non_nullable
                      as bool,
            retentionCount: null == retentionCount
                ? _value.retentionCount
                : retentionCount // ignore: cast_nullable_to_non_nullable
                      as int,
            destinations: null == destinations
                ? _value.destinations
                : destinations // ignore: cast_nullable_to_non_nullable
                      as List<Map<String, dynamic>>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BackupScheduleInputImplCopyWith<$Res>
    implements $BackupScheduleInputCopyWith<$Res> {
  factory _$$BackupScheduleInputImplCopyWith(
    _$BackupScheduleInputImpl value,
    $Res Function(_$BackupScheduleInputImpl) then,
  ) = __$$BackupScheduleInputImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    bool enabled,
    String frequency,
    @JsonKey(name: 'time_of_day') String timeOfDay,
    @JsonKey(name: 'day_of_week') int? dayOfWeek,
    @JsonKey(name: 'day_of_month') int? dayOfMonth,
    List<String> modules,
    @JsonKey(name: 'include_attachments') bool includeAttachments,
    @JsonKey(name: 'retention_count') int retentionCount,
    List<Map<String, dynamic>> destinations,
  });
}

/// @nodoc
class __$$BackupScheduleInputImplCopyWithImpl<$Res>
    extends _$BackupScheduleInputCopyWithImpl<$Res, _$BackupScheduleInputImpl>
    implements _$$BackupScheduleInputImplCopyWith<$Res> {
  __$$BackupScheduleInputImplCopyWithImpl(
    _$BackupScheduleInputImpl _value,
    $Res Function(_$BackupScheduleInputImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BackupScheduleInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? enabled = null,
    Object? frequency = null,
    Object? timeOfDay = null,
    Object? dayOfWeek = freezed,
    Object? dayOfMonth = freezed,
    Object? modules = null,
    Object? includeAttachments = null,
    Object? retentionCount = null,
    Object? destinations = null,
  }) {
    return _then(
      _$BackupScheduleInputImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        enabled: null == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        frequency: null == frequency
            ? _value.frequency
            : frequency // ignore: cast_nullable_to_non_nullable
                  as String,
        timeOfDay: null == timeOfDay
            ? _value.timeOfDay
            : timeOfDay // ignore: cast_nullable_to_non_nullable
                  as String,
        dayOfWeek: freezed == dayOfWeek
            ? _value.dayOfWeek
            : dayOfWeek // ignore: cast_nullable_to_non_nullable
                  as int?,
        dayOfMonth: freezed == dayOfMonth
            ? _value.dayOfMonth
            : dayOfMonth // ignore: cast_nullable_to_non_nullable
                  as int?,
        modules: null == modules
            ? _value._modules
            : modules // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        includeAttachments: null == includeAttachments
            ? _value.includeAttachments
            : includeAttachments // ignore: cast_nullable_to_non_nullable
                  as bool,
        retentionCount: null == retentionCount
            ? _value.retentionCount
            : retentionCount // ignore: cast_nullable_to_non_nullable
                  as int,
        destinations: null == destinations
            ? _value._destinations
            : destinations // ignore: cast_nullable_to_non_nullable
                  as List<Map<String, dynamic>>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BackupScheduleInputImpl implements _BackupScheduleInput {
  const _$BackupScheduleInputImpl({
    required this.name,
    this.enabled = true,
    this.frequency = 'daily',
    @JsonKey(name: 'time_of_day') this.timeOfDay = '02:00',
    @JsonKey(name: 'day_of_week') this.dayOfWeek,
    @JsonKey(name: 'day_of_month') this.dayOfMonth,
    final List<String> modules = const [],
    @JsonKey(name: 'include_attachments') this.includeAttachments = true,
    @JsonKey(name: 'retention_count') this.retentionCount = 5,
    final List<Map<String, dynamic>> destinations = const [],
  }) : _modules = modules,
       _destinations = destinations;

  factory _$BackupScheduleInputImpl.fromJson(Map<String, dynamic> json) =>
      _$$BackupScheduleInputImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey()
  final bool enabled;
  @override
  @JsonKey()
  final String frequency;
  @override
  @JsonKey(name: 'time_of_day')
  final String timeOfDay;
  @override
  @JsonKey(name: 'day_of_week')
  final int? dayOfWeek;
  @override
  @JsonKey(name: 'day_of_month')
  final int? dayOfMonth;
  final List<String> _modules;
  @override
  @JsonKey()
  List<String> get modules {
    if (_modules is EqualUnmodifiableListView) return _modules;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_modules);
  }

  @override
  @JsonKey(name: 'include_attachments')
  final bool includeAttachments;
  @override
  @JsonKey(name: 'retention_count')
  final int retentionCount;
  final List<Map<String, dynamic>> _destinations;
  @override
  @JsonKey()
  List<Map<String, dynamic>> get destinations {
    if (_destinations is EqualUnmodifiableListView) return _destinations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_destinations);
  }

  @override
  String toString() {
    return 'BackupScheduleInput(name: $name, enabled: $enabled, frequency: $frequency, timeOfDay: $timeOfDay, dayOfWeek: $dayOfWeek, dayOfMonth: $dayOfMonth, modules: $modules, includeAttachments: $includeAttachments, retentionCount: $retentionCount, destinations: $destinations)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BackupScheduleInputImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.enabled, enabled) || other.enabled == enabled) &&
            (identical(other.frequency, frequency) ||
                other.frequency == frequency) &&
            (identical(other.timeOfDay, timeOfDay) ||
                other.timeOfDay == timeOfDay) &&
            (identical(other.dayOfWeek, dayOfWeek) ||
                other.dayOfWeek == dayOfWeek) &&
            (identical(other.dayOfMonth, dayOfMonth) ||
                other.dayOfMonth == dayOfMonth) &&
            const DeepCollectionEquality().equals(other._modules, _modules) &&
            (identical(other.includeAttachments, includeAttachments) ||
                other.includeAttachments == includeAttachments) &&
            (identical(other.retentionCount, retentionCount) ||
                other.retentionCount == retentionCount) &&
            const DeepCollectionEquality().equals(
              other._destinations,
              _destinations,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    enabled,
    frequency,
    timeOfDay,
    dayOfWeek,
    dayOfMonth,
    const DeepCollectionEquality().hash(_modules),
    includeAttachments,
    retentionCount,
    const DeepCollectionEquality().hash(_destinations),
  );

  /// Create a copy of BackupScheduleInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BackupScheduleInputImplCopyWith<_$BackupScheduleInputImpl> get copyWith =>
      __$$BackupScheduleInputImplCopyWithImpl<_$BackupScheduleInputImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$BackupScheduleInputImplToJson(this);
  }
}

abstract class _BackupScheduleInput implements BackupScheduleInput {
  const factory _BackupScheduleInput({
    required final String name,
    final bool enabled,
    final String frequency,
    @JsonKey(name: 'time_of_day') final String timeOfDay,
    @JsonKey(name: 'day_of_week') final int? dayOfWeek,
    @JsonKey(name: 'day_of_month') final int? dayOfMonth,
    final List<String> modules,
    @JsonKey(name: 'include_attachments') final bool includeAttachments,
    @JsonKey(name: 'retention_count') final int retentionCount,
    final List<Map<String, dynamic>> destinations,
  }) = _$BackupScheduleInputImpl;

  factory _BackupScheduleInput.fromJson(Map<String, dynamic> json) =
      _$BackupScheduleInputImpl.fromJson;

  @override
  String get name;
  @override
  bool get enabled;
  @override
  String get frequency;
  @override
  @JsonKey(name: 'time_of_day')
  String get timeOfDay;
  @override
  @JsonKey(name: 'day_of_week')
  int? get dayOfWeek;
  @override
  @JsonKey(name: 'day_of_month')
  int? get dayOfMonth;
  @override
  List<String> get modules;
  @override
  @JsonKey(name: 'include_attachments')
  bool get includeAttachments;
  @override
  @JsonKey(name: 'retention_count')
  int get retentionCount;
  @override
  List<Map<String, dynamic>> get destinations;

  /// Create a copy of BackupScheduleInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BackupScheduleInputImplCopyWith<_$BackupScheduleInputImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AppModule _$AppModuleFromJson(Map<String, dynamic> json) {
  return _AppModule.fromJson(json);
}

/// @nodoc
mixin _$AppModule {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get icon => throw _privateConstructorUsedError;
  String get version => throw _privateConstructorUsedError;
  bool get critical => throw _privateConstructorUsedError;
  bool get enabled => throw _privateConstructorUsedError;
  bool get allowed => throw _privateConstructorUsedError;
  bool get warning => throw _privateConstructorUsedError;

  /// Serializes this AppModule to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AppModule
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AppModuleCopyWith<AppModule> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AppModuleCopyWith<$Res> {
  factory $AppModuleCopyWith(AppModule value, $Res Function(AppModule) then) =
      _$AppModuleCopyWithImpl<$Res, AppModule>;
  @useResult
  $Res call({
    String id,
    String name,
    String description,
    String icon,
    String version,
    bool critical,
    bool enabled,
    bool allowed,
    bool warning,
  });
}

/// @nodoc
class _$AppModuleCopyWithImpl<$Res, $Val extends AppModule>
    implements $AppModuleCopyWith<$Res> {
  _$AppModuleCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AppModule
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? icon = null,
    Object? version = null,
    Object? critical = null,
    Object? enabled = null,
    Object? allowed = null,
    Object? warning = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            icon: null == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as String,
            version: null == version
                ? _value.version
                : version // ignore: cast_nullable_to_non_nullable
                      as String,
            critical: null == critical
                ? _value.critical
                : critical // ignore: cast_nullable_to_non_nullable
                      as bool,
            enabled: null == enabled
                ? _value.enabled
                : enabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            allowed: null == allowed
                ? _value.allowed
                : allowed // ignore: cast_nullable_to_non_nullable
                      as bool,
            warning: null == warning
                ? _value.warning
                : warning // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AppModuleImplCopyWith<$Res>
    implements $AppModuleCopyWith<$Res> {
  factory _$$AppModuleImplCopyWith(
    _$AppModuleImpl value,
    $Res Function(_$AppModuleImpl) then,
  ) = __$$AppModuleImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String description,
    String icon,
    String version,
    bool critical,
    bool enabled,
    bool allowed,
    bool warning,
  });
}

/// @nodoc
class __$$AppModuleImplCopyWithImpl<$Res>
    extends _$AppModuleCopyWithImpl<$Res, _$AppModuleImpl>
    implements _$$AppModuleImplCopyWith<$Res> {
  __$$AppModuleImplCopyWithImpl(
    _$AppModuleImpl _value,
    $Res Function(_$AppModuleImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AppModule
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? icon = null,
    Object? version = null,
    Object? critical = null,
    Object? enabled = null,
    Object? allowed = null,
    Object? warning = null,
  }) {
    return _then(
      _$AppModuleImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        icon: null == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as String,
        version: null == version
            ? _value.version
            : version // ignore: cast_nullable_to_non_nullable
                  as String,
        critical: null == critical
            ? _value.critical
            : critical // ignore: cast_nullable_to_non_nullable
                  as bool,
        enabled: null == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        allowed: null == allowed
            ? _value.allowed
            : allowed // ignore: cast_nullable_to_non_nullable
                  as bool,
        warning: null == warning
            ? _value.warning
            : warning // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AppModuleImpl implements _AppModule {
  const _$AppModuleImpl({
    required this.id,
    required this.name,
    this.description = '',
    this.icon = '',
    this.version = '',
    this.critical = false,
    this.enabled = false,
    this.allowed = true,
    this.warning = false,
  });

  factory _$AppModuleImpl.fromJson(Map<String, dynamic> json) =>
      _$$AppModuleImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey()
  final String icon;
  @override
  @JsonKey()
  final String version;
  @override
  @JsonKey()
  final bool critical;
  @override
  @JsonKey()
  final bool enabled;
  @override
  @JsonKey()
  final bool allowed;
  @override
  @JsonKey()
  final bool warning;

  @override
  String toString() {
    return 'AppModule(id: $id, name: $name, description: $description, icon: $icon, version: $version, critical: $critical, enabled: $enabled, allowed: $allowed, warning: $warning)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AppModuleImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.version, version) || other.version == version) &&
            (identical(other.critical, critical) ||
                other.critical == critical) &&
            (identical(other.enabled, enabled) || other.enabled == enabled) &&
            (identical(other.allowed, allowed) || other.allowed == allowed) &&
            (identical(other.warning, warning) || other.warning == warning));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    description,
    icon,
    version,
    critical,
    enabled,
    allowed,
    warning,
  );

  /// Create a copy of AppModule
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AppModuleImplCopyWith<_$AppModuleImpl> get copyWith =>
      __$$AppModuleImplCopyWithImpl<_$AppModuleImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AppModuleImplToJson(this);
  }
}

abstract class _AppModule implements AppModule {
  const factory _AppModule({
    required final String id,
    required final String name,
    final String description,
    final String icon,
    final String version,
    final bool critical,
    final bool enabled,
    final bool allowed,
    final bool warning,
  }) = _$AppModuleImpl;

  factory _AppModule.fromJson(Map<String, dynamic> json) =
      _$AppModuleImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get description;
  @override
  String get icon;
  @override
  String get version;
  @override
  bool get critical;
  @override
  bool get enabled;
  @override
  bool get allowed;
  @override
  bool get warning;

  /// Create a copy of AppModule
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AppModuleImplCopyWith<_$AppModuleImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MemberDetail _$MemberDetailFromJson(Map<String, dynamic> json) {
  return _MemberDetail.fromJson(json);
}

/// @nodoc
mixin _$MemberDetail {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String get userName => throw _privateConstructorUsedError;
  String get userEmail => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;
  String get groupName => throw _privateConstructorUsedError;
  String get roleId => throw _privateConstructorUsedError;
  String get roleName => throw _privateConstructorUsedError;
  DateTime get joinedAt => throw _privateConstructorUsedError;
  bool get has2fa => throw _privateConstructorUsedError;
  bool get isSuperuser => throw _privateConstructorUsedError;
  bool get isBlocked => throw _privateConstructorUsedError;

  /// Serializes this MemberDetail to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MemberDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MemberDetailCopyWith<MemberDetail> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MemberDetailCopyWith<$Res> {
  factory $MemberDetailCopyWith(
    MemberDetail value,
    $Res Function(MemberDetail) then,
  ) = _$MemberDetailCopyWithImpl<$Res, MemberDetail>;
  @useResult
  $Res call({
    String id,
    String userId,
    String userName,
    String userEmail,
    String groupId,
    String groupName,
    String roleId,
    String roleName,
    DateTime joinedAt,
    bool has2fa,
    bool isSuperuser,
    bool isBlocked,
  });
}

/// @nodoc
class _$MemberDetailCopyWithImpl<$Res, $Val extends MemberDetail>
    implements $MemberDetailCopyWith<$Res> {
  _$MemberDetailCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MemberDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? userName = null,
    Object? userEmail = null,
    Object? groupId = null,
    Object? groupName = null,
    Object? roleId = null,
    Object? roleName = null,
    Object? joinedAt = null,
    Object? has2fa = null,
    Object? isSuperuser = null,
    Object? isBlocked = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            userName: null == userName
                ? _value.userName
                : userName // ignore: cast_nullable_to_non_nullable
                      as String,
            userEmail: null == userEmail
                ? _value.userEmail
                : userEmail // ignore: cast_nullable_to_non_nullable
                      as String,
            groupId: null == groupId
                ? _value.groupId
                : groupId // ignore: cast_nullable_to_non_nullable
                      as String,
            groupName: null == groupName
                ? _value.groupName
                : groupName // ignore: cast_nullable_to_non_nullable
                      as String,
            roleId: null == roleId
                ? _value.roleId
                : roleId // ignore: cast_nullable_to_non_nullable
                      as String,
            roleName: null == roleName
                ? _value.roleName
                : roleName // ignore: cast_nullable_to_non_nullable
                      as String,
            joinedAt: null == joinedAt
                ? _value.joinedAt
                : joinedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            has2fa: null == has2fa
                ? _value.has2fa
                : has2fa // ignore: cast_nullable_to_non_nullable
                      as bool,
            isSuperuser: null == isSuperuser
                ? _value.isSuperuser
                : isSuperuser // ignore: cast_nullable_to_non_nullable
                      as bool,
            isBlocked: null == isBlocked
                ? _value.isBlocked
                : isBlocked // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MemberDetailImplCopyWith<$Res>
    implements $MemberDetailCopyWith<$Res> {
  factory _$$MemberDetailImplCopyWith(
    _$MemberDetailImpl value,
    $Res Function(_$MemberDetailImpl) then,
  ) = __$$MemberDetailImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String userId,
    String userName,
    String userEmail,
    String groupId,
    String groupName,
    String roleId,
    String roleName,
    DateTime joinedAt,
    bool has2fa,
    bool isSuperuser,
    bool isBlocked,
  });
}

/// @nodoc
class __$$MemberDetailImplCopyWithImpl<$Res>
    extends _$MemberDetailCopyWithImpl<$Res, _$MemberDetailImpl>
    implements _$$MemberDetailImplCopyWith<$Res> {
  __$$MemberDetailImplCopyWithImpl(
    _$MemberDetailImpl _value,
    $Res Function(_$MemberDetailImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MemberDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? userName = null,
    Object? userEmail = null,
    Object? groupId = null,
    Object? groupName = null,
    Object? roleId = null,
    Object? roleName = null,
    Object? joinedAt = null,
    Object? has2fa = null,
    Object? isSuperuser = null,
    Object? isBlocked = null,
  }) {
    return _then(
      _$MemberDetailImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        userName: null == userName
            ? _value.userName
            : userName // ignore: cast_nullable_to_non_nullable
                  as String,
        userEmail: null == userEmail
            ? _value.userEmail
            : userEmail // ignore: cast_nullable_to_non_nullable
                  as String,
        groupId: null == groupId
            ? _value.groupId
            : groupId // ignore: cast_nullable_to_non_nullable
                  as String,
        groupName: null == groupName
            ? _value.groupName
            : groupName // ignore: cast_nullable_to_non_nullable
                  as String,
        roleId: null == roleId
            ? _value.roleId
            : roleId // ignore: cast_nullable_to_non_nullable
                  as String,
        roleName: null == roleName
            ? _value.roleName
            : roleName // ignore: cast_nullable_to_non_nullable
                  as String,
        joinedAt: null == joinedAt
            ? _value.joinedAt
            : joinedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        has2fa: null == has2fa
            ? _value.has2fa
            : has2fa // ignore: cast_nullable_to_non_nullable
                  as bool,
        isSuperuser: null == isSuperuser
            ? _value.isSuperuser
            : isSuperuser // ignore: cast_nullable_to_non_nullable
                  as bool,
        isBlocked: null == isBlocked
            ? _value.isBlocked
            : isBlocked // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MemberDetailImpl implements _MemberDetail {
  const _$MemberDetailImpl({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userEmail,
    required this.groupId,
    required this.groupName,
    required this.roleId,
    required this.roleName,
    required this.joinedAt,
    this.has2fa = false,
    this.isSuperuser = false,
    this.isBlocked = false,
  });

  factory _$MemberDetailImpl.fromJson(Map<String, dynamic> json) =>
      _$$MemberDetailImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final String userName;
  @override
  final String userEmail;
  @override
  final String groupId;
  @override
  final String groupName;
  @override
  final String roleId;
  @override
  final String roleName;
  @override
  final DateTime joinedAt;
  @override
  @JsonKey()
  final bool has2fa;
  @override
  @JsonKey()
  final bool isSuperuser;
  @override
  @JsonKey()
  final bool isBlocked;

  @override
  String toString() {
    return 'MemberDetail(id: $id, userId: $userId, userName: $userName, userEmail: $userEmail, groupId: $groupId, groupName: $groupName, roleId: $roleId, roleName: $roleName, joinedAt: $joinedAt, has2fa: $has2fa, isSuperuser: $isSuperuser, isBlocked: $isBlocked)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MemberDetailImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.userEmail, userEmail) ||
                other.userEmail == userEmail) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.groupName, groupName) ||
                other.groupName == groupName) &&
            (identical(other.roleId, roleId) || other.roleId == roleId) &&
            (identical(other.roleName, roleName) ||
                other.roleName == roleName) &&
            (identical(other.joinedAt, joinedAt) ||
                other.joinedAt == joinedAt) &&
            (identical(other.has2fa, has2fa) || other.has2fa == has2fa) &&
            (identical(other.isSuperuser, isSuperuser) ||
                other.isSuperuser == isSuperuser) &&
            (identical(other.isBlocked, isBlocked) ||
                other.isBlocked == isBlocked));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    userId,
    userName,
    userEmail,
    groupId,
    groupName,
    roleId,
    roleName,
    joinedAt,
    has2fa,
    isSuperuser,
    isBlocked,
  );

  /// Create a copy of MemberDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MemberDetailImplCopyWith<_$MemberDetailImpl> get copyWith =>
      __$$MemberDetailImplCopyWithImpl<_$MemberDetailImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MemberDetailImplToJson(this);
  }
}

abstract class _MemberDetail implements MemberDetail {
  const factory _MemberDetail({
    required final String id,
    required final String userId,
    required final String userName,
    required final String userEmail,
    required final String groupId,
    required final String groupName,
    required final String roleId,
    required final String roleName,
    required final DateTime joinedAt,
    final bool has2fa,
    final bool isSuperuser,
    final bool isBlocked,
  }) = _$MemberDetailImpl;

  factory _MemberDetail.fromJson(Map<String, dynamic> json) =
      _$MemberDetailImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  String get userName;
  @override
  String get userEmail;
  @override
  String get groupId;
  @override
  String get groupName;
  @override
  String get roleId;
  @override
  String get roleName;
  @override
  DateTime get joinedAt;
  @override
  bool get has2fa;
  @override
  bool get isSuperuser;
  @override
  bool get isBlocked;

  /// Create a copy of MemberDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MemberDetailImplCopyWith<_$MemberDetailImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
