// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'expenses_v23_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ImportJobEnqueueOut _$ImportJobEnqueueOutFromJson(Map<String, dynamic> json) {
  return _ImportJobEnqueueOut.fromJson(json);
}

/// @nodoc
mixin _$ImportJobEnqueueOut {
  @JsonKey(name: 'job_id')
  String get jobId => throw _privateConstructorUsedError;

  /// Serializes this ImportJobEnqueueOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ImportJobEnqueueOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ImportJobEnqueueOutCopyWith<ImportJobEnqueueOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ImportJobEnqueueOutCopyWith<$Res> {
  factory $ImportJobEnqueueOutCopyWith(
    ImportJobEnqueueOut value,
    $Res Function(ImportJobEnqueueOut) then,
  ) = _$ImportJobEnqueueOutCopyWithImpl<$Res, ImportJobEnqueueOut>;
  @useResult
  $Res call({@JsonKey(name: 'job_id') String jobId});
}

/// @nodoc
class _$ImportJobEnqueueOutCopyWithImpl<$Res, $Val extends ImportJobEnqueueOut>
    implements $ImportJobEnqueueOutCopyWith<$Res> {
  _$ImportJobEnqueueOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ImportJobEnqueueOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? jobId = null}) {
    return _then(
      _value.copyWith(
            jobId: null == jobId
                ? _value.jobId
                : jobId // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ImportJobEnqueueOutImplCopyWith<$Res>
    implements $ImportJobEnqueueOutCopyWith<$Res> {
  factory _$$ImportJobEnqueueOutImplCopyWith(
    _$ImportJobEnqueueOutImpl value,
    $Res Function(_$ImportJobEnqueueOutImpl) then,
  ) = __$$ImportJobEnqueueOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: 'job_id') String jobId});
}

/// @nodoc
class __$$ImportJobEnqueueOutImplCopyWithImpl<$Res>
    extends _$ImportJobEnqueueOutCopyWithImpl<$Res, _$ImportJobEnqueueOutImpl>
    implements _$$ImportJobEnqueueOutImplCopyWith<$Res> {
  __$$ImportJobEnqueueOutImplCopyWithImpl(
    _$ImportJobEnqueueOutImpl _value,
    $Res Function(_$ImportJobEnqueueOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ImportJobEnqueueOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? jobId = null}) {
    return _then(
      _$ImportJobEnqueueOutImpl(
        jobId: null == jobId
            ? _value.jobId
            : jobId // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ImportJobEnqueueOutImpl implements _ImportJobEnqueueOut {
  const _$ImportJobEnqueueOutImpl({
    @JsonKey(name: 'job_id') required this.jobId,
  });

  factory _$ImportJobEnqueueOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$ImportJobEnqueueOutImplFromJson(json);

  @override
  @JsonKey(name: 'job_id')
  final String jobId;

  @override
  String toString() {
    return 'ImportJobEnqueueOut(jobId: $jobId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ImportJobEnqueueOutImpl &&
            (identical(other.jobId, jobId) || other.jobId == jobId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, jobId);

  /// Create a copy of ImportJobEnqueueOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ImportJobEnqueueOutImplCopyWith<_$ImportJobEnqueueOutImpl> get copyWith =>
      __$$ImportJobEnqueueOutImplCopyWithImpl<_$ImportJobEnqueueOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ImportJobEnqueueOutImplToJson(this);
  }
}

abstract class _ImportJobEnqueueOut implements ImportJobEnqueueOut {
  const factory _ImportJobEnqueueOut({
    @JsonKey(name: 'job_id') required final String jobId,
  }) = _$ImportJobEnqueueOutImpl;

  factory _ImportJobEnqueueOut.fromJson(Map<String, dynamic> json) =
      _$ImportJobEnqueueOutImpl.fromJson;

  @override
  @JsonKey(name: 'job_id')
  String get jobId;

  /// Create a copy of ImportJobEnqueueOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ImportJobEnqueueOutImplCopyWith<_$ImportJobEnqueueOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ImportJobOut _$ImportJobOutFromJson(Map<String, dynamic> json) {
  return _ImportJobOut.fromJson(json);
}

/// @nodoc
mixin _$ImportJobOut {
  @JsonKey(name: 'job_id')
  String get jobId => throw _privateConstructorUsedError;
  @JsonKey(name: 'job_type')
  String get jobType => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'retry_count')
  int get retryCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'error_message')
  String get errorMessage => throw _privateConstructorUsedError;
  @JsonKey(name: 'rows_processed')
  int get rowsProcessed => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_rows')
  int get totalRows => throw _privateConstructorUsedError;
  int get inserted => throw _privateConstructorUsedError;
  int get skipped => throw _privateConstructorUsedError;
  int get failed => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at_ms')
  int get createdAtMs => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at_ms')
  int get updatedAtMs => throw _privateConstructorUsedError;

  /// Serializes this ImportJobOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ImportJobOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ImportJobOutCopyWith<ImportJobOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ImportJobOutCopyWith<$Res> {
  factory $ImportJobOutCopyWith(
    ImportJobOut value,
    $Res Function(ImportJobOut) then,
  ) = _$ImportJobOutCopyWithImpl<$Res, ImportJobOut>;
  @useResult
  $Res call({
    @JsonKey(name: 'job_id') String jobId,
    @JsonKey(name: 'job_type') String jobType,
    String status,
    @JsonKey(name: 'retry_count') int retryCount,
    @JsonKey(name: 'error_message') String errorMessage,
    @JsonKey(name: 'rows_processed') int rowsProcessed,
    @JsonKey(name: 'total_rows') int totalRows,
    int inserted,
    int skipped,
    int failed,
    @JsonKey(name: 'created_at_ms') int createdAtMs,
    @JsonKey(name: 'updated_at_ms') int updatedAtMs,
  });
}

/// @nodoc
class _$ImportJobOutCopyWithImpl<$Res, $Val extends ImportJobOut>
    implements $ImportJobOutCopyWith<$Res> {
  _$ImportJobOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ImportJobOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? jobId = null,
    Object? jobType = null,
    Object? status = null,
    Object? retryCount = null,
    Object? errorMessage = null,
    Object? rowsProcessed = null,
    Object? totalRows = null,
    Object? inserted = null,
    Object? skipped = null,
    Object? failed = null,
    Object? createdAtMs = null,
    Object? updatedAtMs = null,
  }) {
    return _then(
      _value.copyWith(
            jobId: null == jobId
                ? _value.jobId
                : jobId // ignore: cast_nullable_to_non_nullable
                      as String,
            jobType: null == jobType
                ? _value.jobType
                : jobType // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            retryCount: null == retryCount
                ? _value.retryCount
                : retryCount // ignore: cast_nullable_to_non_nullable
                      as int,
            errorMessage: null == errorMessage
                ? _value.errorMessage
                : errorMessage // ignore: cast_nullable_to_non_nullable
                      as String,
            rowsProcessed: null == rowsProcessed
                ? _value.rowsProcessed
                : rowsProcessed // ignore: cast_nullable_to_non_nullable
                      as int,
            totalRows: null == totalRows
                ? _value.totalRows
                : totalRows // ignore: cast_nullable_to_non_nullable
                      as int,
            inserted: null == inserted
                ? _value.inserted
                : inserted // ignore: cast_nullable_to_non_nullable
                      as int,
            skipped: null == skipped
                ? _value.skipped
                : skipped // ignore: cast_nullable_to_non_nullable
                      as int,
            failed: null == failed
                ? _value.failed
                : failed // ignore: cast_nullable_to_non_nullable
                      as int,
            createdAtMs: null == createdAtMs
                ? _value.createdAtMs
                : createdAtMs // ignore: cast_nullable_to_non_nullable
                      as int,
            updatedAtMs: null == updatedAtMs
                ? _value.updatedAtMs
                : updatedAtMs // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ImportJobOutImplCopyWith<$Res>
    implements $ImportJobOutCopyWith<$Res> {
  factory _$$ImportJobOutImplCopyWith(
    _$ImportJobOutImpl value,
    $Res Function(_$ImportJobOutImpl) then,
  ) = __$$ImportJobOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'job_id') String jobId,
    @JsonKey(name: 'job_type') String jobType,
    String status,
    @JsonKey(name: 'retry_count') int retryCount,
    @JsonKey(name: 'error_message') String errorMessage,
    @JsonKey(name: 'rows_processed') int rowsProcessed,
    @JsonKey(name: 'total_rows') int totalRows,
    int inserted,
    int skipped,
    int failed,
    @JsonKey(name: 'created_at_ms') int createdAtMs,
    @JsonKey(name: 'updated_at_ms') int updatedAtMs,
  });
}

/// @nodoc
class __$$ImportJobOutImplCopyWithImpl<$Res>
    extends _$ImportJobOutCopyWithImpl<$Res, _$ImportJobOutImpl>
    implements _$$ImportJobOutImplCopyWith<$Res> {
  __$$ImportJobOutImplCopyWithImpl(
    _$ImportJobOutImpl _value,
    $Res Function(_$ImportJobOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ImportJobOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? jobId = null,
    Object? jobType = null,
    Object? status = null,
    Object? retryCount = null,
    Object? errorMessage = null,
    Object? rowsProcessed = null,
    Object? totalRows = null,
    Object? inserted = null,
    Object? skipped = null,
    Object? failed = null,
    Object? createdAtMs = null,
    Object? updatedAtMs = null,
  }) {
    return _then(
      _$ImportJobOutImpl(
        jobId: null == jobId
            ? _value.jobId
            : jobId // ignore: cast_nullable_to_non_nullable
                  as String,
        jobType: null == jobType
            ? _value.jobType
            : jobType // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        retryCount: null == retryCount
            ? _value.retryCount
            : retryCount // ignore: cast_nullable_to_non_nullable
                  as int,
        errorMessage: null == errorMessage
            ? _value.errorMessage
            : errorMessage // ignore: cast_nullable_to_non_nullable
                  as String,
        rowsProcessed: null == rowsProcessed
            ? _value.rowsProcessed
            : rowsProcessed // ignore: cast_nullable_to_non_nullable
                  as int,
        totalRows: null == totalRows
            ? _value.totalRows
            : totalRows // ignore: cast_nullable_to_non_nullable
                  as int,
        inserted: null == inserted
            ? _value.inserted
            : inserted // ignore: cast_nullable_to_non_nullable
                  as int,
        skipped: null == skipped
            ? _value.skipped
            : skipped // ignore: cast_nullable_to_non_nullable
                  as int,
        failed: null == failed
            ? _value.failed
            : failed // ignore: cast_nullable_to_non_nullable
                  as int,
        createdAtMs: null == createdAtMs
            ? _value.createdAtMs
            : createdAtMs // ignore: cast_nullable_to_non_nullable
                  as int,
        updatedAtMs: null == updatedAtMs
            ? _value.updatedAtMs
            : updatedAtMs // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ImportJobOutImpl implements _ImportJobOut {
  const _$ImportJobOutImpl({
    @JsonKey(name: 'job_id') required this.jobId,
    @JsonKey(name: 'job_type') this.jobType = '',
    this.status = 'pending',
    @JsonKey(name: 'retry_count') this.retryCount = 0,
    @JsonKey(name: 'error_message') this.errorMessage = '',
    @JsonKey(name: 'rows_processed') this.rowsProcessed = 0,
    @JsonKey(name: 'total_rows') this.totalRows = 0,
    this.inserted = 0,
    this.skipped = 0,
    this.failed = 0,
    @JsonKey(name: 'created_at_ms') this.createdAtMs = 0,
    @JsonKey(name: 'updated_at_ms') this.updatedAtMs = 0,
  });

  factory _$ImportJobOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$ImportJobOutImplFromJson(json);

  @override
  @JsonKey(name: 'job_id')
  final String jobId;
  @override
  @JsonKey(name: 'job_type')
  final String jobType;
  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey(name: 'retry_count')
  final int retryCount;
  @override
  @JsonKey(name: 'error_message')
  final String errorMessage;
  @override
  @JsonKey(name: 'rows_processed')
  final int rowsProcessed;
  @override
  @JsonKey(name: 'total_rows')
  final int totalRows;
  @override
  @JsonKey()
  final int inserted;
  @override
  @JsonKey()
  final int skipped;
  @override
  @JsonKey()
  final int failed;
  @override
  @JsonKey(name: 'created_at_ms')
  final int createdAtMs;
  @override
  @JsonKey(name: 'updated_at_ms')
  final int updatedAtMs;

  @override
  String toString() {
    return 'ImportJobOut(jobId: $jobId, jobType: $jobType, status: $status, retryCount: $retryCount, errorMessage: $errorMessage, rowsProcessed: $rowsProcessed, totalRows: $totalRows, inserted: $inserted, skipped: $skipped, failed: $failed, createdAtMs: $createdAtMs, updatedAtMs: $updatedAtMs)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ImportJobOutImpl &&
            (identical(other.jobId, jobId) || other.jobId == jobId) &&
            (identical(other.jobType, jobType) || other.jobType == jobType) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.retryCount, retryCount) ||
                other.retryCount == retryCount) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.rowsProcessed, rowsProcessed) ||
                other.rowsProcessed == rowsProcessed) &&
            (identical(other.totalRows, totalRows) ||
                other.totalRows == totalRows) &&
            (identical(other.inserted, inserted) ||
                other.inserted == inserted) &&
            (identical(other.skipped, skipped) || other.skipped == skipped) &&
            (identical(other.failed, failed) || other.failed == failed) &&
            (identical(other.createdAtMs, createdAtMs) ||
                other.createdAtMs == createdAtMs) &&
            (identical(other.updatedAtMs, updatedAtMs) ||
                other.updatedAtMs == updatedAtMs));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    jobId,
    jobType,
    status,
    retryCount,
    errorMessage,
    rowsProcessed,
    totalRows,
    inserted,
    skipped,
    failed,
    createdAtMs,
    updatedAtMs,
  );

  /// Create a copy of ImportJobOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ImportJobOutImplCopyWith<_$ImportJobOutImpl> get copyWith =>
      __$$ImportJobOutImplCopyWithImpl<_$ImportJobOutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ImportJobOutImplToJson(this);
  }
}

abstract class _ImportJobOut implements ImportJobOut {
  const factory _ImportJobOut({
    @JsonKey(name: 'job_id') required final String jobId,
    @JsonKey(name: 'job_type') final String jobType,
    final String status,
    @JsonKey(name: 'retry_count') final int retryCount,
    @JsonKey(name: 'error_message') final String errorMessage,
    @JsonKey(name: 'rows_processed') final int rowsProcessed,
    @JsonKey(name: 'total_rows') final int totalRows,
    final int inserted,
    final int skipped,
    final int failed,
    @JsonKey(name: 'created_at_ms') final int createdAtMs,
    @JsonKey(name: 'updated_at_ms') final int updatedAtMs,
  }) = _$ImportJobOutImpl;

  factory _ImportJobOut.fromJson(Map<String, dynamic> json) =
      _$ImportJobOutImpl.fromJson;

  @override
  @JsonKey(name: 'job_id')
  String get jobId;
  @override
  @JsonKey(name: 'job_type')
  String get jobType;
  @override
  String get status;
  @override
  @JsonKey(name: 'retry_count')
  int get retryCount;
  @override
  @JsonKey(name: 'error_message')
  String get errorMessage;
  @override
  @JsonKey(name: 'rows_processed')
  int get rowsProcessed;
  @override
  @JsonKey(name: 'total_rows')
  int get totalRows;
  @override
  int get inserted;
  @override
  int get skipped;
  @override
  int get failed;
  @override
  @JsonKey(name: 'created_at_ms')
  int get createdAtMs;
  @override
  @JsonKey(name: 'updated_at_ms')
  int get updatedAtMs;

  /// Create a copy of ImportJobOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ImportJobOutImplCopyWith<_$ImportJobOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MerchantClusterOut _$MerchantClusterOutFromJson(Map<String, dynamic> json) {
  return _MerchantClusterOut.fromJson(json);
}

/// @nodoc
mixin _$MerchantClusterOut {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'batch_id')
  String get batchId => throw _privateConstructorUsedError;
  @JsonKey(name: 'canonical_name')
  String get canonicalName => throw _privateConstructorUsedError;
  @JsonKey(name: 'member_count')
  int get memberCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'transaction_count')
  int get transactionCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'sample_merchants')
  List<String> get sampleMerchants => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this MerchantClusterOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MerchantClusterOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MerchantClusterOutCopyWith<MerchantClusterOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MerchantClusterOutCopyWith<$Res> {
  factory $MerchantClusterOutCopyWith(
    MerchantClusterOut value,
    $Res Function(MerchantClusterOut) then,
  ) = _$MerchantClusterOutCopyWithImpl<$Res, MerchantClusterOut>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'batch_id') String batchId,
    @JsonKey(name: 'canonical_name') String canonicalName,
    @JsonKey(name: 'member_count') int memberCount,
    @JsonKey(name: 'transaction_count') int transactionCount,
    @JsonKey(name: 'sample_merchants') List<String> sampleMerchants,
    String status,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$MerchantClusterOutCopyWithImpl<$Res, $Val extends MerchantClusterOut>
    implements $MerchantClusterOutCopyWith<$Res> {
  _$MerchantClusterOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MerchantClusterOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? batchId = null,
    Object? canonicalName = null,
    Object? memberCount = null,
    Object? transactionCount = null,
    Object? sampleMerchants = null,
    Object? status = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            batchId: null == batchId
                ? _value.batchId
                : batchId // ignore: cast_nullable_to_non_nullable
                      as String,
            canonicalName: null == canonicalName
                ? _value.canonicalName
                : canonicalName // ignore: cast_nullable_to_non_nullable
                      as String,
            memberCount: null == memberCount
                ? _value.memberCount
                : memberCount // ignore: cast_nullable_to_non_nullable
                      as int,
            transactionCount: null == transactionCount
                ? _value.transactionCount
                : transactionCount // ignore: cast_nullable_to_non_nullable
                      as int,
            sampleMerchants: null == sampleMerchants
                ? _value.sampleMerchants
                : sampleMerchants // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MerchantClusterOutImplCopyWith<$Res>
    implements $MerchantClusterOutCopyWith<$Res> {
  factory _$$MerchantClusterOutImplCopyWith(
    _$MerchantClusterOutImpl value,
    $Res Function(_$MerchantClusterOutImpl) then,
  ) = __$$MerchantClusterOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'batch_id') String batchId,
    @JsonKey(name: 'canonical_name') String canonicalName,
    @JsonKey(name: 'member_count') int memberCount,
    @JsonKey(name: 'transaction_count') int transactionCount,
    @JsonKey(name: 'sample_merchants') List<String> sampleMerchants,
    String status,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$MerchantClusterOutImplCopyWithImpl<$Res>
    extends _$MerchantClusterOutCopyWithImpl<$Res, _$MerchantClusterOutImpl>
    implements _$$MerchantClusterOutImplCopyWith<$Res> {
  __$$MerchantClusterOutImplCopyWithImpl(
    _$MerchantClusterOutImpl _value,
    $Res Function(_$MerchantClusterOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MerchantClusterOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? batchId = null,
    Object? canonicalName = null,
    Object? memberCount = null,
    Object? transactionCount = null,
    Object? sampleMerchants = null,
    Object? status = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$MerchantClusterOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        batchId: null == batchId
            ? _value.batchId
            : batchId // ignore: cast_nullable_to_non_nullable
                  as String,
        canonicalName: null == canonicalName
            ? _value.canonicalName
            : canonicalName // ignore: cast_nullable_to_non_nullable
                  as String,
        memberCount: null == memberCount
            ? _value.memberCount
            : memberCount // ignore: cast_nullable_to_non_nullable
                  as int,
        transactionCount: null == transactionCount
            ? _value.transactionCount
            : transactionCount // ignore: cast_nullable_to_non_nullable
                  as int,
        sampleMerchants: null == sampleMerchants
            ? _value._sampleMerchants
            : sampleMerchants // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MerchantClusterOutImpl implements _MerchantClusterOut {
  const _$MerchantClusterOutImpl({
    required this.id,
    @JsonKey(name: 'batch_id') this.batchId = '',
    @JsonKey(name: 'canonical_name') this.canonicalName = '',
    @JsonKey(name: 'member_count') this.memberCount = 0,
    @JsonKey(name: 'transaction_count') this.transactionCount = 0,
    @JsonKey(name: 'sample_merchants')
    final List<String> sampleMerchants = const <String>[],
    this.status = 'pending',
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
  }) : _sampleMerchants = sampleMerchants;

  factory _$MerchantClusterOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$MerchantClusterOutImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'batch_id')
  final String batchId;
  @override
  @JsonKey(name: 'canonical_name')
  final String canonicalName;
  @override
  @JsonKey(name: 'member_count')
  final int memberCount;
  @override
  @JsonKey(name: 'transaction_count')
  final int transactionCount;
  final List<String> _sampleMerchants;
  @override
  @JsonKey(name: 'sample_merchants')
  List<String> get sampleMerchants {
    if (_sampleMerchants is EqualUnmodifiableListView) return _sampleMerchants;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sampleMerchants);
  }

  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'MerchantClusterOut(id: $id, batchId: $batchId, canonicalName: $canonicalName, memberCount: $memberCount, transactionCount: $transactionCount, sampleMerchants: $sampleMerchants, status: $status, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MerchantClusterOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.batchId, batchId) || other.batchId == batchId) &&
            (identical(other.canonicalName, canonicalName) ||
                other.canonicalName == canonicalName) &&
            (identical(other.memberCount, memberCount) ||
                other.memberCount == memberCount) &&
            (identical(other.transactionCount, transactionCount) ||
                other.transactionCount == transactionCount) &&
            const DeepCollectionEquality().equals(
              other._sampleMerchants,
              _sampleMerchants,
            ) &&
            (identical(other.status, status) || other.status == status) &&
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
    batchId,
    canonicalName,
    memberCount,
    transactionCount,
    const DeepCollectionEquality().hash(_sampleMerchants),
    status,
    createdAt,
    updatedAt,
  );

  /// Create a copy of MerchantClusterOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MerchantClusterOutImplCopyWith<_$MerchantClusterOutImpl> get copyWith =>
      __$$MerchantClusterOutImplCopyWithImpl<_$MerchantClusterOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MerchantClusterOutImplToJson(this);
  }
}

abstract class _MerchantClusterOut implements MerchantClusterOut {
  const factory _MerchantClusterOut({
    required final String id,
    @JsonKey(name: 'batch_id') final String batchId,
    @JsonKey(name: 'canonical_name') final String canonicalName,
    @JsonKey(name: 'member_count') final int memberCount,
    @JsonKey(name: 'transaction_count') final int transactionCount,
    @JsonKey(name: 'sample_merchants') final List<String> sampleMerchants,
    final String status,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
  }) = _$MerchantClusterOutImpl;

  factory _MerchantClusterOut.fromJson(Map<String, dynamic> json) =
      _$MerchantClusterOutImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'batch_id')
  String get batchId;
  @override
  @JsonKey(name: 'canonical_name')
  String get canonicalName;
  @override
  @JsonKey(name: 'member_count')
  int get memberCount;
  @override
  @JsonKey(name: 'transaction_count')
  int get transactionCount;
  @override
  @JsonKey(name: 'sample_merchants')
  List<String> get sampleMerchants;
  @override
  String get status;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;

  /// Create a copy of MerchantClusterOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MerchantClusterOutImplCopyWith<_$MerchantClusterOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

NormalizationRuleOut _$NormalizationRuleOutFromJson(Map<String, dynamic> json) {
  return _NormalizationRuleOut.fromJson(json);
}

/// @nodoc
mixin _$NormalizationRuleOut {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'batch_id')
  String get batchId => throw _privateConstructorUsedError;
  @JsonKey(name: 'cluster_id')
  String get clusterId => throw _privateConstructorUsedError;
  List<String> get pattern => throw _privateConstructorUsedError;
  String get replacement => throw _privateConstructorUsedError;
  @JsonKey(name: 'target_field')
  String get targetField => throw _privateConstructorUsedError;
  @JsonKey(name: 'category_id')
  String get categoryId => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  bool get active => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this NormalizationRuleOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NormalizationRuleOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NormalizationRuleOutCopyWith<NormalizationRuleOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NormalizationRuleOutCopyWith<$Res> {
  factory $NormalizationRuleOutCopyWith(
    NormalizationRuleOut value,
    $Res Function(NormalizationRuleOut) then,
  ) = _$NormalizationRuleOutCopyWithImpl<$Res, NormalizationRuleOut>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'batch_id') String batchId,
    @JsonKey(name: 'cluster_id') String clusterId,
    List<String> pattern,
    String replacement,
    @JsonKey(name: 'target_field') String targetField,
    @JsonKey(name: 'category_id') String categoryId,
    String status,
    bool active,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$NormalizationRuleOutCopyWithImpl<
  $Res,
  $Val extends NormalizationRuleOut
>
    implements $NormalizationRuleOutCopyWith<$Res> {
  _$NormalizationRuleOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NormalizationRuleOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? batchId = null,
    Object? clusterId = null,
    Object? pattern = null,
    Object? replacement = null,
    Object? targetField = null,
    Object? categoryId = null,
    Object? status = null,
    Object? active = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            batchId: null == batchId
                ? _value.batchId
                : batchId // ignore: cast_nullable_to_non_nullable
                      as String,
            clusterId: null == clusterId
                ? _value.clusterId
                : clusterId // ignore: cast_nullable_to_non_nullable
                      as String,
            pattern: null == pattern
                ? _value.pattern
                : pattern // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            replacement: null == replacement
                ? _value.replacement
                : replacement // ignore: cast_nullable_to_non_nullable
                      as String,
            targetField: null == targetField
                ? _value.targetField
                : targetField // ignore: cast_nullable_to_non_nullable
                      as String,
            categoryId: null == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            active: null == active
                ? _value.active
                : active // ignore: cast_nullable_to_non_nullable
                      as bool,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$NormalizationRuleOutImplCopyWith<$Res>
    implements $NormalizationRuleOutCopyWith<$Res> {
  factory _$$NormalizationRuleOutImplCopyWith(
    _$NormalizationRuleOutImpl value,
    $Res Function(_$NormalizationRuleOutImpl) then,
  ) = __$$NormalizationRuleOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'batch_id') String batchId,
    @JsonKey(name: 'cluster_id') String clusterId,
    List<String> pattern,
    String replacement,
    @JsonKey(name: 'target_field') String targetField,
    @JsonKey(name: 'category_id') String categoryId,
    String status,
    bool active,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$NormalizationRuleOutImplCopyWithImpl<$Res>
    extends _$NormalizationRuleOutCopyWithImpl<$Res, _$NormalizationRuleOutImpl>
    implements _$$NormalizationRuleOutImplCopyWith<$Res> {
  __$$NormalizationRuleOutImplCopyWithImpl(
    _$NormalizationRuleOutImpl _value,
    $Res Function(_$NormalizationRuleOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NormalizationRuleOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? batchId = null,
    Object? clusterId = null,
    Object? pattern = null,
    Object? replacement = null,
    Object? targetField = null,
    Object? categoryId = null,
    Object? status = null,
    Object? active = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$NormalizationRuleOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        batchId: null == batchId
            ? _value.batchId
            : batchId // ignore: cast_nullable_to_non_nullable
                  as String,
        clusterId: null == clusterId
            ? _value.clusterId
            : clusterId // ignore: cast_nullable_to_non_nullable
                  as String,
        pattern: null == pattern
            ? _value._pattern
            : pattern // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        replacement: null == replacement
            ? _value.replacement
            : replacement // ignore: cast_nullable_to_non_nullable
                  as String,
        targetField: null == targetField
            ? _value.targetField
            : targetField // ignore: cast_nullable_to_non_nullable
                  as String,
        categoryId: null == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        active: null == active
            ? _value.active
            : active // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$NormalizationRuleOutImpl implements _NormalizationRuleOut {
  const _$NormalizationRuleOutImpl({
    required this.id,
    @JsonKey(name: 'batch_id') this.batchId = '',
    @JsonKey(name: 'cluster_id') this.clusterId = '',
    final List<String> pattern = const <String>[],
    this.replacement = '',
    @JsonKey(name: 'target_field') this.targetField = 'merchant',
    @JsonKey(name: 'category_id') this.categoryId = '',
    this.status = 'active',
    this.active = true,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
  }) : _pattern = pattern;

  factory _$NormalizationRuleOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$NormalizationRuleOutImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'batch_id')
  final String batchId;
  @override
  @JsonKey(name: 'cluster_id')
  final String clusterId;
  final List<String> _pattern;
  @override
  @JsonKey()
  List<String> get pattern {
    if (_pattern is EqualUnmodifiableListView) return _pattern;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_pattern);
  }

  @override
  @JsonKey()
  final String replacement;
  @override
  @JsonKey(name: 'target_field')
  final String targetField;
  @override
  @JsonKey(name: 'category_id')
  final String categoryId;
  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey()
  final bool active;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'NormalizationRuleOut(id: $id, batchId: $batchId, clusterId: $clusterId, pattern: $pattern, replacement: $replacement, targetField: $targetField, categoryId: $categoryId, status: $status, active: $active, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NormalizationRuleOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.batchId, batchId) || other.batchId == batchId) &&
            (identical(other.clusterId, clusterId) ||
                other.clusterId == clusterId) &&
            const DeepCollectionEquality().equals(other._pattern, _pattern) &&
            (identical(other.replacement, replacement) ||
                other.replacement == replacement) &&
            (identical(other.targetField, targetField) ||
                other.targetField == targetField) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.active, active) || other.active == active) &&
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
    batchId,
    clusterId,
    const DeepCollectionEquality().hash(_pattern),
    replacement,
    targetField,
    categoryId,
    status,
    active,
    createdAt,
    updatedAt,
  );

  /// Create a copy of NormalizationRuleOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NormalizationRuleOutImplCopyWith<_$NormalizationRuleOutImpl>
  get copyWith =>
      __$$NormalizationRuleOutImplCopyWithImpl<_$NormalizationRuleOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$NormalizationRuleOutImplToJson(this);
  }
}

abstract class _NormalizationRuleOut implements NormalizationRuleOut {
  const factory _NormalizationRuleOut({
    required final String id,
    @JsonKey(name: 'batch_id') final String batchId,
    @JsonKey(name: 'cluster_id') final String clusterId,
    final List<String> pattern,
    final String replacement,
    @JsonKey(name: 'target_field') final String targetField,
    @JsonKey(name: 'category_id') final String categoryId,
    final String status,
    final bool active,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
  }) = _$NormalizationRuleOutImpl;

  factory _NormalizationRuleOut.fromJson(Map<String, dynamic> json) =
      _$NormalizationRuleOutImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'batch_id')
  String get batchId;
  @override
  @JsonKey(name: 'cluster_id')
  String get clusterId;
  @override
  List<String> get pattern;
  @override
  String get replacement;
  @override
  @JsonKey(name: 'target_field')
  String get targetField;
  @override
  @JsonKey(name: 'category_id')
  String get categoryId;
  @override
  String get status;
  @override
  bool get active;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;

  /// Create a copy of NormalizationRuleOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NormalizationRuleOutImplCopyWith<_$NormalizationRuleOutImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ClusterAcceptRequest _$ClusterAcceptRequestFromJson(Map<String, dynamic> json) {
  return _ClusterAcceptRequest.fromJson(json);
}

/// @nodoc
mixin _$ClusterAcceptRequest {
  @JsonKey(name: 'canonical_name')
  String get canonicalName => throw _privateConstructorUsedError;
  @JsonKey(name: 'category_id')
  String? get categoryId => throw _privateConstructorUsedError;

  /// Serializes this ClusterAcceptRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ClusterAcceptRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ClusterAcceptRequestCopyWith<ClusterAcceptRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ClusterAcceptRequestCopyWith<$Res> {
  factory $ClusterAcceptRequestCopyWith(
    ClusterAcceptRequest value,
    $Res Function(ClusterAcceptRequest) then,
  ) = _$ClusterAcceptRequestCopyWithImpl<$Res, ClusterAcceptRequest>;
  @useResult
  $Res call({
    @JsonKey(name: 'canonical_name') String canonicalName,
    @JsonKey(name: 'category_id') String? categoryId,
  });
}

/// @nodoc
class _$ClusterAcceptRequestCopyWithImpl<
  $Res,
  $Val extends ClusterAcceptRequest
>
    implements $ClusterAcceptRequestCopyWith<$Res> {
  _$ClusterAcceptRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ClusterAcceptRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? canonicalName = null, Object? categoryId = freezed}) {
    return _then(
      _value.copyWith(
            canonicalName: null == canonicalName
                ? _value.canonicalName
                : canonicalName // ignore: cast_nullable_to_non_nullable
                      as String,
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ClusterAcceptRequestImplCopyWith<$Res>
    implements $ClusterAcceptRequestCopyWith<$Res> {
  factory _$$ClusterAcceptRequestImplCopyWith(
    _$ClusterAcceptRequestImpl value,
    $Res Function(_$ClusterAcceptRequestImpl) then,
  ) = __$$ClusterAcceptRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'canonical_name') String canonicalName,
    @JsonKey(name: 'category_id') String? categoryId,
  });
}

/// @nodoc
class __$$ClusterAcceptRequestImplCopyWithImpl<$Res>
    extends _$ClusterAcceptRequestCopyWithImpl<$Res, _$ClusterAcceptRequestImpl>
    implements _$$ClusterAcceptRequestImplCopyWith<$Res> {
  __$$ClusterAcceptRequestImplCopyWithImpl(
    _$ClusterAcceptRequestImpl _value,
    $Res Function(_$ClusterAcceptRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ClusterAcceptRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? canonicalName = null, Object? categoryId = freezed}) {
    return _then(
      _$ClusterAcceptRequestImpl(
        canonicalName: null == canonicalName
            ? _value.canonicalName
            : canonicalName // ignore: cast_nullable_to_non_nullable
                  as String,
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ClusterAcceptRequestImpl implements _ClusterAcceptRequest {
  const _$ClusterAcceptRequestImpl({
    @JsonKey(name: 'canonical_name') required this.canonicalName,
    @JsonKey(name: 'category_id') this.categoryId,
  });

  factory _$ClusterAcceptRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$ClusterAcceptRequestImplFromJson(json);

  @override
  @JsonKey(name: 'canonical_name')
  final String canonicalName;
  @override
  @JsonKey(name: 'category_id')
  final String? categoryId;

  @override
  String toString() {
    return 'ClusterAcceptRequest(canonicalName: $canonicalName, categoryId: $categoryId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ClusterAcceptRequestImpl &&
            (identical(other.canonicalName, canonicalName) ||
                other.canonicalName == canonicalName) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, canonicalName, categoryId);

  /// Create a copy of ClusterAcceptRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ClusterAcceptRequestImplCopyWith<_$ClusterAcceptRequestImpl>
  get copyWith =>
      __$$ClusterAcceptRequestImplCopyWithImpl<_$ClusterAcceptRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ClusterAcceptRequestImplToJson(this);
  }
}

abstract class _ClusterAcceptRequest implements ClusterAcceptRequest {
  const factory _ClusterAcceptRequest({
    @JsonKey(name: 'canonical_name') required final String canonicalName,
    @JsonKey(name: 'category_id') final String? categoryId,
  }) = _$ClusterAcceptRequestImpl;

  factory _ClusterAcceptRequest.fromJson(Map<String, dynamic> json) =
      _$ClusterAcceptRequestImpl.fromJson;

  @override
  @JsonKey(name: 'canonical_name')
  String get canonicalName;
  @override
  @JsonKey(name: 'category_id')
  String? get categoryId;

  /// Create a copy of ClusterAcceptRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ClusterAcceptRequestImplCopyWith<_$ClusterAcceptRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

EnvelopeOutV2 _$EnvelopeOutV2FromJson(Map<String, dynamic> json) {
  return _EnvelopeOutV2.fromJson(json);
}

/// @nodoc
mixin _$EnvelopeOutV2 {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'groupId')
  String get groupId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get kind => throw _privateConstructorUsedError;
  @JsonKey(name: 'targetAmount')
  String get targetAmount => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  @JsonKey(name: 'fundingAccountId')
  String get fundingAccountId => throw _privateConstructorUsedError;
  @JsonKey(name: 'currentBalance')
  String get currentBalance => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get dueDate => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get cadence => throw _privateConstructorUsedError;
  @JsonKey(name: 'amountPerOccurrence')
  String get amountPerOccurrence => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get startDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'rolloverSurplus')
  bool get rolloverSurplus => throw _privateConstructorUsedError;
  @JsonKey(name: 'rolloverBalance')
  String get rolloverBalance => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this EnvelopeOutV2 to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EnvelopeOutV2
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EnvelopeOutV2CopyWith<EnvelopeOutV2> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EnvelopeOutV2CopyWith<$Res> {
  factory $EnvelopeOutV2CopyWith(
    EnvelopeOutV2 value,
    $Res Function(EnvelopeOutV2) then,
  ) = _$EnvelopeOutV2CopyWithImpl<$Res, EnvelopeOutV2>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'groupId') String groupId,
    String name,
    String kind,
    @JsonKey(name: 'targetAmount') String targetAmount,
    String currency,
    @JsonKey(name: 'fundingAccountId') String fundingAccountId,
    @JsonKey(name: 'currentBalance') String currentBalance,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? dueDate,
    String status,
    String cadence,
    @JsonKey(name: 'amountPerOccurrence') String amountPerOccurrence,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? startDate,
    @JsonKey(name: 'rolloverSurplus') bool rolloverSurplus,
    @JsonKey(name: 'rolloverBalance') String rolloverBalance,
    String notes,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$EnvelopeOutV2CopyWithImpl<$Res, $Val extends EnvelopeOutV2>
    implements $EnvelopeOutV2CopyWith<$Res> {
  _$EnvelopeOutV2CopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EnvelopeOutV2
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? groupId = null,
    Object? name = null,
    Object? kind = null,
    Object? targetAmount = null,
    Object? currency = null,
    Object? fundingAccountId = null,
    Object? currentBalance = null,
    Object? dueDate = freezed,
    Object? status = null,
    Object? cadence = null,
    Object? amountPerOccurrence = null,
    Object? startDate = freezed,
    Object? rolloverSurplus = null,
    Object? rolloverBalance = null,
    Object? notes = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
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
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            kind: null == kind
                ? _value.kind
                : kind // ignore: cast_nullable_to_non_nullable
                      as String,
            targetAmount: null == targetAmount
                ? _value.targetAmount
                : targetAmount // ignore: cast_nullable_to_non_nullable
                      as String,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            fundingAccountId: null == fundingAccountId
                ? _value.fundingAccountId
                : fundingAccountId // ignore: cast_nullable_to_non_nullable
                      as String,
            currentBalance: null == currentBalance
                ? _value.currentBalance
                : currentBalance // ignore: cast_nullable_to_non_nullable
                      as String,
            dueDate: freezed == dueDate
                ? _value.dueDate
                : dueDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            cadence: null == cadence
                ? _value.cadence
                : cadence // ignore: cast_nullable_to_non_nullable
                      as String,
            amountPerOccurrence: null == amountPerOccurrence
                ? _value.amountPerOccurrence
                : amountPerOccurrence // ignore: cast_nullable_to_non_nullable
                      as String,
            startDate: freezed == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            rolloverSurplus: null == rolloverSurplus
                ? _value.rolloverSurplus
                : rolloverSurplus // ignore: cast_nullable_to_non_nullable
                      as bool,
            rolloverBalance: null == rolloverBalance
                ? _value.rolloverBalance
                : rolloverBalance // ignore: cast_nullable_to_non_nullable
                      as String,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$EnvelopeOutV2ImplCopyWith<$Res>
    implements $EnvelopeOutV2CopyWith<$Res> {
  factory _$$EnvelopeOutV2ImplCopyWith(
    _$EnvelopeOutV2Impl value,
    $Res Function(_$EnvelopeOutV2Impl) then,
  ) = __$$EnvelopeOutV2ImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'groupId') String groupId,
    String name,
    String kind,
    @JsonKey(name: 'targetAmount') String targetAmount,
    String currency,
    @JsonKey(name: 'fundingAccountId') String fundingAccountId,
    @JsonKey(name: 'currentBalance') String currentBalance,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? dueDate,
    String status,
    String cadence,
    @JsonKey(name: 'amountPerOccurrence') String amountPerOccurrence,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? startDate,
    @JsonKey(name: 'rolloverSurplus') bool rolloverSurplus,
    @JsonKey(name: 'rolloverBalance') String rolloverBalance,
    String notes,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$EnvelopeOutV2ImplCopyWithImpl<$Res>
    extends _$EnvelopeOutV2CopyWithImpl<$Res, _$EnvelopeOutV2Impl>
    implements _$$EnvelopeOutV2ImplCopyWith<$Res> {
  __$$EnvelopeOutV2ImplCopyWithImpl(
    _$EnvelopeOutV2Impl _value,
    $Res Function(_$EnvelopeOutV2Impl) _then,
  ) : super(_value, _then);

  /// Create a copy of EnvelopeOutV2
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? groupId = null,
    Object? name = null,
    Object? kind = null,
    Object? targetAmount = null,
    Object? currency = null,
    Object? fundingAccountId = null,
    Object? currentBalance = null,
    Object? dueDate = freezed,
    Object? status = null,
    Object? cadence = null,
    Object? amountPerOccurrence = null,
    Object? startDate = freezed,
    Object? rolloverSurplus = null,
    Object? rolloverBalance = null,
    Object? notes = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$EnvelopeOutV2Impl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        groupId: null == groupId
            ? _value.groupId
            : groupId // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        kind: null == kind
            ? _value.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as String,
        targetAmount: null == targetAmount
            ? _value.targetAmount
            : targetAmount // ignore: cast_nullable_to_non_nullable
                  as String,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        fundingAccountId: null == fundingAccountId
            ? _value.fundingAccountId
            : fundingAccountId // ignore: cast_nullable_to_non_nullable
                  as String,
        currentBalance: null == currentBalance
            ? _value.currentBalance
            : currentBalance // ignore: cast_nullable_to_non_nullable
                  as String,
        dueDate: freezed == dueDate
            ? _value.dueDate
            : dueDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        cadence: null == cadence
            ? _value.cadence
            : cadence // ignore: cast_nullable_to_non_nullable
                  as String,
        amountPerOccurrence: null == amountPerOccurrence
            ? _value.amountPerOccurrence
            : amountPerOccurrence // ignore: cast_nullable_to_non_nullable
                  as String,
        startDate: freezed == startDate
            ? _value.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        rolloverSurplus: null == rolloverSurplus
            ? _value.rolloverSurplus
            : rolloverSurplus // ignore: cast_nullable_to_non_nullable
                  as bool,
        rolloverBalance: null == rolloverBalance
            ? _value.rolloverBalance
            : rolloverBalance // ignore: cast_nullable_to_non_nullable
                  as String,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EnvelopeOutV2Impl implements _EnvelopeOutV2 {
  const _$EnvelopeOutV2Impl({
    required this.id,
    @JsonKey(name: 'groupId') this.groupId = '',
    this.name = '',
    this.kind = 'expense',
    @JsonKey(name: 'targetAmount') this.targetAmount = '0',
    this.currency = 'EUR',
    @JsonKey(name: 'fundingAccountId') this.fundingAccountId = '',
    @JsonKey(name: 'currentBalance') this.currentBalance = '0',
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    this.dueDate,
    this.status = 'active',
    this.cadence = 'monthly',
    @JsonKey(name: 'amountPerOccurrence') this.amountPerOccurrence = '0',
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    this.startDate,
    @JsonKey(name: 'rolloverSurplus') this.rolloverSurplus = false,
    @JsonKey(name: 'rolloverBalance') this.rolloverBalance = '0',
    this.notes = '',
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
  });

  factory _$EnvelopeOutV2Impl.fromJson(Map<String, dynamic> json) =>
      _$$EnvelopeOutV2ImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'groupId')
  final String groupId;
  @override
  @JsonKey()
  final String name;
  @override
  @JsonKey()
  final String kind;
  @override
  @JsonKey(name: 'targetAmount')
  final String targetAmount;
  @override
  @JsonKey()
  final String currency;
  @override
  @JsonKey(name: 'fundingAccountId')
  final String fundingAccountId;
  @override
  @JsonKey(name: 'currentBalance')
  final String currentBalance;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  final DateTime? dueDate;
  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey()
  final String cadence;
  @override
  @JsonKey(name: 'amountPerOccurrence')
  final String amountPerOccurrence;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  final DateTime? startDate;
  @override
  @JsonKey(name: 'rolloverSurplus')
  final bool rolloverSurplus;
  @override
  @JsonKey(name: 'rolloverBalance')
  final String rolloverBalance;
  @override
  @JsonKey()
  final String notes;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'EnvelopeOutV2(id: $id, groupId: $groupId, name: $name, kind: $kind, targetAmount: $targetAmount, currency: $currency, fundingAccountId: $fundingAccountId, currentBalance: $currentBalance, dueDate: $dueDate, status: $status, cadence: $cadence, amountPerOccurrence: $amountPerOccurrence, startDate: $startDate, rolloverSurplus: $rolloverSurplus, rolloverBalance: $rolloverBalance, notes: $notes, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EnvelopeOutV2Impl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.targetAmount, targetAmount) ||
                other.targetAmount == targetAmount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.fundingAccountId, fundingAccountId) ||
                other.fundingAccountId == fundingAccountId) &&
            (identical(other.currentBalance, currentBalance) ||
                other.currentBalance == currentBalance) &&
            (identical(other.dueDate, dueDate) || other.dueDate == dueDate) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.cadence, cadence) || other.cadence == cadence) &&
            (identical(other.amountPerOccurrence, amountPerOccurrence) ||
                other.amountPerOccurrence == amountPerOccurrence) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.rolloverSurplus, rolloverSurplus) ||
                other.rolloverSurplus == rolloverSurplus) &&
            (identical(other.rolloverBalance, rolloverBalance) ||
                other.rolloverBalance == rolloverBalance) &&
            (identical(other.notes, notes) || other.notes == notes) &&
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
    groupId,
    name,
    kind,
    targetAmount,
    currency,
    fundingAccountId,
    currentBalance,
    dueDate,
    status,
    cadence,
    amountPerOccurrence,
    startDate,
    rolloverSurplus,
    rolloverBalance,
    notes,
    createdAt,
    updatedAt,
  );

  /// Create a copy of EnvelopeOutV2
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EnvelopeOutV2ImplCopyWith<_$EnvelopeOutV2Impl> get copyWith =>
      __$$EnvelopeOutV2ImplCopyWithImpl<_$EnvelopeOutV2Impl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EnvelopeOutV2ImplToJson(this);
  }
}

abstract class _EnvelopeOutV2 implements EnvelopeOutV2 {
  const factory _EnvelopeOutV2({
    required final String id,
    @JsonKey(name: 'groupId') final String groupId,
    final String name,
    final String kind,
    @JsonKey(name: 'targetAmount') final String targetAmount,
    final String currency,
    @JsonKey(name: 'fundingAccountId') final String fundingAccountId,
    @JsonKey(name: 'currentBalance') final String currentBalance,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    final DateTime? dueDate,
    final String status,
    final String cadence,
    @JsonKey(name: 'amountPerOccurrence') final String amountPerOccurrence,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    final DateTime? startDate,
    @JsonKey(name: 'rolloverSurplus') final bool rolloverSurplus,
    @JsonKey(name: 'rolloverBalance') final String rolloverBalance,
    final String notes,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
  }) = _$EnvelopeOutV2Impl;

  factory _EnvelopeOutV2.fromJson(Map<String, dynamic> json) =
      _$EnvelopeOutV2Impl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'groupId')
  String get groupId;
  @override
  String get name;
  @override
  String get kind;
  @override
  @JsonKey(name: 'targetAmount')
  String get targetAmount;
  @override
  String get currency;
  @override
  @JsonKey(name: 'fundingAccountId')
  String get fundingAccountId;
  @override
  @JsonKey(name: 'currentBalance')
  String get currentBalance;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get dueDate;
  @override
  String get status;
  @override
  String get cadence;
  @override
  @JsonKey(name: 'amountPerOccurrence')
  String get amountPerOccurrence;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get startDate;
  @override
  @JsonKey(name: 'rolloverSurplus')
  bool get rolloverSurplus;
  @override
  @JsonKey(name: 'rolloverBalance')
  String get rolloverBalance;
  @override
  String get notes;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;

  /// Create a copy of EnvelopeOutV2
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EnvelopeOutV2ImplCopyWith<_$EnvelopeOutV2Impl> get copyWith =>
      throw _privateConstructorUsedError;
}

EnvelopeCreate _$EnvelopeCreateFromJson(Map<String, dynamic> json) {
  return _EnvelopeCreate.fromJson(json);
}

/// @nodoc
mixin _$EnvelopeCreate {
  String get name => throw _privateConstructorUsedError;
  String get kind => throw _privateConstructorUsedError;
  @JsonKey(name: 'targetAmount')
  String get targetAmount => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  @JsonKey(name: 'fundingAccountId')
  String get fundingAccountId => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  DateTime? get dueDate => throw _privateConstructorUsedError;
  String get cadence => throw _privateConstructorUsedError;
  @JsonKey(name: 'amountPerOccurrence')
  String get amountPerOccurrence => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  DateTime? get startDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'rolloverSurplus')
  bool get rolloverSurplus => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this EnvelopeCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EnvelopeCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EnvelopeCreateCopyWith<EnvelopeCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EnvelopeCreateCopyWith<$Res> {
  factory $EnvelopeCreateCopyWith(
    EnvelopeCreate value,
    $Res Function(EnvelopeCreate) then,
  ) = _$EnvelopeCreateCopyWithImpl<$Res, EnvelopeCreate>;
  @useResult
  $Res call({
    String name,
    String kind,
    @JsonKey(name: 'targetAmount') String targetAmount,
    String currency,
    @JsonKey(name: 'fundingAccountId') String fundingAccountId,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? dueDate,
    String cadence,
    @JsonKey(name: 'amountPerOccurrence') String amountPerOccurrence,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? startDate,
    @JsonKey(name: 'rolloverSurplus') bool rolloverSurplus,
    String? notes,
  });
}

/// @nodoc
class _$EnvelopeCreateCopyWithImpl<$Res, $Val extends EnvelopeCreate>
    implements $EnvelopeCreateCopyWith<$Res> {
  _$EnvelopeCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EnvelopeCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? kind = null,
    Object? targetAmount = null,
    Object? currency = null,
    Object? fundingAccountId = null,
    Object? dueDate = freezed,
    Object? cadence = null,
    Object? amountPerOccurrence = null,
    Object? startDate = freezed,
    Object? rolloverSurplus = null,
    Object? notes = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            kind: null == kind
                ? _value.kind
                : kind // ignore: cast_nullable_to_non_nullable
                      as String,
            targetAmount: null == targetAmount
                ? _value.targetAmount
                : targetAmount // ignore: cast_nullable_to_non_nullable
                      as String,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            fundingAccountId: null == fundingAccountId
                ? _value.fundingAccountId
                : fundingAccountId // ignore: cast_nullable_to_non_nullable
                      as String,
            dueDate: freezed == dueDate
                ? _value.dueDate
                : dueDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            cadence: null == cadence
                ? _value.cadence
                : cadence // ignore: cast_nullable_to_non_nullable
                      as String,
            amountPerOccurrence: null == amountPerOccurrence
                ? _value.amountPerOccurrence
                : amountPerOccurrence // ignore: cast_nullable_to_non_nullable
                      as String,
            startDate: freezed == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            rolloverSurplus: null == rolloverSurplus
                ? _value.rolloverSurplus
                : rolloverSurplus // ignore: cast_nullable_to_non_nullable
                      as bool,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$EnvelopeCreateImplCopyWith<$Res>
    implements $EnvelopeCreateCopyWith<$Res> {
  factory _$$EnvelopeCreateImplCopyWith(
    _$EnvelopeCreateImpl value,
    $Res Function(_$EnvelopeCreateImpl) then,
  ) = __$$EnvelopeCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    String kind,
    @JsonKey(name: 'targetAmount') String targetAmount,
    String currency,
    @JsonKey(name: 'fundingAccountId') String fundingAccountId,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? dueDate,
    String cadence,
    @JsonKey(name: 'amountPerOccurrence') String amountPerOccurrence,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? startDate,
    @JsonKey(name: 'rolloverSurplus') bool rolloverSurplus,
    String? notes,
  });
}

/// @nodoc
class __$$EnvelopeCreateImplCopyWithImpl<$Res>
    extends _$EnvelopeCreateCopyWithImpl<$Res, _$EnvelopeCreateImpl>
    implements _$$EnvelopeCreateImplCopyWith<$Res> {
  __$$EnvelopeCreateImplCopyWithImpl(
    _$EnvelopeCreateImpl _value,
    $Res Function(_$EnvelopeCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EnvelopeCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? kind = null,
    Object? targetAmount = null,
    Object? currency = null,
    Object? fundingAccountId = null,
    Object? dueDate = freezed,
    Object? cadence = null,
    Object? amountPerOccurrence = null,
    Object? startDate = freezed,
    Object? rolloverSurplus = null,
    Object? notes = freezed,
  }) {
    return _then(
      _$EnvelopeCreateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        kind: null == kind
            ? _value.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as String,
        targetAmount: null == targetAmount
            ? _value.targetAmount
            : targetAmount // ignore: cast_nullable_to_non_nullable
                  as String,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        fundingAccountId: null == fundingAccountId
            ? _value.fundingAccountId
            : fundingAccountId // ignore: cast_nullable_to_non_nullable
                  as String,
        dueDate: freezed == dueDate
            ? _value.dueDate
            : dueDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        cadence: null == cadence
            ? _value.cadence
            : cadence // ignore: cast_nullable_to_non_nullable
                  as String,
        amountPerOccurrence: null == amountPerOccurrence
            ? _value.amountPerOccurrence
            : amountPerOccurrence // ignore: cast_nullable_to_non_nullable
                  as String,
        startDate: freezed == startDate
            ? _value.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        rolloverSurplus: null == rolloverSurplus
            ? _value.rolloverSurplus
            : rolloverSurplus // ignore: cast_nullable_to_non_nullable
                  as bool,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EnvelopeCreateImpl implements _EnvelopeCreate {
  const _$EnvelopeCreateImpl({
    required this.name,
    required this.kind,
    @JsonKey(name: 'targetAmount') required this.targetAmount,
    required this.currency,
    @JsonKey(name: 'fundingAccountId') required this.fundingAccountId,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    required this.dueDate,
    required this.cadence,
    @JsonKey(name: 'amountPerOccurrence') required this.amountPerOccurrence,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    this.startDate,
    @JsonKey(name: 'rolloverSurplus') this.rolloverSurplus = false,
    this.notes,
  });

  factory _$EnvelopeCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$EnvelopeCreateImplFromJson(json);

  @override
  final String name;
  @override
  final String kind;
  @override
  @JsonKey(name: 'targetAmount')
  final String targetAmount;
  @override
  final String currency;
  @override
  @JsonKey(name: 'fundingAccountId')
  final String fundingAccountId;
  @override
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  final DateTime? dueDate;
  @override
  final String cadence;
  @override
  @JsonKey(name: 'amountPerOccurrence')
  final String amountPerOccurrence;
  @override
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  final DateTime? startDate;
  @override
  @JsonKey(name: 'rolloverSurplus')
  final bool rolloverSurplus;
  @override
  final String? notes;

  @override
  String toString() {
    return 'EnvelopeCreate(name: $name, kind: $kind, targetAmount: $targetAmount, currency: $currency, fundingAccountId: $fundingAccountId, dueDate: $dueDate, cadence: $cadence, amountPerOccurrence: $amountPerOccurrence, startDate: $startDate, rolloverSurplus: $rolloverSurplus, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EnvelopeCreateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.targetAmount, targetAmount) ||
                other.targetAmount == targetAmount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.fundingAccountId, fundingAccountId) ||
                other.fundingAccountId == fundingAccountId) &&
            (identical(other.dueDate, dueDate) || other.dueDate == dueDate) &&
            (identical(other.cadence, cadence) || other.cadence == cadence) &&
            (identical(other.amountPerOccurrence, amountPerOccurrence) ||
                other.amountPerOccurrence == amountPerOccurrence) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.rolloverSurplus, rolloverSurplus) ||
                other.rolloverSurplus == rolloverSurplus) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    kind,
    targetAmount,
    currency,
    fundingAccountId,
    dueDate,
    cadence,
    amountPerOccurrence,
    startDate,
    rolloverSurplus,
    notes,
  );

  /// Create a copy of EnvelopeCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EnvelopeCreateImplCopyWith<_$EnvelopeCreateImpl> get copyWith =>
      __$$EnvelopeCreateImplCopyWithImpl<_$EnvelopeCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$EnvelopeCreateImplToJson(this);
  }
}

abstract class _EnvelopeCreate implements EnvelopeCreate {
  const factory _EnvelopeCreate({
    required final String name,
    required final String kind,
    @JsonKey(name: 'targetAmount') required final String targetAmount,
    required final String currency,
    @JsonKey(name: 'fundingAccountId') required final String fundingAccountId,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    required final DateTime? dueDate,
    required final String cadence,
    @JsonKey(name: 'amountPerOccurrence')
    required final String amountPerOccurrence,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    final DateTime? startDate,
    @JsonKey(name: 'rolloverSurplus') final bool rolloverSurplus,
    final String? notes,
  }) = _$EnvelopeCreateImpl;

  factory _EnvelopeCreate.fromJson(Map<String, dynamic> json) =
      _$EnvelopeCreateImpl.fromJson;

  @override
  String get name;
  @override
  String get kind;
  @override
  @JsonKey(name: 'targetAmount')
  String get targetAmount;
  @override
  String get currency;
  @override
  @JsonKey(name: 'fundingAccountId')
  String get fundingAccountId;
  @override
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  DateTime? get dueDate;
  @override
  String get cadence;
  @override
  @JsonKey(name: 'amountPerOccurrence')
  String get amountPerOccurrence;
  @override
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  DateTime? get startDate;
  @override
  @JsonKey(name: 'rolloverSurplus')
  bool get rolloverSurplus;
  @override
  String? get notes;

  /// Create a copy of EnvelopeCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EnvelopeCreateImplCopyWith<_$EnvelopeCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

EnvelopeUpdate _$EnvelopeUpdateFromJson(Map<String, dynamic> json) {
  return _EnvelopeUpdate.fromJson(json);
}

/// @nodoc
mixin _$EnvelopeUpdate {
  String? get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'targetAmount')
  String? get targetAmount => throw _privateConstructorUsedError;
  String? get currency => throw _privateConstructorUsedError;
  @JsonKey(name: 'fundingAccountId')
  String? get fundingAccountId => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  DateTime? get dueDate => throw _privateConstructorUsedError;
  String? get cadence => throw _privateConstructorUsedError;
  @JsonKey(name: 'amountPerOccurrence')
  String? get amountPerOccurrence => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  DateTime? get startDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'rolloverSurplus')
  bool? get rolloverSurplus => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this EnvelopeUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EnvelopeUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EnvelopeUpdateCopyWith<EnvelopeUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EnvelopeUpdateCopyWith<$Res> {
  factory $EnvelopeUpdateCopyWith(
    EnvelopeUpdate value,
    $Res Function(EnvelopeUpdate) then,
  ) = _$EnvelopeUpdateCopyWithImpl<$Res, EnvelopeUpdate>;
  @useResult
  $Res call({
    String? name,
    @JsonKey(name: 'targetAmount') String? targetAmount,
    String? currency,
    @JsonKey(name: 'fundingAccountId') String? fundingAccountId,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? dueDate,
    String? cadence,
    @JsonKey(name: 'amountPerOccurrence') String? amountPerOccurrence,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? startDate,
    @JsonKey(name: 'rolloverSurplus') bool? rolloverSurplus,
    String? notes,
  });
}

/// @nodoc
class _$EnvelopeUpdateCopyWithImpl<$Res, $Val extends EnvelopeUpdate>
    implements $EnvelopeUpdateCopyWith<$Res> {
  _$EnvelopeUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EnvelopeUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? targetAmount = freezed,
    Object? currency = freezed,
    Object? fundingAccountId = freezed,
    Object? dueDate = freezed,
    Object? cadence = freezed,
    Object? amountPerOccurrence = freezed,
    Object? startDate = freezed,
    Object? rolloverSurplus = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            targetAmount: freezed == targetAmount
                ? _value.targetAmount
                : targetAmount // ignore: cast_nullable_to_non_nullable
                      as String?,
            currency: freezed == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String?,
            fundingAccountId: freezed == fundingAccountId
                ? _value.fundingAccountId
                : fundingAccountId // ignore: cast_nullable_to_non_nullable
                      as String?,
            dueDate: freezed == dueDate
                ? _value.dueDate
                : dueDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            cadence: freezed == cadence
                ? _value.cadence
                : cadence // ignore: cast_nullable_to_non_nullable
                      as String?,
            amountPerOccurrence: freezed == amountPerOccurrence
                ? _value.amountPerOccurrence
                : amountPerOccurrence // ignore: cast_nullable_to_non_nullable
                      as String?,
            startDate: freezed == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            rolloverSurplus: freezed == rolloverSurplus
                ? _value.rolloverSurplus
                : rolloverSurplus // ignore: cast_nullable_to_non_nullable
                      as bool?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$EnvelopeUpdateImplCopyWith<$Res>
    implements $EnvelopeUpdateCopyWith<$Res> {
  factory _$$EnvelopeUpdateImplCopyWith(
    _$EnvelopeUpdateImpl value,
    $Res Function(_$EnvelopeUpdateImpl) then,
  ) = __$$EnvelopeUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? name,
    @JsonKey(name: 'targetAmount') String? targetAmount,
    String? currency,
    @JsonKey(name: 'fundingAccountId') String? fundingAccountId,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? dueDate,
    String? cadence,
    @JsonKey(name: 'amountPerOccurrence') String? amountPerOccurrence,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? startDate,
    @JsonKey(name: 'rolloverSurplus') bool? rolloverSurplus,
    String? notes,
  });
}

/// @nodoc
class __$$EnvelopeUpdateImplCopyWithImpl<$Res>
    extends _$EnvelopeUpdateCopyWithImpl<$Res, _$EnvelopeUpdateImpl>
    implements _$$EnvelopeUpdateImplCopyWith<$Res> {
  __$$EnvelopeUpdateImplCopyWithImpl(
    _$EnvelopeUpdateImpl _value,
    $Res Function(_$EnvelopeUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EnvelopeUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? targetAmount = freezed,
    Object? currency = freezed,
    Object? fundingAccountId = freezed,
    Object? dueDate = freezed,
    Object? cadence = freezed,
    Object? amountPerOccurrence = freezed,
    Object? startDate = freezed,
    Object? rolloverSurplus = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _$EnvelopeUpdateImpl(
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        targetAmount: freezed == targetAmount
            ? _value.targetAmount
            : targetAmount // ignore: cast_nullable_to_non_nullable
                  as String?,
        currency: freezed == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String?,
        fundingAccountId: freezed == fundingAccountId
            ? _value.fundingAccountId
            : fundingAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        dueDate: freezed == dueDate
            ? _value.dueDate
            : dueDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        cadence: freezed == cadence
            ? _value.cadence
            : cadence // ignore: cast_nullable_to_non_nullable
                  as String?,
        amountPerOccurrence: freezed == amountPerOccurrence
            ? _value.amountPerOccurrence
            : amountPerOccurrence // ignore: cast_nullable_to_non_nullable
                  as String?,
        startDate: freezed == startDate
            ? _value.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        rolloverSurplus: freezed == rolloverSurplus
            ? _value.rolloverSurplus
            : rolloverSurplus // ignore: cast_nullable_to_non_nullable
                  as bool?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EnvelopeUpdateImpl implements _EnvelopeUpdate {
  const _$EnvelopeUpdateImpl({
    this.name,
    @JsonKey(name: 'targetAmount') this.targetAmount,
    this.currency,
    @JsonKey(name: 'fundingAccountId') this.fundingAccountId,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    this.dueDate,
    this.cadence,
    @JsonKey(name: 'amountPerOccurrence') this.amountPerOccurrence,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    this.startDate,
    @JsonKey(name: 'rolloverSurplus') this.rolloverSurplus,
    this.notes,
  });

  factory _$EnvelopeUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$EnvelopeUpdateImplFromJson(json);

  @override
  final String? name;
  @override
  @JsonKey(name: 'targetAmount')
  final String? targetAmount;
  @override
  final String? currency;
  @override
  @JsonKey(name: 'fundingAccountId')
  final String? fundingAccountId;
  @override
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  final DateTime? dueDate;
  @override
  final String? cadence;
  @override
  @JsonKey(name: 'amountPerOccurrence')
  final String? amountPerOccurrence;
  @override
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  final DateTime? startDate;
  @override
  @JsonKey(name: 'rolloverSurplus')
  final bool? rolloverSurplus;
  @override
  final String? notes;

  @override
  String toString() {
    return 'EnvelopeUpdate(name: $name, targetAmount: $targetAmount, currency: $currency, fundingAccountId: $fundingAccountId, dueDate: $dueDate, cadence: $cadence, amountPerOccurrence: $amountPerOccurrence, startDate: $startDate, rolloverSurplus: $rolloverSurplus, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EnvelopeUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.targetAmount, targetAmount) ||
                other.targetAmount == targetAmount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.fundingAccountId, fundingAccountId) ||
                other.fundingAccountId == fundingAccountId) &&
            (identical(other.dueDate, dueDate) || other.dueDate == dueDate) &&
            (identical(other.cadence, cadence) || other.cadence == cadence) &&
            (identical(other.amountPerOccurrence, amountPerOccurrence) ||
                other.amountPerOccurrence == amountPerOccurrence) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.rolloverSurplus, rolloverSurplus) ||
                other.rolloverSurplus == rolloverSurplus) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    targetAmount,
    currency,
    fundingAccountId,
    dueDate,
    cadence,
    amountPerOccurrence,
    startDate,
    rolloverSurplus,
    notes,
  );

  /// Create a copy of EnvelopeUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EnvelopeUpdateImplCopyWith<_$EnvelopeUpdateImpl> get copyWith =>
      __$$EnvelopeUpdateImplCopyWithImpl<_$EnvelopeUpdateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$EnvelopeUpdateImplToJson(this);
  }
}

abstract class _EnvelopeUpdate implements EnvelopeUpdate {
  const factory _EnvelopeUpdate({
    final String? name,
    @JsonKey(name: 'targetAmount') final String? targetAmount,
    final String? currency,
    @JsonKey(name: 'fundingAccountId') final String? fundingAccountId,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    final DateTime? dueDate,
    final String? cadence,
    @JsonKey(name: 'amountPerOccurrence') final String? amountPerOccurrence,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    final DateTime? startDate,
    @JsonKey(name: 'rolloverSurplus') final bool? rolloverSurplus,
    final String? notes,
  }) = _$EnvelopeUpdateImpl;

  factory _EnvelopeUpdate.fromJson(Map<String, dynamic> json) =
      _$EnvelopeUpdateImpl.fromJson;

  @override
  String? get name;
  @override
  @JsonKey(name: 'targetAmount')
  String? get targetAmount;
  @override
  String? get currency;
  @override
  @JsonKey(name: 'fundingAccountId')
  String? get fundingAccountId;
  @override
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  DateTime? get dueDate;
  @override
  String? get cadence;
  @override
  @JsonKey(name: 'amountPerOccurrence')
  String? get amountPerOccurrence;
  @override
  @JsonKey(
    fromJson: _nullableDateOnlyFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  DateTime? get startDate;
  @override
  @JsonKey(name: 'rolloverSurplus')
  bool? get rolloverSurplus;
  @override
  String? get notes;

  /// Create a copy of EnvelopeUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EnvelopeUpdateImplCopyWith<_$EnvelopeUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

EnvelopeForecastOutV2 _$EnvelopeForecastOutV2FromJson(
  Map<String, dynamic> json,
) {
  return _EnvelopeForecastOutV2.fromJson(json);
}

/// @nodoc
mixin _$EnvelopeForecastOutV2 {
  @JsonKey(name: 'envelopeId')
  String get envelopeId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get projectionDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'projectedBalance')
  String get projectedBalance => throw _privateConstructorUsedError;
  @JsonKey(name: 'projectedStatus')
  String get projectedStatus => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get computedAt => throw _privateConstructorUsedError;

  /// Serializes this EnvelopeForecastOutV2 to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EnvelopeForecastOutV2
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EnvelopeForecastOutV2CopyWith<EnvelopeForecastOutV2> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EnvelopeForecastOutV2CopyWith<$Res> {
  factory $EnvelopeForecastOutV2CopyWith(
    EnvelopeForecastOutV2 value,
    $Res Function(EnvelopeForecastOutV2) then,
  ) = _$EnvelopeForecastOutV2CopyWithImpl<$Res, EnvelopeForecastOutV2>;
  @useResult
  $Res call({
    @JsonKey(name: 'envelopeId') String envelopeId,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? projectionDate,
    @JsonKey(name: 'projectedBalance') String projectedBalance,
    @JsonKey(name: 'projectedStatus') String projectedStatus,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? computedAt,
  });
}

/// @nodoc
class _$EnvelopeForecastOutV2CopyWithImpl<
  $Res,
  $Val extends EnvelopeForecastOutV2
>
    implements $EnvelopeForecastOutV2CopyWith<$Res> {
  _$EnvelopeForecastOutV2CopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EnvelopeForecastOutV2
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? envelopeId = null,
    Object? projectionDate = freezed,
    Object? projectedBalance = null,
    Object? projectedStatus = null,
    Object? computedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            envelopeId: null == envelopeId
                ? _value.envelopeId
                : envelopeId // ignore: cast_nullable_to_non_nullable
                      as String,
            projectionDate: freezed == projectionDate
                ? _value.projectionDate
                : projectionDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            projectedBalance: null == projectedBalance
                ? _value.projectedBalance
                : projectedBalance // ignore: cast_nullable_to_non_nullable
                      as String,
            projectedStatus: null == projectedStatus
                ? _value.projectedStatus
                : projectedStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            computedAt: freezed == computedAt
                ? _value.computedAt
                : computedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$EnvelopeForecastOutV2ImplCopyWith<$Res>
    implements $EnvelopeForecastOutV2CopyWith<$Res> {
  factory _$$EnvelopeForecastOutV2ImplCopyWith(
    _$EnvelopeForecastOutV2Impl value,
    $Res Function(_$EnvelopeForecastOutV2Impl) then,
  ) = __$$EnvelopeForecastOutV2ImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'envelopeId') String envelopeId,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? projectionDate,
    @JsonKey(name: 'projectedBalance') String projectedBalance,
    @JsonKey(name: 'projectedStatus') String projectedStatus,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? computedAt,
  });
}

/// @nodoc
class __$$EnvelopeForecastOutV2ImplCopyWithImpl<$Res>
    extends
        _$EnvelopeForecastOutV2CopyWithImpl<$Res, _$EnvelopeForecastOutV2Impl>
    implements _$$EnvelopeForecastOutV2ImplCopyWith<$Res> {
  __$$EnvelopeForecastOutV2ImplCopyWithImpl(
    _$EnvelopeForecastOutV2Impl _value,
    $Res Function(_$EnvelopeForecastOutV2Impl) _then,
  ) : super(_value, _then);

  /// Create a copy of EnvelopeForecastOutV2
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? envelopeId = null,
    Object? projectionDate = freezed,
    Object? projectedBalance = null,
    Object? projectedStatus = null,
    Object? computedAt = freezed,
  }) {
    return _then(
      _$EnvelopeForecastOutV2Impl(
        envelopeId: null == envelopeId
            ? _value.envelopeId
            : envelopeId // ignore: cast_nullable_to_non_nullable
                  as String,
        projectionDate: freezed == projectionDate
            ? _value.projectionDate
            : projectionDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        projectedBalance: null == projectedBalance
            ? _value.projectedBalance
            : projectedBalance // ignore: cast_nullable_to_non_nullable
                  as String,
        projectedStatus: null == projectedStatus
            ? _value.projectedStatus
            : projectedStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        computedAt: freezed == computedAt
            ? _value.computedAt
            : computedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EnvelopeForecastOutV2Impl implements _EnvelopeForecastOutV2 {
  const _$EnvelopeForecastOutV2Impl({
    @JsonKey(name: 'envelopeId') required this.envelopeId,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    this.projectionDate,
    @JsonKey(name: 'projectedBalance') this.projectedBalance = '0',
    @JsonKey(name: 'projectedStatus') this.projectedStatus = 'on_track',
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.computedAt,
  });

  factory _$EnvelopeForecastOutV2Impl.fromJson(Map<String, dynamic> json) =>
      _$$EnvelopeForecastOutV2ImplFromJson(json);

  @override
  @JsonKey(name: 'envelopeId')
  final String envelopeId;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  final DateTime? projectionDate;
  @override
  @JsonKey(name: 'projectedBalance')
  final String projectedBalance;
  @override
  @JsonKey(name: 'projectedStatus')
  final String projectedStatus;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? computedAt;

  @override
  String toString() {
    return 'EnvelopeForecastOutV2(envelopeId: $envelopeId, projectionDate: $projectionDate, projectedBalance: $projectedBalance, projectedStatus: $projectedStatus, computedAt: $computedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EnvelopeForecastOutV2Impl &&
            (identical(other.envelopeId, envelopeId) ||
                other.envelopeId == envelopeId) &&
            (identical(other.projectionDate, projectionDate) ||
                other.projectionDate == projectionDate) &&
            (identical(other.projectedBalance, projectedBalance) ||
                other.projectedBalance == projectedBalance) &&
            (identical(other.projectedStatus, projectedStatus) ||
                other.projectedStatus == projectedStatus) &&
            (identical(other.computedAt, computedAt) ||
                other.computedAt == computedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    envelopeId,
    projectionDate,
    projectedBalance,
    projectedStatus,
    computedAt,
  );

  /// Create a copy of EnvelopeForecastOutV2
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EnvelopeForecastOutV2ImplCopyWith<_$EnvelopeForecastOutV2Impl>
  get copyWith =>
      __$$EnvelopeForecastOutV2ImplCopyWithImpl<_$EnvelopeForecastOutV2Impl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$EnvelopeForecastOutV2ImplToJson(this);
  }
}

abstract class _EnvelopeForecastOutV2 implements EnvelopeForecastOutV2 {
  const factory _EnvelopeForecastOutV2({
    @JsonKey(name: 'envelopeId') required final String envelopeId,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    final DateTime? projectionDate,
    @JsonKey(name: 'projectedBalance') final String projectedBalance,
    @JsonKey(name: 'projectedStatus') final String projectedStatus,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? computedAt,
  }) = _$EnvelopeForecastOutV2Impl;

  factory _EnvelopeForecastOutV2.fromJson(Map<String, dynamic> json) =
      _$EnvelopeForecastOutV2Impl.fromJson;

  @override
  @JsonKey(name: 'envelopeId')
  String get envelopeId;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get projectionDate;
  @override
  @JsonKey(name: 'projectedBalance')
  String get projectedBalance;
  @override
  @JsonKey(name: 'projectedStatus')
  String get projectedStatus;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get computedAt;

  /// Create a copy of EnvelopeForecastOutV2
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EnvelopeForecastOutV2ImplCopyWith<_$EnvelopeForecastOutV2Impl>
  get copyWith => throw _privateConstructorUsedError;
}

FundingEventOutV2 _$FundingEventOutV2FromJson(Map<String, dynamic> json) {
  return _FundingEventOutV2.fromJson(json);
}

/// @nodoc
mixin _$FundingEventOutV2 {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'envelopeId')
  String get envelopeId => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduleId')
  String? get scheduleId => throw _privateConstructorUsedError;
  @JsonKey(name: 'accountId')
  String get accountId => throw _privateConstructorUsedError;
  String get amount => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get occurredAt => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'allocationTxId')
  String? get allocationTxId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this FundingEventOutV2 to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FundingEventOutV2
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FundingEventOutV2CopyWith<FundingEventOutV2> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FundingEventOutV2CopyWith<$Res> {
  factory $FundingEventOutV2CopyWith(
    FundingEventOutV2 value,
    $Res Function(FundingEventOutV2) then,
  ) = _$FundingEventOutV2CopyWithImpl<$Res, FundingEventOutV2>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'envelopeId') String envelopeId,
    @JsonKey(name: 'scheduleId') String? scheduleId,
    @JsonKey(name: 'accountId') String accountId,
    String amount,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? occurredAt,
    String status,
    @JsonKey(name: 'allocationTxId') String? allocationTxId,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
  });
}

/// @nodoc
class _$FundingEventOutV2CopyWithImpl<$Res, $Val extends FundingEventOutV2>
    implements $FundingEventOutV2CopyWith<$Res> {
  _$FundingEventOutV2CopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FundingEventOutV2
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? envelopeId = null,
    Object? scheduleId = freezed,
    Object? accountId = null,
    Object? amount = null,
    Object? occurredAt = freezed,
    Object? status = null,
    Object? allocationTxId = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            envelopeId: null == envelopeId
                ? _value.envelopeId
                : envelopeId // ignore: cast_nullable_to_non_nullable
                      as String,
            scheduleId: freezed == scheduleId
                ? _value.scheduleId
                : scheduleId // ignore: cast_nullable_to_non_nullable
                      as String?,
            accountId: null == accountId
                ? _value.accountId
                : accountId // ignore: cast_nullable_to_non_nullable
                      as String,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as String,
            occurredAt: freezed == occurredAt
                ? _value.occurredAt
                : occurredAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            allocationTxId: freezed == allocationTxId
                ? _value.allocationTxId
                : allocationTxId // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FundingEventOutV2ImplCopyWith<$Res>
    implements $FundingEventOutV2CopyWith<$Res> {
  factory _$$FundingEventOutV2ImplCopyWith(
    _$FundingEventOutV2Impl value,
    $Res Function(_$FundingEventOutV2Impl) then,
  ) = __$$FundingEventOutV2ImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'envelopeId') String envelopeId,
    @JsonKey(name: 'scheduleId') String? scheduleId,
    @JsonKey(name: 'accountId') String accountId,
    String amount,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? occurredAt,
    String status,
    @JsonKey(name: 'allocationTxId') String? allocationTxId,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
  });
}

/// @nodoc
class __$$FundingEventOutV2ImplCopyWithImpl<$Res>
    extends _$FundingEventOutV2CopyWithImpl<$Res, _$FundingEventOutV2Impl>
    implements _$$FundingEventOutV2ImplCopyWith<$Res> {
  __$$FundingEventOutV2ImplCopyWithImpl(
    _$FundingEventOutV2Impl _value,
    $Res Function(_$FundingEventOutV2Impl) _then,
  ) : super(_value, _then);

  /// Create a copy of FundingEventOutV2
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? envelopeId = null,
    Object? scheduleId = freezed,
    Object? accountId = null,
    Object? amount = null,
    Object? occurredAt = freezed,
    Object? status = null,
    Object? allocationTxId = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$FundingEventOutV2Impl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        envelopeId: null == envelopeId
            ? _value.envelopeId
            : envelopeId // ignore: cast_nullable_to_non_nullable
                  as String,
        scheduleId: freezed == scheduleId
            ? _value.scheduleId
            : scheduleId // ignore: cast_nullable_to_non_nullable
                  as String?,
        accountId: null == accountId
            ? _value.accountId
            : accountId // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as String,
        occurredAt: freezed == occurredAt
            ? _value.occurredAt
            : occurredAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        allocationTxId: freezed == allocationTxId
            ? _value.allocationTxId
            : allocationTxId // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FundingEventOutV2Impl implements _FundingEventOutV2 {
  const _$FundingEventOutV2Impl({
    required this.id,
    @JsonKey(name: 'envelopeId') this.envelopeId = '',
    @JsonKey(name: 'scheduleId') this.scheduleId,
    @JsonKey(name: 'accountId') this.accountId = '',
    this.amount = '0',
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.occurredAt,
    this.status = 'applied',
    @JsonKey(name: 'allocationTxId') this.allocationTxId,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
  });

  factory _$FundingEventOutV2Impl.fromJson(Map<String, dynamic> json) =>
      _$$FundingEventOutV2ImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'envelopeId')
  final String envelopeId;
  @override
  @JsonKey(name: 'scheduleId')
  final String? scheduleId;
  @override
  @JsonKey(name: 'accountId')
  final String accountId;
  @override
  @JsonKey()
  final String amount;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? occurredAt;
  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey(name: 'allocationTxId')
  final String? allocationTxId;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;

  @override
  String toString() {
    return 'FundingEventOutV2(id: $id, envelopeId: $envelopeId, scheduleId: $scheduleId, accountId: $accountId, amount: $amount, occurredAt: $occurredAt, status: $status, allocationTxId: $allocationTxId, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FundingEventOutV2Impl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.envelopeId, envelopeId) ||
                other.envelopeId == envelopeId) &&
            (identical(other.scheduleId, scheduleId) ||
                other.scheduleId == scheduleId) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.occurredAt, occurredAt) ||
                other.occurredAt == occurredAt) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.allocationTxId, allocationTxId) ||
                other.allocationTxId == allocationTxId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    envelopeId,
    scheduleId,
    accountId,
    amount,
    occurredAt,
    status,
    allocationTxId,
    createdAt,
  );

  /// Create a copy of FundingEventOutV2
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FundingEventOutV2ImplCopyWith<_$FundingEventOutV2Impl> get copyWith =>
      __$$FundingEventOutV2ImplCopyWithImpl<_$FundingEventOutV2Impl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FundingEventOutV2ImplToJson(this);
  }
}

abstract class _FundingEventOutV2 implements FundingEventOutV2 {
  const factory _FundingEventOutV2({
    required final String id,
    @JsonKey(name: 'envelopeId') final String envelopeId,
    @JsonKey(name: 'scheduleId') final String? scheduleId,
    @JsonKey(name: 'accountId') final String accountId,
    final String amount,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? occurredAt,
    final String status,
    @JsonKey(name: 'allocationTxId') final String? allocationTxId,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
  }) = _$FundingEventOutV2Impl;

  factory _FundingEventOutV2.fromJson(Map<String, dynamic> json) =
      _$FundingEventOutV2Impl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'envelopeId')
  String get envelopeId;
  @override
  @JsonKey(name: 'scheduleId')
  String? get scheduleId;
  @override
  @JsonKey(name: 'accountId')
  String get accountId;
  @override
  String get amount;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get occurredAt;
  @override
  String get status;
  @override
  @JsonKey(name: 'allocationTxId')
  String? get allocationTxId;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;

  /// Create a copy of FundingEventOutV2
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FundingEventOutV2ImplCopyWith<_$FundingEventOutV2Impl> get copyWith =>
      throw _privateConstructorUsedError;
}
