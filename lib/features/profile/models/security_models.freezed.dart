// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'security_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TotpSetupResponse _$TotpSetupResponseFromJson(Map<String, dynamic> json) {
  return _TotpSetupResponse.fromJson(json);
}

/// @nodoc
mixin _$TotpSetupResponse {
  String get secret => throw _privateConstructorUsedError;
  String get qrCodeURI => throw _privateConstructorUsedError;

  /// Serializes this TotpSetupResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TotpSetupResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TotpSetupResponseCopyWith<TotpSetupResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TotpSetupResponseCopyWith<$Res> {
  factory $TotpSetupResponseCopyWith(
    TotpSetupResponse value,
    $Res Function(TotpSetupResponse) then,
  ) = _$TotpSetupResponseCopyWithImpl<$Res, TotpSetupResponse>;
  @useResult
  $Res call({String secret, String qrCodeURI});
}

/// @nodoc
class _$TotpSetupResponseCopyWithImpl<$Res, $Val extends TotpSetupResponse>
    implements $TotpSetupResponseCopyWith<$Res> {
  _$TotpSetupResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TotpSetupResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? secret = null, Object? qrCodeURI = null}) {
    return _then(
      _value.copyWith(
            secret: null == secret
                ? _value.secret
                : secret // ignore: cast_nullable_to_non_nullable
                      as String,
            qrCodeURI: null == qrCodeURI
                ? _value.qrCodeURI
                : qrCodeURI // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TotpSetupResponseImplCopyWith<$Res>
    implements $TotpSetupResponseCopyWith<$Res> {
  factory _$$TotpSetupResponseImplCopyWith(
    _$TotpSetupResponseImpl value,
    $Res Function(_$TotpSetupResponseImpl) then,
  ) = __$$TotpSetupResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String secret, String qrCodeURI});
}

/// @nodoc
class __$$TotpSetupResponseImplCopyWithImpl<$Res>
    extends _$TotpSetupResponseCopyWithImpl<$Res, _$TotpSetupResponseImpl>
    implements _$$TotpSetupResponseImplCopyWith<$Res> {
  __$$TotpSetupResponseImplCopyWithImpl(
    _$TotpSetupResponseImpl _value,
    $Res Function(_$TotpSetupResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TotpSetupResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? secret = null, Object? qrCodeURI = null}) {
    return _then(
      _$TotpSetupResponseImpl(
        secret: null == secret
            ? _value.secret
            : secret // ignore: cast_nullable_to_non_nullable
                  as String,
        qrCodeURI: null == qrCodeURI
            ? _value.qrCodeURI
            : qrCodeURI // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TotpSetupResponseImpl implements _TotpSetupResponse {
  const _$TotpSetupResponseImpl({
    required this.secret,
    required this.qrCodeURI,
  });

  factory _$TotpSetupResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$TotpSetupResponseImplFromJson(json);

  @override
  final String secret;
  @override
  final String qrCodeURI;

  @override
  String toString() {
    return 'TotpSetupResponse(secret: $secret, qrCodeURI: $qrCodeURI)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TotpSetupResponseImpl &&
            (identical(other.secret, secret) || other.secret == secret) &&
            (identical(other.qrCodeURI, qrCodeURI) ||
                other.qrCodeURI == qrCodeURI));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, secret, qrCodeURI);

  /// Create a copy of TotpSetupResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TotpSetupResponseImplCopyWith<_$TotpSetupResponseImpl> get copyWith =>
      __$$TotpSetupResponseImplCopyWithImpl<_$TotpSetupResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TotpSetupResponseImplToJson(this);
  }
}

abstract class _TotpSetupResponse implements TotpSetupResponse {
  const factory _TotpSetupResponse({
    required final String secret,
    required final String qrCodeURI,
  }) = _$TotpSetupResponseImpl;

  factory _TotpSetupResponse.fromJson(Map<String, dynamic> json) =
      _$TotpSetupResponseImpl.fromJson;

  @override
  String get secret;
  @override
  String get qrCodeURI;

  /// Create a copy of TotpSetupResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TotpSetupResponseImplCopyWith<_$TotpSetupResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TwoFactorStatus _$TwoFactorStatusFromJson(Map<String, dynamic> json) {
  return _TwoFactorStatus.fromJson(json);
}

/// @nodoc
mixin _$TwoFactorStatus {
  bool get totpEnabled => throw _privateConstructorUsedError;
  int get webauthnCount => throw _privateConstructorUsedError;
  int get recoveryCodesRemaining => throw _privateConstructorUsedError;

  /// Serializes this TwoFactorStatus to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TwoFactorStatus
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TwoFactorStatusCopyWith<TwoFactorStatus> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TwoFactorStatusCopyWith<$Res> {
  factory $TwoFactorStatusCopyWith(
    TwoFactorStatus value,
    $Res Function(TwoFactorStatus) then,
  ) = _$TwoFactorStatusCopyWithImpl<$Res, TwoFactorStatus>;
  @useResult
  $Res call({bool totpEnabled, int webauthnCount, int recoveryCodesRemaining});
}

/// @nodoc
class _$TwoFactorStatusCopyWithImpl<$Res, $Val extends TwoFactorStatus>
    implements $TwoFactorStatusCopyWith<$Res> {
  _$TwoFactorStatusCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TwoFactorStatus
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totpEnabled = null,
    Object? webauthnCount = null,
    Object? recoveryCodesRemaining = null,
  }) {
    return _then(
      _value.copyWith(
            totpEnabled: null == totpEnabled
                ? _value.totpEnabled
                : totpEnabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            webauthnCount: null == webauthnCount
                ? _value.webauthnCount
                : webauthnCount // ignore: cast_nullable_to_non_nullable
                      as int,
            recoveryCodesRemaining: null == recoveryCodesRemaining
                ? _value.recoveryCodesRemaining
                : recoveryCodesRemaining // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TwoFactorStatusImplCopyWith<$Res>
    implements $TwoFactorStatusCopyWith<$Res> {
  factory _$$TwoFactorStatusImplCopyWith(
    _$TwoFactorStatusImpl value,
    $Res Function(_$TwoFactorStatusImpl) then,
  ) = __$$TwoFactorStatusImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool totpEnabled, int webauthnCount, int recoveryCodesRemaining});
}

/// @nodoc
class __$$TwoFactorStatusImplCopyWithImpl<$Res>
    extends _$TwoFactorStatusCopyWithImpl<$Res, _$TwoFactorStatusImpl>
    implements _$$TwoFactorStatusImplCopyWith<$Res> {
  __$$TwoFactorStatusImplCopyWithImpl(
    _$TwoFactorStatusImpl _value,
    $Res Function(_$TwoFactorStatusImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TwoFactorStatus
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totpEnabled = null,
    Object? webauthnCount = null,
    Object? recoveryCodesRemaining = null,
  }) {
    return _then(
      _$TwoFactorStatusImpl(
        totpEnabled: null == totpEnabled
            ? _value.totpEnabled
            : totpEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        webauthnCount: null == webauthnCount
            ? _value.webauthnCount
            : webauthnCount // ignore: cast_nullable_to_non_nullable
                  as int,
        recoveryCodesRemaining: null == recoveryCodesRemaining
            ? _value.recoveryCodesRemaining
            : recoveryCodesRemaining // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TwoFactorStatusImpl implements _TwoFactorStatus {
  const _$TwoFactorStatusImpl({
    required this.totpEnabled,
    required this.webauthnCount,
    required this.recoveryCodesRemaining,
  });

  factory _$TwoFactorStatusImpl.fromJson(Map<String, dynamic> json) =>
      _$$TwoFactorStatusImplFromJson(json);

  @override
  final bool totpEnabled;
  @override
  final int webauthnCount;
  @override
  final int recoveryCodesRemaining;

  @override
  String toString() {
    return 'TwoFactorStatus(totpEnabled: $totpEnabled, webauthnCount: $webauthnCount, recoveryCodesRemaining: $recoveryCodesRemaining)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TwoFactorStatusImpl &&
            (identical(other.totpEnabled, totpEnabled) ||
                other.totpEnabled == totpEnabled) &&
            (identical(other.webauthnCount, webauthnCount) ||
                other.webauthnCount == webauthnCount) &&
            (identical(other.recoveryCodesRemaining, recoveryCodesRemaining) ||
                other.recoveryCodesRemaining == recoveryCodesRemaining));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    totpEnabled,
    webauthnCount,
    recoveryCodesRemaining,
  );

  /// Create a copy of TwoFactorStatus
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TwoFactorStatusImplCopyWith<_$TwoFactorStatusImpl> get copyWith =>
      __$$TwoFactorStatusImplCopyWithImpl<_$TwoFactorStatusImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TwoFactorStatusImplToJson(this);
  }
}

abstract class _TwoFactorStatus implements TwoFactorStatus {
  const factory _TwoFactorStatus({
    required final bool totpEnabled,
    required final int webauthnCount,
    required final int recoveryCodesRemaining,
  }) = _$TwoFactorStatusImpl;

  factory _TwoFactorStatus.fromJson(Map<String, dynamic> json) =
      _$TwoFactorStatusImpl.fromJson;

  @override
  bool get totpEnabled;
  @override
  int get webauthnCount;
  @override
  int get recoveryCodesRemaining;

  /// Create a copy of TwoFactorStatus
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TwoFactorStatusImplCopyWith<_$TwoFactorStatusImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AuthLink _$AuthLinkFromJson(Map<String, dynamic> json) {
  return _AuthLink.fromJson(json);
}

/// @nodoc
mixin _$AuthLink {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String get providerSlug => throw _privateConstructorUsedError;
  String get providerEmail => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this AuthLink to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AuthLink
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AuthLinkCopyWith<AuthLink> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthLinkCopyWith<$Res> {
  factory $AuthLinkCopyWith(AuthLink value, $Res Function(AuthLink) then) =
      _$AuthLinkCopyWithImpl<$Res, AuthLink>;
  @useResult
  $Res call({
    String id,
    String userId,
    String providerSlug,
    String providerEmail,
    DateTime createdAt,
    DateTime updatedAt,
  });
}

/// @nodoc
class _$AuthLinkCopyWithImpl<$Res, $Val extends AuthLink>
    implements $AuthLinkCopyWith<$Res> {
  _$AuthLinkCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthLink
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? providerSlug = null,
    Object? providerEmail = null,
    Object? createdAt = null,
    Object? updatedAt = null,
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
            providerSlug: null == providerSlug
                ? _value.providerSlug
                : providerSlug // ignore: cast_nullable_to_non_nullable
                      as String,
            providerEmail: null == providerEmail
                ? _value.providerEmail
                : providerEmail // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AuthLinkImplCopyWith<$Res>
    implements $AuthLinkCopyWith<$Res> {
  factory _$$AuthLinkImplCopyWith(
    _$AuthLinkImpl value,
    $Res Function(_$AuthLinkImpl) then,
  ) = __$$AuthLinkImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String userId,
    String providerSlug,
    String providerEmail,
    DateTime createdAt,
    DateTime updatedAt,
  });
}

/// @nodoc
class __$$AuthLinkImplCopyWithImpl<$Res>
    extends _$AuthLinkCopyWithImpl<$Res, _$AuthLinkImpl>
    implements _$$AuthLinkImplCopyWith<$Res> {
  __$$AuthLinkImplCopyWithImpl(
    _$AuthLinkImpl _value,
    $Res Function(_$AuthLinkImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthLink
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? providerSlug = null,
    Object? providerEmail = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _$AuthLinkImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        providerSlug: null == providerSlug
            ? _value.providerSlug
            : providerSlug // ignore: cast_nullable_to_non_nullable
                  as String,
        providerEmail: null == providerEmail
            ? _value.providerEmail
            : providerEmail // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AuthLinkImpl implements _AuthLink {
  const _$AuthLinkImpl({
    required this.id,
    required this.userId,
    required this.providerSlug,
    required this.providerEmail,
    required this.createdAt,
    required this.updatedAt,
  });

  factory _$AuthLinkImpl.fromJson(Map<String, dynamic> json) =>
      _$$AuthLinkImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final String providerSlug;
  @override
  final String providerEmail;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;

  @override
  String toString() {
    return 'AuthLink(id: $id, userId: $userId, providerSlug: $providerSlug, providerEmail: $providerEmail, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthLinkImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.providerSlug, providerSlug) ||
                other.providerSlug == providerSlug) &&
            (identical(other.providerEmail, providerEmail) ||
                other.providerEmail == providerEmail) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    userId,
    providerSlug,
    providerEmail,
    createdAt,
    updatedAt,
  );

  /// Create a copy of AuthLink
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthLinkImplCopyWith<_$AuthLinkImpl> get copyWith =>
      __$$AuthLinkImplCopyWithImpl<_$AuthLinkImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AuthLinkImplToJson(this);
  }
}

abstract class _AuthLink implements AuthLink {
  const factory _AuthLink({
    required final String id,
    required final String userId,
    required final String providerSlug,
    required final String providerEmail,
    required final DateTime createdAt,
    required final DateTime updatedAt,
  }) = _$AuthLinkImpl;

  factory _AuthLink.fromJson(Map<String, dynamic> json) =
      _$AuthLinkImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  String get providerSlug;
  @override
  String get providerEmail;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;

  /// Create a copy of AuthLink
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthLinkImplCopyWith<_$AuthLinkImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WebAuthnRegisterOptions _$WebAuthnRegisterOptionsFromJson(
  Map<String, dynamic> json,
) {
  return _WebAuthnRegisterOptions.fromJson(json);
}

/// @nodoc
mixin _$WebAuthnRegisterOptions {
  /// Raw JSON map of PublicKeyCredentialCreationOptions from backend.
  /// Stored as-is for future platform channel consumption.
  Map<String, dynamic> get options => throw _privateConstructorUsedError;

  /// Serializes this WebAuthnRegisterOptions to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WebAuthnRegisterOptions
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WebAuthnRegisterOptionsCopyWith<WebAuthnRegisterOptions> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WebAuthnRegisterOptionsCopyWith<$Res> {
  factory $WebAuthnRegisterOptionsCopyWith(
    WebAuthnRegisterOptions value,
    $Res Function(WebAuthnRegisterOptions) then,
  ) = _$WebAuthnRegisterOptionsCopyWithImpl<$Res, WebAuthnRegisterOptions>;
  @useResult
  $Res call({Map<String, dynamic> options});
}

/// @nodoc
class _$WebAuthnRegisterOptionsCopyWithImpl<
  $Res,
  $Val extends WebAuthnRegisterOptions
>
    implements $WebAuthnRegisterOptionsCopyWith<$Res> {
  _$WebAuthnRegisterOptionsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WebAuthnRegisterOptions
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? options = null}) {
    return _then(
      _value.copyWith(
            options: null == options
                ? _value.options
                : options // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WebAuthnRegisterOptionsImplCopyWith<$Res>
    implements $WebAuthnRegisterOptionsCopyWith<$Res> {
  factory _$$WebAuthnRegisterOptionsImplCopyWith(
    _$WebAuthnRegisterOptionsImpl value,
    $Res Function(_$WebAuthnRegisterOptionsImpl) then,
  ) = __$$WebAuthnRegisterOptionsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Map<String, dynamic> options});
}

/// @nodoc
class __$$WebAuthnRegisterOptionsImplCopyWithImpl<$Res>
    extends
        _$WebAuthnRegisterOptionsCopyWithImpl<
          $Res,
          _$WebAuthnRegisterOptionsImpl
        >
    implements _$$WebAuthnRegisterOptionsImplCopyWith<$Res> {
  __$$WebAuthnRegisterOptionsImplCopyWithImpl(
    _$WebAuthnRegisterOptionsImpl _value,
    $Res Function(_$WebAuthnRegisterOptionsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WebAuthnRegisterOptions
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? options = null}) {
    return _then(
      _$WebAuthnRegisterOptionsImpl(
        options: null == options
            ? _value._options
            : options // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WebAuthnRegisterOptionsImpl implements _WebAuthnRegisterOptions {
  const _$WebAuthnRegisterOptionsImpl({
    final Map<String, dynamic> options = const {},
  }) : _options = options;

  factory _$WebAuthnRegisterOptionsImpl.fromJson(Map<String, dynamic> json) =>
      _$$WebAuthnRegisterOptionsImplFromJson(json);

  /// Raw JSON map of PublicKeyCredentialCreationOptions from backend.
  /// Stored as-is for future platform channel consumption.
  final Map<String, dynamic> _options;

  /// Raw JSON map of PublicKeyCredentialCreationOptions from backend.
  /// Stored as-is for future platform channel consumption.
  @override
  @JsonKey()
  Map<String, dynamic> get options {
    if (_options is EqualUnmodifiableMapView) return _options;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_options);
  }

  @override
  String toString() {
    return 'WebAuthnRegisterOptions(options: $options)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WebAuthnRegisterOptionsImpl &&
            const DeepCollectionEquality().equals(other._options, _options));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_options));

  /// Create a copy of WebAuthnRegisterOptions
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WebAuthnRegisterOptionsImplCopyWith<_$WebAuthnRegisterOptionsImpl>
  get copyWith =>
      __$$WebAuthnRegisterOptionsImplCopyWithImpl<
        _$WebAuthnRegisterOptionsImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WebAuthnRegisterOptionsImplToJson(this);
  }
}

abstract class _WebAuthnRegisterOptions implements WebAuthnRegisterOptions {
  const factory _WebAuthnRegisterOptions({final Map<String, dynamic> options}) =
      _$WebAuthnRegisterOptionsImpl;

  factory _WebAuthnRegisterOptions.fromJson(Map<String, dynamic> json) =
      _$WebAuthnRegisterOptionsImpl.fromJson;

  /// Raw JSON map of PublicKeyCredentialCreationOptions from backend.
  /// Stored as-is for future platform channel consumption.
  @override
  Map<String, dynamic> get options;

  /// Create a copy of WebAuthnRegisterOptions
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WebAuthnRegisterOptionsImplCopyWith<_$WebAuthnRegisterOptionsImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WebAuthnAttestationRequest _$WebAuthnAttestationRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WebAuthnAttestationRequest.fromJson(json);
}

/// @nodoc
mixin _$WebAuthnAttestationRequest {
  Map<String, dynamic> get credential => throw _privateConstructorUsedError;

  /// Serializes this WebAuthnAttestationRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WebAuthnAttestationRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WebAuthnAttestationRequestCopyWith<WebAuthnAttestationRequest>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WebAuthnAttestationRequestCopyWith<$Res> {
  factory $WebAuthnAttestationRequestCopyWith(
    WebAuthnAttestationRequest value,
    $Res Function(WebAuthnAttestationRequest) then,
  ) =
      _$WebAuthnAttestationRequestCopyWithImpl<
        $Res,
        WebAuthnAttestationRequest
      >;
  @useResult
  $Res call({Map<String, dynamic> credential});
}

/// @nodoc
class _$WebAuthnAttestationRequestCopyWithImpl<
  $Res,
  $Val extends WebAuthnAttestationRequest
>
    implements $WebAuthnAttestationRequestCopyWith<$Res> {
  _$WebAuthnAttestationRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WebAuthnAttestationRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? credential = null}) {
    return _then(
      _value.copyWith(
            credential: null == credential
                ? _value.credential
                : credential // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WebAuthnAttestationRequestImplCopyWith<$Res>
    implements $WebAuthnAttestationRequestCopyWith<$Res> {
  factory _$$WebAuthnAttestationRequestImplCopyWith(
    _$WebAuthnAttestationRequestImpl value,
    $Res Function(_$WebAuthnAttestationRequestImpl) then,
  ) = __$$WebAuthnAttestationRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Map<String, dynamic> credential});
}

/// @nodoc
class __$$WebAuthnAttestationRequestImplCopyWithImpl<$Res>
    extends
        _$WebAuthnAttestationRequestCopyWithImpl<
          $Res,
          _$WebAuthnAttestationRequestImpl
        >
    implements _$$WebAuthnAttestationRequestImplCopyWith<$Res> {
  __$$WebAuthnAttestationRequestImplCopyWithImpl(
    _$WebAuthnAttestationRequestImpl _value,
    $Res Function(_$WebAuthnAttestationRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WebAuthnAttestationRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? credential = null}) {
    return _then(
      _$WebAuthnAttestationRequestImpl(
        credential: null == credential
            ? _value._credential
            : credential // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WebAuthnAttestationRequestImpl implements _WebAuthnAttestationRequest {
  const _$WebAuthnAttestationRequestImpl({
    required final Map<String, dynamic> credential,
  }) : _credential = credential;

  factory _$WebAuthnAttestationRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WebAuthnAttestationRequestImplFromJson(json);

  final Map<String, dynamic> _credential;
  @override
  Map<String, dynamic> get credential {
    if (_credential is EqualUnmodifiableMapView) return _credential;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_credential);
  }

  @override
  String toString() {
    return 'WebAuthnAttestationRequest(credential: $credential)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WebAuthnAttestationRequestImpl &&
            const DeepCollectionEquality().equals(
              other._credential,
              _credential,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_credential),
  );

  /// Create a copy of WebAuthnAttestationRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WebAuthnAttestationRequestImplCopyWith<_$WebAuthnAttestationRequestImpl>
  get copyWith =>
      __$$WebAuthnAttestationRequestImplCopyWithImpl<
        _$WebAuthnAttestationRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WebAuthnAttestationRequestImplToJson(this);
  }
}

abstract class _WebAuthnAttestationRequest
    implements WebAuthnAttestationRequest {
  const factory _WebAuthnAttestationRequest({
    required final Map<String, dynamic> credential,
  }) = _$WebAuthnAttestationRequestImpl;

  factory _WebAuthnAttestationRequest.fromJson(Map<String, dynamic> json) =
      _$WebAuthnAttestationRequestImpl.fromJson;

  @override
  Map<String, dynamic> get credential;

  /// Create a copy of WebAuthnAttestationRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WebAuthnAttestationRequestImplCopyWith<_$WebAuthnAttestationRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WebAuthnCredential _$WebAuthnCredentialFromJson(Map<String, dynamic> json) {
  return _WebAuthnCredential.fromJson(json);
}

/// @nodoc
mixin _$WebAuthnCredential {
  String get id => throw _privateConstructorUsedError;
  String get attestationType => throw _privateConstructorUsedError;
  int get signCount => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  DateTime? get lastUsedAt => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;

  /// Serializes this WebAuthnCredential to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WebAuthnCredential
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WebAuthnCredentialCopyWith<WebAuthnCredential> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WebAuthnCredentialCopyWith<$Res> {
  factory $WebAuthnCredentialCopyWith(
    WebAuthnCredential value,
    $Res Function(WebAuthnCredential) then,
  ) = _$WebAuthnCredentialCopyWithImpl<$Res, WebAuthnCredential>;
  @useResult
  $Res call({
    String id,
    String attestationType,
    int signCount,
    String name,
    DateTime? lastUsedAt,
    DateTime createdAt,
  });
}

/// @nodoc
class _$WebAuthnCredentialCopyWithImpl<$Res, $Val extends WebAuthnCredential>
    implements $WebAuthnCredentialCopyWith<$Res> {
  _$WebAuthnCredentialCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WebAuthnCredential
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? attestationType = null,
    Object? signCount = null,
    Object? name = null,
    Object? lastUsedAt = freezed,
    Object? createdAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            attestationType: null == attestationType
                ? _value.attestationType
                : attestationType // ignore: cast_nullable_to_non_nullable
                      as String,
            signCount: null == signCount
                ? _value.signCount
                : signCount // ignore: cast_nullable_to_non_nullable
                      as int,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            lastUsedAt: freezed == lastUsedAt
                ? _value.lastUsedAt
                : lastUsedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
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
abstract class _$$WebAuthnCredentialImplCopyWith<$Res>
    implements $WebAuthnCredentialCopyWith<$Res> {
  factory _$$WebAuthnCredentialImplCopyWith(
    _$WebAuthnCredentialImpl value,
    $Res Function(_$WebAuthnCredentialImpl) then,
  ) = __$$WebAuthnCredentialImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String attestationType,
    int signCount,
    String name,
    DateTime? lastUsedAt,
    DateTime createdAt,
  });
}

/// @nodoc
class __$$WebAuthnCredentialImplCopyWithImpl<$Res>
    extends _$WebAuthnCredentialCopyWithImpl<$Res, _$WebAuthnCredentialImpl>
    implements _$$WebAuthnCredentialImplCopyWith<$Res> {
  __$$WebAuthnCredentialImplCopyWithImpl(
    _$WebAuthnCredentialImpl _value,
    $Res Function(_$WebAuthnCredentialImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WebAuthnCredential
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? attestationType = null,
    Object? signCount = null,
    Object? name = null,
    Object? lastUsedAt = freezed,
    Object? createdAt = null,
  }) {
    return _then(
      _$WebAuthnCredentialImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        attestationType: null == attestationType
            ? _value.attestationType
            : attestationType // ignore: cast_nullable_to_non_nullable
                  as String,
        signCount: null == signCount
            ? _value.signCount
            : signCount // ignore: cast_nullable_to_non_nullable
                  as int,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        lastUsedAt: freezed == lastUsedAt
            ? _value.lastUsedAt
            : lastUsedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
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
class _$WebAuthnCredentialImpl implements _WebAuthnCredential {
  const _$WebAuthnCredentialImpl({
    required this.id,
    required this.attestationType,
    required this.signCount,
    required this.name,
    this.lastUsedAt,
    required this.createdAt,
  });

  factory _$WebAuthnCredentialImpl.fromJson(Map<String, dynamic> json) =>
      _$$WebAuthnCredentialImplFromJson(json);

  @override
  final String id;
  @override
  final String attestationType;
  @override
  final int signCount;
  @override
  final String name;
  @override
  final DateTime? lastUsedAt;
  @override
  final DateTime createdAt;

  @override
  String toString() {
    return 'WebAuthnCredential(id: $id, attestationType: $attestationType, signCount: $signCount, name: $name, lastUsedAt: $lastUsedAt, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WebAuthnCredentialImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.attestationType, attestationType) ||
                other.attestationType == attestationType) &&
            (identical(other.signCount, signCount) ||
                other.signCount == signCount) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.lastUsedAt, lastUsedAt) ||
                other.lastUsedAt == lastUsedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    attestationType,
    signCount,
    name,
    lastUsedAt,
    createdAt,
  );

  /// Create a copy of WebAuthnCredential
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WebAuthnCredentialImplCopyWith<_$WebAuthnCredentialImpl> get copyWith =>
      __$$WebAuthnCredentialImplCopyWithImpl<_$WebAuthnCredentialImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WebAuthnCredentialImplToJson(this);
  }
}

abstract class _WebAuthnCredential implements WebAuthnCredential {
  const factory _WebAuthnCredential({
    required final String id,
    required final String attestationType,
    required final int signCount,
    required final String name,
    final DateTime? lastUsedAt,
    required final DateTime createdAt,
  }) = _$WebAuthnCredentialImpl;

  factory _WebAuthnCredential.fromJson(Map<String, dynamic> json) =
      _$WebAuthnCredentialImpl.fromJson;

  @override
  String get id;
  @override
  String get attestationType;
  @override
  int get signCount;
  @override
  String get name;
  @override
  DateTime? get lastUsedAt;
  @override
  DateTime get createdAt;

  /// Create a copy of WebAuthnCredential
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WebAuthnCredentialImplCopyWith<_$WebAuthnCredentialImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UserSession _$UserSessionFromJson(Map<String, dynamic> json) {
  return _UserSession.fromJson(json);
}

/// @nodoc
mixin _$UserSession {
  String get id => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  String? get deviceLabel => throw _privateConstructorUsedError;
  DateTime? get expiresAt => throw _privateConstructorUsedError;
  String get ipAddress => throw _privateConstructorUsedError;
  bool get isCurrent => throw _privateConstructorUsedError;
  String get userAgent => throw _privateConstructorUsedError;

  /// Serializes this UserSession to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserSession
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserSessionCopyWith<UserSession> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserSessionCopyWith<$Res> {
  factory $UserSessionCopyWith(
    UserSession value,
    $Res Function(UserSession) then,
  ) = _$UserSessionCopyWithImpl<$Res, UserSession>;
  @useResult
  $Res call({
    String id,
    DateTime createdAt,
    String? deviceLabel,
    DateTime? expiresAt,
    String ipAddress,
    bool isCurrent,
    String userAgent,
  });
}

/// @nodoc
class _$UserSessionCopyWithImpl<$Res, $Val extends UserSession>
    implements $UserSessionCopyWith<$Res> {
  _$UserSessionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserSession
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = null,
    Object? deviceLabel = freezed,
    Object? expiresAt = freezed,
    Object? ipAddress = null,
    Object? isCurrent = null,
    Object? userAgent = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            deviceLabel: freezed == deviceLabel
                ? _value.deviceLabel
                : deviceLabel // ignore: cast_nullable_to_non_nullable
                      as String?,
            expiresAt: freezed == expiresAt
                ? _value.expiresAt
                : expiresAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            ipAddress: null == ipAddress
                ? _value.ipAddress
                : ipAddress // ignore: cast_nullable_to_non_nullable
                      as String,
            isCurrent: null == isCurrent
                ? _value.isCurrent
                : isCurrent // ignore: cast_nullable_to_non_nullable
                      as bool,
            userAgent: null == userAgent
                ? _value.userAgent
                : userAgent // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UserSessionImplCopyWith<$Res>
    implements $UserSessionCopyWith<$Res> {
  factory _$$UserSessionImplCopyWith(
    _$UserSessionImpl value,
    $Res Function(_$UserSessionImpl) then,
  ) = __$$UserSessionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    DateTime createdAt,
    String? deviceLabel,
    DateTime? expiresAt,
    String ipAddress,
    bool isCurrent,
    String userAgent,
  });
}

/// @nodoc
class __$$UserSessionImplCopyWithImpl<$Res>
    extends _$UserSessionCopyWithImpl<$Res, _$UserSessionImpl>
    implements _$$UserSessionImplCopyWith<$Res> {
  __$$UserSessionImplCopyWithImpl(
    _$UserSessionImpl _value,
    $Res Function(_$UserSessionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UserSession
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = null,
    Object? deviceLabel = freezed,
    Object? expiresAt = freezed,
    Object? ipAddress = null,
    Object? isCurrent = null,
    Object? userAgent = null,
  }) {
    return _then(
      _$UserSessionImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        deviceLabel: freezed == deviceLabel
            ? _value.deviceLabel
            : deviceLabel // ignore: cast_nullable_to_non_nullable
                  as String?,
        expiresAt: freezed == expiresAt
            ? _value.expiresAt
            : expiresAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        ipAddress: null == ipAddress
            ? _value.ipAddress
            : ipAddress // ignore: cast_nullable_to_non_nullable
                  as String,
        isCurrent: null == isCurrent
            ? _value.isCurrent
            : isCurrent // ignore: cast_nullable_to_non_nullable
                  as bool,
        userAgent: null == userAgent
            ? _value.userAgent
            : userAgent // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UserSessionImpl implements _UserSession {
  const _$UserSessionImpl({
    required this.id,
    required this.createdAt,
    this.deviceLabel,
    this.expiresAt,
    this.ipAddress = '',
    this.isCurrent = false,
    this.userAgent = '',
  });

  factory _$UserSessionImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserSessionImplFromJson(json);

  @override
  final String id;
  @override
  final DateTime createdAt;
  @override
  final String? deviceLabel;
  @override
  final DateTime? expiresAt;
  @override
  @JsonKey()
  final String ipAddress;
  @override
  @JsonKey()
  final bool isCurrent;
  @override
  @JsonKey()
  final String userAgent;

  @override
  String toString() {
    return 'UserSession(id: $id, createdAt: $createdAt, deviceLabel: $deviceLabel, expiresAt: $expiresAt, ipAddress: $ipAddress, isCurrent: $isCurrent, userAgent: $userAgent)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserSessionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.deviceLabel, deviceLabel) ||
                other.deviceLabel == deviceLabel) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.ipAddress, ipAddress) ||
                other.ipAddress == ipAddress) &&
            (identical(other.isCurrent, isCurrent) ||
                other.isCurrent == isCurrent) &&
            (identical(other.userAgent, userAgent) ||
                other.userAgent == userAgent));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    createdAt,
    deviceLabel,
    expiresAt,
    ipAddress,
    isCurrent,
    userAgent,
  );

  /// Create a copy of UserSession
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserSessionImplCopyWith<_$UserSessionImpl> get copyWith =>
      __$$UserSessionImplCopyWithImpl<_$UserSessionImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserSessionImplToJson(this);
  }
}

abstract class _UserSession implements UserSession {
  const factory _UserSession({
    required final String id,
    required final DateTime createdAt,
    final String? deviceLabel,
    final DateTime? expiresAt,
    final String ipAddress,
    final bool isCurrent,
    final String userAgent,
  }) = _$UserSessionImpl;

  factory _UserSession.fromJson(Map<String, dynamic> json) =
      _$UserSessionImpl.fromJson;

  @override
  String get id;
  @override
  DateTime get createdAt;
  @override
  String? get deviceLabel;
  @override
  DateTime? get expiresAt;
  @override
  String get ipAddress;
  @override
  bool get isCurrent;
  @override
  String get userAgent;

  /// Create a copy of UserSession
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserSessionImplCopyWith<_$UserSessionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SecurityEvent _$SecurityEventFromJson(Map<String, dynamic> json) {
  return _SecurityEvent.fromJson(json);
}

/// @nodoc
mixin _$SecurityEvent {
  String get id => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  String get eventType => throw _privateConstructorUsedError;
  String get ipAddress => throw _privateConstructorUsedError;
  Map<String, dynamic> get metadata => throw _privateConstructorUsedError;

  /// Serializes this SecurityEvent to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SecurityEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SecurityEventCopyWith<SecurityEvent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SecurityEventCopyWith<$Res> {
  factory $SecurityEventCopyWith(
    SecurityEvent value,
    $Res Function(SecurityEvent) then,
  ) = _$SecurityEventCopyWithImpl<$Res, SecurityEvent>;
  @useResult
  $Res call({
    String id,
    DateTime createdAt,
    String eventType,
    String ipAddress,
    Map<String, dynamic> metadata,
  });
}

/// @nodoc
class _$SecurityEventCopyWithImpl<$Res, $Val extends SecurityEvent>
    implements $SecurityEventCopyWith<$Res> {
  _$SecurityEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SecurityEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = null,
    Object? eventType = null,
    Object? ipAddress = null,
    Object? metadata = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            eventType: null == eventType
                ? _value.eventType
                : eventType // ignore: cast_nullable_to_non_nullable
                      as String,
            ipAddress: null == ipAddress
                ? _value.ipAddress
                : ipAddress // ignore: cast_nullable_to_non_nullable
                      as String,
            metadata: null == metadata
                ? _value.metadata
                : metadata // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SecurityEventImplCopyWith<$Res>
    implements $SecurityEventCopyWith<$Res> {
  factory _$$SecurityEventImplCopyWith(
    _$SecurityEventImpl value,
    $Res Function(_$SecurityEventImpl) then,
  ) = __$$SecurityEventImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    DateTime createdAt,
    String eventType,
    String ipAddress,
    Map<String, dynamic> metadata,
  });
}

/// @nodoc
class __$$SecurityEventImplCopyWithImpl<$Res>
    extends _$SecurityEventCopyWithImpl<$Res, _$SecurityEventImpl>
    implements _$$SecurityEventImplCopyWith<$Res> {
  __$$SecurityEventImplCopyWithImpl(
    _$SecurityEventImpl _value,
    $Res Function(_$SecurityEventImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SecurityEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = null,
    Object? eventType = null,
    Object? ipAddress = null,
    Object? metadata = null,
  }) {
    return _then(
      _$SecurityEventImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        eventType: null == eventType
            ? _value.eventType
            : eventType // ignore: cast_nullable_to_non_nullable
                  as String,
        ipAddress: null == ipAddress
            ? _value.ipAddress
            : ipAddress // ignore: cast_nullable_to_non_nullable
                  as String,
        metadata: null == metadata
            ? _value._metadata
            : metadata // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SecurityEventImpl implements _SecurityEvent {
  const _$SecurityEventImpl({
    required this.id,
    required this.createdAt,
    required this.eventType,
    this.ipAddress = '',
    final Map<String, dynamic> metadata = const {},
  }) : _metadata = metadata;

  factory _$SecurityEventImpl.fromJson(Map<String, dynamic> json) =>
      _$$SecurityEventImplFromJson(json);

  @override
  final String id;
  @override
  final DateTime createdAt;
  @override
  final String eventType;
  @override
  @JsonKey()
  final String ipAddress;
  final Map<String, dynamic> _metadata;
  @override
  @JsonKey()
  Map<String, dynamic> get metadata {
    if (_metadata is EqualUnmodifiableMapView) return _metadata;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_metadata);
  }

  @override
  String toString() {
    return 'SecurityEvent(id: $id, createdAt: $createdAt, eventType: $eventType, ipAddress: $ipAddress, metadata: $metadata)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SecurityEventImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.eventType, eventType) ||
                other.eventType == eventType) &&
            (identical(other.ipAddress, ipAddress) ||
                other.ipAddress == ipAddress) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    createdAt,
    eventType,
    ipAddress,
    const DeepCollectionEquality().hash(_metadata),
  );

  /// Create a copy of SecurityEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SecurityEventImplCopyWith<_$SecurityEventImpl> get copyWith =>
      __$$SecurityEventImplCopyWithImpl<_$SecurityEventImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SecurityEventImplToJson(this);
  }
}

abstract class _SecurityEvent implements SecurityEvent {
  const factory _SecurityEvent({
    required final String id,
    required final DateTime createdAt,
    required final String eventType,
    final String ipAddress,
    final Map<String, dynamic> metadata,
  }) = _$SecurityEventImpl;

  factory _SecurityEvent.fromJson(Map<String, dynamic> json) =
      _$SecurityEventImpl.fromJson;

  @override
  String get id;
  @override
  DateTime get createdAt;
  @override
  String get eventType;
  @override
  String get ipAddress;
  @override
  Map<String, dynamic> get metadata;

  /// Create a copy of SecurityEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SecurityEventImplCopyWith<_$SecurityEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
