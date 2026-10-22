// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'migration_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$ImportSummary {
  int get imported => throw _privateConstructorUsedError;
  int get skipped => throw _privateConstructorUsedError;
  List<String> get errors => throw _privateConstructorUsedError;

  /// Create a copy of ImportSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ImportSummaryCopyWith<ImportSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ImportSummaryCopyWith<$Res> {
  factory $ImportSummaryCopyWith(
    ImportSummary value,
    $Res Function(ImportSummary) then,
  ) = _$ImportSummaryCopyWithImpl<$Res, ImportSummary>;
  @useResult
  $Res call({int imported, int skipped, List<String> errors});
}

/// @nodoc
class _$ImportSummaryCopyWithImpl<$Res, $Val extends ImportSummary>
    implements $ImportSummaryCopyWith<$Res> {
  _$ImportSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ImportSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? imported = null,
    Object? skipped = null,
    Object? errors = null,
  }) {
    return _then(
      _value.copyWith(
            imported: null == imported
                ? _value.imported
                : imported // ignore: cast_nullable_to_non_nullable
                      as int,
            skipped: null == skipped
                ? _value.skipped
                : skipped // ignore: cast_nullable_to_non_nullable
                      as int,
            errors: null == errors
                ? _value.errors
                : errors // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ImportSummaryImplCopyWith<$Res>
    implements $ImportSummaryCopyWith<$Res> {
  factory _$$ImportSummaryImplCopyWith(
    _$ImportSummaryImpl value,
    $Res Function(_$ImportSummaryImpl) then,
  ) = __$$ImportSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int imported, int skipped, List<String> errors});
}

/// @nodoc
class __$$ImportSummaryImplCopyWithImpl<$Res>
    extends _$ImportSummaryCopyWithImpl<$Res, _$ImportSummaryImpl>
    implements _$$ImportSummaryImplCopyWith<$Res> {
  __$$ImportSummaryImplCopyWithImpl(
    _$ImportSummaryImpl _value,
    $Res Function(_$ImportSummaryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ImportSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? imported = null,
    Object? skipped = null,
    Object? errors = null,
  }) {
    return _then(
      _$ImportSummaryImpl(
        imported: null == imported
            ? _value.imported
            : imported // ignore: cast_nullable_to_non_nullable
                  as int,
        skipped: null == skipped
            ? _value.skipped
            : skipped // ignore: cast_nullable_to_non_nullable
                  as int,
        errors: null == errors
            ? _value._errors
            : errors // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc

class _$ImportSummaryImpl extends _ImportSummary {
  const _$ImportSummaryImpl({
    this.imported = 0,
    this.skipped = 0,
    final List<String> errors = const <String>[],
  }) : _errors = errors,
       super._();

  @override
  @JsonKey()
  final int imported;
  @override
  @JsonKey()
  final int skipped;
  final List<String> _errors;
  @override
  @JsonKey()
  List<String> get errors {
    if (_errors is EqualUnmodifiableListView) return _errors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_errors);
  }

  @override
  String toString() {
    return 'ImportSummary(imported: $imported, skipped: $skipped, errors: $errors)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ImportSummaryImpl &&
            (identical(other.imported, imported) ||
                other.imported == imported) &&
            (identical(other.skipped, skipped) || other.skipped == skipped) &&
            const DeepCollectionEquality().equals(other._errors, _errors));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    imported,
    skipped,
    const DeepCollectionEquality().hash(_errors),
  );

  /// Create a copy of ImportSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ImportSummaryImplCopyWith<_$ImportSummaryImpl> get copyWith =>
      __$$ImportSummaryImplCopyWithImpl<_$ImportSummaryImpl>(this, _$identity);
}

abstract class _ImportSummary extends ImportSummary {
  const factory _ImportSummary({
    final int imported,
    final int skipped,
    final List<String> errors,
  }) = _$ImportSummaryImpl;
  const _ImportSummary._() : super._();

  @override
  int get imported;
  @override
  int get skipped;
  @override
  List<String> get errors;

  /// Create a copy of ImportSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ImportSummaryImplCopyWith<_$ImportSummaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$ItemsImportResult {
  int get count => throw _privateConstructorUsedError;
  Map<String, String> get refs => throw _privateConstructorUsedError;

  /// Create a copy of ItemsImportResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ItemsImportResultCopyWith<ItemsImportResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ItemsImportResultCopyWith<$Res> {
  factory $ItemsImportResultCopyWith(
    ItemsImportResult value,
    $Res Function(ItemsImportResult) then,
  ) = _$ItemsImportResultCopyWithImpl<$Res, ItemsImportResult>;
  @useResult
  $Res call({int count, Map<String, String> refs});
}

/// @nodoc
class _$ItemsImportResultCopyWithImpl<$Res, $Val extends ItemsImportResult>
    implements $ItemsImportResultCopyWith<$Res> {
  _$ItemsImportResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ItemsImportResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? count = null, Object? refs = null}) {
    return _then(
      _value.copyWith(
            count: null == count
                ? _value.count
                : count // ignore: cast_nullable_to_non_nullable
                      as int,
            refs: null == refs
                ? _value.refs
                : refs // ignore: cast_nullable_to_non_nullable
                      as Map<String, String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ItemsImportResultImplCopyWith<$Res>
    implements $ItemsImportResultCopyWith<$Res> {
  factory _$$ItemsImportResultImplCopyWith(
    _$ItemsImportResultImpl value,
    $Res Function(_$ItemsImportResultImpl) then,
  ) = __$$ItemsImportResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int count, Map<String, String> refs});
}

/// @nodoc
class __$$ItemsImportResultImplCopyWithImpl<$Res>
    extends _$ItemsImportResultCopyWithImpl<$Res, _$ItemsImportResultImpl>
    implements _$$ItemsImportResultImplCopyWith<$Res> {
  __$$ItemsImportResultImplCopyWithImpl(
    _$ItemsImportResultImpl _value,
    $Res Function(_$ItemsImportResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ItemsImportResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? count = null, Object? refs = null}) {
    return _then(
      _$ItemsImportResultImpl(
        count: null == count
            ? _value.count
            : count // ignore: cast_nullable_to_non_nullable
                  as int,
        refs: null == refs
            ? _value._refs
            : refs // ignore: cast_nullable_to_non_nullable
                  as Map<String, String>,
      ),
    );
  }
}

/// @nodoc

class _$ItemsImportResultImpl implements _ItemsImportResult {
  const _$ItemsImportResultImpl({
    this.count = 0,
    final Map<String, String> refs = const <String, String>{},
  }) : _refs = refs;

  @override
  @JsonKey()
  final int count;
  final Map<String, String> _refs;
  @override
  @JsonKey()
  Map<String, String> get refs {
    if (_refs is EqualUnmodifiableMapView) return _refs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_refs);
  }

  @override
  String toString() {
    return 'ItemsImportResult(count: $count, refs: $refs)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ItemsImportResultImpl &&
            (identical(other.count, count) || other.count == count) &&
            const DeepCollectionEquality().equals(other._refs, _refs));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    count,
    const DeepCollectionEquality().hash(_refs),
  );

  /// Create a copy of ItemsImportResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ItemsImportResultImplCopyWith<_$ItemsImportResultImpl> get copyWith =>
      __$$ItemsImportResultImplCopyWithImpl<_$ItemsImportResultImpl>(
        this,
        _$identity,
      );
}

abstract class _ItemsImportResult implements ItemsImportResult {
  const factory _ItemsImportResult({
    final int count,
    final Map<String, String> refs,
  }) = _$ItemsImportResultImpl;

  @override
  int get count;
  @override
  Map<String, String> get refs;

  /// Create a copy of ItemsImportResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ItemsImportResultImplCopyWith<_$ItemsImportResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$AttachmentFailure {
  String get itemName => throw _privateConstructorUsedError;
  String get fileName => throw _privateConstructorUsedError;
  String get reason => throw _privateConstructorUsedError;

  /// Create a copy of AttachmentFailure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AttachmentFailureCopyWith<AttachmentFailure> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AttachmentFailureCopyWith<$Res> {
  factory $AttachmentFailureCopyWith(
    AttachmentFailure value,
    $Res Function(AttachmentFailure) then,
  ) = _$AttachmentFailureCopyWithImpl<$Res, AttachmentFailure>;
  @useResult
  $Res call({String itemName, String fileName, String reason});
}

/// @nodoc
class _$AttachmentFailureCopyWithImpl<$Res, $Val extends AttachmentFailure>
    implements $AttachmentFailureCopyWith<$Res> {
  _$AttachmentFailureCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AttachmentFailure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemName = null,
    Object? fileName = null,
    Object? reason = null,
  }) {
    return _then(
      _value.copyWith(
            itemName: null == itemName
                ? _value.itemName
                : itemName // ignore: cast_nullable_to_non_nullable
                      as String,
            fileName: null == fileName
                ? _value.fileName
                : fileName // ignore: cast_nullable_to_non_nullable
                      as String,
            reason: null == reason
                ? _value.reason
                : reason // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AttachmentFailureImplCopyWith<$Res>
    implements $AttachmentFailureCopyWith<$Res> {
  factory _$$AttachmentFailureImplCopyWith(
    _$AttachmentFailureImpl value,
    $Res Function(_$AttachmentFailureImpl) then,
  ) = __$$AttachmentFailureImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String itemName, String fileName, String reason});
}

/// @nodoc
class __$$AttachmentFailureImplCopyWithImpl<$Res>
    extends _$AttachmentFailureCopyWithImpl<$Res, _$AttachmentFailureImpl>
    implements _$$AttachmentFailureImplCopyWith<$Res> {
  __$$AttachmentFailureImplCopyWithImpl(
    _$AttachmentFailureImpl _value,
    $Res Function(_$AttachmentFailureImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AttachmentFailure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemName = null,
    Object? fileName = null,
    Object? reason = null,
  }) {
    return _then(
      _$AttachmentFailureImpl(
        itemName: null == itemName
            ? _value.itemName
            : itemName // ignore: cast_nullable_to_non_nullable
                  as String,
        fileName: null == fileName
            ? _value.fileName
            : fileName // ignore: cast_nullable_to_non_nullable
                  as String,
        reason: null == reason
            ? _value.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$AttachmentFailureImpl implements _AttachmentFailure {
  const _$AttachmentFailureImpl({
    required this.itemName,
    required this.fileName,
    required this.reason,
  });

  @override
  final String itemName;
  @override
  final String fileName;
  @override
  final String reason;

  @override
  String toString() {
    return 'AttachmentFailure(itemName: $itemName, fileName: $fileName, reason: $reason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AttachmentFailureImpl &&
            (identical(other.itemName, itemName) ||
                other.itemName == itemName) &&
            (identical(other.fileName, fileName) ||
                other.fileName == fileName) &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @override
  int get hashCode => Object.hash(runtimeType, itemName, fileName, reason);

  /// Create a copy of AttachmentFailure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AttachmentFailureImplCopyWith<_$AttachmentFailureImpl> get copyWith =>
      __$$AttachmentFailureImplCopyWithImpl<_$AttachmentFailureImpl>(
        this,
        _$identity,
      );
}

abstract class _AttachmentFailure implements AttachmentFailure {
  const factory _AttachmentFailure({
    required final String itemName,
    required final String fileName,
    required final String reason,
  }) = _$AttachmentFailureImpl;

  @override
  String get itemName;
  @override
  String get fileName;
  @override
  String get reason;

  /// Create a copy of AttachmentFailure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AttachmentFailureImplCopyWith<_$AttachmentFailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$HomeboxImportState {
  MigrationPhase get phase => throw _privateConstructorUsedError;

  /// Item details read from the server so far / in total.
  int get fetched => throw _privateConstructorUsedError;
  int get fetchTotal => throw _privateConstructorUsedError;

  /// Item being read or whose files are being copied.
  String get currentItem => throw _privateConstructorUsedError;
  int get importedItems => throw _privateConstructorUsedError;
  int get skippedItems => throw _privateConstructorUsedError;
  int get filesDone => throw _privateConstructorUsedError;
  int get filesTotal => throw _privateConstructorUsedError;

  /// The server returned no `refs` (not updated yet), so files were skipped.
  bool get filesUnavailable => throw _privateConstructorUsedError;
  List<AttachmentFailure> get failures => throw _privateConstructorUsedError;
  MigrationError? get error => throw _privateConstructorUsedError;
  String? get errorDetail => throw _privateConstructorUsedError;

  /// Create a copy of HomeboxImportState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HomeboxImportStateCopyWith<HomeboxImportState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomeboxImportStateCopyWith<$Res> {
  factory $HomeboxImportStateCopyWith(
    HomeboxImportState value,
    $Res Function(HomeboxImportState) then,
  ) = _$HomeboxImportStateCopyWithImpl<$Res, HomeboxImportState>;
  @useResult
  $Res call({
    MigrationPhase phase,
    int fetched,
    int fetchTotal,
    String currentItem,
    int importedItems,
    int skippedItems,
    int filesDone,
    int filesTotal,
    bool filesUnavailable,
    List<AttachmentFailure> failures,
    MigrationError? error,
    String? errorDetail,
  });
}

/// @nodoc
class _$HomeboxImportStateCopyWithImpl<$Res, $Val extends HomeboxImportState>
    implements $HomeboxImportStateCopyWith<$Res> {
  _$HomeboxImportStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HomeboxImportState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phase = null,
    Object? fetched = null,
    Object? fetchTotal = null,
    Object? currentItem = null,
    Object? importedItems = null,
    Object? skippedItems = null,
    Object? filesDone = null,
    Object? filesTotal = null,
    Object? filesUnavailable = null,
    Object? failures = null,
    Object? error = freezed,
    Object? errorDetail = freezed,
  }) {
    return _then(
      _value.copyWith(
            phase: null == phase
                ? _value.phase
                : phase // ignore: cast_nullable_to_non_nullable
                      as MigrationPhase,
            fetched: null == fetched
                ? _value.fetched
                : fetched // ignore: cast_nullable_to_non_nullable
                      as int,
            fetchTotal: null == fetchTotal
                ? _value.fetchTotal
                : fetchTotal // ignore: cast_nullable_to_non_nullable
                      as int,
            currentItem: null == currentItem
                ? _value.currentItem
                : currentItem // ignore: cast_nullable_to_non_nullable
                      as String,
            importedItems: null == importedItems
                ? _value.importedItems
                : importedItems // ignore: cast_nullable_to_non_nullable
                      as int,
            skippedItems: null == skippedItems
                ? _value.skippedItems
                : skippedItems // ignore: cast_nullable_to_non_nullable
                      as int,
            filesDone: null == filesDone
                ? _value.filesDone
                : filesDone // ignore: cast_nullable_to_non_nullable
                      as int,
            filesTotal: null == filesTotal
                ? _value.filesTotal
                : filesTotal // ignore: cast_nullable_to_non_nullable
                      as int,
            filesUnavailable: null == filesUnavailable
                ? _value.filesUnavailable
                : filesUnavailable // ignore: cast_nullable_to_non_nullable
                      as bool,
            failures: null == failures
                ? _value.failures
                : failures // ignore: cast_nullable_to_non_nullable
                      as List<AttachmentFailure>,
            error: freezed == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as MigrationError?,
            errorDetail: freezed == errorDetail
                ? _value.errorDetail
                : errorDetail // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$HomeboxImportStateImplCopyWith<$Res>
    implements $HomeboxImportStateCopyWith<$Res> {
  factory _$$HomeboxImportStateImplCopyWith(
    _$HomeboxImportStateImpl value,
    $Res Function(_$HomeboxImportStateImpl) then,
  ) = __$$HomeboxImportStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    MigrationPhase phase,
    int fetched,
    int fetchTotal,
    String currentItem,
    int importedItems,
    int skippedItems,
    int filesDone,
    int filesTotal,
    bool filesUnavailable,
    List<AttachmentFailure> failures,
    MigrationError? error,
    String? errorDetail,
  });
}

/// @nodoc
class __$$HomeboxImportStateImplCopyWithImpl<$Res>
    extends _$HomeboxImportStateCopyWithImpl<$Res, _$HomeboxImportStateImpl>
    implements _$$HomeboxImportStateImplCopyWith<$Res> {
  __$$HomeboxImportStateImplCopyWithImpl(
    _$HomeboxImportStateImpl _value,
    $Res Function(_$HomeboxImportStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HomeboxImportState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phase = null,
    Object? fetched = null,
    Object? fetchTotal = null,
    Object? currentItem = null,
    Object? importedItems = null,
    Object? skippedItems = null,
    Object? filesDone = null,
    Object? filesTotal = null,
    Object? filesUnavailable = null,
    Object? failures = null,
    Object? error = freezed,
    Object? errorDetail = freezed,
  }) {
    return _then(
      _$HomeboxImportStateImpl(
        phase: null == phase
            ? _value.phase
            : phase // ignore: cast_nullable_to_non_nullable
                  as MigrationPhase,
        fetched: null == fetched
            ? _value.fetched
            : fetched // ignore: cast_nullable_to_non_nullable
                  as int,
        fetchTotal: null == fetchTotal
            ? _value.fetchTotal
            : fetchTotal // ignore: cast_nullable_to_non_nullable
                  as int,
        currentItem: null == currentItem
            ? _value.currentItem
            : currentItem // ignore: cast_nullable_to_non_nullable
                  as String,
        importedItems: null == importedItems
            ? _value.importedItems
            : importedItems // ignore: cast_nullable_to_non_nullable
                  as int,
        skippedItems: null == skippedItems
            ? _value.skippedItems
            : skippedItems // ignore: cast_nullable_to_non_nullable
                  as int,
        filesDone: null == filesDone
            ? _value.filesDone
            : filesDone // ignore: cast_nullable_to_non_nullable
                  as int,
        filesTotal: null == filesTotal
            ? _value.filesTotal
            : filesTotal // ignore: cast_nullable_to_non_nullable
                  as int,
        filesUnavailable: null == filesUnavailable
            ? _value.filesUnavailable
            : filesUnavailable // ignore: cast_nullable_to_non_nullable
                  as bool,
        failures: null == failures
            ? _value._failures
            : failures // ignore: cast_nullable_to_non_nullable
                  as List<AttachmentFailure>,
        error: freezed == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as MigrationError?,
        errorDetail: freezed == errorDetail
            ? _value.errorDetail
            : errorDetail // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$HomeboxImportStateImpl implements _HomeboxImportState {
  const _$HomeboxImportStateImpl({
    this.phase = MigrationPhase.idle,
    this.fetched = 0,
    this.fetchTotal = 0,
    this.currentItem = '',
    this.importedItems = 0,
    this.skippedItems = 0,
    this.filesDone = 0,
    this.filesTotal = 0,
    this.filesUnavailable = false,
    final List<AttachmentFailure> failures = const <AttachmentFailure>[],
    this.error,
    this.errorDetail,
  }) : _failures = failures;

  @override
  @JsonKey()
  final MigrationPhase phase;

  /// Item details read from the server so far / in total.
  @override
  @JsonKey()
  final int fetched;
  @override
  @JsonKey()
  final int fetchTotal;

  /// Item being read or whose files are being copied.
  @override
  @JsonKey()
  final String currentItem;
  @override
  @JsonKey()
  final int importedItems;
  @override
  @JsonKey()
  final int skippedItems;
  @override
  @JsonKey()
  final int filesDone;
  @override
  @JsonKey()
  final int filesTotal;

  /// The server returned no `refs` (not updated yet), so files were skipped.
  @override
  @JsonKey()
  final bool filesUnavailable;
  final List<AttachmentFailure> _failures;
  @override
  @JsonKey()
  List<AttachmentFailure> get failures {
    if (_failures is EqualUnmodifiableListView) return _failures;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_failures);
  }

  @override
  final MigrationError? error;
  @override
  final String? errorDetail;

  @override
  String toString() {
    return 'HomeboxImportState(phase: $phase, fetched: $fetched, fetchTotal: $fetchTotal, currentItem: $currentItem, importedItems: $importedItems, skippedItems: $skippedItems, filesDone: $filesDone, filesTotal: $filesTotal, filesUnavailable: $filesUnavailable, failures: $failures, error: $error, errorDetail: $errorDetail)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomeboxImportStateImpl &&
            (identical(other.phase, phase) || other.phase == phase) &&
            (identical(other.fetched, fetched) || other.fetched == fetched) &&
            (identical(other.fetchTotal, fetchTotal) ||
                other.fetchTotal == fetchTotal) &&
            (identical(other.currentItem, currentItem) ||
                other.currentItem == currentItem) &&
            (identical(other.importedItems, importedItems) ||
                other.importedItems == importedItems) &&
            (identical(other.skippedItems, skippedItems) ||
                other.skippedItems == skippedItems) &&
            (identical(other.filesDone, filesDone) ||
                other.filesDone == filesDone) &&
            (identical(other.filesTotal, filesTotal) ||
                other.filesTotal == filesTotal) &&
            (identical(other.filesUnavailable, filesUnavailable) ||
                other.filesUnavailable == filesUnavailable) &&
            const DeepCollectionEquality().equals(other._failures, _failures) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.errorDetail, errorDetail) ||
                other.errorDetail == errorDetail));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    phase,
    fetched,
    fetchTotal,
    currentItem,
    importedItems,
    skippedItems,
    filesDone,
    filesTotal,
    filesUnavailable,
    const DeepCollectionEquality().hash(_failures),
    error,
    errorDetail,
  );

  /// Create a copy of HomeboxImportState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HomeboxImportStateImplCopyWith<_$HomeboxImportStateImpl> get copyWith =>
      __$$HomeboxImportStateImplCopyWithImpl<_$HomeboxImportStateImpl>(
        this,
        _$identity,
      );
}

abstract class _HomeboxImportState implements HomeboxImportState {
  const factory _HomeboxImportState({
    final MigrationPhase phase,
    final int fetched,
    final int fetchTotal,
    final String currentItem,
    final int importedItems,
    final int skippedItems,
    final int filesDone,
    final int filesTotal,
    final bool filesUnavailable,
    final List<AttachmentFailure> failures,
    final MigrationError? error,
    final String? errorDetail,
  }) = _$HomeboxImportStateImpl;

  @override
  MigrationPhase get phase;

  /// Item details read from the server so far / in total.
  @override
  int get fetched;
  @override
  int get fetchTotal;

  /// Item being read or whose files are being copied.
  @override
  String get currentItem;
  @override
  int get importedItems;
  @override
  int get skippedItems;
  @override
  int get filesDone;
  @override
  int get filesTotal;

  /// The server returned no `refs` (not updated yet), so files were skipped.
  @override
  bool get filesUnavailable;
  @override
  List<AttachmentFailure> get failures;
  @override
  MigrationError? get error;
  @override
  String? get errorDetail;

  /// Create a copy of HomeboxImportState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HomeboxImportStateImplCopyWith<_$HomeboxImportStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$LiveImportState {
  MigrationPhase get phase => throw _privateConstructorUsedError;

  /// What the server holds, set once it was read.
  Map<LiveKind, int> get counts => throw _privateConstructorUsedError;

  /// Progress of the current step.
  int get done => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  ImportSummary? get summary => throw _privateConstructorUsedError;
  MigrationError? get error => throw _privateConstructorUsedError;
  String? get errorDetail => throw _privateConstructorUsedError;

  /// Create a copy of LiveImportState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LiveImportStateCopyWith<LiveImportState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LiveImportStateCopyWith<$Res> {
  factory $LiveImportStateCopyWith(
    LiveImportState value,
    $Res Function(LiveImportState) then,
  ) = _$LiveImportStateCopyWithImpl<$Res, LiveImportState>;
  @useResult
  $Res call({
    MigrationPhase phase,
    Map<LiveKind, int> counts,
    int done,
    int total,
    ImportSummary? summary,
    MigrationError? error,
    String? errorDetail,
  });

  $ImportSummaryCopyWith<$Res>? get summary;
}

/// @nodoc
class _$LiveImportStateCopyWithImpl<$Res, $Val extends LiveImportState>
    implements $LiveImportStateCopyWith<$Res> {
  _$LiveImportStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LiveImportState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phase = null,
    Object? counts = null,
    Object? done = null,
    Object? total = null,
    Object? summary = freezed,
    Object? error = freezed,
    Object? errorDetail = freezed,
  }) {
    return _then(
      _value.copyWith(
            phase: null == phase
                ? _value.phase
                : phase // ignore: cast_nullable_to_non_nullable
                      as MigrationPhase,
            counts: null == counts
                ? _value.counts
                : counts // ignore: cast_nullable_to_non_nullable
                      as Map<LiveKind, int>,
            done: null == done
                ? _value.done
                : done // ignore: cast_nullable_to_non_nullable
                      as int,
            total: null == total
                ? _value.total
                : total // ignore: cast_nullable_to_non_nullable
                      as int,
            summary: freezed == summary
                ? _value.summary
                : summary // ignore: cast_nullable_to_non_nullable
                      as ImportSummary?,
            error: freezed == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as MigrationError?,
            errorDetail: freezed == errorDetail
                ? _value.errorDetail
                : errorDetail // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of LiveImportState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ImportSummaryCopyWith<$Res>? get summary {
    if (_value.summary == null) {
      return null;
    }

    return $ImportSummaryCopyWith<$Res>(_value.summary!, (value) {
      return _then(_value.copyWith(summary: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LiveImportStateImplCopyWith<$Res>
    implements $LiveImportStateCopyWith<$Res> {
  factory _$$LiveImportStateImplCopyWith(
    _$LiveImportStateImpl value,
    $Res Function(_$LiveImportStateImpl) then,
  ) = __$$LiveImportStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    MigrationPhase phase,
    Map<LiveKind, int> counts,
    int done,
    int total,
    ImportSummary? summary,
    MigrationError? error,
    String? errorDetail,
  });

  @override
  $ImportSummaryCopyWith<$Res>? get summary;
}

/// @nodoc
class __$$LiveImportStateImplCopyWithImpl<$Res>
    extends _$LiveImportStateCopyWithImpl<$Res, _$LiveImportStateImpl>
    implements _$$LiveImportStateImplCopyWith<$Res> {
  __$$LiveImportStateImplCopyWithImpl(
    _$LiveImportStateImpl _value,
    $Res Function(_$LiveImportStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LiveImportState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phase = null,
    Object? counts = null,
    Object? done = null,
    Object? total = null,
    Object? summary = freezed,
    Object? error = freezed,
    Object? errorDetail = freezed,
  }) {
    return _then(
      _$LiveImportStateImpl(
        phase: null == phase
            ? _value.phase
            : phase // ignore: cast_nullable_to_non_nullable
                  as MigrationPhase,
        counts: null == counts
            ? _value._counts
            : counts // ignore: cast_nullable_to_non_nullable
                  as Map<LiveKind, int>,
        done: null == done
            ? _value.done
            : done // ignore: cast_nullable_to_non_nullable
                  as int,
        total: null == total
            ? _value.total
            : total // ignore: cast_nullable_to_non_nullable
                  as int,
        summary: freezed == summary
            ? _value.summary
            : summary // ignore: cast_nullable_to_non_nullable
                  as ImportSummary?,
        error: freezed == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as MigrationError?,
        errorDetail: freezed == errorDetail
            ? _value.errorDetail
            : errorDetail // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$LiveImportStateImpl implements _LiveImportState {
  const _$LiveImportStateImpl({
    this.phase = MigrationPhase.idle,
    final Map<LiveKind, int> counts = const <LiveKind, int>{},
    this.done = 0,
    this.total = 0,
    this.summary,
    this.error,
    this.errorDetail,
  }) : _counts = counts;

  @override
  @JsonKey()
  final MigrationPhase phase;

  /// What the server holds, set once it was read.
  final Map<LiveKind, int> _counts;

  /// What the server holds, set once it was read.
  @override
  @JsonKey()
  Map<LiveKind, int> get counts {
    if (_counts is EqualUnmodifiableMapView) return _counts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_counts);
  }

  /// Progress of the current step.
  @override
  @JsonKey()
  final int done;
  @override
  @JsonKey()
  final int total;
  @override
  final ImportSummary? summary;
  @override
  final MigrationError? error;
  @override
  final String? errorDetail;

  @override
  String toString() {
    return 'LiveImportState(phase: $phase, counts: $counts, done: $done, total: $total, summary: $summary, error: $error, errorDetail: $errorDetail)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LiveImportStateImpl &&
            (identical(other.phase, phase) || other.phase == phase) &&
            const DeepCollectionEquality().equals(other._counts, _counts) &&
            (identical(other.done, done) || other.done == done) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.summary, summary) || other.summary == summary) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.errorDetail, errorDetail) ||
                other.errorDetail == errorDetail));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    phase,
    const DeepCollectionEquality().hash(_counts),
    done,
    total,
    summary,
    error,
    errorDetail,
  );

  /// Create a copy of LiveImportState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LiveImportStateImplCopyWith<_$LiveImportStateImpl> get copyWith =>
      __$$LiveImportStateImplCopyWithImpl<_$LiveImportStateImpl>(
        this,
        _$identity,
      );
}

abstract class _LiveImportState implements LiveImportState {
  const factory _LiveImportState({
    final MigrationPhase phase,
    final Map<LiveKind, int> counts,
    final int done,
    final int total,
    final ImportSummary? summary,
    final MigrationError? error,
    final String? errorDetail,
  }) = _$LiveImportStateImpl;

  @override
  MigrationPhase get phase;

  /// What the server holds, set once it was read.
  @override
  Map<LiveKind, int> get counts;

  /// Progress of the current step.
  @override
  int get done;
  @override
  int get total;
  @override
  ImportSummary? get summary;
  @override
  MigrationError? get error;
  @override
  String? get errorDetail;

  /// Create a copy of LiveImportState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LiveImportStateImplCopyWith<_$LiveImportStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$SpoolmanImportState {
  MigrationPhase get phase => throw _privateConstructorUsedError;
  int get spoolCount => throw _privateConstructorUsedError;

  /// Distinct Spoolman locations, how Hoomi will place them.
  List<String> get locationNames => throw _privateConstructorUsedError;
  Map<String, int> get locationSpools => throw _privateConstructorUsedError;

  /// Spoolman location → Hoomi location id.
  Map<String, String> get locationMap => throw _privateConstructorUsedError;
  bool get locationsLoaded => throw _privateConstructorUsedError;
  ImportSummary? get summary => throw _privateConstructorUsedError;
  MigrationError? get error => throw _privateConstructorUsedError;
  String? get errorDetail => throw _privateConstructorUsedError;

  /// Create a copy of SpoolmanImportState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SpoolmanImportStateCopyWith<SpoolmanImportState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SpoolmanImportStateCopyWith<$Res> {
  factory $SpoolmanImportStateCopyWith(
    SpoolmanImportState value,
    $Res Function(SpoolmanImportState) then,
  ) = _$SpoolmanImportStateCopyWithImpl<$Res, SpoolmanImportState>;
  @useResult
  $Res call({
    MigrationPhase phase,
    int spoolCount,
    List<String> locationNames,
    Map<String, int> locationSpools,
    Map<String, String> locationMap,
    bool locationsLoaded,
    ImportSummary? summary,
    MigrationError? error,
    String? errorDetail,
  });

  $ImportSummaryCopyWith<$Res>? get summary;
}

/// @nodoc
class _$SpoolmanImportStateCopyWithImpl<$Res, $Val extends SpoolmanImportState>
    implements $SpoolmanImportStateCopyWith<$Res> {
  _$SpoolmanImportStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SpoolmanImportState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phase = null,
    Object? spoolCount = null,
    Object? locationNames = null,
    Object? locationSpools = null,
    Object? locationMap = null,
    Object? locationsLoaded = null,
    Object? summary = freezed,
    Object? error = freezed,
    Object? errorDetail = freezed,
  }) {
    return _then(
      _value.copyWith(
            phase: null == phase
                ? _value.phase
                : phase // ignore: cast_nullable_to_non_nullable
                      as MigrationPhase,
            spoolCount: null == spoolCount
                ? _value.spoolCount
                : spoolCount // ignore: cast_nullable_to_non_nullable
                      as int,
            locationNames: null == locationNames
                ? _value.locationNames
                : locationNames // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            locationSpools: null == locationSpools
                ? _value.locationSpools
                : locationSpools // ignore: cast_nullable_to_non_nullable
                      as Map<String, int>,
            locationMap: null == locationMap
                ? _value.locationMap
                : locationMap // ignore: cast_nullable_to_non_nullable
                      as Map<String, String>,
            locationsLoaded: null == locationsLoaded
                ? _value.locationsLoaded
                : locationsLoaded // ignore: cast_nullable_to_non_nullable
                      as bool,
            summary: freezed == summary
                ? _value.summary
                : summary // ignore: cast_nullable_to_non_nullable
                      as ImportSummary?,
            error: freezed == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as MigrationError?,
            errorDetail: freezed == errorDetail
                ? _value.errorDetail
                : errorDetail // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of SpoolmanImportState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ImportSummaryCopyWith<$Res>? get summary {
    if (_value.summary == null) {
      return null;
    }

    return $ImportSummaryCopyWith<$Res>(_value.summary!, (value) {
      return _then(_value.copyWith(summary: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SpoolmanImportStateImplCopyWith<$Res>
    implements $SpoolmanImportStateCopyWith<$Res> {
  factory _$$SpoolmanImportStateImplCopyWith(
    _$SpoolmanImportStateImpl value,
    $Res Function(_$SpoolmanImportStateImpl) then,
  ) = __$$SpoolmanImportStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    MigrationPhase phase,
    int spoolCount,
    List<String> locationNames,
    Map<String, int> locationSpools,
    Map<String, String> locationMap,
    bool locationsLoaded,
    ImportSummary? summary,
    MigrationError? error,
    String? errorDetail,
  });

  @override
  $ImportSummaryCopyWith<$Res>? get summary;
}

/// @nodoc
class __$$SpoolmanImportStateImplCopyWithImpl<$Res>
    extends _$SpoolmanImportStateCopyWithImpl<$Res, _$SpoolmanImportStateImpl>
    implements _$$SpoolmanImportStateImplCopyWith<$Res> {
  __$$SpoolmanImportStateImplCopyWithImpl(
    _$SpoolmanImportStateImpl _value,
    $Res Function(_$SpoolmanImportStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SpoolmanImportState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phase = null,
    Object? spoolCount = null,
    Object? locationNames = null,
    Object? locationSpools = null,
    Object? locationMap = null,
    Object? locationsLoaded = null,
    Object? summary = freezed,
    Object? error = freezed,
    Object? errorDetail = freezed,
  }) {
    return _then(
      _$SpoolmanImportStateImpl(
        phase: null == phase
            ? _value.phase
            : phase // ignore: cast_nullable_to_non_nullable
                  as MigrationPhase,
        spoolCount: null == spoolCount
            ? _value.spoolCount
            : spoolCount // ignore: cast_nullable_to_non_nullable
                  as int,
        locationNames: null == locationNames
            ? _value._locationNames
            : locationNames // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        locationSpools: null == locationSpools
            ? _value._locationSpools
            : locationSpools // ignore: cast_nullable_to_non_nullable
                  as Map<String, int>,
        locationMap: null == locationMap
            ? _value._locationMap
            : locationMap // ignore: cast_nullable_to_non_nullable
                  as Map<String, String>,
        locationsLoaded: null == locationsLoaded
            ? _value.locationsLoaded
            : locationsLoaded // ignore: cast_nullable_to_non_nullable
                  as bool,
        summary: freezed == summary
            ? _value.summary
            : summary // ignore: cast_nullable_to_non_nullable
                  as ImportSummary?,
        error: freezed == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as MigrationError?,
        errorDetail: freezed == errorDetail
            ? _value.errorDetail
            : errorDetail // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$SpoolmanImportStateImpl implements _SpoolmanImportState {
  const _$SpoolmanImportStateImpl({
    this.phase = MigrationPhase.idle,
    this.spoolCount = 0,
    final List<String> locationNames = const <String>[],
    final Map<String, int> locationSpools = const <String, int>{},
    final Map<String, String> locationMap = const <String, String>{},
    this.locationsLoaded = false,
    this.summary,
    this.error,
    this.errorDetail,
  }) : _locationNames = locationNames,
       _locationSpools = locationSpools,
       _locationMap = locationMap;

  @override
  @JsonKey()
  final MigrationPhase phase;
  @override
  @JsonKey()
  final int spoolCount;

  /// Distinct Spoolman locations, how Hoomi will place them.
  final List<String> _locationNames;

  /// Distinct Spoolman locations, how Hoomi will place them.
  @override
  @JsonKey()
  List<String> get locationNames {
    if (_locationNames is EqualUnmodifiableListView) return _locationNames;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_locationNames);
  }

  final Map<String, int> _locationSpools;
  @override
  @JsonKey()
  Map<String, int> get locationSpools {
    if (_locationSpools is EqualUnmodifiableMapView) return _locationSpools;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_locationSpools);
  }

  /// Spoolman location → Hoomi location id.
  final Map<String, String> _locationMap;

  /// Spoolman location → Hoomi location id.
  @override
  @JsonKey()
  Map<String, String> get locationMap {
    if (_locationMap is EqualUnmodifiableMapView) return _locationMap;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_locationMap);
  }

  @override
  @JsonKey()
  final bool locationsLoaded;
  @override
  final ImportSummary? summary;
  @override
  final MigrationError? error;
  @override
  final String? errorDetail;

  @override
  String toString() {
    return 'SpoolmanImportState(phase: $phase, spoolCount: $spoolCount, locationNames: $locationNames, locationSpools: $locationSpools, locationMap: $locationMap, locationsLoaded: $locationsLoaded, summary: $summary, error: $error, errorDetail: $errorDetail)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SpoolmanImportStateImpl &&
            (identical(other.phase, phase) || other.phase == phase) &&
            (identical(other.spoolCount, spoolCount) ||
                other.spoolCount == spoolCount) &&
            const DeepCollectionEquality().equals(
              other._locationNames,
              _locationNames,
            ) &&
            const DeepCollectionEquality().equals(
              other._locationSpools,
              _locationSpools,
            ) &&
            const DeepCollectionEquality().equals(
              other._locationMap,
              _locationMap,
            ) &&
            (identical(other.locationsLoaded, locationsLoaded) ||
                other.locationsLoaded == locationsLoaded) &&
            (identical(other.summary, summary) || other.summary == summary) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.errorDetail, errorDetail) ||
                other.errorDetail == errorDetail));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    phase,
    spoolCount,
    const DeepCollectionEquality().hash(_locationNames),
    const DeepCollectionEquality().hash(_locationSpools),
    const DeepCollectionEquality().hash(_locationMap),
    locationsLoaded,
    summary,
    error,
    errorDetail,
  );

  /// Create a copy of SpoolmanImportState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SpoolmanImportStateImplCopyWith<_$SpoolmanImportStateImpl> get copyWith =>
      __$$SpoolmanImportStateImplCopyWithImpl<_$SpoolmanImportStateImpl>(
        this,
        _$identity,
      );
}

abstract class _SpoolmanImportState implements SpoolmanImportState {
  const factory _SpoolmanImportState({
    final MigrationPhase phase,
    final int spoolCount,
    final List<String> locationNames,
    final Map<String, int> locationSpools,
    final Map<String, String> locationMap,
    final bool locationsLoaded,
    final ImportSummary? summary,
    final MigrationError? error,
    final String? errorDetail,
  }) = _$SpoolmanImportStateImpl;

  @override
  MigrationPhase get phase;
  @override
  int get spoolCount;

  /// Distinct Spoolman locations, how Hoomi will place them.
  @override
  List<String> get locationNames;
  @override
  Map<String, int> get locationSpools;

  /// Spoolman location → Hoomi location id.
  @override
  Map<String, String> get locationMap;
  @override
  bool get locationsLoaded;
  @override
  ImportSummary? get summary;
  @override
  MigrationError? get error;
  @override
  String? get errorDetail;

  /// Create a copy of SpoolmanImportState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SpoolmanImportStateImplCopyWith<_$SpoolmanImportStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
