// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wardrobe_offline_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

WardrobeOutboxAckRequest _$WardrobeOutboxAckRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeOutboxAckRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeOutboxAckRequest {
  String get idempotencyKey => throw _privateConstructorUsedError;
  String get operation => throw _privateConstructorUsedError;
  String get payloadHash => throw _privateConstructorUsedError;
  int get responseStatus => throw _privateConstructorUsedError;
  String get responseBodyHash => throw _privateConstructorUsedError;
  String get source => throw _privateConstructorUsedError;

  /// Serializes this WardrobeOutboxAckRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeOutboxAckRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeOutboxAckRequestCopyWith<WardrobeOutboxAckRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeOutboxAckRequestCopyWith<$Res> {
  factory $WardrobeOutboxAckRequestCopyWith(
    WardrobeOutboxAckRequest value,
    $Res Function(WardrobeOutboxAckRequest) then,
  ) = _$WardrobeOutboxAckRequestCopyWithImpl<$Res, WardrobeOutboxAckRequest>;
  @useResult
  $Res call({
    String idempotencyKey,
    String operation,
    String payloadHash,
    int responseStatus,
    String responseBodyHash,
    String source,
  });
}

/// @nodoc
class _$WardrobeOutboxAckRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeOutboxAckRequest
>
    implements $WardrobeOutboxAckRequestCopyWith<$Res> {
  _$WardrobeOutboxAckRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeOutboxAckRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? idempotencyKey = null,
    Object? operation = null,
    Object? payloadHash = null,
    Object? responseStatus = null,
    Object? responseBodyHash = null,
    Object? source = null,
  }) {
    return _then(
      _value.copyWith(
            idempotencyKey: null == idempotencyKey
                ? _value.idempotencyKey
                : idempotencyKey // ignore: cast_nullable_to_non_nullable
                      as String,
            operation: null == operation
                ? _value.operation
                : operation // ignore: cast_nullable_to_non_nullable
                      as String,
            payloadHash: null == payloadHash
                ? _value.payloadHash
                : payloadHash // ignore: cast_nullable_to_non_nullable
                      as String,
            responseStatus: null == responseStatus
                ? _value.responseStatus
                : responseStatus // ignore: cast_nullable_to_non_nullable
                      as int,
            responseBodyHash: null == responseBodyHash
                ? _value.responseBodyHash
                : responseBodyHash // ignore: cast_nullable_to_non_nullable
                      as String,
            source: null == source
                ? _value.source
                : source // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeOutboxAckRequestImplCopyWith<$Res>
    implements $WardrobeOutboxAckRequestCopyWith<$Res> {
  factory _$$WardrobeOutboxAckRequestImplCopyWith(
    _$WardrobeOutboxAckRequestImpl value,
    $Res Function(_$WardrobeOutboxAckRequestImpl) then,
  ) = __$$WardrobeOutboxAckRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String idempotencyKey,
    String operation,
    String payloadHash,
    int responseStatus,
    String responseBodyHash,
    String source,
  });
}

/// @nodoc
class __$$WardrobeOutboxAckRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeOutboxAckRequestCopyWithImpl<
          $Res,
          _$WardrobeOutboxAckRequestImpl
        >
    implements _$$WardrobeOutboxAckRequestImplCopyWith<$Res> {
  __$$WardrobeOutboxAckRequestImplCopyWithImpl(
    _$WardrobeOutboxAckRequestImpl _value,
    $Res Function(_$WardrobeOutboxAckRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeOutboxAckRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? idempotencyKey = null,
    Object? operation = null,
    Object? payloadHash = null,
    Object? responseStatus = null,
    Object? responseBodyHash = null,
    Object? source = null,
  }) {
    return _then(
      _$WardrobeOutboxAckRequestImpl(
        idempotencyKey: null == idempotencyKey
            ? _value.idempotencyKey
            : idempotencyKey // ignore: cast_nullable_to_non_nullable
                  as String,
        operation: null == operation
            ? _value.operation
            : operation // ignore: cast_nullable_to_non_nullable
                  as String,
        payloadHash: null == payloadHash
            ? _value.payloadHash
            : payloadHash // ignore: cast_nullable_to_non_nullable
                  as String,
        responseStatus: null == responseStatus
            ? _value.responseStatus
            : responseStatus // ignore: cast_nullable_to_non_nullable
                  as int,
        responseBodyHash: null == responseBodyHash
            ? _value.responseBodyHash
            : responseBodyHash // ignore: cast_nullable_to_non_nullable
                  as String,
        source: null == source
            ? _value.source
            : source // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeOutboxAckRequestImpl implements _WardrobeOutboxAckRequest {
  const _$WardrobeOutboxAckRequestImpl({
    required this.idempotencyKey,
    required this.operation,
    required this.payloadHash,
    required this.responseStatus,
    required this.responseBodyHash,
    required this.source,
  });

  factory _$WardrobeOutboxAckRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeOutboxAckRequestImplFromJson(json);

  @override
  final String idempotencyKey;
  @override
  final String operation;
  @override
  final String payloadHash;
  @override
  final int responseStatus;
  @override
  final String responseBodyHash;
  @override
  final String source;

  @override
  String toString() {
    return 'WardrobeOutboxAckRequest(idempotencyKey: $idempotencyKey, operation: $operation, payloadHash: $payloadHash, responseStatus: $responseStatus, responseBodyHash: $responseBodyHash, source: $source)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeOutboxAckRequestImpl &&
            (identical(other.idempotencyKey, idempotencyKey) ||
                other.idempotencyKey == idempotencyKey) &&
            (identical(other.operation, operation) ||
                other.operation == operation) &&
            (identical(other.payloadHash, payloadHash) ||
                other.payloadHash == payloadHash) &&
            (identical(other.responseStatus, responseStatus) ||
                other.responseStatus == responseStatus) &&
            (identical(other.responseBodyHash, responseBodyHash) ||
                other.responseBodyHash == responseBodyHash) &&
            (identical(other.source, source) || other.source == source));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    idempotencyKey,
    operation,
    payloadHash,
    responseStatus,
    responseBodyHash,
    source,
  );

  /// Create a copy of WardrobeOutboxAckRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeOutboxAckRequestImplCopyWith<_$WardrobeOutboxAckRequestImpl>
  get copyWith =>
      __$$WardrobeOutboxAckRequestImplCopyWithImpl<
        _$WardrobeOutboxAckRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeOutboxAckRequestImplToJson(this);
  }
}

abstract class _WardrobeOutboxAckRequest implements WardrobeOutboxAckRequest {
  const factory _WardrobeOutboxAckRequest({
    required final String idempotencyKey,
    required final String operation,
    required final String payloadHash,
    required final int responseStatus,
    required final String responseBodyHash,
    required final String source,
  }) = _$WardrobeOutboxAckRequestImpl;

  factory _WardrobeOutboxAckRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeOutboxAckRequestImpl.fromJson;

  @override
  String get idempotencyKey;
  @override
  String get operation;
  @override
  String get payloadHash;
  @override
  int get responseStatus;
  @override
  String get responseBodyHash;
  @override
  String get source;

  /// Create a copy of WardrobeOutboxAckRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeOutboxAckRequestImplCopyWith<_$WardrobeOutboxAckRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeOutboxAckResult _$WardrobeOutboxAckResultFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeOutboxAckResult.fromJson(json);
}

/// @nodoc
mixin _$WardrobeOutboxAckResult {
  bool get replay => throw _privateConstructorUsedError;
  int get responseStatus => throw _privateConstructorUsedError;
  String get responseBodyHash => throw _privateConstructorUsedError;

  /// Serializes this WardrobeOutboxAckResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeOutboxAckResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeOutboxAckResultCopyWith<WardrobeOutboxAckResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeOutboxAckResultCopyWith<$Res> {
  factory $WardrobeOutboxAckResultCopyWith(
    WardrobeOutboxAckResult value,
    $Res Function(WardrobeOutboxAckResult) then,
  ) = _$WardrobeOutboxAckResultCopyWithImpl<$Res, WardrobeOutboxAckResult>;
  @useResult
  $Res call({bool replay, int responseStatus, String responseBodyHash});
}

/// @nodoc
class _$WardrobeOutboxAckResultCopyWithImpl<
  $Res,
  $Val extends WardrobeOutboxAckResult
>
    implements $WardrobeOutboxAckResultCopyWith<$Res> {
  _$WardrobeOutboxAckResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeOutboxAckResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? replay = null,
    Object? responseStatus = null,
    Object? responseBodyHash = null,
  }) {
    return _then(
      _value.copyWith(
            replay: null == replay
                ? _value.replay
                : replay // ignore: cast_nullable_to_non_nullable
                      as bool,
            responseStatus: null == responseStatus
                ? _value.responseStatus
                : responseStatus // ignore: cast_nullable_to_non_nullable
                      as int,
            responseBodyHash: null == responseBodyHash
                ? _value.responseBodyHash
                : responseBodyHash // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeOutboxAckResultImplCopyWith<$Res>
    implements $WardrobeOutboxAckResultCopyWith<$Res> {
  factory _$$WardrobeOutboxAckResultImplCopyWith(
    _$WardrobeOutboxAckResultImpl value,
    $Res Function(_$WardrobeOutboxAckResultImpl) then,
  ) = __$$WardrobeOutboxAckResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool replay, int responseStatus, String responseBodyHash});
}

/// @nodoc
class __$$WardrobeOutboxAckResultImplCopyWithImpl<$Res>
    extends
        _$WardrobeOutboxAckResultCopyWithImpl<
          $Res,
          _$WardrobeOutboxAckResultImpl
        >
    implements _$$WardrobeOutboxAckResultImplCopyWith<$Res> {
  __$$WardrobeOutboxAckResultImplCopyWithImpl(
    _$WardrobeOutboxAckResultImpl _value,
    $Res Function(_$WardrobeOutboxAckResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeOutboxAckResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? replay = null,
    Object? responseStatus = null,
    Object? responseBodyHash = null,
  }) {
    return _then(
      _$WardrobeOutboxAckResultImpl(
        replay: null == replay
            ? _value.replay
            : replay // ignore: cast_nullable_to_non_nullable
                  as bool,
        responseStatus: null == responseStatus
            ? _value.responseStatus
            : responseStatus // ignore: cast_nullable_to_non_nullable
                  as int,
        responseBodyHash: null == responseBodyHash
            ? _value.responseBodyHash
            : responseBodyHash // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeOutboxAckResultImpl implements _WardrobeOutboxAckResult {
  const _$WardrobeOutboxAckResultImpl({
    required this.replay,
    required this.responseStatus,
    required this.responseBodyHash,
  });

  factory _$WardrobeOutboxAckResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeOutboxAckResultImplFromJson(json);

  @override
  final bool replay;
  @override
  final int responseStatus;
  @override
  final String responseBodyHash;

  @override
  String toString() {
    return 'WardrobeOutboxAckResult(replay: $replay, responseStatus: $responseStatus, responseBodyHash: $responseBodyHash)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeOutboxAckResultImpl &&
            (identical(other.replay, replay) || other.replay == replay) &&
            (identical(other.responseStatus, responseStatus) ||
                other.responseStatus == responseStatus) &&
            (identical(other.responseBodyHash, responseBodyHash) ||
                other.responseBodyHash == responseBodyHash));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, replay, responseStatus, responseBodyHash);

  /// Create a copy of WardrobeOutboxAckResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeOutboxAckResultImplCopyWith<_$WardrobeOutboxAckResultImpl>
  get copyWith =>
      __$$WardrobeOutboxAckResultImplCopyWithImpl<
        _$WardrobeOutboxAckResultImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeOutboxAckResultImplToJson(this);
  }
}

abstract class _WardrobeOutboxAckResult implements WardrobeOutboxAckResult {
  const factory _WardrobeOutboxAckResult({
    required final bool replay,
    required final int responseStatus,
    required final String responseBodyHash,
  }) = _$WardrobeOutboxAckResultImpl;

  factory _WardrobeOutboxAckResult.fromJson(Map<String, dynamic> json) =
      _$WardrobeOutboxAckResultImpl.fromJson;

  @override
  bool get replay;
  @override
  int get responseStatus;
  @override
  String get responseBodyHash;

  /// Create a copy of WardrobeOutboxAckResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeOutboxAckResultImplCopyWith<_$WardrobeOutboxAckResultImpl>
  get copyWith => throw _privateConstructorUsedError;
}
