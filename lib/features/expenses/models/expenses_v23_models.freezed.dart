// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'expenses_v23_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ImportJobEnqueueOut {

@JsonKey(name: 'job_id') String get jobId;
/// Create a copy of ImportJobEnqueueOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportJobEnqueueOutCopyWith<ImportJobEnqueueOut> get copyWith => _$ImportJobEnqueueOutCopyWithImpl<ImportJobEnqueueOut>(this as ImportJobEnqueueOut, _$identity);

  /// Serializes this ImportJobEnqueueOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ImportJobEnqueueOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportJobEnqueueOut&&(identical(other.jobId, _this.jobId) || other.jobId == _this.jobId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ImportJobEnqueueOut;
  return Object.hash(runtimeType,_this.jobId);
}

@override
String toString() {
  final _this = this as ImportJobEnqueueOut;
  return 'ImportJobEnqueueOut(jobId: ${_this.jobId})';
}


}

/// @nodoc
abstract mixin class $ImportJobEnqueueOutCopyWith<$Res>  {
  factory $ImportJobEnqueueOutCopyWith(ImportJobEnqueueOut value, $Res Function(ImportJobEnqueueOut) _then) = _$ImportJobEnqueueOutCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'job_id') String jobId
});




}
/// @nodoc
class _$ImportJobEnqueueOutCopyWithImpl<$Res>
    implements $ImportJobEnqueueOutCopyWith<$Res> {
  _$ImportJobEnqueueOutCopyWithImpl(this._self, this._then);

  final ImportJobEnqueueOut _self;
  final $Res Function(ImportJobEnqueueOut) _then;

/// Create a copy of ImportJobEnqueueOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? jobId = null,}) {
  return _then(ImportJobEnqueueOut(
jobId: null == jobId ? _self.jobId : jobId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ImportJobEnqueueOut].
extension ImportJobEnqueueOutPatterns on ImportJobEnqueueOut {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportJobEnqueueOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportJobEnqueueOut() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportJobEnqueueOut value)  $default,){
final _that = this;
switch (_that) {
case _ImportJobEnqueueOut():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportJobEnqueueOut value)?  $default,){
final _that = this;
switch (_that) {
case _ImportJobEnqueueOut() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'job_id')  String jobId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportJobEnqueueOut() when $default != null:
return $default(_that.jobId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'job_id')  String jobId)  $default,) {final _that = this;
switch (_that) {
case _ImportJobEnqueueOut():
return $default(_that.jobId);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'job_id')  String jobId)?  $default,) {final _that = this;
switch (_that) {
case _ImportJobEnqueueOut() when $default != null:
return $default(_that.jobId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ImportJobEnqueueOut implements ImportJobEnqueueOut {
  const _ImportJobEnqueueOut({@JsonKey(name: 'job_id') required this.jobId});
  factory _ImportJobEnqueueOut.fromJson(Map<String, dynamic> json) => _$ImportJobEnqueueOutFromJson(json);

@override@JsonKey(name: 'job_id') final  String jobId;

/// Create a copy of ImportJobEnqueueOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportJobEnqueueOutCopyWith<_ImportJobEnqueueOut> get copyWith => __$ImportJobEnqueueOutCopyWithImpl<_ImportJobEnqueueOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImportJobEnqueueOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportJobEnqueueOut&&(identical(other.jobId, jobId) || other.jobId == jobId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,jobId);
}

@override
String toString() {
    return 'ImportJobEnqueueOut(jobId: $jobId)';
}


}

/// @nodoc
abstract mixin class _$ImportJobEnqueueOutCopyWith<$Res> implements $ImportJobEnqueueOutCopyWith<$Res> {
  factory _$ImportJobEnqueueOutCopyWith(_ImportJobEnqueueOut value, $Res Function(_ImportJobEnqueueOut) _then) = __$ImportJobEnqueueOutCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'job_id') String jobId
});




}
/// @nodoc
class __$ImportJobEnqueueOutCopyWithImpl<$Res>
    implements _$ImportJobEnqueueOutCopyWith<$Res> {
  __$ImportJobEnqueueOutCopyWithImpl(this._self, this._then);

  final _ImportJobEnqueueOut _self;
  final $Res Function(_ImportJobEnqueueOut) _then;

/// Create a copy of ImportJobEnqueueOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? jobId = null,}) {
  return _then(_ImportJobEnqueueOut(
jobId: null == jobId ? _self.jobId : jobId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ImportJobOut {

@JsonKey(name: 'job_id') String get jobId;@JsonKey(name: 'job_type') String get jobType; String get status;@JsonKey(name: 'retry_count') int get retryCount;@JsonKey(name: 'error_message') String get errorMessage;@JsonKey(name: 'rows_processed') int get rowsProcessed;@JsonKey(name: 'total_rows') int get totalRows; int get inserted; int get skipped; int get failed;@JsonKey(name: 'created_at_ms') int get createdAtMs;@JsonKey(name: 'updated_at_ms') int get updatedAtMs;
/// Create a copy of ImportJobOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportJobOutCopyWith<ImportJobOut> get copyWith => _$ImportJobOutCopyWithImpl<ImportJobOut>(this as ImportJobOut, _$identity);

  /// Serializes this ImportJobOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ImportJobOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportJobOut&&(identical(other.jobId, _this.jobId) || other.jobId == _this.jobId)&&(identical(other.jobType, _this.jobType) || other.jobType == _this.jobType)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.retryCount, _this.retryCount) || other.retryCount == _this.retryCount)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage)&&(identical(other.rowsProcessed, _this.rowsProcessed) || other.rowsProcessed == _this.rowsProcessed)&&(identical(other.totalRows, _this.totalRows) || other.totalRows == _this.totalRows)&&(identical(other.inserted, _this.inserted) || other.inserted == _this.inserted)&&(identical(other.skipped, _this.skipped) || other.skipped == _this.skipped)&&(identical(other.failed, _this.failed) || other.failed == _this.failed)&&(identical(other.createdAtMs, _this.createdAtMs) || other.createdAtMs == _this.createdAtMs)&&(identical(other.updatedAtMs, _this.updatedAtMs) || other.updatedAtMs == _this.updatedAtMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ImportJobOut;
  return Object.hash(runtimeType,_this.jobId,_this.jobType,_this.status,_this.retryCount,_this.errorMessage,_this.rowsProcessed,_this.totalRows,_this.inserted,_this.skipped,_this.failed,_this.createdAtMs,_this.updatedAtMs);
}

@override
String toString() {
  final _this = this as ImportJobOut;
  return 'ImportJobOut(jobId: ${_this.jobId}, jobType: ${_this.jobType}, status: ${_this.status}, retryCount: ${_this.retryCount}, errorMessage: ${_this.errorMessage}, rowsProcessed: ${_this.rowsProcessed}, totalRows: ${_this.totalRows}, inserted: ${_this.inserted}, skipped: ${_this.skipped}, failed: ${_this.failed}, createdAtMs: ${_this.createdAtMs}, updatedAtMs: ${_this.updatedAtMs})';
}


}

/// @nodoc
abstract mixin class $ImportJobOutCopyWith<$Res>  {
  factory $ImportJobOutCopyWith(ImportJobOut value, $Res Function(ImportJobOut) _then) = _$ImportJobOutCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'job_id') String jobId,@JsonKey(name: 'job_type') String jobType, String status,@JsonKey(name: 'retry_count') int retryCount,@JsonKey(name: 'error_message') String errorMessage,@JsonKey(name: 'rows_processed') int rowsProcessed,@JsonKey(name: 'total_rows') int totalRows, int inserted, int skipped, int failed,@JsonKey(name: 'created_at_ms') int createdAtMs,@JsonKey(name: 'updated_at_ms') int updatedAtMs
});




}
/// @nodoc
class _$ImportJobOutCopyWithImpl<$Res>
    implements $ImportJobOutCopyWith<$Res> {
  _$ImportJobOutCopyWithImpl(this._self, this._then);

  final ImportJobOut _self;
  final $Res Function(ImportJobOut) _then;

/// Create a copy of ImportJobOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? jobId = null,Object? jobType = null,Object? status = null,Object? retryCount = null,Object? errorMessage = null,Object? rowsProcessed = null,Object? totalRows = null,Object? inserted = null,Object? skipped = null,Object? failed = null,Object? createdAtMs = null,Object? updatedAtMs = null,}) {
  return _then(ImportJobOut(
jobId: null == jobId ? _self.jobId : jobId // ignore: cast_nullable_to_non_nullable
as String,jobType: null == jobType ? _self.jobType : jobType // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,retryCount: null == retryCount ? _self.retryCount : retryCount // ignore: cast_nullable_to_non_nullable
as int,errorMessage: null == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String,rowsProcessed: null == rowsProcessed ? _self.rowsProcessed : rowsProcessed // ignore: cast_nullable_to_non_nullable
as int,totalRows: null == totalRows ? _self.totalRows : totalRows // ignore: cast_nullable_to_non_nullable
as int,inserted: null == inserted ? _self.inserted : inserted // ignore: cast_nullable_to_non_nullable
as int,skipped: null == skipped ? _self.skipped : skipped // ignore: cast_nullable_to_non_nullable
as int,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as int,createdAtMs: null == createdAtMs ? _self.createdAtMs : createdAtMs // ignore: cast_nullable_to_non_nullable
as int,updatedAtMs: null == updatedAtMs ? _self.updatedAtMs : updatedAtMs // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ImportJobOut].
extension ImportJobOutPatterns on ImportJobOut {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportJobOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportJobOut() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportJobOut value)  $default,){
final _that = this;
switch (_that) {
case _ImportJobOut():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportJobOut value)?  $default,){
final _that = this;
switch (_that) {
case _ImportJobOut() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'job_id')  String jobId, @JsonKey(name: 'job_type')  String jobType,  String status, @JsonKey(name: 'retry_count')  int retryCount, @JsonKey(name: 'error_message')  String errorMessage, @JsonKey(name: 'rows_processed')  int rowsProcessed, @JsonKey(name: 'total_rows')  int totalRows,  int inserted,  int skipped,  int failed, @JsonKey(name: 'created_at_ms')  int createdAtMs, @JsonKey(name: 'updated_at_ms')  int updatedAtMs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportJobOut() when $default != null:
return $default(_that.jobId,_that.jobType,_that.status,_that.retryCount,_that.errorMessage,_that.rowsProcessed,_that.totalRows,_that.inserted,_that.skipped,_that.failed,_that.createdAtMs,_that.updatedAtMs);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'job_id')  String jobId, @JsonKey(name: 'job_type')  String jobType,  String status, @JsonKey(name: 'retry_count')  int retryCount, @JsonKey(name: 'error_message')  String errorMessage, @JsonKey(name: 'rows_processed')  int rowsProcessed, @JsonKey(name: 'total_rows')  int totalRows,  int inserted,  int skipped,  int failed, @JsonKey(name: 'created_at_ms')  int createdAtMs, @JsonKey(name: 'updated_at_ms')  int updatedAtMs)  $default,) {final _that = this;
switch (_that) {
case _ImportJobOut():
return $default(_that.jobId,_that.jobType,_that.status,_that.retryCount,_that.errorMessage,_that.rowsProcessed,_that.totalRows,_that.inserted,_that.skipped,_that.failed,_that.createdAtMs,_that.updatedAtMs);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'job_id')  String jobId, @JsonKey(name: 'job_type')  String jobType,  String status, @JsonKey(name: 'retry_count')  int retryCount, @JsonKey(name: 'error_message')  String errorMessage, @JsonKey(name: 'rows_processed')  int rowsProcessed, @JsonKey(name: 'total_rows')  int totalRows,  int inserted,  int skipped,  int failed, @JsonKey(name: 'created_at_ms')  int createdAtMs, @JsonKey(name: 'updated_at_ms')  int updatedAtMs)?  $default,) {final _that = this;
switch (_that) {
case _ImportJobOut() when $default != null:
return $default(_that.jobId,_that.jobType,_that.status,_that.retryCount,_that.errorMessage,_that.rowsProcessed,_that.totalRows,_that.inserted,_that.skipped,_that.failed,_that.createdAtMs,_that.updatedAtMs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ImportJobOut implements ImportJobOut {
  const _ImportJobOut({@JsonKey(name: 'job_id') required this.jobId, @JsonKey(name: 'job_type') this.jobType = '', this.status = 'pending', @JsonKey(name: 'retry_count') this.retryCount = 0, @JsonKey(name: 'error_message') this.errorMessage = '', @JsonKey(name: 'rows_processed') this.rowsProcessed = 0, @JsonKey(name: 'total_rows') this.totalRows = 0, this.inserted = 0, this.skipped = 0, this.failed = 0, @JsonKey(name: 'created_at_ms') this.createdAtMs = 0, @JsonKey(name: 'updated_at_ms') this.updatedAtMs = 0});
  factory _ImportJobOut.fromJson(Map<String, dynamic> json) => _$ImportJobOutFromJson(json);

@override@JsonKey(name: 'job_id') final  String jobId;
@override@JsonKey(name: 'job_type') final  String jobType;
@override@JsonKey() final  String status;
@override@JsonKey(name: 'retry_count') final  int retryCount;
@override@JsonKey(name: 'error_message') final  String errorMessage;
@override@JsonKey(name: 'rows_processed') final  int rowsProcessed;
@override@JsonKey(name: 'total_rows') final  int totalRows;
@override@JsonKey() final  int inserted;
@override@JsonKey() final  int skipped;
@override@JsonKey() final  int failed;
@override@JsonKey(name: 'created_at_ms') final  int createdAtMs;
@override@JsonKey(name: 'updated_at_ms') final  int updatedAtMs;

/// Create a copy of ImportJobOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportJobOutCopyWith<_ImportJobOut> get copyWith => __$ImportJobOutCopyWithImpl<_ImportJobOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImportJobOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportJobOut&&(identical(other.jobId, jobId) || other.jobId == jobId)&&(identical(other.jobType, jobType) || other.jobType == jobType)&&(identical(other.status, status) || other.status == status)&&(identical(other.retryCount, retryCount) || other.retryCount == retryCount)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.rowsProcessed, rowsProcessed) || other.rowsProcessed == rowsProcessed)&&(identical(other.totalRows, totalRows) || other.totalRows == totalRows)&&(identical(other.inserted, inserted) || other.inserted == inserted)&&(identical(other.skipped, skipped) || other.skipped == skipped)&&(identical(other.failed, failed) || other.failed == failed)&&(identical(other.createdAtMs, createdAtMs) || other.createdAtMs == createdAtMs)&&(identical(other.updatedAtMs, updatedAtMs) || other.updatedAtMs == updatedAtMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,jobId,jobType,status,retryCount,errorMessage,rowsProcessed,totalRows,inserted,skipped,failed,createdAtMs,updatedAtMs);
}

@override
String toString() {
    return 'ImportJobOut(jobId: $jobId, jobType: $jobType, status: $status, retryCount: $retryCount, errorMessage: $errorMessage, rowsProcessed: $rowsProcessed, totalRows: $totalRows, inserted: $inserted, skipped: $skipped, failed: $failed, createdAtMs: $createdAtMs, updatedAtMs: $updatedAtMs)';
}


}

/// @nodoc
abstract mixin class _$ImportJobOutCopyWith<$Res> implements $ImportJobOutCopyWith<$Res> {
  factory _$ImportJobOutCopyWith(_ImportJobOut value, $Res Function(_ImportJobOut) _then) = __$ImportJobOutCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'job_id') String jobId,@JsonKey(name: 'job_type') String jobType, String status,@JsonKey(name: 'retry_count') int retryCount,@JsonKey(name: 'error_message') String errorMessage,@JsonKey(name: 'rows_processed') int rowsProcessed,@JsonKey(name: 'total_rows') int totalRows, int inserted, int skipped, int failed,@JsonKey(name: 'created_at_ms') int createdAtMs,@JsonKey(name: 'updated_at_ms') int updatedAtMs
});




}
/// @nodoc
class __$ImportJobOutCopyWithImpl<$Res>
    implements _$ImportJobOutCopyWith<$Res> {
  __$ImportJobOutCopyWithImpl(this._self, this._then);

  final _ImportJobOut _self;
  final $Res Function(_ImportJobOut) _then;

/// Create a copy of ImportJobOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? jobId = null,Object? jobType = null,Object? status = null,Object? retryCount = null,Object? errorMessage = null,Object? rowsProcessed = null,Object? totalRows = null,Object? inserted = null,Object? skipped = null,Object? failed = null,Object? createdAtMs = null,Object? updatedAtMs = null,}) {
  return _then(_ImportJobOut(
jobId: null == jobId ? _self.jobId : jobId // ignore: cast_nullable_to_non_nullable
as String,jobType: null == jobType ? _self.jobType : jobType // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,retryCount: null == retryCount ? _self.retryCount : retryCount // ignore: cast_nullable_to_non_nullable
as int,errorMessage: null == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String,rowsProcessed: null == rowsProcessed ? _self.rowsProcessed : rowsProcessed // ignore: cast_nullable_to_non_nullable
as int,totalRows: null == totalRows ? _self.totalRows : totalRows // ignore: cast_nullable_to_non_nullable
as int,inserted: null == inserted ? _self.inserted : inserted // ignore: cast_nullable_to_non_nullable
as int,skipped: null == skipped ? _self.skipped : skipped // ignore: cast_nullable_to_non_nullable
as int,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as int,createdAtMs: null == createdAtMs ? _self.createdAtMs : createdAtMs // ignore: cast_nullable_to_non_nullable
as int,updatedAtMs: null == updatedAtMs ? _self.updatedAtMs : updatedAtMs // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$MerchantClusterOut {

 String get id;@JsonKey(name: 'batch_id') String get batchId;@JsonKey(name: 'canonical_name') String get canonicalName;@JsonKey(name: 'member_count') int get memberCount;@JsonKey(name: 'transaction_count') int get transactionCount;@JsonKey(name: 'sample_merchants') List<String> get sampleMerchants; String get status;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt;
/// Create a copy of MerchantClusterOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MerchantClusterOutCopyWith<MerchantClusterOut> get copyWith => _$MerchantClusterOutCopyWithImpl<MerchantClusterOut>(this as MerchantClusterOut, _$identity);

  /// Serializes this MerchantClusterOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MerchantClusterOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MerchantClusterOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.batchId, _this.batchId) || other.batchId == _this.batchId)&&(identical(other.canonicalName, _this.canonicalName) || other.canonicalName == _this.canonicalName)&&(identical(other.memberCount, _this.memberCount) || other.memberCount == _this.memberCount)&&(identical(other.transactionCount, _this.transactionCount) || other.transactionCount == _this.transactionCount)&&const DeepCollectionEquality().equals(other.sampleMerchants, _this.sampleMerchants)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MerchantClusterOut;
  return Object.hash(runtimeType,_this.id,_this.batchId,_this.canonicalName,_this.memberCount,_this.transactionCount,const DeepCollectionEquality().hash(_this.sampleMerchants),_this.status,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as MerchantClusterOut;
  return 'MerchantClusterOut(id: ${_this.id}, batchId: ${_this.batchId}, canonicalName: ${_this.canonicalName}, memberCount: ${_this.memberCount}, transactionCount: ${_this.transactionCount}, sampleMerchants: ${_this.sampleMerchants}, status: ${_this.status}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $MerchantClusterOutCopyWith<$Res>  {
  factory $MerchantClusterOutCopyWith(MerchantClusterOut value, $Res Function(MerchantClusterOut) _then) = _$MerchantClusterOutCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'batch_id') String batchId,@JsonKey(name: 'canonical_name') String canonicalName,@JsonKey(name: 'member_count') int memberCount,@JsonKey(name: 'transaction_count') int transactionCount,@JsonKey(name: 'sample_merchants') List<String> sampleMerchants, String status,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class _$MerchantClusterOutCopyWithImpl<$Res>
    implements $MerchantClusterOutCopyWith<$Res> {
  _$MerchantClusterOutCopyWithImpl(this._self, this._then);

  final MerchantClusterOut _self;
  final $Res Function(MerchantClusterOut) _then;

/// Create a copy of MerchantClusterOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? batchId = null,Object? canonicalName = null,Object? memberCount = null,Object? transactionCount = null,Object? sampleMerchants = null,Object? status = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(MerchantClusterOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,batchId: null == batchId ? _self.batchId : batchId // ignore: cast_nullable_to_non_nullable
as String,canonicalName: null == canonicalName ? _self.canonicalName : canonicalName // ignore: cast_nullable_to_non_nullable
as String,memberCount: null == memberCount ? _self.memberCount : memberCount // ignore: cast_nullable_to_non_nullable
as int,transactionCount: null == transactionCount ? _self.transactionCount : transactionCount // ignore: cast_nullable_to_non_nullable
as int,sampleMerchants: null == sampleMerchants ? _self.sampleMerchants : sampleMerchants // ignore: cast_nullable_to_non_nullable
as List<String>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [MerchantClusterOut].
extension MerchantClusterOutPatterns on MerchantClusterOut {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MerchantClusterOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MerchantClusterOut() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MerchantClusterOut value)  $default,){
final _that = this;
switch (_that) {
case _MerchantClusterOut():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MerchantClusterOut value)?  $default,){
final _that = this;
switch (_that) {
case _MerchantClusterOut() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'batch_id')  String batchId, @JsonKey(name: 'canonical_name')  String canonicalName, @JsonKey(name: 'member_count')  int memberCount, @JsonKey(name: 'transaction_count')  int transactionCount, @JsonKey(name: 'sample_merchants')  List<String> sampleMerchants,  String status, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MerchantClusterOut() when $default != null:
return $default(_that.id,_that.batchId,_that.canonicalName,_that.memberCount,_that.transactionCount,_that.sampleMerchants,_that.status,_that.createdAt,_that.updatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'batch_id')  String batchId, @JsonKey(name: 'canonical_name')  String canonicalName, @JsonKey(name: 'member_count')  int memberCount, @JsonKey(name: 'transaction_count')  int transactionCount, @JsonKey(name: 'sample_merchants')  List<String> sampleMerchants,  String status, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _MerchantClusterOut():
return $default(_that.id,_that.batchId,_that.canonicalName,_that.memberCount,_that.transactionCount,_that.sampleMerchants,_that.status,_that.createdAt,_that.updatedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'batch_id')  String batchId, @JsonKey(name: 'canonical_name')  String canonicalName, @JsonKey(name: 'member_count')  int memberCount, @JsonKey(name: 'transaction_count')  int transactionCount, @JsonKey(name: 'sample_merchants')  List<String> sampleMerchants,  String status, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _MerchantClusterOut() when $default != null:
return $default(_that.id,_that.batchId,_that.canonicalName,_that.memberCount,_that.transactionCount,_that.sampleMerchants,_that.status,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MerchantClusterOut implements MerchantClusterOut {
  const _MerchantClusterOut({required this.id, @JsonKey(name: 'batch_id') this.batchId = '', @JsonKey(name: 'canonical_name') this.canonicalName = '', @JsonKey(name: 'member_count') this.memberCount = 0, @JsonKey(name: 'transaction_count') this.transactionCount = 0, @JsonKey(name: 'sample_merchants')  List<String> sampleMerchants = const <String>[], this.status = 'pending', @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt}): _sampleMerchants = sampleMerchants;
  factory _MerchantClusterOut.fromJson(Map<String, dynamic> json) => _$MerchantClusterOutFromJson(json);

@override final  String id;
@override@JsonKey(name: 'batch_id') final  String batchId;
@override@JsonKey(name: 'canonical_name') final  String canonicalName;
@override@JsonKey(name: 'member_count') final  int memberCount;
@override@JsonKey(name: 'transaction_count') final  int transactionCount;
 final  List<String> _sampleMerchants;
@override@JsonKey(name: 'sample_merchants') List<String> get sampleMerchants {
  if (_sampleMerchants is EqualUnmodifiableListView) return _sampleMerchants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sampleMerchants);
}

@override@JsonKey() final  String status;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;

/// Create a copy of MerchantClusterOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MerchantClusterOutCopyWith<_MerchantClusterOut> get copyWith => __$MerchantClusterOutCopyWithImpl<_MerchantClusterOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MerchantClusterOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MerchantClusterOut&&(identical(other.id, id) || other.id == id)&&(identical(other.batchId, batchId) || other.batchId == batchId)&&(identical(other.canonicalName, canonicalName) || other.canonicalName == canonicalName)&&(identical(other.memberCount, memberCount) || other.memberCount == memberCount)&&(identical(other.transactionCount, transactionCount) || other.transactionCount == transactionCount)&&const DeepCollectionEquality().equals(other.sampleMerchants, _sampleMerchants)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,batchId,canonicalName,memberCount,transactionCount,const DeepCollectionEquality().hash(_sampleMerchants),status,createdAt,updatedAt);
}

@override
String toString() {
    return 'MerchantClusterOut(id: $id, batchId: $batchId, canonicalName: $canonicalName, memberCount: $memberCount, transactionCount: $transactionCount, sampleMerchants: $sampleMerchants, status: $status, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$MerchantClusterOutCopyWith<$Res> implements $MerchantClusterOutCopyWith<$Res> {
  factory _$MerchantClusterOutCopyWith(_MerchantClusterOut value, $Res Function(_MerchantClusterOut) _then) = __$MerchantClusterOutCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'batch_id') String batchId,@JsonKey(name: 'canonical_name') String canonicalName,@JsonKey(name: 'member_count') int memberCount,@JsonKey(name: 'transaction_count') int transactionCount,@JsonKey(name: 'sample_merchants') List<String> sampleMerchants, String status,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class __$MerchantClusterOutCopyWithImpl<$Res>
    implements _$MerchantClusterOutCopyWith<$Res> {
  __$MerchantClusterOutCopyWithImpl(this._self, this._then);

  final _MerchantClusterOut _self;
  final $Res Function(_MerchantClusterOut) _then;

/// Create a copy of MerchantClusterOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? batchId = null,Object? canonicalName = null,Object? memberCount = null,Object? transactionCount = null,Object? sampleMerchants = null,Object? status = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_MerchantClusterOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,batchId: null == batchId ? _self.batchId : batchId // ignore: cast_nullable_to_non_nullable
as String,canonicalName: null == canonicalName ? _self.canonicalName : canonicalName // ignore: cast_nullable_to_non_nullable
as String,memberCount: null == memberCount ? _self.memberCount : memberCount // ignore: cast_nullable_to_non_nullable
as int,transactionCount: null == transactionCount ? _self.transactionCount : transactionCount // ignore: cast_nullable_to_non_nullable
as int,sampleMerchants: null == sampleMerchants ? _self._sampleMerchants : sampleMerchants // ignore: cast_nullable_to_non_nullable
as List<String>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$NormalizationRuleOut {

 String get id;@JsonKey(name: 'batch_id') String get batchId;@JsonKey(name: 'cluster_id') String get clusterId; List<String> get pattern; String get replacement;@JsonKey(name: 'target_field') String get targetField;@JsonKey(name: 'category_id') String get categoryId; String get status; bool get active;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt;
/// Create a copy of NormalizationRuleOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NormalizationRuleOutCopyWith<NormalizationRuleOut> get copyWith => _$NormalizationRuleOutCopyWithImpl<NormalizationRuleOut>(this as NormalizationRuleOut, _$identity);

  /// Serializes this NormalizationRuleOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NormalizationRuleOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NormalizationRuleOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.batchId, _this.batchId) || other.batchId == _this.batchId)&&(identical(other.clusterId, _this.clusterId) || other.clusterId == _this.clusterId)&&const DeepCollectionEquality().equals(other.pattern, _this.pattern)&&(identical(other.replacement, _this.replacement) || other.replacement == _this.replacement)&&(identical(other.targetField, _this.targetField) || other.targetField == _this.targetField)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NormalizationRuleOut;
  return Object.hash(runtimeType,_this.id,_this.batchId,_this.clusterId,const DeepCollectionEquality().hash(_this.pattern),_this.replacement,_this.targetField,_this.categoryId,_this.status,_this.active,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as NormalizationRuleOut;
  return 'NormalizationRuleOut(id: ${_this.id}, batchId: ${_this.batchId}, clusterId: ${_this.clusterId}, pattern: ${_this.pattern}, replacement: ${_this.replacement}, targetField: ${_this.targetField}, categoryId: ${_this.categoryId}, status: ${_this.status}, active: ${_this.active}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $NormalizationRuleOutCopyWith<$Res>  {
  factory $NormalizationRuleOutCopyWith(NormalizationRuleOut value, $Res Function(NormalizationRuleOut) _then) = _$NormalizationRuleOutCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'batch_id') String batchId,@JsonKey(name: 'cluster_id') String clusterId, List<String> pattern, String replacement,@JsonKey(name: 'target_field') String targetField,@JsonKey(name: 'category_id') String categoryId, String status, bool active,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class _$NormalizationRuleOutCopyWithImpl<$Res>
    implements $NormalizationRuleOutCopyWith<$Res> {
  _$NormalizationRuleOutCopyWithImpl(this._self, this._then);

  final NormalizationRuleOut _self;
  final $Res Function(NormalizationRuleOut) _then;

/// Create a copy of NormalizationRuleOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? batchId = null,Object? clusterId = null,Object? pattern = null,Object? replacement = null,Object? targetField = null,Object? categoryId = null,Object? status = null,Object? active = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(NormalizationRuleOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,batchId: null == batchId ? _self.batchId : batchId // ignore: cast_nullable_to_non_nullable
as String,clusterId: null == clusterId ? _self.clusterId : clusterId // ignore: cast_nullable_to_non_nullable
as String,pattern: null == pattern ? _self.pattern : pattern // ignore: cast_nullable_to_non_nullable
as List<String>,replacement: null == replacement ? _self.replacement : replacement // ignore: cast_nullable_to_non_nullable
as String,targetField: null == targetField ? _self.targetField : targetField // ignore: cast_nullable_to_non_nullable
as String,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [NormalizationRuleOut].
extension NormalizationRuleOutPatterns on NormalizationRuleOut {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NormalizationRuleOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NormalizationRuleOut() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NormalizationRuleOut value)  $default,){
final _that = this;
switch (_that) {
case _NormalizationRuleOut():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NormalizationRuleOut value)?  $default,){
final _that = this;
switch (_that) {
case _NormalizationRuleOut() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'batch_id')  String batchId, @JsonKey(name: 'cluster_id')  String clusterId,  List<String> pattern,  String replacement, @JsonKey(name: 'target_field')  String targetField, @JsonKey(name: 'category_id')  String categoryId,  String status,  bool active, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NormalizationRuleOut() when $default != null:
return $default(_that.id,_that.batchId,_that.clusterId,_that.pattern,_that.replacement,_that.targetField,_that.categoryId,_that.status,_that.active,_that.createdAt,_that.updatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'batch_id')  String batchId, @JsonKey(name: 'cluster_id')  String clusterId,  List<String> pattern,  String replacement, @JsonKey(name: 'target_field')  String targetField, @JsonKey(name: 'category_id')  String categoryId,  String status,  bool active, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _NormalizationRuleOut():
return $default(_that.id,_that.batchId,_that.clusterId,_that.pattern,_that.replacement,_that.targetField,_that.categoryId,_that.status,_that.active,_that.createdAt,_that.updatedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'batch_id')  String batchId, @JsonKey(name: 'cluster_id')  String clusterId,  List<String> pattern,  String replacement, @JsonKey(name: 'target_field')  String targetField, @JsonKey(name: 'category_id')  String categoryId,  String status,  bool active, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _NormalizationRuleOut() when $default != null:
return $default(_that.id,_that.batchId,_that.clusterId,_that.pattern,_that.replacement,_that.targetField,_that.categoryId,_that.status,_that.active,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NormalizationRuleOut implements NormalizationRuleOut {
  const _NormalizationRuleOut({required this.id, @JsonKey(name: 'batch_id') this.batchId = '', @JsonKey(name: 'cluster_id') this.clusterId = '',  List<String> pattern = const <String>[], this.replacement = '', @JsonKey(name: 'target_field') this.targetField = 'merchant', @JsonKey(name: 'category_id') this.categoryId = '', this.status = 'active', this.active = true, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt}): _pattern = pattern;
  factory _NormalizationRuleOut.fromJson(Map<String, dynamic> json) => _$NormalizationRuleOutFromJson(json);

@override final  String id;
@override@JsonKey(name: 'batch_id') final  String batchId;
@override@JsonKey(name: 'cluster_id') final  String clusterId;
 final  List<String> _pattern;
@override@JsonKey() List<String> get pattern {
  if (_pattern is EqualUnmodifiableListView) return _pattern;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pattern);
}

@override@JsonKey() final  String replacement;
@override@JsonKey(name: 'target_field') final  String targetField;
@override@JsonKey(name: 'category_id') final  String categoryId;
@override@JsonKey() final  String status;
@override@JsonKey() final  bool active;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;

/// Create a copy of NormalizationRuleOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NormalizationRuleOutCopyWith<_NormalizationRuleOut> get copyWith => __$NormalizationRuleOutCopyWithImpl<_NormalizationRuleOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NormalizationRuleOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NormalizationRuleOut&&(identical(other.id, id) || other.id == id)&&(identical(other.batchId, batchId) || other.batchId == batchId)&&(identical(other.clusterId, clusterId) || other.clusterId == clusterId)&&const DeepCollectionEquality().equals(other.pattern, _pattern)&&(identical(other.replacement, replacement) || other.replacement == replacement)&&(identical(other.targetField, targetField) || other.targetField == targetField)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.status, status) || other.status == status)&&(identical(other.active, active) || other.active == active)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,batchId,clusterId,const DeepCollectionEquality().hash(_pattern),replacement,targetField,categoryId,status,active,createdAt,updatedAt);
}

@override
String toString() {
    return 'NormalizationRuleOut(id: $id, batchId: $batchId, clusterId: $clusterId, pattern: $pattern, replacement: $replacement, targetField: $targetField, categoryId: $categoryId, status: $status, active: $active, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$NormalizationRuleOutCopyWith<$Res> implements $NormalizationRuleOutCopyWith<$Res> {
  factory _$NormalizationRuleOutCopyWith(_NormalizationRuleOut value, $Res Function(_NormalizationRuleOut) _then) = __$NormalizationRuleOutCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'batch_id') String batchId,@JsonKey(name: 'cluster_id') String clusterId, List<String> pattern, String replacement,@JsonKey(name: 'target_field') String targetField,@JsonKey(name: 'category_id') String categoryId, String status, bool active,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class __$NormalizationRuleOutCopyWithImpl<$Res>
    implements _$NormalizationRuleOutCopyWith<$Res> {
  __$NormalizationRuleOutCopyWithImpl(this._self, this._then);

  final _NormalizationRuleOut _self;
  final $Res Function(_NormalizationRuleOut) _then;

/// Create a copy of NormalizationRuleOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? batchId = null,Object? clusterId = null,Object? pattern = null,Object? replacement = null,Object? targetField = null,Object? categoryId = null,Object? status = null,Object? active = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_NormalizationRuleOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,batchId: null == batchId ? _self.batchId : batchId // ignore: cast_nullable_to_non_nullable
as String,clusterId: null == clusterId ? _self.clusterId : clusterId // ignore: cast_nullable_to_non_nullable
as String,pattern: null == pattern ? _self._pattern : pattern // ignore: cast_nullable_to_non_nullable
as List<String>,replacement: null == replacement ? _self.replacement : replacement // ignore: cast_nullable_to_non_nullable
as String,targetField: null == targetField ? _self.targetField : targetField // ignore: cast_nullable_to_non_nullable
as String,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$ClusterAcceptRequest {

@JsonKey(name: 'canonical_name') String get canonicalName;@JsonKey(name: 'category_id') String? get categoryId;
/// Create a copy of ClusterAcceptRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClusterAcceptRequestCopyWith<ClusterAcceptRequest> get copyWith => _$ClusterAcceptRequestCopyWithImpl<ClusterAcceptRequest>(this as ClusterAcceptRequest, _$identity);

  /// Serializes this ClusterAcceptRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ClusterAcceptRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClusterAcceptRequest&&(identical(other.canonicalName, _this.canonicalName) || other.canonicalName == _this.canonicalName)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ClusterAcceptRequest;
  return Object.hash(runtimeType,_this.canonicalName,_this.categoryId);
}

@override
String toString() {
  final _this = this as ClusterAcceptRequest;
  return 'ClusterAcceptRequest(canonicalName: ${_this.canonicalName}, categoryId: ${_this.categoryId})';
}


}

/// @nodoc
abstract mixin class $ClusterAcceptRequestCopyWith<$Res>  {
  factory $ClusterAcceptRequestCopyWith(ClusterAcceptRequest value, $Res Function(ClusterAcceptRequest) _then) = _$ClusterAcceptRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'canonical_name') String canonicalName,@JsonKey(name: 'category_id') String? categoryId
});




}
/// @nodoc
class _$ClusterAcceptRequestCopyWithImpl<$Res>
    implements $ClusterAcceptRequestCopyWith<$Res> {
  _$ClusterAcceptRequestCopyWithImpl(this._self, this._then);

  final ClusterAcceptRequest _self;
  final $Res Function(ClusterAcceptRequest) _then;

/// Create a copy of ClusterAcceptRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? canonicalName = null,Object? categoryId = freezed,}) {
  return _then(ClusterAcceptRequest(
canonicalName: null == canonicalName ? _self.canonicalName : canonicalName // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ClusterAcceptRequest].
extension ClusterAcceptRequestPatterns on ClusterAcceptRequest {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClusterAcceptRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClusterAcceptRequest() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClusterAcceptRequest value)  $default,){
final _that = this;
switch (_that) {
case _ClusterAcceptRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClusterAcceptRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ClusterAcceptRequest() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'canonical_name')  String canonicalName, @JsonKey(name: 'category_id')  String? categoryId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClusterAcceptRequest() when $default != null:
return $default(_that.canonicalName,_that.categoryId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'canonical_name')  String canonicalName, @JsonKey(name: 'category_id')  String? categoryId)  $default,) {final _that = this;
switch (_that) {
case _ClusterAcceptRequest():
return $default(_that.canonicalName,_that.categoryId);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'canonical_name')  String canonicalName, @JsonKey(name: 'category_id')  String? categoryId)?  $default,) {final _that = this;
switch (_that) {
case _ClusterAcceptRequest() when $default != null:
return $default(_that.canonicalName,_that.categoryId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClusterAcceptRequest implements ClusterAcceptRequest {
  const _ClusterAcceptRequest({@JsonKey(name: 'canonical_name') required this.canonicalName, @JsonKey(name: 'category_id') this.categoryId});
  factory _ClusterAcceptRequest.fromJson(Map<String, dynamic> json) => _$ClusterAcceptRequestFromJson(json);

@override@JsonKey(name: 'canonical_name') final  String canonicalName;
@override@JsonKey(name: 'category_id') final  String? categoryId;

/// Create a copy of ClusterAcceptRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClusterAcceptRequestCopyWith<_ClusterAcceptRequest> get copyWith => __$ClusterAcceptRequestCopyWithImpl<_ClusterAcceptRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClusterAcceptRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClusterAcceptRequest&&(identical(other.canonicalName, canonicalName) || other.canonicalName == canonicalName)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,canonicalName,categoryId);
}

@override
String toString() {
    return 'ClusterAcceptRequest(canonicalName: $canonicalName, categoryId: $categoryId)';
}


}

/// @nodoc
abstract mixin class _$ClusterAcceptRequestCopyWith<$Res> implements $ClusterAcceptRequestCopyWith<$Res> {
  factory _$ClusterAcceptRequestCopyWith(_ClusterAcceptRequest value, $Res Function(_ClusterAcceptRequest) _then) = __$ClusterAcceptRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'canonical_name') String canonicalName,@JsonKey(name: 'category_id') String? categoryId
});




}
/// @nodoc
class __$ClusterAcceptRequestCopyWithImpl<$Res>
    implements _$ClusterAcceptRequestCopyWith<$Res> {
  __$ClusterAcceptRequestCopyWithImpl(this._self, this._then);

  final _ClusterAcceptRequest _self;
  final $Res Function(_ClusterAcceptRequest) _then;

/// Create a copy of ClusterAcceptRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? canonicalName = null,Object? categoryId = freezed,}) {
  return _then(_ClusterAcceptRequest(
canonicalName: null == canonicalName ? _self.canonicalName : canonicalName // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$EnvelopeOutV2 {

 String get id;@JsonKey(name: 'groupId') String get groupId; String get name; String get kind;@JsonKey(name: 'targetAmount') String get targetAmount; String get currency;@JsonKey(name: 'fundingAccountId') String get fundingAccountId;@JsonKey(name: 'currentBalance') String get currentBalance;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? get dueDate; String get status; String get cadence;@JsonKey(name: 'amountPerOccurrence') String get amountPerOccurrence;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? get startDate;@JsonKey(name: 'rolloverSurplus') bool get rolloverSurplus;@JsonKey(name: 'rolloverBalance') String get rolloverBalance; String get notes;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt;
/// Create a copy of EnvelopeOutV2
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnvelopeOutV2CopyWith<EnvelopeOutV2> get copyWith => _$EnvelopeOutV2CopyWithImpl<EnvelopeOutV2>(this as EnvelopeOutV2, _$identity);

  /// Serializes this EnvelopeOutV2 to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EnvelopeOutV2;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EnvelopeOutV2&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.targetAmount, _this.targetAmount) || other.targetAmount == _this.targetAmount)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.fundingAccountId, _this.fundingAccountId) || other.fundingAccountId == _this.fundingAccountId)&&(identical(other.currentBalance, _this.currentBalance) || other.currentBalance == _this.currentBalance)&&(identical(other.dueDate, _this.dueDate) || other.dueDate == _this.dueDate)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.cadence, _this.cadence) || other.cadence == _this.cadence)&&(identical(other.amountPerOccurrence, _this.amountPerOccurrence) || other.amountPerOccurrence == _this.amountPerOccurrence)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.rolloverSurplus, _this.rolloverSurplus) || other.rolloverSurplus == _this.rolloverSurplus)&&(identical(other.rolloverBalance, _this.rolloverBalance) || other.rolloverBalance == _this.rolloverBalance)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EnvelopeOutV2;
  return Object.hash(runtimeType,_this.id,_this.groupId,_this.name,_this.kind,_this.targetAmount,_this.currency,_this.fundingAccountId,_this.currentBalance,_this.dueDate,_this.status,_this.cadence,_this.amountPerOccurrence,_this.startDate,_this.rolloverSurplus,_this.rolloverBalance,_this.notes,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as EnvelopeOutV2;
  return 'EnvelopeOutV2(id: ${_this.id}, groupId: ${_this.groupId}, name: ${_this.name}, kind: ${_this.kind}, targetAmount: ${_this.targetAmount}, currency: ${_this.currency}, fundingAccountId: ${_this.fundingAccountId}, currentBalance: ${_this.currentBalance}, dueDate: ${_this.dueDate}, status: ${_this.status}, cadence: ${_this.cadence}, amountPerOccurrence: ${_this.amountPerOccurrence}, startDate: ${_this.startDate}, rolloverSurplus: ${_this.rolloverSurplus}, rolloverBalance: ${_this.rolloverBalance}, notes: ${_this.notes}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $EnvelopeOutV2CopyWith<$Res>  {
  factory $EnvelopeOutV2CopyWith(EnvelopeOutV2 value, $Res Function(EnvelopeOutV2) _then) = _$EnvelopeOutV2CopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'groupId') String groupId, String name, String kind,@JsonKey(name: 'targetAmount') String targetAmount, String currency,@JsonKey(name: 'fundingAccountId') String fundingAccountId,@JsonKey(name: 'currentBalance') String currentBalance,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? dueDate, String status, String cadence,@JsonKey(name: 'amountPerOccurrence') String amountPerOccurrence,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? startDate,@JsonKey(name: 'rolloverSurplus') bool rolloverSurplus,@JsonKey(name: 'rolloverBalance') String rolloverBalance, String notes,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class _$EnvelopeOutV2CopyWithImpl<$Res>
    implements $EnvelopeOutV2CopyWith<$Res> {
  _$EnvelopeOutV2CopyWithImpl(this._self, this._then);

  final EnvelopeOutV2 _self;
  final $Res Function(EnvelopeOutV2) _then;

/// Create a copy of EnvelopeOutV2
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? groupId = null,Object? name = null,Object? kind = null,Object? targetAmount = null,Object? currency = null,Object? fundingAccountId = null,Object? currentBalance = null,Object? dueDate = freezed,Object? status = null,Object? cadence = null,Object? amountPerOccurrence = null,Object? startDate = freezed,Object? rolloverSurplus = null,Object? rolloverBalance = null,Object? notes = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(EnvelopeOutV2(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,targetAmount: null == targetAmount ? _self.targetAmount : targetAmount // ignore: cast_nullable_to_non_nullable
as String,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,fundingAccountId: null == fundingAccountId ? _self.fundingAccountId : fundingAccountId // ignore: cast_nullable_to_non_nullable
as String,currentBalance: null == currentBalance ? _self.currentBalance : currentBalance // ignore: cast_nullable_to_non_nullable
as String,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as DateTime?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,cadence: null == cadence ? _self.cadence : cadence // ignore: cast_nullable_to_non_nullable
as String,amountPerOccurrence: null == amountPerOccurrence ? _self.amountPerOccurrence : amountPerOccurrence // ignore: cast_nullable_to_non_nullable
as String,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,rolloverSurplus: null == rolloverSurplus ? _self.rolloverSurplus : rolloverSurplus // ignore: cast_nullable_to_non_nullable
as bool,rolloverBalance: null == rolloverBalance ? _self.rolloverBalance : rolloverBalance // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [EnvelopeOutV2].
extension EnvelopeOutV2Patterns on EnvelopeOutV2 {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EnvelopeOutV2 value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EnvelopeOutV2() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EnvelopeOutV2 value)  $default,){
final _that = this;
switch (_that) {
case _EnvelopeOutV2():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EnvelopeOutV2 value)?  $default,){
final _that = this;
switch (_that) {
case _EnvelopeOutV2() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'groupId')  String groupId,  String name,  String kind, @JsonKey(name: 'targetAmount')  String targetAmount,  String currency, @JsonKey(name: 'fundingAccountId')  String fundingAccountId, @JsonKey(name: 'currentBalance')  String currentBalance, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? dueDate,  String status,  String cadence, @JsonKey(name: 'amountPerOccurrence')  String amountPerOccurrence, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? startDate, @JsonKey(name: 'rolloverSurplus')  bool rolloverSurplus, @JsonKey(name: 'rolloverBalance')  String rolloverBalance,  String notes, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EnvelopeOutV2() when $default != null:
return $default(_that.id,_that.groupId,_that.name,_that.kind,_that.targetAmount,_that.currency,_that.fundingAccountId,_that.currentBalance,_that.dueDate,_that.status,_that.cadence,_that.amountPerOccurrence,_that.startDate,_that.rolloverSurplus,_that.rolloverBalance,_that.notes,_that.createdAt,_that.updatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'groupId')  String groupId,  String name,  String kind, @JsonKey(name: 'targetAmount')  String targetAmount,  String currency, @JsonKey(name: 'fundingAccountId')  String fundingAccountId, @JsonKey(name: 'currentBalance')  String currentBalance, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? dueDate,  String status,  String cadence, @JsonKey(name: 'amountPerOccurrence')  String amountPerOccurrence, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? startDate, @JsonKey(name: 'rolloverSurplus')  bool rolloverSurplus, @JsonKey(name: 'rolloverBalance')  String rolloverBalance,  String notes, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _EnvelopeOutV2():
return $default(_that.id,_that.groupId,_that.name,_that.kind,_that.targetAmount,_that.currency,_that.fundingAccountId,_that.currentBalance,_that.dueDate,_that.status,_that.cadence,_that.amountPerOccurrence,_that.startDate,_that.rolloverSurplus,_that.rolloverBalance,_that.notes,_that.createdAt,_that.updatedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'groupId')  String groupId,  String name,  String kind, @JsonKey(name: 'targetAmount')  String targetAmount,  String currency, @JsonKey(name: 'fundingAccountId')  String fundingAccountId, @JsonKey(name: 'currentBalance')  String currentBalance, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? dueDate,  String status,  String cadence, @JsonKey(name: 'amountPerOccurrence')  String amountPerOccurrence, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? startDate, @JsonKey(name: 'rolloverSurplus')  bool rolloverSurplus, @JsonKey(name: 'rolloverBalance')  String rolloverBalance,  String notes, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _EnvelopeOutV2() when $default != null:
return $default(_that.id,_that.groupId,_that.name,_that.kind,_that.targetAmount,_that.currency,_that.fundingAccountId,_that.currentBalance,_that.dueDate,_that.status,_that.cadence,_that.amountPerOccurrence,_that.startDate,_that.rolloverSurplus,_that.rolloverBalance,_that.notes,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EnvelopeOutV2 implements EnvelopeOutV2 {
  const _EnvelopeOutV2({required this.id, @JsonKey(name: 'groupId') this.groupId = '', this.name = '', this.kind = 'expense', @JsonKey(name: 'targetAmount') this.targetAmount = '0', this.currency = 'EUR', @JsonKey(name: 'fundingAccountId') this.fundingAccountId = '', @JsonKey(name: 'currentBalance') this.currentBalance = '0', @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) this.dueDate, this.status = 'active', this.cadence = 'monthly', @JsonKey(name: 'amountPerOccurrence') this.amountPerOccurrence = '0', @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) this.startDate, @JsonKey(name: 'rolloverSurplus') this.rolloverSurplus = false, @JsonKey(name: 'rolloverBalance') this.rolloverBalance = '0', this.notes = '', @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt});
  factory _EnvelopeOutV2.fromJson(Map<String, dynamic> json) => _$EnvelopeOutV2FromJson(json);

@override final  String id;
@override@JsonKey(name: 'groupId') final  String groupId;
@override@JsonKey() final  String name;
@override@JsonKey() final  String kind;
@override@JsonKey(name: 'targetAmount') final  String targetAmount;
@override@JsonKey() final  String currency;
@override@JsonKey(name: 'fundingAccountId') final  String fundingAccountId;
@override@JsonKey(name: 'currentBalance') final  String currentBalance;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) final  DateTime? dueDate;
@override@JsonKey() final  String status;
@override@JsonKey() final  String cadence;
@override@JsonKey(name: 'amountPerOccurrence') final  String amountPerOccurrence;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) final  DateTime? startDate;
@override@JsonKey(name: 'rolloverSurplus') final  bool rolloverSurplus;
@override@JsonKey(name: 'rolloverBalance') final  String rolloverBalance;
@override@JsonKey() final  String notes;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;

/// Create a copy of EnvelopeOutV2
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EnvelopeOutV2CopyWith<_EnvelopeOutV2> get copyWith => __$EnvelopeOutV2CopyWithImpl<_EnvelopeOutV2>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EnvelopeOutV2ToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EnvelopeOutV2&&(identical(other.id, id) || other.id == id)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.name, name) || other.name == name)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.targetAmount, targetAmount) || other.targetAmount == targetAmount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.fundingAccountId, fundingAccountId) || other.fundingAccountId == fundingAccountId)&&(identical(other.currentBalance, currentBalance) || other.currentBalance == currentBalance)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.cadence, cadence) || other.cadence == cadence)&&(identical(other.amountPerOccurrence, amountPerOccurrence) || other.amountPerOccurrence == amountPerOccurrence)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.rolloverSurplus, rolloverSurplus) || other.rolloverSurplus == rolloverSurplus)&&(identical(other.rolloverBalance, rolloverBalance) || other.rolloverBalance == rolloverBalance)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,groupId,name,kind,targetAmount,currency,fundingAccountId,currentBalance,dueDate,status,cadence,amountPerOccurrence,startDate,rolloverSurplus,rolloverBalance,notes,createdAt,updatedAt);
}

@override
String toString() {
    return 'EnvelopeOutV2(id: $id, groupId: $groupId, name: $name, kind: $kind, targetAmount: $targetAmount, currency: $currency, fundingAccountId: $fundingAccountId, currentBalance: $currentBalance, dueDate: $dueDate, status: $status, cadence: $cadence, amountPerOccurrence: $amountPerOccurrence, startDate: $startDate, rolloverSurplus: $rolloverSurplus, rolloverBalance: $rolloverBalance, notes: $notes, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$EnvelopeOutV2CopyWith<$Res> implements $EnvelopeOutV2CopyWith<$Res> {
  factory _$EnvelopeOutV2CopyWith(_EnvelopeOutV2 value, $Res Function(_EnvelopeOutV2) _then) = __$EnvelopeOutV2CopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'groupId') String groupId, String name, String kind,@JsonKey(name: 'targetAmount') String targetAmount, String currency,@JsonKey(name: 'fundingAccountId') String fundingAccountId,@JsonKey(name: 'currentBalance') String currentBalance,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? dueDate, String status, String cadence,@JsonKey(name: 'amountPerOccurrence') String amountPerOccurrence,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? startDate,@JsonKey(name: 'rolloverSurplus') bool rolloverSurplus,@JsonKey(name: 'rolloverBalance') String rolloverBalance, String notes,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class __$EnvelopeOutV2CopyWithImpl<$Res>
    implements _$EnvelopeOutV2CopyWith<$Res> {
  __$EnvelopeOutV2CopyWithImpl(this._self, this._then);

  final _EnvelopeOutV2 _self;
  final $Res Function(_EnvelopeOutV2) _then;

/// Create a copy of EnvelopeOutV2
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? groupId = null,Object? name = null,Object? kind = null,Object? targetAmount = null,Object? currency = null,Object? fundingAccountId = null,Object? currentBalance = null,Object? dueDate = freezed,Object? status = null,Object? cadence = null,Object? amountPerOccurrence = null,Object? startDate = freezed,Object? rolloverSurplus = null,Object? rolloverBalance = null,Object? notes = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_EnvelopeOutV2(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,targetAmount: null == targetAmount ? _self.targetAmount : targetAmount // ignore: cast_nullable_to_non_nullable
as String,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,fundingAccountId: null == fundingAccountId ? _self.fundingAccountId : fundingAccountId // ignore: cast_nullable_to_non_nullable
as String,currentBalance: null == currentBalance ? _self.currentBalance : currentBalance // ignore: cast_nullable_to_non_nullable
as String,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as DateTime?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,cadence: null == cadence ? _self.cadence : cadence // ignore: cast_nullable_to_non_nullable
as String,amountPerOccurrence: null == amountPerOccurrence ? _self.amountPerOccurrence : amountPerOccurrence // ignore: cast_nullable_to_non_nullable
as String,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,rolloverSurplus: null == rolloverSurplus ? _self.rolloverSurplus : rolloverSurplus // ignore: cast_nullable_to_non_nullable
as bool,rolloverBalance: null == rolloverBalance ? _self.rolloverBalance : rolloverBalance // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$EnvelopeCreate {

 String get name; String get kind;@JsonKey(name: 'targetAmount') String get targetAmount; String get currency;@JsonKey(name: 'fundingAccountId') String get fundingAccountId;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? get dueDate; String get cadence;@JsonKey(name: 'amountPerOccurrence') String get amountPerOccurrence;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? get startDate;@JsonKey(name: 'rolloverSurplus') bool get rolloverSurplus; String? get notes;
/// Create a copy of EnvelopeCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnvelopeCreateCopyWith<EnvelopeCreate> get copyWith => _$EnvelopeCreateCopyWithImpl<EnvelopeCreate>(this as EnvelopeCreate, _$identity);

  /// Serializes this EnvelopeCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EnvelopeCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EnvelopeCreate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.targetAmount, _this.targetAmount) || other.targetAmount == _this.targetAmount)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.fundingAccountId, _this.fundingAccountId) || other.fundingAccountId == _this.fundingAccountId)&&(identical(other.dueDate, _this.dueDate) || other.dueDate == _this.dueDate)&&(identical(other.cadence, _this.cadence) || other.cadence == _this.cadence)&&(identical(other.amountPerOccurrence, _this.amountPerOccurrence) || other.amountPerOccurrence == _this.amountPerOccurrence)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.rolloverSurplus, _this.rolloverSurplus) || other.rolloverSurplus == _this.rolloverSurplus)&&(identical(other.notes, _this.notes) || other.notes == _this.notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EnvelopeCreate;
  return Object.hash(runtimeType,_this.name,_this.kind,_this.targetAmount,_this.currency,_this.fundingAccountId,_this.dueDate,_this.cadence,_this.amountPerOccurrence,_this.startDate,_this.rolloverSurplus,_this.notes);
}

@override
String toString() {
  final _this = this as EnvelopeCreate;
  return 'EnvelopeCreate(name: ${_this.name}, kind: ${_this.kind}, targetAmount: ${_this.targetAmount}, currency: ${_this.currency}, fundingAccountId: ${_this.fundingAccountId}, dueDate: ${_this.dueDate}, cadence: ${_this.cadence}, amountPerOccurrence: ${_this.amountPerOccurrence}, startDate: ${_this.startDate}, rolloverSurplus: ${_this.rolloverSurplus}, notes: ${_this.notes})';
}


}

/// @nodoc
abstract mixin class $EnvelopeCreateCopyWith<$Res>  {
  factory $EnvelopeCreateCopyWith(EnvelopeCreate value, $Res Function(EnvelopeCreate) _then) = _$EnvelopeCreateCopyWithImpl;
@useResult
$Res call({
 String name, String kind,@JsonKey(name: 'targetAmount') String targetAmount, String currency,@JsonKey(name: 'fundingAccountId') String fundingAccountId,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? dueDate, String cadence,@JsonKey(name: 'amountPerOccurrence') String amountPerOccurrence,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? startDate,@JsonKey(name: 'rolloverSurplus') bool rolloverSurplus, String? notes
});




}
/// @nodoc
class _$EnvelopeCreateCopyWithImpl<$Res>
    implements $EnvelopeCreateCopyWith<$Res> {
  _$EnvelopeCreateCopyWithImpl(this._self, this._then);

  final EnvelopeCreate _self;
  final $Res Function(EnvelopeCreate) _then;

/// Create a copy of EnvelopeCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? kind = null,Object? targetAmount = null,Object? currency = null,Object? fundingAccountId = null,Object? dueDate = freezed,Object? cadence = null,Object? amountPerOccurrence = null,Object? startDate = freezed,Object? rolloverSurplus = null,Object? notes = freezed,}) {
  return _then(EnvelopeCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,targetAmount: null == targetAmount ? _self.targetAmount : targetAmount // ignore: cast_nullable_to_non_nullable
as String,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,fundingAccountId: null == fundingAccountId ? _self.fundingAccountId : fundingAccountId // ignore: cast_nullable_to_non_nullable
as String,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as DateTime?,cadence: null == cadence ? _self.cadence : cadence // ignore: cast_nullable_to_non_nullable
as String,amountPerOccurrence: null == amountPerOccurrence ? _self.amountPerOccurrence : amountPerOccurrence // ignore: cast_nullable_to_non_nullable
as String,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,rolloverSurplus: null == rolloverSurplus ? _self.rolloverSurplus : rolloverSurplus // ignore: cast_nullable_to_non_nullable
as bool,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [EnvelopeCreate].
extension EnvelopeCreatePatterns on EnvelopeCreate {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EnvelopeCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EnvelopeCreate() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EnvelopeCreate value)  $default,){
final _that = this;
switch (_that) {
case _EnvelopeCreate():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EnvelopeCreate value)?  $default,){
final _that = this;
switch (_that) {
case _EnvelopeCreate() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String kind, @JsonKey(name: 'targetAmount')  String targetAmount,  String currency, @JsonKey(name: 'fundingAccountId')  String fundingAccountId, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? dueDate,  String cadence, @JsonKey(name: 'amountPerOccurrence')  String amountPerOccurrence, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? startDate, @JsonKey(name: 'rolloverSurplus')  bool rolloverSurplus,  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EnvelopeCreate() when $default != null:
return $default(_that.name,_that.kind,_that.targetAmount,_that.currency,_that.fundingAccountId,_that.dueDate,_that.cadence,_that.amountPerOccurrence,_that.startDate,_that.rolloverSurplus,_that.notes);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String kind, @JsonKey(name: 'targetAmount')  String targetAmount,  String currency, @JsonKey(name: 'fundingAccountId')  String fundingAccountId, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? dueDate,  String cadence, @JsonKey(name: 'amountPerOccurrence')  String amountPerOccurrence, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? startDate, @JsonKey(name: 'rolloverSurplus')  bool rolloverSurplus,  String? notes)  $default,) {final _that = this;
switch (_that) {
case _EnvelopeCreate():
return $default(_that.name,_that.kind,_that.targetAmount,_that.currency,_that.fundingAccountId,_that.dueDate,_that.cadence,_that.amountPerOccurrence,_that.startDate,_that.rolloverSurplus,_that.notes);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String kind, @JsonKey(name: 'targetAmount')  String targetAmount,  String currency, @JsonKey(name: 'fundingAccountId')  String fundingAccountId, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? dueDate,  String cadence, @JsonKey(name: 'amountPerOccurrence')  String amountPerOccurrence, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? startDate, @JsonKey(name: 'rolloverSurplus')  bool rolloverSurplus,  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _EnvelopeCreate() when $default != null:
return $default(_that.name,_that.kind,_that.targetAmount,_that.currency,_that.fundingAccountId,_that.dueDate,_that.cadence,_that.amountPerOccurrence,_that.startDate,_that.rolloverSurplus,_that.notes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EnvelopeCreate implements EnvelopeCreate {
  const _EnvelopeCreate({required this.name, required this.kind, @JsonKey(name: 'targetAmount') required this.targetAmount, required this.currency, @JsonKey(name: 'fundingAccountId') required this.fundingAccountId, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateWithMidnightUTCOrNull) required this.dueDate, required this.cadence, @JsonKey(name: 'amountPerOccurrence') required this.amountPerOccurrence, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateWithMidnightUTCOrNull) this.startDate, @JsonKey(name: 'rolloverSurplus') this.rolloverSurplus = false, this.notes});
  factory _EnvelopeCreate.fromJson(Map<String, dynamic> json) => _$EnvelopeCreateFromJson(json);

@override final  String name;
@override final  String kind;
@override@JsonKey(name: 'targetAmount') final  String targetAmount;
@override final  String currency;
@override@JsonKey(name: 'fundingAccountId') final  String fundingAccountId;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateWithMidnightUTCOrNull) final  DateTime? dueDate;
@override final  String cadence;
@override@JsonKey(name: 'amountPerOccurrence') final  String amountPerOccurrence;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateWithMidnightUTCOrNull) final  DateTime? startDate;
@override@JsonKey(name: 'rolloverSurplus') final  bool rolloverSurplus;
@override final  String? notes;

/// Create a copy of EnvelopeCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EnvelopeCreateCopyWith<_EnvelopeCreate> get copyWith => __$EnvelopeCreateCopyWithImpl<_EnvelopeCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EnvelopeCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EnvelopeCreate&&(identical(other.name, name) || other.name == name)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.targetAmount, targetAmount) || other.targetAmount == targetAmount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.fundingAccountId, fundingAccountId) || other.fundingAccountId == fundingAccountId)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.cadence, cadence) || other.cadence == cadence)&&(identical(other.amountPerOccurrence, amountPerOccurrence) || other.amountPerOccurrence == amountPerOccurrence)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.rolloverSurplus, rolloverSurplus) || other.rolloverSurplus == rolloverSurplus)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,kind,targetAmount,currency,fundingAccountId,dueDate,cadence,amountPerOccurrence,startDate,rolloverSurplus,notes);
}

@override
String toString() {
    return 'EnvelopeCreate(name: $name, kind: $kind, targetAmount: $targetAmount, currency: $currency, fundingAccountId: $fundingAccountId, dueDate: $dueDate, cadence: $cadence, amountPerOccurrence: $amountPerOccurrence, startDate: $startDate, rolloverSurplus: $rolloverSurplus, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$EnvelopeCreateCopyWith<$Res> implements $EnvelopeCreateCopyWith<$Res> {
  factory _$EnvelopeCreateCopyWith(_EnvelopeCreate value, $Res Function(_EnvelopeCreate) _then) = __$EnvelopeCreateCopyWithImpl;
@override @useResult
$Res call({
 String name, String kind,@JsonKey(name: 'targetAmount') String targetAmount, String currency,@JsonKey(name: 'fundingAccountId') String fundingAccountId,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? dueDate, String cadence,@JsonKey(name: 'amountPerOccurrence') String amountPerOccurrence,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? startDate,@JsonKey(name: 'rolloverSurplus') bool rolloverSurplus, String? notes
});




}
/// @nodoc
class __$EnvelopeCreateCopyWithImpl<$Res>
    implements _$EnvelopeCreateCopyWith<$Res> {
  __$EnvelopeCreateCopyWithImpl(this._self, this._then);

  final _EnvelopeCreate _self;
  final $Res Function(_EnvelopeCreate) _then;

/// Create a copy of EnvelopeCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? kind = null,Object? targetAmount = null,Object? currency = null,Object? fundingAccountId = null,Object? dueDate = freezed,Object? cadence = null,Object? amountPerOccurrence = null,Object? startDate = freezed,Object? rolloverSurplus = null,Object? notes = freezed,}) {
  return _then(_EnvelopeCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,targetAmount: null == targetAmount ? _self.targetAmount : targetAmount // ignore: cast_nullable_to_non_nullable
as String,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,fundingAccountId: null == fundingAccountId ? _self.fundingAccountId : fundingAccountId // ignore: cast_nullable_to_non_nullable
as String,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as DateTime?,cadence: null == cadence ? _self.cadence : cadence // ignore: cast_nullable_to_non_nullable
as String,amountPerOccurrence: null == amountPerOccurrence ? _self.amountPerOccurrence : amountPerOccurrence // ignore: cast_nullable_to_non_nullable
as String,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,rolloverSurplus: null == rolloverSurplus ? _self.rolloverSurplus : rolloverSurplus // ignore: cast_nullable_to_non_nullable
as bool,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$EnvelopeUpdate {

 String? get name;@JsonKey(name: 'targetAmount') String? get targetAmount; String? get currency;@JsonKey(name: 'fundingAccountId') String? get fundingAccountId;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? get dueDate; String? get cadence;@JsonKey(name: 'amountPerOccurrence') String? get amountPerOccurrence;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? get startDate;@JsonKey(name: 'rolloverSurplus') bool? get rolloverSurplus; String? get notes;
/// Create a copy of EnvelopeUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnvelopeUpdateCopyWith<EnvelopeUpdate> get copyWith => _$EnvelopeUpdateCopyWithImpl<EnvelopeUpdate>(this as EnvelopeUpdate, _$identity);

  /// Serializes this EnvelopeUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EnvelopeUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EnvelopeUpdate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.targetAmount, _this.targetAmount) || other.targetAmount == _this.targetAmount)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.fundingAccountId, _this.fundingAccountId) || other.fundingAccountId == _this.fundingAccountId)&&(identical(other.dueDate, _this.dueDate) || other.dueDate == _this.dueDate)&&(identical(other.cadence, _this.cadence) || other.cadence == _this.cadence)&&(identical(other.amountPerOccurrence, _this.amountPerOccurrence) || other.amountPerOccurrence == _this.amountPerOccurrence)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.rolloverSurplus, _this.rolloverSurplus) || other.rolloverSurplus == _this.rolloverSurplus)&&(identical(other.notes, _this.notes) || other.notes == _this.notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EnvelopeUpdate;
  return Object.hash(runtimeType,_this.name,_this.targetAmount,_this.currency,_this.fundingAccountId,_this.dueDate,_this.cadence,_this.amountPerOccurrence,_this.startDate,_this.rolloverSurplus,_this.notes);
}

@override
String toString() {
  final _this = this as EnvelopeUpdate;
  return 'EnvelopeUpdate(name: ${_this.name}, targetAmount: ${_this.targetAmount}, currency: ${_this.currency}, fundingAccountId: ${_this.fundingAccountId}, dueDate: ${_this.dueDate}, cadence: ${_this.cadence}, amountPerOccurrence: ${_this.amountPerOccurrence}, startDate: ${_this.startDate}, rolloverSurplus: ${_this.rolloverSurplus}, notes: ${_this.notes})';
}


}

/// @nodoc
abstract mixin class $EnvelopeUpdateCopyWith<$Res>  {
  factory $EnvelopeUpdateCopyWith(EnvelopeUpdate value, $Res Function(EnvelopeUpdate) _then) = _$EnvelopeUpdateCopyWithImpl;
@useResult
$Res call({
 String? name,@JsonKey(name: 'targetAmount') String? targetAmount, String? currency,@JsonKey(name: 'fundingAccountId') String? fundingAccountId,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? dueDate, String? cadence,@JsonKey(name: 'amountPerOccurrence') String? amountPerOccurrence,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? startDate,@JsonKey(name: 'rolloverSurplus') bool? rolloverSurplus, String? notes
});




}
/// @nodoc
class _$EnvelopeUpdateCopyWithImpl<$Res>
    implements $EnvelopeUpdateCopyWith<$Res> {
  _$EnvelopeUpdateCopyWithImpl(this._self, this._then);

  final EnvelopeUpdate _self;
  final $Res Function(EnvelopeUpdate) _then;

/// Create a copy of EnvelopeUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? targetAmount = freezed,Object? currency = freezed,Object? fundingAccountId = freezed,Object? dueDate = freezed,Object? cadence = freezed,Object? amountPerOccurrence = freezed,Object? startDate = freezed,Object? rolloverSurplus = freezed,Object? notes = freezed,}) {
  return _then(EnvelopeUpdate(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,targetAmount: freezed == targetAmount ? _self.targetAmount : targetAmount // ignore: cast_nullable_to_non_nullable
as String?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,fundingAccountId: freezed == fundingAccountId ? _self.fundingAccountId : fundingAccountId // ignore: cast_nullable_to_non_nullable
as String?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as DateTime?,cadence: freezed == cadence ? _self.cadence : cadence // ignore: cast_nullable_to_non_nullable
as String?,amountPerOccurrence: freezed == amountPerOccurrence ? _self.amountPerOccurrence : amountPerOccurrence // ignore: cast_nullable_to_non_nullable
as String?,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,rolloverSurplus: freezed == rolloverSurplus ? _self.rolloverSurplus : rolloverSurplus // ignore: cast_nullable_to_non_nullable
as bool?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [EnvelopeUpdate].
extension EnvelopeUpdatePatterns on EnvelopeUpdate {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EnvelopeUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EnvelopeUpdate() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EnvelopeUpdate value)  $default,){
final _that = this;
switch (_that) {
case _EnvelopeUpdate():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EnvelopeUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _EnvelopeUpdate() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name, @JsonKey(name: 'targetAmount')  String? targetAmount,  String? currency, @JsonKey(name: 'fundingAccountId')  String? fundingAccountId, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? dueDate,  String? cadence, @JsonKey(name: 'amountPerOccurrence')  String? amountPerOccurrence, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? startDate, @JsonKey(name: 'rolloverSurplus')  bool? rolloverSurplus,  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EnvelopeUpdate() when $default != null:
return $default(_that.name,_that.targetAmount,_that.currency,_that.fundingAccountId,_that.dueDate,_that.cadence,_that.amountPerOccurrence,_that.startDate,_that.rolloverSurplus,_that.notes);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name, @JsonKey(name: 'targetAmount')  String? targetAmount,  String? currency, @JsonKey(name: 'fundingAccountId')  String? fundingAccountId, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? dueDate,  String? cadence, @JsonKey(name: 'amountPerOccurrence')  String? amountPerOccurrence, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? startDate, @JsonKey(name: 'rolloverSurplus')  bool? rolloverSurplus,  String? notes)  $default,) {final _that = this;
switch (_that) {
case _EnvelopeUpdate():
return $default(_that.name,_that.targetAmount,_that.currency,_that.fundingAccountId,_that.dueDate,_that.cadence,_that.amountPerOccurrence,_that.startDate,_that.rolloverSurplus,_that.notes);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name, @JsonKey(name: 'targetAmount')  String? targetAmount,  String? currency, @JsonKey(name: 'fundingAccountId')  String? fundingAccountId, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? dueDate,  String? cadence, @JsonKey(name: 'amountPerOccurrence')  String? amountPerOccurrence, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateWithMidnightUTCOrNull)  DateTime? startDate, @JsonKey(name: 'rolloverSurplus')  bool? rolloverSurplus,  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _EnvelopeUpdate() when $default != null:
return $default(_that.name,_that.targetAmount,_that.currency,_that.fundingAccountId,_that.dueDate,_that.cadence,_that.amountPerOccurrence,_that.startDate,_that.rolloverSurplus,_that.notes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EnvelopeUpdate implements EnvelopeUpdate {
  const _EnvelopeUpdate({this.name, @JsonKey(name: 'targetAmount') this.targetAmount, this.currency, @JsonKey(name: 'fundingAccountId') this.fundingAccountId, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateWithMidnightUTCOrNull) this.dueDate, this.cadence, @JsonKey(name: 'amountPerOccurrence') this.amountPerOccurrence, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateWithMidnightUTCOrNull) this.startDate, @JsonKey(name: 'rolloverSurplus') this.rolloverSurplus, this.notes});
  factory _EnvelopeUpdate.fromJson(Map<String, dynamic> json) => _$EnvelopeUpdateFromJson(json);

@override final  String? name;
@override@JsonKey(name: 'targetAmount') final  String? targetAmount;
@override final  String? currency;
@override@JsonKey(name: 'fundingAccountId') final  String? fundingAccountId;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateWithMidnightUTCOrNull) final  DateTime? dueDate;
@override final  String? cadence;
@override@JsonKey(name: 'amountPerOccurrence') final  String? amountPerOccurrence;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateWithMidnightUTCOrNull) final  DateTime? startDate;
@override@JsonKey(name: 'rolloverSurplus') final  bool? rolloverSurplus;
@override final  String? notes;

/// Create a copy of EnvelopeUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EnvelopeUpdateCopyWith<_EnvelopeUpdate> get copyWith => __$EnvelopeUpdateCopyWithImpl<_EnvelopeUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EnvelopeUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EnvelopeUpdate&&(identical(other.name, name) || other.name == name)&&(identical(other.targetAmount, targetAmount) || other.targetAmount == targetAmount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.fundingAccountId, fundingAccountId) || other.fundingAccountId == fundingAccountId)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.cadence, cadence) || other.cadence == cadence)&&(identical(other.amountPerOccurrence, amountPerOccurrence) || other.amountPerOccurrence == amountPerOccurrence)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.rolloverSurplus, rolloverSurplus) || other.rolloverSurplus == rolloverSurplus)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,targetAmount,currency,fundingAccountId,dueDate,cadence,amountPerOccurrence,startDate,rolloverSurplus,notes);
}

@override
String toString() {
    return 'EnvelopeUpdate(name: $name, targetAmount: $targetAmount, currency: $currency, fundingAccountId: $fundingAccountId, dueDate: $dueDate, cadence: $cadence, amountPerOccurrence: $amountPerOccurrence, startDate: $startDate, rolloverSurplus: $rolloverSurplus, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$EnvelopeUpdateCopyWith<$Res> implements $EnvelopeUpdateCopyWith<$Res> {
  factory _$EnvelopeUpdateCopyWith(_EnvelopeUpdate value, $Res Function(_EnvelopeUpdate) _then) = __$EnvelopeUpdateCopyWithImpl;
@override @useResult
$Res call({
 String? name,@JsonKey(name: 'targetAmount') String? targetAmount, String? currency,@JsonKey(name: 'fundingAccountId') String? fundingAccountId,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? dueDate, String? cadence,@JsonKey(name: 'amountPerOccurrence') String? amountPerOccurrence,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateWithMidnightUTCOrNull) DateTime? startDate,@JsonKey(name: 'rolloverSurplus') bool? rolloverSurplus, String? notes
});




}
/// @nodoc
class __$EnvelopeUpdateCopyWithImpl<$Res>
    implements _$EnvelopeUpdateCopyWith<$Res> {
  __$EnvelopeUpdateCopyWithImpl(this._self, this._then);

  final _EnvelopeUpdate _self;
  final $Res Function(_EnvelopeUpdate) _then;

/// Create a copy of EnvelopeUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? targetAmount = freezed,Object? currency = freezed,Object? fundingAccountId = freezed,Object? dueDate = freezed,Object? cadence = freezed,Object? amountPerOccurrence = freezed,Object? startDate = freezed,Object? rolloverSurplus = freezed,Object? notes = freezed,}) {
  return _then(_EnvelopeUpdate(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,targetAmount: freezed == targetAmount ? _self.targetAmount : targetAmount // ignore: cast_nullable_to_non_nullable
as String?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,fundingAccountId: freezed == fundingAccountId ? _self.fundingAccountId : fundingAccountId // ignore: cast_nullable_to_non_nullable
as String?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as DateTime?,cadence: freezed == cadence ? _self.cadence : cadence // ignore: cast_nullable_to_non_nullable
as String?,amountPerOccurrence: freezed == amountPerOccurrence ? _self.amountPerOccurrence : amountPerOccurrence // ignore: cast_nullable_to_non_nullable
as String?,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,rolloverSurplus: freezed == rolloverSurplus ? _self.rolloverSurplus : rolloverSurplus // ignore: cast_nullable_to_non_nullable
as bool?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$EnvelopeForecastOutV2 {

@JsonKey(name: 'envelopeId') String get envelopeId;@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? get projectionDate;@JsonKey(name: 'projectedBalance') String get projectedBalance;@JsonKey(name: 'projectedStatus') String get projectedStatus;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get computedAt;
/// Create a copy of EnvelopeForecastOutV2
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnvelopeForecastOutV2CopyWith<EnvelopeForecastOutV2> get copyWith => _$EnvelopeForecastOutV2CopyWithImpl<EnvelopeForecastOutV2>(this as EnvelopeForecastOutV2, _$identity);

  /// Serializes this EnvelopeForecastOutV2 to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EnvelopeForecastOutV2;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EnvelopeForecastOutV2&&(identical(other.envelopeId, _this.envelopeId) || other.envelopeId == _this.envelopeId)&&(identical(other.projectionDate, _this.projectionDate) || other.projectionDate == _this.projectionDate)&&(identical(other.projectedBalance, _this.projectedBalance) || other.projectedBalance == _this.projectedBalance)&&(identical(other.projectedStatus, _this.projectedStatus) || other.projectedStatus == _this.projectedStatus)&&(identical(other.computedAt, _this.computedAt) || other.computedAt == _this.computedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EnvelopeForecastOutV2;
  return Object.hash(runtimeType,_this.envelopeId,_this.projectionDate,_this.projectedBalance,_this.projectedStatus,_this.computedAt);
}

@override
String toString() {
  final _this = this as EnvelopeForecastOutV2;
  return 'EnvelopeForecastOutV2(envelopeId: ${_this.envelopeId}, projectionDate: ${_this.projectionDate}, projectedBalance: ${_this.projectedBalance}, projectedStatus: ${_this.projectedStatus}, computedAt: ${_this.computedAt})';
}


}

/// @nodoc
abstract mixin class $EnvelopeForecastOutV2CopyWith<$Res>  {
  factory $EnvelopeForecastOutV2CopyWith(EnvelopeForecastOutV2 value, $Res Function(EnvelopeForecastOutV2) _then) = _$EnvelopeForecastOutV2CopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'envelopeId') String envelopeId,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? projectionDate,@JsonKey(name: 'projectedBalance') String projectedBalance,@JsonKey(name: 'projectedStatus') String projectedStatus,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? computedAt
});




}
/// @nodoc
class _$EnvelopeForecastOutV2CopyWithImpl<$Res>
    implements $EnvelopeForecastOutV2CopyWith<$Res> {
  _$EnvelopeForecastOutV2CopyWithImpl(this._self, this._then);

  final EnvelopeForecastOutV2 _self;
  final $Res Function(EnvelopeForecastOutV2) _then;

/// Create a copy of EnvelopeForecastOutV2
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? envelopeId = null,Object? projectionDate = freezed,Object? projectedBalance = null,Object? projectedStatus = null,Object? computedAt = freezed,}) {
  return _then(EnvelopeForecastOutV2(
envelopeId: null == envelopeId ? _self.envelopeId : envelopeId // ignore: cast_nullable_to_non_nullable
as String,projectionDate: freezed == projectionDate ? _self.projectionDate : projectionDate // ignore: cast_nullable_to_non_nullable
as DateTime?,projectedBalance: null == projectedBalance ? _self.projectedBalance : projectedBalance // ignore: cast_nullable_to_non_nullable
as String,projectedStatus: null == projectedStatus ? _self.projectedStatus : projectedStatus // ignore: cast_nullable_to_non_nullable
as String,computedAt: freezed == computedAt ? _self.computedAt : computedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [EnvelopeForecastOutV2].
extension EnvelopeForecastOutV2Patterns on EnvelopeForecastOutV2 {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EnvelopeForecastOutV2 value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EnvelopeForecastOutV2() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EnvelopeForecastOutV2 value)  $default,){
final _that = this;
switch (_that) {
case _EnvelopeForecastOutV2():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EnvelopeForecastOutV2 value)?  $default,){
final _that = this;
switch (_that) {
case _EnvelopeForecastOutV2() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'envelopeId')  String envelopeId, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? projectionDate, @JsonKey(name: 'projectedBalance')  String projectedBalance, @JsonKey(name: 'projectedStatus')  String projectedStatus, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? computedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EnvelopeForecastOutV2() when $default != null:
return $default(_that.envelopeId,_that.projectionDate,_that.projectedBalance,_that.projectedStatus,_that.computedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'envelopeId')  String envelopeId, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? projectionDate, @JsonKey(name: 'projectedBalance')  String projectedBalance, @JsonKey(name: 'projectedStatus')  String projectedStatus, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? computedAt)  $default,) {final _that = this;
switch (_that) {
case _EnvelopeForecastOutV2():
return $default(_that.envelopeId,_that.projectionDate,_that.projectedBalance,_that.projectedStatus,_that.computedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'envelopeId')  String envelopeId, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)  DateTime? projectionDate, @JsonKey(name: 'projectedBalance')  String projectedBalance, @JsonKey(name: 'projectedStatus')  String projectedStatus, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? computedAt)?  $default,) {final _that = this;
switch (_that) {
case _EnvelopeForecastOutV2() when $default != null:
return $default(_that.envelopeId,_that.projectionDate,_that.projectedBalance,_that.projectedStatus,_that.computedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EnvelopeForecastOutV2 implements EnvelopeForecastOutV2 {
  const _EnvelopeForecastOutV2({@JsonKey(name: 'envelopeId') required this.envelopeId, @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) this.projectionDate, @JsonKey(name: 'projectedBalance') this.projectedBalance = '0', @JsonKey(name: 'projectedStatus') this.projectedStatus = 'on_track', @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.computedAt});
  factory _EnvelopeForecastOutV2.fromJson(Map<String, dynamic> json) => _$EnvelopeForecastOutV2FromJson(json);

@override@JsonKey(name: 'envelopeId') final  String envelopeId;
@override@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) final  DateTime? projectionDate;
@override@JsonKey(name: 'projectedBalance') final  String projectedBalance;
@override@JsonKey(name: 'projectedStatus') final  String projectedStatus;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? computedAt;

/// Create a copy of EnvelopeForecastOutV2
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EnvelopeForecastOutV2CopyWith<_EnvelopeForecastOutV2> get copyWith => __$EnvelopeForecastOutV2CopyWithImpl<_EnvelopeForecastOutV2>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EnvelopeForecastOutV2ToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EnvelopeForecastOutV2&&(identical(other.envelopeId, envelopeId) || other.envelopeId == envelopeId)&&(identical(other.projectionDate, projectionDate) || other.projectionDate == projectionDate)&&(identical(other.projectedBalance, projectedBalance) || other.projectedBalance == projectedBalance)&&(identical(other.projectedStatus, projectedStatus) || other.projectedStatus == projectedStatus)&&(identical(other.computedAt, computedAt) || other.computedAt == computedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,envelopeId,projectionDate,projectedBalance,projectedStatus,computedAt);
}

@override
String toString() {
    return 'EnvelopeForecastOutV2(envelopeId: $envelopeId, projectionDate: $projectionDate, projectedBalance: $projectedBalance, projectedStatus: $projectedStatus, computedAt: $computedAt)';
}


}

/// @nodoc
abstract mixin class _$EnvelopeForecastOutV2CopyWith<$Res> implements $EnvelopeForecastOutV2CopyWith<$Res> {
  factory _$EnvelopeForecastOutV2CopyWith(_EnvelopeForecastOutV2 value, $Res Function(_EnvelopeForecastOutV2) _then) = __$EnvelopeForecastOutV2CopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'envelopeId') String envelopeId,@JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull) DateTime? projectionDate,@JsonKey(name: 'projectedBalance') String projectedBalance,@JsonKey(name: 'projectedStatus') String projectedStatus,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? computedAt
});




}
/// @nodoc
class __$EnvelopeForecastOutV2CopyWithImpl<$Res>
    implements _$EnvelopeForecastOutV2CopyWith<$Res> {
  __$EnvelopeForecastOutV2CopyWithImpl(this._self, this._then);

  final _EnvelopeForecastOutV2 _self;
  final $Res Function(_EnvelopeForecastOutV2) _then;

/// Create a copy of EnvelopeForecastOutV2
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? envelopeId = null,Object? projectionDate = freezed,Object? projectedBalance = null,Object? projectedStatus = null,Object? computedAt = freezed,}) {
  return _then(_EnvelopeForecastOutV2(
envelopeId: null == envelopeId ? _self.envelopeId : envelopeId // ignore: cast_nullable_to_non_nullable
as String,projectionDate: freezed == projectionDate ? _self.projectionDate : projectionDate // ignore: cast_nullable_to_non_nullable
as DateTime?,projectedBalance: null == projectedBalance ? _self.projectedBalance : projectedBalance // ignore: cast_nullable_to_non_nullable
as String,projectedStatus: null == projectedStatus ? _self.projectedStatus : projectedStatus // ignore: cast_nullable_to_non_nullable
as String,computedAt: freezed == computedAt ? _self.computedAt : computedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$FundingEventOutV2 {

 String get id;@JsonKey(name: 'envelopeId') String get envelopeId;@JsonKey(name: 'scheduleId') String? get scheduleId;@JsonKey(name: 'accountId') String get accountId; String get amount;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get occurredAt; String get status;@JsonKey(name: 'allocationTxId') String? get allocationTxId;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;
/// Create a copy of FundingEventOutV2
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FundingEventOutV2CopyWith<FundingEventOutV2> get copyWith => _$FundingEventOutV2CopyWithImpl<FundingEventOutV2>(this as FundingEventOutV2, _$identity);

  /// Serializes this FundingEventOutV2 to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FundingEventOutV2;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FundingEventOutV2&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.envelopeId, _this.envelopeId) || other.envelopeId == _this.envelopeId)&&(identical(other.scheduleId, _this.scheduleId) || other.scheduleId == _this.scheduleId)&&(identical(other.accountId, _this.accountId) || other.accountId == _this.accountId)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.occurredAt, _this.occurredAt) || other.occurredAt == _this.occurredAt)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.allocationTxId, _this.allocationTxId) || other.allocationTxId == _this.allocationTxId)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FundingEventOutV2;
  return Object.hash(runtimeType,_this.id,_this.envelopeId,_this.scheduleId,_this.accountId,_this.amount,_this.occurredAt,_this.status,_this.allocationTxId,_this.createdAt);
}

@override
String toString() {
  final _this = this as FundingEventOutV2;
  return 'FundingEventOutV2(id: ${_this.id}, envelopeId: ${_this.envelopeId}, scheduleId: ${_this.scheduleId}, accountId: ${_this.accountId}, amount: ${_this.amount}, occurredAt: ${_this.occurredAt}, status: ${_this.status}, allocationTxId: ${_this.allocationTxId}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $FundingEventOutV2CopyWith<$Res>  {
  factory $FundingEventOutV2CopyWith(FundingEventOutV2 value, $Res Function(FundingEventOutV2) _then) = _$FundingEventOutV2CopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'envelopeId') String envelopeId,@JsonKey(name: 'scheduleId') String? scheduleId,@JsonKey(name: 'accountId') String accountId, String amount,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? occurredAt, String status,@JsonKey(name: 'allocationTxId') String? allocationTxId,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt
});




}
/// @nodoc
class _$FundingEventOutV2CopyWithImpl<$Res>
    implements $FundingEventOutV2CopyWith<$Res> {
  _$FundingEventOutV2CopyWithImpl(this._self, this._then);

  final FundingEventOutV2 _self;
  final $Res Function(FundingEventOutV2) _then;

/// Create a copy of FundingEventOutV2
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? envelopeId = null,Object? scheduleId = freezed,Object? accountId = null,Object? amount = null,Object? occurredAt = freezed,Object? status = null,Object? allocationTxId = freezed,Object? createdAt = freezed,}) {
  return _then(FundingEventOutV2(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,envelopeId: null == envelopeId ? _self.envelopeId : envelopeId // ignore: cast_nullable_to_non_nullable
as String,scheduleId: freezed == scheduleId ? _self.scheduleId : scheduleId // ignore: cast_nullable_to_non_nullable
as String?,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,occurredAt: freezed == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,allocationTxId: freezed == allocationTxId ? _self.allocationTxId : allocationTxId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [FundingEventOutV2].
extension FundingEventOutV2Patterns on FundingEventOutV2 {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FundingEventOutV2 value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FundingEventOutV2() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FundingEventOutV2 value)  $default,){
final _that = this;
switch (_that) {
case _FundingEventOutV2():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FundingEventOutV2 value)?  $default,){
final _that = this;
switch (_that) {
case _FundingEventOutV2() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'envelopeId')  String envelopeId, @JsonKey(name: 'scheduleId')  String? scheduleId, @JsonKey(name: 'accountId')  String accountId,  String amount, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? occurredAt,  String status, @JsonKey(name: 'allocationTxId')  String? allocationTxId, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FundingEventOutV2() when $default != null:
return $default(_that.id,_that.envelopeId,_that.scheduleId,_that.accountId,_that.amount,_that.occurredAt,_that.status,_that.allocationTxId,_that.createdAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'envelopeId')  String envelopeId, @JsonKey(name: 'scheduleId')  String? scheduleId, @JsonKey(name: 'accountId')  String accountId,  String amount, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? occurredAt,  String status, @JsonKey(name: 'allocationTxId')  String? allocationTxId, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _FundingEventOutV2():
return $default(_that.id,_that.envelopeId,_that.scheduleId,_that.accountId,_that.amount,_that.occurredAt,_that.status,_that.allocationTxId,_that.createdAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'envelopeId')  String envelopeId, @JsonKey(name: 'scheduleId')  String? scheduleId, @JsonKey(name: 'accountId')  String accountId,  String amount, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? occurredAt,  String status, @JsonKey(name: 'allocationTxId')  String? allocationTxId, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _FundingEventOutV2() when $default != null:
return $default(_that.id,_that.envelopeId,_that.scheduleId,_that.accountId,_that.amount,_that.occurredAt,_that.status,_that.allocationTxId,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FundingEventOutV2 implements FundingEventOutV2 {
  const _FundingEventOutV2({required this.id, @JsonKey(name: 'envelopeId') this.envelopeId = '', @JsonKey(name: 'scheduleId') this.scheduleId, @JsonKey(name: 'accountId') this.accountId = '', this.amount = '0', @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.occurredAt, this.status = 'applied', @JsonKey(name: 'allocationTxId') this.allocationTxId, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt});
  factory _FundingEventOutV2.fromJson(Map<String, dynamic> json) => _$FundingEventOutV2FromJson(json);

@override final  String id;
@override@JsonKey(name: 'envelopeId') final  String envelopeId;
@override@JsonKey(name: 'scheduleId') final  String? scheduleId;
@override@JsonKey(name: 'accountId') final  String accountId;
@override@JsonKey() final  String amount;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? occurredAt;
@override@JsonKey() final  String status;
@override@JsonKey(name: 'allocationTxId') final  String? allocationTxId;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;

/// Create a copy of FundingEventOutV2
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FundingEventOutV2CopyWith<_FundingEventOutV2> get copyWith => __$FundingEventOutV2CopyWithImpl<_FundingEventOutV2>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FundingEventOutV2ToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FundingEventOutV2&&(identical(other.id, id) || other.id == id)&&(identical(other.envelopeId, envelopeId) || other.envelopeId == envelopeId)&&(identical(other.scheduleId, scheduleId) || other.scheduleId == scheduleId)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.allocationTxId, allocationTxId) || other.allocationTxId == allocationTxId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,envelopeId,scheduleId,accountId,amount,occurredAt,status,allocationTxId,createdAt);
}

@override
String toString() {
    return 'FundingEventOutV2(id: $id, envelopeId: $envelopeId, scheduleId: $scheduleId, accountId: $accountId, amount: $amount, occurredAt: $occurredAt, status: $status, allocationTxId: $allocationTxId, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$FundingEventOutV2CopyWith<$Res> implements $FundingEventOutV2CopyWith<$Res> {
  factory _$FundingEventOutV2CopyWith(_FundingEventOutV2 value, $Res Function(_FundingEventOutV2) _then) = __$FundingEventOutV2CopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'envelopeId') String envelopeId,@JsonKey(name: 'scheduleId') String? scheduleId,@JsonKey(name: 'accountId') String accountId, String amount,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? occurredAt, String status,@JsonKey(name: 'allocationTxId') String? allocationTxId,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt
});




}
/// @nodoc
class __$FundingEventOutV2CopyWithImpl<$Res>
    implements _$FundingEventOutV2CopyWith<$Res> {
  __$FundingEventOutV2CopyWithImpl(this._self, this._then);

  final _FundingEventOutV2 _self;
  final $Res Function(_FundingEventOutV2) _then;

/// Create a copy of FundingEventOutV2
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? envelopeId = null,Object? scheduleId = freezed,Object? accountId = null,Object? amount = null,Object? occurredAt = freezed,Object? status = null,Object? allocationTxId = freezed,Object? createdAt = freezed,}) {
  return _then(_FundingEventOutV2(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,envelopeId: null == envelopeId ? _self.envelopeId : envelopeId // ignore: cast_nullable_to_non_nullable
as String,scheduleId: freezed == scheduleId ? _self.scheduleId : scheduleId // ignore: cast_nullable_to_non_nullable
as String?,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,occurredAt: freezed == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,allocationTxId: freezed == allocationTxId ? _self.allocationTxId : allocationTxId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
