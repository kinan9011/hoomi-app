// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

UserUpdateRequest _$UserUpdateRequestFromJson(Map<String, dynamic> json) {
  return _UserUpdateRequest.fromJson(json);
}

/// @nodoc
mixin _$UserUpdateRequest {
  String get name => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;

  /// Serializes this UserUpdateRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserUpdateRequestCopyWith<UserUpdateRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserUpdateRequestCopyWith<$Res> {
  factory $UserUpdateRequestCopyWith(
    UserUpdateRequest value,
    $Res Function(UserUpdateRequest) then,
  ) = _$UserUpdateRequestCopyWithImpl<$Res, UserUpdateRequest>;
  @useResult
  $Res call({String name, String email});
}

/// @nodoc
class _$UserUpdateRequestCopyWithImpl<$Res, $Val extends UserUpdateRequest>
    implements $UserUpdateRequestCopyWith<$Res> {
  _$UserUpdateRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? email = null}) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            email: null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UserUpdateRequestImplCopyWith<$Res>
    implements $UserUpdateRequestCopyWith<$Res> {
  factory _$$UserUpdateRequestImplCopyWith(
    _$UserUpdateRequestImpl value,
    $Res Function(_$UserUpdateRequestImpl) then,
  ) = __$$UserUpdateRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, String email});
}

/// @nodoc
class __$$UserUpdateRequestImplCopyWithImpl<$Res>
    extends _$UserUpdateRequestCopyWithImpl<$Res, _$UserUpdateRequestImpl>
    implements _$$UserUpdateRequestImplCopyWith<$Res> {
  __$$UserUpdateRequestImplCopyWithImpl(
    _$UserUpdateRequestImpl _value,
    $Res Function(_$UserUpdateRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UserUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? email = null}) {
    return _then(
      _$UserUpdateRequestImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UserUpdateRequestImpl implements _UserUpdateRequest {
  const _$UserUpdateRequestImpl({required this.name, required this.email});

  factory _$UserUpdateRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserUpdateRequestImplFromJson(json);

  @override
  final String name;
  @override
  final String email;

  @override
  String toString() {
    return 'UserUpdateRequest(name: $name, email: $email)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserUpdateRequestImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.email, email) || other.email == email));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, email);

  /// Create a copy of UserUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserUpdateRequestImplCopyWith<_$UserUpdateRequestImpl> get copyWith =>
      __$$UserUpdateRequestImplCopyWithImpl<_$UserUpdateRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$UserUpdateRequestImplToJson(this);
  }
}

abstract class _UserUpdateRequest implements UserUpdateRequest {
  const factory _UserUpdateRequest({
    required final String name,
    required final String email,
  }) = _$UserUpdateRequestImpl;

  factory _UserUpdateRequest.fromJson(Map<String, dynamic> json) =
      _$UserUpdateRequestImpl.fromJson;

  @override
  String get name;
  @override
  String get email;

  /// Create a copy of UserUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserUpdateRequestImplCopyWith<_$UserUpdateRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

GroupInfo _$GroupInfoFromJson(Map<String, dynamic> json) {
  return _GroupInfo.fromJson(json);
}

/// @nodoc
mixin _$GroupInfo {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  int get warrantyAlertDays => throw _privateConstructorUsedError;

  /// Serializes this GroupInfo to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GroupInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GroupInfoCopyWith<GroupInfo> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GroupInfoCopyWith<$Res> {
  factory $GroupInfoCopyWith(GroupInfo value, $Res Function(GroupInfo) then) =
      _$GroupInfoCopyWithImpl<$Res, GroupInfo>;
  @useResult
  $Res call({String id, String name, String currency, int warrantyAlertDays});
}

/// @nodoc
class _$GroupInfoCopyWithImpl<$Res, $Val extends GroupInfo>
    implements $GroupInfoCopyWith<$Res> {
  _$GroupInfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GroupInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? currency = null,
    Object? warrantyAlertDays = null,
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
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            warrantyAlertDays: null == warrantyAlertDays
                ? _value.warrantyAlertDays
                : warrantyAlertDays // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$GroupInfoImplCopyWith<$Res>
    implements $GroupInfoCopyWith<$Res> {
  factory _$$GroupInfoImplCopyWith(
    _$GroupInfoImpl value,
    $Res Function(_$GroupInfoImpl) then,
  ) = __$$GroupInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name, String currency, int warrantyAlertDays});
}

/// @nodoc
class __$$GroupInfoImplCopyWithImpl<$Res>
    extends _$GroupInfoCopyWithImpl<$Res, _$GroupInfoImpl>
    implements _$$GroupInfoImplCopyWith<$Res> {
  __$$GroupInfoImplCopyWithImpl(
    _$GroupInfoImpl _value,
    $Res Function(_$GroupInfoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GroupInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? currency = null,
    Object? warrantyAlertDays = null,
  }) {
    return _then(
      _$GroupInfoImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        warrantyAlertDays: null == warrantyAlertDays
            ? _value.warrantyAlertDays
            : warrantyAlertDays // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$GroupInfoImpl implements _GroupInfo {
  const _$GroupInfoImpl({
    required this.id,
    required this.name,
    required this.currency,
    required this.warrantyAlertDays,
  });

  factory _$GroupInfoImpl.fromJson(Map<String, dynamic> json) =>
      _$$GroupInfoImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String currency;
  @override
  final int warrantyAlertDays;

  @override
  String toString() {
    return 'GroupInfo(id: $id, name: $name, currency: $currency, warrantyAlertDays: $warrantyAlertDays)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GroupInfoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.warrantyAlertDays, warrantyAlertDays) ||
                other.warrantyAlertDays == warrantyAlertDays));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, currency, warrantyAlertDays);

  /// Create a copy of GroupInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GroupInfoImplCopyWith<_$GroupInfoImpl> get copyWith =>
      __$$GroupInfoImplCopyWithImpl<_$GroupInfoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GroupInfoImplToJson(this);
  }
}

abstract class _GroupInfo implements GroupInfo {
  const factory _GroupInfo({
    required final String id,
    required final String name,
    required final String currency,
    required final int warrantyAlertDays,
  }) = _$GroupInfoImpl;

  factory _GroupInfo.fromJson(Map<String, dynamic> json) =
      _$GroupInfoImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get currency;
  @override
  int get warrantyAlertDays;

  /// Create a copy of GroupInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GroupInfoImplCopyWith<_$GroupInfoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

GroupMember _$GroupMemberFromJson(Map<String, dynamic> json) {
  return _GroupMember.fromJson(json);
}

/// @nodoc
mixin _$GroupMember {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get role => throw _privateConstructorUsedError;
  DateTime get joinedAt => throw _privateConstructorUsedError;

  /// Serializes this GroupMember to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GroupMember
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GroupMemberCopyWith<GroupMember> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GroupMemberCopyWith<$Res> {
  factory $GroupMemberCopyWith(
    GroupMember value,
    $Res Function(GroupMember) then,
  ) = _$GroupMemberCopyWithImpl<$Res, GroupMember>;
  @useResult
  $Res call({
    String id,
    String name,
    String email,
    String role,
    DateTime joinedAt,
  });
}

/// @nodoc
class _$GroupMemberCopyWithImpl<$Res, $Val extends GroupMember>
    implements $GroupMemberCopyWith<$Res> {
  _$GroupMemberCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GroupMember
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? email = null,
    Object? role = null,
    Object? joinedAt = null,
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
            role: null == role
                ? _value.role
                : role // ignore: cast_nullable_to_non_nullable
                      as String,
            joinedAt: null == joinedAt
                ? _value.joinedAt
                : joinedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$GroupMemberImplCopyWith<$Res>
    implements $GroupMemberCopyWith<$Res> {
  factory _$$GroupMemberImplCopyWith(
    _$GroupMemberImpl value,
    $Res Function(_$GroupMemberImpl) then,
  ) = __$$GroupMemberImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String email,
    String role,
    DateTime joinedAt,
  });
}

/// @nodoc
class __$$GroupMemberImplCopyWithImpl<$Res>
    extends _$GroupMemberCopyWithImpl<$Res, _$GroupMemberImpl>
    implements _$$GroupMemberImplCopyWith<$Res> {
  __$$GroupMemberImplCopyWithImpl(
    _$GroupMemberImpl _value,
    $Res Function(_$GroupMemberImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GroupMember
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? email = null,
    Object? role = null,
    Object? joinedAt = null,
  }) {
    return _then(
      _$GroupMemberImpl(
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
        role: null == role
            ? _value.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String,
        joinedAt: null == joinedAt
            ? _value.joinedAt
            : joinedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$GroupMemberImpl implements _GroupMember {
  const _$GroupMemberImpl({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.joinedAt,
  });

  factory _$GroupMemberImpl.fromJson(Map<String, dynamic> json) =>
      _$$GroupMemberImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String email;
  @override
  final String role;
  @override
  final DateTime joinedAt;

  @override
  String toString() {
    return 'GroupMember(id: $id, name: $name, email: $email, role: $role, joinedAt: $joinedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GroupMemberImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.joinedAt, joinedAt) ||
                other.joinedAt == joinedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, email, role, joinedAt);

  /// Create a copy of GroupMember
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GroupMemberImplCopyWith<_$GroupMemberImpl> get copyWith =>
      __$$GroupMemberImplCopyWithImpl<_$GroupMemberImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GroupMemberImplToJson(this);
  }
}

abstract class _GroupMember implements GroupMember {
  const factory _GroupMember({
    required final String id,
    required final String name,
    required final String email,
    required final String role,
    required final DateTime joinedAt,
  }) = _$GroupMemberImpl;

  factory _GroupMember.fromJson(Map<String, dynamic> json) =
      _$GroupMemberImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get email;
  @override
  String get role;
  @override
  DateTime get joinedAt;

  /// Create a copy of GroupMember
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GroupMemberImplCopyWith<_$GroupMemberImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

GroupInvitation _$GroupInvitationFromJson(Map<String, dynamic> json) {
  return _GroupInvitation.fromJson(json);
}

/// @nodoc
mixin _$GroupInvitation {
  String get id => throw _privateConstructorUsedError;
  String get token => throw _privateConstructorUsedError;
  String get role => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get expiresAt => throw _privateConstructorUsedError;

  /// Serializes this GroupInvitation to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GroupInvitation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GroupInvitationCopyWith<GroupInvitation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GroupInvitationCopyWith<$Res> {
  factory $GroupInvitationCopyWith(
    GroupInvitation value,
    $Res Function(GroupInvitation) then,
  ) = _$GroupInvitationCopyWithImpl<$Res, GroupInvitation>;
  @useResult
  $Res call({
    String id,
    String token,
    String role,
    DateTime createdAt,
    DateTime? expiresAt,
  });
}

/// @nodoc
class _$GroupInvitationCopyWithImpl<$Res, $Val extends GroupInvitation>
    implements $GroupInvitationCopyWith<$Res> {
  _$GroupInvitationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GroupInvitation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? token = null,
    Object? role = null,
    Object? createdAt = null,
    Object? expiresAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            token: null == token
                ? _value.token
                : token // ignore: cast_nullable_to_non_nullable
                      as String,
            role: null == role
                ? _value.role
                : role // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            expiresAt: freezed == expiresAt
                ? _value.expiresAt
                : expiresAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$GroupInvitationImplCopyWith<$Res>
    implements $GroupInvitationCopyWith<$Res> {
  factory _$$GroupInvitationImplCopyWith(
    _$GroupInvitationImpl value,
    $Res Function(_$GroupInvitationImpl) then,
  ) = __$$GroupInvitationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String token,
    String role,
    DateTime createdAt,
    DateTime? expiresAt,
  });
}

/// @nodoc
class __$$GroupInvitationImplCopyWithImpl<$Res>
    extends _$GroupInvitationCopyWithImpl<$Res, _$GroupInvitationImpl>
    implements _$$GroupInvitationImplCopyWith<$Res> {
  __$$GroupInvitationImplCopyWithImpl(
    _$GroupInvitationImpl _value,
    $Res Function(_$GroupInvitationImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GroupInvitation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? token = null,
    Object? role = null,
    Object? createdAt = null,
    Object? expiresAt = freezed,
  }) {
    return _then(
      _$GroupInvitationImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        token: null == token
            ? _value.token
            : token // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _value.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        expiresAt: freezed == expiresAt
            ? _value.expiresAt
            : expiresAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$GroupInvitationImpl implements _GroupInvitation {
  const _$GroupInvitationImpl({
    required this.id,
    required this.token,
    required this.role,
    required this.createdAt,
    this.expiresAt,
  });

  factory _$GroupInvitationImpl.fromJson(Map<String, dynamic> json) =>
      _$$GroupInvitationImplFromJson(json);

  @override
  final String id;
  @override
  final String token;
  @override
  final String role;
  @override
  final DateTime createdAt;
  @override
  final DateTime? expiresAt;

  @override
  String toString() {
    return 'GroupInvitation(id: $id, token: $token, role: $role, createdAt: $createdAt, expiresAt: $expiresAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GroupInvitationImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, token, role, createdAt, expiresAt);

  /// Create a copy of GroupInvitation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GroupInvitationImplCopyWith<_$GroupInvitationImpl> get copyWith =>
      __$$GroupInvitationImplCopyWithImpl<_$GroupInvitationImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$GroupInvitationImplToJson(this);
  }
}

abstract class _GroupInvitation implements GroupInvitation {
  const factory _GroupInvitation({
    required final String id,
    required final String token,
    required final String role,
    required final DateTime createdAt,
    final DateTime? expiresAt,
  }) = _$GroupInvitationImpl;

  factory _GroupInvitation.fromJson(Map<String, dynamic> json) =
      _$GroupInvitationImpl.fromJson;

  @override
  String get id;
  @override
  String get token;
  @override
  String get role;
  @override
  DateTime get createdAt;
  @override
  DateTime? get expiresAt;

  /// Create a copy of GroupInvitation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GroupInvitationImplCopyWith<_$GroupInvitationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RolePermissionCategory _$RolePermissionCategoryFromJson(
  Map<String, dynamic> json,
) {
  return _RolePermissionCategory.fromJson(json);
}

/// @nodoc
mixin _$RolePermissionCategory {
  String get name => throw _privateConstructorUsedError;
  List<String> get permissions => throw _privateConstructorUsedError;

  /// Serializes this RolePermissionCategory to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RolePermissionCategory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RolePermissionCategoryCopyWith<RolePermissionCategory> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RolePermissionCategoryCopyWith<$Res> {
  factory $RolePermissionCategoryCopyWith(
    RolePermissionCategory value,
    $Res Function(RolePermissionCategory) then,
  ) = _$RolePermissionCategoryCopyWithImpl<$Res, RolePermissionCategory>;
  @useResult
  $Res call({String name, List<String> permissions});
}

/// @nodoc
class _$RolePermissionCategoryCopyWithImpl<
  $Res,
  $Val extends RolePermissionCategory
>
    implements $RolePermissionCategoryCopyWith<$Res> {
  _$RolePermissionCategoryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RolePermissionCategory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? permissions = null}) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            permissions: null == permissions
                ? _value.permissions
                : permissions // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RolePermissionCategoryImplCopyWith<$Res>
    implements $RolePermissionCategoryCopyWith<$Res> {
  factory _$$RolePermissionCategoryImplCopyWith(
    _$RolePermissionCategoryImpl value,
    $Res Function(_$RolePermissionCategoryImpl) then,
  ) = __$$RolePermissionCategoryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, List<String> permissions});
}

/// @nodoc
class __$$RolePermissionCategoryImplCopyWithImpl<$Res>
    extends
        _$RolePermissionCategoryCopyWithImpl<$Res, _$RolePermissionCategoryImpl>
    implements _$$RolePermissionCategoryImplCopyWith<$Res> {
  __$$RolePermissionCategoryImplCopyWithImpl(
    _$RolePermissionCategoryImpl _value,
    $Res Function(_$RolePermissionCategoryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RolePermissionCategory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? permissions = null}) {
    return _then(
      _$RolePermissionCategoryImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        permissions: null == permissions
            ? _value._permissions
            : permissions // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RolePermissionCategoryImpl implements _RolePermissionCategory {
  const _$RolePermissionCategoryImpl({
    required this.name,
    required final List<String> permissions,
  }) : _permissions = permissions;

  factory _$RolePermissionCategoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$RolePermissionCategoryImplFromJson(json);

  @override
  final String name;
  final List<String> _permissions;
  @override
  List<String> get permissions {
    if (_permissions is EqualUnmodifiableListView) return _permissions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_permissions);
  }

  @override
  String toString() {
    return 'RolePermissionCategory(name: $name, permissions: $permissions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RolePermissionCategoryImpl &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality().equals(
              other._permissions,
              _permissions,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    const DeepCollectionEquality().hash(_permissions),
  );

  /// Create a copy of RolePermissionCategory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RolePermissionCategoryImplCopyWith<_$RolePermissionCategoryImpl>
  get copyWith =>
      __$$RolePermissionCategoryImplCopyWithImpl<_$RolePermissionCategoryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$RolePermissionCategoryImplToJson(this);
  }
}

abstract class _RolePermissionCategory implements RolePermissionCategory {
  const factory _RolePermissionCategory({
    required final String name,
    required final List<String> permissions,
  }) = _$RolePermissionCategoryImpl;

  factory _RolePermissionCategory.fromJson(Map<String, dynamic> json) =
      _$RolePermissionCategoryImpl.fromJson;

  @override
  String get name;
  @override
  List<String> get permissions;

  /// Create a copy of RolePermissionCategory
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RolePermissionCategoryImplCopyWith<_$RolePermissionCategoryImpl>
  get copyWith => throw _privateConstructorUsedError;
}

GroupRole _$GroupRoleFromJson(Map<String, dynamic> json) {
  return _GroupRole.fromJson(json);
}

/// @nodoc
mixin _$GroupRole {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  List<String> get permissions => throw _privateConstructorUsedError;
  bool get isSystem => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;
  int get userCount => throw _privateConstructorUsedError;

  /// Serializes this GroupRole to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GroupRole
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GroupRoleCopyWith<GroupRole> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GroupRoleCopyWith<$Res> {
  factory $GroupRoleCopyWith(GroupRole value, $Res Function(GroupRole) then) =
      _$GroupRoleCopyWithImpl<$Res, GroupRole>;
  @useResult
  $Res call({
    String id,
    String name,
    String description,
    List<String> permissions,
    bool isSystem,
    String groupId,
    int userCount,
  });
}

/// @nodoc
class _$GroupRoleCopyWithImpl<$Res, $Val extends GroupRole>
    implements $GroupRoleCopyWith<$Res> {
  _$GroupRoleCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GroupRole
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? permissions = null,
    Object? isSystem = null,
    Object? groupId = null,
    Object? userCount = null,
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
            permissions: null == permissions
                ? _value.permissions
                : permissions // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            isSystem: null == isSystem
                ? _value.isSystem
                : isSystem // ignore: cast_nullable_to_non_nullable
                      as bool,
            groupId: null == groupId
                ? _value.groupId
                : groupId // ignore: cast_nullable_to_non_nullable
                      as String,
            userCount: null == userCount
                ? _value.userCount
                : userCount // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$GroupRoleImplCopyWith<$Res>
    implements $GroupRoleCopyWith<$Res> {
  factory _$$GroupRoleImplCopyWith(
    _$GroupRoleImpl value,
    $Res Function(_$GroupRoleImpl) then,
  ) = __$$GroupRoleImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String description,
    List<String> permissions,
    bool isSystem,
    String groupId,
    int userCount,
  });
}

/// @nodoc
class __$$GroupRoleImplCopyWithImpl<$Res>
    extends _$GroupRoleCopyWithImpl<$Res, _$GroupRoleImpl>
    implements _$$GroupRoleImplCopyWith<$Res> {
  __$$GroupRoleImplCopyWithImpl(
    _$GroupRoleImpl _value,
    $Res Function(_$GroupRoleImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GroupRole
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? permissions = null,
    Object? isSystem = null,
    Object? groupId = null,
    Object? userCount = null,
  }) {
    return _then(
      _$GroupRoleImpl(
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
        permissions: null == permissions
            ? _value._permissions
            : permissions // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        isSystem: null == isSystem
            ? _value.isSystem
            : isSystem // ignore: cast_nullable_to_non_nullable
                  as bool,
        groupId: null == groupId
            ? _value.groupId
            : groupId // ignore: cast_nullable_to_non_nullable
                  as String,
        userCount: null == userCount
            ? _value.userCount
            : userCount // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$GroupRoleImpl implements _GroupRole {
  const _$GroupRoleImpl({
    required this.id,
    required this.name,
    required this.description,
    required final List<String> permissions,
    required this.isSystem,
    required this.groupId,
    required this.userCount,
  }) : _permissions = permissions;

  factory _$GroupRoleImpl.fromJson(Map<String, dynamic> json) =>
      _$$GroupRoleImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String description;
  final List<String> _permissions;
  @override
  List<String> get permissions {
    if (_permissions is EqualUnmodifiableListView) return _permissions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_permissions);
  }

  @override
  final bool isSystem;
  @override
  final String groupId;
  @override
  final int userCount;

  @override
  String toString() {
    return 'GroupRole(id: $id, name: $name, description: $description, permissions: $permissions, isSystem: $isSystem, groupId: $groupId, userCount: $userCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GroupRoleImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality().equals(
              other._permissions,
              _permissions,
            ) &&
            (identical(other.isSystem, isSystem) ||
                other.isSystem == isSystem) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.userCount, userCount) ||
                other.userCount == userCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    description,
    const DeepCollectionEquality().hash(_permissions),
    isSystem,
    groupId,
    userCount,
  );

  /// Create a copy of GroupRole
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GroupRoleImplCopyWith<_$GroupRoleImpl> get copyWith =>
      __$$GroupRoleImplCopyWithImpl<_$GroupRoleImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GroupRoleImplToJson(this);
  }
}

abstract class _GroupRole implements GroupRole {
  const factory _GroupRole({
    required final String id,
    required final String name,
    required final String description,
    required final List<String> permissions,
    required final bool isSystem,
    required final String groupId,
    required final int userCount,
  }) = _$GroupRoleImpl;

  factory _GroupRole.fromJson(Map<String, dynamic> json) =
      _$GroupRoleImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get description;
  @override
  List<String> get permissions;
  @override
  bool get isSystem;
  @override
  String get groupId;
  @override
  int get userCount;

  /// Create a copy of GroupRole
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GroupRoleImplCopyWith<_$GroupRoleImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

GroupNotifier _$GroupNotifierFromJson(Map<String, dynamic> json) {
  return _GroupNotifier.fromJson(json);
}

/// @nodoc
mixin _$GroupNotifier {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  String get url => throw _privateConstructorUsedError;

  /// Serializes this GroupNotifier to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GroupNotifier
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GroupNotifierCopyWith<GroupNotifier> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GroupNotifierCopyWith<$Res> {
  factory $GroupNotifierCopyWith(
    GroupNotifier value,
    $Res Function(GroupNotifier) then,
  ) = _$GroupNotifierCopyWithImpl<$Res, GroupNotifier>;
  @useResult
  $Res call({
    String id,
    String userId,
    String groupId,
    DateTime createdAt,
    DateTime updatedAt,
    String name,
    bool isActive,
    String url,
  });
}

/// @nodoc
class _$GroupNotifierCopyWithImpl<$Res, $Val extends GroupNotifier>
    implements $GroupNotifierCopyWith<$Res> {
  _$GroupNotifierCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GroupNotifier
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? groupId = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? name = null,
    Object? isActive = null,
    Object? url = null,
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
            groupId: null == groupId
                ? _value.groupId
                : groupId // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            isActive: null == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool,
            url: null == url
                ? _value.url
                : url // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$GroupNotifierImplCopyWith<$Res>
    implements $GroupNotifierCopyWith<$Res> {
  factory _$$GroupNotifierImplCopyWith(
    _$GroupNotifierImpl value,
    $Res Function(_$GroupNotifierImpl) then,
  ) = __$$GroupNotifierImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String userId,
    String groupId,
    DateTime createdAt,
    DateTime updatedAt,
    String name,
    bool isActive,
    String url,
  });
}

/// @nodoc
class __$$GroupNotifierImplCopyWithImpl<$Res>
    extends _$GroupNotifierCopyWithImpl<$Res, _$GroupNotifierImpl>
    implements _$$GroupNotifierImplCopyWith<$Res> {
  __$$GroupNotifierImplCopyWithImpl(
    _$GroupNotifierImpl _value,
    $Res Function(_$GroupNotifierImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GroupNotifier
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? groupId = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? name = null,
    Object? isActive = null,
    Object? url = null,
  }) {
    return _then(
      _$GroupNotifierImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        groupId: null == groupId
            ? _value.groupId
            : groupId // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        url: null == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$GroupNotifierImpl implements _GroupNotifier {
  const _$GroupNotifierImpl({
    required this.id,
    required this.userId,
    required this.groupId,
    required this.createdAt,
    required this.updatedAt,
    required this.name,
    required this.isActive,
    required this.url,
  });

  factory _$GroupNotifierImpl.fromJson(Map<String, dynamic> json) =>
      _$$GroupNotifierImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final String groupId;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  final String name;
  @override
  final bool isActive;
  @override
  final String url;

  @override
  String toString() {
    return 'GroupNotifier(id: $id, userId: $userId, groupId: $groupId, createdAt: $createdAt, updatedAt: $updatedAt, name: $name, isActive: $isActive, url: $url)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GroupNotifierImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.url, url) || other.url == url));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    userId,
    groupId,
    createdAt,
    updatedAt,
    name,
    isActive,
    url,
  );

  /// Create a copy of GroupNotifier
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GroupNotifierImplCopyWith<_$GroupNotifierImpl> get copyWith =>
      __$$GroupNotifierImplCopyWithImpl<_$GroupNotifierImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GroupNotifierImplToJson(this);
  }
}

abstract class _GroupNotifier implements GroupNotifier {
  const factory _GroupNotifier({
    required final String id,
    required final String userId,
    required final String groupId,
    required final DateTime createdAt,
    required final DateTime updatedAt,
    required final String name,
    required final bool isActive,
    required final String url,
  }) = _$GroupNotifierImpl;

  factory _GroupNotifier.fromJson(Map<String, dynamic> json) =
      _$GroupNotifierImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  String get groupId;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;
  @override
  String get name;
  @override
  bool get isActive;
  @override
  String get url;

  /// Create a copy of GroupNotifier
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GroupNotifierImplCopyWith<_$GroupNotifierImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

GroupShare _$GroupShareFromJson(Map<String, dynamic> json) {
  return _GroupShare.fromJson(json);
}

/// @nodoc
mixin _$GroupShare {
  String get id => throw _privateConstructorUsedError;
  String get shareToken => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;
  DateTime? get expiresAt => throw _privateConstructorUsedError;
  String? get locationId => throw _privateConstructorUsedError;
  List<String> get tagIds => throw _privateConstructorUsedError;
  List<String> get itemIds => throw _privateConstructorUsedError;

  /// Serializes this GroupShare to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GroupShare
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GroupShareCopyWith<GroupShare> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GroupShareCopyWith<$Res> {
  factory $GroupShareCopyWith(
    GroupShare value,
    $Res Function(GroupShare) then,
  ) = _$GroupShareCopyWithImpl<$Res, GroupShare>;
  @useResult
  $Res call({
    String id,
    String shareToken,
    DateTime createdAt,
    String groupId,
    DateTime? expiresAt,
    String? locationId,
    List<String> tagIds,
    List<String> itemIds,
  });
}

/// @nodoc
class _$GroupShareCopyWithImpl<$Res, $Val extends GroupShare>
    implements $GroupShareCopyWith<$Res> {
  _$GroupShareCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GroupShare
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? shareToken = null,
    Object? createdAt = null,
    Object? groupId = null,
    Object? expiresAt = freezed,
    Object? locationId = freezed,
    Object? tagIds = null,
    Object? itemIds = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            shareToken: null == shareToken
                ? _value.shareToken
                : shareToken // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            groupId: null == groupId
                ? _value.groupId
                : groupId // ignore: cast_nullable_to_non_nullable
                      as String,
            expiresAt: freezed == expiresAt
                ? _value.expiresAt
                : expiresAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            locationId: freezed == locationId
                ? _value.locationId
                : locationId // ignore: cast_nullable_to_non_nullable
                      as String?,
            tagIds: null == tagIds
                ? _value.tagIds
                : tagIds // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            itemIds: null == itemIds
                ? _value.itemIds
                : itemIds // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$GroupShareImplCopyWith<$Res>
    implements $GroupShareCopyWith<$Res> {
  factory _$$GroupShareImplCopyWith(
    _$GroupShareImpl value,
    $Res Function(_$GroupShareImpl) then,
  ) = __$$GroupShareImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String shareToken,
    DateTime createdAt,
    String groupId,
    DateTime? expiresAt,
    String? locationId,
    List<String> tagIds,
    List<String> itemIds,
  });
}

/// @nodoc
class __$$GroupShareImplCopyWithImpl<$Res>
    extends _$GroupShareCopyWithImpl<$Res, _$GroupShareImpl>
    implements _$$GroupShareImplCopyWith<$Res> {
  __$$GroupShareImplCopyWithImpl(
    _$GroupShareImpl _value,
    $Res Function(_$GroupShareImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GroupShare
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? shareToken = null,
    Object? createdAt = null,
    Object? groupId = null,
    Object? expiresAt = freezed,
    Object? locationId = freezed,
    Object? tagIds = null,
    Object? itemIds = null,
  }) {
    return _then(
      _$GroupShareImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        shareToken: null == shareToken
            ? _value.shareToken
            : shareToken // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        groupId: null == groupId
            ? _value.groupId
            : groupId // ignore: cast_nullable_to_non_nullable
                  as String,
        expiresAt: freezed == expiresAt
            ? _value.expiresAt
            : expiresAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        locationId: freezed == locationId
            ? _value.locationId
            : locationId // ignore: cast_nullable_to_non_nullable
                  as String?,
        tagIds: null == tagIds
            ? _value._tagIds
            : tagIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        itemIds: null == itemIds
            ? _value._itemIds
            : itemIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$GroupShareImpl implements _GroupShare {
  const _$GroupShareImpl({
    required this.id,
    required this.shareToken,
    required this.createdAt,
    required this.groupId,
    this.expiresAt,
    this.locationId,
    final List<String> tagIds = const [],
    final List<String> itemIds = const [],
  }) : _tagIds = tagIds,
       _itemIds = itemIds;

  factory _$GroupShareImpl.fromJson(Map<String, dynamic> json) =>
      _$$GroupShareImplFromJson(json);

  @override
  final String id;
  @override
  final String shareToken;
  @override
  final DateTime createdAt;
  @override
  final String groupId;
  @override
  final DateTime? expiresAt;
  @override
  final String? locationId;
  final List<String> _tagIds;
  @override
  @JsonKey()
  List<String> get tagIds {
    if (_tagIds is EqualUnmodifiableListView) return _tagIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tagIds);
  }

  final List<String> _itemIds;
  @override
  @JsonKey()
  List<String> get itemIds {
    if (_itemIds is EqualUnmodifiableListView) return _itemIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_itemIds);
  }

  @override
  String toString() {
    return 'GroupShare(id: $id, shareToken: $shareToken, createdAt: $createdAt, groupId: $groupId, expiresAt: $expiresAt, locationId: $locationId, tagIds: $tagIds, itemIds: $itemIds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GroupShareImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.shareToken, shareToken) ||
                other.shareToken == shareToken) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            const DeepCollectionEquality().equals(other._tagIds, _tagIds) &&
            const DeepCollectionEquality().equals(other._itemIds, _itemIds));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    shareToken,
    createdAt,
    groupId,
    expiresAt,
    locationId,
    const DeepCollectionEquality().hash(_tagIds),
    const DeepCollectionEquality().hash(_itemIds),
  );

  /// Create a copy of GroupShare
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GroupShareImplCopyWith<_$GroupShareImpl> get copyWith =>
      __$$GroupShareImplCopyWithImpl<_$GroupShareImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GroupShareImplToJson(this);
  }
}

abstract class _GroupShare implements GroupShare {
  const factory _GroupShare({
    required final String id,
    required final String shareToken,
    required final DateTime createdAt,
    required final String groupId,
    final DateTime? expiresAt,
    final String? locationId,
    final List<String> tagIds,
    final List<String> itemIds,
  }) = _$GroupShareImpl;

  factory _GroupShare.fromJson(Map<String, dynamic> json) =
      _$GroupShareImpl.fromJson;

  @override
  String get id;
  @override
  String get shareToken;
  @override
  DateTime get createdAt;
  @override
  String get groupId;
  @override
  DateTime? get expiresAt;
  @override
  String? get locationId;
  @override
  List<String> get tagIds;
  @override
  List<String> get itemIds;

  /// Create a copy of GroupShare
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GroupShareImplCopyWith<_$GroupShareImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
