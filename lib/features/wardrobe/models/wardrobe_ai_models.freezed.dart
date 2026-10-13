// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wardrobe_ai_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

WardrobeAiLastCheck _$WardrobeAiLastCheckFromJson(Map<String, dynamic> json) {
  return _WardrobeAiLastCheck.fromJson(json);
}

/// @nodoc
mixin _$WardrobeAiLastCheck {
  /// `never` | `ready` | `error`.
  String get status => throw _privateConstructorUsedError;
  DateTime? get checkedAt => throw _privateConstructorUsedError;
  String? get errorCode => throw _privateConstructorUsedError;

  /// Serializes this WardrobeAiLastCheck to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeAiLastCheck
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeAiLastCheckCopyWith<WardrobeAiLastCheck> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeAiLastCheckCopyWith<$Res> {
  factory $WardrobeAiLastCheckCopyWith(
    WardrobeAiLastCheck value,
    $Res Function(WardrobeAiLastCheck) then,
  ) = _$WardrobeAiLastCheckCopyWithImpl<$Res, WardrobeAiLastCheck>;
  @useResult
  $Res call({String status, DateTime? checkedAt, String? errorCode});
}

/// @nodoc
class _$WardrobeAiLastCheckCopyWithImpl<$Res, $Val extends WardrobeAiLastCheck>
    implements $WardrobeAiLastCheckCopyWith<$Res> {
  _$WardrobeAiLastCheckCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeAiLastCheck
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? checkedAt = freezed,
    Object? errorCode = freezed,
  }) {
    return _then(
      _value.copyWith(
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            checkedAt: freezed == checkedAt
                ? _value.checkedAt
                : checkedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            errorCode: freezed == errorCode
                ? _value.errorCode
                : errorCode // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeAiLastCheckImplCopyWith<$Res>
    implements $WardrobeAiLastCheckCopyWith<$Res> {
  factory _$$WardrobeAiLastCheckImplCopyWith(
    _$WardrobeAiLastCheckImpl value,
    $Res Function(_$WardrobeAiLastCheckImpl) then,
  ) = __$$WardrobeAiLastCheckImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String status, DateTime? checkedAt, String? errorCode});
}

/// @nodoc
class __$$WardrobeAiLastCheckImplCopyWithImpl<$Res>
    extends _$WardrobeAiLastCheckCopyWithImpl<$Res, _$WardrobeAiLastCheckImpl>
    implements _$$WardrobeAiLastCheckImplCopyWith<$Res> {
  __$$WardrobeAiLastCheckImplCopyWithImpl(
    _$WardrobeAiLastCheckImpl _value,
    $Res Function(_$WardrobeAiLastCheckImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeAiLastCheck
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? checkedAt = freezed,
    Object? errorCode = freezed,
  }) {
    return _then(
      _$WardrobeAiLastCheckImpl(
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        checkedAt: freezed == checkedAt
            ? _value.checkedAt
            : checkedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        errorCode: freezed == errorCode
            ? _value.errorCode
            : errorCode // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeAiLastCheckImpl implements _WardrobeAiLastCheck {
  const _$WardrobeAiLastCheckImpl({
    required this.status,
    this.checkedAt,
    this.errorCode,
  });

  factory _$WardrobeAiLastCheckImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeAiLastCheckImplFromJson(json);

  /// `never` | `ready` | `error`.
  @override
  final String status;
  @override
  final DateTime? checkedAt;
  @override
  final String? errorCode;

  @override
  String toString() {
    return 'WardrobeAiLastCheck(status: $status, checkedAt: $checkedAt, errorCode: $errorCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeAiLastCheckImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.checkedAt, checkedAt) ||
                other.checkedAt == checkedAt) &&
            (identical(other.errorCode, errorCode) ||
                other.errorCode == errorCode));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, status, checkedAt, errorCode);

  /// Create a copy of WardrobeAiLastCheck
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeAiLastCheckImplCopyWith<_$WardrobeAiLastCheckImpl> get copyWith =>
      __$$WardrobeAiLastCheckImplCopyWithImpl<_$WardrobeAiLastCheckImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeAiLastCheckImplToJson(this);
  }
}

abstract class _WardrobeAiLastCheck implements WardrobeAiLastCheck {
  const factory _WardrobeAiLastCheck({
    required final String status,
    final DateTime? checkedAt,
    final String? errorCode,
  }) = _$WardrobeAiLastCheckImpl;

  factory _WardrobeAiLastCheck.fromJson(Map<String, dynamic> json) =
      _$WardrobeAiLastCheckImpl.fromJson;

  /// `never` | `ready` | `error`.
  @override
  String get status;
  @override
  DateTime? get checkedAt;
  @override
  String? get errorCode;

  /// Create a copy of WardrobeAiLastCheck
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeAiLastCheckImplCopyWith<_$WardrobeAiLastCheckImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobeAiSettings _$WardrobeAiSettingsFromJson(Map<String, dynamic> json) {
  return _WardrobeAiSettings.fromJson(json);
}

/// @nodoc
mixin _$WardrobeAiSettings {
  String get provider => throw _privateConstructorUsedError;
  String get baseUrl => throw _privateConstructorUsedError;
  bool get apiKeyConfigured => throw _privateConstructorUsedError;
  String get model => throw _privateConstructorUsedError;
  int get requestTimeoutSeconds => throw _privateConstructorUsedError;
  bool get providerEnabled => throw _privateConstructorUsedError;
  bool get generativeEnabled => throw _privateConstructorUsedError;
  bool get perceptionEnabled => throw _privateConstructorUsedError;
  WardrobeAiLastCheck get lastCheck => throw _privateConstructorUsedError;
  bool get credentialStorageAvailable => throw _privateConstructorUsedError;

  /// Serializes this WardrobeAiSettings to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeAiSettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeAiSettingsCopyWith<WardrobeAiSettings> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeAiSettingsCopyWith<$Res> {
  factory $WardrobeAiSettingsCopyWith(
    WardrobeAiSettings value,
    $Res Function(WardrobeAiSettings) then,
  ) = _$WardrobeAiSettingsCopyWithImpl<$Res, WardrobeAiSettings>;
  @useResult
  $Res call({
    String provider,
    String baseUrl,
    bool apiKeyConfigured,
    String model,
    int requestTimeoutSeconds,
    bool providerEnabled,
    bool generativeEnabled,
    bool perceptionEnabled,
    WardrobeAiLastCheck lastCheck,
    bool credentialStorageAvailable,
  });

  $WardrobeAiLastCheckCopyWith<$Res> get lastCheck;
}

/// @nodoc
class _$WardrobeAiSettingsCopyWithImpl<$Res, $Val extends WardrobeAiSettings>
    implements $WardrobeAiSettingsCopyWith<$Res> {
  _$WardrobeAiSettingsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeAiSettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? provider = null,
    Object? baseUrl = null,
    Object? apiKeyConfigured = null,
    Object? model = null,
    Object? requestTimeoutSeconds = null,
    Object? providerEnabled = null,
    Object? generativeEnabled = null,
    Object? perceptionEnabled = null,
    Object? lastCheck = null,
    Object? credentialStorageAvailable = null,
  }) {
    return _then(
      _value.copyWith(
            provider: null == provider
                ? _value.provider
                : provider // ignore: cast_nullable_to_non_nullable
                      as String,
            baseUrl: null == baseUrl
                ? _value.baseUrl
                : baseUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            apiKeyConfigured: null == apiKeyConfigured
                ? _value.apiKeyConfigured
                : apiKeyConfigured // ignore: cast_nullable_to_non_nullable
                      as bool,
            model: null == model
                ? _value.model
                : model // ignore: cast_nullable_to_non_nullable
                      as String,
            requestTimeoutSeconds: null == requestTimeoutSeconds
                ? _value.requestTimeoutSeconds
                : requestTimeoutSeconds // ignore: cast_nullable_to_non_nullable
                      as int,
            providerEnabled: null == providerEnabled
                ? _value.providerEnabled
                : providerEnabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            generativeEnabled: null == generativeEnabled
                ? _value.generativeEnabled
                : generativeEnabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            perceptionEnabled: null == perceptionEnabled
                ? _value.perceptionEnabled
                : perceptionEnabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            lastCheck: null == lastCheck
                ? _value.lastCheck
                : lastCheck // ignore: cast_nullable_to_non_nullable
                      as WardrobeAiLastCheck,
            credentialStorageAvailable: null == credentialStorageAvailable
                ? _value.credentialStorageAvailable
                : credentialStorageAvailable // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }

  /// Create a copy of WardrobeAiSettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WardrobeAiLastCheckCopyWith<$Res> get lastCheck {
    return $WardrobeAiLastCheckCopyWith<$Res>(_value.lastCheck, (value) {
      return _then(_value.copyWith(lastCheck: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$WardrobeAiSettingsImplCopyWith<$Res>
    implements $WardrobeAiSettingsCopyWith<$Res> {
  factory _$$WardrobeAiSettingsImplCopyWith(
    _$WardrobeAiSettingsImpl value,
    $Res Function(_$WardrobeAiSettingsImpl) then,
  ) = __$$WardrobeAiSettingsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String provider,
    String baseUrl,
    bool apiKeyConfigured,
    String model,
    int requestTimeoutSeconds,
    bool providerEnabled,
    bool generativeEnabled,
    bool perceptionEnabled,
    WardrobeAiLastCheck lastCheck,
    bool credentialStorageAvailable,
  });

  @override
  $WardrobeAiLastCheckCopyWith<$Res> get lastCheck;
}

/// @nodoc
class __$$WardrobeAiSettingsImplCopyWithImpl<$Res>
    extends _$WardrobeAiSettingsCopyWithImpl<$Res, _$WardrobeAiSettingsImpl>
    implements _$$WardrobeAiSettingsImplCopyWith<$Res> {
  __$$WardrobeAiSettingsImplCopyWithImpl(
    _$WardrobeAiSettingsImpl _value,
    $Res Function(_$WardrobeAiSettingsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeAiSettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? provider = null,
    Object? baseUrl = null,
    Object? apiKeyConfigured = null,
    Object? model = null,
    Object? requestTimeoutSeconds = null,
    Object? providerEnabled = null,
    Object? generativeEnabled = null,
    Object? perceptionEnabled = null,
    Object? lastCheck = null,
    Object? credentialStorageAvailable = null,
  }) {
    return _then(
      _$WardrobeAiSettingsImpl(
        provider: null == provider
            ? _value.provider
            : provider // ignore: cast_nullable_to_non_nullable
                  as String,
        baseUrl: null == baseUrl
            ? _value.baseUrl
            : baseUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        apiKeyConfigured: null == apiKeyConfigured
            ? _value.apiKeyConfigured
            : apiKeyConfigured // ignore: cast_nullable_to_non_nullable
                  as bool,
        model: null == model
            ? _value.model
            : model // ignore: cast_nullable_to_non_nullable
                  as String,
        requestTimeoutSeconds: null == requestTimeoutSeconds
            ? _value.requestTimeoutSeconds
            : requestTimeoutSeconds // ignore: cast_nullable_to_non_nullable
                  as int,
        providerEnabled: null == providerEnabled
            ? _value.providerEnabled
            : providerEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        generativeEnabled: null == generativeEnabled
            ? _value.generativeEnabled
            : generativeEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        perceptionEnabled: null == perceptionEnabled
            ? _value.perceptionEnabled
            : perceptionEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        lastCheck: null == lastCheck
            ? _value.lastCheck
            : lastCheck // ignore: cast_nullable_to_non_nullable
                  as WardrobeAiLastCheck,
        credentialStorageAvailable: null == credentialStorageAvailable
            ? _value.credentialStorageAvailable
            : credentialStorageAvailable // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeAiSettingsImpl implements _WardrobeAiSettings {
  const _$WardrobeAiSettingsImpl({
    required this.provider,
    required this.baseUrl,
    required this.apiKeyConfigured,
    required this.model,
    required this.requestTimeoutSeconds,
    required this.providerEnabled,
    required this.generativeEnabled,
    required this.perceptionEnabled,
    required this.lastCheck,
    required this.credentialStorageAvailable,
  });

  factory _$WardrobeAiSettingsImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeAiSettingsImplFromJson(json);

  @override
  final String provider;
  @override
  final String baseUrl;
  @override
  final bool apiKeyConfigured;
  @override
  final String model;
  @override
  final int requestTimeoutSeconds;
  @override
  final bool providerEnabled;
  @override
  final bool generativeEnabled;
  @override
  final bool perceptionEnabled;
  @override
  final WardrobeAiLastCheck lastCheck;
  @override
  final bool credentialStorageAvailable;

  @override
  String toString() {
    return 'WardrobeAiSettings(provider: $provider, baseUrl: $baseUrl, apiKeyConfigured: $apiKeyConfigured, model: $model, requestTimeoutSeconds: $requestTimeoutSeconds, providerEnabled: $providerEnabled, generativeEnabled: $generativeEnabled, perceptionEnabled: $perceptionEnabled, lastCheck: $lastCheck, credentialStorageAvailable: $credentialStorageAvailable)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeAiSettingsImpl &&
            (identical(other.provider, provider) ||
                other.provider == provider) &&
            (identical(other.baseUrl, baseUrl) || other.baseUrl == baseUrl) &&
            (identical(other.apiKeyConfigured, apiKeyConfigured) ||
                other.apiKeyConfigured == apiKeyConfigured) &&
            (identical(other.model, model) || other.model == model) &&
            (identical(other.requestTimeoutSeconds, requestTimeoutSeconds) ||
                other.requestTimeoutSeconds == requestTimeoutSeconds) &&
            (identical(other.providerEnabled, providerEnabled) ||
                other.providerEnabled == providerEnabled) &&
            (identical(other.generativeEnabled, generativeEnabled) ||
                other.generativeEnabled == generativeEnabled) &&
            (identical(other.perceptionEnabled, perceptionEnabled) ||
                other.perceptionEnabled == perceptionEnabled) &&
            (identical(other.lastCheck, lastCheck) ||
                other.lastCheck == lastCheck) &&
            (identical(
                  other.credentialStorageAvailable,
                  credentialStorageAvailable,
                ) ||
                other.credentialStorageAvailable ==
                    credentialStorageAvailable));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    provider,
    baseUrl,
    apiKeyConfigured,
    model,
    requestTimeoutSeconds,
    providerEnabled,
    generativeEnabled,
    perceptionEnabled,
    lastCheck,
    credentialStorageAvailable,
  );

  /// Create a copy of WardrobeAiSettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeAiSettingsImplCopyWith<_$WardrobeAiSettingsImpl> get copyWith =>
      __$$WardrobeAiSettingsImplCopyWithImpl<_$WardrobeAiSettingsImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeAiSettingsImplToJson(this);
  }
}

abstract class _WardrobeAiSettings implements WardrobeAiSettings {
  const factory _WardrobeAiSettings({
    required final String provider,
    required final String baseUrl,
    required final bool apiKeyConfigured,
    required final String model,
    required final int requestTimeoutSeconds,
    required final bool providerEnabled,
    required final bool generativeEnabled,
    required final bool perceptionEnabled,
    required final WardrobeAiLastCheck lastCheck,
    required final bool credentialStorageAvailable,
  }) = _$WardrobeAiSettingsImpl;

  factory _WardrobeAiSettings.fromJson(Map<String, dynamic> json) =
      _$WardrobeAiSettingsImpl.fromJson;

  @override
  String get provider;
  @override
  String get baseUrl;
  @override
  bool get apiKeyConfigured;
  @override
  String get model;
  @override
  int get requestTimeoutSeconds;
  @override
  bool get providerEnabled;
  @override
  bool get generativeEnabled;
  @override
  bool get perceptionEnabled;
  @override
  WardrobeAiLastCheck get lastCheck;
  @override
  bool get credentialStorageAvailable;

  /// Create a copy of WardrobeAiSettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeAiSettingsImplCopyWith<_$WardrobeAiSettingsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobeAiSettingsUpdate _$WardrobeAiSettingsUpdateFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeAiSettingsUpdate.fromJson(json);
}

/// @nodoc
mixin _$WardrobeAiSettingsUpdate {
  String get provider => throw _privateConstructorUsedError;
  String get baseUrl => throw _privateConstructorUsedError;

  /// Omit to keep the currently stored key. Cannot be combined with
  /// [clearApiKey].
  String? get apiKey => throw _privateConstructorUsedError;
  bool get clearApiKey => throw _privateConstructorUsedError;
  String get model => throw _privateConstructorUsedError;
  int get requestTimeoutSeconds => throw _privateConstructorUsedError;
  bool get providerEnabled => throw _privateConstructorUsedError;
  bool get generativeEnabled => throw _privateConstructorUsedError;
  bool get perceptionEnabled => throw _privateConstructorUsedError;

  /// Serializes this WardrobeAiSettingsUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeAiSettingsUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeAiSettingsUpdateCopyWith<WardrobeAiSettingsUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeAiSettingsUpdateCopyWith<$Res> {
  factory $WardrobeAiSettingsUpdateCopyWith(
    WardrobeAiSettingsUpdate value,
    $Res Function(WardrobeAiSettingsUpdate) then,
  ) = _$WardrobeAiSettingsUpdateCopyWithImpl<$Res, WardrobeAiSettingsUpdate>;
  @useResult
  $Res call({
    String provider,
    String baseUrl,
    String? apiKey,
    bool clearApiKey,
    String model,
    int requestTimeoutSeconds,
    bool providerEnabled,
    bool generativeEnabled,
    bool perceptionEnabled,
  });
}

/// @nodoc
class _$WardrobeAiSettingsUpdateCopyWithImpl<
  $Res,
  $Val extends WardrobeAiSettingsUpdate
>
    implements $WardrobeAiSettingsUpdateCopyWith<$Res> {
  _$WardrobeAiSettingsUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeAiSettingsUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? provider = null,
    Object? baseUrl = null,
    Object? apiKey = freezed,
    Object? clearApiKey = null,
    Object? model = null,
    Object? requestTimeoutSeconds = null,
    Object? providerEnabled = null,
    Object? generativeEnabled = null,
    Object? perceptionEnabled = null,
  }) {
    return _then(
      _value.copyWith(
            provider: null == provider
                ? _value.provider
                : provider // ignore: cast_nullable_to_non_nullable
                      as String,
            baseUrl: null == baseUrl
                ? _value.baseUrl
                : baseUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            apiKey: freezed == apiKey
                ? _value.apiKey
                : apiKey // ignore: cast_nullable_to_non_nullable
                      as String?,
            clearApiKey: null == clearApiKey
                ? _value.clearApiKey
                : clearApiKey // ignore: cast_nullable_to_non_nullable
                      as bool,
            model: null == model
                ? _value.model
                : model // ignore: cast_nullable_to_non_nullable
                      as String,
            requestTimeoutSeconds: null == requestTimeoutSeconds
                ? _value.requestTimeoutSeconds
                : requestTimeoutSeconds // ignore: cast_nullable_to_non_nullable
                      as int,
            providerEnabled: null == providerEnabled
                ? _value.providerEnabled
                : providerEnabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            generativeEnabled: null == generativeEnabled
                ? _value.generativeEnabled
                : generativeEnabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            perceptionEnabled: null == perceptionEnabled
                ? _value.perceptionEnabled
                : perceptionEnabled // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeAiSettingsUpdateImplCopyWith<$Res>
    implements $WardrobeAiSettingsUpdateCopyWith<$Res> {
  factory _$$WardrobeAiSettingsUpdateImplCopyWith(
    _$WardrobeAiSettingsUpdateImpl value,
    $Res Function(_$WardrobeAiSettingsUpdateImpl) then,
  ) = __$$WardrobeAiSettingsUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String provider,
    String baseUrl,
    String? apiKey,
    bool clearApiKey,
    String model,
    int requestTimeoutSeconds,
    bool providerEnabled,
    bool generativeEnabled,
    bool perceptionEnabled,
  });
}

/// @nodoc
class __$$WardrobeAiSettingsUpdateImplCopyWithImpl<$Res>
    extends
        _$WardrobeAiSettingsUpdateCopyWithImpl<
          $Res,
          _$WardrobeAiSettingsUpdateImpl
        >
    implements _$$WardrobeAiSettingsUpdateImplCopyWith<$Res> {
  __$$WardrobeAiSettingsUpdateImplCopyWithImpl(
    _$WardrobeAiSettingsUpdateImpl _value,
    $Res Function(_$WardrobeAiSettingsUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeAiSettingsUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? provider = null,
    Object? baseUrl = null,
    Object? apiKey = freezed,
    Object? clearApiKey = null,
    Object? model = null,
    Object? requestTimeoutSeconds = null,
    Object? providerEnabled = null,
    Object? generativeEnabled = null,
    Object? perceptionEnabled = null,
  }) {
    return _then(
      _$WardrobeAiSettingsUpdateImpl(
        provider: null == provider
            ? _value.provider
            : provider // ignore: cast_nullable_to_non_nullable
                  as String,
        baseUrl: null == baseUrl
            ? _value.baseUrl
            : baseUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        apiKey: freezed == apiKey
            ? _value.apiKey
            : apiKey // ignore: cast_nullable_to_non_nullable
                  as String?,
        clearApiKey: null == clearApiKey
            ? _value.clearApiKey
            : clearApiKey // ignore: cast_nullable_to_non_nullable
                  as bool,
        model: null == model
            ? _value.model
            : model // ignore: cast_nullable_to_non_nullable
                  as String,
        requestTimeoutSeconds: null == requestTimeoutSeconds
            ? _value.requestTimeoutSeconds
            : requestTimeoutSeconds // ignore: cast_nullable_to_non_nullable
                  as int,
        providerEnabled: null == providerEnabled
            ? _value.providerEnabled
            : providerEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        generativeEnabled: null == generativeEnabled
            ? _value.generativeEnabled
            : generativeEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        perceptionEnabled: null == perceptionEnabled
            ? _value.perceptionEnabled
            : perceptionEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(
  fieldRename: FieldRename.snake,
  explicitToJson: true,
  includeIfNull: false,
)
class _$WardrobeAiSettingsUpdateImpl implements _WardrobeAiSettingsUpdate {
  const _$WardrobeAiSettingsUpdateImpl({
    required this.provider,
    required this.baseUrl,
    this.apiKey,
    this.clearApiKey = false,
    required this.model,
    required this.requestTimeoutSeconds,
    required this.providerEnabled,
    required this.generativeEnabled,
    required this.perceptionEnabled,
  });

  factory _$WardrobeAiSettingsUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeAiSettingsUpdateImplFromJson(json);

  @override
  final String provider;
  @override
  final String baseUrl;

  /// Omit to keep the currently stored key. Cannot be combined with
  /// [clearApiKey].
  @override
  final String? apiKey;
  @override
  @JsonKey()
  final bool clearApiKey;
  @override
  final String model;
  @override
  final int requestTimeoutSeconds;
  @override
  final bool providerEnabled;
  @override
  final bool generativeEnabled;
  @override
  final bool perceptionEnabled;

  @override
  String toString() {
    return 'WardrobeAiSettingsUpdate(provider: $provider, baseUrl: $baseUrl, apiKey: $apiKey, clearApiKey: $clearApiKey, model: $model, requestTimeoutSeconds: $requestTimeoutSeconds, providerEnabled: $providerEnabled, generativeEnabled: $generativeEnabled, perceptionEnabled: $perceptionEnabled)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeAiSettingsUpdateImpl &&
            (identical(other.provider, provider) ||
                other.provider == provider) &&
            (identical(other.baseUrl, baseUrl) || other.baseUrl == baseUrl) &&
            (identical(other.apiKey, apiKey) || other.apiKey == apiKey) &&
            (identical(other.clearApiKey, clearApiKey) ||
                other.clearApiKey == clearApiKey) &&
            (identical(other.model, model) || other.model == model) &&
            (identical(other.requestTimeoutSeconds, requestTimeoutSeconds) ||
                other.requestTimeoutSeconds == requestTimeoutSeconds) &&
            (identical(other.providerEnabled, providerEnabled) ||
                other.providerEnabled == providerEnabled) &&
            (identical(other.generativeEnabled, generativeEnabled) ||
                other.generativeEnabled == generativeEnabled) &&
            (identical(other.perceptionEnabled, perceptionEnabled) ||
                other.perceptionEnabled == perceptionEnabled));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    provider,
    baseUrl,
    apiKey,
    clearApiKey,
    model,
    requestTimeoutSeconds,
    providerEnabled,
    generativeEnabled,
    perceptionEnabled,
  );

  /// Create a copy of WardrobeAiSettingsUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeAiSettingsUpdateImplCopyWith<_$WardrobeAiSettingsUpdateImpl>
  get copyWith =>
      __$$WardrobeAiSettingsUpdateImplCopyWithImpl<
        _$WardrobeAiSettingsUpdateImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeAiSettingsUpdateImplToJson(this);
  }
}

abstract class _WardrobeAiSettingsUpdate implements WardrobeAiSettingsUpdate {
  const factory _WardrobeAiSettingsUpdate({
    required final String provider,
    required final String baseUrl,
    final String? apiKey,
    final bool clearApiKey,
    required final String model,
    required final int requestTimeoutSeconds,
    required final bool providerEnabled,
    required final bool generativeEnabled,
    required final bool perceptionEnabled,
  }) = _$WardrobeAiSettingsUpdateImpl;

  factory _WardrobeAiSettingsUpdate.fromJson(Map<String, dynamic> json) =
      _$WardrobeAiSettingsUpdateImpl.fromJson;

  @override
  String get provider;
  @override
  String get baseUrl;

  /// Omit to keep the currently stored key. Cannot be combined with
  /// [clearApiKey].
  @override
  String? get apiKey;
  @override
  bool get clearApiKey;
  @override
  String get model;
  @override
  int get requestTimeoutSeconds;
  @override
  bool get providerEnabled;
  @override
  bool get generativeEnabled;
  @override
  bool get perceptionEnabled;

  /// Create a copy of WardrobeAiSettingsUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeAiSettingsUpdateImplCopyWith<_$WardrobeAiSettingsUpdateImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeAiConnectionTestRequest _$WardrobeAiConnectionTestRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeAiConnectionTestRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeAiConnectionTestRequest {
  String get baseUrl => throw _privateConstructorUsedError;
  String get apiKey => throw _privateConstructorUsedError;
  String get model => throw _privateConstructorUsedError;
  bool get runLivePrompt => throw _privateConstructorUsedError;

  /// Serializes this WardrobeAiConnectionTestRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeAiConnectionTestRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeAiConnectionTestRequestCopyWith<WardrobeAiConnectionTestRequest>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeAiConnectionTestRequestCopyWith<$Res> {
  factory $WardrobeAiConnectionTestRequestCopyWith(
    WardrobeAiConnectionTestRequest value,
    $Res Function(WardrobeAiConnectionTestRequest) then,
  ) =
      _$WardrobeAiConnectionTestRequestCopyWithImpl<
        $Res,
        WardrobeAiConnectionTestRequest
      >;
  @useResult
  $Res call({String baseUrl, String apiKey, String model, bool runLivePrompt});
}

/// @nodoc
class _$WardrobeAiConnectionTestRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeAiConnectionTestRequest
>
    implements $WardrobeAiConnectionTestRequestCopyWith<$Res> {
  _$WardrobeAiConnectionTestRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeAiConnectionTestRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? baseUrl = null,
    Object? apiKey = null,
    Object? model = null,
    Object? runLivePrompt = null,
  }) {
    return _then(
      _value.copyWith(
            baseUrl: null == baseUrl
                ? _value.baseUrl
                : baseUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            apiKey: null == apiKey
                ? _value.apiKey
                : apiKey // ignore: cast_nullable_to_non_nullable
                      as String,
            model: null == model
                ? _value.model
                : model // ignore: cast_nullable_to_non_nullable
                      as String,
            runLivePrompt: null == runLivePrompt
                ? _value.runLivePrompt
                : runLivePrompt // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeAiConnectionTestRequestImplCopyWith<$Res>
    implements $WardrobeAiConnectionTestRequestCopyWith<$Res> {
  factory _$$WardrobeAiConnectionTestRequestImplCopyWith(
    _$WardrobeAiConnectionTestRequestImpl value,
    $Res Function(_$WardrobeAiConnectionTestRequestImpl) then,
  ) = __$$WardrobeAiConnectionTestRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String baseUrl, String apiKey, String model, bool runLivePrompt});
}

/// @nodoc
class __$$WardrobeAiConnectionTestRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeAiConnectionTestRequestCopyWithImpl<
          $Res,
          _$WardrobeAiConnectionTestRequestImpl
        >
    implements _$$WardrobeAiConnectionTestRequestImplCopyWith<$Res> {
  __$$WardrobeAiConnectionTestRequestImplCopyWithImpl(
    _$WardrobeAiConnectionTestRequestImpl _value,
    $Res Function(_$WardrobeAiConnectionTestRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeAiConnectionTestRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? baseUrl = null,
    Object? apiKey = null,
    Object? model = null,
    Object? runLivePrompt = null,
  }) {
    return _then(
      _$WardrobeAiConnectionTestRequestImpl(
        baseUrl: null == baseUrl
            ? _value.baseUrl
            : baseUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        apiKey: null == apiKey
            ? _value.apiKey
            : apiKey // ignore: cast_nullable_to_non_nullable
                  as String,
        model: null == model
            ? _value.model
            : model // ignore: cast_nullable_to_non_nullable
                  as String,
        runLivePrompt: null == runLivePrompt
            ? _value.runLivePrompt
            : runLivePrompt // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeAiConnectionTestRequestImpl
    implements _WardrobeAiConnectionTestRequest {
  const _$WardrobeAiConnectionTestRequestImpl({
    this.baseUrl = '',
    this.apiKey = '',
    this.model = '',
    this.runLivePrompt = false,
  });

  factory _$WardrobeAiConnectionTestRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeAiConnectionTestRequestImplFromJson(json);

  @override
  @JsonKey()
  final String baseUrl;
  @override
  @JsonKey()
  final String apiKey;
  @override
  @JsonKey()
  final String model;
  @override
  @JsonKey()
  final bool runLivePrompt;

  @override
  String toString() {
    return 'WardrobeAiConnectionTestRequest(baseUrl: $baseUrl, apiKey: $apiKey, model: $model, runLivePrompt: $runLivePrompt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeAiConnectionTestRequestImpl &&
            (identical(other.baseUrl, baseUrl) || other.baseUrl == baseUrl) &&
            (identical(other.apiKey, apiKey) || other.apiKey == apiKey) &&
            (identical(other.model, model) || other.model == model) &&
            (identical(other.runLivePrompt, runLivePrompt) ||
                other.runLivePrompt == runLivePrompt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, baseUrl, apiKey, model, runLivePrompt);

  /// Create a copy of WardrobeAiConnectionTestRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeAiConnectionTestRequestImplCopyWith<
    _$WardrobeAiConnectionTestRequestImpl
  >
  get copyWith =>
      __$$WardrobeAiConnectionTestRequestImplCopyWithImpl<
        _$WardrobeAiConnectionTestRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeAiConnectionTestRequestImplToJson(this);
  }
}

abstract class _WardrobeAiConnectionTestRequest
    implements WardrobeAiConnectionTestRequest {
  const factory _WardrobeAiConnectionTestRequest({
    final String baseUrl,
    final String apiKey,
    final String model,
    final bool runLivePrompt,
  }) = _$WardrobeAiConnectionTestRequestImpl;

  factory _WardrobeAiConnectionTestRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeAiConnectionTestRequestImpl.fromJson;

  @override
  String get baseUrl;
  @override
  String get apiKey;
  @override
  String get model;
  @override
  bool get runLivePrompt;

  /// Create a copy of WardrobeAiConnectionTestRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeAiConnectionTestRequestImplCopyWith<
    _$WardrobeAiConnectionTestRequestImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeAiModelOption _$WardrobeAiModelOptionFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeAiModelOption.fromJson(json);
}

/// @nodoc
mixin _$WardrobeAiModelOption {
  String get id => throw _privateConstructorUsedError;

  /// `omitempty` server-side — fall back to [id] when blank.
  String get displayName => throw _privateConstructorUsedError;

  /// Serializes this WardrobeAiModelOption to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeAiModelOption
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeAiModelOptionCopyWith<WardrobeAiModelOption> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeAiModelOptionCopyWith<$Res> {
  factory $WardrobeAiModelOptionCopyWith(
    WardrobeAiModelOption value,
    $Res Function(WardrobeAiModelOption) then,
  ) = _$WardrobeAiModelOptionCopyWithImpl<$Res, WardrobeAiModelOption>;
  @useResult
  $Res call({String id, String displayName});
}

/// @nodoc
class _$WardrobeAiModelOptionCopyWithImpl<
  $Res,
  $Val extends WardrobeAiModelOption
>
    implements $WardrobeAiModelOptionCopyWith<$Res> {
  _$WardrobeAiModelOptionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeAiModelOption
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? displayName = null}) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            displayName: null == displayName
                ? _value.displayName
                : displayName // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeAiModelOptionImplCopyWith<$Res>
    implements $WardrobeAiModelOptionCopyWith<$Res> {
  factory _$$WardrobeAiModelOptionImplCopyWith(
    _$WardrobeAiModelOptionImpl value,
    $Res Function(_$WardrobeAiModelOptionImpl) then,
  ) = __$$WardrobeAiModelOptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String displayName});
}

/// @nodoc
class __$$WardrobeAiModelOptionImplCopyWithImpl<$Res>
    extends
        _$WardrobeAiModelOptionCopyWithImpl<$Res, _$WardrobeAiModelOptionImpl>
    implements _$$WardrobeAiModelOptionImplCopyWith<$Res> {
  __$$WardrobeAiModelOptionImplCopyWithImpl(
    _$WardrobeAiModelOptionImpl _value,
    $Res Function(_$WardrobeAiModelOptionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeAiModelOption
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? displayName = null}) {
    return _then(
      _$WardrobeAiModelOptionImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        displayName: null == displayName
            ? _value.displayName
            : displayName // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeAiModelOptionImpl implements _WardrobeAiModelOption {
  const _$WardrobeAiModelOptionImpl({required this.id, this.displayName = ''});

  factory _$WardrobeAiModelOptionImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeAiModelOptionImplFromJson(json);

  @override
  final String id;

  /// `omitempty` server-side — fall back to [id] when blank.
  @override
  @JsonKey()
  final String displayName;

  @override
  String toString() {
    return 'WardrobeAiModelOption(id: $id, displayName: $displayName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeAiModelOptionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, displayName);

  /// Create a copy of WardrobeAiModelOption
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeAiModelOptionImplCopyWith<_$WardrobeAiModelOptionImpl>
  get copyWith =>
      __$$WardrobeAiModelOptionImplCopyWithImpl<_$WardrobeAiModelOptionImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeAiModelOptionImplToJson(this);
  }
}

abstract class _WardrobeAiModelOption implements WardrobeAiModelOption {
  const factory _WardrobeAiModelOption({
    required final String id,
    final String displayName,
  }) = _$WardrobeAiModelOptionImpl;

  factory _WardrobeAiModelOption.fromJson(Map<String, dynamic> json) =
      _$WardrobeAiModelOptionImpl.fromJson;

  @override
  String get id;

  /// `omitempty` server-side — fall back to [id] when blank.
  @override
  String get displayName;

  /// Create a copy of WardrobeAiModelOption
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeAiModelOptionImplCopyWith<_$WardrobeAiModelOptionImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeAiConnectionTestResult _$WardrobeAiConnectionTestResultFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeAiConnectionTestResult.fromJson(json);
}

/// @nodoc
mixin _$WardrobeAiConnectionTestResult {
  /// `ready` | `error`.
  String get status => throw _privateConstructorUsedError;
  String get errorCode => throw _privateConstructorUsedError;
  List<WardrobeAiModelOption> get models => throw _privateConstructorUsedError;
  bool get selectedModelAvailable => throw _privateConstructorUsedError;

  /// `not_run` | `ok` | `error`.
  String get livePrompt => throw _privateConstructorUsedError;
  String get livePromptErrorCode => throw _privateConstructorUsedError;
  bool get persisted => throw _privateConstructorUsedError;

  /// Serializes this WardrobeAiConnectionTestResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeAiConnectionTestResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeAiConnectionTestResultCopyWith<WardrobeAiConnectionTestResult>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeAiConnectionTestResultCopyWith<$Res> {
  factory $WardrobeAiConnectionTestResultCopyWith(
    WardrobeAiConnectionTestResult value,
    $Res Function(WardrobeAiConnectionTestResult) then,
  ) =
      _$WardrobeAiConnectionTestResultCopyWithImpl<
        $Res,
        WardrobeAiConnectionTestResult
      >;
  @useResult
  $Res call({
    String status,
    String errorCode,
    List<WardrobeAiModelOption> models,
    bool selectedModelAvailable,
    String livePrompt,
    String livePromptErrorCode,
    bool persisted,
  });
}

/// @nodoc
class _$WardrobeAiConnectionTestResultCopyWithImpl<
  $Res,
  $Val extends WardrobeAiConnectionTestResult
>
    implements $WardrobeAiConnectionTestResultCopyWith<$Res> {
  _$WardrobeAiConnectionTestResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeAiConnectionTestResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? errorCode = null,
    Object? models = null,
    Object? selectedModelAvailable = null,
    Object? livePrompt = null,
    Object? livePromptErrorCode = null,
    Object? persisted = null,
  }) {
    return _then(
      _value.copyWith(
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            errorCode: null == errorCode
                ? _value.errorCode
                : errorCode // ignore: cast_nullable_to_non_nullable
                      as String,
            models: null == models
                ? _value.models
                : models // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeAiModelOption>,
            selectedModelAvailable: null == selectedModelAvailable
                ? _value.selectedModelAvailable
                : selectedModelAvailable // ignore: cast_nullable_to_non_nullable
                      as bool,
            livePrompt: null == livePrompt
                ? _value.livePrompt
                : livePrompt // ignore: cast_nullable_to_non_nullable
                      as String,
            livePromptErrorCode: null == livePromptErrorCode
                ? _value.livePromptErrorCode
                : livePromptErrorCode // ignore: cast_nullable_to_non_nullable
                      as String,
            persisted: null == persisted
                ? _value.persisted
                : persisted // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeAiConnectionTestResultImplCopyWith<$Res>
    implements $WardrobeAiConnectionTestResultCopyWith<$Res> {
  factory _$$WardrobeAiConnectionTestResultImplCopyWith(
    _$WardrobeAiConnectionTestResultImpl value,
    $Res Function(_$WardrobeAiConnectionTestResultImpl) then,
  ) = __$$WardrobeAiConnectionTestResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String status,
    String errorCode,
    List<WardrobeAiModelOption> models,
    bool selectedModelAvailable,
    String livePrompt,
    String livePromptErrorCode,
    bool persisted,
  });
}

/// @nodoc
class __$$WardrobeAiConnectionTestResultImplCopyWithImpl<$Res>
    extends
        _$WardrobeAiConnectionTestResultCopyWithImpl<
          $Res,
          _$WardrobeAiConnectionTestResultImpl
        >
    implements _$$WardrobeAiConnectionTestResultImplCopyWith<$Res> {
  __$$WardrobeAiConnectionTestResultImplCopyWithImpl(
    _$WardrobeAiConnectionTestResultImpl _value,
    $Res Function(_$WardrobeAiConnectionTestResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeAiConnectionTestResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? errorCode = null,
    Object? models = null,
    Object? selectedModelAvailable = null,
    Object? livePrompt = null,
    Object? livePromptErrorCode = null,
    Object? persisted = null,
  }) {
    return _then(
      _$WardrobeAiConnectionTestResultImpl(
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        errorCode: null == errorCode
            ? _value.errorCode
            : errorCode // ignore: cast_nullable_to_non_nullable
                  as String,
        models: null == models
            ? _value._models
            : models // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeAiModelOption>,
        selectedModelAvailable: null == selectedModelAvailable
            ? _value.selectedModelAvailable
            : selectedModelAvailable // ignore: cast_nullable_to_non_nullable
                  as bool,
        livePrompt: null == livePrompt
            ? _value.livePrompt
            : livePrompt // ignore: cast_nullable_to_non_nullable
                  as String,
        livePromptErrorCode: null == livePromptErrorCode
            ? _value.livePromptErrorCode
            : livePromptErrorCode // ignore: cast_nullable_to_non_nullable
                  as String,
        persisted: null == persisted
            ? _value.persisted
            : persisted // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeAiConnectionTestResultImpl
    implements _WardrobeAiConnectionTestResult {
  const _$WardrobeAiConnectionTestResultImpl({
    required this.status,
    this.errorCode = '',
    final List<WardrobeAiModelOption> models = const <WardrobeAiModelOption>[],
    this.selectedModelAvailable = false,
    this.livePrompt = 'not_run',
    this.livePromptErrorCode = '',
    this.persisted = false,
  }) : _models = models;

  factory _$WardrobeAiConnectionTestResultImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeAiConnectionTestResultImplFromJson(json);

  /// `ready` | `error`.
  @override
  final String status;
  @override
  @JsonKey()
  final String errorCode;
  final List<WardrobeAiModelOption> _models;
  @override
  @JsonKey()
  List<WardrobeAiModelOption> get models {
    if (_models is EqualUnmodifiableListView) return _models;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_models);
  }

  @override
  @JsonKey()
  final bool selectedModelAvailable;

  /// `not_run` | `ok` | `error`.
  @override
  @JsonKey()
  final String livePrompt;
  @override
  @JsonKey()
  final String livePromptErrorCode;
  @override
  @JsonKey()
  final bool persisted;

  @override
  String toString() {
    return 'WardrobeAiConnectionTestResult(status: $status, errorCode: $errorCode, models: $models, selectedModelAvailable: $selectedModelAvailable, livePrompt: $livePrompt, livePromptErrorCode: $livePromptErrorCode, persisted: $persisted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeAiConnectionTestResultImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.errorCode, errorCode) ||
                other.errorCode == errorCode) &&
            const DeepCollectionEquality().equals(other._models, _models) &&
            (identical(other.selectedModelAvailable, selectedModelAvailable) ||
                other.selectedModelAvailable == selectedModelAvailable) &&
            (identical(other.livePrompt, livePrompt) ||
                other.livePrompt == livePrompt) &&
            (identical(other.livePromptErrorCode, livePromptErrorCode) ||
                other.livePromptErrorCode == livePromptErrorCode) &&
            (identical(other.persisted, persisted) ||
                other.persisted == persisted));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    status,
    errorCode,
    const DeepCollectionEquality().hash(_models),
    selectedModelAvailable,
    livePrompt,
    livePromptErrorCode,
    persisted,
  );

  /// Create a copy of WardrobeAiConnectionTestResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeAiConnectionTestResultImplCopyWith<
    _$WardrobeAiConnectionTestResultImpl
  >
  get copyWith =>
      __$$WardrobeAiConnectionTestResultImplCopyWithImpl<
        _$WardrobeAiConnectionTestResultImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeAiConnectionTestResultImplToJson(this);
  }
}

abstract class _WardrobeAiConnectionTestResult
    implements WardrobeAiConnectionTestResult {
  const factory _WardrobeAiConnectionTestResult({
    required final String status,
    final String errorCode,
    final List<WardrobeAiModelOption> models,
    final bool selectedModelAvailable,
    final String livePrompt,
    final String livePromptErrorCode,
    final bool persisted,
  }) = _$WardrobeAiConnectionTestResultImpl;

  factory _WardrobeAiConnectionTestResult.fromJson(Map<String, dynamic> json) =
      _$WardrobeAiConnectionTestResultImpl.fromJson;

  /// `ready` | `error`.
  @override
  String get status;
  @override
  String get errorCode;
  @override
  List<WardrobeAiModelOption> get models;
  @override
  bool get selectedModelAvailable;

  /// `not_run` | `ok` | `error`.
  @override
  String get livePrompt;
  @override
  String get livePromptErrorCode;
  @override
  bool get persisted;

  /// Create a copy of WardrobeAiConnectionTestResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeAiConnectionTestResultImplCopyWith<
    _$WardrobeAiConnectionTestResultImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobePerceptionFlag _$WardrobePerceptionFlagFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobePerceptionFlag.fromJson(json);
}

/// @nodoc
mixin _$WardrobePerceptionFlag {
  bool get enabled => throw _privateConstructorUsedError;
  int? get lastBatchTotal => throw _privateConstructorUsedError;
  int? get lastBatchAccepted => throw _privateConstructorUsedError;
  int? get lastBatchRejected => throw _privateConstructorUsedError;
  int? get lastBatchSuppressed => throw _privateConstructorUsedError;
  int? get lastBatchDurationMs => throw _privateConstructorUsedError;
  DateTime? get lastBatchAt => throw _privateConstructorUsedError;

  /// Serializes this WardrobePerceptionFlag to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobePerceptionFlag
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobePerceptionFlagCopyWith<WardrobePerceptionFlag> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobePerceptionFlagCopyWith<$Res> {
  factory $WardrobePerceptionFlagCopyWith(
    WardrobePerceptionFlag value,
    $Res Function(WardrobePerceptionFlag) then,
  ) = _$WardrobePerceptionFlagCopyWithImpl<$Res, WardrobePerceptionFlag>;
  @useResult
  $Res call({
    bool enabled,
    int? lastBatchTotal,
    int? lastBatchAccepted,
    int? lastBatchRejected,
    int? lastBatchSuppressed,
    int? lastBatchDurationMs,
    DateTime? lastBatchAt,
  });
}

/// @nodoc
class _$WardrobePerceptionFlagCopyWithImpl<
  $Res,
  $Val extends WardrobePerceptionFlag
>
    implements $WardrobePerceptionFlagCopyWith<$Res> {
  _$WardrobePerceptionFlagCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobePerceptionFlag
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? enabled = null,
    Object? lastBatchTotal = freezed,
    Object? lastBatchAccepted = freezed,
    Object? lastBatchRejected = freezed,
    Object? lastBatchSuppressed = freezed,
    Object? lastBatchDurationMs = freezed,
    Object? lastBatchAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            enabled: null == enabled
                ? _value.enabled
                : enabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            lastBatchTotal: freezed == lastBatchTotal
                ? _value.lastBatchTotal
                : lastBatchTotal // ignore: cast_nullable_to_non_nullable
                      as int?,
            lastBatchAccepted: freezed == lastBatchAccepted
                ? _value.lastBatchAccepted
                : lastBatchAccepted // ignore: cast_nullable_to_non_nullable
                      as int?,
            lastBatchRejected: freezed == lastBatchRejected
                ? _value.lastBatchRejected
                : lastBatchRejected // ignore: cast_nullable_to_non_nullable
                      as int?,
            lastBatchSuppressed: freezed == lastBatchSuppressed
                ? _value.lastBatchSuppressed
                : lastBatchSuppressed // ignore: cast_nullable_to_non_nullable
                      as int?,
            lastBatchDurationMs: freezed == lastBatchDurationMs
                ? _value.lastBatchDurationMs
                : lastBatchDurationMs // ignore: cast_nullable_to_non_nullable
                      as int?,
            lastBatchAt: freezed == lastBatchAt
                ? _value.lastBatchAt
                : lastBatchAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobePerceptionFlagImplCopyWith<$Res>
    implements $WardrobePerceptionFlagCopyWith<$Res> {
  factory _$$WardrobePerceptionFlagImplCopyWith(
    _$WardrobePerceptionFlagImpl value,
    $Res Function(_$WardrobePerceptionFlagImpl) then,
  ) = __$$WardrobePerceptionFlagImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool enabled,
    int? lastBatchTotal,
    int? lastBatchAccepted,
    int? lastBatchRejected,
    int? lastBatchSuppressed,
    int? lastBatchDurationMs,
    DateTime? lastBatchAt,
  });
}

/// @nodoc
class __$$WardrobePerceptionFlagImplCopyWithImpl<$Res>
    extends
        _$WardrobePerceptionFlagCopyWithImpl<$Res, _$WardrobePerceptionFlagImpl>
    implements _$$WardrobePerceptionFlagImplCopyWith<$Res> {
  __$$WardrobePerceptionFlagImplCopyWithImpl(
    _$WardrobePerceptionFlagImpl _value,
    $Res Function(_$WardrobePerceptionFlagImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobePerceptionFlag
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? enabled = null,
    Object? lastBatchTotal = freezed,
    Object? lastBatchAccepted = freezed,
    Object? lastBatchRejected = freezed,
    Object? lastBatchSuppressed = freezed,
    Object? lastBatchDurationMs = freezed,
    Object? lastBatchAt = freezed,
  }) {
    return _then(
      _$WardrobePerceptionFlagImpl(
        enabled: null == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        lastBatchTotal: freezed == lastBatchTotal
            ? _value.lastBatchTotal
            : lastBatchTotal // ignore: cast_nullable_to_non_nullable
                  as int?,
        lastBatchAccepted: freezed == lastBatchAccepted
            ? _value.lastBatchAccepted
            : lastBatchAccepted // ignore: cast_nullable_to_non_nullable
                  as int?,
        lastBatchRejected: freezed == lastBatchRejected
            ? _value.lastBatchRejected
            : lastBatchRejected // ignore: cast_nullable_to_non_nullable
                  as int?,
        lastBatchSuppressed: freezed == lastBatchSuppressed
            ? _value.lastBatchSuppressed
            : lastBatchSuppressed // ignore: cast_nullable_to_non_nullable
                  as int?,
        lastBatchDurationMs: freezed == lastBatchDurationMs
            ? _value.lastBatchDurationMs
            : lastBatchDurationMs // ignore: cast_nullable_to_non_nullable
                  as int?,
        lastBatchAt: freezed == lastBatchAt
            ? _value.lastBatchAt
            : lastBatchAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobePerceptionFlagImpl implements _WardrobePerceptionFlag {
  const _$WardrobePerceptionFlagImpl({
    required this.enabled,
    this.lastBatchTotal,
    this.lastBatchAccepted,
    this.lastBatchRejected,
    this.lastBatchSuppressed,
    this.lastBatchDurationMs,
    this.lastBatchAt,
  });

  factory _$WardrobePerceptionFlagImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobePerceptionFlagImplFromJson(json);

  @override
  final bool enabled;
  @override
  final int? lastBatchTotal;
  @override
  final int? lastBatchAccepted;
  @override
  final int? lastBatchRejected;
  @override
  final int? lastBatchSuppressed;
  @override
  final int? lastBatchDurationMs;
  @override
  final DateTime? lastBatchAt;

  @override
  String toString() {
    return 'WardrobePerceptionFlag(enabled: $enabled, lastBatchTotal: $lastBatchTotal, lastBatchAccepted: $lastBatchAccepted, lastBatchRejected: $lastBatchRejected, lastBatchSuppressed: $lastBatchSuppressed, lastBatchDurationMs: $lastBatchDurationMs, lastBatchAt: $lastBatchAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobePerceptionFlagImpl &&
            (identical(other.enabled, enabled) || other.enabled == enabled) &&
            (identical(other.lastBatchTotal, lastBatchTotal) ||
                other.lastBatchTotal == lastBatchTotal) &&
            (identical(other.lastBatchAccepted, lastBatchAccepted) ||
                other.lastBatchAccepted == lastBatchAccepted) &&
            (identical(other.lastBatchRejected, lastBatchRejected) ||
                other.lastBatchRejected == lastBatchRejected) &&
            (identical(other.lastBatchSuppressed, lastBatchSuppressed) ||
                other.lastBatchSuppressed == lastBatchSuppressed) &&
            (identical(other.lastBatchDurationMs, lastBatchDurationMs) ||
                other.lastBatchDurationMs == lastBatchDurationMs) &&
            (identical(other.lastBatchAt, lastBatchAt) ||
                other.lastBatchAt == lastBatchAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    enabled,
    lastBatchTotal,
    lastBatchAccepted,
    lastBatchRejected,
    lastBatchSuppressed,
    lastBatchDurationMs,
    lastBatchAt,
  );

  /// Create a copy of WardrobePerceptionFlag
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobePerceptionFlagImplCopyWith<_$WardrobePerceptionFlagImpl>
  get copyWith =>
      __$$WardrobePerceptionFlagImplCopyWithImpl<_$WardrobePerceptionFlagImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobePerceptionFlagImplToJson(this);
  }
}

abstract class _WardrobePerceptionFlag implements WardrobePerceptionFlag {
  const factory _WardrobePerceptionFlag({
    required final bool enabled,
    final int? lastBatchTotal,
    final int? lastBatchAccepted,
    final int? lastBatchRejected,
    final int? lastBatchSuppressed,
    final int? lastBatchDurationMs,
    final DateTime? lastBatchAt,
  }) = _$WardrobePerceptionFlagImpl;

  factory _WardrobePerceptionFlag.fromJson(Map<String, dynamic> json) =
      _$WardrobePerceptionFlagImpl.fromJson;

  @override
  bool get enabled;
  @override
  int? get lastBatchTotal;
  @override
  int? get lastBatchAccepted;
  @override
  int? get lastBatchRejected;
  @override
  int? get lastBatchSuppressed;
  @override
  int? get lastBatchDurationMs;
  @override
  DateTime? get lastBatchAt;

  /// Create a copy of WardrobePerceptionFlag
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobePerceptionFlagImplCopyWith<_$WardrobePerceptionFlagImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeSuggestionKindStat _$WardrobeSuggestionKindStatFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeSuggestionKindStat.fromJson(json);
}

/// @nodoc
mixin _$WardrobeSuggestionKindStat {
  String get kind => throw _privateConstructorUsedError;
  double get acceptRate =>
      throw _privateConstructorUsedError; // `FieldRename.snake` has a known digit-boundary bug (no prior
  // uppercase before the digit means no split): it would otherwise emit
  // `total30d`, not the backend's actual `total_30d` (ai.md). Explicit
  // override, same fix already applied to the style-profile models.
  @JsonKey(name: 'total_30d')
  int get total30d => throw _privateConstructorUsedError;
  bool get belowThreshold => throw _privateConstructorUsedError;

  /// Serializes this WardrobeSuggestionKindStat to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeSuggestionKindStat
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeSuggestionKindStatCopyWith<WardrobeSuggestionKindStat>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeSuggestionKindStatCopyWith<$Res> {
  factory $WardrobeSuggestionKindStatCopyWith(
    WardrobeSuggestionKindStat value,
    $Res Function(WardrobeSuggestionKindStat) then,
  ) =
      _$WardrobeSuggestionKindStatCopyWithImpl<
        $Res,
        WardrobeSuggestionKindStat
      >;
  @useResult
  $Res call({
    String kind,
    double acceptRate,
    @JsonKey(name: 'total_30d') int total30d,
    bool belowThreshold,
  });
}

/// @nodoc
class _$WardrobeSuggestionKindStatCopyWithImpl<
  $Res,
  $Val extends WardrobeSuggestionKindStat
>
    implements $WardrobeSuggestionKindStatCopyWith<$Res> {
  _$WardrobeSuggestionKindStatCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeSuggestionKindStat
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? kind = null,
    Object? acceptRate = null,
    Object? total30d = null,
    Object? belowThreshold = null,
  }) {
    return _then(
      _value.copyWith(
            kind: null == kind
                ? _value.kind
                : kind // ignore: cast_nullable_to_non_nullable
                      as String,
            acceptRate: null == acceptRate
                ? _value.acceptRate
                : acceptRate // ignore: cast_nullable_to_non_nullable
                      as double,
            total30d: null == total30d
                ? _value.total30d
                : total30d // ignore: cast_nullable_to_non_nullable
                      as int,
            belowThreshold: null == belowThreshold
                ? _value.belowThreshold
                : belowThreshold // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeSuggestionKindStatImplCopyWith<$Res>
    implements $WardrobeSuggestionKindStatCopyWith<$Res> {
  factory _$$WardrobeSuggestionKindStatImplCopyWith(
    _$WardrobeSuggestionKindStatImpl value,
    $Res Function(_$WardrobeSuggestionKindStatImpl) then,
  ) = __$$WardrobeSuggestionKindStatImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String kind,
    double acceptRate,
    @JsonKey(name: 'total_30d') int total30d,
    bool belowThreshold,
  });
}

/// @nodoc
class __$$WardrobeSuggestionKindStatImplCopyWithImpl<$Res>
    extends
        _$WardrobeSuggestionKindStatCopyWithImpl<
          $Res,
          _$WardrobeSuggestionKindStatImpl
        >
    implements _$$WardrobeSuggestionKindStatImplCopyWith<$Res> {
  __$$WardrobeSuggestionKindStatImplCopyWithImpl(
    _$WardrobeSuggestionKindStatImpl _value,
    $Res Function(_$WardrobeSuggestionKindStatImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeSuggestionKindStat
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? kind = null,
    Object? acceptRate = null,
    Object? total30d = null,
    Object? belowThreshold = null,
  }) {
    return _then(
      _$WardrobeSuggestionKindStatImpl(
        kind: null == kind
            ? _value.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as String,
        acceptRate: null == acceptRate
            ? _value.acceptRate
            : acceptRate // ignore: cast_nullable_to_non_nullable
                  as double,
        total30d: null == total30d
            ? _value.total30d
            : total30d // ignore: cast_nullable_to_non_nullable
                  as int,
        belowThreshold: null == belowThreshold
            ? _value.belowThreshold
            : belowThreshold // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeSuggestionKindStatImpl implements _WardrobeSuggestionKindStat {
  const _$WardrobeSuggestionKindStatImpl({
    required this.kind,
    required this.acceptRate,
    @JsonKey(name: 'total_30d') required this.total30d,
    required this.belowThreshold,
  });

  factory _$WardrobeSuggestionKindStatImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeSuggestionKindStatImplFromJson(json);

  @override
  final String kind;
  @override
  final double acceptRate;
  // `FieldRename.snake` has a known digit-boundary bug (no prior
  // uppercase before the digit means no split): it would otherwise emit
  // `total30d`, not the backend's actual `total_30d` (ai.md). Explicit
  // override, same fix already applied to the style-profile models.
  @override
  @JsonKey(name: 'total_30d')
  final int total30d;
  @override
  final bool belowThreshold;

  @override
  String toString() {
    return 'WardrobeSuggestionKindStat(kind: $kind, acceptRate: $acceptRate, total30d: $total30d, belowThreshold: $belowThreshold)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeSuggestionKindStatImpl &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.acceptRate, acceptRate) ||
                other.acceptRate == acceptRate) &&
            (identical(other.total30d, total30d) ||
                other.total30d == total30d) &&
            (identical(other.belowThreshold, belowThreshold) ||
                other.belowThreshold == belowThreshold));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, kind, acceptRate, total30d, belowThreshold);

  /// Create a copy of WardrobeSuggestionKindStat
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeSuggestionKindStatImplCopyWith<_$WardrobeSuggestionKindStatImpl>
  get copyWith =>
      __$$WardrobeSuggestionKindStatImplCopyWithImpl<
        _$WardrobeSuggestionKindStatImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeSuggestionKindStatImplToJson(this);
  }
}

abstract class _WardrobeSuggestionKindStat
    implements WardrobeSuggestionKindStat {
  const factory _WardrobeSuggestionKindStat({
    required final String kind,
    required final double acceptRate,
    @JsonKey(name: 'total_30d') required final int total30d,
    required final bool belowThreshold,
  }) = _$WardrobeSuggestionKindStatImpl;

  factory _WardrobeSuggestionKindStat.fromJson(Map<String, dynamic> json) =
      _$WardrobeSuggestionKindStatImpl.fromJson;

  @override
  String get kind;
  @override
  double get acceptRate; // `FieldRename.snake` has a known digit-boundary bug (no prior
  // uppercase before the digit means no split): it would otherwise emit
  // `total30d`, not the backend's actual `total_30d` (ai.md). Explicit
  // override, same fix already applied to the style-profile models.
  @override
  @JsonKey(name: 'total_30d')
  int get total30d;
  @override
  bool get belowThreshold;

  /// Create a copy of WardrobeSuggestionKindStat
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeSuggestionKindStatImplCopyWith<_$WardrobeSuggestionKindStatImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeSuggestionsFlag _$WardrobeSuggestionsFlagFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeSuggestionsFlag.fromJson(json);
}

/// @nodoc
mixin _$WardrobeSuggestionsFlag {
  bool get enabled => throw _privateConstructorUsedError;
  List<WardrobeSuggestionKindStat> get perKind =>
      throw _privateConstructorUsedError;

  /// Serializes this WardrobeSuggestionsFlag to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeSuggestionsFlag
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeSuggestionsFlagCopyWith<WardrobeSuggestionsFlag> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeSuggestionsFlagCopyWith<$Res> {
  factory $WardrobeSuggestionsFlagCopyWith(
    WardrobeSuggestionsFlag value,
    $Res Function(WardrobeSuggestionsFlag) then,
  ) = _$WardrobeSuggestionsFlagCopyWithImpl<$Res, WardrobeSuggestionsFlag>;
  @useResult
  $Res call({bool enabled, List<WardrobeSuggestionKindStat> perKind});
}

/// @nodoc
class _$WardrobeSuggestionsFlagCopyWithImpl<
  $Res,
  $Val extends WardrobeSuggestionsFlag
>
    implements $WardrobeSuggestionsFlagCopyWith<$Res> {
  _$WardrobeSuggestionsFlagCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeSuggestionsFlag
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? enabled = null, Object? perKind = null}) {
    return _then(
      _value.copyWith(
            enabled: null == enabled
                ? _value.enabled
                : enabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            perKind: null == perKind
                ? _value.perKind
                : perKind // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeSuggestionKindStat>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeSuggestionsFlagImplCopyWith<$Res>
    implements $WardrobeSuggestionsFlagCopyWith<$Res> {
  factory _$$WardrobeSuggestionsFlagImplCopyWith(
    _$WardrobeSuggestionsFlagImpl value,
    $Res Function(_$WardrobeSuggestionsFlagImpl) then,
  ) = __$$WardrobeSuggestionsFlagImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool enabled, List<WardrobeSuggestionKindStat> perKind});
}

/// @nodoc
class __$$WardrobeSuggestionsFlagImplCopyWithImpl<$Res>
    extends
        _$WardrobeSuggestionsFlagCopyWithImpl<
          $Res,
          _$WardrobeSuggestionsFlagImpl
        >
    implements _$$WardrobeSuggestionsFlagImplCopyWith<$Res> {
  __$$WardrobeSuggestionsFlagImplCopyWithImpl(
    _$WardrobeSuggestionsFlagImpl _value,
    $Res Function(_$WardrobeSuggestionsFlagImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeSuggestionsFlag
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? enabled = null, Object? perKind = null}) {
    return _then(
      _$WardrobeSuggestionsFlagImpl(
        enabled: null == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        perKind: null == perKind
            ? _value._perKind
            : perKind // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeSuggestionKindStat>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeSuggestionsFlagImpl implements _WardrobeSuggestionsFlag {
  const _$WardrobeSuggestionsFlagImpl({
    required this.enabled,
    final List<WardrobeSuggestionKindStat> perKind =
        const <WardrobeSuggestionKindStat>[],
  }) : _perKind = perKind;

  factory _$WardrobeSuggestionsFlagImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeSuggestionsFlagImplFromJson(json);

  @override
  final bool enabled;
  final List<WardrobeSuggestionKindStat> _perKind;
  @override
  @JsonKey()
  List<WardrobeSuggestionKindStat> get perKind {
    if (_perKind is EqualUnmodifiableListView) return _perKind;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_perKind);
  }

  @override
  String toString() {
    return 'WardrobeSuggestionsFlag(enabled: $enabled, perKind: $perKind)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeSuggestionsFlagImpl &&
            (identical(other.enabled, enabled) || other.enabled == enabled) &&
            const DeepCollectionEquality().equals(other._perKind, _perKind));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    enabled,
    const DeepCollectionEquality().hash(_perKind),
  );

  /// Create a copy of WardrobeSuggestionsFlag
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeSuggestionsFlagImplCopyWith<_$WardrobeSuggestionsFlagImpl>
  get copyWith =>
      __$$WardrobeSuggestionsFlagImplCopyWithImpl<
        _$WardrobeSuggestionsFlagImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeSuggestionsFlagImplToJson(this);
  }
}

abstract class _WardrobeSuggestionsFlag implements WardrobeSuggestionsFlag {
  const factory _WardrobeSuggestionsFlag({
    required final bool enabled,
    final List<WardrobeSuggestionKindStat> perKind,
  }) = _$WardrobeSuggestionsFlagImpl;

  factory _WardrobeSuggestionsFlag.fromJson(Map<String, dynamic> json) =
      _$WardrobeSuggestionsFlagImpl.fromJson;

  @override
  bool get enabled;
  @override
  List<WardrobeSuggestionKindStat> get perKind;

  /// Create a copy of WardrobeSuggestionsFlag
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeSuggestionsFlagImplCopyWith<_$WardrobeSuggestionsFlagImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeFeatureFlagUpdate _$WardrobeFeatureFlagUpdateFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeFeatureFlagUpdate.fromJson(json);
}

/// @nodoc
mixin _$WardrobeFeatureFlagUpdate {
  bool get enabled => throw _privateConstructorUsedError;

  /// Serializes this WardrobeFeatureFlagUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeFeatureFlagUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeFeatureFlagUpdateCopyWith<WardrobeFeatureFlagUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeFeatureFlagUpdateCopyWith<$Res> {
  factory $WardrobeFeatureFlagUpdateCopyWith(
    WardrobeFeatureFlagUpdate value,
    $Res Function(WardrobeFeatureFlagUpdate) then,
  ) = _$WardrobeFeatureFlagUpdateCopyWithImpl<$Res, WardrobeFeatureFlagUpdate>;
  @useResult
  $Res call({bool enabled});
}

/// @nodoc
class _$WardrobeFeatureFlagUpdateCopyWithImpl<
  $Res,
  $Val extends WardrobeFeatureFlagUpdate
>
    implements $WardrobeFeatureFlagUpdateCopyWith<$Res> {
  _$WardrobeFeatureFlagUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeFeatureFlagUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? enabled = null}) {
    return _then(
      _value.copyWith(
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
abstract class _$$WardrobeFeatureFlagUpdateImplCopyWith<$Res>
    implements $WardrobeFeatureFlagUpdateCopyWith<$Res> {
  factory _$$WardrobeFeatureFlagUpdateImplCopyWith(
    _$WardrobeFeatureFlagUpdateImpl value,
    $Res Function(_$WardrobeFeatureFlagUpdateImpl) then,
  ) = __$$WardrobeFeatureFlagUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool enabled});
}

/// @nodoc
class __$$WardrobeFeatureFlagUpdateImplCopyWithImpl<$Res>
    extends
        _$WardrobeFeatureFlagUpdateCopyWithImpl<
          $Res,
          _$WardrobeFeatureFlagUpdateImpl
        >
    implements _$$WardrobeFeatureFlagUpdateImplCopyWith<$Res> {
  __$$WardrobeFeatureFlagUpdateImplCopyWithImpl(
    _$WardrobeFeatureFlagUpdateImpl _value,
    $Res Function(_$WardrobeFeatureFlagUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeFeatureFlagUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? enabled = null}) {
    return _then(
      _$WardrobeFeatureFlagUpdateImpl(
        enabled: null == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeFeatureFlagUpdateImpl implements _WardrobeFeatureFlagUpdate {
  const _$WardrobeFeatureFlagUpdateImpl({required this.enabled});

  factory _$WardrobeFeatureFlagUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeFeatureFlagUpdateImplFromJson(json);

  @override
  final bool enabled;

  @override
  String toString() {
    return 'WardrobeFeatureFlagUpdate(enabled: $enabled)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeFeatureFlagUpdateImpl &&
            (identical(other.enabled, enabled) || other.enabled == enabled));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, enabled);

  /// Create a copy of WardrobeFeatureFlagUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeFeatureFlagUpdateImplCopyWith<_$WardrobeFeatureFlagUpdateImpl>
  get copyWith =>
      __$$WardrobeFeatureFlagUpdateImplCopyWithImpl<
        _$WardrobeFeatureFlagUpdateImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeFeatureFlagUpdateImplToJson(this);
  }
}

abstract class _WardrobeFeatureFlagUpdate implements WardrobeFeatureFlagUpdate {
  const factory _WardrobeFeatureFlagUpdate({required final bool enabled}) =
      _$WardrobeFeatureFlagUpdateImpl;

  factory _WardrobeFeatureFlagUpdate.fromJson(Map<String, dynamic> json) =
      _$WardrobeFeatureFlagUpdateImpl.fromJson;

  @override
  bool get enabled;

  /// Create a copy of WardrobeFeatureFlagUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeFeatureFlagUpdateImplCopyWith<_$WardrobeFeatureFlagUpdateImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeRawProposal _$WardrobeRawProposalFromJson(Map<String, dynamic> json) {
  return _WardrobeRawProposal.fromJson(json);
}

/// @nodoc
mixin _$WardrobeRawProposal {
  @JsonKey(name: 'Source')
  String get source => throw _privateConstructorUsedError;
  @JsonKey(name: 'FieldKey')
  String get fieldKey => throw _privateConstructorUsedError;
  @JsonKey(name: 'Value')
  Object get value => throw _privateConstructorUsedError;
  @JsonKey(name: 'Confidence')
  double get confidence => throw _privateConstructorUsedError;
  @JsonKey(name: 'Rationale')
  String? get rationale => throw _privateConstructorUsedError;
  @JsonKey(name: 'Provider')
  String get provider => throw _privateConstructorUsedError;
  @JsonKey(name: 'ModelVersion')
  String get modelVersion => throw _privateConstructorUsedError;
  @JsonKey(name: 'AIShareableUsed')
  bool get aiShareableUsed => throw _privateConstructorUsedError;

  /// Serializes this WardrobeRawProposal to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeRawProposal
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeRawProposalCopyWith<WardrobeRawProposal> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeRawProposalCopyWith<$Res> {
  factory $WardrobeRawProposalCopyWith(
    WardrobeRawProposal value,
    $Res Function(WardrobeRawProposal) then,
  ) = _$WardrobeRawProposalCopyWithImpl<$Res, WardrobeRawProposal>;
  @useResult
  $Res call({
    @JsonKey(name: 'Source') String source,
    @JsonKey(name: 'FieldKey') String fieldKey,
    @JsonKey(name: 'Value') Object value,
    @JsonKey(name: 'Confidence') double confidence,
    @JsonKey(name: 'Rationale') String? rationale,
    @JsonKey(name: 'Provider') String provider,
    @JsonKey(name: 'ModelVersion') String modelVersion,
    @JsonKey(name: 'AIShareableUsed') bool aiShareableUsed,
  });
}

/// @nodoc
class _$WardrobeRawProposalCopyWithImpl<$Res, $Val extends WardrobeRawProposal>
    implements $WardrobeRawProposalCopyWith<$Res> {
  _$WardrobeRawProposalCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeRawProposal
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? source = null,
    Object? fieldKey = null,
    Object? value = null,
    Object? confidence = null,
    Object? rationale = freezed,
    Object? provider = null,
    Object? modelVersion = null,
    Object? aiShareableUsed = null,
  }) {
    return _then(
      _value.copyWith(
            source: null == source
                ? _value.source
                : source // ignore: cast_nullable_to_non_nullable
                      as String,
            fieldKey: null == fieldKey
                ? _value.fieldKey
                : fieldKey // ignore: cast_nullable_to_non_nullable
                      as String,
            value: null == value ? _value.value : value,
            confidence: null == confidence
                ? _value.confidence
                : confidence // ignore: cast_nullable_to_non_nullable
                      as double,
            rationale: freezed == rationale
                ? _value.rationale
                : rationale // ignore: cast_nullable_to_non_nullable
                      as String?,
            provider: null == provider
                ? _value.provider
                : provider // ignore: cast_nullable_to_non_nullable
                      as String,
            modelVersion: null == modelVersion
                ? _value.modelVersion
                : modelVersion // ignore: cast_nullable_to_non_nullable
                      as String,
            aiShareableUsed: null == aiShareableUsed
                ? _value.aiShareableUsed
                : aiShareableUsed // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeRawProposalImplCopyWith<$Res>
    implements $WardrobeRawProposalCopyWith<$Res> {
  factory _$$WardrobeRawProposalImplCopyWith(
    _$WardrobeRawProposalImpl value,
    $Res Function(_$WardrobeRawProposalImpl) then,
  ) = __$$WardrobeRawProposalImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'Source') String source,
    @JsonKey(name: 'FieldKey') String fieldKey,
    @JsonKey(name: 'Value') Object value,
    @JsonKey(name: 'Confidence') double confidence,
    @JsonKey(name: 'Rationale') String? rationale,
    @JsonKey(name: 'Provider') String provider,
    @JsonKey(name: 'ModelVersion') String modelVersion,
    @JsonKey(name: 'AIShareableUsed') bool aiShareableUsed,
  });
}

/// @nodoc
class __$$WardrobeRawProposalImplCopyWithImpl<$Res>
    extends _$WardrobeRawProposalCopyWithImpl<$Res, _$WardrobeRawProposalImpl>
    implements _$$WardrobeRawProposalImplCopyWith<$Res> {
  __$$WardrobeRawProposalImplCopyWithImpl(
    _$WardrobeRawProposalImpl _value,
    $Res Function(_$WardrobeRawProposalImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeRawProposal
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? source = null,
    Object? fieldKey = null,
    Object? value = null,
    Object? confidence = null,
    Object? rationale = freezed,
    Object? provider = null,
    Object? modelVersion = null,
    Object? aiShareableUsed = null,
  }) {
    return _then(
      _$WardrobeRawProposalImpl(
        source: null == source
            ? _value.source
            : source // ignore: cast_nullable_to_non_nullable
                  as String,
        fieldKey: null == fieldKey
            ? _value.fieldKey
            : fieldKey // ignore: cast_nullable_to_non_nullable
                  as String,
        value: null == value ? _value.value : value,
        confidence: null == confidence
            ? _value.confidence
            : confidence // ignore: cast_nullable_to_non_nullable
                  as double,
        rationale: freezed == rationale
            ? _value.rationale
            : rationale // ignore: cast_nullable_to_non_nullable
                  as String?,
        provider: null == provider
            ? _value.provider
            : provider // ignore: cast_nullable_to_non_nullable
                  as String,
        modelVersion: null == modelVersion
            ? _value.modelVersion
            : modelVersion // ignore: cast_nullable_to_non_nullable
                  as String,
        aiShareableUsed: null == aiShareableUsed
            ? _value.aiShareableUsed
            : aiShareableUsed // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WardrobeRawProposalImpl implements _WardrobeRawProposal {
  const _$WardrobeRawProposalImpl({
    @JsonKey(name: 'Source') required this.source,
    @JsonKey(name: 'FieldKey') required this.fieldKey,
    @JsonKey(name: 'Value') required this.value,
    @JsonKey(name: 'Confidence') required this.confidence,
    @JsonKey(name: 'Rationale') this.rationale,
    @JsonKey(name: 'Provider') required this.provider,
    @JsonKey(name: 'ModelVersion') required this.modelVersion,
    @JsonKey(name: 'AIShareableUsed') required this.aiShareableUsed,
  });

  factory _$WardrobeRawProposalImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeRawProposalImplFromJson(json);

  @override
  @JsonKey(name: 'Source')
  final String source;
  @override
  @JsonKey(name: 'FieldKey')
  final String fieldKey;
  @override
  @JsonKey(name: 'Value')
  final Object value;
  @override
  @JsonKey(name: 'Confidence')
  final double confidence;
  @override
  @JsonKey(name: 'Rationale')
  final String? rationale;
  @override
  @JsonKey(name: 'Provider')
  final String provider;
  @override
  @JsonKey(name: 'ModelVersion')
  final String modelVersion;
  @override
  @JsonKey(name: 'AIShareableUsed')
  final bool aiShareableUsed;

  @override
  String toString() {
    return 'WardrobeRawProposal(source: $source, fieldKey: $fieldKey, value: $value, confidence: $confidence, rationale: $rationale, provider: $provider, modelVersion: $modelVersion, aiShareableUsed: $aiShareableUsed)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeRawProposalImpl &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.fieldKey, fieldKey) ||
                other.fieldKey == fieldKey) &&
            const DeepCollectionEquality().equals(other.value, value) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence) &&
            (identical(other.rationale, rationale) ||
                other.rationale == rationale) &&
            (identical(other.provider, provider) ||
                other.provider == provider) &&
            (identical(other.modelVersion, modelVersion) ||
                other.modelVersion == modelVersion) &&
            (identical(other.aiShareableUsed, aiShareableUsed) ||
                other.aiShareableUsed == aiShareableUsed));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    source,
    fieldKey,
    const DeepCollectionEquality().hash(value),
    confidence,
    rationale,
    provider,
    modelVersion,
    aiShareableUsed,
  );

  /// Create a copy of WardrobeRawProposal
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeRawProposalImplCopyWith<_$WardrobeRawProposalImpl> get copyWith =>
      __$$WardrobeRawProposalImplCopyWithImpl<_$WardrobeRawProposalImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeRawProposalImplToJson(this);
  }
}

abstract class _WardrobeRawProposal implements WardrobeRawProposal {
  const factory _WardrobeRawProposal({
    @JsonKey(name: 'Source') required final String source,
    @JsonKey(name: 'FieldKey') required final String fieldKey,
    @JsonKey(name: 'Value') required final Object value,
    @JsonKey(name: 'Confidence') required final double confidence,
    @JsonKey(name: 'Rationale') final String? rationale,
    @JsonKey(name: 'Provider') required final String provider,
    @JsonKey(name: 'ModelVersion') required final String modelVersion,
    @JsonKey(name: 'AIShareableUsed') required final bool aiShareableUsed,
  }) = _$WardrobeRawProposalImpl;

  factory _WardrobeRawProposal.fromJson(Map<String, dynamic> json) =
      _$WardrobeRawProposalImpl.fromJson;

  @override
  @JsonKey(name: 'Source')
  String get source;
  @override
  @JsonKey(name: 'FieldKey')
  String get fieldKey;
  @override
  @JsonKey(name: 'Value')
  Object get value;
  @override
  @JsonKey(name: 'Confidence')
  double get confidence;
  @override
  @JsonKey(name: 'Rationale')
  String? get rationale;
  @override
  @JsonKey(name: 'Provider')
  String get provider;
  @override
  @JsonKey(name: 'ModelVersion')
  String get modelVersion;
  @override
  @JsonKey(name: 'AIShareableUsed')
  bool get aiShareableUsed;

  /// Create a copy of WardrobeRawProposal
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeRawProposalImplCopyWith<_$WardrobeRawProposalImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobePerceptionSubmitRequest _$WardrobePerceptionSubmitRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobePerceptionSubmitRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobePerceptionSubmitRequest {
  String get itemId => throw _privateConstructorUsedError;

  /// `photo` | `label` | `receipt`.
  String get batchKind => throw _privateConstructorUsedError;
  List<WardrobeRawProposal> get proposals => throw _privateConstructorUsedError;

  /// Serializes this WardrobePerceptionSubmitRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobePerceptionSubmitRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobePerceptionSubmitRequestCopyWith<WardrobePerceptionSubmitRequest>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobePerceptionSubmitRequestCopyWith<$Res> {
  factory $WardrobePerceptionSubmitRequestCopyWith(
    WardrobePerceptionSubmitRequest value,
    $Res Function(WardrobePerceptionSubmitRequest) then,
  ) =
      _$WardrobePerceptionSubmitRequestCopyWithImpl<
        $Res,
        WardrobePerceptionSubmitRequest
      >;
  @useResult
  $Res call({
    String itemId,
    String batchKind,
    List<WardrobeRawProposal> proposals,
  });
}

/// @nodoc
class _$WardrobePerceptionSubmitRequestCopyWithImpl<
  $Res,
  $Val extends WardrobePerceptionSubmitRequest
>
    implements $WardrobePerceptionSubmitRequestCopyWith<$Res> {
  _$WardrobePerceptionSubmitRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobePerceptionSubmitRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemId = null,
    Object? batchKind = null,
    Object? proposals = null,
  }) {
    return _then(
      _value.copyWith(
            itemId: null == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as String,
            batchKind: null == batchKind
                ? _value.batchKind
                : batchKind // ignore: cast_nullable_to_non_nullable
                      as String,
            proposals: null == proposals
                ? _value.proposals
                : proposals // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeRawProposal>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobePerceptionSubmitRequestImplCopyWith<$Res>
    implements $WardrobePerceptionSubmitRequestCopyWith<$Res> {
  factory _$$WardrobePerceptionSubmitRequestImplCopyWith(
    _$WardrobePerceptionSubmitRequestImpl value,
    $Res Function(_$WardrobePerceptionSubmitRequestImpl) then,
  ) = __$$WardrobePerceptionSubmitRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String itemId,
    String batchKind,
    List<WardrobeRawProposal> proposals,
  });
}

/// @nodoc
class __$$WardrobePerceptionSubmitRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobePerceptionSubmitRequestCopyWithImpl<
          $Res,
          _$WardrobePerceptionSubmitRequestImpl
        >
    implements _$$WardrobePerceptionSubmitRequestImplCopyWith<$Res> {
  __$$WardrobePerceptionSubmitRequestImplCopyWithImpl(
    _$WardrobePerceptionSubmitRequestImpl _value,
    $Res Function(_$WardrobePerceptionSubmitRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobePerceptionSubmitRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemId = null,
    Object? batchKind = null,
    Object? proposals = null,
  }) {
    return _then(
      _$WardrobePerceptionSubmitRequestImpl(
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String,
        batchKind: null == batchKind
            ? _value.batchKind
            : batchKind // ignore: cast_nullable_to_non_nullable
                  as String,
        proposals: null == proposals
            ? _value._proposals
            : proposals // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeRawProposal>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobePerceptionSubmitRequestImpl
    implements _WardrobePerceptionSubmitRequest {
  const _$WardrobePerceptionSubmitRequestImpl({
    required this.itemId,
    required this.batchKind,
    required final List<WardrobeRawProposal> proposals,
  }) : _proposals = proposals;

  factory _$WardrobePerceptionSubmitRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobePerceptionSubmitRequestImplFromJson(json);

  @override
  final String itemId;

  /// `photo` | `label` | `receipt`.
  @override
  final String batchKind;
  final List<WardrobeRawProposal> _proposals;
  @override
  List<WardrobeRawProposal> get proposals {
    if (_proposals is EqualUnmodifiableListView) return _proposals;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_proposals);
  }

  @override
  String toString() {
    return 'WardrobePerceptionSubmitRequest(itemId: $itemId, batchKind: $batchKind, proposals: $proposals)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobePerceptionSubmitRequestImpl &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.batchKind, batchKind) ||
                other.batchKind == batchKind) &&
            const DeepCollectionEquality().equals(
              other._proposals,
              _proposals,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    itemId,
    batchKind,
    const DeepCollectionEquality().hash(_proposals),
  );

  /// Create a copy of WardrobePerceptionSubmitRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobePerceptionSubmitRequestImplCopyWith<
    _$WardrobePerceptionSubmitRequestImpl
  >
  get copyWith =>
      __$$WardrobePerceptionSubmitRequestImplCopyWithImpl<
        _$WardrobePerceptionSubmitRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobePerceptionSubmitRequestImplToJson(this);
  }
}

abstract class _WardrobePerceptionSubmitRequest
    implements WardrobePerceptionSubmitRequest {
  const factory _WardrobePerceptionSubmitRequest({
    required final String itemId,
    required final String batchKind,
    required final List<WardrobeRawProposal> proposals,
  }) = _$WardrobePerceptionSubmitRequestImpl;

  factory _WardrobePerceptionSubmitRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobePerceptionSubmitRequestImpl.fromJson;

  @override
  String get itemId;

  /// `photo` | `label` | `receipt`.
  @override
  String get batchKind;
  @override
  List<WardrobeRawProposal> get proposals;

  /// Create a copy of WardrobePerceptionSubmitRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobePerceptionSubmitRequestImplCopyWith<
    _$WardrobePerceptionSubmitRequestImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobePerceptionSubmitResponse _$WardrobePerceptionSubmitResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobePerceptionSubmitResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobePerceptionSubmitResponse {
  String get batchId => throw _privateConstructorUsedError;
  String get itemId => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;

  /// Serializes this WardrobePerceptionSubmitResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobePerceptionSubmitResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobePerceptionSubmitResponseCopyWith<WardrobePerceptionSubmitResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobePerceptionSubmitResponseCopyWith<$Res> {
  factory $WardrobePerceptionSubmitResponseCopyWith(
    WardrobePerceptionSubmitResponse value,
    $Res Function(WardrobePerceptionSubmitResponse) then,
  ) =
      _$WardrobePerceptionSubmitResponseCopyWithImpl<
        $Res,
        WardrobePerceptionSubmitResponse
      >;
  @useResult
  $Res call({String batchId, String itemId, String status});
}

/// @nodoc
class _$WardrobePerceptionSubmitResponseCopyWithImpl<
  $Res,
  $Val extends WardrobePerceptionSubmitResponse
>
    implements $WardrobePerceptionSubmitResponseCopyWith<$Res> {
  _$WardrobePerceptionSubmitResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobePerceptionSubmitResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? batchId = null,
    Object? itemId = null,
    Object? status = null,
  }) {
    return _then(
      _value.copyWith(
            batchId: null == batchId
                ? _value.batchId
                : batchId // ignore: cast_nullable_to_non_nullable
                      as String,
            itemId: null == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobePerceptionSubmitResponseImplCopyWith<$Res>
    implements $WardrobePerceptionSubmitResponseCopyWith<$Res> {
  factory _$$WardrobePerceptionSubmitResponseImplCopyWith(
    _$WardrobePerceptionSubmitResponseImpl value,
    $Res Function(_$WardrobePerceptionSubmitResponseImpl) then,
  ) = __$$WardrobePerceptionSubmitResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String batchId, String itemId, String status});
}

/// @nodoc
class __$$WardrobePerceptionSubmitResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobePerceptionSubmitResponseCopyWithImpl<
          $Res,
          _$WardrobePerceptionSubmitResponseImpl
        >
    implements _$$WardrobePerceptionSubmitResponseImplCopyWith<$Res> {
  __$$WardrobePerceptionSubmitResponseImplCopyWithImpl(
    _$WardrobePerceptionSubmitResponseImpl _value,
    $Res Function(_$WardrobePerceptionSubmitResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobePerceptionSubmitResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? batchId = null,
    Object? itemId = null,
    Object? status = null,
  }) {
    return _then(
      _$WardrobePerceptionSubmitResponseImpl(
        batchId: null == batchId
            ? _value.batchId
            : batchId // ignore: cast_nullable_to_non_nullable
                  as String,
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobePerceptionSubmitResponseImpl
    implements _WardrobePerceptionSubmitResponse {
  const _$WardrobePerceptionSubmitResponseImpl({
    required this.batchId,
    required this.itemId,
    required this.status,
  });

  factory _$WardrobePerceptionSubmitResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobePerceptionSubmitResponseImplFromJson(json);

  @override
  final String batchId;
  @override
  final String itemId;
  @override
  final String status;

  @override
  String toString() {
    return 'WardrobePerceptionSubmitResponse(batchId: $batchId, itemId: $itemId, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobePerceptionSubmitResponseImpl &&
            (identical(other.batchId, batchId) || other.batchId == batchId) &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, batchId, itemId, status);

  /// Create a copy of WardrobePerceptionSubmitResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobePerceptionSubmitResponseImplCopyWith<
    _$WardrobePerceptionSubmitResponseImpl
  >
  get copyWith =>
      __$$WardrobePerceptionSubmitResponseImplCopyWithImpl<
        _$WardrobePerceptionSubmitResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobePerceptionSubmitResponseImplToJson(this);
  }
}

abstract class _WardrobePerceptionSubmitResponse
    implements WardrobePerceptionSubmitResponse {
  const factory _WardrobePerceptionSubmitResponse({
    required final String batchId,
    required final String itemId,
    required final String status,
  }) = _$WardrobePerceptionSubmitResponseImpl;

  factory _WardrobePerceptionSubmitResponse.fromJson(
    Map<String, dynamic> json,
  ) = _$WardrobePerceptionSubmitResponseImpl.fromJson;

  @override
  String get batchId;
  @override
  String get itemId;
  @override
  String get status;

  /// Create a copy of WardrobePerceptionSubmitResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobePerceptionSubmitResponseImplCopyWith<
    _$WardrobePerceptionSubmitResponseImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobePerceptionProposal _$WardrobePerceptionProposalFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobePerceptionProposal.fromJson(json);
}

/// @nodoc
mixin _$WardrobePerceptionProposal {
  String get id => throw _privateConstructorUsedError;
  String get itemId => throw _privateConstructorUsedError;

  /// `vision_ocr` | `vision_classify` | `vision_colour` | `vision_material`
  /// | `vision_gen`.
  String get source => throw _privateConstructorUsedError;
  String get fieldKey => throw _privateConstructorUsedError;

  /// Raw JSON (`interface{}` server-side): a string, number, list or
  /// object — never assume a type when rendering.
  Object? get value => throw _privateConstructorUsedError;
  double get confidence => throw _privateConstructorUsedError;
  String? get rationale => throw _privateConstructorUsedError;
  String get provider => throw _privateConstructorUsedError;
  String get modelVersion => throw _privateConstructorUsedError;
  bool get aiShareableUsed => throw _privateConstructorUsedError;

  /// `pending` | `accepted` | `rejected` | `suppressed` | `failed`.
  String get status => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get decidedAt => throw _privateConstructorUsedError;
  String? get decidedBy => throw _privateConstructorUsedError;

  /// Serializes this WardrobePerceptionProposal to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobePerceptionProposal
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobePerceptionProposalCopyWith<WardrobePerceptionProposal>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobePerceptionProposalCopyWith<$Res> {
  factory $WardrobePerceptionProposalCopyWith(
    WardrobePerceptionProposal value,
    $Res Function(WardrobePerceptionProposal) then,
  ) =
      _$WardrobePerceptionProposalCopyWithImpl<
        $Res,
        WardrobePerceptionProposal
      >;
  @useResult
  $Res call({
    String id,
    String itemId,
    String source,
    String fieldKey,
    Object? value,
    double confidence,
    String? rationale,
    String provider,
    String modelVersion,
    bool aiShareableUsed,
    String status,
    DateTime createdAt,
    DateTime? decidedAt,
    String? decidedBy,
  });
}

/// @nodoc
class _$WardrobePerceptionProposalCopyWithImpl<
  $Res,
  $Val extends WardrobePerceptionProposal
>
    implements $WardrobePerceptionProposalCopyWith<$Res> {
  _$WardrobePerceptionProposalCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobePerceptionProposal
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? itemId = null,
    Object? source = null,
    Object? fieldKey = null,
    Object? value = freezed,
    Object? confidence = null,
    Object? rationale = freezed,
    Object? provider = null,
    Object? modelVersion = null,
    Object? aiShareableUsed = null,
    Object? status = null,
    Object? createdAt = null,
    Object? decidedAt = freezed,
    Object? decidedBy = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            itemId: null == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as String,
            source: null == source
                ? _value.source
                : source // ignore: cast_nullable_to_non_nullable
                      as String,
            fieldKey: null == fieldKey
                ? _value.fieldKey
                : fieldKey // ignore: cast_nullable_to_non_nullable
                      as String,
            value: freezed == value ? _value.value : value,
            confidence: null == confidence
                ? _value.confidence
                : confidence // ignore: cast_nullable_to_non_nullable
                      as double,
            rationale: freezed == rationale
                ? _value.rationale
                : rationale // ignore: cast_nullable_to_non_nullable
                      as String?,
            provider: null == provider
                ? _value.provider
                : provider // ignore: cast_nullable_to_non_nullable
                      as String,
            modelVersion: null == modelVersion
                ? _value.modelVersion
                : modelVersion // ignore: cast_nullable_to_non_nullable
                      as String,
            aiShareableUsed: null == aiShareableUsed
                ? _value.aiShareableUsed
                : aiShareableUsed // ignore: cast_nullable_to_non_nullable
                      as bool,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            decidedAt: freezed == decidedAt
                ? _value.decidedAt
                : decidedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            decidedBy: freezed == decidedBy
                ? _value.decidedBy
                : decidedBy // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobePerceptionProposalImplCopyWith<$Res>
    implements $WardrobePerceptionProposalCopyWith<$Res> {
  factory _$$WardrobePerceptionProposalImplCopyWith(
    _$WardrobePerceptionProposalImpl value,
    $Res Function(_$WardrobePerceptionProposalImpl) then,
  ) = __$$WardrobePerceptionProposalImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String itemId,
    String source,
    String fieldKey,
    Object? value,
    double confidence,
    String? rationale,
    String provider,
    String modelVersion,
    bool aiShareableUsed,
    String status,
    DateTime createdAt,
    DateTime? decidedAt,
    String? decidedBy,
  });
}

/// @nodoc
class __$$WardrobePerceptionProposalImplCopyWithImpl<$Res>
    extends
        _$WardrobePerceptionProposalCopyWithImpl<
          $Res,
          _$WardrobePerceptionProposalImpl
        >
    implements _$$WardrobePerceptionProposalImplCopyWith<$Res> {
  __$$WardrobePerceptionProposalImplCopyWithImpl(
    _$WardrobePerceptionProposalImpl _value,
    $Res Function(_$WardrobePerceptionProposalImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobePerceptionProposal
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? itemId = null,
    Object? source = null,
    Object? fieldKey = null,
    Object? value = freezed,
    Object? confidence = null,
    Object? rationale = freezed,
    Object? provider = null,
    Object? modelVersion = null,
    Object? aiShareableUsed = null,
    Object? status = null,
    Object? createdAt = null,
    Object? decidedAt = freezed,
    Object? decidedBy = freezed,
  }) {
    return _then(
      _$WardrobePerceptionProposalImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String,
        source: null == source
            ? _value.source
            : source // ignore: cast_nullable_to_non_nullable
                  as String,
        fieldKey: null == fieldKey
            ? _value.fieldKey
            : fieldKey // ignore: cast_nullable_to_non_nullable
                  as String,
        value: freezed == value ? _value.value : value,
        confidence: null == confidence
            ? _value.confidence
            : confidence // ignore: cast_nullable_to_non_nullable
                  as double,
        rationale: freezed == rationale
            ? _value.rationale
            : rationale // ignore: cast_nullable_to_non_nullable
                  as String?,
        provider: null == provider
            ? _value.provider
            : provider // ignore: cast_nullable_to_non_nullable
                  as String,
        modelVersion: null == modelVersion
            ? _value.modelVersion
            : modelVersion // ignore: cast_nullable_to_non_nullable
                  as String,
        aiShareableUsed: null == aiShareableUsed
            ? _value.aiShareableUsed
            : aiShareableUsed // ignore: cast_nullable_to_non_nullable
                  as bool,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        decidedAt: freezed == decidedAt
            ? _value.decidedAt
            : decidedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        decidedBy: freezed == decidedBy
            ? _value.decidedBy
            : decidedBy // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobePerceptionProposalImpl implements _WardrobePerceptionProposal {
  const _$WardrobePerceptionProposalImpl({
    required this.id,
    required this.itemId,
    required this.source,
    required this.fieldKey,
    this.value,
    required this.confidence,
    this.rationale,
    this.provider = '',
    this.modelVersion = '',
    this.aiShareableUsed = false,
    required this.status,
    required this.createdAt,
    this.decidedAt,
    this.decidedBy,
  });

  factory _$WardrobePerceptionProposalImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobePerceptionProposalImplFromJson(json);

  @override
  final String id;
  @override
  final String itemId;

  /// `vision_ocr` | `vision_classify` | `vision_colour` | `vision_material`
  /// | `vision_gen`.
  @override
  final String source;
  @override
  final String fieldKey;

  /// Raw JSON (`interface{}` server-side): a string, number, list or
  /// object — never assume a type when rendering.
  @override
  final Object? value;
  @override
  final double confidence;
  @override
  final String? rationale;
  @override
  @JsonKey()
  final String provider;
  @override
  @JsonKey()
  final String modelVersion;
  @override
  @JsonKey()
  final bool aiShareableUsed;

  /// `pending` | `accepted` | `rejected` | `suppressed` | `failed`.
  @override
  final String status;
  @override
  final DateTime createdAt;
  @override
  final DateTime? decidedAt;
  @override
  final String? decidedBy;

  @override
  String toString() {
    return 'WardrobePerceptionProposal(id: $id, itemId: $itemId, source: $source, fieldKey: $fieldKey, value: $value, confidence: $confidence, rationale: $rationale, provider: $provider, modelVersion: $modelVersion, aiShareableUsed: $aiShareableUsed, status: $status, createdAt: $createdAt, decidedAt: $decidedAt, decidedBy: $decidedBy)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobePerceptionProposalImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.fieldKey, fieldKey) ||
                other.fieldKey == fieldKey) &&
            const DeepCollectionEquality().equals(other.value, value) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence) &&
            (identical(other.rationale, rationale) ||
                other.rationale == rationale) &&
            (identical(other.provider, provider) ||
                other.provider == provider) &&
            (identical(other.modelVersion, modelVersion) ||
                other.modelVersion == modelVersion) &&
            (identical(other.aiShareableUsed, aiShareableUsed) ||
                other.aiShareableUsed == aiShareableUsed) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.decidedAt, decidedAt) ||
                other.decidedAt == decidedAt) &&
            (identical(other.decidedBy, decidedBy) ||
                other.decidedBy == decidedBy));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    itemId,
    source,
    fieldKey,
    const DeepCollectionEquality().hash(value),
    confidence,
    rationale,
    provider,
    modelVersion,
    aiShareableUsed,
    status,
    createdAt,
    decidedAt,
    decidedBy,
  );

  /// Create a copy of WardrobePerceptionProposal
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobePerceptionProposalImplCopyWith<_$WardrobePerceptionProposalImpl>
  get copyWith =>
      __$$WardrobePerceptionProposalImplCopyWithImpl<
        _$WardrobePerceptionProposalImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobePerceptionProposalImplToJson(this);
  }
}

abstract class _WardrobePerceptionProposal
    implements WardrobePerceptionProposal {
  const factory _WardrobePerceptionProposal({
    required final String id,
    required final String itemId,
    required final String source,
    required final String fieldKey,
    final Object? value,
    required final double confidence,
    final String? rationale,
    final String provider,
    final String modelVersion,
    final bool aiShareableUsed,
    required final String status,
    required final DateTime createdAt,
    final DateTime? decidedAt,
    final String? decidedBy,
  }) = _$WardrobePerceptionProposalImpl;

  factory _WardrobePerceptionProposal.fromJson(Map<String, dynamic> json) =
      _$WardrobePerceptionProposalImpl.fromJson;

  @override
  String get id;
  @override
  String get itemId;

  /// `vision_ocr` | `vision_classify` | `vision_colour` | `vision_material`
  /// | `vision_gen`.
  @override
  String get source;
  @override
  String get fieldKey;

  /// Raw JSON (`interface{}` server-side): a string, number, list or
  /// object — never assume a type when rendering.
  @override
  Object? get value;
  @override
  double get confidence;
  @override
  String? get rationale;
  @override
  String get provider;
  @override
  String get modelVersion;
  @override
  bool get aiShareableUsed;

  /// `pending` | `accepted` | `rejected` | `suppressed` | `failed`.
  @override
  String get status;
  @override
  DateTime get createdAt;
  @override
  DateTime? get decidedAt;
  @override
  String? get decidedBy;

  /// Create a copy of WardrobePerceptionProposal
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobePerceptionProposalImplCopyWith<_$WardrobePerceptionProposalImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobePerceptionBatch _$WardrobePerceptionBatchFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobePerceptionBatch.fromJson(json);
}

/// @nodoc
mixin _$WardrobePerceptionBatch {
  String get id => throw _privateConstructorUsedError;
  String get itemId => throw _privateConstructorUsedError;
  String get kind => throw _privateConstructorUsedError;

  /// `running` | `succeeded` | `failed`.
  String get status => throw _privateConstructorUsedError;
  DateTime get startedAt => throw _privateConstructorUsedError;
  DateTime? get finishedAt => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;
  int get proposalsTotal => throw _privateConstructorUsedError;
  int get proposalsSuppressed => throw _privateConstructorUsedError;
  int get proposalsAccepted => throw _privateConstructorUsedError;
  int get proposalsRejected => throw _privateConstructorUsedError;
  int? get durationMs => throw _privateConstructorUsedError;

  /// Serializes this WardrobePerceptionBatch to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobePerceptionBatch
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobePerceptionBatchCopyWith<WardrobePerceptionBatch> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobePerceptionBatchCopyWith<$Res> {
  factory $WardrobePerceptionBatchCopyWith(
    WardrobePerceptionBatch value,
    $Res Function(WardrobePerceptionBatch) then,
  ) = _$WardrobePerceptionBatchCopyWithImpl<$Res, WardrobePerceptionBatch>;
  @useResult
  $Res call({
    String id,
    String itemId,
    String kind,
    String status,
    DateTime startedAt,
    DateTime? finishedAt,
    String? error,
    int proposalsTotal,
    int proposalsSuppressed,
    int proposalsAccepted,
    int proposalsRejected,
    int? durationMs,
  });
}

/// @nodoc
class _$WardrobePerceptionBatchCopyWithImpl<
  $Res,
  $Val extends WardrobePerceptionBatch
>
    implements $WardrobePerceptionBatchCopyWith<$Res> {
  _$WardrobePerceptionBatchCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobePerceptionBatch
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? itemId = null,
    Object? kind = null,
    Object? status = null,
    Object? startedAt = null,
    Object? finishedAt = freezed,
    Object? error = freezed,
    Object? proposalsTotal = null,
    Object? proposalsSuppressed = null,
    Object? proposalsAccepted = null,
    Object? proposalsRejected = null,
    Object? durationMs = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            itemId: null == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as String,
            kind: null == kind
                ? _value.kind
                : kind // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            startedAt: null == startedAt
                ? _value.startedAt
                : startedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            finishedAt: freezed == finishedAt
                ? _value.finishedAt
                : finishedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            error: freezed == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as String?,
            proposalsTotal: null == proposalsTotal
                ? _value.proposalsTotal
                : proposalsTotal // ignore: cast_nullable_to_non_nullable
                      as int,
            proposalsSuppressed: null == proposalsSuppressed
                ? _value.proposalsSuppressed
                : proposalsSuppressed // ignore: cast_nullable_to_non_nullable
                      as int,
            proposalsAccepted: null == proposalsAccepted
                ? _value.proposalsAccepted
                : proposalsAccepted // ignore: cast_nullable_to_non_nullable
                      as int,
            proposalsRejected: null == proposalsRejected
                ? _value.proposalsRejected
                : proposalsRejected // ignore: cast_nullable_to_non_nullable
                      as int,
            durationMs: freezed == durationMs
                ? _value.durationMs
                : durationMs // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobePerceptionBatchImplCopyWith<$Res>
    implements $WardrobePerceptionBatchCopyWith<$Res> {
  factory _$$WardrobePerceptionBatchImplCopyWith(
    _$WardrobePerceptionBatchImpl value,
    $Res Function(_$WardrobePerceptionBatchImpl) then,
  ) = __$$WardrobePerceptionBatchImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String itemId,
    String kind,
    String status,
    DateTime startedAt,
    DateTime? finishedAt,
    String? error,
    int proposalsTotal,
    int proposalsSuppressed,
    int proposalsAccepted,
    int proposalsRejected,
    int? durationMs,
  });
}

/// @nodoc
class __$$WardrobePerceptionBatchImplCopyWithImpl<$Res>
    extends
        _$WardrobePerceptionBatchCopyWithImpl<
          $Res,
          _$WardrobePerceptionBatchImpl
        >
    implements _$$WardrobePerceptionBatchImplCopyWith<$Res> {
  __$$WardrobePerceptionBatchImplCopyWithImpl(
    _$WardrobePerceptionBatchImpl _value,
    $Res Function(_$WardrobePerceptionBatchImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobePerceptionBatch
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? itemId = null,
    Object? kind = null,
    Object? status = null,
    Object? startedAt = null,
    Object? finishedAt = freezed,
    Object? error = freezed,
    Object? proposalsTotal = null,
    Object? proposalsSuppressed = null,
    Object? proposalsAccepted = null,
    Object? proposalsRejected = null,
    Object? durationMs = freezed,
  }) {
    return _then(
      _$WardrobePerceptionBatchImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String,
        kind: null == kind
            ? _value.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        startedAt: null == startedAt
            ? _value.startedAt
            : startedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        finishedAt: freezed == finishedAt
            ? _value.finishedAt
            : finishedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        error: freezed == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String?,
        proposalsTotal: null == proposalsTotal
            ? _value.proposalsTotal
            : proposalsTotal // ignore: cast_nullable_to_non_nullable
                  as int,
        proposalsSuppressed: null == proposalsSuppressed
            ? _value.proposalsSuppressed
            : proposalsSuppressed // ignore: cast_nullable_to_non_nullable
                  as int,
        proposalsAccepted: null == proposalsAccepted
            ? _value.proposalsAccepted
            : proposalsAccepted // ignore: cast_nullable_to_non_nullable
                  as int,
        proposalsRejected: null == proposalsRejected
            ? _value.proposalsRejected
            : proposalsRejected // ignore: cast_nullable_to_non_nullable
                  as int,
        durationMs: freezed == durationMs
            ? _value.durationMs
            : durationMs // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobePerceptionBatchImpl implements _WardrobePerceptionBatch {
  const _$WardrobePerceptionBatchImpl({
    required this.id,
    required this.itemId,
    required this.kind,
    required this.status,
    required this.startedAt,
    this.finishedAt,
    this.error,
    required this.proposalsTotal,
    required this.proposalsSuppressed,
    required this.proposalsAccepted,
    required this.proposalsRejected,
    this.durationMs,
  });

  factory _$WardrobePerceptionBatchImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobePerceptionBatchImplFromJson(json);

  @override
  final String id;
  @override
  final String itemId;
  @override
  final String kind;

  /// `running` | `succeeded` | `failed`.
  @override
  final String status;
  @override
  final DateTime startedAt;
  @override
  final DateTime? finishedAt;
  @override
  final String? error;
  @override
  final int proposalsTotal;
  @override
  final int proposalsSuppressed;
  @override
  final int proposalsAccepted;
  @override
  final int proposalsRejected;
  @override
  final int? durationMs;

  @override
  String toString() {
    return 'WardrobePerceptionBatch(id: $id, itemId: $itemId, kind: $kind, status: $status, startedAt: $startedAt, finishedAt: $finishedAt, error: $error, proposalsTotal: $proposalsTotal, proposalsSuppressed: $proposalsSuppressed, proposalsAccepted: $proposalsAccepted, proposalsRejected: $proposalsRejected, durationMs: $durationMs)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobePerceptionBatchImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.finishedAt, finishedAt) ||
                other.finishedAt == finishedAt) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.proposalsTotal, proposalsTotal) ||
                other.proposalsTotal == proposalsTotal) &&
            (identical(other.proposalsSuppressed, proposalsSuppressed) ||
                other.proposalsSuppressed == proposalsSuppressed) &&
            (identical(other.proposalsAccepted, proposalsAccepted) ||
                other.proposalsAccepted == proposalsAccepted) &&
            (identical(other.proposalsRejected, proposalsRejected) ||
                other.proposalsRejected == proposalsRejected) &&
            (identical(other.durationMs, durationMs) ||
                other.durationMs == durationMs));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    itemId,
    kind,
    status,
    startedAt,
    finishedAt,
    error,
    proposalsTotal,
    proposalsSuppressed,
    proposalsAccepted,
    proposalsRejected,
    durationMs,
  );

  /// Create a copy of WardrobePerceptionBatch
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobePerceptionBatchImplCopyWith<_$WardrobePerceptionBatchImpl>
  get copyWith =>
      __$$WardrobePerceptionBatchImplCopyWithImpl<
        _$WardrobePerceptionBatchImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobePerceptionBatchImplToJson(this);
  }
}

abstract class _WardrobePerceptionBatch implements WardrobePerceptionBatch {
  const factory _WardrobePerceptionBatch({
    required final String id,
    required final String itemId,
    required final String kind,
    required final String status,
    required final DateTime startedAt,
    final DateTime? finishedAt,
    final String? error,
    required final int proposalsTotal,
    required final int proposalsSuppressed,
    required final int proposalsAccepted,
    required final int proposalsRejected,
    final int? durationMs,
  }) = _$WardrobePerceptionBatchImpl;

  factory _WardrobePerceptionBatch.fromJson(Map<String, dynamic> json) =
      _$WardrobePerceptionBatchImpl.fromJson;

  @override
  String get id;
  @override
  String get itemId;
  @override
  String get kind;

  /// `running` | `succeeded` | `failed`.
  @override
  String get status;
  @override
  DateTime get startedAt;
  @override
  DateTime? get finishedAt;
  @override
  String? get error;
  @override
  int get proposalsTotal;
  @override
  int get proposalsSuppressed;
  @override
  int get proposalsAccepted;
  @override
  int get proposalsRejected;
  @override
  int? get durationMs;

  /// Create a copy of WardrobePerceptionBatch
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobePerceptionBatchImplCopyWith<_$WardrobePerceptionBatchImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeOcrResult _$WardrobeOcrResultFromJson(Map<String, dynamic> json) {
  return _WardrobeOcrResult.fromJson(json);
}

/// @nodoc
mixin _$WardrobeOcrResult {
  String get text => throw _privateConstructorUsedError;
  bool get unavailable => throw _privateConstructorUsedError;
  String? get reason => throw _privateConstructorUsedError;

  /// Serializes this WardrobeOcrResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeOcrResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeOcrResultCopyWith<WardrobeOcrResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeOcrResultCopyWith<$Res> {
  factory $WardrobeOcrResultCopyWith(
    WardrobeOcrResult value,
    $Res Function(WardrobeOcrResult) then,
  ) = _$WardrobeOcrResultCopyWithImpl<$Res, WardrobeOcrResult>;
  @useResult
  $Res call({String text, bool unavailable, String? reason});
}

/// @nodoc
class _$WardrobeOcrResultCopyWithImpl<$Res, $Val extends WardrobeOcrResult>
    implements $WardrobeOcrResultCopyWith<$Res> {
  _$WardrobeOcrResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeOcrResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = null,
    Object? unavailable = null,
    Object? reason = freezed,
  }) {
    return _then(
      _value.copyWith(
            text: null == text
                ? _value.text
                : text // ignore: cast_nullable_to_non_nullable
                      as String,
            unavailable: null == unavailable
                ? _value.unavailable
                : unavailable // ignore: cast_nullable_to_non_nullable
                      as bool,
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
abstract class _$$WardrobeOcrResultImplCopyWith<$Res>
    implements $WardrobeOcrResultCopyWith<$Res> {
  factory _$$WardrobeOcrResultImplCopyWith(
    _$WardrobeOcrResultImpl value,
    $Res Function(_$WardrobeOcrResultImpl) then,
  ) = __$$WardrobeOcrResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String text, bool unavailable, String? reason});
}

/// @nodoc
class __$$WardrobeOcrResultImplCopyWithImpl<$Res>
    extends _$WardrobeOcrResultCopyWithImpl<$Res, _$WardrobeOcrResultImpl>
    implements _$$WardrobeOcrResultImplCopyWith<$Res> {
  __$$WardrobeOcrResultImplCopyWithImpl(
    _$WardrobeOcrResultImpl _value,
    $Res Function(_$WardrobeOcrResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeOcrResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = null,
    Object? unavailable = null,
    Object? reason = freezed,
  }) {
    return _then(
      _$WardrobeOcrResultImpl(
        text: null == text
            ? _value.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String,
        unavailable: null == unavailable
            ? _value.unavailable
            : unavailable // ignore: cast_nullable_to_non_nullable
                  as bool,
        reason: freezed == reason
            ? _value.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeOcrResultImpl implements _WardrobeOcrResult {
  const _$WardrobeOcrResultImpl({
    required this.text,
    required this.unavailable,
    this.reason,
  });

  factory _$WardrobeOcrResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeOcrResultImplFromJson(json);

  @override
  final String text;
  @override
  final bool unavailable;
  @override
  final String? reason;

  @override
  String toString() {
    return 'WardrobeOcrResult(text: $text, unavailable: $unavailable, reason: $reason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeOcrResultImpl &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.unavailable, unavailable) ||
                other.unavailable == unavailable) &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, text, unavailable, reason);

  /// Create a copy of WardrobeOcrResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeOcrResultImplCopyWith<_$WardrobeOcrResultImpl> get copyWith =>
      __$$WardrobeOcrResultImplCopyWithImpl<_$WardrobeOcrResultImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeOcrResultImplToJson(this);
  }
}

abstract class _WardrobeOcrResult implements WardrobeOcrResult {
  const factory _WardrobeOcrResult({
    required final String text,
    required final bool unavailable,
    final String? reason,
  }) = _$WardrobeOcrResultImpl;

  factory _WardrobeOcrResult.fromJson(Map<String, dynamic> json) =
      _$WardrobeOcrResultImpl.fromJson;

  @override
  String get text;
  @override
  bool get unavailable;
  @override
  String? get reason;

  /// Create a copy of WardrobeOcrResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeOcrResultImplCopyWith<_$WardrobeOcrResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobeSuggestionCreateRequest _$WardrobeSuggestionCreateRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeSuggestionCreateRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeSuggestionCreateRequest {
  /// `outfit_idea` | `gap_analysis` | `resale_copy` | `packing_list` |
  /// `capsule_wardrobe`.
  String get kind => throw _privateConstructorUsedError;
  String? get hint => throw _privateConstructorUsedError;
  String? get applyTargetId => throw _privateConstructorUsedError;
  Map<String, dynamic>? get payloadSeed => throw _privateConstructorUsedError;

  /// Serializes this WardrobeSuggestionCreateRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeSuggestionCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeSuggestionCreateRequestCopyWith<WardrobeSuggestionCreateRequest>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeSuggestionCreateRequestCopyWith<$Res> {
  factory $WardrobeSuggestionCreateRequestCopyWith(
    WardrobeSuggestionCreateRequest value,
    $Res Function(WardrobeSuggestionCreateRequest) then,
  ) =
      _$WardrobeSuggestionCreateRequestCopyWithImpl<
        $Res,
        WardrobeSuggestionCreateRequest
      >;
  @useResult
  $Res call({
    String kind,
    String? hint,
    String? applyTargetId,
    Map<String, dynamic>? payloadSeed,
  });
}

/// @nodoc
class _$WardrobeSuggestionCreateRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeSuggestionCreateRequest
>
    implements $WardrobeSuggestionCreateRequestCopyWith<$Res> {
  _$WardrobeSuggestionCreateRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeSuggestionCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? kind = null,
    Object? hint = freezed,
    Object? applyTargetId = freezed,
    Object? payloadSeed = freezed,
  }) {
    return _then(
      _value.copyWith(
            kind: null == kind
                ? _value.kind
                : kind // ignore: cast_nullable_to_non_nullable
                      as String,
            hint: freezed == hint
                ? _value.hint
                : hint // ignore: cast_nullable_to_non_nullable
                      as String?,
            applyTargetId: freezed == applyTargetId
                ? _value.applyTargetId
                : applyTargetId // ignore: cast_nullable_to_non_nullable
                      as String?,
            payloadSeed: freezed == payloadSeed
                ? _value.payloadSeed
                : payloadSeed // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeSuggestionCreateRequestImplCopyWith<$Res>
    implements $WardrobeSuggestionCreateRequestCopyWith<$Res> {
  factory _$$WardrobeSuggestionCreateRequestImplCopyWith(
    _$WardrobeSuggestionCreateRequestImpl value,
    $Res Function(_$WardrobeSuggestionCreateRequestImpl) then,
  ) = __$$WardrobeSuggestionCreateRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String kind,
    String? hint,
    String? applyTargetId,
    Map<String, dynamic>? payloadSeed,
  });
}

/// @nodoc
class __$$WardrobeSuggestionCreateRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeSuggestionCreateRequestCopyWithImpl<
          $Res,
          _$WardrobeSuggestionCreateRequestImpl
        >
    implements _$$WardrobeSuggestionCreateRequestImplCopyWith<$Res> {
  __$$WardrobeSuggestionCreateRequestImplCopyWithImpl(
    _$WardrobeSuggestionCreateRequestImpl _value,
    $Res Function(_$WardrobeSuggestionCreateRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeSuggestionCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? kind = null,
    Object? hint = freezed,
    Object? applyTargetId = freezed,
    Object? payloadSeed = freezed,
  }) {
    return _then(
      _$WardrobeSuggestionCreateRequestImpl(
        kind: null == kind
            ? _value.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as String,
        hint: freezed == hint
            ? _value.hint
            : hint // ignore: cast_nullable_to_non_nullable
                  as String?,
        applyTargetId: freezed == applyTargetId
            ? _value.applyTargetId
            : applyTargetId // ignore: cast_nullable_to_non_nullable
                  as String?,
        payloadSeed: freezed == payloadSeed
            ? _value._payloadSeed
            : payloadSeed // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(
  fieldRename: FieldRename.snake,
  explicitToJson: true,
  includeIfNull: false,
)
class _$WardrobeSuggestionCreateRequestImpl
    implements _WardrobeSuggestionCreateRequest {
  const _$WardrobeSuggestionCreateRequestImpl({
    required this.kind,
    this.hint,
    this.applyTargetId,
    final Map<String, dynamic>? payloadSeed,
  }) : _payloadSeed = payloadSeed;

  factory _$WardrobeSuggestionCreateRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeSuggestionCreateRequestImplFromJson(json);

  /// `outfit_idea` | `gap_analysis` | `resale_copy` | `packing_list` |
  /// `capsule_wardrobe`.
  @override
  final String kind;
  @override
  final String? hint;
  @override
  final String? applyTargetId;
  final Map<String, dynamic>? _payloadSeed;
  @override
  Map<String, dynamic>? get payloadSeed {
    final value = _payloadSeed;
    if (value == null) return null;
    if (_payloadSeed is EqualUnmodifiableMapView) return _payloadSeed;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'WardrobeSuggestionCreateRequest(kind: $kind, hint: $hint, applyTargetId: $applyTargetId, payloadSeed: $payloadSeed)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeSuggestionCreateRequestImpl &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.hint, hint) || other.hint == hint) &&
            (identical(other.applyTargetId, applyTargetId) ||
                other.applyTargetId == applyTargetId) &&
            const DeepCollectionEquality().equals(
              other._payloadSeed,
              _payloadSeed,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    kind,
    hint,
    applyTargetId,
    const DeepCollectionEquality().hash(_payloadSeed),
  );

  /// Create a copy of WardrobeSuggestionCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeSuggestionCreateRequestImplCopyWith<
    _$WardrobeSuggestionCreateRequestImpl
  >
  get copyWith =>
      __$$WardrobeSuggestionCreateRequestImplCopyWithImpl<
        _$WardrobeSuggestionCreateRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeSuggestionCreateRequestImplToJson(this);
  }
}

abstract class _WardrobeSuggestionCreateRequest
    implements WardrobeSuggestionCreateRequest {
  const factory _WardrobeSuggestionCreateRequest({
    required final String kind,
    final String? hint,
    final String? applyTargetId,
    final Map<String, dynamic>? payloadSeed,
  }) = _$WardrobeSuggestionCreateRequestImpl;

  factory _WardrobeSuggestionCreateRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeSuggestionCreateRequestImpl.fromJson;

  /// `outfit_idea` | `gap_analysis` | `resale_copy` | `packing_list` |
  /// `capsule_wardrobe`.
  @override
  String get kind;
  @override
  String? get hint;
  @override
  String? get applyTargetId;
  @override
  Map<String, dynamic>? get payloadSeed;

  /// Create a copy of WardrobeSuggestionCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeSuggestionCreateRequestImplCopyWith<
    _$WardrobeSuggestionCreateRequestImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeSuggestionCreateResponse _$WardrobeSuggestionCreateResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeSuggestionCreateResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeSuggestionCreateResponse {
  String get id => throw _privateConstructorUsedError;
  String get kind => throw _privateConstructorUsedError;
  String get correlationId => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;

  /// Serializes this WardrobeSuggestionCreateResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeSuggestionCreateResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeSuggestionCreateResponseCopyWith<WardrobeSuggestionCreateResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeSuggestionCreateResponseCopyWith<$Res> {
  factory $WardrobeSuggestionCreateResponseCopyWith(
    WardrobeSuggestionCreateResponse value,
    $Res Function(WardrobeSuggestionCreateResponse) then,
  ) =
      _$WardrobeSuggestionCreateResponseCopyWithImpl<
        $Res,
        WardrobeSuggestionCreateResponse
      >;
  @useResult
  $Res call({String id, String kind, String correlationId, String status});
}

/// @nodoc
class _$WardrobeSuggestionCreateResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeSuggestionCreateResponse
>
    implements $WardrobeSuggestionCreateResponseCopyWith<$Res> {
  _$WardrobeSuggestionCreateResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeSuggestionCreateResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? kind = null,
    Object? correlationId = null,
    Object? status = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            kind: null == kind
                ? _value.kind
                : kind // ignore: cast_nullable_to_non_nullable
                      as String,
            correlationId: null == correlationId
                ? _value.correlationId
                : correlationId // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeSuggestionCreateResponseImplCopyWith<$Res>
    implements $WardrobeSuggestionCreateResponseCopyWith<$Res> {
  factory _$$WardrobeSuggestionCreateResponseImplCopyWith(
    _$WardrobeSuggestionCreateResponseImpl value,
    $Res Function(_$WardrobeSuggestionCreateResponseImpl) then,
  ) = __$$WardrobeSuggestionCreateResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String kind, String correlationId, String status});
}

/// @nodoc
class __$$WardrobeSuggestionCreateResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeSuggestionCreateResponseCopyWithImpl<
          $Res,
          _$WardrobeSuggestionCreateResponseImpl
        >
    implements _$$WardrobeSuggestionCreateResponseImplCopyWith<$Res> {
  __$$WardrobeSuggestionCreateResponseImplCopyWithImpl(
    _$WardrobeSuggestionCreateResponseImpl _value,
    $Res Function(_$WardrobeSuggestionCreateResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeSuggestionCreateResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? kind = null,
    Object? correlationId = null,
    Object? status = null,
  }) {
    return _then(
      _$WardrobeSuggestionCreateResponseImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        kind: null == kind
            ? _value.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as String,
        correlationId: null == correlationId
            ? _value.correlationId
            : correlationId // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeSuggestionCreateResponseImpl
    implements _WardrobeSuggestionCreateResponse {
  const _$WardrobeSuggestionCreateResponseImpl({
    required this.id,
    required this.kind,
    required this.correlationId,
    required this.status,
  });

  factory _$WardrobeSuggestionCreateResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeSuggestionCreateResponseImplFromJson(json);

  @override
  final String id;
  @override
  final String kind;
  @override
  final String correlationId;
  @override
  final String status;

  @override
  String toString() {
    return 'WardrobeSuggestionCreateResponse(id: $id, kind: $kind, correlationId: $correlationId, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeSuggestionCreateResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.correlationId, correlationId) ||
                other.correlationId == correlationId) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, kind, correlationId, status);

  /// Create a copy of WardrobeSuggestionCreateResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeSuggestionCreateResponseImplCopyWith<
    _$WardrobeSuggestionCreateResponseImpl
  >
  get copyWith =>
      __$$WardrobeSuggestionCreateResponseImplCopyWithImpl<
        _$WardrobeSuggestionCreateResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeSuggestionCreateResponseImplToJson(this);
  }
}

abstract class _WardrobeSuggestionCreateResponse
    implements WardrobeSuggestionCreateResponse {
  const factory _WardrobeSuggestionCreateResponse({
    required final String id,
    required final String kind,
    required final String correlationId,
    required final String status,
  }) = _$WardrobeSuggestionCreateResponseImpl;

  factory _WardrobeSuggestionCreateResponse.fromJson(
    Map<String, dynamic> json,
  ) = _$WardrobeSuggestionCreateResponseImpl.fromJson;

  @override
  String get id;
  @override
  String get kind;
  @override
  String get correlationId;
  @override
  String get status;

  /// Create a copy of WardrobeSuggestionCreateResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeSuggestionCreateResponseImplCopyWith<
    _$WardrobeSuggestionCreateResponseImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeSuggestion _$WardrobeSuggestionFromJson(Map<String, dynamic> json) {
  return _WardrobeSuggestion.fromJson(json);
}

/// @nodoc
mixin _$WardrobeSuggestion {
  String get id => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;
  String get kind => throw _privateConstructorUsedError;

  /// A nil Go map marshals as `null` (every `pending-runner` row) —
  /// defaulted so one such row never breaks the whole list decode.
  Map<String, dynamic> get payload => throw _privateConstructorUsedError;

  /// `pending-runner` while the host has no usable LLM client.
  String get reasoning => throw _privateConstructorUsedError;

  /// `create_look` | `add_pack_items` | `update_resale_listing` |
  /// `add_wishlist_items` | `create_capsule_look`.
  String get applyKind => throw _privateConstructorUsedError;
  String? get applyTargetId => throw _privateConstructorUsedError;
  Map<String, dynamic>? get applyDiff => throw _privateConstructorUsedError;

  /// `pending` | `accepted` | `rejected` | `failed`.
  String get status => throw _privateConstructorUsedError;
  String get provider => throw _privateConstructorUsedError;
  String get modelVersion => throw _privateConstructorUsedError;
  String get manifestVersion => throw _privateConstructorUsedError;
  String? get promptHash => throw _privateConstructorUsedError;
  String? get responseHash => throw _privateConstructorUsedError;
  String get correlationId => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get decidedAt => throw _privateConstructorUsedError;
  String? get decidedBy => throw _privateConstructorUsedError;

  /// Serializes this WardrobeSuggestion to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeSuggestion
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeSuggestionCopyWith<WardrobeSuggestion> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeSuggestionCopyWith<$Res> {
  factory $WardrobeSuggestionCopyWith(
    WardrobeSuggestion value,
    $Res Function(WardrobeSuggestion) then,
  ) = _$WardrobeSuggestionCopyWithImpl<$Res, WardrobeSuggestion>;
  @useResult
  $Res call({
    String id,
    String groupId,
    String kind,
    Map<String, dynamic> payload,
    String reasoning,
    String applyKind,
    String? applyTargetId,
    Map<String, dynamic>? applyDiff,
    String status,
    String provider,
    String modelVersion,
    String manifestVersion,
    String? promptHash,
    String? responseHash,
    String correlationId,
    DateTime createdAt,
    DateTime? decidedAt,
    String? decidedBy,
  });
}

/// @nodoc
class _$WardrobeSuggestionCopyWithImpl<$Res, $Val extends WardrobeSuggestion>
    implements $WardrobeSuggestionCopyWith<$Res> {
  _$WardrobeSuggestionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeSuggestion
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? groupId = null,
    Object? kind = null,
    Object? payload = null,
    Object? reasoning = null,
    Object? applyKind = null,
    Object? applyTargetId = freezed,
    Object? applyDiff = freezed,
    Object? status = null,
    Object? provider = null,
    Object? modelVersion = null,
    Object? manifestVersion = null,
    Object? promptHash = freezed,
    Object? responseHash = freezed,
    Object? correlationId = null,
    Object? createdAt = null,
    Object? decidedAt = freezed,
    Object? decidedBy = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            groupId: null == groupId
                ? _value.groupId
                : groupId // ignore: cast_nullable_to_non_nullable
                      as String,
            kind: null == kind
                ? _value.kind
                : kind // ignore: cast_nullable_to_non_nullable
                      as String,
            payload: null == payload
                ? _value.payload
                : payload // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
            reasoning: null == reasoning
                ? _value.reasoning
                : reasoning // ignore: cast_nullable_to_non_nullable
                      as String,
            applyKind: null == applyKind
                ? _value.applyKind
                : applyKind // ignore: cast_nullable_to_non_nullable
                      as String,
            applyTargetId: freezed == applyTargetId
                ? _value.applyTargetId
                : applyTargetId // ignore: cast_nullable_to_non_nullable
                      as String?,
            applyDiff: freezed == applyDiff
                ? _value.applyDiff
                : applyDiff // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            provider: null == provider
                ? _value.provider
                : provider // ignore: cast_nullable_to_non_nullable
                      as String,
            modelVersion: null == modelVersion
                ? _value.modelVersion
                : modelVersion // ignore: cast_nullable_to_non_nullable
                      as String,
            manifestVersion: null == manifestVersion
                ? _value.manifestVersion
                : manifestVersion // ignore: cast_nullable_to_non_nullable
                      as String,
            promptHash: freezed == promptHash
                ? _value.promptHash
                : promptHash // ignore: cast_nullable_to_non_nullable
                      as String?,
            responseHash: freezed == responseHash
                ? _value.responseHash
                : responseHash // ignore: cast_nullable_to_non_nullable
                      as String?,
            correlationId: null == correlationId
                ? _value.correlationId
                : correlationId // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            decidedAt: freezed == decidedAt
                ? _value.decidedAt
                : decidedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            decidedBy: freezed == decidedBy
                ? _value.decidedBy
                : decidedBy // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeSuggestionImplCopyWith<$Res>
    implements $WardrobeSuggestionCopyWith<$Res> {
  factory _$$WardrobeSuggestionImplCopyWith(
    _$WardrobeSuggestionImpl value,
    $Res Function(_$WardrobeSuggestionImpl) then,
  ) = __$$WardrobeSuggestionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String groupId,
    String kind,
    Map<String, dynamic> payload,
    String reasoning,
    String applyKind,
    String? applyTargetId,
    Map<String, dynamic>? applyDiff,
    String status,
    String provider,
    String modelVersion,
    String manifestVersion,
    String? promptHash,
    String? responseHash,
    String correlationId,
    DateTime createdAt,
    DateTime? decidedAt,
    String? decidedBy,
  });
}

/// @nodoc
class __$$WardrobeSuggestionImplCopyWithImpl<$Res>
    extends _$WardrobeSuggestionCopyWithImpl<$Res, _$WardrobeSuggestionImpl>
    implements _$$WardrobeSuggestionImplCopyWith<$Res> {
  __$$WardrobeSuggestionImplCopyWithImpl(
    _$WardrobeSuggestionImpl _value,
    $Res Function(_$WardrobeSuggestionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeSuggestion
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? groupId = null,
    Object? kind = null,
    Object? payload = null,
    Object? reasoning = null,
    Object? applyKind = null,
    Object? applyTargetId = freezed,
    Object? applyDiff = freezed,
    Object? status = null,
    Object? provider = null,
    Object? modelVersion = null,
    Object? manifestVersion = null,
    Object? promptHash = freezed,
    Object? responseHash = freezed,
    Object? correlationId = null,
    Object? createdAt = null,
    Object? decidedAt = freezed,
    Object? decidedBy = freezed,
  }) {
    return _then(
      _$WardrobeSuggestionImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        groupId: null == groupId
            ? _value.groupId
            : groupId // ignore: cast_nullable_to_non_nullable
                  as String,
        kind: null == kind
            ? _value.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as String,
        payload: null == payload
            ? _value._payload
            : payload // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
        reasoning: null == reasoning
            ? _value.reasoning
            : reasoning // ignore: cast_nullable_to_non_nullable
                  as String,
        applyKind: null == applyKind
            ? _value.applyKind
            : applyKind // ignore: cast_nullable_to_non_nullable
                  as String,
        applyTargetId: freezed == applyTargetId
            ? _value.applyTargetId
            : applyTargetId // ignore: cast_nullable_to_non_nullable
                  as String?,
        applyDiff: freezed == applyDiff
            ? _value._applyDiff
            : applyDiff // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        provider: null == provider
            ? _value.provider
            : provider // ignore: cast_nullable_to_non_nullable
                  as String,
        modelVersion: null == modelVersion
            ? _value.modelVersion
            : modelVersion // ignore: cast_nullable_to_non_nullable
                  as String,
        manifestVersion: null == manifestVersion
            ? _value.manifestVersion
            : manifestVersion // ignore: cast_nullable_to_non_nullable
                  as String,
        promptHash: freezed == promptHash
            ? _value.promptHash
            : promptHash // ignore: cast_nullable_to_non_nullable
                  as String?,
        responseHash: freezed == responseHash
            ? _value.responseHash
            : responseHash // ignore: cast_nullable_to_non_nullable
                  as String?,
        correlationId: null == correlationId
            ? _value.correlationId
            : correlationId // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        decidedAt: freezed == decidedAt
            ? _value.decidedAt
            : decidedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        decidedBy: freezed == decidedBy
            ? _value.decidedBy
            : decidedBy // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeSuggestionImpl implements _WardrobeSuggestion {
  const _$WardrobeSuggestionImpl({
    required this.id,
    required this.groupId,
    required this.kind,
    final Map<String, dynamic> payload = const <String, dynamic>{},
    this.reasoning = '',
    this.applyKind = '',
    this.applyTargetId,
    final Map<String, dynamic>? applyDiff,
    required this.status,
    this.provider = '',
    this.modelVersion = '',
    this.manifestVersion = '',
    this.promptHash,
    this.responseHash,
    this.correlationId = '',
    required this.createdAt,
    this.decidedAt,
    this.decidedBy,
  }) : _payload = payload,
       _applyDiff = applyDiff;

  factory _$WardrobeSuggestionImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeSuggestionImplFromJson(json);

  @override
  final String id;
  @override
  final String groupId;
  @override
  final String kind;

  /// A nil Go map marshals as `null` (every `pending-runner` row) —
  /// defaulted so one such row never breaks the whole list decode.
  final Map<String, dynamic> _payload;

  /// A nil Go map marshals as `null` (every `pending-runner` row) —
  /// defaulted so one such row never breaks the whole list decode.
  @override
  @JsonKey()
  Map<String, dynamic> get payload {
    if (_payload is EqualUnmodifiableMapView) return _payload;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_payload);
  }

  /// `pending-runner` while the host has no usable LLM client.
  @override
  @JsonKey()
  final String reasoning;

  /// `create_look` | `add_pack_items` | `update_resale_listing` |
  /// `add_wishlist_items` | `create_capsule_look`.
  @override
  @JsonKey()
  final String applyKind;
  @override
  final String? applyTargetId;
  final Map<String, dynamic>? _applyDiff;
  @override
  Map<String, dynamic>? get applyDiff {
    final value = _applyDiff;
    if (value == null) return null;
    if (_applyDiff is EqualUnmodifiableMapView) return _applyDiff;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  /// `pending` | `accepted` | `rejected` | `failed`.
  @override
  final String status;
  @override
  @JsonKey()
  final String provider;
  @override
  @JsonKey()
  final String modelVersion;
  @override
  @JsonKey()
  final String manifestVersion;
  @override
  final String? promptHash;
  @override
  final String? responseHash;
  @override
  @JsonKey()
  final String correlationId;
  @override
  final DateTime createdAt;
  @override
  final DateTime? decidedAt;
  @override
  final String? decidedBy;

  @override
  String toString() {
    return 'WardrobeSuggestion(id: $id, groupId: $groupId, kind: $kind, payload: $payload, reasoning: $reasoning, applyKind: $applyKind, applyTargetId: $applyTargetId, applyDiff: $applyDiff, status: $status, provider: $provider, modelVersion: $modelVersion, manifestVersion: $manifestVersion, promptHash: $promptHash, responseHash: $responseHash, correlationId: $correlationId, createdAt: $createdAt, decidedAt: $decidedAt, decidedBy: $decidedBy)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeSuggestionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            const DeepCollectionEquality().equals(other._payload, _payload) &&
            (identical(other.reasoning, reasoning) ||
                other.reasoning == reasoning) &&
            (identical(other.applyKind, applyKind) ||
                other.applyKind == applyKind) &&
            (identical(other.applyTargetId, applyTargetId) ||
                other.applyTargetId == applyTargetId) &&
            const DeepCollectionEquality().equals(
              other._applyDiff,
              _applyDiff,
            ) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.provider, provider) ||
                other.provider == provider) &&
            (identical(other.modelVersion, modelVersion) ||
                other.modelVersion == modelVersion) &&
            (identical(other.manifestVersion, manifestVersion) ||
                other.manifestVersion == manifestVersion) &&
            (identical(other.promptHash, promptHash) ||
                other.promptHash == promptHash) &&
            (identical(other.responseHash, responseHash) ||
                other.responseHash == responseHash) &&
            (identical(other.correlationId, correlationId) ||
                other.correlationId == correlationId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.decidedAt, decidedAt) ||
                other.decidedAt == decidedAt) &&
            (identical(other.decidedBy, decidedBy) ||
                other.decidedBy == decidedBy));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    groupId,
    kind,
    const DeepCollectionEquality().hash(_payload),
    reasoning,
    applyKind,
    applyTargetId,
    const DeepCollectionEquality().hash(_applyDiff),
    status,
    provider,
    modelVersion,
    manifestVersion,
    promptHash,
    responseHash,
    correlationId,
    createdAt,
    decidedAt,
    decidedBy,
  );

  /// Create a copy of WardrobeSuggestion
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeSuggestionImplCopyWith<_$WardrobeSuggestionImpl> get copyWith =>
      __$$WardrobeSuggestionImplCopyWithImpl<_$WardrobeSuggestionImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeSuggestionImplToJson(this);
  }
}

abstract class _WardrobeSuggestion implements WardrobeSuggestion {
  const factory _WardrobeSuggestion({
    required final String id,
    required final String groupId,
    required final String kind,
    final Map<String, dynamic> payload,
    final String reasoning,
    final String applyKind,
    final String? applyTargetId,
    final Map<String, dynamic>? applyDiff,
    required final String status,
    final String provider,
    final String modelVersion,
    final String manifestVersion,
    final String? promptHash,
    final String? responseHash,
    final String correlationId,
    required final DateTime createdAt,
    final DateTime? decidedAt,
    final String? decidedBy,
  }) = _$WardrobeSuggestionImpl;

  factory _WardrobeSuggestion.fromJson(Map<String, dynamic> json) =
      _$WardrobeSuggestionImpl.fromJson;

  @override
  String get id;
  @override
  String get groupId;
  @override
  String get kind;

  /// A nil Go map marshals as `null` (every `pending-runner` row) —
  /// defaulted so one such row never breaks the whole list decode.
  @override
  Map<String, dynamic> get payload;

  /// `pending-runner` while the host has no usable LLM client.
  @override
  String get reasoning;

  /// `create_look` | `add_pack_items` | `update_resale_listing` |
  /// `add_wishlist_items` | `create_capsule_look`.
  @override
  String get applyKind;
  @override
  String? get applyTargetId;
  @override
  Map<String, dynamic>? get applyDiff;

  /// `pending` | `accepted` | `rejected` | `failed`.
  @override
  String get status;
  @override
  String get provider;
  @override
  String get modelVersion;
  @override
  String get manifestVersion;
  @override
  String? get promptHash;
  @override
  String? get responseHash;
  @override
  String get correlationId;
  @override
  DateTime get createdAt;
  @override
  DateTime? get decidedAt;
  @override
  String? get decidedBy;

  /// Create a copy of WardrobeSuggestion
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeSuggestionImplCopyWith<_$WardrobeSuggestionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobeSuggestionAuditEntry _$WardrobeSuggestionAuditEntryFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeSuggestionAuditEntry.fromJson(json);
}

/// @nodoc
mixin _$WardrobeSuggestionAuditEntry {
  String get id => throw _privateConstructorUsedError;
  String get kind => throw _privateConstructorUsedError;
  String get provider => throw _privateConstructorUsedError;
  String get modelVersion => throw _privateConstructorUsedError;
  String get promptHash => throw _privateConstructorUsedError;
  String? get responseHash => throw _privateConstructorUsedError;
  int get inputBytes => throw _privateConstructorUsedError;
  int? get outputBytes => throw _privateConstructorUsedError;
  int get durationMs => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;
  String get correlationId => throw _privateConstructorUsedError;
  DateTime get occurredAt => throw _privateConstructorUsedError;

  /// Serializes this WardrobeSuggestionAuditEntry to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeSuggestionAuditEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeSuggestionAuditEntryCopyWith<WardrobeSuggestionAuditEntry>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeSuggestionAuditEntryCopyWith<$Res> {
  factory $WardrobeSuggestionAuditEntryCopyWith(
    WardrobeSuggestionAuditEntry value,
    $Res Function(WardrobeSuggestionAuditEntry) then,
  ) =
      _$WardrobeSuggestionAuditEntryCopyWithImpl<
        $Res,
        WardrobeSuggestionAuditEntry
      >;
  @useResult
  $Res call({
    String id,
    String kind,
    String provider,
    String modelVersion,
    String promptHash,
    String? responseHash,
    int inputBytes,
    int? outputBytes,
    int durationMs,
    String status,
    String? error,
    String correlationId,
    DateTime occurredAt,
  });
}

/// @nodoc
class _$WardrobeSuggestionAuditEntryCopyWithImpl<
  $Res,
  $Val extends WardrobeSuggestionAuditEntry
>
    implements $WardrobeSuggestionAuditEntryCopyWith<$Res> {
  _$WardrobeSuggestionAuditEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeSuggestionAuditEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? kind = null,
    Object? provider = null,
    Object? modelVersion = null,
    Object? promptHash = null,
    Object? responseHash = freezed,
    Object? inputBytes = null,
    Object? outputBytes = freezed,
    Object? durationMs = null,
    Object? status = null,
    Object? error = freezed,
    Object? correlationId = null,
    Object? occurredAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            kind: null == kind
                ? _value.kind
                : kind // ignore: cast_nullable_to_non_nullable
                      as String,
            provider: null == provider
                ? _value.provider
                : provider // ignore: cast_nullable_to_non_nullable
                      as String,
            modelVersion: null == modelVersion
                ? _value.modelVersion
                : modelVersion // ignore: cast_nullable_to_non_nullable
                      as String,
            promptHash: null == promptHash
                ? _value.promptHash
                : promptHash // ignore: cast_nullable_to_non_nullable
                      as String,
            responseHash: freezed == responseHash
                ? _value.responseHash
                : responseHash // ignore: cast_nullable_to_non_nullable
                      as String?,
            inputBytes: null == inputBytes
                ? _value.inputBytes
                : inputBytes // ignore: cast_nullable_to_non_nullable
                      as int,
            outputBytes: freezed == outputBytes
                ? _value.outputBytes
                : outputBytes // ignore: cast_nullable_to_non_nullable
                      as int?,
            durationMs: null == durationMs
                ? _value.durationMs
                : durationMs // ignore: cast_nullable_to_non_nullable
                      as int,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            error: freezed == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as String?,
            correlationId: null == correlationId
                ? _value.correlationId
                : correlationId // ignore: cast_nullable_to_non_nullable
                      as String,
            occurredAt: null == occurredAt
                ? _value.occurredAt
                : occurredAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeSuggestionAuditEntryImplCopyWith<$Res>
    implements $WardrobeSuggestionAuditEntryCopyWith<$Res> {
  factory _$$WardrobeSuggestionAuditEntryImplCopyWith(
    _$WardrobeSuggestionAuditEntryImpl value,
    $Res Function(_$WardrobeSuggestionAuditEntryImpl) then,
  ) = __$$WardrobeSuggestionAuditEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String kind,
    String provider,
    String modelVersion,
    String promptHash,
    String? responseHash,
    int inputBytes,
    int? outputBytes,
    int durationMs,
    String status,
    String? error,
    String correlationId,
    DateTime occurredAt,
  });
}

/// @nodoc
class __$$WardrobeSuggestionAuditEntryImplCopyWithImpl<$Res>
    extends
        _$WardrobeSuggestionAuditEntryCopyWithImpl<
          $Res,
          _$WardrobeSuggestionAuditEntryImpl
        >
    implements _$$WardrobeSuggestionAuditEntryImplCopyWith<$Res> {
  __$$WardrobeSuggestionAuditEntryImplCopyWithImpl(
    _$WardrobeSuggestionAuditEntryImpl _value,
    $Res Function(_$WardrobeSuggestionAuditEntryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeSuggestionAuditEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? kind = null,
    Object? provider = null,
    Object? modelVersion = null,
    Object? promptHash = null,
    Object? responseHash = freezed,
    Object? inputBytes = null,
    Object? outputBytes = freezed,
    Object? durationMs = null,
    Object? status = null,
    Object? error = freezed,
    Object? correlationId = null,
    Object? occurredAt = null,
  }) {
    return _then(
      _$WardrobeSuggestionAuditEntryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        kind: null == kind
            ? _value.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as String,
        provider: null == provider
            ? _value.provider
            : provider // ignore: cast_nullable_to_non_nullable
                  as String,
        modelVersion: null == modelVersion
            ? _value.modelVersion
            : modelVersion // ignore: cast_nullable_to_non_nullable
                  as String,
        promptHash: null == promptHash
            ? _value.promptHash
            : promptHash // ignore: cast_nullable_to_non_nullable
                  as String,
        responseHash: freezed == responseHash
            ? _value.responseHash
            : responseHash // ignore: cast_nullable_to_non_nullable
                  as String?,
        inputBytes: null == inputBytes
            ? _value.inputBytes
            : inputBytes // ignore: cast_nullable_to_non_nullable
                  as int,
        outputBytes: freezed == outputBytes
            ? _value.outputBytes
            : outputBytes // ignore: cast_nullable_to_non_nullable
                  as int?,
        durationMs: null == durationMs
            ? _value.durationMs
            : durationMs // ignore: cast_nullable_to_non_nullable
                  as int,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        error: freezed == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String?,
        correlationId: null == correlationId
            ? _value.correlationId
            : correlationId // ignore: cast_nullable_to_non_nullable
                  as String,
        occurredAt: null == occurredAt
            ? _value.occurredAt
            : occurredAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeSuggestionAuditEntryImpl
    implements _WardrobeSuggestionAuditEntry {
  const _$WardrobeSuggestionAuditEntryImpl({
    required this.id,
    required this.kind,
    required this.provider,
    required this.modelVersion,
    this.promptHash = '',
    this.responseHash,
    this.inputBytes = 0,
    this.outputBytes,
    required this.durationMs,
    required this.status,
    this.error,
    required this.correlationId,
    required this.occurredAt,
  });

  factory _$WardrobeSuggestionAuditEntryImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeSuggestionAuditEntryImplFromJson(json);

  @override
  final String id;
  @override
  final String kind;
  @override
  final String provider;
  @override
  final String modelVersion;
  @override
  @JsonKey()
  final String promptHash;
  @override
  final String? responseHash;
  @override
  @JsonKey()
  final int inputBytes;
  @override
  final int? outputBytes;
  @override
  final int durationMs;
  @override
  final String status;
  @override
  final String? error;
  @override
  final String correlationId;
  @override
  final DateTime occurredAt;

  @override
  String toString() {
    return 'WardrobeSuggestionAuditEntry(id: $id, kind: $kind, provider: $provider, modelVersion: $modelVersion, promptHash: $promptHash, responseHash: $responseHash, inputBytes: $inputBytes, outputBytes: $outputBytes, durationMs: $durationMs, status: $status, error: $error, correlationId: $correlationId, occurredAt: $occurredAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeSuggestionAuditEntryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.provider, provider) ||
                other.provider == provider) &&
            (identical(other.modelVersion, modelVersion) ||
                other.modelVersion == modelVersion) &&
            (identical(other.promptHash, promptHash) ||
                other.promptHash == promptHash) &&
            (identical(other.responseHash, responseHash) ||
                other.responseHash == responseHash) &&
            (identical(other.inputBytes, inputBytes) ||
                other.inputBytes == inputBytes) &&
            (identical(other.outputBytes, outputBytes) ||
                other.outputBytes == outputBytes) &&
            (identical(other.durationMs, durationMs) ||
                other.durationMs == durationMs) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.correlationId, correlationId) ||
                other.correlationId == correlationId) &&
            (identical(other.occurredAt, occurredAt) ||
                other.occurredAt == occurredAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    kind,
    provider,
    modelVersion,
    promptHash,
    responseHash,
    inputBytes,
    outputBytes,
    durationMs,
    status,
    error,
    correlationId,
    occurredAt,
  );

  /// Create a copy of WardrobeSuggestionAuditEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeSuggestionAuditEntryImplCopyWith<
    _$WardrobeSuggestionAuditEntryImpl
  >
  get copyWith =>
      __$$WardrobeSuggestionAuditEntryImplCopyWithImpl<
        _$WardrobeSuggestionAuditEntryImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeSuggestionAuditEntryImplToJson(this);
  }
}

abstract class _WardrobeSuggestionAuditEntry
    implements WardrobeSuggestionAuditEntry {
  const factory _WardrobeSuggestionAuditEntry({
    required final String id,
    required final String kind,
    required final String provider,
    required final String modelVersion,
    final String promptHash,
    final String? responseHash,
    final int inputBytes,
    final int? outputBytes,
    required final int durationMs,
    required final String status,
    final String? error,
    required final String correlationId,
    required final DateTime occurredAt,
  }) = _$WardrobeSuggestionAuditEntryImpl;

  factory _WardrobeSuggestionAuditEntry.fromJson(Map<String, dynamic> json) =
      _$WardrobeSuggestionAuditEntryImpl.fromJson;

  @override
  String get id;
  @override
  String get kind;
  @override
  String get provider;
  @override
  String get modelVersion;
  @override
  String get promptHash;
  @override
  String? get responseHash;
  @override
  int get inputBytes;
  @override
  int? get outputBytes;
  @override
  int get durationMs;
  @override
  String get status;
  @override
  String? get error;
  @override
  String get correlationId;
  @override
  DateTime get occurredAt;

  /// Create a copy of WardrobeSuggestionAuditEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeSuggestionAuditEntryImplCopyWith<
    _$WardrobeSuggestionAuditEntryImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}
