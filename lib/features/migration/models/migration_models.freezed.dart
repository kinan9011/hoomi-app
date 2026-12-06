// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'migration_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ImportSummary {

 int get imported; int get skipped; List<String> get errors;
/// Create a copy of ImportSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportSummaryCopyWith<ImportSummary> get copyWith => _$ImportSummaryCopyWithImpl<ImportSummary>(this as ImportSummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ImportSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportSummary&&(identical(other.imported, _this.imported) || other.imported == _this.imported)&&(identical(other.skipped, _this.skipped) || other.skipped == _this.skipped)&&const DeepCollectionEquality().equals(other.errors, _this.errors));
}


@override
int get hashCode {
  final _this = this as ImportSummary;
  return Object.hash(runtimeType,_this.imported,_this.skipped,const DeepCollectionEquality().hash(_this.errors));
}

@override
String toString() {
  final _this = this as ImportSummary;
  return 'ImportSummary(imported: ${_this.imported}, skipped: ${_this.skipped}, errors: ${_this.errors})';
}


}

/// @nodoc
abstract mixin class $ImportSummaryCopyWith<$Res>  {
  factory $ImportSummaryCopyWith(ImportSummary value, $Res Function(ImportSummary) _then) = _$ImportSummaryCopyWithImpl;
@useResult
$Res call({
 int imported, int skipped, List<String> errors
});




}
/// @nodoc
class _$ImportSummaryCopyWithImpl<$Res>
    implements $ImportSummaryCopyWith<$Res> {
  _$ImportSummaryCopyWithImpl(this._self, this._then);

  final ImportSummary _self;
  final $Res Function(ImportSummary) _then;

/// Create a copy of ImportSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? imported = null,Object? skipped = null,Object? errors = null,}) {
  return _then(ImportSummary(
imported: null == imported ? _self.imported : imported // ignore: cast_nullable_to_non_nullable
as int,skipped: null == skipped ? _self.skipped : skipped // ignore: cast_nullable_to_non_nullable
as int,errors: null == errors ? _self.errors : errors // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ImportSummary].
extension ImportSummaryPatterns on ImportSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportSummary value)  $default,){
final _that = this;
switch (_that) {
case _ImportSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportSummary value)?  $default,){
final _that = this;
switch (_that) {
case _ImportSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int imported,  int skipped,  List<String> errors)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportSummary() when $default != null:
return $default(_that.imported,_that.skipped,_that.errors);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int imported,  int skipped,  List<String> errors)  $default,) {final _that = this;
switch (_that) {
case _ImportSummary():
return $default(_that.imported,_that.skipped,_that.errors);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int imported,  int skipped,  List<String> errors)?  $default,) {final _that = this;
switch (_that) {
case _ImportSummary() when $default != null:
return $default(_that.imported,_that.skipped,_that.errors);case _:
  return null;

}
}

}

/// @nodoc


class _ImportSummary extends ImportSummary {
  const _ImportSummary({this.imported = 0, this.skipped = 0,  List<String> errors = const <String>[]}): _errors = errors,super._();
  

@override@JsonKey() final  int imported;
@override@JsonKey() final  int skipped;
 final  List<String> _errors;
@override@JsonKey() List<String> get errors {
  if (_errors is EqualUnmodifiableListView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_errors);
}


/// Create a copy of ImportSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportSummaryCopyWith<_ImportSummary> get copyWith => __$ImportSummaryCopyWithImpl<_ImportSummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportSummary&&(identical(other.imported, imported) || other.imported == imported)&&(identical(other.skipped, skipped) || other.skipped == skipped)&&const DeepCollectionEquality().equals(other.errors, _errors));
}


@override
int get hashCode {
    return Object.hash(runtimeType,imported,skipped,const DeepCollectionEquality().hash(_errors));
}

@override
String toString() {
    return 'ImportSummary(imported: $imported, skipped: $skipped, errors: $errors)';
}


}

/// @nodoc
abstract mixin class _$ImportSummaryCopyWith<$Res> implements $ImportSummaryCopyWith<$Res> {
  factory _$ImportSummaryCopyWith(_ImportSummary value, $Res Function(_ImportSummary) _then) = __$ImportSummaryCopyWithImpl;
@override @useResult
$Res call({
 int imported, int skipped, List<String> errors
});




}
/// @nodoc
class __$ImportSummaryCopyWithImpl<$Res>
    implements _$ImportSummaryCopyWith<$Res> {
  __$ImportSummaryCopyWithImpl(this._self, this._then);

  final _ImportSummary _self;
  final $Res Function(_ImportSummary) _then;

/// Create a copy of ImportSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? imported = null,Object? skipped = null,Object? errors = null,}) {
  return _then(_ImportSummary(
imported: null == imported ? _self.imported : imported // ignore: cast_nullable_to_non_nullable
as int,skipped: null == skipped ? _self.skipped : skipped // ignore: cast_nullable_to_non_nullable
as int,errors: null == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
mixin _$ItemsImportResult {

 int get count; Map<String, String> get refs;
/// Create a copy of ItemsImportResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemsImportResultCopyWith<ItemsImportResult> get copyWith => _$ItemsImportResultCopyWithImpl<ItemsImportResult>(this as ItemsImportResult, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ItemsImportResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemsImportResult&&(identical(other.count, _this.count) || other.count == _this.count)&&const DeepCollectionEquality().equals(other.refs, _this.refs));
}


@override
int get hashCode {
  final _this = this as ItemsImportResult;
  return Object.hash(runtimeType,_this.count,const DeepCollectionEquality().hash(_this.refs));
}

@override
String toString() {
  final _this = this as ItemsImportResult;
  return 'ItemsImportResult(count: ${_this.count}, refs: ${_this.refs})';
}


}

/// @nodoc
abstract mixin class $ItemsImportResultCopyWith<$Res>  {
  factory $ItemsImportResultCopyWith(ItemsImportResult value, $Res Function(ItemsImportResult) _then) = _$ItemsImportResultCopyWithImpl;
@useResult
$Res call({
 int count, Map<String, String> refs
});




}
/// @nodoc
class _$ItemsImportResultCopyWithImpl<$Res>
    implements $ItemsImportResultCopyWith<$Res> {
  _$ItemsImportResultCopyWithImpl(this._self, this._then);

  final ItemsImportResult _self;
  final $Res Function(ItemsImportResult) _then;

/// Create a copy of ItemsImportResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,Object? refs = null,}) {
  return _then(ItemsImportResult(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,refs: null == refs ? _self.refs : refs // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemsImportResult].
extension ItemsImportResultPatterns on ItemsImportResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemsImportResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemsImportResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemsImportResult value)  $default,){
final _that = this;
switch (_that) {
case _ItemsImportResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemsImportResult value)?  $default,){
final _that = this;
switch (_that) {
case _ItemsImportResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count,  Map<String, String> refs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemsImportResult() when $default != null:
return $default(_that.count,_that.refs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count,  Map<String, String> refs)  $default,) {final _that = this;
switch (_that) {
case _ItemsImportResult():
return $default(_that.count,_that.refs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count,  Map<String, String> refs)?  $default,) {final _that = this;
switch (_that) {
case _ItemsImportResult() when $default != null:
return $default(_that.count,_that.refs);case _:
  return null;

}
}

}

/// @nodoc


class _ItemsImportResult implements ItemsImportResult {
  const _ItemsImportResult({this.count = 0,  Map<String, String> refs = const <String, String>{}}): _refs = refs;
  

@override@JsonKey() final  int count;
 final  Map<String, String> _refs;
@override@JsonKey() Map<String, String> get refs {
  if (_refs is EqualUnmodifiableMapView) return _refs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_refs);
}


/// Create a copy of ItemsImportResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemsImportResultCopyWith<_ItemsImportResult> get copyWith => __$ItemsImportResultCopyWithImpl<_ItemsImportResult>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemsImportResult&&(identical(other.count, count) || other.count == count)&&const DeepCollectionEquality().equals(other.refs, _refs));
}


@override
int get hashCode {
    return Object.hash(runtimeType,count,const DeepCollectionEquality().hash(_refs));
}

@override
String toString() {
    return 'ItemsImportResult(count: $count, refs: $refs)';
}


}

/// @nodoc
abstract mixin class _$ItemsImportResultCopyWith<$Res> implements $ItemsImportResultCopyWith<$Res> {
  factory _$ItemsImportResultCopyWith(_ItemsImportResult value, $Res Function(_ItemsImportResult) _then) = __$ItemsImportResultCopyWithImpl;
@override @useResult
$Res call({
 int count, Map<String, String> refs
});




}
/// @nodoc
class __$ItemsImportResultCopyWithImpl<$Res>
    implements _$ItemsImportResultCopyWith<$Res> {
  __$ItemsImportResultCopyWithImpl(this._self, this._then);

  final _ItemsImportResult _self;
  final $Res Function(_ItemsImportResult) _then;

/// Create a copy of ItemsImportResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,Object? refs = null,}) {
  return _then(_ItemsImportResult(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,refs: null == refs ? _self._refs : refs // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}


}

/// @nodoc
mixin _$AttachmentFailure {

 String get itemName; String get fileName; String get reason;
/// Create a copy of AttachmentFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttachmentFailureCopyWith<AttachmentFailure> get copyWith => _$AttachmentFailureCopyWithImpl<AttachmentFailure>(this as AttachmentFailure, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AttachmentFailure;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttachmentFailure&&(identical(other.itemName, _this.itemName) || other.itemName == _this.itemName)&&(identical(other.fileName, _this.fileName) || other.fileName == _this.fileName)&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}


@override
int get hashCode {
  final _this = this as AttachmentFailure;
  return Object.hash(runtimeType,_this.itemName,_this.fileName,_this.reason);
}

@override
String toString() {
  final _this = this as AttachmentFailure;
  return 'AttachmentFailure(itemName: ${_this.itemName}, fileName: ${_this.fileName}, reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $AttachmentFailureCopyWith<$Res>  {
  factory $AttachmentFailureCopyWith(AttachmentFailure value, $Res Function(AttachmentFailure) _then) = _$AttachmentFailureCopyWithImpl;
@useResult
$Res call({
 String itemName, String fileName, String reason
});




}
/// @nodoc
class _$AttachmentFailureCopyWithImpl<$Res>
    implements $AttachmentFailureCopyWith<$Res> {
  _$AttachmentFailureCopyWithImpl(this._self, this._then);

  final AttachmentFailure _self;
  final $Res Function(AttachmentFailure) _then;

/// Create a copy of AttachmentFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemName = null,Object? fileName = null,Object? reason = null,}) {
  return _then(AttachmentFailure(
itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AttachmentFailure].
extension AttachmentFailurePatterns on AttachmentFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttachmentFailure value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttachmentFailure() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttachmentFailure value)  $default,){
final _that = this;
switch (_that) {
case _AttachmentFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttachmentFailure value)?  $default,){
final _that = this;
switch (_that) {
case _AttachmentFailure() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String itemName,  String fileName,  String reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttachmentFailure() when $default != null:
return $default(_that.itemName,_that.fileName,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String itemName,  String fileName,  String reason)  $default,) {final _that = this;
switch (_that) {
case _AttachmentFailure():
return $default(_that.itemName,_that.fileName,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String itemName,  String fileName,  String reason)?  $default,) {final _that = this;
switch (_that) {
case _AttachmentFailure() when $default != null:
return $default(_that.itemName,_that.fileName,_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class _AttachmentFailure implements AttachmentFailure {
  const _AttachmentFailure({required this.itemName, required this.fileName, required this.reason});
  

@override final  String itemName;
@override final  String fileName;
@override final  String reason;

/// Create a copy of AttachmentFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttachmentFailureCopyWith<_AttachmentFailure> get copyWith => __$AttachmentFailureCopyWithImpl<_AttachmentFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttachmentFailure&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,itemName,fileName,reason);
}

@override
String toString() {
    return 'AttachmentFailure(itemName: $itemName, fileName: $fileName, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$AttachmentFailureCopyWith<$Res> implements $AttachmentFailureCopyWith<$Res> {
  factory _$AttachmentFailureCopyWith(_AttachmentFailure value, $Res Function(_AttachmentFailure) _then) = __$AttachmentFailureCopyWithImpl;
@override @useResult
$Res call({
 String itemName, String fileName, String reason
});




}
/// @nodoc
class __$AttachmentFailureCopyWithImpl<$Res>
    implements _$AttachmentFailureCopyWith<$Res> {
  __$AttachmentFailureCopyWithImpl(this._self, this._then);

  final _AttachmentFailure _self;
  final $Res Function(_AttachmentFailure) _then;

/// Create a copy of AttachmentFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemName = null,Object? fileName = null,Object? reason = null,}) {
  return _then(_AttachmentFailure(
itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$HomeboxImportState {

 MigrationPhase get phase;/// Item details read from the server so far / in total.
 int get fetched; int get fetchTotal;/// Item being read or whose files are being copied.
 String get currentItem; int get importedItems; int get skippedItems; int get filesDone; int get filesTotal;/// The server returned no `refs` (not updated yet), so files were skipped.
 bool get filesUnavailable; List<AttachmentFailure> get failures; MigrationError? get error; String? get errorDetail;
/// Create a copy of HomeboxImportState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeboxImportStateCopyWith<HomeboxImportState> get copyWith => _$HomeboxImportStateCopyWithImpl<HomeboxImportState>(this as HomeboxImportState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HomeboxImportState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeboxImportState&&(identical(other.phase, _this.phase) || other.phase == _this.phase)&&(identical(other.fetched, _this.fetched) || other.fetched == _this.fetched)&&(identical(other.fetchTotal, _this.fetchTotal) || other.fetchTotal == _this.fetchTotal)&&(identical(other.currentItem, _this.currentItem) || other.currentItem == _this.currentItem)&&(identical(other.importedItems, _this.importedItems) || other.importedItems == _this.importedItems)&&(identical(other.skippedItems, _this.skippedItems) || other.skippedItems == _this.skippedItems)&&(identical(other.filesDone, _this.filesDone) || other.filesDone == _this.filesDone)&&(identical(other.filesTotal, _this.filesTotal) || other.filesTotal == _this.filesTotal)&&(identical(other.filesUnavailable, _this.filesUnavailable) || other.filesUnavailable == _this.filesUnavailable)&&const DeepCollectionEquality().equals(other.failures, _this.failures)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.errorDetail, _this.errorDetail) || other.errorDetail == _this.errorDetail));
}


@override
int get hashCode {
  final _this = this as HomeboxImportState;
  return Object.hash(runtimeType,_this.phase,_this.fetched,_this.fetchTotal,_this.currentItem,_this.importedItems,_this.skippedItems,_this.filesDone,_this.filesTotal,_this.filesUnavailable,const DeepCollectionEquality().hash(_this.failures),_this.error,_this.errorDetail);
}

@override
String toString() {
  final _this = this as HomeboxImportState;
  return 'HomeboxImportState(phase: ${_this.phase}, fetched: ${_this.fetched}, fetchTotal: ${_this.fetchTotal}, currentItem: ${_this.currentItem}, importedItems: ${_this.importedItems}, skippedItems: ${_this.skippedItems}, filesDone: ${_this.filesDone}, filesTotal: ${_this.filesTotal}, filesUnavailable: ${_this.filesUnavailable}, failures: ${_this.failures}, error: ${_this.error}, errorDetail: ${_this.errorDetail})';
}


}

/// @nodoc
abstract mixin class $HomeboxImportStateCopyWith<$Res>  {
  factory $HomeboxImportStateCopyWith(HomeboxImportState value, $Res Function(HomeboxImportState) _then) = _$HomeboxImportStateCopyWithImpl;
@useResult
$Res call({
 MigrationPhase phase, int fetched, int fetchTotal, String currentItem, int importedItems, int skippedItems, int filesDone, int filesTotal, bool filesUnavailable, List<AttachmentFailure> failures, MigrationError? error, String? errorDetail
});




}
/// @nodoc
class _$HomeboxImportStateCopyWithImpl<$Res>
    implements $HomeboxImportStateCopyWith<$Res> {
  _$HomeboxImportStateCopyWithImpl(this._self, this._then);

  final HomeboxImportState _self;
  final $Res Function(HomeboxImportState) _then;

/// Create a copy of HomeboxImportState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phase = null,Object? fetched = null,Object? fetchTotal = null,Object? currentItem = null,Object? importedItems = null,Object? skippedItems = null,Object? filesDone = null,Object? filesTotal = null,Object? filesUnavailable = null,Object? failures = null,Object? error = freezed,Object? errorDetail = freezed,}) {
  return _then(HomeboxImportState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as MigrationPhase,fetched: null == fetched ? _self.fetched : fetched // ignore: cast_nullable_to_non_nullable
as int,fetchTotal: null == fetchTotal ? _self.fetchTotal : fetchTotal // ignore: cast_nullable_to_non_nullable
as int,currentItem: null == currentItem ? _self.currentItem : currentItem // ignore: cast_nullable_to_non_nullable
as String,importedItems: null == importedItems ? _self.importedItems : importedItems // ignore: cast_nullable_to_non_nullable
as int,skippedItems: null == skippedItems ? _self.skippedItems : skippedItems // ignore: cast_nullable_to_non_nullable
as int,filesDone: null == filesDone ? _self.filesDone : filesDone // ignore: cast_nullable_to_non_nullable
as int,filesTotal: null == filesTotal ? _self.filesTotal : filesTotal // ignore: cast_nullable_to_non_nullable
as int,filesUnavailable: null == filesUnavailable ? _self.filesUnavailable : filesUnavailable // ignore: cast_nullable_to_non_nullable
as bool,failures: null == failures ? _self.failures : failures // ignore: cast_nullable_to_non_nullable
as List<AttachmentFailure>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as MigrationError?,errorDetail: freezed == errorDetail ? _self.errorDetail : errorDetail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeboxImportState].
extension HomeboxImportStatePatterns on HomeboxImportState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeboxImportState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeboxImportState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeboxImportState value)  $default,){
final _that = this;
switch (_that) {
case _HomeboxImportState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeboxImportState value)?  $default,){
final _that = this;
switch (_that) {
case _HomeboxImportState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MigrationPhase phase,  int fetched,  int fetchTotal,  String currentItem,  int importedItems,  int skippedItems,  int filesDone,  int filesTotal,  bool filesUnavailable,  List<AttachmentFailure> failures,  MigrationError? error,  String? errorDetail)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeboxImportState() when $default != null:
return $default(_that.phase,_that.fetched,_that.fetchTotal,_that.currentItem,_that.importedItems,_that.skippedItems,_that.filesDone,_that.filesTotal,_that.filesUnavailable,_that.failures,_that.error,_that.errorDetail);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MigrationPhase phase,  int fetched,  int fetchTotal,  String currentItem,  int importedItems,  int skippedItems,  int filesDone,  int filesTotal,  bool filesUnavailable,  List<AttachmentFailure> failures,  MigrationError? error,  String? errorDetail)  $default,) {final _that = this;
switch (_that) {
case _HomeboxImportState():
return $default(_that.phase,_that.fetched,_that.fetchTotal,_that.currentItem,_that.importedItems,_that.skippedItems,_that.filesDone,_that.filesTotal,_that.filesUnavailable,_that.failures,_that.error,_that.errorDetail);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MigrationPhase phase,  int fetched,  int fetchTotal,  String currentItem,  int importedItems,  int skippedItems,  int filesDone,  int filesTotal,  bool filesUnavailable,  List<AttachmentFailure> failures,  MigrationError? error,  String? errorDetail)?  $default,) {final _that = this;
switch (_that) {
case _HomeboxImportState() when $default != null:
return $default(_that.phase,_that.fetched,_that.fetchTotal,_that.currentItem,_that.importedItems,_that.skippedItems,_that.filesDone,_that.filesTotal,_that.filesUnavailable,_that.failures,_that.error,_that.errorDetail);case _:
  return null;

}
}

}

/// @nodoc


class _HomeboxImportState implements HomeboxImportState {
  const _HomeboxImportState({this.phase = MigrationPhase.idle, this.fetched = 0, this.fetchTotal = 0, this.currentItem = '', this.importedItems = 0, this.skippedItems = 0, this.filesDone = 0, this.filesTotal = 0, this.filesUnavailable = false,  List<AttachmentFailure> failures = const <AttachmentFailure>[], this.error, this.errorDetail}): _failures = failures;
  

@override@JsonKey() final  MigrationPhase phase;
/// Item details read from the server so far / in total.
@override@JsonKey() final  int fetched;
@override@JsonKey() final  int fetchTotal;
/// Item being read or whose files are being copied.
@override@JsonKey() final  String currentItem;
@override@JsonKey() final  int importedItems;
@override@JsonKey() final  int skippedItems;
@override@JsonKey() final  int filesDone;
@override@JsonKey() final  int filesTotal;
/// The server returned no `refs` (not updated yet), so files were skipped.
@override@JsonKey() final  bool filesUnavailable;
 final  List<AttachmentFailure> _failures;
@override@JsonKey() List<AttachmentFailure> get failures {
  if (_failures is EqualUnmodifiableListView) return _failures;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_failures);
}

@override final  MigrationError? error;
@override final  String? errorDetail;

/// Create a copy of HomeboxImportState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeboxImportStateCopyWith<_HomeboxImportState> get copyWith => __$HomeboxImportStateCopyWithImpl<_HomeboxImportState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeboxImportState&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.fetched, fetched) || other.fetched == fetched)&&(identical(other.fetchTotal, fetchTotal) || other.fetchTotal == fetchTotal)&&(identical(other.currentItem, currentItem) || other.currentItem == currentItem)&&(identical(other.importedItems, importedItems) || other.importedItems == importedItems)&&(identical(other.skippedItems, skippedItems) || other.skippedItems == skippedItems)&&(identical(other.filesDone, filesDone) || other.filesDone == filesDone)&&(identical(other.filesTotal, filesTotal) || other.filesTotal == filesTotal)&&(identical(other.filesUnavailable, filesUnavailable) || other.filesUnavailable == filesUnavailable)&&const DeepCollectionEquality().equals(other.failures, _failures)&&(identical(other.error, error) || other.error == error)&&(identical(other.errorDetail, errorDetail) || other.errorDetail == errorDetail));
}


@override
int get hashCode {
    return Object.hash(runtimeType,phase,fetched,fetchTotal,currentItem,importedItems,skippedItems,filesDone,filesTotal,filesUnavailable,const DeepCollectionEquality().hash(_failures),error,errorDetail);
}

@override
String toString() {
    return 'HomeboxImportState(phase: $phase, fetched: $fetched, fetchTotal: $fetchTotal, currentItem: $currentItem, importedItems: $importedItems, skippedItems: $skippedItems, filesDone: $filesDone, filesTotal: $filesTotal, filesUnavailable: $filesUnavailable, failures: $failures, error: $error, errorDetail: $errorDetail)';
}


}

/// @nodoc
abstract mixin class _$HomeboxImportStateCopyWith<$Res> implements $HomeboxImportStateCopyWith<$Res> {
  factory _$HomeboxImportStateCopyWith(_HomeboxImportState value, $Res Function(_HomeboxImportState) _then) = __$HomeboxImportStateCopyWithImpl;
@override @useResult
$Res call({
 MigrationPhase phase, int fetched, int fetchTotal, String currentItem, int importedItems, int skippedItems, int filesDone, int filesTotal, bool filesUnavailable, List<AttachmentFailure> failures, MigrationError? error, String? errorDetail
});




}
/// @nodoc
class __$HomeboxImportStateCopyWithImpl<$Res>
    implements _$HomeboxImportStateCopyWith<$Res> {
  __$HomeboxImportStateCopyWithImpl(this._self, this._then);

  final _HomeboxImportState _self;
  final $Res Function(_HomeboxImportState) _then;

/// Create a copy of HomeboxImportState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phase = null,Object? fetched = null,Object? fetchTotal = null,Object? currentItem = null,Object? importedItems = null,Object? skippedItems = null,Object? filesDone = null,Object? filesTotal = null,Object? filesUnavailable = null,Object? failures = null,Object? error = freezed,Object? errorDetail = freezed,}) {
  return _then(_HomeboxImportState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as MigrationPhase,fetched: null == fetched ? _self.fetched : fetched // ignore: cast_nullable_to_non_nullable
as int,fetchTotal: null == fetchTotal ? _self.fetchTotal : fetchTotal // ignore: cast_nullable_to_non_nullable
as int,currentItem: null == currentItem ? _self.currentItem : currentItem // ignore: cast_nullable_to_non_nullable
as String,importedItems: null == importedItems ? _self.importedItems : importedItems // ignore: cast_nullable_to_non_nullable
as int,skippedItems: null == skippedItems ? _self.skippedItems : skippedItems // ignore: cast_nullable_to_non_nullable
as int,filesDone: null == filesDone ? _self.filesDone : filesDone // ignore: cast_nullable_to_non_nullable
as int,filesTotal: null == filesTotal ? _self.filesTotal : filesTotal // ignore: cast_nullable_to_non_nullable
as int,filesUnavailable: null == filesUnavailable ? _self.filesUnavailable : filesUnavailable // ignore: cast_nullable_to_non_nullable
as bool,failures: null == failures ? _self._failures : failures // ignore: cast_nullable_to_non_nullable
as List<AttachmentFailure>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as MigrationError?,errorDetail: freezed == errorDetail ? _self.errorDetail : errorDetail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$LiveImportState {

 MigrationPhase get phase;/// What the server holds, set once it was read.
 Map<LiveKind, int> get counts;/// Progress of the current step.
 int get done; int get total; ImportSummary? get summary; MigrationError? get error; String? get errorDetail;
/// Create a copy of LiveImportState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LiveImportStateCopyWith<LiveImportState> get copyWith => _$LiveImportStateCopyWithImpl<LiveImportState>(this as LiveImportState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LiveImportState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LiveImportState&&(identical(other.phase, _this.phase) || other.phase == _this.phase)&&const DeepCollectionEquality().equals(other.counts, _this.counts)&&(identical(other.done, _this.done) || other.done == _this.done)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.summary, _this.summary) || other.summary == _this.summary)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.errorDetail, _this.errorDetail) || other.errorDetail == _this.errorDetail));
}


@override
int get hashCode {
  final _this = this as LiveImportState;
  return Object.hash(runtimeType,_this.phase,const DeepCollectionEquality().hash(_this.counts),_this.done,_this.total,_this.summary,_this.error,_this.errorDetail);
}

@override
String toString() {
  final _this = this as LiveImportState;
  return 'LiveImportState(phase: ${_this.phase}, counts: ${_this.counts}, done: ${_this.done}, total: ${_this.total}, summary: ${_this.summary}, error: ${_this.error}, errorDetail: ${_this.errorDetail})';
}


}

/// @nodoc
abstract mixin class $LiveImportStateCopyWith<$Res>  {
  factory $LiveImportStateCopyWith(LiveImportState value, $Res Function(LiveImportState) _then) = _$LiveImportStateCopyWithImpl;
@useResult
$Res call({
 MigrationPhase phase, Map<LiveKind, int> counts, int done, int total, ImportSummary? summary, MigrationError? error, String? errorDetail
});


$ImportSummaryCopyWith<$Res>? get summary;

}
/// @nodoc
class _$LiveImportStateCopyWithImpl<$Res>
    implements $LiveImportStateCopyWith<$Res> {
  _$LiveImportStateCopyWithImpl(this._self, this._then);

  final LiveImportState _self;
  final $Res Function(LiveImportState) _then;

/// Create a copy of LiveImportState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phase = null,Object? counts = null,Object? done = null,Object? total = null,Object? summary = freezed,Object? error = freezed,Object? errorDetail = freezed,}) {
  return _then(LiveImportState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as MigrationPhase,counts: null == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as Map<LiveKind, int>,done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as ImportSummary?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as MigrationError?,errorDetail: freezed == errorDetail ? _self.errorDetail : errorDetail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of LiveImportState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImportSummaryCopyWith<$Res>? get summary {
    if (_self.summary == null) {
    return null;
  }

  return $ImportSummaryCopyWith<$Res>(_self.summary!, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}


/// Adds pattern-matching-related methods to [LiveImportState].
extension LiveImportStatePatterns on LiveImportState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LiveImportState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LiveImportState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LiveImportState value)  $default,){
final _that = this;
switch (_that) {
case _LiveImportState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LiveImportState value)?  $default,){
final _that = this;
switch (_that) {
case _LiveImportState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MigrationPhase phase,  Map<LiveKind, int> counts,  int done,  int total,  ImportSummary? summary,  MigrationError? error,  String? errorDetail)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LiveImportState() when $default != null:
return $default(_that.phase,_that.counts,_that.done,_that.total,_that.summary,_that.error,_that.errorDetail);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MigrationPhase phase,  Map<LiveKind, int> counts,  int done,  int total,  ImportSummary? summary,  MigrationError? error,  String? errorDetail)  $default,) {final _that = this;
switch (_that) {
case _LiveImportState():
return $default(_that.phase,_that.counts,_that.done,_that.total,_that.summary,_that.error,_that.errorDetail);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MigrationPhase phase,  Map<LiveKind, int> counts,  int done,  int total,  ImportSummary? summary,  MigrationError? error,  String? errorDetail)?  $default,) {final _that = this;
switch (_that) {
case _LiveImportState() when $default != null:
return $default(_that.phase,_that.counts,_that.done,_that.total,_that.summary,_that.error,_that.errorDetail);case _:
  return null;

}
}

}

/// @nodoc


class _LiveImportState implements LiveImportState {
  const _LiveImportState({this.phase = MigrationPhase.idle,  Map<LiveKind, int> counts = const <LiveKind, int>{}, this.done = 0, this.total = 0, this.summary, this.error, this.errorDetail}): _counts = counts;
  

@override@JsonKey() final  MigrationPhase phase;
/// What the server holds, set once it was read.
 final  Map<LiveKind, int> _counts;
/// What the server holds, set once it was read.
@override@JsonKey() Map<LiveKind, int> get counts {
  if (_counts is EqualUnmodifiableMapView) return _counts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_counts);
}

/// Progress of the current step.
@override@JsonKey() final  int done;
@override@JsonKey() final  int total;
@override final  ImportSummary? summary;
@override final  MigrationError? error;
@override final  String? errorDetail;

/// Create a copy of LiveImportState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LiveImportStateCopyWith<_LiveImportState> get copyWith => __$LiveImportStateCopyWithImpl<_LiveImportState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LiveImportState&&(identical(other.phase, phase) || other.phase == phase)&&const DeepCollectionEquality().equals(other.counts, _counts)&&(identical(other.done, done) || other.done == done)&&(identical(other.total, total) || other.total == total)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.error, error) || other.error == error)&&(identical(other.errorDetail, errorDetail) || other.errorDetail == errorDetail));
}


@override
int get hashCode {
    return Object.hash(runtimeType,phase,const DeepCollectionEquality().hash(_counts),done,total,summary,error,errorDetail);
}

@override
String toString() {
    return 'LiveImportState(phase: $phase, counts: $counts, done: $done, total: $total, summary: $summary, error: $error, errorDetail: $errorDetail)';
}


}

/// @nodoc
abstract mixin class _$LiveImportStateCopyWith<$Res> implements $LiveImportStateCopyWith<$Res> {
  factory _$LiveImportStateCopyWith(_LiveImportState value, $Res Function(_LiveImportState) _then) = __$LiveImportStateCopyWithImpl;
@override @useResult
$Res call({
 MigrationPhase phase, Map<LiveKind, int> counts, int done, int total, ImportSummary? summary, MigrationError? error, String? errorDetail
});


@override $ImportSummaryCopyWith<$Res>? get summary;

}
/// @nodoc
class __$LiveImportStateCopyWithImpl<$Res>
    implements _$LiveImportStateCopyWith<$Res> {
  __$LiveImportStateCopyWithImpl(this._self, this._then);

  final _LiveImportState _self;
  final $Res Function(_LiveImportState) _then;

/// Create a copy of LiveImportState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phase = null,Object? counts = null,Object? done = null,Object? total = null,Object? summary = freezed,Object? error = freezed,Object? errorDetail = freezed,}) {
  return _then(_LiveImportState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as MigrationPhase,counts: null == counts ? _self._counts : counts // ignore: cast_nullable_to_non_nullable
as Map<LiveKind, int>,done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as ImportSummary?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as MigrationError?,errorDetail: freezed == errorDetail ? _self.errorDetail : errorDetail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of LiveImportState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImportSummaryCopyWith<$Res>? get summary {
    if (_self.summary == null) {
    return null;
  }

  return $ImportSummaryCopyWith<$Res>(_self.summary!, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}

/// @nodoc
mixin _$SpoolmanImportState {

 MigrationPhase get phase; int get spoolCount;/// Distinct Spoolman locations, how Hoomi will place them.
 List<String> get locationNames; Map<String, int> get locationSpools;/// Spoolman location → Hoomi location id.
 Map<String, String> get locationMap; bool get locationsLoaded; ImportSummary? get summary; MigrationError? get error; String? get errorDetail;
/// Create a copy of SpoolmanImportState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpoolmanImportStateCopyWith<SpoolmanImportState> get copyWith => _$SpoolmanImportStateCopyWithImpl<SpoolmanImportState>(this as SpoolmanImportState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SpoolmanImportState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpoolmanImportState&&(identical(other.phase, _this.phase) || other.phase == _this.phase)&&(identical(other.spoolCount, _this.spoolCount) || other.spoolCount == _this.spoolCount)&&const DeepCollectionEquality().equals(other.locationNames, _this.locationNames)&&const DeepCollectionEquality().equals(other.locationSpools, _this.locationSpools)&&const DeepCollectionEquality().equals(other.locationMap, _this.locationMap)&&(identical(other.locationsLoaded, _this.locationsLoaded) || other.locationsLoaded == _this.locationsLoaded)&&(identical(other.summary, _this.summary) || other.summary == _this.summary)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.errorDetail, _this.errorDetail) || other.errorDetail == _this.errorDetail));
}


@override
int get hashCode {
  final _this = this as SpoolmanImportState;
  return Object.hash(runtimeType,_this.phase,_this.spoolCount,const DeepCollectionEquality().hash(_this.locationNames),const DeepCollectionEquality().hash(_this.locationSpools),const DeepCollectionEquality().hash(_this.locationMap),_this.locationsLoaded,_this.summary,_this.error,_this.errorDetail);
}

@override
String toString() {
  final _this = this as SpoolmanImportState;
  return 'SpoolmanImportState(phase: ${_this.phase}, spoolCount: ${_this.spoolCount}, locationNames: ${_this.locationNames}, locationSpools: ${_this.locationSpools}, locationMap: ${_this.locationMap}, locationsLoaded: ${_this.locationsLoaded}, summary: ${_this.summary}, error: ${_this.error}, errorDetail: ${_this.errorDetail})';
}


}

/// @nodoc
abstract mixin class $SpoolmanImportStateCopyWith<$Res>  {
  factory $SpoolmanImportStateCopyWith(SpoolmanImportState value, $Res Function(SpoolmanImportState) _then) = _$SpoolmanImportStateCopyWithImpl;
@useResult
$Res call({
 MigrationPhase phase, int spoolCount, List<String> locationNames, Map<String, int> locationSpools, Map<String, String> locationMap, bool locationsLoaded, ImportSummary? summary, MigrationError? error, String? errorDetail
});


$ImportSummaryCopyWith<$Res>? get summary;

}
/// @nodoc
class _$SpoolmanImportStateCopyWithImpl<$Res>
    implements $SpoolmanImportStateCopyWith<$Res> {
  _$SpoolmanImportStateCopyWithImpl(this._self, this._then);

  final SpoolmanImportState _self;
  final $Res Function(SpoolmanImportState) _then;

/// Create a copy of SpoolmanImportState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phase = null,Object? spoolCount = null,Object? locationNames = null,Object? locationSpools = null,Object? locationMap = null,Object? locationsLoaded = null,Object? summary = freezed,Object? error = freezed,Object? errorDetail = freezed,}) {
  return _then(SpoolmanImportState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as MigrationPhase,spoolCount: null == spoolCount ? _self.spoolCount : spoolCount // ignore: cast_nullable_to_non_nullable
as int,locationNames: null == locationNames ? _self.locationNames : locationNames // ignore: cast_nullable_to_non_nullable
as List<String>,locationSpools: null == locationSpools ? _self.locationSpools : locationSpools // ignore: cast_nullable_to_non_nullable
as Map<String, int>,locationMap: null == locationMap ? _self.locationMap : locationMap // ignore: cast_nullable_to_non_nullable
as Map<String, String>,locationsLoaded: null == locationsLoaded ? _self.locationsLoaded : locationsLoaded // ignore: cast_nullable_to_non_nullable
as bool,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as ImportSummary?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as MigrationError?,errorDetail: freezed == errorDetail ? _self.errorDetail : errorDetail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of SpoolmanImportState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImportSummaryCopyWith<$Res>? get summary {
    if (_self.summary == null) {
    return null;
  }

  return $ImportSummaryCopyWith<$Res>(_self.summary!, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}


/// Adds pattern-matching-related methods to [SpoolmanImportState].
extension SpoolmanImportStatePatterns on SpoolmanImportState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpoolmanImportState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpoolmanImportState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpoolmanImportState value)  $default,){
final _that = this;
switch (_that) {
case _SpoolmanImportState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpoolmanImportState value)?  $default,){
final _that = this;
switch (_that) {
case _SpoolmanImportState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MigrationPhase phase,  int spoolCount,  List<String> locationNames,  Map<String, int> locationSpools,  Map<String, String> locationMap,  bool locationsLoaded,  ImportSummary? summary,  MigrationError? error,  String? errorDetail)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpoolmanImportState() when $default != null:
return $default(_that.phase,_that.spoolCount,_that.locationNames,_that.locationSpools,_that.locationMap,_that.locationsLoaded,_that.summary,_that.error,_that.errorDetail);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MigrationPhase phase,  int spoolCount,  List<String> locationNames,  Map<String, int> locationSpools,  Map<String, String> locationMap,  bool locationsLoaded,  ImportSummary? summary,  MigrationError? error,  String? errorDetail)  $default,) {final _that = this;
switch (_that) {
case _SpoolmanImportState():
return $default(_that.phase,_that.spoolCount,_that.locationNames,_that.locationSpools,_that.locationMap,_that.locationsLoaded,_that.summary,_that.error,_that.errorDetail);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MigrationPhase phase,  int spoolCount,  List<String> locationNames,  Map<String, int> locationSpools,  Map<String, String> locationMap,  bool locationsLoaded,  ImportSummary? summary,  MigrationError? error,  String? errorDetail)?  $default,) {final _that = this;
switch (_that) {
case _SpoolmanImportState() when $default != null:
return $default(_that.phase,_that.spoolCount,_that.locationNames,_that.locationSpools,_that.locationMap,_that.locationsLoaded,_that.summary,_that.error,_that.errorDetail);case _:
  return null;

}
}

}

/// @nodoc


class _SpoolmanImportState implements SpoolmanImportState {
  const _SpoolmanImportState({this.phase = MigrationPhase.idle, this.spoolCount = 0,  List<String> locationNames = const <String>[],  Map<String, int> locationSpools = const <String, int>{},  Map<String, String> locationMap = const <String, String>{}, this.locationsLoaded = false, this.summary, this.error, this.errorDetail}): _locationNames = locationNames,_locationSpools = locationSpools,_locationMap = locationMap;
  

@override@JsonKey() final  MigrationPhase phase;
@override@JsonKey() final  int spoolCount;
/// Distinct Spoolman locations, how Hoomi will place them.
 final  List<String> _locationNames;
/// Distinct Spoolman locations, how Hoomi will place them.
@override@JsonKey() List<String> get locationNames {
  if (_locationNames is EqualUnmodifiableListView) return _locationNames;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_locationNames);
}

 final  Map<String, int> _locationSpools;
@override@JsonKey() Map<String, int> get locationSpools {
  if (_locationSpools is EqualUnmodifiableMapView) return _locationSpools;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_locationSpools);
}

/// Spoolman location → Hoomi location id.
 final  Map<String, String> _locationMap;
/// Spoolman location → Hoomi location id.
@override@JsonKey() Map<String, String> get locationMap {
  if (_locationMap is EqualUnmodifiableMapView) return _locationMap;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_locationMap);
}

@override@JsonKey() final  bool locationsLoaded;
@override final  ImportSummary? summary;
@override final  MigrationError? error;
@override final  String? errorDetail;

/// Create a copy of SpoolmanImportState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpoolmanImportStateCopyWith<_SpoolmanImportState> get copyWith => __$SpoolmanImportStateCopyWithImpl<_SpoolmanImportState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpoolmanImportState&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.spoolCount, spoolCount) || other.spoolCount == spoolCount)&&const DeepCollectionEquality().equals(other.locationNames, _locationNames)&&const DeepCollectionEquality().equals(other.locationSpools, _locationSpools)&&const DeepCollectionEquality().equals(other.locationMap, _locationMap)&&(identical(other.locationsLoaded, locationsLoaded) || other.locationsLoaded == locationsLoaded)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.error, error) || other.error == error)&&(identical(other.errorDetail, errorDetail) || other.errorDetail == errorDetail));
}


@override
int get hashCode {
    return Object.hash(runtimeType,phase,spoolCount,const DeepCollectionEquality().hash(_locationNames),const DeepCollectionEquality().hash(_locationSpools),const DeepCollectionEquality().hash(_locationMap),locationsLoaded,summary,error,errorDetail);
}

@override
String toString() {
    return 'SpoolmanImportState(phase: $phase, spoolCount: $spoolCount, locationNames: $locationNames, locationSpools: $locationSpools, locationMap: $locationMap, locationsLoaded: $locationsLoaded, summary: $summary, error: $error, errorDetail: $errorDetail)';
}


}

/// @nodoc
abstract mixin class _$SpoolmanImportStateCopyWith<$Res> implements $SpoolmanImportStateCopyWith<$Res> {
  factory _$SpoolmanImportStateCopyWith(_SpoolmanImportState value, $Res Function(_SpoolmanImportState) _then) = __$SpoolmanImportStateCopyWithImpl;
@override @useResult
$Res call({
 MigrationPhase phase, int spoolCount, List<String> locationNames, Map<String, int> locationSpools, Map<String, String> locationMap, bool locationsLoaded, ImportSummary? summary, MigrationError? error, String? errorDetail
});


@override $ImportSummaryCopyWith<$Res>? get summary;

}
/// @nodoc
class __$SpoolmanImportStateCopyWithImpl<$Res>
    implements _$SpoolmanImportStateCopyWith<$Res> {
  __$SpoolmanImportStateCopyWithImpl(this._self, this._then);

  final _SpoolmanImportState _self;
  final $Res Function(_SpoolmanImportState) _then;

/// Create a copy of SpoolmanImportState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phase = null,Object? spoolCount = null,Object? locationNames = null,Object? locationSpools = null,Object? locationMap = null,Object? locationsLoaded = null,Object? summary = freezed,Object? error = freezed,Object? errorDetail = freezed,}) {
  return _then(_SpoolmanImportState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as MigrationPhase,spoolCount: null == spoolCount ? _self.spoolCount : spoolCount // ignore: cast_nullable_to_non_nullable
as int,locationNames: null == locationNames ? _self._locationNames : locationNames // ignore: cast_nullable_to_non_nullable
as List<String>,locationSpools: null == locationSpools ? _self._locationSpools : locationSpools // ignore: cast_nullable_to_non_nullable
as Map<String, int>,locationMap: null == locationMap ? _self._locationMap : locationMap // ignore: cast_nullable_to_non_nullable
as Map<String, String>,locationsLoaded: null == locationsLoaded ? _self.locationsLoaded : locationsLoaded // ignore: cast_nullable_to_non_nullable
as bool,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as ImportSummary?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as MigrationError?,errorDetail: freezed == errorDetail ? _self.errorDetail : errorDetail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of SpoolmanImportState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImportSummaryCopyWith<$Res>? get summary {
    if (_self.summary == null) {
    return null;
  }

  return $ImportSummaryCopyWith<$Res>(_self.summary!, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}

// dart format on
