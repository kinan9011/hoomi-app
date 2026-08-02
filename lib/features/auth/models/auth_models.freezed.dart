// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

LoginRequest _$LoginRequestFromJson(Map<String, dynamic> json) {
  return _LoginRequest.fromJson(json);
}

/// @nodoc
mixin _$LoginRequest {
  @JsonKey(name: 'username')
  String get email => throw _privateConstructorUsedError;
  String get password => throw _privateConstructorUsedError;
  bool get stayLoggedIn => throw _privateConstructorUsedError;

  /// Serializes this LoginRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LoginRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LoginRequestCopyWith<LoginRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoginRequestCopyWith<$Res> {
  factory $LoginRequestCopyWith(
    LoginRequest value,
    $Res Function(LoginRequest) then,
  ) = _$LoginRequestCopyWithImpl<$Res, LoginRequest>;
  @useResult
  $Res call({
    @JsonKey(name: 'username') String email,
    String password,
    bool stayLoggedIn,
  });
}

/// @nodoc
class _$LoginRequestCopyWithImpl<$Res, $Val extends LoginRequest>
    implements $LoginRequestCopyWith<$Res> {
  _$LoginRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LoginRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? password = null,
    Object? stayLoggedIn = null,
  }) {
    return _then(
      _value.copyWith(
            email: null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String,
            password: null == password
                ? _value.password
                : password // ignore: cast_nullable_to_non_nullable
                      as String,
            stayLoggedIn: null == stayLoggedIn
                ? _value.stayLoggedIn
                : stayLoggedIn // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LoginRequestImplCopyWith<$Res>
    implements $LoginRequestCopyWith<$Res> {
  factory _$$LoginRequestImplCopyWith(
    _$LoginRequestImpl value,
    $Res Function(_$LoginRequestImpl) then,
  ) = __$$LoginRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'username') String email,
    String password,
    bool stayLoggedIn,
  });
}

/// @nodoc
class __$$LoginRequestImplCopyWithImpl<$Res>
    extends _$LoginRequestCopyWithImpl<$Res, _$LoginRequestImpl>
    implements _$$LoginRequestImplCopyWith<$Res> {
  __$$LoginRequestImplCopyWithImpl(
    _$LoginRequestImpl _value,
    $Res Function(_$LoginRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LoginRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? password = null,
    Object? stayLoggedIn = null,
  }) {
    return _then(
      _$LoginRequestImpl(
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        password: null == password
            ? _value.password
            : password // ignore: cast_nullable_to_non_nullable
                  as String,
        stayLoggedIn: null == stayLoggedIn
            ? _value.stayLoggedIn
            : stayLoggedIn // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LoginRequestImpl implements _LoginRequest {
  const _$LoginRequestImpl({
    @JsonKey(name: 'username') required this.email,
    required this.password,
    required this.stayLoggedIn,
  });

  factory _$LoginRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$LoginRequestImplFromJson(json);

  @override
  @JsonKey(name: 'username')
  final String email;
  @override
  final String password;
  @override
  final bool stayLoggedIn;

  @override
  String toString() {
    return 'LoginRequest(email: $email, password: $password, stayLoggedIn: $stayLoggedIn)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginRequestImpl &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.stayLoggedIn, stayLoggedIn) ||
                other.stayLoggedIn == stayLoggedIn));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, email, password, stayLoggedIn);

  /// Create a copy of LoginRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginRequestImplCopyWith<_$LoginRequestImpl> get copyWith =>
      __$$LoginRequestImplCopyWithImpl<_$LoginRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LoginRequestImplToJson(this);
  }
}

abstract class _LoginRequest implements LoginRequest {
  const factory _LoginRequest({
    @JsonKey(name: 'username') required final String email,
    required final String password,
    required final bool stayLoggedIn,
  }) = _$LoginRequestImpl;

  factory _LoginRequest.fromJson(Map<String, dynamic> json) =
      _$LoginRequestImpl.fromJson;

  @override
  @JsonKey(name: 'username')
  String get email;
  @override
  String get password;
  @override
  bool get stayLoggedIn;

  /// Create a copy of LoginRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoginRequestImplCopyWith<_$LoginRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RegisterRequest _$RegisterRequestFromJson(Map<String, dynamic> json) {
  return _RegisterRequest.fromJson(json);
}

/// @nodoc
mixin _$RegisterRequest {
  String? get token => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get password => throw _privateConstructorUsedError;

  /// Serializes this RegisterRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RegisterRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RegisterRequestCopyWith<RegisterRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RegisterRequestCopyWith<$Res> {
  factory $RegisterRequestCopyWith(
    RegisterRequest value,
    $Res Function(RegisterRequest) then,
  ) = _$RegisterRequestCopyWithImpl<$Res, RegisterRequest>;
  @useResult
  $Res call({String? token, String name, String email, String password});
}

/// @nodoc
class _$RegisterRequestCopyWithImpl<$Res, $Val extends RegisterRequest>
    implements $RegisterRequestCopyWith<$Res> {
  _$RegisterRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RegisterRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? token = freezed,
    Object? name = null,
    Object? email = null,
    Object? password = null,
  }) {
    return _then(
      _value.copyWith(
            token: freezed == token
                ? _value.token
                : token // ignore: cast_nullable_to_non_nullable
                      as String?,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            email: null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String,
            password: null == password
                ? _value.password
                : password // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RegisterRequestImplCopyWith<$Res>
    implements $RegisterRequestCopyWith<$Res> {
  factory _$$RegisterRequestImplCopyWith(
    _$RegisterRequestImpl value,
    $Res Function(_$RegisterRequestImpl) then,
  ) = __$$RegisterRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? token, String name, String email, String password});
}

/// @nodoc
class __$$RegisterRequestImplCopyWithImpl<$Res>
    extends _$RegisterRequestCopyWithImpl<$Res, _$RegisterRequestImpl>
    implements _$$RegisterRequestImplCopyWith<$Res> {
  __$$RegisterRequestImplCopyWithImpl(
    _$RegisterRequestImpl _value,
    $Res Function(_$RegisterRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RegisterRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? token = freezed,
    Object? name = null,
    Object? email = null,
    Object? password = null,
  }) {
    return _then(
      _$RegisterRequestImpl(
        token: freezed == token
            ? _value.token
            : token // ignore: cast_nullable_to_non_nullable
                  as String?,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        password: null == password
            ? _value.password
            : password // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RegisterRequestImpl implements _RegisterRequest {
  const _$RegisterRequestImpl({
    this.token,
    required this.name,
    required this.email,
    required this.password,
  });

  factory _$RegisterRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$RegisterRequestImplFromJson(json);

  @override
  final String? token;
  @override
  final String name;
  @override
  final String email;
  @override
  final String password;

  @override
  String toString() {
    return 'RegisterRequest(token: $token, name: $name, email: $email, password: $password)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RegisterRequestImpl &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.password, password) ||
                other.password == password));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, token, name, email, password);

  /// Create a copy of RegisterRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RegisterRequestImplCopyWith<_$RegisterRequestImpl> get copyWith =>
      __$$RegisterRequestImplCopyWithImpl<_$RegisterRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$RegisterRequestImplToJson(this);
  }
}

abstract class _RegisterRequest implements RegisterRequest {
  const factory _RegisterRequest({
    final String? token,
    required final String name,
    required final String email,
    required final String password,
  }) = _$RegisterRequestImpl;

  factory _RegisterRequest.fromJson(Map<String, dynamic> json) =
      _$RegisterRequestImpl.fromJson;

  @override
  String? get token;
  @override
  String get name;
  @override
  String get email;
  @override
  String get password;

  /// Create a copy of RegisterRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RegisterRequestImplCopyWith<_$RegisterRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TokenResponse _$TokenResponseFromJson(Map<String, dynamic> json) {
  return _TokenResponse.fromJson(json);
}

/// @nodoc
mixin _$TokenResponse {
  String get token => throw _privateConstructorUsedError;
  DateTime get expiresAt => throw _privateConstructorUsedError;
  String? get attachmentToken => throw _privateConstructorUsedError;
  bool get twoFactorRequired => throw _privateConstructorUsedError;

  /// Serializes this TokenResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TokenResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TokenResponseCopyWith<TokenResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TokenResponseCopyWith<$Res> {
  factory $TokenResponseCopyWith(
    TokenResponse value,
    $Res Function(TokenResponse) then,
  ) = _$TokenResponseCopyWithImpl<$Res, TokenResponse>;
  @useResult
  $Res call({
    String token,
    DateTime expiresAt,
    String? attachmentToken,
    bool twoFactorRequired,
  });
}

/// @nodoc
class _$TokenResponseCopyWithImpl<$Res, $Val extends TokenResponse>
    implements $TokenResponseCopyWith<$Res> {
  _$TokenResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TokenResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? token = null,
    Object? expiresAt = null,
    Object? attachmentToken = freezed,
    Object? twoFactorRequired = null,
  }) {
    return _then(
      _value.copyWith(
            token: null == token
                ? _value.token
                : token // ignore: cast_nullable_to_non_nullable
                      as String,
            expiresAt: null == expiresAt
                ? _value.expiresAt
                : expiresAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            attachmentToken: freezed == attachmentToken
                ? _value.attachmentToken
                : attachmentToken // ignore: cast_nullable_to_non_nullable
                      as String?,
            twoFactorRequired: null == twoFactorRequired
                ? _value.twoFactorRequired
                : twoFactorRequired // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TokenResponseImplCopyWith<$Res>
    implements $TokenResponseCopyWith<$Res> {
  factory _$$TokenResponseImplCopyWith(
    _$TokenResponseImpl value,
    $Res Function(_$TokenResponseImpl) then,
  ) = __$$TokenResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String token,
    DateTime expiresAt,
    String? attachmentToken,
    bool twoFactorRequired,
  });
}

/// @nodoc
class __$$TokenResponseImplCopyWithImpl<$Res>
    extends _$TokenResponseCopyWithImpl<$Res, _$TokenResponseImpl>
    implements _$$TokenResponseImplCopyWith<$Res> {
  __$$TokenResponseImplCopyWithImpl(
    _$TokenResponseImpl _value,
    $Res Function(_$TokenResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TokenResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? token = null,
    Object? expiresAt = null,
    Object? attachmentToken = freezed,
    Object? twoFactorRequired = null,
  }) {
    return _then(
      _$TokenResponseImpl(
        token: null == token
            ? _value.token
            : token // ignore: cast_nullable_to_non_nullable
                  as String,
        expiresAt: null == expiresAt
            ? _value.expiresAt
            : expiresAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        attachmentToken: freezed == attachmentToken
            ? _value.attachmentToken
            : attachmentToken // ignore: cast_nullable_to_non_nullable
                  as String?,
        twoFactorRequired: null == twoFactorRequired
            ? _value.twoFactorRequired
            : twoFactorRequired // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TokenResponseImpl implements _TokenResponse {
  const _$TokenResponseImpl({
    required this.token,
    required this.expiresAt,
    this.attachmentToken,
    this.twoFactorRequired = false,
  });

  factory _$TokenResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$TokenResponseImplFromJson(json);

  @override
  final String token;
  @override
  final DateTime expiresAt;
  @override
  final String? attachmentToken;
  @override
  @JsonKey()
  final bool twoFactorRequired;

  @override
  String toString() {
    return 'TokenResponse(token: $token, expiresAt: $expiresAt, attachmentToken: $attachmentToken, twoFactorRequired: $twoFactorRequired)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TokenResponseImpl &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.attachmentToken, attachmentToken) ||
                other.attachmentToken == attachmentToken) &&
            (identical(other.twoFactorRequired, twoFactorRequired) ||
                other.twoFactorRequired == twoFactorRequired));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    token,
    expiresAt,
    attachmentToken,
    twoFactorRequired,
  );

  /// Create a copy of TokenResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TokenResponseImplCopyWith<_$TokenResponseImpl> get copyWith =>
      __$$TokenResponseImplCopyWithImpl<_$TokenResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TokenResponseImplToJson(this);
  }
}

abstract class _TokenResponse implements TokenResponse {
  const factory _TokenResponse({
    required final String token,
    required final DateTime expiresAt,
    final String? attachmentToken,
    final bool twoFactorRequired,
  }) = _$TokenResponseImpl;

  factory _TokenResponse.fromJson(Map<String, dynamic> json) =
      _$TokenResponseImpl.fromJson;

  @override
  String get token;
  @override
  DateTime get expiresAt;
  @override
  String? get attachmentToken;
  @override
  bool get twoFactorRequired;

  /// Create a copy of TokenResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TokenResponseImplCopyWith<_$TokenResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AuthUser _$AuthUserFromJson(Map<String, dynamic> json) {
  return _AuthUser.fromJson(json);
}

/// @nodoc
mixin _$AuthUser {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  bool get isSuperuser => throw _privateConstructorUsedError;
  bool get isBlocked =>
      throw _privateConstructorUsedError; // F-002 audit: backend `DefaultGroupID uuid.UUID` is non-nullable.
  String get defaultGroupId => throw _privateConstructorUsedError;
  List<String> get groupIds => throw _privateConstructorUsedError;
  bool get isOwner => throw _privateConstructorUsedError;
  String? get oidcIssuer => throw _privateConstructorUsedError;
  String? get oidcSubject => throw _privateConstructorUsedError;
  List<String> get permissions => throw _privateConstructorUsedError;
  String get groupRole => throw _privateConstructorUsedError;

  /// Serializes this AuthUser to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AuthUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AuthUserCopyWith<AuthUser> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthUserCopyWith<$Res> {
  factory $AuthUserCopyWith(AuthUser value, $Res Function(AuthUser) then) =
      _$AuthUserCopyWithImpl<$Res, AuthUser>;
  @useResult
  $Res call({
    String id,
    String name,
    String email,
    bool isSuperuser,
    bool isBlocked,
    String defaultGroupId,
    List<String> groupIds,
    bool isOwner,
    String? oidcIssuer,
    String? oidcSubject,
    List<String> permissions,
    String groupRole,
  });
}

/// @nodoc
class _$AuthUserCopyWithImpl<$Res, $Val extends AuthUser>
    implements $AuthUserCopyWith<$Res> {
  _$AuthUserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? email = null,
    Object? isSuperuser = null,
    Object? isBlocked = null,
    Object? defaultGroupId = null,
    Object? groupIds = null,
    Object? isOwner = null,
    Object? oidcIssuer = freezed,
    Object? oidcSubject = freezed,
    Object? permissions = null,
    Object? groupRole = null,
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
            isSuperuser: null == isSuperuser
                ? _value.isSuperuser
                : isSuperuser // ignore: cast_nullable_to_non_nullable
                      as bool,
            isBlocked: null == isBlocked
                ? _value.isBlocked
                : isBlocked // ignore: cast_nullable_to_non_nullable
                      as bool,
            defaultGroupId: null == defaultGroupId
                ? _value.defaultGroupId
                : defaultGroupId // ignore: cast_nullable_to_non_nullable
                      as String,
            groupIds: null == groupIds
                ? _value.groupIds
                : groupIds // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            isOwner: null == isOwner
                ? _value.isOwner
                : isOwner // ignore: cast_nullable_to_non_nullable
                      as bool,
            oidcIssuer: freezed == oidcIssuer
                ? _value.oidcIssuer
                : oidcIssuer // ignore: cast_nullable_to_non_nullable
                      as String?,
            oidcSubject: freezed == oidcSubject
                ? _value.oidcSubject
                : oidcSubject // ignore: cast_nullable_to_non_nullable
                      as String?,
            permissions: null == permissions
                ? _value.permissions
                : permissions // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            groupRole: null == groupRole
                ? _value.groupRole
                : groupRole // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AuthUserImplCopyWith<$Res>
    implements $AuthUserCopyWith<$Res> {
  factory _$$AuthUserImplCopyWith(
    _$AuthUserImpl value,
    $Res Function(_$AuthUserImpl) then,
  ) = __$$AuthUserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String email,
    bool isSuperuser,
    bool isBlocked,
    String defaultGroupId,
    List<String> groupIds,
    bool isOwner,
    String? oidcIssuer,
    String? oidcSubject,
    List<String> permissions,
    String groupRole,
  });
}

/// @nodoc
class __$$AuthUserImplCopyWithImpl<$Res>
    extends _$AuthUserCopyWithImpl<$Res, _$AuthUserImpl>
    implements _$$AuthUserImplCopyWith<$Res> {
  __$$AuthUserImplCopyWithImpl(
    _$AuthUserImpl _value,
    $Res Function(_$AuthUserImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? email = null,
    Object? isSuperuser = null,
    Object? isBlocked = null,
    Object? defaultGroupId = null,
    Object? groupIds = null,
    Object? isOwner = null,
    Object? oidcIssuer = freezed,
    Object? oidcSubject = freezed,
    Object? permissions = null,
    Object? groupRole = null,
  }) {
    return _then(
      _$AuthUserImpl(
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
        isSuperuser: null == isSuperuser
            ? _value.isSuperuser
            : isSuperuser // ignore: cast_nullable_to_non_nullable
                  as bool,
        isBlocked: null == isBlocked
            ? _value.isBlocked
            : isBlocked // ignore: cast_nullable_to_non_nullable
                  as bool,
        defaultGroupId: null == defaultGroupId
            ? _value.defaultGroupId
            : defaultGroupId // ignore: cast_nullable_to_non_nullable
                  as String,
        groupIds: null == groupIds
            ? _value._groupIds
            : groupIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        isOwner: null == isOwner
            ? _value.isOwner
            : isOwner // ignore: cast_nullable_to_non_nullable
                  as bool,
        oidcIssuer: freezed == oidcIssuer
            ? _value.oidcIssuer
            : oidcIssuer // ignore: cast_nullable_to_non_nullable
                  as String?,
        oidcSubject: freezed == oidcSubject
            ? _value.oidcSubject
            : oidcSubject // ignore: cast_nullable_to_non_nullable
                  as String?,
        permissions: null == permissions
            ? _value._permissions
            : permissions // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        groupRole: null == groupRole
            ? _value.groupRole
            : groupRole // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AuthUserImpl implements _AuthUser {
  const _$AuthUserImpl({
    required this.id,
    required this.name,
    required this.email,
    required this.isSuperuser,
    required this.isBlocked,
    required this.defaultGroupId,
    final List<String> groupIds = const <String>[],
    required this.isOwner,
    this.oidcIssuer,
    this.oidcSubject,
    final List<String> permissions = const <String>[],
    this.groupRole = '',
  }) : _groupIds = groupIds,
       _permissions = permissions;

  factory _$AuthUserImpl.fromJson(Map<String, dynamic> json) =>
      _$$AuthUserImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String email;
  @override
  final bool isSuperuser;
  @override
  final bool isBlocked;
  // F-002 audit: backend `DefaultGroupID uuid.UUID` is non-nullable.
  @override
  final String defaultGroupId;
  final List<String> _groupIds;
  @override
  @JsonKey()
  List<String> get groupIds {
    if (_groupIds is EqualUnmodifiableListView) return _groupIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_groupIds);
  }

  @override
  final bool isOwner;
  @override
  final String? oidcIssuer;
  @override
  final String? oidcSubject;
  final List<String> _permissions;
  @override
  @JsonKey()
  List<String> get permissions {
    if (_permissions is EqualUnmodifiableListView) return _permissions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_permissions);
  }

  @override
  @JsonKey()
  final String groupRole;

  @override
  String toString() {
    return 'AuthUser(id: $id, name: $name, email: $email, isSuperuser: $isSuperuser, isBlocked: $isBlocked, defaultGroupId: $defaultGroupId, groupIds: $groupIds, isOwner: $isOwner, oidcIssuer: $oidcIssuer, oidcSubject: $oidcSubject, permissions: $permissions, groupRole: $groupRole)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthUserImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.isSuperuser, isSuperuser) ||
                other.isSuperuser == isSuperuser) &&
            (identical(other.isBlocked, isBlocked) ||
                other.isBlocked == isBlocked) &&
            (identical(other.defaultGroupId, defaultGroupId) ||
                other.defaultGroupId == defaultGroupId) &&
            const DeepCollectionEquality().equals(other._groupIds, _groupIds) &&
            (identical(other.isOwner, isOwner) || other.isOwner == isOwner) &&
            (identical(other.oidcIssuer, oidcIssuer) ||
                other.oidcIssuer == oidcIssuer) &&
            (identical(other.oidcSubject, oidcSubject) ||
                other.oidcSubject == oidcSubject) &&
            const DeepCollectionEquality().equals(
              other._permissions,
              _permissions,
            ) &&
            (identical(other.groupRole, groupRole) ||
                other.groupRole == groupRole));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    email,
    isSuperuser,
    isBlocked,
    defaultGroupId,
    const DeepCollectionEquality().hash(_groupIds),
    isOwner,
    oidcIssuer,
    oidcSubject,
    const DeepCollectionEquality().hash(_permissions),
    groupRole,
  );

  /// Create a copy of AuthUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthUserImplCopyWith<_$AuthUserImpl> get copyWith =>
      __$$AuthUserImplCopyWithImpl<_$AuthUserImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AuthUserImplToJson(this);
  }
}

abstract class _AuthUser implements AuthUser {
  const factory _AuthUser({
    required final String id,
    required final String name,
    required final String email,
    required final bool isSuperuser,
    required final bool isBlocked,
    required final String defaultGroupId,
    final List<String> groupIds,
    required final bool isOwner,
    final String? oidcIssuer,
    final String? oidcSubject,
    final List<String> permissions,
    final String groupRole,
  }) = _$AuthUserImpl;

  factory _AuthUser.fromJson(Map<String, dynamic> json) =
      _$AuthUserImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get email;
  @override
  bool get isSuperuser;
  @override
  bool get isBlocked; // F-002 audit: backend `DefaultGroupID uuid.UUID` is non-nullable.
  @override
  String get defaultGroupId;
  @override
  List<String> get groupIds;
  @override
  bool get isOwner;
  @override
  String? get oidcIssuer;
  @override
  String? get oidcSubject;
  @override
  List<String> get permissions;
  @override
  String get groupRole;

  /// Create a copy of AuthUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthUserImplCopyWith<_$AuthUserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WrappedAuthUser _$WrappedAuthUserFromJson(Map<String, dynamic> json) {
  return _WrappedAuthUser.fromJson(json);
}

/// @nodoc
mixin _$WrappedAuthUser {
  AuthUser get item => throw _privateConstructorUsedError;

  /// Serializes this WrappedAuthUser to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WrappedAuthUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WrappedAuthUserCopyWith<WrappedAuthUser> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WrappedAuthUserCopyWith<$Res> {
  factory $WrappedAuthUserCopyWith(
    WrappedAuthUser value,
    $Res Function(WrappedAuthUser) then,
  ) = _$WrappedAuthUserCopyWithImpl<$Res, WrappedAuthUser>;
  @useResult
  $Res call({AuthUser item});

  $AuthUserCopyWith<$Res> get item;
}

/// @nodoc
class _$WrappedAuthUserCopyWithImpl<$Res, $Val extends WrappedAuthUser>
    implements $WrappedAuthUserCopyWith<$Res> {
  _$WrappedAuthUserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WrappedAuthUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? item = null}) {
    return _then(
      _value.copyWith(
            item: null == item
                ? _value.item
                : item // ignore: cast_nullable_to_non_nullable
                      as AuthUser,
          )
          as $Val,
    );
  }

  /// Create a copy of WrappedAuthUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AuthUserCopyWith<$Res> get item {
    return $AuthUserCopyWith<$Res>(_value.item, (value) {
      return _then(_value.copyWith(item: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$WrappedAuthUserImplCopyWith<$Res>
    implements $WrappedAuthUserCopyWith<$Res> {
  factory _$$WrappedAuthUserImplCopyWith(
    _$WrappedAuthUserImpl value,
    $Res Function(_$WrappedAuthUserImpl) then,
  ) = __$$WrappedAuthUserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({AuthUser item});

  @override
  $AuthUserCopyWith<$Res> get item;
}

/// @nodoc
class __$$WrappedAuthUserImplCopyWithImpl<$Res>
    extends _$WrappedAuthUserCopyWithImpl<$Res, _$WrappedAuthUserImpl>
    implements _$$WrappedAuthUserImplCopyWith<$Res> {
  __$$WrappedAuthUserImplCopyWithImpl(
    _$WrappedAuthUserImpl _value,
    $Res Function(_$WrappedAuthUserImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WrappedAuthUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? item = null}) {
    return _then(
      _$WrappedAuthUserImpl(
        item: null == item
            ? _value.item
            : item // ignore: cast_nullable_to_non_nullable
                  as AuthUser,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WrappedAuthUserImpl implements _WrappedAuthUser {
  const _$WrappedAuthUserImpl({required this.item});

  factory _$WrappedAuthUserImpl.fromJson(Map<String, dynamic> json) =>
      _$$WrappedAuthUserImplFromJson(json);

  @override
  final AuthUser item;

  @override
  String toString() {
    return 'WrappedAuthUser(item: $item)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WrappedAuthUserImpl &&
            (identical(other.item, item) || other.item == item));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, item);

  /// Create a copy of WrappedAuthUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WrappedAuthUserImplCopyWith<_$WrappedAuthUserImpl> get copyWith =>
      __$$WrappedAuthUserImplCopyWithImpl<_$WrappedAuthUserImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WrappedAuthUserImplToJson(this);
  }
}

abstract class _WrappedAuthUser implements WrappedAuthUser {
  const factory _WrappedAuthUser({required final AuthUser item}) =
      _$WrappedAuthUserImpl;

  factory _WrappedAuthUser.fromJson(Map<String, dynamic> json) =
      _$WrappedAuthUserImpl.fromJson;

  @override
  AuthUser get item;

  /// Create a copy of WrappedAuthUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WrappedAuthUserImplCopyWith<_$WrappedAuthUserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TwoFactorVerifyRequest _$TwoFactorVerifyRequestFromJson(
  Map<String, dynamic> json,
) {
  return _TwoFactorVerifyRequest.fromJson(json);
}

/// @nodoc
mixin _$TwoFactorVerifyRequest {
  String get method => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;

  /// Serializes this TwoFactorVerifyRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TwoFactorVerifyRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TwoFactorVerifyRequestCopyWith<TwoFactorVerifyRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TwoFactorVerifyRequestCopyWith<$Res> {
  factory $TwoFactorVerifyRequestCopyWith(
    TwoFactorVerifyRequest value,
    $Res Function(TwoFactorVerifyRequest) then,
  ) = _$TwoFactorVerifyRequestCopyWithImpl<$Res, TwoFactorVerifyRequest>;
  @useResult
  $Res call({String method, String code});
}

/// @nodoc
class _$TwoFactorVerifyRequestCopyWithImpl<
  $Res,
  $Val extends TwoFactorVerifyRequest
>
    implements $TwoFactorVerifyRequestCopyWith<$Res> {
  _$TwoFactorVerifyRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TwoFactorVerifyRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? method = null, Object? code = null}) {
    return _then(
      _value.copyWith(
            method: null == method
                ? _value.method
                : method // ignore: cast_nullable_to_non_nullable
                      as String,
            code: null == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TwoFactorVerifyRequestImplCopyWith<$Res>
    implements $TwoFactorVerifyRequestCopyWith<$Res> {
  factory _$$TwoFactorVerifyRequestImplCopyWith(
    _$TwoFactorVerifyRequestImpl value,
    $Res Function(_$TwoFactorVerifyRequestImpl) then,
  ) = __$$TwoFactorVerifyRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String method, String code});
}

/// @nodoc
class __$$TwoFactorVerifyRequestImplCopyWithImpl<$Res>
    extends
        _$TwoFactorVerifyRequestCopyWithImpl<$Res, _$TwoFactorVerifyRequestImpl>
    implements _$$TwoFactorVerifyRequestImplCopyWith<$Res> {
  __$$TwoFactorVerifyRequestImplCopyWithImpl(
    _$TwoFactorVerifyRequestImpl _value,
    $Res Function(_$TwoFactorVerifyRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TwoFactorVerifyRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? method = null, Object? code = null}) {
    return _then(
      _$TwoFactorVerifyRequestImpl(
        method: null == method
            ? _value.method
            : method // ignore: cast_nullable_to_non_nullable
                  as String,
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TwoFactorVerifyRequestImpl implements _TwoFactorVerifyRequest {
  const _$TwoFactorVerifyRequestImpl({
    required this.method,
    required this.code,
  });

  factory _$TwoFactorVerifyRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$TwoFactorVerifyRequestImplFromJson(json);

  @override
  final String method;
  @override
  final String code;

  @override
  String toString() {
    return 'TwoFactorVerifyRequest(method: $method, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TwoFactorVerifyRequestImpl &&
            (identical(other.method, method) || other.method == method) &&
            (identical(other.code, code) || other.code == code));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, method, code);

  /// Create a copy of TwoFactorVerifyRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TwoFactorVerifyRequestImplCopyWith<_$TwoFactorVerifyRequestImpl>
  get copyWith =>
      __$$TwoFactorVerifyRequestImplCopyWithImpl<_$TwoFactorVerifyRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TwoFactorVerifyRequestImplToJson(this);
  }
}

abstract class _TwoFactorVerifyRequest implements TwoFactorVerifyRequest {
  const factory _TwoFactorVerifyRequest({
    required final String method,
    required final String code,
  }) = _$TwoFactorVerifyRequestImpl;

  factory _TwoFactorVerifyRequest.fromJson(Map<String, dynamic> json) =
      _$TwoFactorVerifyRequestImpl.fromJson;

  @override
  String get method;
  @override
  String get code;

  /// Create a copy of TwoFactorVerifyRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TwoFactorVerifyRequestImplCopyWith<_$TwoFactorVerifyRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

OidcProvider _$OidcProviderFromJson(Map<String, dynamic> json) {
  return _OidcProvider.fromJson(json);
}

/// @nodoc
mixin _$OidcProvider {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'redirect_url')
  String get redirectUrl => throw _privateConstructorUsedError;

  /// Serializes this OidcProvider to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OidcProvider
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OidcProviderCopyWith<OidcProvider> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OidcProviderCopyWith<$Res> {
  factory $OidcProviderCopyWith(
    OidcProvider value,
    $Res Function(OidcProvider) then,
  ) = _$OidcProviderCopyWithImpl<$Res, OidcProvider>;
  @useResult
  $Res call({
    String id,
    String name,
    @JsonKey(name: 'redirect_url') String redirectUrl,
  });
}

/// @nodoc
class _$OidcProviderCopyWithImpl<$Res, $Val extends OidcProvider>
    implements $OidcProviderCopyWith<$Res> {
  _$OidcProviderCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OidcProvider
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? redirectUrl = null,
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
            redirectUrl: null == redirectUrl
                ? _value.redirectUrl
                : redirectUrl // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$OidcProviderImplCopyWith<$Res>
    implements $OidcProviderCopyWith<$Res> {
  factory _$$OidcProviderImplCopyWith(
    _$OidcProviderImpl value,
    $Res Function(_$OidcProviderImpl) then,
  ) = __$$OidcProviderImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    @JsonKey(name: 'redirect_url') String redirectUrl,
  });
}

/// @nodoc
class __$$OidcProviderImplCopyWithImpl<$Res>
    extends _$OidcProviderCopyWithImpl<$Res, _$OidcProviderImpl>
    implements _$$OidcProviderImplCopyWith<$Res> {
  __$$OidcProviderImplCopyWithImpl(
    _$OidcProviderImpl _value,
    $Res Function(_$OidcProviderImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of OidcProvider
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? redirectUrl = null,
  }) {
    return _then(
      _$OidcProviderImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        redirectUrl: null == redirectUrl
            ? _value.redirectUrl
            : redirectUrl // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$OidcProviderImpl implements _OidcProvider {
  const _$OidcProviderImpl({
    required this.id,
    required this.name,
    @JsonKey(name: 'redirect_url') required this.redirectUrl,
  });

  factory _$OidcProviderImpl.fromJson(Map<String, dynamic> json) =>
      _$$OidcProviderImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey(name: 'redirect_url')
  final String redirectUrl;

  @override
  String toString() {
    return 'OidcProvider(id: $id, name: $name, redirectUrl: $redirectUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OidcProviderImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.redirectUrl, redirectUrl) ||
                other.redirectUrl == redirectUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, redirectUrl);

  /// Create a copy of OidcProvider
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OidcProviderImplCopyWith<_$OidcProviderImpl> get copyWith =>
      __$$OidcProviderImplCopyWithImpl<_$OidcProviderImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OidcProviderImplToJson(this);
  }
}

abstract class _OidcProvider implements OidcProvider {
  const factory _OidcProvider({
    required final String id,
    required final String name,
    @JsonKey(name: 'redirect_url') required final String redirectUrl,
  }) = _$OidcProviderImpl;

  factory _OidcProvider.fromJson(Map<String, dynamic> json) =
      _$OidcProviderImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  @JsonKey(name: 'redirect_url')
  String get redirectUrl;

  /// Create a copy of OidcProvider
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OidcProviderImplCopyWith<_$OidcProviderImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UnblockRequest _$UnblockRequestFromJson(Map<String, dynamic> json) {
  return _UnblockRequest.fromJson(json);
}

/// @nodoc
mixin _$UnblockRequest {
  UnblockStatus get status => throw _privateConstructorUsedError;
  String? get reason => throw _privateConstructorUsedError;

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
  $Res call({UnblockStatus status, String? reason});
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
  $Res call({Object? status = null, Object? reason = freezed}) {
    return _then(
      _value.copyWith(
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as UnblockStatus,
            reason: freezed == reason
                ? _value.reason
                : reason // ignore: cast_nullable_to_non_nullable
                      as String?,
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
  $Res call({UnblockStatus status, String? reason});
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
  $Res call({Object? status = null, Object? reason = freezed}) {
    return _then(
      _$UnblockRequestImpl(
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as UnblockStatus,
        reason: freezed == reason
            ? _value.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UnblockRequestImpl implements _UnblockRequest {
  const _$UnblockRequestImpl({required this.status, this.reason});

  factory _$UnblockRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$UnblockRequestImplFromJson(json);

  @override
  final UnblockStatus status;
  @override
  final String? reason;

  @override
  String toString() {
    return 'UnblockRequest(status: $status, reason: $reason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UnblockRequestImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, status, reason);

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
    required final UnblockStatus status,
    final String? reason,
  }) = _$UnblockRequestImpl;

  factory _UnblockRequest.fromJson(Map<String, dynamic> json) =
      _$UnblockRequestImpl.fromJson;

  @override
  UnblockStatus get status;
  @override
  String? get reason;

  /// Create a copy of UnblockRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UnblockRequestImplCopyWith<_$UnblockRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PublicTier _$PublicTierFromJson(Map<String, dynamic> json) {
  return _PublicTier.fromJson(json);
}

/// @nodoc
mixin _$PublicTier {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  double get price => throw _privateConstructorUsedError;
  List<String> get features => throw _privateConstructorUsedError;

  /// Serializes this PublicTier to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PublicTier
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PublicTierCopyWith<PublicTier> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PublicTierCopyWith<$Res> {
  factory $PublicTierCopyWith(
    PublicTier value,
    $Res Function(PublicTier) then,
  ) = _$PublicTierCopyWithImpl<$Res, PublicTier>;
  @useResult
  $Res call({
    String id,
    String name,
    String? description,
    double price,
    List<String> features,
  });
}

/// @nodoc
class _$PublicTierCopyWithImpl<$Res, $Val extends PublicTier>
    implements $PublicTierCopyWith<$Res> {
  _$PublicTierCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PublicTier
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
    Object? price = null,
    Object? features = null,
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
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            price: null == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as double,
            features: null == features
                ? _value.features
                : features // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PublicTierImplCopyWith<$Res>
    implements $PublicTierCopyWith<$Res> {
  factory _$$PublicTierImplCopyWith(
    _$PublicTierImpl value,
    $Res Function(_$PublicTierImpl) then,
  ) = __$$PublicTierImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String? description,
    double price,
    List<String> features,
  });
}

/// @nodoc
class __$$PublicTierImplCopyWithImpl<$Res>
    extends _$PublicTierCopyWithImpl<$Res, _$PublicTierImpl>
    implements _$$PublicTierImplCopyWith<$Res> {
  __$$PublicTierImplCopyWithImpl(
    _$PublicTierImpl _value,
    $Res Function(_$PublicTierImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PublicTier
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
    Object? price = null,
    Object? features = null,
  }) {
    return _then(
      _$PublicTierImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        price: null == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as double,
        features: null == features
            ? _value._features
            : features // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PublicTierImpl implements _PublicTier {
  const _$PublicTierImpl({
    required this.id,
    required this.name,
    this.description,
    this.price = 0.0,
    final List<String> features = const [],
  }) : _features = features;

  factory _$PublicTierImpl.fromJson(Map<String, dynamic> json) =>
      _$$PublicTierImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String? description;
  @override
  @JsonKey()
  final double price;
  final List<String> _features;
  @override
  @JsonKey()
  List<String> get features {
    if (_features is EqualUnmodifiableListView) return _features;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_features);
  }

  @override
  String toString() {
    return 'PublicTier(id: $id, name: $name, description: $description, price: $price, features: $features)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PublicTierImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.price, price) || other.price == price) &&
            const DeepCollectionEquality().equals(other._features, _features));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    description,
    price,
    const DeepCollectionEquality().hash(_features),
  );

  /// Create a copy of PublicTier
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PublicTierImplCopyWith<_$PublicTierImpl> get copyWith =>
      __$$PublicTierImplCopyWithImpl<_$PublicTierImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PublicTierImplToJson(this);
  }
}

abstract class _PublicTier implements PublicTier {
  const factory _PublicTier({
    required final String id,
    required final String name,
    final String? description,
    final double price,
    final List<String> features,
  }) = _$PublicTierImpl;

  factory _PublicTier.fromJson(Map<String, dynamic> json) =
      _$PublicTierImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String? get description;
  @override
  double get price;
  @override
  List<String> get features;

  /// Create a copy of PublicTier
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PublicTierImplCopyWith<_$PublicTierImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
