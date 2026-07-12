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

AdminUser _$AdminUserFromJson(Map<String, dynamic> json) {
  return _AdminUser.fromJson(json);
}

/// @nodoc
mixin _$AdminUser {
  @JsonKey(name: 'userId')
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'userName')
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'userEmail')
  String get email => throw _privateConstructorUsedError;
  bool get isBlocked => throw _privateConstructorUsedError;
  bool get isSuperuser => throw _privateConstructorUsedError;
  @JsonKey(name: 'roleName')
  String get role => throw _privateConstructorUsedError;

  /// Serializes this AdminUser to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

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
    @JsonKey(name: 'userId') String id,
    @JsonKey(name: 'userName') String name,
    @JsonKey(name: 'userEmail') String email,
    bool isBlocked,
    bool isSuperuser,
    @JsonKey(name: 'roleName') String role,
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
    Object? role = null,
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
            role: null == role
                ? _value.role
                : role // ignore: cast_nullable_to_non_nullable
                      as String,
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
    @JsonKey(name: 'userId') String id,
    @JsonKey(name: 'userName') String name,
    @JsonKey(name: 'userEmail') String email,
    bool isBlocked,
    bool isSuperuser,
    @JsonKey(name: 'roleName') String role,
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
    Object? role = null,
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
        role: null == role
            ? _value.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminUserImpl implements _AdminUser {
  const _$AdminUserImpl({
    @JsonKey(name: 'userId') required this.id,
    @JsonKey(name: 'userName') required this.name,
    @JsonKey(name: 'userEmail') required this.email,
    required this.isBlocked,
    required this.isSuperuser,
    @JsonKey(name: 'roleName') required this.role,
  });

  factory _$AdminUserImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdminUserImplFromJson(json);

  @override
  @JsonKey(name: 'userId')
  final String id;
  @override
  @JsonKey(name: 'userName')
  final String name;
  @override
  @JsonKey(name: 'userEmail')
  final String email;
  @override
  final bool isBlocked;
  @override
  final bool isSuperuser;
  @override
  @JsonKey(name: 'roleName')
  final String role;

  @override
  String toString() {
    return 'AdminUser(id: $id, name: $name, email: $email, isBlocked: $isBlocked, isSuperuser: $isSuperuser, role: $role)';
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
            (identical(other.role, role) || other.role == role));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, email, isBlocked, isSuperuser, role);

  /// Create a copy of AdminUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminUserImplCopyWith<_$AdminUserImpl> get copyWith =>
      __$$AdminUserImplCopyWithImpl<_$AdminUserImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminUserImplToJson(this);
  }
}

abstract class _AdminUser implements AdminUser {
  const factory _AdminUser({
    @JsonKey(name: 'userId') required final String id,
    @JsonKey(name: 'userName') required final String name,
    @JsonKey(name: 'userEmail') required final String email,
    required final bool isBlocked,
    required final bool isSuperuser,
    @JsonKey(name: 'roleName') required final String role,
  }) = _$AdminUserImpl;

  factory _AdminUser.fromJson(Map<String, dynamic> json) =
      _$AdminUserImpl.fromJson;

  @override
  @JsonKey(name: 'userId')
  String get id;
  @override
  @JsonKey(name: 'userName')
  String get name;
  @override
  @JsonKey(name: 'userEmail')
  String get email;
  @override
  bool get isBlocked;
  @override
  bool get isSuperuser;
  @override
  @JsonKey(name: 'roleName')
  String get role;

  /// Create a copy of AdminUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminUserImplCopyWith<_$AdminUserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PaginatedUsers _$PaginatedUsersFromJson(Map<String, dynamic> json) {
  return _PaginatedUsers.fromJson(json);
}

/// @nodoc
mixin _$PaginatedUsers {
  List<AdminUser> get items => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  int get page => throw _privateConstructorUsedError;
  int get pageSize => throw _privateConstructorUsedError;

  /// Serializes this PaginatedUsers to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PaginatedUsers
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaginatedUsersCopyWith<PaginatedUsers> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaginatedUsersCopyWith<$Res> {
  factory $PaginatedUsersCopyWith(
    PaginatedUsers value,
    $Res Function(PaginatedUsers) then,
  ) = _$PaginatedUsersCopyWithImpl<$Res, PaginatedUsers>;
  @useResult
  $Res call({List<AdminUser> items, int total, int page, int pageSize});
}

/// @nodoc
class _$PaginatedUsersCopyWithImpl<$Res, $Val extends PaginatedUsers>
    implements $PaginatedUsersCopyWith<$Res> {
  _$PaginatedUsersCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PaginatedUsers
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? total = null,
    Object? page = null,
    Object? pageSize = null,
  }) {
    return _then(
      _value.copyWith(
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<AdminUser>,
            total: null == total
                ? _value.total
                : total // ignore: cast_nullable_to_non_nullable
                      as int,
            page: null == page
                ? _value.page
                : page // ignore: cast_nullable_to_non_nullable
                      as int,
            pageSize: null == pageSize
                ? _value.pageSize
                : pageSize // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PaginatedUsersImplCopyWith<$Res>
    implements $PaginatedUsersCopyWith<$Res> {
  factory _$$PaginatedUsersImplCopyWith(
    _$PaginatedUsersImpl value,
    $Res Function(_$PaginatedUsersImpl) then,
  ) = __$$PaginatedUsersImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<AdminUser> items, int total, int page, int pageSize});
}

/// @nodoc
class __$$PaginatedUsersImplCopyWithImpl<$Res>
    extends _$PaginatedUsersCopyWithImpl<$Res, _$PaginatedUsersImpl>
    implements _$$PaginatedUsersImplCopyWith<$Res> {
  __$$PaginatedUsersImplCopyWithImpl(
    _$PaginatedUsersImpl _value,
    $Res Function(_$PaginatedUsersImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PaginatedUsers
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? total = null,
    Object? page = null,
    Object? pageSize = null,
  }) {
    return _then(
      _$PaginatedUsersImpl(
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<AdminUser>,
        total: null == total
            ? _value.total
            : total // ignore: cast_nullable_to_non_nullable
                  as int,
        page: null == page
            ? _value.page
            : page // ignore: cast_nullable_to_non_nullable
                  as int,
        pageSize: null == pageSize
            ? _value.pageSize
            : pageSize // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PaginatedUsersImpl implements _PaginatedUsers {
  const _$PaginatedUsersImpl({
    required final List<AdminUser> items,
    required this.total,
    required this.page,
    required this.pageSize,
  }) : _items = items;

  factory _$PaginatedUsersImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaginatedUsersImplFromJson(json);

  final List<AdminUser> _items;
  @override
  List<AdminUser> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final int total;
  @override
  final int page;
  @override
  final int pageSize;

  @override
  String toString() {
    return 'PaginatedUsers(items: $items, total: $total, page: $page, pageSize: $pageSize)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaginatedUsersImpl &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_items),
    total,
    page,
    pageSize,
  );

  /// Create a copy of PaginatedUsers
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaginatedUsersImplCopyWith<_$PaginatedUsersImpl> get copyWith =>
      __$$PaginatedUsersImplCopyWithImpl<_$PaginatedUsersImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PaginatedUsersImplToJson(this);
  }
}

abstract class _PaginatedUsers implements PaginatedUsers {
  const factory _PaginatedUsers({
    required final List<AdminUser> items,
    required final int total,
    required final int page,
    required final int pageSize,
  }) = _$PaginatedUsersImpl;

  factory _PaginatedUsers.fromJson(Map<String, dynamic> json) =
      _$PaginatedUsersImpl.fromJson;

  @override
  List<AdminUser> get items;
  @override
  int get total;
  @override
  int get page;
  @override
  int get pageSize;

  /// Create a copy of PaginatedUsers
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaginatedUsersImplCopyWith<_$PaginatedUsersImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UnblockRequest _$UnblockRequestFromJson(Map<String, dynamic> json) {
  return _UnblockRequest.fromJson(json);
}

/// @nodoc
mixin _$UnblockRequest {
  String get id => throw _privateConstructorUsedError;
  String get userName => throw _privateConstructorUsedError;
  String get userEmail => throw _privateConstructorUsedError;
  String get reason => throw _privateConstructorUsedError;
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
    String userName,
    String userEmail,
    String reason,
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
    Object? userName = null,
    Object? userEmail = null,
    Object? reason = null,
    Object? createdAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            userName: null == userName
                ? _value.userName
                : userName // ignore: cast_nullable_to_non_nullable
                      as String,
            userEmail: null == userEmail
                ? _value.userEmail
                : userEmail // ignore: cast_nullable_to_non_nullable
                      as String,
            reason: null == reason
                ? _value.reason
                : reason // ignore: cast_nullable_to_non_nullable
                      as String,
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
    String userName,
    String userEmail,
    String reason,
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
    Object? userName = null,
    Object? userEmail = null,
    Object? reason = null,
    Object? createdAt = null,
  }) {
    return _then(
      _$UnblockRequestImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        userName: null == userName
            ? _value.userName
            : userName // ignore: cast_nullable_to_non_nullable
                  as String,
        userEmail: null == userEmail
            ? _value.userEmail
            : userEmail // ignore: cast_nullable_to_non_nullable
                  as String,
        reason: null == reason
            ? _value.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String,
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
    required this.userName,
    required this.userEmail,
    required this.reason,
    required this.createdAt,
  });

  factory _$UnblockRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$UnblockRequestImplFromJson(json);

  @override
  final String id;
  @override
  final String userName;
  @override
  final String userEmail;
  @override
  final String reason;
  @override
  final DateTime createdAt;

  @override
  String toString() {
    return 'UnblockRequest(id: $id, userName: $userName, userEmail: $userEmail, reason: $reason, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UnblockRequestImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.userEmail, userEmail) ||
                other.userEmail == userEmail) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, userName, userEmail, reason, createdAt);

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
    required final String userName,
    required final String userEmail,
    required final String reason,
    required final DateTime createdAt,
  }) = _$UnblockRequestImpl;

  factory _UnblockRequest.fromJson(Map<String, dynamic> json) =
      _$UnblockRequestImpl.fromJson;

  @override
  String get id;
  @override
  String get userName;
  @override
  String get userEmail;
  @override
  String get reason;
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
  Map<String, dynamic> get limits => throw _privateConstructorUsedError;
  double get price => throw _privateConstructorUsedError;
  String? get stripeLink => throw _privateConstructorUsedError;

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
    Map<String, dynamic> limits,
    double price,
    String? stripeLink,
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
    Object? limits = null,
    Object? price = null,
    Object? stripeLink = freezed,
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
            limits: null == limits
                ? _value.limits
                : limits // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
            price: null == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as double,
            stripeLink: freezed == stripeLink
                ? _value.stripeLink
                : stripeLink // ignore: cast_nullable_to_non_nullable
                      as String?,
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
    Map<String, dynamic> limits,
    double price,
    String? stripeLink,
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
    Object? limits = null,
    Object? price = null,
    Object? stripeLink = freezed,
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
        limits: null == limits
            ? _value._limits
            : limits // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
        price: null == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as double,
        stripeLink: freezed == stripeLink
            ? _value.stripeLink
            : stripeLink // ignore: cast_nullable_to_non_nullable
                  as String?,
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
    final Map<String, dynamic> limits = const {},
    required this.price,
    this.stripeLink,
  }) : _limits = limits;

  factory _$AdminSubscriptionTierImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdminSubscriptionTierImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  final Map<String, dynamic> _limits;
  @override
  @JsonKey()
  Map<String, dynamic> get limits {
    if (_limits is EqualUnmodifiableMapView) return _limits;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_limits);
  }

  @override
  final double price;
  @override
  final String? stripeLink;

  @override
  String toString() {
    return 'AdminSubscriptionTier(id: $id, name: $name, limits: $limits, price: $price, stripeLink: $stripeLink)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminSubscriptionTierImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality().equals(other._limits, _limits) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.stripeLink, stripeLink) ||
                other.stripeLink == stripeLink));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    const DeepCollectionEquality().hash(_limits),
    price,
    stripeLink,
  );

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
    final Map<String, dynamic> limits,
    required final double price,
    final String? stripeLink,
  }) = _$AdminSubscriptionTierImpl;

  factory _AdminSubscriptionTier.fromJson(Map<String, dynamic> json) =
      _$AdminSubscriptionTierImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  Map<String, dynamic> get limits;
  @override
  double get price;
  @override
  String? get stripeLink;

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
  Map<String, dynamic> get limits => throw _privateConstructorUsedError;
  double get price => throw _privateConstructorUsedError;
  String? get stripeLink => throw _privateConstructorUsedError;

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
    Map<String, dynamic> limits,
    double price,
    String? stripeLink,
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
    Object? limits = null,
    Object? price = null,
    Object? stripeLink = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            limits: null == limits
                ? _value.limits
                : limits // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
            price: null == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as double,
            stripeLink: freezed == stripeLink
                ? _value.stripeLink
                : stripeLink // ignore: cast_nullable_to_non_nullable
                      as String?,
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
    Map<String, dynamic> limits,
    double price,
    String? stripeLink,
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
    Object? limits = null,
    Object? price = null,
    Object? stripeLink = freezed,
  }) {
    return _then(
      _$AdminSubscriptionTierInputImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        limits: null == limits
            ? _value._limits
            : limits // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
        price: null == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as double,
        stripeLink: freezed == stripeLink
            ? _value.stripeLink
            : stripeLink // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminSubscriptionTierInputImpl implements _AdminSubscriptionTierInput {
  const _$AdminSubscriptionTierInputImpl({
    required this.name,
    final Map<String, dynamic> limits = const {},
    required this.price,
    this.stripeLink,
  }) : _limits = limits;

  factory _$AdminSubscriptionTierInputImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$AdminSubscriptionTierInputImplFromJson(json);

  @override
  final String name;
  final Map<String, dynamic> _limits;
  @override
  @JsonKey()
  Map<String, dynamic> get limits {
    if (_limits is EqualUnmodifiableMapView) return _limits;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_limits);
  }

  @override
  final double price;
  @override
  final String? stripeLink;

  @override
  String toString() {
    return 'AdminSubscriptionTierInput(name: $name, limits: $limits, price: $price, stripeLink: $stripeLink)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminSubscriptionTierInputImpl &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality().equals(other._limits, _limits) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.stripeLink, stripeLink) ||
                other.stripeLink == stripeLink));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    const DeepCollectionEquality().hash(_limits),
    price,
    stripeLink,
  );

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
    final Map<String, dynamic> limits,
    required final double price,
    final String? stripeLink,
  }) = _$AdminSubscriptionTierInputImpl;

  factory _AdminSubscriptionTierInput.fromJson(Map<String, dynamic> json) =
      _$AdminSubscriptionTierInputImpl.fromJson;

  @override
  String get name;
  @override
  Map<String, dynamic> get limits;
  @override
  double get price;
  @override
  String? get stripeLink;

  /// Create a copy of AdminSubscriptionTierInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminSubscriptionTierInputImplCopyWith<_$AdminSubscriptionTierInputImpl>
  get copyWith => throw _privateConstructorUsedError;
}

PaginatedSubscriptionTiers _$PaginatedSubscriptionTiersFromJson(
  Map<String, dynamic> json,
) {
  return _PaginatedSubscriptionTiers.fromJson(json);
}

/// @nodoc
mixin _$PaginatedSubscriptionTiers {
  List<AdminSubscriptionTier> get items => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  int get page => throw _privateConstructorUsedError;
  int get pageSize => throw _privateConstructorUsedError;

  /// Serializes this PaginatedSubscriptionTiers to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PaginatedSubscriptionTiers
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaginatedSubscriptionTiersCopyWith<PaginatedSubscriptionTiers>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaginatedSubscriptionTiersCopyWith<$Res> {
  factory $PaginatedSubscriptionTiersCopyWith(
    PaginatedSubscriptionTiers value,
    $Res Function(PaginatedSubscriptionTiers) then,
  ) =
      _$PaginatedSubscriptionTiersCopyWithImpl<
        $Res,
        PaginatedSubscriptionTiers
      >;
  @useResult
  $Res call({
    List<AdminSubscriptionTier> items,
    int total,
    int page,
    int pageSize,
  });
}

/// @nodoc
class _$PaginatedSubscriptionTiersCopyWithImpl<
  $Res,
  $Val extends PaginatedSubscriptionTiers
>
    implements $PaginatedSubscriptionTiersCopyWith<$Res> {
  _$PaginatedSubscriptionTiersCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PaginatedSubscriptionTiers
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? total = null,
    Object? page = null,
    Object? pageSize = null,
  }) {
    return _then(
      _value.copyWith(
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<AdminSubscriptionTier>,
            total: null == total
                ? _value.total
                : total // ignore: cast_nullable_to_non_nullable
                      as int,
            page: null == page
                ? _value.page
                : page // ignore: cast_nullable_to_non_nullable
                      as int,
            pageSize: null == pageSize
                ? _value.pageSize
                : pageSize // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PaginatedSubscriptionTiersImplCopyWith<$Res>
    implements $PaginatedSubscriptionTiersCopyWith<$Res> {
  factory _$$PaginatedSubscriptionTiersImplCopyWith(
    _$PaginatedSubscriptionTiersImpl value,
    $Res Function(_$PaginatedSubscriptionTiersImpl) then,
  ) = __$$PaginatedSubscriptionTiersImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<AdminSubscriptionTier> items,
    int total,
    int page,
    int pageSize,
  });
}

/// @nodoc
class __$$PaginatedSubscriptionTiersImplCopyWithImpl<$Res>
    extends
        _$PaginatedSubscriptionTiersCopyWithImpl<
          $Res,
          _$PaginatedSubscriptionTiersImpl
        >
    implements _$$PaginatedSubscriptionTiersImplCopyWith<$Res> {
  __$$PaginatedSubscriptionTiersImplCopyWithImpl(
    _$PaginatedSubscriptionTiersImpl _value,
    $Res Function(_$PaginatedSubscriptionTiersImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PaginatedSubscriptionTiers
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? total = null,
    Object? page = null,
    Object? pageSize = null,
  }) {
    return _then(
      _$PaginatedSubscriptionTiersImpl(
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<AdminSubscriptionTier>,
        total: null == total
            ? _value.total
            : total // ignore: cast_nullable_to_non_nullable
                  as int,
        page: null == page
            ? _value.page
            : page // ignore: cast_nullable_to_non_nullable
                  as int,
        pageSize: null == pageSize
            ? _value.pageSize
            : pageSize // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PaginatedSubscriptionTiersImpl implements _PaginatedSubscriptionTiers {
  const _$PaginatedSubscriptionTiersImpl({
    required final List<AdminSubscriptionTier> items,
    required this.total,
    required this.page,
    required this.pageSize,
  }) : _items = items;

  factory _$PaginatedSubscriptionTiersImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$PaginatedSubscriptionTiersImplFromJson(json);

  final List<AdminSubscriptionTier> _items;
  @override
  List<AdminSubscriptionTier> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final int total;
  @override
  final int page;
  @override
  final int pageSize;

  @override
  String toString() {
    return 'PaginatedSubscriptionTiers(items: $items, total: $total, page: $page, pageSize: $pageSize)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaginatedSubscriptionTiersImpl &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_items),
    total,
    page,
    pageSize,
  );

  /// Create a copy of PaginatedSubscriptionTiers
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaginatedSubscriptionTiersImplCopyWith<_$PaginatedSubscriptionTiersImpl>
  get copyWith =>
      __$$PaginatedSubscriptionTiersImplCopyWithImpl<
        _$PaginatedSubscriptionTiersImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaginatedSubscriptionTiersImplToJson(this);
  }
}

abstract class _PaginatedSubscriptionTiers
    implements PaginatedSubscriptionTiers {
  const factory _PaginatedSubscriptionTiers({
    required final List<AdminSubscriptionTier> items,
    required final int total,
    required final int page,
    required final int pageSize,
  }) = _$PaginatedSubscriptionTiersImpl;

  factory _PaginatedSubscriptionTiers.fromJson(Map<String, dynamic> json) =
      _$PaginatedSubscriptionTiersImpl.fromJson;

  @override
  List<AdminSubscriptionTier> get items;
  @override
  int get total;
  @override
  int get page;
  @override
  int get pageSize;

  /// Create a copy of PaginatedSubscriptionTiers
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaginatedSubscriptionTiersImplCopyWith<_$PaginatedSubscriptionTiersImpl>
  get copyWith => throw _privateConstructorUsedError;
}

UserSubscription _$UserSubscriptionFromJson(Map<String, dynamic> json) {
  return _UserSubscription.fromJson(json);
}

/// @nodoc
mixin _$UserSubscription {
  String get userId => throw _privateConstructorUsedError;
  String get userEmail => throw _privateConstructorUsedError;
  String get tierId => throw _privateConstructorUsedError;
  String get tierName => throw _privateConstructorUsedError;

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
  $Res call({String userId, String userEmail, String tierId, String tierName});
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
    Object? userEmail = null,
    Object? tierId = null,
    Object? tierName = null,
  }) {
    return _then(
      _value.copyWith(
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            userEmail: null == userEmail
                ? _value.userEmail
                : userEmail // ignore: cast_nullable_to_non_nullable
                      as String,
            tierId: null == tierId
                ? _value.tierId
                : tierId // ignore: cast_nullable_to_non_nullable
                      as String,
            tierName: null == tierName
                ? _value.tierName
                : tierName // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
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
  $Res call({String userId, String userEmail, String tierId, String tierName});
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
    Object? userEmail = null,
    Object? tierId = null,
    Object? tierName = null,
  }) {
    return _then(
      _$UserSubscriptionImpl(
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        userEmail: null == userEmail
            ? _value.userEmail
            : userEmail // ignore: cast_nullable_to_non_nullable
                  as String,
        tierId: null == tierId
            ? _value.tierId
            : tierId // ignore: cast_nullable_to_non_nullable
                  as String,
        tierName: null == tierName
            ? _value.tierName
            : tierName // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UserSubscriptionImpl implements _UserSubscription {
  const _$UserSubscriptionImpl({
    required this.userId,
    required this.userEmail,
    required this.tierId,
    required this.tierName,
  });

  factory _$UserSubscriptionImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserSubscriptionImplFromJson(json);

  @override
  final String userId;
  @override
  final String userEmail;
  @override
  final String tierId;
  @override
  final String tierName;

  @override
  String toString() {
    return 'UserSubscription(userId: $userId, userEmail: $userEmail, tierId: $tierId, tierName: $tierName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserSubscriptionImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.userEmail, userEmail) ||
                other.userEmail == userEmail) &&
            (identical(other.tierId, tierId) || other.tierId == tierId) &&
            (identical(other.tierName, tierName) ||
                other.tierName == tierName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, userId, userEmail, tierId, tierName);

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

abstract class _UserSubscription implements UserSubscription {
  const factory _UserSubscription({
    required final String userId,
    required final String userEmail,
    required final String tierId,
    required final String tierName,
  }) = _$UserSubscriptionImpl;

  factory _UserSubscription.fromJson(Map<String, dynamic> json) =
      _$UserSubscriptionImpl.fromJson;

  @override
  String get userId;
  @override
  String get userEmail;
  @override
  String get tierId;
  @override
  String get tierName;

  /// Create a copy of UserSubscription
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserSubscriptionImplCopyWith<_$UserSubscriptionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PaginatedUserSubscriptions _$PaginatedUserSubscriptionsFromJson(
  Map<String, dynamic> json,
) {
  return _PaginatedUserSubscriptions.fromJson(json);
}

/// @nodoc
mixin _$PaginatedUserSubscriptions {
  List<UserSubscription> get items => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  int get page => throw _privateConstructorUsedError;
  int get pageSize => throw _privateConstructorUsedError;

  /// Serializes this PaginatedUserSubscriptions to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PaginatedUserSubscriptions
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaginatedUserSubscriptionsCopyWith<PaginatedUserSubscriptions>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaginatedUserSubscriptionsCopyWith<$Res> {
  factory $PaginatedUserSubscriptionsCopyWith(
    PaginatedUserSubscriptions value,
    $Res Function(PaginatedUserSubscriptions) then,
  ) =
      _$PaginatedUserSubscriptionsCopyWithImpl<
        $Res,
        PaginatedUserSubscriptions
      >;
  @useResult
  $Res call({List<UserSubscription> items, int total, int page, int pageSize});
}

/// @nodoc
class _$PaginatedUserSubscriptionsCopyWithImpl<
  $Res,
  $Val extends PaginatedUserSubscriptions
>
    implements $PaginatedUserSubscriptionsCopyWith<$Res> {
  _$PaginatedUserSubscriptionsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PaginatedUserSubscriptions
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? total = null,
    Object? page = null,
    Object? pageSize = null,
  }) {
    return _then(
      _value.copyWith(
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<UserSubscription>,
            total: null == total
                ? _value.total
                : total // ignore: cast_nullable_to_non_nullable
                      as int,
            page: null == page
                ? _value.page
                : page // ignore: cast_nullable_to_non_nullable
                      as int,
            pageSize: null == pageSize
                ? _value.pageSize
                : pageSize // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PaginatedUserSubscriptionsImplCopyWith<$Res>
    implements $PaginatedUserSubscriptionsCopyWith<$Res> {
  factory _$$PaginatedUserSubscriptionsImplCopyWith(
    _$PaginatedUserSubscriptionsImpl value,
    $Res Function(_$PaginatedUserSubscriptionsImpl) then,
  ) = __$$PaginatedUserSubscriptionsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<UserSubscription> items, int total, int page, int pageSize});
}

/// @nodoc
class __$$PaginatedUserSubscriptionsImplCopyWithImpl<$Res>
    extends
        _$PaginatedUserSubscriptionsCopyWithImpl<
          $Res,
          _$PaginatedUserSubscriptionsImpl
        >
    implements _$$PaginatedUserSubscriptionsImplCopyWith<$Res> {
  __$$PaginatedUserSubscriptionsImplCopyWithImpl(
    _$PaginatedUserSubscriptionsImpl _value,
    $Res Function(_$PaginatedUserSubscriptionsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PaginatedUserSubscriptions
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? total = null,
    Object? page = null,
    Object? pageSize = null,
  }) {
    return _then(
      _$PaginatedUserSubscriptionsImpl(
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<UserSubscription>,
        total: null == total
            ? _value.total
            : total // ignore: cast_nullable_to_non_nullable
                  as int,
        page: null == page
            ? _value.page
            : page // ignore: cast_nullable_to_non_nullable
                  as int,
        pageSize: null == pageSize
            ? _value.pageSize
            : pageSize // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PaginatedUserSubscriptionsImpl implements _PaginatedUserSubscriptions {
  const _$PaginatedUserSubscriptionsImpl({
    required final List<UserSubscription> items,
    required this.total,
    required this.page,
    required this.pageSize,
  }) : _items = items;

  factory _$PaginatedUserSubscriptionsImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$PaginatedUserSubscriptionsImplFromJson(json);

  final List<UserSubscription> _items;
  @override
  List<UserSubscription> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final int total;
  @override
  final int page;
  @override
  final int pageSize;

  @override
  String toString() {
    return 'PaginatedUserSubscriptions(items: $items, total: $total, page: $page, pageSize: $pageSize)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaginatedUserSubscriptionsImpl &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_items),
    total,
    page,
    pageSize,
  );

  /// Create a copy of PaginatedUserSubscriptions
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaginatedUserSubscriptionsImplCopyWith<_$PaginatedUserSubscriptionsImpl>
  get copyWith =>
      __$$PaginatedUserSubscriptionsImplCopyWithImpl<
        _$PaginatedUserSubscriptionsImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaginatedUserSubscriptionsImplToJson(this);
  }
}

abstract class _PaginatedUserSubscriptions
    implements PaginatedUserSubscriptions {
  const factory _PaginatedUserSubscriptions({
    required final List<UserSubscription> items,
    required final int total,
    required final int page,
    required final int pageSize,
  }) = _$PaginatedUserSubscriptionsImpl;

  factory _PaginatedUserSubscriptions.fromJson(Map<String, dynamic> json) =
      _$PaginatedUserSubscriptionsImpl.fromJson;

  @override
  List<UserSubscription> get items;
  @override
  int get total;
  @override
  int get page;
  @override
  int get pageSize;

  /// Create a copy of PaginatedUserSubscriptions
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaginatedUserSubscriptionsImplCopyWith<_$PaginatedUserSubscriptionsImpl>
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
  final DateTime createdAt;

  @override
  String toString() {
    return 'AdminCollection(id: $id, name: $name, owners: $owners, memberCount: $memberCount, createdAt: $createdAt)';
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
  String get supportUrl => throw _privateConstructorUsedError;
  String get privacyUrl => throw _privateConstructorUsedError;
  String? get logoUrl => throw _privateConstructorUsedError;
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
    String supportUrl,
    String privacyUrl,
    String? logoUrl,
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
    Object? supportUrl = null,
    Object? privacyUrl = null,
    Object? logoUrl = freezed,
    Object? supportLinks = null,
    Object? helpLinks = freezed,
  }) {
    return _then(
      _value.copyWith(
            appName: null == appName
                ? _value.appName
                : appName // ignore: cast_nullable_to_non_nullable
                      as String,
            supportUrl: null == supportUrl
                ? _value.supportUrl
                : supportUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            privacyUrl: null == privacyUrl
                ? _value.privacyUrl
                : privacyUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            logoUrl: freezed == logoUrl
                ? _value.logoUrl
                : logoUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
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
    String supportUrl,
    String privacyUrl,
    String? logoUrl,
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
    Object? supportUrl = null,
    Object? privacyUrl = null,
    Object? logoUrl = freezed,
    Object? supportLinks = null,
    Object? helpLinks = freezed,
  }) {
    return _then(
      _$BrandingSettingsImpl(
        appName: null == appName
            ? _value.appName
            : appName // ignore: cast_nullable_to_non_nullable
                  as String,
        supportUrl: null == supportUrl
            ? _value.supportUrl
            : supportUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        privacyUrl: null == privacyUrl
            ? _value.privacyUrl
            : privacyUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        logoUrl: freezed == logoUrl
            ? _value.logoUrl
            : logoUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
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
    required this.appName,
    this.supportUrl = '',
    this.privacyUrl = '',
    this.logoUrl,
    final List<SupportLink> supportLinks = const [],
    this.helpLinks,
  }) : _supportLinks = supportLinks;

  factory _$BrandingSettingsImpl.fromJson(Map<String, dynamic> json) =>
      _$$BrandingSettingsImplFromJson(json);

  @override
  final String appName;
  @override
  @JsonKey()
  final String supportUrl;
  @override
  @JsonKey()
  final String privacyUrl;
  @override
  final String? logoUrl;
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
    return 'BrandingSettings(appName: $appName, supportUrl: $supportUrl, privacyUrl: $privacyUrl, logoUrl: $logoUrl, supportLinks: $supportLinks, helpLinks: $helpLinks)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BrandingSettingsImpl &&
            (identical(other.appName, appName) || other.appName == appName) &&
            (identical(other.supportUrl, supportUrl) ||
                other.supportUrl == supportUrl) &&
            (identical(other.privacyUrl, privacyUrl) ||
                other.privacyUrl == privacyUrl) &&
            (identical(other.logoUrl, logoUrl) || other.logoUrl == logoUrl) &&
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
    supportUrl,
    privacyUrl,
    logoUrl,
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
    required final String appName,
    final String supportUrl,
    final String privacyUrl,
    final String? logoUrl,
    final List<SupportLink> supportLinks,
    final HelpLinks? helpLinks,
  }) = _$BrandingSettingsImpl;

  factory _BrandingSettings.fromJson(Map<String, dynamic> json) =
      _$BrandingSettingsImpl.fromJson;

  @override
  String get appName;
  @override
  String get supportUrl;
  @override
  String get privacyUrl;
  @override
  String? get logoUrl;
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
  String get supportUrl => throw _privateConstructorUsedError;
  String get privacyUrl => throw _privateConstructorUsedError;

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
  $Res call({String appName, String supportUrl, String privacyUrl});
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
  $Res call({
    Object? appName = null,
    Object? supportUrl = null,
    Object? privacyUrl = null,
  }) {
    return _then(
      _value.copyWith(
            appName: null == appName
                ? _value.appName
                : appName // ignore: cast_nullable_to_non_nullable
                      as String,
            supportUrl: null == supportUrl
                ? _value.supportUrl
                : supportUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            privacyUrl: null == privacyUrl
                ? _value.privacyUrl
                : privacyUrl // ignore: cast_nullable_to_non_nullable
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
  $Res call({String appName, String supportUrl, String privacyUrl});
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
  $Res call({
    Object? appName = null,
    Object? supportUrl = null,
    Object? privacyUrl = null,
  }) {
    return _then(
      _$BrandingInputImpl(
        appName: null == appName
            ? _value.appName
            : appName // ignore: cast_nullable_to_non_nullable
                  as String,
        supportUrl: null == supportUrl
            ? _value.supportUrl
            : supportUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        privacyUrl: null == privacyUrl
            ? _value.privacyUrl
            : privacyUrl // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BrandingInputImpl implements _BrandingInput {
  const _$BrandingInputImpl({
    required this.appName,
    required this.supportUrl,
    required this.privacyUrl,
  });

  factory _$BrandingInputImpl.fromJson(Map<String, dynamic> json) =>
      _$$BrandingInputImplFromJson(json);

  @override
  final String appName;
  @override
  final String supportUrl;
  @override
  final String privacyUrl;

  @override
  String toString() {
    return 'BrandingInput(appName: $appName, supportUrl: $supportUrl, privacyUrl: $privacyUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BrandingInputImpl &&
            (identical(other.appName, appName) || other.appName == appName) &&
            (identical(other.supportUrl, supportUrl) ||
                other.supportUrl == supportUrl) &&
            (identical(other.privacyUrl, privacyUrl) ||
                other.privacyUrl == privacyUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, appName, supportUrl, privacyUrl);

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
  const factory _BrandingInput({
    required final String appName,
    required final String supportUrl,
    required final String privacyUrl,
  }) = _$BrandingInputImpl;

  factory _BrandingInput.fromJson(Map<String, dynamic> json) =
      _$BrandingInputImpl.fromJson;

  @override
  String get appName;
  @override
  String get supportUrl;
  @override
  String get privacyUrl;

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
  $Res call({String mode, String customHtml});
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
  $Res call({Object? mode = null, Object? customHtml = null}) {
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
  $Res call({String mode, String customHtml});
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
  $Res call({Object? mode = null, Object? customHtml = null}) {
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
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LandingPageContentImpl implements _LandingPageContent {
  const _$LandingPageContentImpl({this.mode = 'visual', this.customHtml = ''});

  factory _$LandingPageContentImpl.fromJson(Map<String, dynamic> json) =>
      _$$LandingPageContentImplFromJson(json);

  @override
  @JsonKey()
  final String mode;
  @override
  @JsonKey()
  final String customHtml;

  @override
  String toString() {
    return 'LandingPageContent(mode: $mode, customHtml: $customHtml)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LandingPageContentImpl &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.customHtml, customHtml) ||
                other.customHtml == customHtml));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, mode, customHtml);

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
  }) = _$LandingPageContentImpl;

  factory _LandingPageContent.fromJson(Map<String, dynamic> json) =
      _$LandingPageContentImpl.fromJson;

  @override
  String get mode;
  @override
  String get customHtml;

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
  String get name => throw _privateConstructorUsedError;
  String get clientId => throw _privateConstructorUsedError;
  String? get clientSecret => throw _privateConstructorUsedError;
  String? get callbackUrl => throw _privateConstructorUsedError;
  bool get enabled => throw _privateConstructorUsedError;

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
    String name,
    String clientId,
    String? clientSecret,
    String? callbackUrl,
    bool enabled,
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
    Object? name = null,
    Object? clientId = null,
    Object? clientSecret = freezed,
    Object? callbackUrl = freezed,
    Object? enabled = null,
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
            clientId: null == clientId
                ? _value.clientId
                : clientId // ignore: cast_nullable_to_non_nullable
                      as String,
            clientSecret: freezed == clientSecret
                ? _value.clientSecret
                : clientSecret // ignore: cast_nullable_to_non_nullable
                      as String?,
            callbackUrl: freezed == callbackUrl
                ? _value.callbackUrl
                : callbackUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            enabled: null == enabled
                ? _value.enabled
                : enabled // ignore: cast_nullable_to_non_nullable
                      as bool,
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
    String name,
    String clientId,
    String? clientSecret,
    String? callbackUrl,
    bool enabled,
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
    Object? name = null,
    Object? clientId = null,
    Object? clientSecret = freezed,
    Object? callbackUrl = freezed,
    Object? enabled = null,
  }) {
    return _then(
      _$AuthProviderImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        clientId: null == clientId
            ? _value.clientId
            : clientId // ignore: cast_nullable_to_non_nullable
                  as String,
        clientSecret: freezed == clientSecret
            ? _value.clientSecret
            : clientSecret // ignore: cast_nullable_to_non_nullable
                  as String?,
        callbackUrl: freezed == callbackUrl
            ? _value.callbackUrl
            : callbackUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        enabled: null == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AuthProviderImpl implements _AuthProvider {
  const _$AuthProviderImpl({
    required this.id,
    required this.name,
    required this.clientId,
    this.clientSecret,
    this.callbackUrl,
    this.enabled = false,
  });

  factory _$AuthProviderImpl.fromJson(Map<String, dynamic> json) =>
      _$$AuthProviderImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String clientId;
  @override
  final String? clientSecret;
  @override
  final String? callbackUrl;
  @override
  @JsonKey()
  final bool enabled;

  @override
  String toString() {
    return 'AuthProvider(id: $id, name: $name, clientId: $clientId, clientSecret: $clientSecret, callbackUrl: $callbackUrl, enabled: $enabled)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthProviderImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.clientId, clientId) ||
                other.clientId == clientId) &&
            (identical(other.clientSecret, clientSecret) ||
                other.clientSecret == clientSecret) &&
            (identical(other.callbackUrl, callbackUrl) ||
                other.callbackUrl == callbackUrl) &&
            (identical(other.enabled, enabled) || other.enabled == enabled));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    clientId,
    clientSecret,
    callbackUrl,
    enabled,
  );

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
    required final String id,
    required final String name,
    required final String clientId,
    final String? clientSecret,
    final String? callbackUrl,
    final bool enabled,
  }) = _$AuthProviderImpl;

  factory _AuthProvider.fromJson(Map<String, dynamic> json) =
      _$AuthProviderImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get clientId;
  @override
  String? get clientSecret;
  @override
  String? get callbackUrl;
  @override
  bool get enabled;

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
  String get name => throw _privateConstructorUsedError;
  String get clientId => throw _privateConstructorUsedError;
  String get clientSecret => throw _privateConstructorUsedError;
  String? get callbackUrl => throw _privateConstructorUsedError;
  bool get enabled => throw _privateConstructorUsedError;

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
    String name,
    String clientId,
    String clientSecret,
    String? callbackUrl,
    bool enabled,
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
    Object? name = null,
    Object? clientId = null,
    Object? clientSecret = null,
    Object? callbackUrl = freezed,
    Object? enabled = null,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            clientId: null == clientId
                ? _value.clientId
                : clientId // ignore: cast_nullable_to_non_nullable
                      as String,
            clientSecret: null == clientSecret
                ? _value.clientSecret
                : clientSecret // ignore: cast_nullable_to_non_nullable
                      as String,
            callbackUrl: freezed == callbackUrl
                ? _value.callbackUrl
                : callbackUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            enabled: null == enabled
                ? _value.enabled
                : enabled // ignore: cast_nullable_to_non_nullable
                      as bool,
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
    String name,
    String clientId,
    String clientSecret,
    String? callbackUrl,
    bool enabled,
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
    Object? name = null,
    Object? clientId = null,
    Object? clientSecret = null,
    Object? callbackUrl = freezed,
    Object? enabled = null,
  }) {
    return _then(
      _$AuthProviderInputImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        clientId: null == clientId
            ? _value.clientId
            : clientId // ignore: cast_nullable_to_non_nullable
                  as String,
        clientSecret: null == clientSecret
            ? _value.clientSecret
            : clientSecret // ignore: cast_nullable_to_non_nullable
                  as String,
        callbackUrl: freezed == callbackUrl
            ? _value.callbackUrl
            : callbackUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        enabled: null == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AuthProviderInputImpl implements _AuthProviderInput {
  const _$AuthProviderInputImpl({
    required this.name,
    required this.clientId,
    required this.clientSecret,
    this.callbackUrl,
    this.enabled = true,
  });

  factory _$AuthProviderInputImpl.fromJson(Map<String, dynamic> json) =>
      _$$AuthProviderInputImplFromJson(json);

  @override
  final String name;
  @override
  final String clientId;
  @override
  final String clientSecret;
  @override
  final String? callbackUrl;
  @override
  @JsonKey()
  final bool enabled;

  @override
  String toString() {
    return 'AuthProviderInput(name: $name, clientId: $clientId, clientSecret: $clientSecret, callbackUrl: $callbackUrl, enabled: $enabled)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthProviderInputImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.clientId, clientId) ||
                other.clientId == clientId) &&
            (identical(other.clientSecret, clientSecret) ||
                other.clientSecret == clientSecret) &&
            (identical(other.callbackUrl, callbackUrl) ||
                other.callbackUrl == callbackUrl) &&
            (identical(other.enabled, enabled) || other.enabled == enabled));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    clientId,
    clientSecret,
    callbackUrl,
    enabled,
  );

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
    required final String name,
    required final String clientId,
    required final String clientSecret,
    final String? callbackUrl,
    final bool enabled,
  }) = _$AuthProviderInputImpl;

  factory _AuthProviderInput.fromJson(Map<String, dynamic> json) =
      _$AuthProviderInputImpl.fromJson;

  @override
  String get name;
  @override
  String get clientId;
  @override
  String get clientSecret;
  @override
  String? get callbackUrl;
  @override
  bool get enabled;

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
  Map<String, dynamic> get settings => throw _privateConstructorUsedError;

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
  $Res call({Map<String, dynamic> settings});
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
  $Res call({Object? settings = null}) {
    return _then(
      _value.copyWith(
            settings: null == settings
                ? _value.settings
                : settings // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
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
  $Res call({Map<String, dynamic> settings});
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
  $Res call({Object? settings = null}) {
    return _then(
      _$McpConfigImpl(
        settings: null == settings
            ? _value._settings
            : settings // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$McpConfigImpl implements _McpConfig {
  const _$McpConfigImpl({final Map<String, dynamic> settings = const {}})
    : _settings = settings;

  factory _$McpConfigImpl.fromJson(Map<String, dynamic> json) =>
      _$$McpConfigImplFromJson(json);

  final Map<String, dynamic> _settings;
  @override
  @JsonKey()
  Map<String, dynamic> get settings {
    if (_settings is EqualUnmodifiableMapView) return _settings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_settings);
  }

  @override
  String toString() {
    return 'McpConfig(settings: $settings)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$McpConfigImpl &&
            const DeepCollectionEquality().equals(other._settings, _settings));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_settings));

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
  const factory _McpConfig({final Map<String, dynamic> settings}) =
      _$McpConfigImpl;

  factory _McpConfig.fromJson(Map<String, dynamic> json) =
      _$McpConfigImpl.fromJson;

  @override
  Map<String, dynamic> get settings;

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
  String get filename => throw _privateConstructorUsedError;
  int get size => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  String get downloadUrl => throw _privateConstructorUsedError;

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
    String filename,
    int size,
    DateTime createdAt,
    String downloadUrl,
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
    Object? filename = null,
    Object? size = null,
    Object? createdAt = null,
    Object? downloadUrl = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            filename: null == filename
                ? _value.filename
                : filename // ignore: cast_nullable_to_non_nullable
                      as String,
            size: null == size
                ? _value.size
                : size // ignore: cast_nullable_to_non_nullable
                      as int,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            downloadUrl: null == downloadUrl
                ? _value.downloadUrl
                : downloadUrl // ignore: cast_nullable_to_non_nullable
                      as String,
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
    String filename,
    int size,
    DateTime createdAt,
    String downloadUrl,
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
    Object? filename = null,
    Object? size = null,
    Object? createdAt = null,
    Object? downloadUrl = null,
  }) {
    return _then(
      _$BackupFileImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        filename: null == filename
            ? _value.filename
            : filename // ignore: cast_nullable_to_non_nullable
                  as String,
        size: null == size
            ? _value.size
            : size // ignore: cast_nullable_to_non_nullable
                  as int,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        downloadUrl: null == downloadUrl
            ? _value.downloadUrl
            : downloadUrl // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BackupFileImpl implements _BackupFile {
  const _$BackupFileImpl({
    required this.id,
    required this.filename,
    required this.size,
    required this.createdAt,
    required this.downloadUrl,
  });

  factory _$BackupFileImpl.fromJson(Map<String, dynamic> json) =>
      _$$BackupFileImplFromJson(json);

  @override
  final String id;
  @override
  final String filename;
  @override
  final int size;
  @override
  final DateTime createdAt;
  @override
  final String downloadUrl;

  @override
  String toString() {
    return 'BackupFile(id: $id, filename: $filename, size: $size, createdAt: $createdAt, downloadUrl: $downloadUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BackupFileImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.filename, filename) ||
                other.filename == filename) &&
            (identical(other.size, size) || other.size == size) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.downloadUrl, downloadUrl) ||
                other.downloadUrl == downloadUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, filename, size, createdAt, downloadUrl);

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

abstract class _BackupFile implements BackupFile {
  const factory _BackupFile({
    required final String id,
    required final String filename,
    required final int size,
    required final DateTime createdAt,
    required final String downloadUrl,
  }) = _$BackupFileImpl;

  factory _BackupFile.fromJson(Map<String, dynamic> json) =
      _$BackupFileImpl.fromJson;

  @override
  String get id;
  @override
  String get filename;
  @override
  int get size;
  @override
  DateTime get createdAt;
  @override
  String get downloadUrl;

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
  String get status => throw _privateConstructorUsedError;
  double get progress => throw _privateConstructorUsedError;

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
  $Res call({String id, String status, double progress});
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
    Object? status = null,
    Object? progress = null,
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
            progress: null == progress
                ? _value.progress
                : progress // ignore: cast_nullable_to_non_nullable
                      as double,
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
  $Res call({String id, String status, double progress});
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
    Object? status = null,
    Object? progress = null,
  }) {
    return _then(
      _$BackupJobImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        progress: null == progress
            ? _value.progress
            : progress // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BackupJobImpl implements _BackupJob {
  const _$BackupJobImpl({
    required this.id,
    required this.status,
    this.progress = 0.0,
  });

  factory _$BackupJobImpl.fromJson(Map<String, dynamic> json) =>
      _$$BackupJobImplFromJson(json);

  @override
  final String id;
  @override
  final String status;
  @override
  @JsonKey()
  final double progress;

  @override
  String toString() {
    return 'BackupJob(id: $id, status: $status, progress: $progress)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BackupJobImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.progress, progress) ||
                other.progress == progress));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, status, progress);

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

abstract class _BackupJob implements BackupJob {
  const factory _BackupJob({
    required final String id,
    required final String status,
    final double progress,
  }) = _$BackupJobImpl;

  factory _BackupJob.fromJson(Map<String, dynamic> json) =
      _$BackupJobImpl.fromJson;

  @override
  String get id;
  @override
  String get status;
  @override
  double get progress;

  /// Create a copy of BackupJob
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BackupJobImplCopyWith<_$BackupJobImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BackupExportRequest _$BackupExportRequestFromJson(Map<String, dynamic> json) {
  return _BackupExportRequest.fromJson(json);
}

/// @nodoc
mixin _$BackupExportRequest {
  List<String> get modules => throw _privateConstructorUsedError;

  /// Serializes this BackupExportRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BackupExportRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BackupExportRequestCopyWith<BackupExportRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BackupExportRequestCopyWith<$Res> {
  factory $BackupExportRequestCopyWith(
    BackupExportRequest value,
    $Res Function(BackupExportRequest) then,
  ) = _$BackupExportRequestCopyWithImpl<$Res, BackupExportRequest>;
  @useResult
  $Res call({List<String> modules});
}

/// @nodoc
class _$BackupExportRequestCopyWithImpl<$Res, $Val extends BackupExportRequest>
    implements $BackupExportRequestCopyWith<$Res> {
  _$BackupExportRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BackupExportRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? modules = null}) {
    return _then(
      _value.copyWith(
            modules: null == modules
                ? _value.modules
                : modules // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BackupExportRequestImplCopyWith<$Res>
    implements $BackupExportRequestCopyWith<$Res> {
  factory _$$BackupExportRequestImplCopyWith(
    _$BackupExportRequestImpl value,
    $Res Function(_$BackupExportRequestImpl) then,
  ) = __$$BackupExportRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<String> modules});
}

/// @nodoc
class __$$BackupExportRequestImplCopyWithImpl<$Res>
    extends _$BackupExportRequestCopyWithImpl<$Res, _$BackupExportRequestImpl>
    implements _$$BackupExportRequestImplCopyWith<$Res> {
  __$$BackupExportRequestImplCopyWithImpl(
    _$BackupExportRequestImpl _value,
    $Res Function(_$BackupExportRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BackupExportRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? modules = null}) {
    return _then(
      _$BackupExportRequestImpl(
        modules: null == modules
            ? _value._modules
            : modules // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BackupExportRequestImpl implements _BackupExportRequest {
  const _$BackupExportRequestImpl({final List<String> modules = const []})
    : _modules = modules;

  factory _$BackupExportRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$BackupExportRequestImplFromJson(json);

  final List<String> _modules;
  @override
  @JsonKey()
  List<String> get modules {
    if (_modules is EqualUnmodifiableListView) return _modules;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_modules);
  }

  @override
  String toString() {
    return 'BackupExportRequest(modules: $modules)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BackupExportRequestImpl &&
            const DeepCollectionEquality().equals(other._modules, _modules));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_modules));

  /// Create a copy of BackupExportRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BackupExportRequestImplCopyWith<_$BackupExportRequestImpl> get copyWith =>
      __$$BackupExportRequestImplCopyWithImpl<_$BackupExportRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$BackupExportRequestImplToJson(this);
  }
}

abstract class _BackupExportRequest implements BackupExportRequest {
  const factory _BackupExportRequest({final List<String> modules}) =
      _$BackupExportRequestImpl;

  factory _BackupExportRequest.fromJson(Map<String, dynamic> json) =
      _$BackupExportRequestImpl.fromJson;

  @override
  List<String> get modules;

  /// Create a copy of BackupExportRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BackupExportRequestImplCopyWith<_$BackupExportRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BackupSchedule _$BackupScheduleFromJson(Map<String, dynamic> json) {
  return _BackupSchedule.fromJson(json);
}

/// @nodoc
mixin _$BackupSchedule {
  String get id => throw _privateConstructorUsedError;
  String get label => throw _privateConstructorUsedError;
  String get cron => throw _privateConstructorUsedError;
  DateTime? get nextRun => throw _privateConstructorUsedError;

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
  $Res call({String id, String label, String cron, DateTime? nextRun});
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
    Object? label = null,
    Object? cron = null,
    Object? nextRun = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            label: null == label
                ? _value.label
                : label // ignore: cast_nullable_to_non_nullable
                      as String,
            cron: null == cron
                ? _value.cron
                : cron // ignore: cast_nullable_to_non_nullable
                      as String,
            nextRun: freezed == nextRun
                ? _value.nextRun
                : nextRun // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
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
  $Res call({String id, String label, String cron, DateTime? nextRun});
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
    Object? label = null,
    Object? cron = null,
    Object? nextRun = freezed,
  }) {
    return _then(
      _$BackupScheduleImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        label: null == label
            ? _value.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String,
        cron: null == cron
            ? _value.cron
            : cron // ignore: cast_nullable_to_non_nullable
                  as String,
        nextRun: freezed == nextRun
            ? _value.nextRun
            : nextRun // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BackupScheduleImpl implements _BackupSchedule {
  const _$BackupScheduleImpl({
    required this.id,
    required this.label,
    required this.cron,
    this.nextRun,
  });

  factory _$BackupScheduleImpl.fromJson(Map<String, dynamic> json) =>
      _$$BackupScheduleImplFromJson(json);

  @override
  final String id;
  @override
  final String label;
  @override
  final String cron;
  @override
  final DateTime? nextRun;

  @override
  String toString() {
    return 'BackupSchedule(id: $id, label: $label, cron: $cron, nextRun: $nextRun)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BackupScheduleImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.cron, cron) || other.cron == cron) &&
            (identical(other.nextRun, nextRun) || other.nextRun == nextRun));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, label, cron, nextRun);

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
    required final String label,
    required final String cron,
    final DateTime? nextRun,
  }) = _$BackupScheduleImpl;

  factory _BackupSchedule.fromJson(Map<String, dynamic> json) =
      _$BackupScheduleImpl.fromJson;

  @override
  String get id;
  @override
  String get label;
  @override
  String get cron;
  @override
  DateTime? get nextRun;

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
  String get label => throw _privateConstructorUsedError;
  String get cron => throw _privateConstructorUsedError;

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
  $Res call({String label, String cron});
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
  $Res call({Object? label = null, Object? cron = null}) {
    return _then(
      _value.copyWith(
            label: null == label
                ? _value.label
                : label // ignore: cast_nullable_to_non_nullable
                      as String,
            cron: null == cron
                ? _value.cron
                : cron // ignore: cast_nullable_to_non_nullable
                      as String,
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
  $Res call({String label, String cron});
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
  $Res call({Object? label = null, Object? cron = null}) {
    return _then(
      _$BackupScheduleInputImpl(
        label: null == label
            ? _value.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String,
        cron: null == cron
            ? _value.cron
            : cron // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BackupScheduleInputImpl implements _BackupScheduleInput {
  const _$BackupScheduleInputImpl({required this.label, required this.cron});

  factory _$BackupScheduleInputImpl.fromJson(Map<String, dynamic> json) =>
      _$$BackupScheduleInputImplFromJson(json);

  @override
  final String label;
  @override
  final String cron;

  @override
  String toString() {
    return 'BackupScheduleInput(label: $label, cron: $cron)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BackupScheduleInputImpl &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.cron, cron) || other.cron == cron));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, label, cron);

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
    required final String label,
    required final String cron,
  }) = _$BackupScheduleInputImpl;

  factory _BackupScheduleInput.fromJson(Map<String, dynamic> json) =
      _$BackupScheduleInputImpl.fromJson;

  @override
  String get label;
  @override
  String get cron;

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
  bool get enabled => throw _privateConstructorUsedError;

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
  $Res call({String id, String name, String description, bool enabled});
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
    Object? enabled = null,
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
            enabled: null == enabled
                ? _value.enabled
                : enabled // ignore: cast_nullable_to_non_nullable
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
  $Res call({String id, String name, String description, bool enabled});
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
    Object? enabled = null,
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
        enabled: null == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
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
    required this.description,
    this.enabled = false,
  });

  factory _$AppModuleImpl.fromJson(Map<String, dynamic> json) =>
      _$$AppModuleImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String description;
  @override
  @JsonKey()
  final bool enabled;

  @override
  String toString() {
    return 'AppModule(id: $id, name: $name, description: $description, enabled: $enabled)';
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
            (identical(other.enabled, enabled) || other.enabled == enabled));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, description, enabled);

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
    required final String description,
    final bool enabled,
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
  bool get enabled;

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
