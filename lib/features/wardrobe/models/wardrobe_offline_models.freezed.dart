// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wardrobe_offline_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WardrobeOutboxAckRequest {

 String get idempotencyKey; String get operation; String get payloadHash; int get responseStatus; String get responseBodyHash; String get source;
/// Create a copy of WardrobeOutboxAckRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeOutboxAckRequestCopyWith<WardrobeOutboxAckRequest> get copyWith => _$WardrobeOutboxAckRequestCopyWithImpl<WardrobeOutboxAckRequest>(this as WardrobeOutboxAckRequest, _$identity);

  /// Serializes this WardrobeOutboxAckRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeOutboxAckRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeOutboxAckRequest&&(identical(other.idempotencyKey, _this.idempotencyKey) || other.idempotencyKey == _this.idempotencyKey)&&(identical(other.operation, _this.operation) || other.operation == _this.operation)&&(identical(other.payloadHash, _this.payloadHash) || other.payloadHash == _this.payloadHash)&&(identical(other.responseStatus, _this.responseStatus) || other.responseStatus == _this.responseStatus)&&(identical(other.responseBodyHash, _this.responseBodyHash) || other.responseBodyHash == _this.responseBodyHash)&&(identical(other.source, _this.source) || other.source == _this.source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeOutboxAckRequest;
  return Object.hash(runtimeType,_this.idempotencyKey,_this.operation,_this.payloadHash,_this.responseStatus,_this.responseBodyHash,_this.source);
}

@override
String toString() {
  final _this = this as WardrobeOutboxAckRequest;
  return 'WardrobeOutboxAckRequest(idempotencyKey: ${_this.idempotencyKey}, operation: ${_this.operation}, payloadHash: ${_this.payloadHash}, responseStatus: ${_this.responseStatus}, responseBodyHash: ${_this.responseBodyHash}, source: ${_this.source})';
}


}

/// @nodoc
abstract mixin class $WardrobeOutboxAckRequestCopyWith<$Res>  {
  factory $WardrobeOutboxAckRequestCopyWith(WardrobeOutboxAckRequest value, $Res Function(WardrobeOutboxAckRequest) _then) = _$WardrobeOutboxAckRequestCopyWithImpl;
@useResult
$Res call({
 String idempotencyKey, String operation, String payloadHash, int responseStatus, String responseBodyHash, String source
});




}
/// @nodoc
class _$WardrobeOutboxAckRequestCopyWithImpl<$Res>
    implements $WardrobeOutboxAckRequestCopyWith<$Res> {
  _$WardrobeOutboxAckRequestCopyWithImpl(this._self, this._then);

  final WardrobeOutboxAckRequest _self;
  final $Res Function(WardrobeOutboxAckRequest) _then;

/// Create a copy of WardrobeOutboxAckRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? idempotencyKey = null,Object? operation = null,Object? payloadHash = null,Object? responseStatus = null,Object? responseBodyHash = null,Object? source = null,}) {
  return _then(WardrobeOutboxAckRequest(
idempotencyKey: null == idempotencyKey ? _self.idempotencyKey : idempotencyKey // ignore: cast_nullable_to_non_nullable
as String,operation: null == operation ? _self.operation : operation // ignore: cast_nullable_to_non_nullable
as String,payloadHash: null == payloadHash ? _self.payloadHash : payloadHash // ignore: cast_nullable_to_non_nullable
as String,responseStatus: null == responseStatus ? _self.responseStatus : responseStatus // ignore: cast_nullable_to_non_nullable
as int,responseBodyHash: null == responseBodyHash ? _self.responseBodyHash : responseBodyHash // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeOutboxAckRequest].
extension WardrobeOutboxAckRequestPatterns on WardrobeOutboxAckRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeOutboxAckRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeOutboxAckRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeOutboxAckRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeOutboxAckRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeOutboxAckRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeOutboxAckRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String idempotencyKey,  String operation,  String payloadHash,  int responseStatus,  String responseBodyHash,  String source)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeOutboxAckRequest() when $default != null:
return $default(_that.idempotencyKey,_that.operation,_that.payloadHash,_that.responseStatus,_that.responseBodyHash,_that.source);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String idempotencyKey,  String operation,  String payloadHash,  int responseStatus,  String responseBodyHash,  String source)  $default,) {final _that = this;
switch (_that) {
case _WardrobeOutboxAckRequest():
return $default(_that.idempotencyKey,_that.operation,_that.payloadHash,_that.responseStatus,_that.responseBodyHash,_that.source);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String idempotencyKey,  String operation,  String payloadHash,  int responseStatus,  String responseBodyHash,  String source)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeOutboxAckRequest() when $default != null:
return $default(_that.idempotencyKey,_that.operation,_that.payloadHash,_that.responseStatus,_that.responseBodyHash,_that.source);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeOutboxAckRequest implements WardrobeOutboxAckRequest {
  const _WardrobeOutboxAckRequest({required this.idempotencyKey, required this.operation, required this.payloadHash, required this.responseStatus, required this.responseBodyHash, required this.source});
  factory _WardrobeOutboxAckRequest.fromJson(Map<String, dynamic> json) => _$WardrobeOutboxAckRequestFromJson(json);

@override final  String idempotencyKey;
@override final  String operation;
@override final  String payloadHash;
@override final  int responseStatus;
@override final  String responseBodyHash;
@override final  String source;

/// Create a copy of WardrobeOutboxAckRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeOutboxAckRequestCopyWith<_WardrobeOutboxAckRequest> get copyWith => __$WardrobeOutboxAckRequestCopyWithImpl<_WardrobeOutboxAckRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeOutboxAckRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeOutboxAckRequest&&(identical(other.idempotencyKey, idempotencyKey) || other.idempotencyKey == idempotencyKey)&&(identical(other.operation, operation) || other.operation == operation)&&(identical(other.payloadHash, payloadHash) || other.payloadHash == payloadHash)&&(identical(other.responseStatus, responseStatus) || other.responseStatus == responseStatus)&&(identical(other.responseBodyHash, responseBodyHash) || other.responseBodyHash == responseBodyHash)&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,idempotencyKey,operation,payloadHash,responseStatus,responseBodyHash,source);
}

@override
String toString() {
    return 'WardrobeOutboxAckRequest(idempotencyKey: $idempotencyKey, operation: $operation, payloadHash: $payloadHash, responseStatus: $responseStatus, responseBodyHash: $responseBodyHash, source: $source)';
}


}

/// @nodoc
abstract mixin class _$WardrobeOutboxAckRequestCopyWith<$Res> implements $WardrobeOutboxAckRequestCopyWith<$Res> {
  factory _$WardrobeOutboxAckRequestCopyWith(_WardrobeOutboxAckRequest value, $Res Function(_WardrobeOutboxAckRequest) _then) = __$WardrobeOutboxAckRequestCopyWithImpl;
@override @useResult
$Res call({
 String idempotencyKey, String operation, String payloadHash, int responseStatus, String responseBodyHash, String source
});




}
/// @nodoc
class __$WardrobeOutboxAckRequestCopyWithImpl<$Res>
    implements _$WardrobeOutboxAckRequestCopyWith<$Res> {
  __$WardrobeOutboxAckRequestCopyWithImpl(this._self, this._then);

  final _WardrobeOutboxAckRequest _self;
  final $Res Function(_WardrobeOutboxAckRequest) _then;

/// Create a copy of WardrobeOutboxAckRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? idempotencyKey = null,Object? operation = null,Object? payloadHash = null,Object? responseStatus = null,Object? responseBodyHash = null,Object? source = null,}) {
  return _then(_WardrobeOutboxAckRequest(
idempotencyKey: null == idempotencyKey ? _self.idempotencyKey : idempotencyKey // ignore: cast_nullable_to_non_nullable
as String,operation: null == operation ? _self.operation : operation // ignore: cast_nullable_to_non_nullable
as String,payloadHash: null == payloadHash ? _self.payloadHash : payloadHash // ignore: cast_nullable_to_non_nullable
as String,responseStatus: null == responseStatus ? _self.responseStatus : responseStatus // ignore: cast_nullable_to_non_nullable
as int,responseBodyHash: null == responseBodyHash ? _self.responseBodyHash : responseBodyHash // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardrobeOutboxAckResult {

 bool get replay; int get responseStatus; String get responseBodyHash;
/// Create a copy of WardrobeOutboxAckResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeOutboxAckResultCopyWith<WardrobeOutboxAckResult> get copyWith => _$WardrobeOutboxAckResultCopyWithImpl<WardrobeOutboxAckResult>(this as WardrobeOutboxAckResult, _$identity);

  /// Serializes this WardrobeOutboxAckResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeOutboxAckResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeOutboxAckResult&&(identical(other.replay, _this.replay) || other.replay == _this.replay)&&(identical(other.responseStatus, _this.responseStatus) || other.responseStatus == _this.responseStatus)&&(identical(other.responseBodyHash, _this.responseBodyHash) || other.responseBodyHash == _this.responseBodyHash));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeOutboxAckResult;
  return Object.hash(runtimeType,_this.replay,_this.responseStatus,_this.responseBodyHash);
}

@override
String toString() {
  final _this = this as WardrobeOutboxAckResult;
  return 'WardrobeOutboxAckResult(replay: ${_this.replay}, responseStatus: ${_this.responseStatus}, responseBodyHash: ${_this.responseBodyHash})';
}


}

/// @nodoc
abstract mixin class $WardrobeOutboxAckResultCopyWith<$Res>  {
  factory $WardrobeOutboxAckResultCopyWith(WardrobeOutboxAckResult value, $Res Function(WardrobeOutboxAckResult) _then) = _$WardrobeOutboxAckResultCopyWithImpl;
@useResult
$Res call({
 bool replay, int responseStatus, String responseBodyHash
});




}
/// @nodoc
class _$WardrobeOutboxAckResultCopyWithImpl<$Res>
    implements $WardrobeOutboxAckResultCopyWith<$Res> {
  _$WardrobeOutboxAckResultCopyWithImpl(this._self, this._then);

  final WardrobeOutboxAckResult _self;
  final $Res Function(WardrobeOutboxAckResult) _then;

/// Create a copy of WardrobeOutboxAckResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? replay = null,Object? responseStatus = null,Object? responseBodyHash = null,}) {
  return _then(WardrobeOutboxAckResult(
replay: null == replay ? _self.replay : replay // ignore: cast_nullable_to_non_nullable
as bool,responseStatus: null == responseStatus ? _self.responseStatus : responseStatus // ignore: cast_nullable_to_non_nullable
as int,responseBodyHash: null == responseBodyHash ? _self.responseBodyHash : responseBodyHash // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeOutboxAckResult].
extension WardrobeOutboxAckResultPatterns on WardrobeOutboxAckResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeOutboxAckResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeOutboxAckResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeOutboxAckResult value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeOutboxAckResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeOutboxAckResult value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeOutboxAckResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool replay,  int responseStatus,  String responseBodyHash)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeOutboxAckResult() when $default != null:
return $default(_that.replay,_that.responseStatus,_that.responseBodyHash);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool replay,  int responseStatus,  String responseBodyHash)  $default,) {final _that = this;
switch (_that) {
case _WardrobeOutboxAckResult():
return $default(_that.replay,_that.responseStatus,_that.responseBodyHash);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool replay,  int responseStatus,  String responseBodyHash)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeOutboxAckResult() when $default != null:
return $default(_that.replay,_that.responseStatus,_that.responseBodyHash);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeOutboxAckResult implements WardrobeOutboxAckResult {
  const _WardrobeOutboxAckResult({required this.replay, required this.responseStatus, required this.responseBodyHash});
  factory _WardrobeOutboxAckResult.fromJson(Map<String, dynamic> json) => _$WardrobeOutboxAckResultFromJson(json);

@override final  bool replay;
@override final  int responseStatus;
@override final  String responseBodyHash;

/// Create a copy of WardrobeOutboxAckResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeOutboxAckResultCopyWith<_WardrobeOutboxAckResult> get copyWith => __$WardrobeOutboxAckResultCopyWithImpl<_WardrobeOutboxAckResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeOutboxAckResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeOutboxAckResult&&(identical(other.replay, replay) || other.replay == replay)&&(identical(other.responseStatus, responseStatus) || other.responseStatus == responseStatus)&&(identical(other.responseBodyHash, responseBodyHash) || other.responseBodyHash == responseBodyHash));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,replay,responseStatus,responseBodyHash);
}

@override
String toString() {
    return 'WardrobeOutboxAckResult(replay: $replay, responseStatus: $responseStatus, responseBodyHash: $responseBodyHash)';
}


}

/// @nodoc
abstract mixin class _$WardrobeOutboxAckResultCopyWith<$Res> implements $WardrobeOutboxAckResultCopyWith<$Res> {
  factory _$WardrobeOutboxAckResultCopyWith(_WardrobeOutboxAckResult value, $Res Function(_WardrobeOutboxAckResult) _then) = __$WardrobeOutboxAckResultCopyWithImpl;
@override @useResult
$Res call({
 bool replay, int responseStatus, String responseBodyHash
});




}
/// @nodoc
class __$WardrobeOutboxAckResultCopyWithImpl<$Res>
    implements _$WardrobeOutboxAckResultCopyWith<$Res> {
  __$WardrobeOutboxAckResultCopyWithImpl(this._self, this._then);

  final _WardrobeOutboxAckResult _self;
  final $Res Function(_WardrobeOutboxAckResult) _then;

/// Create a copy of WardrobeOutboxAckResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? replay = null,Object? responseStatus = null,Object? responseBodyHash = null,}) {
  return _then(_WardrobeOutboxAckResult(
replay: null == replay ? _self.replay : replay // ignore: cast_nullable_to_non_nullable
as bool,responseStatus: null == responseStatus ? _self.responseStatus : responseStatus // ignore: cast_nullable_to_non_nullable
as int,responseBodyHash: null == responseBodyHash ? _self.responseBodyHash : responseBodyHash // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
