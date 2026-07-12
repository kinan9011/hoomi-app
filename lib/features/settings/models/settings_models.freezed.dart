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
    this.warrantyAlertDays = 0,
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
  @JsonKey()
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
    final int warrantyAlertDays,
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
  bool get isOwner => throw _privateConstructorUsedError;
  String? get role => throw _privateConstructorUsedError;
  DateTime? get joinedAt => throw _privateConstructorUsedError;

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
    bool isOwner,
    String? role,
    DateTime? joinedAt,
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
    Object? isOwner = null,
    Object? role = freezed,
    Object? joinedAt = freezed,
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
            isOwner: null == isOwner
                ? _value.isOwner
                : isOwner // ignore: cast_nullable_to_non_nullable
                      as bool,
            role: freezed == role
                ? _value.role
                : role // ignore: cast_nullable_to_non_nullable
                      as String?,
            joinedAt: freezed == joinedAt
                ? _value.joinedAt
                : joinedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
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
    bool isOwner,
    String? role,
    DateTime? joinedAt,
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
    Object? isOwner = null,
    Object? role = freezed,
    Object? joinedAt = freezed,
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
        isOwner: null == isOwner
            ? _value.isOwner
            : isOwner // ignore: cast_nullable_to_non_nullable
                  as bool,
        role: freezed == role
            ? _value.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String?,
        joinedAt: freezed == joinedAt
            ? _value.joinedAt
            : joinedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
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
    this.isOwner = false,
    this.role = null,
    this.joinedAt = null,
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
  @JsonKey()
  final bool isOwner;
  @override
  @JsonKey()
  final String? role;
  @override
  @JsonKey()
  final DateTime? joinedAt;

  @override
  String toString() {
    return 'GroupMember(id: $id, name: $name, email: $email, isOwner: $isOwner, role: $role, joinedAt: $joinedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GroupMemberImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.isOwner, isOwner) || other.isOwner == isOwner) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.joinedAt, joinedAt) ||
                other.joinedAt == joinedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, email, isOwner, role, joinedAt);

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
    final bool isOwner,
    final String? role,
    final DateTime? joinedAt,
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
  bool get isOwner;
  @override
  String? get role;
  @override
  DateTime? get joinedAt;

  /// Create a copy of GroupMember
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GroupMemberImplCopyWith<_$GroupMemberImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

GroupStorageInfo _$GroupStorageInfoFromJson(Map<String, dynamic> json) {
  return _GroupStorageInfo.fromJson(json);
}

/// @nodoc
mixin _$GroupStorageInfo {
  int get usedBytes => throw _privateConstructorUsedError;
  int get limitBytes => throw _privateConstructorUsedError;
  double get percentUsed => throw _privateConstructorUsedError;

  /// Serializes this GroupStorageInfo to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GroupStorageInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GroupStorageInfoCopyWith<GroupStorageInfo> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GroupStorageInfoCopyWith<$Res> {
  factory $GroupStorageInfoCopyWith(
    GroupStorageInfo value,
    $Res Function(GroupStorageInfo) then,
  ) = _$GroupStorageInfoCopyWithImpl<$Res, GroupStorageInfo>;
  @useResult
  $Res call({int usedBytes, int limitBytes, double percentUsed});
}

/// @nodoc
class _$GroupStorageInfoCopyWithImpl<$Res, $Val extends GroupStorageInfo>
    implements $GroupStorageInfoCopyWith<$Res> {
  _$GroupStorageInfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GroupStorageInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? usedBytes = null,
    Object? limitBytes = null,
    Object? percentUsed = null,
  }) {
    return _then(
      _value.copyWith(
            usedBytes: null == usedBytes
                ? _value.usedBytes
                : usedBytes // ignore: cast_nullable_to_non_nullable
                      as int,
            limitBytes: null == limitBytes
                ? _value.limitBytes
                : limitBytes // ignore: cast_nullable_to_non_nullable
                      as int,
            percentUsed: null == percentUsed
                ? _value.percentUsed
                : percentUsed // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$GroupStorageInfoImplCopyWith<$Res>
    implements $GroupStorageInfoCopyWith<$Res> {
  factory _$$GroupStorageInfoImplCopyWith(
    _$GroupStorageInfoImpl value,
    $Res Function(_$GroupStorageInfoImpl) then,
  ) = __$$GroupStorageInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int usedBytes, int limitBytes, double percentUsed});
}

/// @nodoc
class __$$GroupStorageInfoImplCopyWithImpl<$Res>
    extends _$GroupStorageInfoCopyWithImpl<$Res, _$GroupStorageInfoImpl>
    implements _$$GroupStorageInfoImplCopyWith<$Res> {
  __$$GroupStorageInfoImplCopyWithImpl(
    _$GroupStorageInfoImpl _value,
    $Res Function(_$GroupStorageInfoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GroupStorageInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? usedBytes = null,
    Object? limitBytes = null,
    Object? percentUsed = null,
  }) {
    return _then(
      _$GroupStorageInfoImpl(
        usedBytes: null == usedBytes
            ? _value.usedBytes
            : usedBytes // ignore: cast_nullable_to_non_nullable
                  as int,
        limitBytes: null == limitBytes
            ? _value.limitBytes
            : limitBytes // ignore: cast_nullable_to_non_nullable
                  as int,
        percentUsed: null == percentUsed
            ? _value.percentUsed
            : percentUsed // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$GroupStorageInfoImpl implements _GroupStorageInfo {
  const _$GroupStorageInfoImpl({
    required this.usedBytes,
    required this.limitBytes,
    required this.percentUsed,
  });

  factory _$GroupStorageInfoImpl.fromJson(Map<String, dynamic> json) =>
      _$$GroupStorageInfoImplFromJson(json);

  @override
  final int usedBytes;
  @override
  final int limitBytes;
  @override
  final double percentUsed;

  @override
  String toString() {
    return 'GroupStorageInfo(usedBytes: $usedBytes, limitBytes: $limitBytes, percentUsed: $percentUsed)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GroupStorageInfoImpl &&
            (identical(other.usedBytes, usedBytes) ||
                other.usedBytes == usedBytes) &&
            (identical(other.limitBytes, limitBytes) ||
                other.limitBytes == limitBytes) &&
            (identical(other.percentUsed, percentUsed) ||
                other.percentUsed == percentUsed));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, usedBytes, limitBytes, percentUsed);

  /// Create a copy of GroupStorageInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GroupStorageInfoImplCopyWith<_$GroupStorageInfoImpl> get copyWith =>
      __$$GroupStorageInfoImplCopyWithImpl<_$GroupStorageInfoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$GroupStorageInfoImplToJson(this);
  }
}

abstract class _GroupStorageInfo implements GroupStorageInfo {
  const factory _GroupStorageInfo({
    required final int usedBytes,
    required final int limitBytes,
    required final double percentUsed,
  }) = _$GroupStorageInfoImpl;

  factory _GroupStorageInfo.fromJson(Map<String, dynamic> json) =
      _$GroupStorageInfoImpl.fromJson;

  @override
  int get usedBytes;
  @override
  int get limitBytes;
  @override
  double get percentUsed;

  /// Create a copy of GroupStorageInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GroupStorageInfoImplCopyWith<_$GroupStorageInfoImpl> get copyWith =>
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

NotificationLogEntry _$NotificationLogEntryFromJson(Map<String, dynamic> json) {
  return _NotificationLogEntry.fromJson(json);
}

/// @nodoc
mixin _$NotificationLogEntry {
  String get id => throw _privateConstructorUsedError;
  String get eventTopic => throw _privateConstructorUsedError;
  String get moduleId => throw _privateConstructorUsedError;
  String get notifierId => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;
  String get sentAt => throw _privateConstructorUsedError;

  /// Serializes this NotificationLogEntry to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NotificationLogEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NotificationLogEntryCopyWith<NotificationLogEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NotificationLogEntryCopyWith<$Res> {
  factory $NotificationLogEntryCopyWith(
    NotificationLogEntry value,
    $Res Function(NotificationLogEntry) then,
  ) = _$NotificationLogEntryCopyWithImpl<$Res, NotificationLogEntry>;
  @useResult
  $Res call({
    String id,
    String eventTopic,
    String moduleId,
    String notifierId,
    String status,
    String? errorMessage,
    String sentAt,
  });
}

/// @nodoc
class _$NotificationLogEntryCopyWithImpl<
  $Res,
  $Val extends NotificationLogEntry
>
    implements $NotificationLogEntryCopyWith<$Res> {
  _$NotificationLogEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NotificationLogEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? eventTopic = null,
    Object? moduleId = null,
    Object? notifierId = null,
    Object? status = null,
    Object? errorMessage = freezed,
    Object? sentAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            eventTopic: null == eventTopic
                ? _value.eventTopic
                : eventTopic // ignore: cast_nullable_to_non_nullable
                      as String,
            moduleId: null == moduleId
                ? _value.moduleId
                : moduleId // ignore: cast_nullable_to_non_nullable
                      as String,
            notifierId: null == notifierId
                ? _value.notifierId
                : notifierId // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            errorMessage: freezed == errorMessage
                ? _value.errorMessage
                : errorMessage // ignore: cast_nullable_to_non_nullable
                      as String?,
            sentAt: null == sentAt
                ? _value.sentAt
                : sentAt // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$NotificationLogEntryImplCopyWith<$Res>
    implements $NotificationLogEntryCopyWith<$Res> {
  factory _$$NotificationLogEntryImplCopyWith(
    _$NotificationLogEntryImpl value,
    $Res Function(_$NotificationLogEntryImpl) then,
  ) = __$$NotificationLogEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String eventTopic,
    String moduleId,
    String notifierId,
    String status,
    String? errorMessage,
    String sentAt,
  });
}

/// @nodoc
class __$$NotificationLogEntryImplCopyWithImpl<$Res>
    extends _$NotificationLogEntryCopyWithImpl<$Res, _$NotificationLogEntryImpl>
    implements _$$NotificationLogEntryImplCopyWith<$Res> {
  __$$NotificationLogEntryImplCopyWithImpl(
    _$NotificationLogEntryImpl _value,
    $Res Function(_$NotificationLogEntryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NotificationLogEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? eventTopic = null,
    Object? moduleId = null,
    Object? notifierId = null,
    Object? status = null,
    Object? errorMessage = freezed,
    Object? sentAt = null,
  }) {
    return _then(
      _$NotificationLogEntryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        eventTopic: null == eventTopic
            ? _value.eventTopic
            : eventTopic // ignore: cast_nullable_to_non_nullable
                  as String,
        moduleId: null == moduleId
            ? _value.moduleId
            : moduleId // ignore: cast_nullable_to_non_nullable
                  as String,
        notifierId: null == notifierId
            ? _value.notifierId
            : notifierId // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        errorMessage: freezed == errorMessage
            ? _value.errorMessage
            : errorMessage // ignore: cast_nullable_to_non_nullable
                  as String?,
        sentAt: null == sentAt
            ? _value.sentAt
            : sentAt // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$NotificationLogEntryImpl implements _NotificationLogEntry {
  const _$NotificationLogEntryImpl({
    required this.id,
    required this.eventTopic,
    required this.moduleId,
    required this.notifierId,
    required this.status,
    this.errorMessage,
    required this.sentAt,
  });

  factory _$NotificationLogEntryImpl.fromJson(Map<String, dynamic> json) =>
      _$$NotificationLogEntryImplFromJson(json);

  @override
  final String id;
  @override
  final String eventTopic;
  @override
  final String moduleId;
  @override
  final String notifierId;
  @override
  final String status;
  @override
  final String? errorMessage;
  @override
  final String sentAt;

  @override
  String toString() {
    return 'NotificationLogEntry(id: $id, eventTopic: $eventTopic, moduleId: $moduleId, notifierId: $notifierId, status: $status, errorMessage: $errorMessage, sentAt: $sentAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NotificationLogEntryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.eventTopic, eventTopic) ||
                other.eventTopic == eventTopic) &&
            (identical(other.moduleId, moduleId) ||
                other.moduleId == moduleId) &&
            (identical(other.notifierId, notifierId) ||
                other.notifierId == notifierId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.sentAt, sentAt) || other.sentAt == sentAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    eventTopic,
    moduleId,
    notifierId,
    status,
    errorMessage,
    sentAt,
  );

  /// Create a copy of NotificationLogEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NotificationLogEntryImplCopyWith<_$NotificationLogEntryImpl>
  get copyWith =>
      __$$NotificationLogEntryImplCopyWithImpl<_$NotificationLogEntryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$NotificationLogEntryImplToJson(this);
  }
}

abstract class _NotificationLogEntry implements NotificationLogEntry {
  const factory _NotificationLogEntry({
    required final String id,
    required final String eventTopic,
    required final String moduleId,
    required final String notifierId,
    required final String status,
    final String? errorMessage,
    required final String sentAt,
  }) = _$NotificationLogEntryImpl;

  factory _NotificationLogEntry.fromJson(Map<String, dynamic> json) =
      _$NotificationLogEntryImpl.fromJson;

  @override
  String get id;
  @override
  String get eventTopic;
  @override
  String get moduleId;
  @override
  String get notifierId;
  @override
  String get status;
  @override
  String? get errorMessage;
  @override
  String get sentAt;

  /// Create a copy of NotificationLogEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NotificationLogEntryImplCopyWith<_$NotificationLogEntryImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$NotificationLogQuery {
  String? get topic => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  int? get limit => throw _privateConstructorUsedError;

  /// Create a copy of NotificationLogQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NotificationLogQueryCopyWith<NotificationLogQuery> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NotificationLogQueryCopyWith<$Res> {
  factory $NotificationLogQueryCopyWith(
    NotificationLogQuery value,
    $Res Function(NotificationLogQuery) then,
  ) = _$NotificationLogQueryCopyWithImpl<$Res, NotificationLogQuery>;
  @useResult
  $Res call({String? topic, String? status, int? limit});
}

/// @nodoc
class _$NotificationLogQueryCopyWithImpl<
  $Res,
  $Val extends NotificationLogQuery
>
    implements $NotificationLogQueryCopyWith<$Res> {
  _$NotificationLogQueryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NotificationLogQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? topic = freezed,
    Object? status = freezed,
    Object? limit = freezed,
  }) {
    return _then(
      _value.copyWith(
            topic: freezed == topic
                ? _value.topic
                : topic // ignore: cast_nullable_to_non_nullable
                      as String?,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String?,
            limit: freezed == limit
                ? _value.limit
                : limit // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$NotificationLogQueryImplCopyWith<$Res>
    implements $NotificationLogQueryCopyWith<$Res> {
  factory _$$NotificationLogQueryImplCopyWith(
    _$NotificationLogQueryImpl value,
    $Res Function(_$NotificationLogQueryImpl) then,
  ) = __$$NotificationLogQueryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? topic, String? status, int? limit});
}

/// @nodoc
class __$$NotificationLogQueryImplCopyWithImpl<$Res>
    extends _$NotificationLogQueryCopyWithImpl<$Res, _$NotificationLogQueryImpl>
    implements _$$NotificationLogQueryImplCopyWith<$Res> {
  __$$NotificationLogQueryImplCopyWithImpl(
    _$NotificationLogQueryImpl _value,
    $Res Function(_$NotificationLogQueryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NotificationLogQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? topic = freezed,
    Object? status = freezed,
    Object? limit = freezed,
  }) {
    return _then(
      _$NotificationLogQueryImpl(
        topic: freezed == topic
            ? _value.topic
            : topic // ignore: cast_nullable_to_non_nullable
                  as String?,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String?,
        limit: freezed == limit
            ? _value.limit
            : limit // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc

class _$NotificationLogQueryImpl implements _NotificationLogQuery {
  const _$NotificationLogQueryImpl({this.topic, this.status, this.limit});

  @override
  final String? topic;
  @override
  final String? status;
  @override
  final int? limit;

  @override
  String toString() {
    return 'NotificationLogQuery(topic: $topic, status: $status, limit: $limit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NotificationLogQueryImpl &&
            (identical(other.topic, topic) || other.topic == topic) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.limit, limit) || other.limit == limit));
  }

  @override
  int get hashCode => Object.hash(runtimeType, topic, status, limit);

  /// Create a copy of NotificationLogQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NotificationLogQueryImplCopyWith<_$NotificationLogQueryImpl>
  get copyWith =>
      __$$NotificationLogQueryImplCopyWithImpl<_$NotificationLogQueryImpl>(
        this,
        _$identity,
      );
}

abstract class _NotificationLogQuery implements NotificationLogQuery {
  const factory _NotificationLogQuery({
    final String? topic,
    final String? status,
    final int? limit,
  }) = _$NotificationLogQueryImpl;

  @override
  String? get topic;
  @override
  String? get status;
  @override
  int? get limit;

  /// Create a copy of NotificationLogQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NotificationLogQueryImplCopyWith<_$NotificationLogQueryImpl>
  get copyWith => throw _privateConstructorUsedError;
}

UserSubscriptionDetail _$UserSubscriptionDetailFromJson(
  Map<String, dynamic> json,
) {
  return _UserSubscriptionDetail.fromJson(json);
}

/// @nodoc
mixin _$UserSubscriptionDetail {
  String get tier => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  String? get expiresAt => throw _privateConstructorUsedError;
  String? get renewsAt => throw _privateConstructorUsedError;
  String? get cancelledAt => throw _privateConstructorUsedError;

  /// Serializes this UserSubscriptionDetail to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserSubscriptionDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserSubscriptionDetailCopyWith<UserSubscriptionDetail> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserSubscriptionDetailCopyWith<$Res> {
  factory $UserSubscriptionDetailCopyWith(
    UserSubscriptionDetail value,
    $Res Function(UserSubscriptionDetail) then,
  ) = _$UserSubscriptionDetailCopyWithImpl<$Res, UserSubscriptionDetail>;
  @useResult
  $Res call({
    String tier,
    bool isActive,
    String? expiresAt,
    String? renewsAt,
    String? cancelledAt,
  });
}

/// @nodoc
class _$UserSubscriptionDetailCopyWithImpl<
  $Res,
  $Val extends UserSubscriptionDetail
>
    implements $UserSubscriptionDetailCopyWith<$Res> {
  _$UserSubscriptionDetailCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserSubscriptionDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tier = null,
    Object? isActive = null,
    Object? expiresAt = freezed,
    Object? renewsAt = freezed,
    Object? cancelledAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            tier: null == tier
                ? _value.tier
                : tier // ignore: cast_nullable_to_non_nullable
                      as String,
            isActive: null == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool,
            expiresAt: freezed == expiresAt
                ? _value.expiresAt
                : expiresAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            renewsAt: freezed == renewsAt
                ? _value.renewsAt
                : renewsAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            cancelledAt: freezed == cancelledAt
                ? _value.cancelledAt
                : cancelledAt // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UserSubscriptionDetailImplCopyWith<$Res>
    implements $UserSubscriptionDetailCopyWith<$Res> {
  factory _$$UserSubscriptionDetailImplCopyWith(
    _$UserSubscriptionDetailImpl value,
    $Res Function(_$UserSubscriptionDetailImpl) then,
  ) = __$$UserSubscriptionDetailImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String tier,
    bool isActive,
    String? expiresAt,
    String? renewsAt,
    String? cancelledAt,
  });
}

/// @nodoc
class __$$UserSubscriptionDetailImplCopyWithImpl<$Res>
    extends
        _$UserSubscriptionDetailCopyWithImpl<$Res, _$UserSubscriptionDetailImpl>
    implements _$$UserSubscriptionDetailImplCopyWith<$Res> {
  __$$UserSubscriptionDetailImplCopyWithImpl(
    _$UserSubscriptionDetailImpl _value,
    $Res Function(_$UserSubscriptionDetailImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UserSubscriptionDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tier = null,
    Object? isActive = null,
    Object? expiresAt = freezed,
    Object? renewsAt = freezed,
    Object? cancelledAt = freezed,
  }) {
    return _then(
      _$UserSubscriptionDetailImpl(
        tier: null == tier
            ? _value.tier
            : tier // ignore: cast_nullable_to_non_nullable
                  as String,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        expiresAt: freezed == expiresAt
            ? _value.expiresAt
            : expiresAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        renewsAt: freezed == renewsAt
            ? _value.renewsAt
            : renewsAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        cancelledAt: freezed == cancelledAt
            ? _value.cancelledAt
            : cancelledAt // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UserSubscriptionDetailImpl implements _UserSubscriptionDetail {
  const _$UserSubscriptionDetailImpl({
    required this.tier,
    required this.isActive,
    this.expiresAt,
    this.renewsAt,
    this.cancelledAt,
  });

  factory _$UserSubscriptionDetailImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserSubscriptionDetailImplFromJson(json);

  @override
  final String tier;
  @override
  final bool isActive;
  @override
  final String? expiresAt;
  @override
  final String? renewsAt;
  @override
  final String? cancelledAt;

  @override
  String toString() {
    return 'UserSubscriptionDetail(tier: $tier, isActive: $isActive, expiresAt: $expiresAt, renewsAt: $renewsAt, cancelledAt: $cancelledAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserSubscriptionDetailImpl &&
            (identical(other.tier, tier) || other.tier == tier) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.renewsAt, renewsAt) ||
                other.renewsAt == renewsAt) &&
            (identical(other.cancelledAt, cancelledAt) ||
                other.cancelledAt == cancelledAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    tier,
    isActive,
    expiresAt,
    renewsAt,
    cancelledAt,
  );

  /// Create a copy of UserSubscriptionDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserSubscriptionDetailImplCopyWith<_$UserSubscriptionDetailImpl>
  get copyWith =>
      __$$UserSubscriptionDetailImplCopyWithImpl<_$UserSubscriptionDetailImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$UserSubscriptionDetailImplToJson(this);
  }
}

abstract class _UserSubscriptionDetail implements UserSubscriptionDetail {
  const factory _UserSubscriptionDetail({
    required final String tier,
    required final bool isActive,
    final String? expiresAt,
    final String? renewsAt,
    final String? cancelledAt,
  }) = _$UserSubscriptionDetailImpl;

  factory _UserSubscriptionDetail.fromJson(Map<String, dynamic> json) =
      _$UserSubscriptionDetailImpl.fromJson;

  @override
  String get tier;
  @override
  bool get isActive;
  @override
  String? get expiresAt;
  @override
  String? get renewsAt;
  @override
  String? get cancelledAt;

  /// Create a copy of UserSubscriptionDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserSubscriptionDetailImplCopyWith<_$UserSubscriptionDetailImpl>
  get copyWith => throw _privateConstructorUsedError;
}

UserUsage _$UserUsageFromJson(Map<String, dynamic> json) {
  return _UserUsage.fromJson(json);
}

/// @nodoc
mixin _$UserUsage {
  int get itemsUsed => throw _privateConstructorUsedError;
  int? get itemsMax => throw _privateConstructorUsedError;
  int get storageUsedMb => throw _privateConstructorUsedError;
  int? get storageMaxMb => throw _privateConstructorUsedError;
  int get membersUsed => throw _privateConstructorUsedError;
  int? get membersMax => throw _privateConstructorUsedError;

  /// Serializes this UserUsage to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserUsage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserUsageCopyWith<UserUsage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserUsageCopyWith<$Res> {
  factory $UserUsageCopyWith(UserUsage value, $Res Function(UserUsage) then) =
      _$UserUsageCopyWithImpl<$Res, UserUsage>;
  @useResult
  $Res call({
    int itemsUsed,
    int? itemsMax,
    int storageUsedMb,
    int? storageMaxMb,
    int membersUsed,
    int? membersMax,
  });
}

/// @nodoc
class _$UserUsageCopyWithImpl<$Res, $Val extends UserUsage>
    implements $UserUsageCopyWith<$Res> {
  _$UserUsageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserUsage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemsUsed = null,
    Object? itemsMax = freezed,
    Object? storageUsedMb = null,
    Object? storageMaxMb = freezed,
    Object? membersUsed = null,
    Object? membersMax = freezed,
  }) {
    return _then(
      _value.copyWith(
            itemsUsed: null == itemsUsed
                ? _value.itemsUsed
                : itemsUsed // ignore: cast_nullable_to_non_nullable
                      as int,
            itemsMax: freezed == itemsMax
                ? _value.itemsMax
                : itemsMax // ignore: cast_nullable_to_non_nullable
                      as int?,
            storageUsedMb: null == storageUsedMb
                ? _value.storageUsedMb
                : storageUsedMb // ignore: cast_nullable_to_non_nullable
                      as int,
            storageMaxMb: freezed == storageMaxMb
                ? _value.storageMaxMb
                : storageMaxMb // ignore: cast_nullable_to_non_nullable
                      as int?,
            membersUsed: null == membersUsed
                ? _value.membersUsed
                : membersUsed // ignore: cast_nullable_to_non_nullable
                      as int,
            membersMax: freezed == membersMax
                ? _value.membersMax
                : membersMax // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UserUsageImplCopyWith<$Res>
    implements $UserUsageCopyWith<$Res> {
  factory _$$UserUsageImplCopyWith(
    _$UserUsageImpl value,
    $Res Function(_$UserUsageImpl) then,
  ) = __$$UserUsageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int itemsUsed,
    int? itemsMax,
    int storageUsedMb,
    int? storageMaxMb,
    int membersUsed,
    int? membersMax,
  });
}

/// @nodoc
class __$$UserUsageImplCopyWithImpl<$Res>
    extends _$UserUsageCopyWithImpl<$Res, _$UserUsageImpl>
    implements _$$UserUsageImplCopyWith<$Res> {
  __$$UserUsageImplCopyWithImpl(
    _$UserUsageImpl _value,
    $Res Function(_$UserUsageImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UserUsage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemsUsed = null,
    Object? itemsMax = freezed,
    Object? storageUsedMb = null,
    Object? storageMaxMb = freezed,
    Object? membersUsed = null,
    Object? membersMax = freezed,
  }) {
    return _then(
      _$UserUsageImpl(
        itemsUsed: null == itemsUsed
            ? _value.itemsUsed
            : itemsUsed // ignore: cast_nullable_to_non_nullable
                  as int,
        itemsMax: freezed == itemsMax
            ? _value.itemsMax
            : itemsMax // ignore: cast_nullable_to_non_nullable
                  as int?,
        storageUsedMb: null == storageUsedMb
            ? _value.storageUsedMb
            : storageUsedMb // ignore: cast_nullable_to_non_nullable
                  as int,
        storageMaxMb: freezed == storageMaxMb
            ? _value.storageMaxMb
            : storageMaxMb // ignore: cast_nullable_to_non_nullable
                  as int?,
        membersUsed: null == membersUsed
            ? _value.membersUsed
            : membersUsed // ignore: cast_nullable_to_non_nullable
                  as int,
        membersMax: freezed == membersMax
            ? _value.membersMax
            : membersMax // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UserUsageImpl implements _UserUsage {
  const _$UserUsageImpl({
    required this.itemsUsed,
    this.itemsMax,
    required this.storageUsedMb,
    this.storageMaxMb,
    required this.membersUsed,
    this.membersMax,
  });

  factory _$UserUsageImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserUsageImplFromJson(json);

  @override
  final int itemsUsed;
  @override
  final int? itemsMax;
  @override
  final int storageUsedMb;
  @override
  final int? storageMaxMb;
  @override
  final int membersUsed;
  @override
  final int? membersMax;

  @override
  String toString() {
    return 'UserUsage(itemsUsed: $itemsUsed, itemsMax: $itemsMax, storageUsedMb: $storageUsedMb, storageMaxMb: $storageMaxMb, membersUsed: $membersUsed, membersMax: $membersMax)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserUsageImpl &&
            (identical(other.itemsUsed, itemsUsed) ||
                other.itemsUsed == itemsUsed) &&
            (identical(other.itemsMax, itemsMax) ||
                other.itemsMax == itemsMax) &&
            (identical(other.storageUsedMb, storageUsedMb) ||
                other.storageUsedMb == storageUsedMb) &&
            (identical(other.storageMaxMb, storageMaxMb) ||
                other.storageMaxMb == storageMaxMb) &&
            (identical(other.membersUsed, membersUsed) ||
                other.membersUsed == membersUsed) &&
            (identical(other.membersMax, membersMax) ||
                other.membersMax == membersMax));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    itemsUsed,
    itemsMax,
    storageUsedMb,
    storageMaxMb,
    membersUsed,
    membersMax,
  );

  /// Create a copy of UserUsage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserUsageImplCopyWith<_$UserUsageImpl> get copyWith =>
      __$$UserUsageImplCopyWithImpl<_$UserUsageImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserUsageImplToJson(this);
  }
}

abstract class _UserUsage implements UserUsage {
  const factory _UserUsage({
    required final int itemsUsed,
    final int? itemsMax,
    required final int storageUsedMb,
    final int? storageMaxMb,
    required final int membersUsed,
    final int? membersMax,
  }) = _$UserUsageImpl;

  factory _UserUsage.fromJson(Map<String, dynamic> json) =
      _$UserUsageImpl.fromJson;

  @override
  int get itemsUsed;
  @override
  int? get itemsMax;
  @override
  int get storageUsedMb;
  @override
  int? get storageMaxMb;
  @override
  int get membersUsed;
  @override
  int? get membersMax;

  /// Create a copy of UserUsage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserUsageImplCopyWith<_$UserUsageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PaymentEntry _$PaymentEntryFromJson(Map<String, dynamic> json) {
  return _PaymentEntry.fromJson(json);
}

/// @nodoc
mixin _$PaymentEntry {
  String get id => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  DateTime get paidAt => throw _privateConstructorUsedError;

  /// Serializes this PaymentEntry to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PaymentEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaymentEntryCopyWith<PaymentEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentEntryCopyWith<$Res> {
  factory $PaymentEntryCopyWith(
    PaymentEntry value,
    $Res Function(PaymentEntry) then,
  ) = _$PaymentEntryCopyWithImpl<$Res, PaymentEntry>;
  @useResult
  $Res call({
    String id,
    String description,
    double amount,
    String currency,
    String status,
    DateTime paidAt,
  });
}

/// @nodoc
class _$PaymentEntryCopyWithImpl<$Res, $Val extends PaymentEntry>
    implements $PaymentEntryCopyWith<$Res> {
  _$PaymentEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PaymentEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? description = null,
    Object? amount = null,
    Object? currency = null,
    Object? status = null,
    Object? paidAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as double,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            paidAt: null == paidAt
                ? _value.paidAt
                : paidAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PaymentEntryImplCopyWith<$Res>
    implements $PaymentEntryCopyWith<$Res> {
  factory _$$PaymentEntryImplCopyWith(
    _$PaymentEntryImpl value,
    $Res Function(_$PaymentEntryImpl) then,
  ) = __$$PaymentEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String description,
    double amount,
    String currency,
    String status,
    DateTime paidAt,
  });
}

/// @nodoc
class __$$PaymentEntryImplCopyWithImpl<$Res>
    extends _$PaymentEntryCopyWithImpl<$Res, _$PaymentEntryImpl>
    implements _$$PaymentEntryImplCopyWith<$Res> {
  __$$PaymentEntryImplCopyWithImpl(
    _$PaymentEntryImpl _value,
    $Res Function(_$PaymentEntryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PaymentEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? description = null,
    Object? amount = null,
    Object? currency = null,
    Object? status = null,
    Object? paidAt = null,
  }) {
    return _then(
      _$PaymentEntryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        paidAt: null == paidAt
            ? _value.paidAt
            : paidAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PaymentEntryImpl implements _PaymentEntry {
  const _$PaymentEntryImpl({
    required this.id,
    required this.description,
    required this.amount,
    required this.currency,
    required this.status,
    required this.paidAt,
  });

  factory _$PaymentEntryImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaymentEntryImplFromJson(json);

  @override
  final String id;
  @override
  final String description;
  @override
  final double amount;
  @override
  final String currency;
  @override
  final String status;
  @override
  final DateTime paidAt;

  @override
  String toString() {
    return 'PaymentEntry(id: $id, description: $description, amount: $amount, currency: $currency, status: $status, paidAt: $paidAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentEntryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.paidAt, paidAt) || other.paidAt == paidAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    description,
    amount,
    currency,
    status,
    paidAt,
  );

  /// Create a copy of PaymentEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentEntryImplCopyWith<_$PaymentEntryImpl> get copyWith =>
      __$$PaymentEntryImplCopyWithImpl<_$PaymentEntryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaymentEntryImplToJson(this);
  }
}

abstract class _PaymentEntry implements PaymentEntry {
  const factory _PaymentEntry({
    required final String id,
    required final String description,
    required final double amount,
    required final String currency,
    required final String status,
    required final DateTime paidAt,
  }) = _$PaymentEntryImpl;

  factory _PaymentEntry.fromJson(Map<String, dynamic> json) =
      _$PaymentEntryImpl.fromJson;

  @override
  String get id;
  @override
  String get description;
  @override
  double get amount;
  @override
  String get currency;
  @override
  String get status;
  @override
  DateTime get paidAt;

  /// Create a copy of PaymentEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaymentEntryImplCopyWith<_$PaymentEntryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TrashItem _$TrashItemFromJson(Map<String, dynamic> json) {
  return _TrashItem.fromJson(json);
}

/// @nodoc
mixin _$TrashItem {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  DateTime get deletedAt => throw _privateConstructorUsedError;
  String? get locationName => throw _privateConstructorUsedError;

  /// Serializes this TrashItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TrashItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TrashItemCopyWith<TrashItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TrashItemCopyWith<$Res> {
  factory $TrashItemCopyWith(TrashItem value, $Res Function(TrashItem) then) =
      _$TrashItemCopyWithImpl<$Res, TrashItem>;
  @useResult
  $Res call({
    String id,
    String name,
    String type,
    DateTime deletedAt,
    String? locationName,
  });
}

/// @nodoc
class _$TrashItemCopyWithImpl<$Res, $Val extends TrashItem>
    implements $TrashItemCopyWith<$Res> {
  _$TrashItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TrashItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? type = null,
    Object? deletedAt = null,
    Object? locationName = freezed,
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
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            deletedAt: null == deletedAt
                ? _value.deletedAt
                : deletedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            locationName: freezed == locationName
                ? _value.locationName
                : locationName // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TrashItemImplCopyWith<$Res>
    implements $TrashItemCopyWith<$Res> {
  factory _$$TrashItemImplCopyWith(
    _$TrashItemImpl value,
    $Res Function(_$TrashItemImpl) then,
  ) = __$$TrashItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String type,
    DateTime deletedAt,
    String? locationName,
  });
}

/// @nodoc
class __$$TrashItemImplCopyWithImpl<$Res>
    extends _$TrashItemCopyWithImpl<$Res, _$TrashItemImpl>
    implements _$$TrashItemImplCopyWith<$Res> {
  __$$TrashItemImplCopyWithImpl(
    _$TrashItemImpl _value,
    $Res Function(_$TrashItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TrashItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? type = null,
    Object? deletedAt = null,
    Object? locationName = freezed,
  }) {
    return _then(
      _$TrashItemImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        deletedAt: null == deletedAt
            ? _value.deletedAt
            : deletedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        locationName: freezed == locationName
            ? _value.locationName
            : locationName // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TrashItemImpl implements _TrashItem {
  const _$TrashItemImpl({
    required this.id,
    required this.name,
    required this.type,
    required this.deletedAt,
    this.locationName,
  });

  factory _$TrashItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$TrashItemImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String type;
  @override
  final DateTime deletedAt;
  @override
  final String? locationName;

  @override
  String toString() {
    return 'TrashItem(id: $id, name: $name, type: $type, deletedAt: $deletedAt, locationName: $locationName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TrashItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.deletedAt, deletedAt) ||
                other.deletedAt == deletedAt) &&
            (identical(other.locationName, locationName) ||
                other.locationName == locationName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, type, deletedAt, locationName);

  /// Create a copy of TrashItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TrashItemImplCopyWith<_$TrashItemImpl> get copyWith =>
      __$$TrashItemImplCopyWithImpl<_$TrashItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TrashItemImplToJson(this);
  }
}

abstract class _TrashItem implements TrashItem {
  const factory _TrashItem({
    required final String id,
    required final String name,
    required final String type,
    required final DateTime deletedAt,
    final String? locationName,
  }) = _$TrashItemImpl;

  factory _TrashItem.fromJson(Map<String, dynamic> json) =
      _$TrashItemImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get type;
  @override
  DateTime get deletedAt;
  @override
  String? get locationName;

  /// Create a copy of TrashItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TrashItemImplCopyWith<_$TrashItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CreateShareRequest _$CreateShareRequestFromJson(Map<String, dynamic> json) {
  return _CreateShareRequest.fromJson(json);
}

/// @nodoc
mixin _$CreateShareRequest {
  @JsonKey(name: 'expiresAt')
  DateTime? get expiresAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'locationId')
  String? get locationId => throw _privateConstructorUsedError;
  @JsonKey(name: 'tagIds')
  List<String>? get tagIds => throw _privateConstructorUsedError;

  /// Serializes this CreateShareRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CreateShareRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreateShareRequestCopyWith<CreateShareRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateShareRequestCopyWith<$Res> {
  factory $CreateShareRequestCopyWith(
    CreateShareRequest value,
    $Res Function(CreateShareRequest) then,
  ) = _$CreateShareRequestCopyWithImpl<$Res, CreateShareRequest>;
  @useResult
  $Res call({
    @JsonKey(name: 'expiresAt') DateTime? expiresAt,
    @JsonKey(name: 'locationId') String? locationId,
    @JsonKey(name: 'tagIds') List<String>? tagIds,
  });
}

/// @nodoc
class _$CreateShareRequestCopyWithImpl<$Res, $Val extends CreateShareRequest>
    implements $CreateShareRequestCopyWith<$Res> {
  _$CreateShareRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreateShareRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? expiresAt = freezed,
    Object? locationId = freezed,
    Object? tagIds = freezed,
  }) {
    return _then(
      _value.copyWith(
            expiresAt: freezed == expiresAt
                ? _value.expiresAt
                : expiresAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            locationId: freezed == locationId
                ? _value.locationId
                : locationId // ignore: cast_nullable_to_non_nullable
                      as String?,
            tagIds: freezed == tagIds
                ? _value.tagIds
                : tagIds // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CreateShareRequestImplCopyWith<$Res>
    implements $CreateShareRequestCopyWith<$Res> {
  factory _$$CreateShareRequestImplCopyWith(
    _$CreateShareRequestImpl value,
    $Res Function(_$CreateShareRequestImpl) then,
  ) = __$$CreateShareRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'expiresAt') DateTime? expiresAt,
    @JsonKey(name: 'locationId') String? locationId,
    @JsonKey(name: 'tagIds') List<String>? tagIds,
  });
}

/// @nodoc
class __$$CreateShareRequestImplCopyWithImpl<$Res>
    extends _$CreateShareRequestCopyWithImpl<$Res, _$CreateShareRequestImpl>
    implements _$$CreateShareRequestImplCopyWith<$Res> {
  __$$CreateShareRequestImplCopyWithImpl(
    _$CreateShareRequestImpl _value,
    $Res Function(_$CreateShareRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CreateShareRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? expiresAt = freezed,
    Object? locationId = freezed,
    Object? tagIds = freezed,
  }) {
    return _then(
      _$CreateShareRequestImpl(
        expiresAt: freezed == expiresAt
            ? _value.expiresAt
            : expiresAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        locationId: freezed == locationId
            ? _value.locationId
            : locationId // ignore: cast_nullable_to_non_nullable
                  as String?,
        tagIds: freezed == tagIds
            ? _value._tagIds
            : tagIds // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateShareRequestImpl implements _CreateShareRequest {
  const _$CreateShareRequestImpl({
    @JsonKey(name: 'expiresAt') this.expiresAt,
    @JsonKey(name: 'locationId') this.locationId,
    @JsonKey(name: 'tagIds') final List<String>? tagIds,
  }) : _tagIds = tagIds;

  factory _$CreateShareRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreateShareRequestImplFromJson(json);

  @override
  @JsonKey(name: 'expiresAt')
  final DateTime? expiresAt;
  @override
  @JsonKey(name: 'locationId')
  final String? locationId;
  final List<String>? _tagIds;
  @override
  @JsonKey(name: 'tagIds')
  List<String>? get tagIds {
    final value = _tagIds;
    if (value == null) return null;
    if (_tagIds is EqualUnmodifiableListView) return _tagIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'CreateShareRequest(expiresAt: $expiresAt, locationId: $locationId, tagIds: $tagIds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateShareRequestImpl &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            const DeepCollectionEquality().equals(other._tagIds, _tagIds));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    expiresAt,
    locationId,
    const DeepCollectionEquality().hash(_tagIds),
  );

  /// Create a copy of CreateShareRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateShareRequestImplCopyWith<_$CreateShareRequestImpl> get copyWith =>
      __$$CreateShareRequestImplCopyWithImpl<_$CreateShareRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateShareRequestImplToJson(this);
  }
}

abstract class _CreateShareRequest implements CreateShareRequest {
  const factory _CreateShareRequest({
    @JsonKey(name: 'expiresAt') final DateTime? expiresAt,
    @JsonKey(name: 'locationId') final String? locationId,
    @JsonKey(name: 'tagIds') final List<String>? tagIds,
  }) = _$CreateShareRequestImpl;

  factory _CreateShareRequest.fromJson(Map<String, dynamic> json) =
      _$CreateShareRequestImpl.fromJson;

  @override
  @JsonKey(name: 'expiresAt')
  DateTime? get expiresAt;
  @override
  @JsonKey(name: 'locationId')
  String? get locationId;
  @override
  @JsonKey(name: 'tagIds')
  List<String>? get tagIds;

  /// Create a copy of CreateShareRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreateShareRequestImplCopyWith<_$CreateShareRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ApiKey _$ApiKeyFromJson(Map<String, dynamic> json) {
  return _ApiKey.fromJson(json);
}

/// @nodoc
mixin _$ApiKey {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get lastUsedAt => throw _privateConstructorUsedError;
  String? get value => throw _privateConstructorUsedError;

  /// Serializes this ApiKey to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ApiKey
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ApiKeyCopyWith<ApiKey> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApiKeyCopyWith<$Res> {
  factory $ApiKeyCopyWith(ApiKey value, $Res Function(ApiKey) then) =
      _$ApiKeyCopyWithImpl<$Res, ApiKey>;
  @useResult
  $Res call({
    String id,
    String name,
    DateTime createdAt,
    DateTime? lastUsedAt,
    String? value,
  });
}

/// @nodoc
class _$ApiKeyCopyWithImpl<$Res, $Val extends ApiKey>
    implements $ApiKeyCopyWith<$Res> {
  _$ApiKeyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ApiKey
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? createdAt = null,
    Object? lastUsedAt = freezed,
    Object? value = freezed,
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
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            lastUsedAt: freezed == lastUsedAt
                ? _value.lastUsedAt
                : lastUsedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            value: freezed == value
                ? _value.value
                : value // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ApiKeyImplCopyWith<$Res> implements $ApiKeyCopyWith<$Res> {
  factory _$$ApiKeyImplCopyWith(
    _$ApiKeyImpl value,
    $Res Function(_$ApiKeyImpl) then,
  ) = __$$ApiKeyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    DateTime createdAt,
    DateTime? lastUsedAt,
    String? value,
  });
}

/// @nodoc
class __$$ApiKeyImplCopyWithImpl<$Res>
    extends _$ApiKeyCopyWithImpl<$Res, _$ApiKeyImpl>
    implements _$$ApiKeyImplCopyWith<$Res> {
  __$$ApiKeyImplCopyWithImpl(
    _$ApiKeyImpl _value,
    $Res Function(_$ApiKeyImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ApiKey
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? createdAt = null,
    Object? lastUsedAt = freezed,
    Object? value = freezed,
  }) {
    return _then(
      _$ApiKeyImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        lastUsedAt: freezed == lastUsedAt
            ? _value.lastUsedAt
            : lastUsedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        value: freezed == value
            ? _value.value
            : value // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ApiKeyImpl implements _ApiKey {
  const _$ApiKeyImpl({
    required this.id,
    required this.name,
    required this.createdAt,
    this.lastUsedAt,
    this.value,
  });

  factory _$ApiKeyImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApiKeyImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final DateTime createdAt;
  @override
  final DateTime? lastUsedAt;
  @override
  final String? value;

  @override
  String toString() {
    return 'ApiKey(id: $id, name: $name, createdAt: $createdAt, lastUsedAt: $lastUsedAt, value: $value)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApiKeyImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.lastUsedAt, lastUsedAt) ||
                other.lastUsedAt == lastUsedAt) &&
            (identical(other.value, value) || other.value == value));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, createdAt, lastUsedAt, value);

  /// Create a copy of ApiKey
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ApiKeyImplCopyWith<_$ApiKeyImpl> get copyWith =>
      __$$ApiKeyImplCopyWithImpl<_$ApiKeyImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ApiKeyImplToJson(this);
  }
}

abstract class _ApiKey implements ApiKey {
  const factory _ApiKey({
    required final String id,
    required final String name,
    required final DateTime createdAt,
    final DateTime? lastUsedAt,
    final String? value,
  }) = _$ApiKeyImpl;

  factory _ApiKey.fromJson(Map<String, dynamic> json) = _$ApiKeyImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  DateTime get createdAt;
  @override
  DateTime? get lastUsedAt;
  @override
  String? get value;

  /// Create a copy of ApiKey
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ApiKeyImplCopyWith<_$ApiKeyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
