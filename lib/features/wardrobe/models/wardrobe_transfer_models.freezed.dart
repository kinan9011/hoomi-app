// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wardrobe_transfer_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WardrobeImportCapabilities {

 bool get paste; bool get screenshot; bool get invoice; bool get receipt; bool get email; bool get barcode; bool get url; bool get siteRules;
/// Create a copy of WardrobeImportCapabilities
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeImportCapabilitiesCopyWith<WardrobeImportCapabilities> get copyWith => _$WardrobeImportCapabilitiesCopyWithImpl<WardrobeImportCapabilities>(this as WardrobeImportCapabilities, _$identity);

  /// Serializes this WardrobeImportCapabilities to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeImportCapabilities;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeImportCapabilities&&(identical(other.paste, _this.paste) || other.paste == _this.paste)&&(identical(other.screenshot, _this.screenshot) || other.screenshot == _this.screenshot)&&(identical(other.invoice, _this.invoice) || other.invoice == _this.invoice)&&(identical(other.receipt, _this.receipt) || other.receipt == _this.receipt)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.barcode, _this.barcode) || other.barcode == _this.barcode)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.siteRules, _this.siteRules) || other.siteRules == _this.siteRules));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeImportCapabilities;
  return Object.hash(runtimeType,_this.paste,_this.screenshot,_this.invoice,_this.receipt,_this.email,_this.barcode,_this.url,_this.siteRules);
}

@override
String toString() {
  final _this = this as WardrobeImportCapabilities;
  return 'WardrobeImportCapabilities(paste: ${_this.paste}, screenshot: ${_this.screenshot}, invoice: ${_this.invoice}, receipt: ${_this.receipt}, email: ${_this.email}, barcode: ${_this.barcode}, url: ${_this.url}, siteRules: ${_this.siteRules})';
}


}

/// @nodoc
abstract mixin class $WardrobeImportCapabilitiesCopyWith<$Res>  {
  factory $WardrobeImportCapabilitiesCopyWith(WardrobeImportCapabilities value, $Res Function(WardrobeImportCapabilities) _then) = _$WardrobeImportCapabilitiesCopyWithImpl;
@useResult
$Res call({
 bool paste, bool screenshot, bool invoice, bool receipt, bool email, bool barcode, bool url, bool siteRules
});




}
/// @nodoc
class _$WardrobeImportCapabilitiesCopyWithImpl<$Res>
    implements $WardrobeImportCapabilitiesCopyWith<$Res> {
  _$WardrobeImportCapabilitiesCopyWithImpl(this._self, this._then);

  final WardrobeImportCapabilities _self;
  final $Res Function(WardrobeImportCapabilities) _then;

/// Create a copy of WardrobeImportCapabilities
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? paste = null,Object? screenshot = null,Object? invoice = null,Object? receipt = null,Object? email = null,Object? barcode = null,Object? url = null,Object? siteRules = null,}) {
  return _then(WardrobeImportCapabilities(
paste: null == paste ? _self.paste : paste // ignore: cast_nullable_to_non_nullable
as bool,screenshot: null == screenshot ? _self.screenshot : screenshot // ignore: cast_nullable_to_non_nullable
as bool,invoice: null == invoice ? _self.invoice : invoice // ignore: cast_nullable_to_non_nullable
as bool,receipt: null == receipt ? _self.receipt : receipt // ignore: cast_nullable_to_non_nullable
as bool,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as bool,barcode: null == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as bool,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as bool,siteRules: null == siteRules ? _self.siteRules : siteRules // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeImportCapabilities].
extension WardrobeImportCapabilitiesPatterns on WardrobeImportCapabilities {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeImportCapabilities value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeImportCapabilities() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeImportCapabilities value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeImportCapabilities():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeImportCapabilities value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeImportCapabilities() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool paste,  bool screenshot,  bool invoice,  bool receipt,  bool email,  bool barcode,  bool url,  bool siteRules)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeImportCapabilities() when $default != null:
return $default(_that.paste,_that.screenshot,_that.invoice,_that.receipt,_that.email,_that.barcode,_that.url,_that.siteRules);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool paste,  bool screenshot,  bool invoice,  bool receipt,  bool email,  bool barcode,  bool url,  bool siteRules)  $default,) {final _that = this;
switch (_that) {
case _WardrobeImportCapabilities():
return $default(_that.paste,_that.screenshot,_that.invoice,_that.receipt,_that.email,_that.barcode,_that.url,_that.siteRules);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool paste,  bool screenshot,  bool invoice,  bool receipt,  bool email,  bool barcode,  bool url,  bool siteRules)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeImportCapabilities() when $default != null:
return $default(_that.paste,_that.screenshot,_that.invoice,_that.receipt,_that.email,_that.barcode,_that.url,_that.siteRules);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeImportCapabilities extends WardrobeImportCapabilities {
  const _WardrobeImportCapabilities({this.paste = false, this.screenshot = false, this.invoice = false, this.receipt = false, this.email = false, this.barcode = false, this.url = false, this.siteRules = false}): super._();
  factory _WardrobeImportCapabilities.fromJson(Map<String, dynamic> json) => _$WardrobeImportCapabilitiesFromJson(json);

@override@JsonKey() final  bool paste;
@override@JsonKey() final  bool screenshot;
@override@JsonKey() final  bool invoice;
@override@JsonKey() final  bool receipt;
@override@JsonKey() final  bool email;
@override@JsonKey() final  bool barcode;
@override@JsonKey() final  bool url;
@override@JsonKey() final  bool siteRules;

/// Create a copy of WardrobeImportCapabilities
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeImportCapabilitiesCopyWith<_WardrobeImportCapabilities> get copyWith => __$WardrobeImportCapabilitiesCopyWithImpl<_WardrobeImportCapabilities>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeImportCapabilitiesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeImportCapabilities&&(identical(other.paste, paste) || other.paste == paste)&&(identical(other.screenshot, screenshot) || other.screenshot == screenshot)&&(identical(other.invoice, invoice) || other.invoice == invoice)&&(identical(other.receipt, receipt) || other.receipt == receipt)&&(identical(other.email, email) || other.email == email)&&(identical(other.barcode, barcode) || other.barcode == barcode)&&(identical(other.url, url) || other.url == url)&&(identical(other.siteRules, siteRules) || other.siteRules == siteRules));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,paste,screenshot,invoice,receipt,email,barcode,url,siteRules);
}

@override
String toString() {
    return 'WardrobeImportCapabilities(paste: $paste, screenshot: $screenshot, invoice: $invoice, receipt: $receipt, email: $email, barcode: $barcode, url: $url, siteRules: $siteRules)';
}


}

/// @nodoc
abstract mixin class _$WardrobeImportCapabilitiesCopyWith<$Res> implements $WardrobeImportCapabilitiesCopyWith<$Res> {
  factory _$WardrobeImportCapabilitiesCopyWith(_WardrobeImportCapabilities value, $Res Function(_WardrobeImportCapabilities) _then) = __$WardrobeImportCapabilitiesCopyWithImpl;
@override @useResult
$Res call({
 bool paste, bool screenshot, bool invoice, bool receipt, bool email, bool barcode, bool url, bool siteRules
});




}
/// @nodoc
class __$WardrobeImportCapabilitiesCopyWithImpl<$Res>
    implements _$WardrobeImportCapabilitiesCopyWith<$Res> {
  __$WardrobeImportCapabilitiesCopyWithImpl(this._self, this._then);

  final _WardrobeImportCapabilities _self;
  final $Res Function(_WardrobeImportCapabilities) _then;

/// Create a copy of WardrobeImportCapabilities
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? paste = null,Object? screenshot = null,Object? invoice = null,Object? receipt = null,Object? email = null,Object? barcode = null,Object? url = null,Object? siteRules = null,}) {
  return _then(_WardrobeImportCapabilities(
paste: null == paste ? _self.paste : paste // ignore: cast_nullable_to_non_nullable
as bool,screenshot: null == screenshot ? _self.screenshot : screenshot // ignore: cast_nullable_to_non_nullable
as bool,invoice: null == invoice ? _self.invoice : invoice // ignore: cast_nullable_to_non_nullable
as bool,receipt: null == receipt ? _self.receipt : receipt // ignore: cast_nullable_to_non_nullable
as bool,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as bool,barcode: null == barcode ? _self.barcode : barcode // ignore: cast_nullable_to_non_nullable
as bool,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as bool,siteRules: null == siteRules ? _self.siteRules : siteRules // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$WardrobeImportField {

 String get fieldKey; String get value; String get kind; String get status;
/// Create a copy of WardrobeImportField
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeImportFieldCopyWith<WardrobeImportField> get copyWith => _$WardrobeImportFieldCopyWithImpl<WardrobeImportField>(this as WardrobeImportField, _$identity);

  /// Serializes this WardrobeImportField to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeImportField;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeImportField&&(identical(other.fieldKey, _this.fieldKey) || other.fieldKey == _this.fieldKey)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeImportField;
  return Object.hash(runtimeType,_this.fieldKey,_this.value,_this.kind,_this.status);
}

@override
String toString() {
  final _this = this as WardrobeImportField;
  return 'WardrobeImportField(fieldKey: ${_this.fieldKey}, value: ${_this.value}, kind: ${_this.kind}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $WardrobeImportFieldCopyWith<$Res>  {
  factory $WardrobeImportFieldCopyWith(WardrobeImportField value, $Res Function(WardrobeImportField) _then) = _$WardrobeImportFieldCopyWithImpl;
@useResult
$Res call({
 String fieldKey, String value, String kind, String status
});




}
/// @nodoc
class _$WardrobeImportFieldCopyWithImpl<$Res>
    implements $WardrobeImportFieldCopyWith<$Res> {
  _$WardrobeImportFieldCopyWithImpl(this._self, this._then);

  final WardrobeImportField _self;
  final $Res Function(WardrobeImportField) _then;

/// Create a copy of WardrobeImportField
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fieldKey = null,Object? value = null,Object? kind = null,Object? status = null,}) {
  return _then(WardrobeImportField(
fieldKey: null == fieldKey ? _self.fieldKey : fieldKey // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeImportField].
extension WardrobeImportFieldPatterns on WardrobeImportField {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeImportField value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeImportField() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeImportField value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeImportField():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeImportField value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeImportField() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String fieldKey,  String value,  String kind,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeImportField() when $default != null:
return $default(_that.fieldKey,_that.value,_that.kind,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String fieldKey,  String value,  String kind,  String status)  $default,) {final _that = this;
switch (_that) {
case _WardrobeImportField():
return $default(_that.fieldKey,_that.value,_that.kind,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String fieldKey,  String value,  String kind,  String status)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeImportField() when $default != null:
return $default(_that.fieldKey,_that.value,_that.kind,_that.status);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeImportField implements WardrobeImportField {
  const _WardrobeImportField({required this.fieldKey, required this.value, required this.kind, required this.status});
  factory _WardrobeImportField.fromJson(Map<String, dynamic> json) => _$WardrobeImportFieldFromJson(json);

@override final  String fieldKey;
@override final  String value;
@override final  String kind;
@override final  String status;

/// Create a copy of WardrobeImportField
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeImportFieldCopyWith<_WardrobeImportField> get copyWith => __$WardrobeImportFieldCopyWithImpl<_WardrobeImportField>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeImportFieldToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeImportField&&(identical(other.fieldKey, fieldKey) || other.fieldKey == fieldKey)&&(identical(other.value, value) || other.value == value)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,fieldKey,value,kind,status);
}

@override
String toString() {
    return 'WardrobeImportField(fieldKey: $fieldKey, value: $value, kind: $kind, status: $status)';
}


}

/// @nodoc
abstract mixin class _$WardrobeImportFieldCopyWith<$Res> implements $WardrobeImportFieldCopyWith<$Res> {
  factory _$WardrobeImportFieldCopyWith(_WardrobeImportField value, $Res Function(_WardrobeImportField) _then) = __$WardrobeImportFieldCopyWithImpl;
@override @useResult
$Res call({
 String fieldKey, String value, String kind, String status
});




}
/// @nodoc
class __$WardrobeImportFieldCopyWithImpl<$Res>
    implements _$WardrobeImportFieldCopyWith<$Res> {
  __$WardrobeImportFieldCopyWithImpl(this._self, this._then);

  final _WardrobeImportField _self;
  final $Res Function(_WardrobeImportField) _then;

/// Create a copy of WardrobeImportField
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fieldKey = null,Object? value = null,Object? kind = null,Object? status = null,}) {
  return _then(_WardrobeImportField(
fieldKey: null == fieldKey ? _self.fieldKey : fieldKey // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardrobeUrlDiagnostics {

 List<String> get contributors; int get fieldsFilled; int get fieldsSupported; int get coveragePct; bool get sparse; String get outcome; String? get finalUrl;
/// Create a copy of WardrobeUrlDiagnostics
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeUrlDiagnosticsCopyWith<WardrobeUrlDiagnostics> get copyWith => _$WardrobeUrlDiagnosticsCopyWithImpl<WardrobeUrlDiagnostics>(this as WardrobeUrlDiagnostics, _$identity);

  /// Serializes this WardrobeUrlDiagnostics to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeUrlDiagnostics;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeUrlDiagnostics&&const DeepCollectionEquality().equals(other.contributors, _this.contributors)&&(identical(other.fieldsFilled, _this.fieldsFilled) || other.fieldsFilled == _this.fieldsFilled)&&(identical(other.fieldsSupported, _this.fieldsSupported) || other.fieldsSupported == _this.fieldsSupported)&&(identical(other.coveragePct, _this.coveragePct) || other.coveragePct == _this.coveragePct)&&(identical(other.sparse, _this.sparse) || other.sparse == _this.sparse)&&(identical(other.outcome, _this.outcome) || other.outcome == _this.outcome)&&(identical(other.finalUrl, _this.finalUrl) || other.finalUrl == _this.finalUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeUrlDiagnostics;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.contributors),_this.fieldsFilled,_this.fieldsSupported,_this.coveragePct,_this.sparse,_this.outcome,_this.finalUrl);
}

@override
String toString() {
  final _this = this as WardrobeUrlDiagnostics;
  return 'WardrobeUrlDiagnostics(contributors: ${_this.contributors}, fieldsFilled: ${_this.fieldsFilled}, fieldsSupported: ${_this.fieldsSupported}, coveragePct: ${_this.coveragePct}, sparse: ${_this.sparse}, outcome: ${_this.outcome}, finalUrl: ${_this.finalUrl})';
}


}

/// @nodoc
abstract mixin class $WardrobeUrlDiagnosticsCopyWith<$Res>  {
  factory $WardrobeUrlDiagnosticsCopyWith(WardrobeUrlDiagnostics value, $Res Function(WardrobeUrlDiagnostics) _then) = _$WardrobeUrlDiagnosticsCopyWithImpl;
@useResult
$Res call({
 List<String> contributors, int fieldsFilled, int fieldsSupported, int coveragePct, bool sparse, String outcome, String? finalUrl
});




}
/// @nodoc
class _$WardrobeUrlDiagnosticsCopyWithImpl<$Res>
    implements $WardrobeUrlDiagnosticsCopyWith<$Res> {
  _$WardrobeUrlDiagnosticsCopyWithImpl(this._self, this._then);

  final WardrobeUrlDiagnostics _self;
  final $Res Function(WardrobeUrlDiagnostics) _then;

/// Create a copy of WardrobeUrlDiagnostics
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? contributors = null,Object? fieldsFilled = null,Object? fieldsSupported = null,Object? coveragePct = null,Object? sparse = null,Object? outcome = null,Object? finalUrl = freezed,}) {
  return _then(WardrobeUrlDiagnostics(
contributors: null == contributors ? _self.contributors : contributors // ignore: cast_nullable_to_non_nullable
as List<String>,fieldsFilled: null == fieldsFilled ? _self.fieldsFilled : fieldsFilled // ignore: cast_nullable_to_non_nullable
as int,fieldsSupported: null == fieldsSupported ? _self.fieldsSupported : fieldsSupported // ignore: cast_nullable_to_non_nullable
as int,coveragePct: null == coveragePct ? _self.coveragePct : coveragePct // ignore: cast_nullable_to_non_nullable
as int,sparse: null == sparse ? _self.sparse : sparse // ignore: cast_nullable_to_non_nullable
as bool,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String,finalUrl: freezed == finalUrl ? _self.finalUrl : finalUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeUrlDiagnostics].
extension WardrobeUrlDiagnosticsPatterns on WardrobeUrlDiagnostics {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeUrlDiagnostics value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeUrlDiagnostics() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeUrlDiagnostics value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeUrlDiagnostics():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeUrlDiagnostics value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeUrlDiagnostics() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> contributors,  int fieldsFilled,  int fieldsSupported,  int coveragePct,  bool sparse,  String outcome,  String? finalUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeUrlDiagnostics() when $default != null:
return $default(_that.contributors,_that.fieldsFilled,_that.fieldsSupported,_that.coveragePct,_that.sparse,_that.outcome,_that.finalUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> contributors,  int fieldsFilled,  int fieldsSupported,  int coveragePct,  bool sparse,  String outcome,  String? finalUrl)  $default,) {final _that = this;
switch (_that) {
case _WardrobeUrlDiagnostics():
return $default(_that.contributors,_that.fieldsFilled,_that.fieldsSupported,_that.coveragePct,_that.sparse,_that.outcome,_that.finalUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> contributors,  int fieldsFilled,  int fieldsSupported,  int coveragePct,  bool sparse,  String outcome,  String? finalUrl)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeUrlDiagnostics() when $default != null:
return $default(_that.contributors,_that.fieldsFilled,_that.fieldsSupported,_that.coveragePct,_that.sparse,_that.outcome,_that.finalUrl);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeUrlDiagnostics implements WardrobeUrlDiagnostics {
  const _WardrobeUrlDiagnostics({ List<String> contributors = const [], this.fieldsFilled = 0, this.fieldsSupported = 0, this.coveragePct = 0, this.sparse = false, required this.outcome, this.finalUrl}): _contributors = contributors;
  factory _WardrobeUrlDiagnostics.fromJson(Map<String, dynamic> json) => _$WardrobeUrlDiagnosticsFromJson(json);

 final  List<String> _contributors;
@override@JsonKey() List<String> get contributors {
  if (_contributors is EqualUnmodifiableListView) return _contributors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_contributors);
}

@override@JsonKey() final  int fieldsFilled;
@override@JsonKey() final  int fieldsSupported;
@override@JsonKey() final  int coveragePct;
@override@JsonKey() final  bool sparse;
@override final  String outcome;
@override final  String? finalUrl;

/// Create a copy of WardrobeUrlDiagnostics
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeUrlDiagnosticsCopyWith<_WardrobeUrlDiagnostics> get copyWith => __$WardrobeUrlDiagnosticsCopyWithImpl<_WardrobeUrlDiagnostics>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeUrlDiagnosticsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeUrlDiagnostics&&const DeepCollectionEquality().equals(other.contributors, _contributors)&&(identical(other.fieldsFilled, fieldsFilled) || other.fieldsFilled == fieldsFilled)&&(identical(other.fieldsSupported, fieldsSupported) || other.fieldsSupported == fieldsSupported)&&(identical(other.coveragePct, coveragePct) || other.coveragePct == coveragePct)&&(identical(other.sparse, sparse) || other.sparse == sparse)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.finalUrl, finalUrl) || other.finalUrl == finalUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_contributors),fieldsFilled,fieldsSupported,coveragePct,sparse,outcome,finalUrl);
}

@override
String toString() {
    return 'WardrobeUrlDiagnostics(contributors: $contributors, fieldsFilled: $fieldsFilled, fieldsSupported: $fieldsSupported, coveragePct: $coveragePct, sparse: $sparse, outcome: $outcome, finalUrl: $finalUrl)';
}


}

/// @nodoc
abstract mixin class _$WardrobeUrlDiagnosticsCopyWith<$Res> implements $WardrobeUrlDiagnosticsCopyWith<$Res> {
  factory _$WardrobeUrlDiagnosticsCopyWith(_WardrobeUrlDiagnostics value, $Res Function(_WardrobeUrlDiagnostics) _then) = __$WardrobeUrlDiagnosticsCopyWithImpl;
@override @useResult
$Res call({
 List<String> contributors, int fieldsFilled, int fieldsSupported, int coveragePct, bool sparse, String outcome, String? finalUrl
});




}
/// @nodoc
class __$WardrobeUrlDiagnosticsCopyWithImpl<$Res>
    implements _$WardrobeUrlDiagnosticsCopyWith<$Res> {
  __$WardrobeUrlDiagnosticsCopyWithImpl(this._self, this._then);

  final _WardrobeUrlDiagnostics _self;
  final $Res Function(_WardrobeUrlDiagnostics) _then;

/// Create a copy of WardrobeUrlDiagnostics
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? contributors = null,Object? fieldsFilled = null,Object? fieldsSupported = null,Object? coveragePct = null,Object? sparse = null,Object? outcome = null,Object? finalUrl = freezed,}) {
  return _then(_WardrobeUrlDiagnostics(
contributors: null == contributors ? _self._contributors : contributors // ignore: cast_nullable_to_non_nullable
as List<String>,fieldsFilled: null == fieldsFilled ? _self.fieldsFilled : fieldsFilled // ignore: cast_nullable_to_non_nullable
as int,fieldsSupported: null == fieldsSupported ? _self.fieldsSupported : fieldsSupported // ignore: cast_nullable_to_non_nullable
as int,coveragePct: null == coveragePct ? _self.coveragePct : coveragePct // ignore: cast_nullable_to_non_nullable
as int,sparse: null == sparse ? _self.sparse : sparse // ignore: cast_nullable_to_non_nullable
as bool,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String,finalUrl: freezed == finalUrl ? _self.finalUrl : finalUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WardrobeImportPreview {

 String get sourceId; String get sourceType; String get sourceRef; List<WardrobeImportField> get fields; String? get itemId; bool get unavailable; String get unavailableReason; WardrobeUrlDiagnostics? get urlDiagnostics;/// Absolute product image URLs found on the page (URL source only, max
/// 12). Never staged as fields: the app uploads the picked ones as item
/// photos after apply.
 List<String> get images;
/// Create a copy of WardrobeImportPreview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeImportPreviewCopyWith<WardrobeImportPreview> get copyWith => _$WardrobeImportPreviewCopyWithImpl<WardrobeImportPreview>(this as WardrobeImportPreview, _$identity);

  /// Serializes this WardrobeImportPreview to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeImportPreview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeImportPreview&&(identical(other.sourceId, _this.sourceId) || other.sourceId == _this.sourceId)&&(identical(other.sourceType, _this.sourceType) || other.sourceType == _this.sourceType)&&(identical(other.sourceRef, _this.sourceRef) || other.sourceRef == _this.sourceRef)&&const DeepCollectionEquality().equals(other.fields, _this.fields)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.unavailable, _this.unavailable) || other.unavailable == _this.unavailable)&&(identical(other.unavailableReason, _this.unavailableReason) || other.unavailableReason == _this.unavailableReason)&&(identical(other.urlDiagnostics, _this.urlDiagnostics) || other.urlDiagnostics == _this.urlDiagnostics)&&const DeepCollectionEquality().equals(other.images, _this.images));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeImportPreview;
  return Object.hash(runtimeType,_this.sourceId,_this.sourceType,_this.sourceRef,const DeepCollectionEquality().hash(_this.fields),_this.itemId,_this.unavailable,_this.unavailableReason,_this.urlDiagnostics,const DeepCollectionEquality().hash(_this.images));
}

@override
String toString() {
  final _this = this as WardrobeImportPreview;
  return 'WardrobeImportPreview(sourceId: ${_this.sourceId}, sourceType: ${_this.sourceType}, sourceRef: ${_this.sourceRef}, fields: ${_this.fields}, itemId: ${_this.itemId}, unavailable: ${_this.unavailable}, unavailableReason: ${_this.unavailableReason}, urlDiagnostics: ${_this.urlDiagnostics}, images: ${_this.images})';
}


}

/// @nodoc
abstract mixin class $WardrobeImportPreviewCopyWith<$Res>  {
  factory $WardrobeImportPreviewCopyWith(WardrobeImportPreview value, $Res Function(WardrobeImportPreview) _then) = _$WardrobeImportPreviewCopyWithImpl;
@useResult
$Res call({
 String sourceId, String sourceType, String sourceRef, List<WardrobeImportField> fields, String? itemId, bool unavailable, String unavailableReason, WardrobeUrlDiagnostics? urlDiagnostics, List<String> images
});


$WardrobeUrlDiagnosticsCopyWith<$Res>? get urlDiagnostics;

}
/// @nodoc
class _$WardrobeImportPreviewCopyWithImpl<$Res>
    implements $WardrobeImportPreviewCopyWith<$Res> {
  _$WardrobeImportPreviewCopyWithImpl(this._self, this._then);

  final WardrobeImportPreview _self;
  final $Res Function(WardrobeImportPreview) _then;

/// Create a copy of WardrobeImportPreview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sourceId = null,Object? sourceType = null,Object? sourceRef = null,Object? fields = null,Object? itemId = freezed,Object? unavailable = null,Object? unavailableReason = null,Object? urlDiagnostics = freezed,Object? images = null,}) {
  return _then(WardrobeImportPreview(
sourceId: null == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as String,sourceType: null == sourceType ? _self.sourceType : sourceType // ignore: cast_nullable_to_non_nullable
as String,sourceRef: null == sourceRef ? _self.sourceRef : sourceRef // ignore: cast_nullable_to_non_nullable
as String,fields: null == fields ? _self.fields : fields // ignore: cast_nullable_to_non_nullable
as List<WardrobeImportField>,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,unavailable: null == unavailable ? _self.unavailable : unavailable // ignore: cast_nullable_to_non_nullable
as bool,unavailableReason: null == unavailableReason ? _self.unavailableReason : unavailableReason // ignore: cast_nullable_to_non_nullable
as String,urlDiagnostics: freezed == urlDiagnostics ? _self.urlDiagnostics : urlDiagnostics // ignore: cast_nullable_to_non_nullable
as WardrobeUrlDiagnostics?,images: null == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}
/// Create a copy of WardrobeImportPreview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeUrlDiagnosticsCopyWith<$Res>? get urlDiagnostics {
    if (_self.urlDiagnostics == null) {
    return null;
  }

  return $WardrobeUrlDiagnosticsCopyWith<$Res>(_self.urlDiagnostics!, (value) {
    return _then(_self.copyWith(urlDiagnostics: value));
  });
}
}


/// Adds pattern-matching-related methods to [WardrobeImportPreview].
extension WardrobeImportPreviewPatterns on WardrobeImportPreview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeImportPreview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeImportPreview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeImportPreview value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeImportPreview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeImportPreview value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeImportPreview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sourceId,  String sourceType,  String sourceRef,  List<WardrobeImportField> fields,  String? itemId,  bool unavailable,  String unavailableReason,  WardrobeUrlDiagnostics? urlDiagnostics,  List<String> images)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeImportPreview() when $default != null:
return $default(_that.sourceId,_that.sourceType,_that.sourceRef,_that.fields,_that.itemId,_that.unavailable,_that.unavailableReason,_that.urlDiagnostics,_that.images);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sourceId,  String sourceType,  String sourceRef,  List<WardrobeImportField> fields,  String? itemId,  bool unavailable,  String unavailableReason,  WardrobeUrlDiagnostics? urlDiagnostics,  List<String> images)  $default,) {final _that = this;
switch (_that) {
case _WardrobeImportPreview():
return $default(_that.sourceId,_that.sourceType,_that.sourceRef,_that.fields,_that.itemId,_that.unavailable,_that.unavailableReason,_that.urlDiagnostics,_that.images);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sourceId,  String sourceType,  String sourceRef,  List<WardrobeImportField> fields,  String? itemId,  bool unavailable,  String unavailableReason,  WardrobeUrlDiagnostics? urlDiagnostics,  List<String> images)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeImportPreview() when $default != null:
return $default(_that.sourceId,_that.sourceType,_that.sourceRef,_that.fields,_that.itemId,_that.unavailable,_that.unavailableReason,_that.urlDiagnostics,_that.images);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeImportPreview extends WardrobeImportPreview {
  const _WardrobeImportPreview({required this.sourceId, this.sourceType = '', this.sourceRef = '',  List<WardrobeImportField> fields = const [], this.itemId, this.unavailable = false, this.unavailableReason = '', this.urlDiagnostics,  List<String> images = const []}): _fields = fields,_images = images,super._();
  factory _WardrobeImportPreview.fromJson(Map<String, dynamic> json) => _$WardrobeImportPreviewFromJson(json);

@override final  String sourceId;
@override@JsonKey() final  String sourceType;
@override@JsonKey() final  String sourceRef;
 final  List<WardrobeImportField> _fields;
@override@JsonKey() List<WardrobeImportField> get fields {
  if (_fields is EqualUnmodifiableListView) return _fields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_fields);
}

@override final  String? itemId;
@override@JsonKey() final  bool unavailable;
@override@JsonKey() final  String unavailableReason;
@override final  WardrobeUrlDiagnostics? urlDiagnostics;
/// Absolute product image URLs found on the page (URL source only, max
/// 12). Never staged as fields: the app uploads the picked ones as item
/// photos after apply.
 final  List<String> _images;
/// Absolute product image URLs found on the page (URL source only, max
/// 12). Never staged as fields: the app uploads the picked ones as item
/// photos after apply.
@override@JsonKey() List<String> get images {
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_images);
}


/// Create a copy of WardrobeImportPreview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeImportPreviewCopyWith<_WardrobeImportPreview> get copyWith => __$WardrobeImportPreviewCopyWithImpl<_WardrobeImportPreview>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeImportPreviewToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeImportPreview&&(identical(other.sourceId, sourceId) || other.sourceId == sourceId)&&(identical(other.sourceType, sourceType) || other.sourceType == sourceType)&&(identical(other.sourceRef, sourceRef) || other.sourceRef == sourceRef)&&const DeepCollectionEquality().equals(other.fields, _fields)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.unavailable, unavailable) || other.unavailable == unavailable)&&(identical(other.unavailableReason, unavailableReason) || other.unavailableReason == unavailableReason)&&(identical(other.urlDiagnostics, urlDiagnostics) || other.urlDiagnostics == urlDiagnostics)&&const DeepCollectionEquality().equals(other.images, _images));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,sourceId,sourceType,sourceRef,const DeepCollectionEquality().hash(_fields),itemId,unavailable,unavailableReason,urlDiagnostics,const DeepCollectionEquality().hash(_images));
}

@override
String toString() {
    return 'WardrobeImportPreview(sourceId: $sourceId, sourceType: $sourceType, sourceRef: $sourceRef, fields: $fields, itemId: $itemId, unavailable: $unavailable, unavailableReason: $unavailableReason, urlDiagnostics: $urlDiagnostics, images: $images)';
}


}

/// @nodoc
abstract mixin class _$WardrobeImportPreviewCopyWith<$Res> implements $WardrobeImportPreviewCopyWith<$Res> {
  factory _$WardrobeImportPreviewCopyWith(_WardrobeImportPreview value, $Res Function(_WardrobeImportPreview) _then) = __$WardrobeImportPreviewCopyWithImpl;
@override @useResult
$Res call({
 String sourceId, String sourceType, String sourceRef, List<WardrobeImportField> fields, String? itemId, bool unavailable, String unavailableReason, WardrobeUrlDiagnostics? urlDiagnostics, List<String> images
});


@override $WardrobeUrlDiagnosticsCopyWith<$Res>? get urlDiagnostics;

}
/// @nodoc
class __$WardrobeImportPreviewCopyWithImpl<$Res>
    implements _$WardrobeImportPreviewCopyWith<$Res> {
  __$WardrobeImportPreviewCopyWithImpl(this._self, this._then);

  final _WardrobeImportPreview _self;
  final $Res Function(_WardrobeImportPreview) _then;

/// Create a copy of WardrobeImportPreview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sourceId = null,Object? sourceType = null,Object? sourceRef = null,Object? fields = null,Object? itemId = freezed,Object? unavailable = null,Object? unavailableReason = null,Object? urlDiagnostics = freezed,Object? images = null,}) {
  return _then(_WardrobeImportPreview(
sourceId: null == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as String,sourceType: null == sourceType ? _self.sourceType : sourceType // ignore: cast_nullable_to_non_nullable
as String,sourceRef: null == sourceRef ? _self.sourceRef : sourceRef // ignore: cast_nullable_to_non_nullable
as String,fields: null == fields ? _self._fields : fields // ignore: cast_nullable_to_non_nullable
as List<WardrobeImportField>,itemId: freezed == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String?,unavailable: null == unavailable ? _self.unavailable : unavailable // ignore: cast_nullable_to_non_nullable
as bool,unavailableReason: null == unavailableReason ? _self.unavailableReason : unavailableReason // ignore: cast_nullable_to_non_nullable
as String,urlDiagnostics: freezed == urlDiagnostics ? _self.urlDiagnostics : urlDiagnostics // ignore: cast_nullable_to_non_nullable
as WardrobeUrlDiagnostics?,images: null == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of WardrobeImportPreview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeUrlDiagnosticsCopyWith<$Res>? get urlDiagnostics {
    if (_self.urlDiagnostics == null) {
    return null;
  }

  return $WardrobeUrlDiagnosticsCopyWith<$Res>(_self.urlDiagnostics!, (value) {
    return _then(_self.copyWith(urlDiagnostics: value));
  });
}
}


/// @nodoc
mixin _$WardrobeImportSiteRules {

 String get name; String get brand; String get price; String get color; String get description; String get images;/// Attribute holding the image URL on [images] matches (`src`,
/// `data-src`, `srcset`, `content`, ...); empty means `src`.
 String get imageAttr;
/// Create a copy of WardrobeImportSiteRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeImportSiteRulesCopyWith<WardrobeImportSiteRules> get copyWith => _$WardrobeImportSiteRulesCopyWithImpl<WardrobeImportSiteRules>(this as WardrobeImportSiteRules, _$identity);

  /// Serializes this WardrobeImportSiteRules to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeImportSiteRules;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeImportSiteRules&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.brand, _this.brand) || other.brand == _this.brand)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.images, _this.images) || other.images == _this.images)&&(identical(other.imageAttr, _this.imageAttr) || other.imageAttr == _this.imageAttr));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeImportSiteRules;
  return Object.hash(runtimeType,_this.name,_this.brand,_this.price,_this.color,_this.description,_this.images,_this.imageAttr);
}

@override
String toString() {
  final _this = this as WardrobeImportSiteRules;
  return 'WardrobeImportSiteRules(name: ${_this.name}, brand: ${_this.brand}, price: ${_this.price}, color: ${_this.color}, description: ${_this.description}, images: ${_this.images}, imageAttr: ${_this.imageAttr})';
}


}

/// @nodoc
abstract mixin class $WardrobeImportSiteRulesCopyWith<$Res>  {
  factory $WardrobeImportSiteRulesCopyWith(WardrobeImportSiteRules value, $Res Function(WardrobeImportSiteRules) _then) = _$WardrobeImportSiteRulesCopyWithImpl;
@useResult
$Res call({
 String name, String brand, String price, String color, String description, String images, String imageAttr
});




}
/// @nodoc
class _$WardrobeImportSiteRulesCopyWithImpl<$Res>
    implements $WardrobeImportSiteRulesCopyWith<$Res> {
  _$WardrobeImportSiteRulesCopyWithImpl(this._self, this._then);

  final WardrobeImportSiteRules _self;
  final $Res Function(WardrobeImportSiteRules) _then;

/// Create a copy of WardrobeImportSiteRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? brand = null,Object? price = null,Object? color = null,Object? description = null,Object? images = null,Object? imageAttr = null,}) {
  return _then(WardrobeImportSiteRules(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,images: null == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as String,imageAttr: null == imageAttr ? _self.imageAttr : imageAttr // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeImportSiteRules].
extension WardrobeImportSiteRulesPatterns on WardrobeImportSiteRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeImportSiteRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeImportSiteRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeImportSiteRules value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeImportSiteRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeImportSiteRules value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeImportSiteRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String brand,  String price,  String color,  String description,  String images,  String imageAttr)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeImportSiteRules() when $default != null:
return $default(_that.name,_that.brand,_that.price,_that.color,_that.description,_that.images,_that.imageAttr);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String brand,  String price,  String color,  String description,  String images,  String imageAttr)  $default,) {final _that = this;
switch (_that) {
case _WardrobeImportSiteRules():
return $default(_that.name,_that.brand,_that.price,_that.color,_that.description,_that.images,_that.imageAttr);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String brand,  String price,  String color,  String description,  String images,  String imageAttr)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeImportSiteRules() when $default != null:
return $default(_that.name,_that.brand,_that.price,_that.color,_that.description,_that.images,_that.imageAttr);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeImportSiteRules implements WardrobeImportSiteRules {
  const _WardrobeImportSiteRules({this.name = '', this.brand = '', this.price = '', this.color = '', this.description = '', this.images = '', this.imageAttr = ''});
  factory _WardrobeImportSiteRules.fromJson(Map<String, dynamic> json) => _$WardrobeImportSiteRulesFromJson(json);

@override@JsonKey() final  String name;
@override@JsonKey() final  String brand;
@override@JsonKey() final  String price;
@override@JsonKey() final  String color;
@override@JsonKey() final  String description;
@override@JsonKey() final  String images;
/// Attribute holding the image URL on [images] matches (`src`,
/// `data-src`, `srcset`, `content`, ...); empty means `src`.
@override@JsonKey() final  String imageAttr;

/// Create a copy of WardrobeImportSiteRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeImportSiteRulesCopyWith<_WardrobeImportSiteRules> get copyWith => __$WardrobeImportSiteRulesCopyWithImpl<_WardrobeImportSiteRules>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeImportSiteRulesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeImportSiteRules&&(identical(other.name, name) || other.name == name)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.price, price) || other.price == price)&&(identical(other.color, color) || other.color == color)&&(identical(other.description, description) || other.description == description)&&(identical(other.images, images) || other.images == images)&&(identical(other.imageAttr, imageAttr) || other.imageAttr == imageAttr));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,brand,price,color,description,images,imageAttr);
}

@override
String toString() {
    return 'WardrobeImportSiteRules(name: $name, brand: $brand, price: $price, color: $color, description: $description, images: $images, imageAttr: $imageAttr)';
}


}

/// @nodoc
abstract mixin class _$WardrobeImportSiteRulesCopyWith<$Res> implements $WardrobeImportSiteRulesCopyWith<$Res> {
  factory _$WardrobeImportSiteRulesCopyWith(_WardrobeImportSiteRules value, $Res Function(_WardrobeImportSiteRules) _then) = __$WardrobeImportSiteRulesCopyWithImpl;
@override @useResult
$Res call({
 String name, String brand, String price, String color, String description, String images, String imageAttr
});




}
/// @nodoc
class __$WardrobeImportSiteRulesCopyWithImpl<$Res>
    implements _$WardrobeImportSiteRulesCopyWith<$Res> {
  __$WardrobeImportSiteRulesCopyWithImpl(this._self, this._then);

  final _WardrobeImportSiteRules _self;
  final $Res Function(_WardrobeImportSiteRules) _then;

/// Create a copy of WardrobeImportSiteRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? brand = null,Object? price = null,Object? color = null,Object? description = null,Object? images = null,Object? imageAttr = null,}) {
  return _then(_WardrobeImportSiteRules(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,images: null == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as String,imageAttr: null == imageAttr ? _self.imageAttr : imageAttr // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardrobeImportSite {

 String get id;/// Bare host without `www.`, e.g. `soliver.de`; subdomains match too.
 String get domain; String get label; bool get builtIn; WardrobeImportSiteRules get rules;
/// Create a copy of WardrobeImportSite
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeImportSiteCopyWith<WardrobeImportSite> get copyWith => _$WardrobeImportSiteCopyWithImpl<WardrobeImportSite>(this as WardrobeImportSite, _$identity);

  /// Serializes this WardrobeImportSite to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeImportSite;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeImportSite&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.domain, _this.domain) || other.domain == _this.domain)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.builtIn, _this.builtIn) || other.builtIn == _this.builtIn)&&(identical(other.rules, _this.rules) || other.rules == _this.rules));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeImportSite;
  return Object.hash(runtimeType,_this.id,_this.domain,_this.label,_this.builtIn,_this.rules);
}

@override
String toString() {
  final _this = this as WardrobeImportSite;
  return 'WardrobeImportSite(id: ${_this.id}, domain: ${_this.domain}, label: ${_this.label}, builtIn: ${_this.builtIn}, rules: ${_this.rules})';
}


}

/// @nodoc
abstract mixin class $WardrobeImportSiteCopyWith<$Res>  {
  factory $WardrobeImportSiteCopyWith(WardrobeImportSite value, $Res Function(WardrobeImportSite) _then) = _$WardrobeImportSiteCopyWithImpl;
@useResult
$Res call({
 String id, String domain, String label, bool builtIn, WardrobeImportSiteRules rules
});


$WardrobeImportSiteRulesCopyWith<$Res> get rules;

}
/// @nodoc
class _$WardrobeImportSiteCopyWithImpl<$Res>
    implements $WardrobeImportSiteCopyWith<$Res> {
  _$WardrobeImportSiteCopyWithImpl(this._self, this._then);

  final WardrobeImportSite _self;
  final $Res Function(WardrobeImportSite) _then;

/// Create a copy of WardrobeImportSite
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? domain = null,Object? label = null,Object? builtIn = null,Object? rules = null,}) {
  return _then(WardrobeImportSite(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,domain: null == domain ? _self.domain : domain // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,builtIn: null == builtIn ? _self.builtIn : builtIn // ignore: cast_nullable_to_non_nullable
as bool,rules: null == rules ? _self.rules : rules // ignore: cast_nullable_to_non_nullable
as WardrobeImportSiteRules,
  ));
}
/// Create a copy of WardrobeImportSite
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeImportSiteRulesCopyWith<$Res> get rules {
  
  return $WardrobeImportSiteRulesCopyWith<$Res>(_self.rules, (value) {
    return _then(_self.copyWith(rules: value));
  });
}
}


/// Adds pattern-matching-related methods to [WardrobeImportSite].
extension WardrobeImportSitePatterns on WardrobeImportSite {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeImportSite value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeImportSite() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeImportSite value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeImportSite():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeImportSite value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeImportSite() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String domain,  String label,  bool builtIn,  WardrobeImportSiteRules rules)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeImportSite() when $default != null:
return $default(_that.id,_that.domain,_that.label,_that.builtIn,_that.rules);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String domain,  String label,  bool builtIn,  WardrobeImportSiteRules rules)  $default,) {final _that = this;
switch (_that) {
case _WardrobeImportSite():
return $default(_that.id,_that.domain,_that.label,_that.builtIn,_that.rules);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String domain,  String label,  bool builtIn,  WardrobeImportSiteRules rules)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeImportSite() when $default != null:
return $default(_that.id,_that.domain,_that.label,_that.builtIn,_that.rules);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeImportSite implements WardrobeImportSite {
  const _WardrobeImportSite({this.id = '', required this.domain, this.label = '', this.builtIn = false, this.rules = const WardrobeImportSiteRules()});
  factory _WardrobeImportSite.fromJson(Map<String, dynamic> json) => _$WardrobeImportSiteFromJson(json);

@override@JsonKey() final  String id;
/// Bare host without `www.`, e.g. `soliver.de`; subdomains match too.
@override final  String domain;
@override@JsonKey() final  String label;
@override@JsonKey() final  bool builtIn;
@override@JsonKey() final  WardrobeImportSiteRules rules;

/// Create a copy of WardrobeImportSite
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeImportSiteCopyWith<_WardrobeImportSite> get copyWith => __$WardrobeImportSiteCopyWithImpl<_WardrobeImportSite>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeImportSiteToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeImportSite&&(identical(other.id, id) || other.id == id)&&(identical(other.domain, domain) || other.domain == domain)&&(identical(other.label, label) || other.label == label)&&(identical(other.builtIn, builtIn) || other.builtIn == builtIn)&&(identical(other.rules, rules) || other.rules == rules));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,domain,label,builtIn,rules);
}

@override
String toString() {
    return 'WardrobeImportSite(id: $id, domain: $domain, label: $label, builtIn: $builtIn, rules: $rules)';
}


}

/// @nodoc
abstract mixin class _$WardrobeImportSiteCopyWith<$Res> implements $WardrobeImportSiteCopyWith<$Res> {
  factory _$WardrobeImportSiteCopyWith(_WardrobeImportSite value, $Res Function(_WardrobeImportSite) _then) = __$WardrobeImportSiteCopyWithImpl;
@override @useResult
$Res call({
 String id, String domain, String label, bool builtIn, WardrobeImportSiteRules rules
});


@override $WardrobeImportSiteRulesCopyWith<$Res> get rules;

}
/// @nodoc
class __$WardrobeImportSiteCopyWithImpl<$Res>
    implements _$WardrobeImportSiteCopyWith<$Res> {
  __$WardrobeImportSiteCopyWithImpl(this._self, this._then);

  final _WardrobeImportSite _self;
  final $Res Function(_WardrobeImportSite) _then;

/// Create a copy of WardrobeImportSite
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? domain = null,Object? label = null,Object? builtIn = null,Object? rules = null,}) {
  return _then(_WardrobeImportSite(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,domain: null == domain ? _self.domain : domain // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,builtIn: null == builtIn ? _self.builtIn : builtIn // ignore: cast_nullable_to_non_nullable
as bool,rules: null == rules ? _self.rules : rules // ignore: cast_nullable_to_non_nullable
as WardrobeImportSiteRules,
  ));
}

/// Create a copy of WardrobeImportSite
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeImportSiteRulesCopyWith<$Res> get rules {
  
  return $WardrobeImportSiteRulesCopyWith<$Res>(_self.rules, (value) {
    return _then(_self.copyWith(rules: value));
  });
}
}

/// @nodoc
mixin _$WardrobeImportDecision {

 String get fieldKey; String get status;
/// Create a copy of WardrobeImportDecision
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeImportDecisionCopyWith<WardrobeImportDecision> get copyWith => _$WardrobeImportDecisionCopyWithImpl<WardrobeImportDecision>(this as WardrobeImportDecision, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WardrobeImportDecision;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeImportDecision&&(identical(other.fieldKey, _this.fieldKey) || other.fieldKey == _this.fieldKey)&&(identical(other.status, _this.status) || other.status == _this.status));
}


@override
int get hashCode {
  final _this = this as WardrobeImportDecision;
  return Object.hash(runtimeType,_this.fieldKey,_this.status);
}

@override
String toString() {
  final _this = this as WardrobeImportDecision;
  return 'WardrobeImportDecision(fieldKey: ${_this.fieldKey}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $WardrobeImportDecisionCopyWith<$Res>  {
  factory $WardrobeImportDecisionCopyWith(WardrobeImportDecision value, $Res Function(WardrobeImportDecision) _then) = _$WardrobeImportDecisionCopyWithImpl;
@useResult
$Res call({
 String fieldKey, String status
});




}
/// @nodoc
class _$WardrobeImportDecisionCopyWithImpl<$Res>
    implements $WardrobeImportDecisionCopyWith<$Res> {
  _$WardrobeImportDecisionCopyWithImpl(this._self, this._then);

  final WardrobeImportDecision _self;
  final $Res Function(WardrobeImportDecision) _then;

/// Create a copy of WardrobeImportDecision
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fieldKey = null,Object? status = null,}) {
  return _then(WardrobeImportDecision(
fieldKey: null == fieldKey ? _self.fieldKey : fieldKey // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeImportDecision].
extension WardrobeImportDecisionPatterns on WardrobeImportDecision {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeImportDecision value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeImportDecision() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeImportDecision value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeImportDecision():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeImportDecision value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeImportDecision() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String fieldKey,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeImportDecision() when $default != null:
return $default(_that.fieldKey,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String fieldKey,  String status)  $default,) {final _that = this;
switch (_that) {
case _WardrobeImportDecision():
return $default(_that.fieldKey,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String fieldKey,  String status)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeImportDecision() when $default != null:
return $default(_that.fieldKey,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class _WardrobeImportDecision extends WardrobeImportDecision {
  const _WardrobeImportDecision({required this.fieldKey, required this.status}): super._();
  

@override final  String fieldKey;
@override final  String status;

/// Create a copy of WardrobeImportDecision
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeImportDecisionCopyWith<_WardrobeImportDecision> get copyWith => __$WardrobeImportDecisionCopyWithImpl<_WardrobeImportDecision>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeImportDecision&&(identical(other.fieldKey, fieldKey) || other.fieldKey == fieldKey)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode {
    return Object.hash(runtimeType,fieldKey,status);
}

@override
String toString() {
    return 'WardrobeImportDecision(fieldKey: $fieldKey, status: $status)';
}


}

/// @nodoc
abstract mixin class _$WardrobeImportDecisionCopyWith<$Res> implements $WardrobeImportDecisionCopyWith<$Res> {
  factory _$WardrobeImportDecisionCopyWith(_WardrobeImportDecision value, $Res Function(_WardrobeImportDecision) _then) = __$WardrobeImportDecisionCopyWithImpl;
@override @useResult
$Res call({
 String fieldKey, String status
});




}
/// @nodoc
class __$WardrobeImportDecisionCopyWithImpl<$Res>
    implements _$WardrobeImportDecisionCopyWith<$Res> {
  __$WardrobeImportDecisionCopyWithImpl(this._self, this._then);

  final _WardrobeImportDecision _self;
  final $Res Function(_WardrobeImportDecision) _then;

/// Create a copy of WardrobeImportDecision
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fieldKey = null,Object? status = null,}) {
  return _then(_WardrobeImportDecision(
fieldKey: null == fieldKey ? _self.fieldKey : fieldKey // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardrobeSpreadsheetRowError {

 int get row; String get column; String get reason;
/// Create a copy of WardrobeSpreadsheetRowError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeSpreadsheetRowErrorCopyWith<WardrobeSpreadsheetRowError> get copyWith => _$WardrobeSpreadsheetRowErrorCopyWithImpl<WardrobeSpreadsheetRowError>(this as WardrobeSpreadsheetRowError, _$identity);

  /// Serializes this WardrobeSpreadsheetRowError to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeSpreadsheetRowError;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeSpreadsheetRowError&&(identical(other.row, _this.row) || other.row == _this.row)&&(identical(other.column, _this.column) || other.column == _this.column)&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeSpreadsheetRowError;
  return Object.hash(runtimeType,_this.row,_this.column,_this.reason);
}

@override
String toString() {
  final _this = this as WardrobeSpreadsheetRowError;
  return 'WardrobeSpreadsheetRowError(row: ${_this.row}, column: ${_this.column}, reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $WardrobeSpreadsheetRowErrorCopyWith<$Res>  {
  factory $WardrobeSpreadsheetRowErrorCopyWith(WardrobeSpreadsheetRowError value, $Res Function(WardrobeSpreadsheetRowError) _then) = _$WardrobeSpreadsheetRowErrorCopyWithImpl;
@useResult
$Res call({
 int row, String column, String reason
});




}
/// @nodoc
class _$WardrobeSpreadsheetRowErrorCopyWithImpl<$Res>
    implements $WardrobeSpreadsheetRowErrorCopyWith<$Res> {
  _$WardrobeSpreadsheetRowErrorCopyWithImpl(this._self, this._then);

  final WardrobeSpreadsheetRowError _self;
  final $Res Function(WardrobeSpreadsheetRowError) _then;

/// Create a copy of WardrobeSpreadsheetRowError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? row = null,Object? column = null,Object? reason = null,}) {
  return _then(WardrobeSpreadsheetRowError(
row: null == row ? _self.row : row // ignore: cast_nullable_to_non_nullable
as int,column: null == column ? _self.column : column // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeSpreadsheetRowError].
extension WardrobeSpreadsheetRowErrorPatterns on WardrobeSpreadsheetRowError {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeSpreadsheetRowError value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeSpreadsheetRowError() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeSpreadsheetRowError value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeSpreadsheetRowError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeSpreadsheetRowError value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeSpreadsheetRowError() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int row,  String column,  String reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeSpreadsheetRowError() when $default != null:
return $default(_that.row,_that.column,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int row,  String column,  String reason)  $default,) {final _that = this;
switch (_that) {
case _WardrobeSpreadsheetRowError():
return $default(_that.row,_that.column,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int row,  String column,  String reason)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeSpreadsheetRowError() when $default != null:
return $default(_that.row,_that.column,_that.reason);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeSpreadsheetRowError implements WardrobeSpreadsheetRowError {
  const _WardrobeSpreadsheetRowError({required this.row, required this.column, required this.reason});
  factory _WardrobeSpreadsheetRowError.fromJson(Map<String, dynamic> json) => _$WardrobeSpreadsheetRowErrorFromJson(json);

@override final  int row;
@override final  String column;
@override final  String reason;

/// Create a copy of WardrobeSpreadsheetRowError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeSpreadsheetRowErrorCopyWith<_WardrobeSpreadsheetRowError> get copyWith => __$WardrobeSpreadsheetRowErrorCopyWithImpl<_WardrobeSpreadsheetRowError>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeSpreadsheetRowErrorToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeSpreadsheetRowError&&(identical(other.row, row) || other.row == row)&&(identical(other.column, column) || other.column == column)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,row,column,reason);
}

@override
String toString() {
    return 'WardrobeSpreadsheetRowError(row: $row, column: $column, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$WardrobeSpreadsheetRowErrorCopyWith<$Res> implements $WardrobeSpreadsheetRowErrorCopyWith<$Res> {
  factory _$WardrobeSpreadsheetRowErrorCopyWith(_WardrobeSpreadsheetRowError value, $Res Function(_WardrobeSpreadsheetRowError) _then) = __$WardrobeSpreadsheetRowErrorCopyWithImpl;
@override @useResult
$Res call({
 int row, String column, String reason
});




}
/// @nodoc
class __$WardrobeSpreadsheetRowErrorCopyWithImpl<$Res>
    implements _$WardrobeSpreadsheetRowErrorCopyWith<$Res> {
  __$WardrobeSpreadsheetRowErrorCopyWithImpl(this._self, this._then);

  final _WardrobeSpreadsheetRowError _self;
  final $Res Function(_WardrobeSpreadsheetRowError) _then;

/// Create a copy of WardrobeSpreadsheetRowError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? row = null,Object? column = null,Object? reason = null,}) {
  return _then(_WardrobeSpreadsheetRowError(
row: null == row ? _self.row : row // ignore: cast_nullable_to_non_nullable
as int,column: null == column ? _self.column : column // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardrobeSpreadsheetImportedItem {

 String get profileId; String get itemId; String get name; String? get photoId;
/// Create a copy of WardrobeSpreadsheetImportedItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeSpreadsheetImportedItemCopyWith<WardrobeSpreadsheetImportedItem> get copyWith => _$WardrobeSpreadsheetImportedItemCopyWithImpl<WardrobeSpreadsheetImportedItem>(this as WardrobeSpreadsheetImportedItem, _$identity);

  /// Serializes this WardrobeSpreadsheetImportedItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeSpreadsheetImportedItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeSpreadsheetImportedItem&&(identical(other.profileId, _this.profileId) || other.profileId == _this.profileId)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.photoId, _this.photoId) || other.photoId == _this.photoId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeSpreadsheetImportedItem;
  return Object.hash(runtimeType,_this.profileId,_this.itemId,_this.name,_this.photoId);
}

@override
String toString() {
  final _this = this as WardrobeSpreadsheetImportedItem;
  return 'WardrobeSpreadsheetImportedItem(profileId: ${_this.profileId}, itemId: ${_this.itemId}, name: ${_this.name}, photoId: ${_this.photoId})';
}


}

/// @nodoc
abstract mixin class $WardrobeSpreadsheetImportedItemCopyWith<$Res>  {
  factory $WardrobeSpreadsheetImportedItemCopyWith(WardrobeSpreadsheetImportedItem value, $Res Function(WardrobeSpreadsheetImportedItem) _then) = _$WardrobeSpreadsheetImportedItemCopyWithImpl;
@useResult
$Res call({
 String profileId, String itemId, String name, String? photoId
});




}
/// @nodoc
class _$WardrobeSpreadsheetImportedItemCopyWithImpl<$Res>
    implements $WardrobeSpreadsheetImportedItemCopyWith<$Res> {
  _$WardrobeSpreadsheetImportedItemCopyWithImpl(this._self, this._then);

  final WardrobeSpreadsheetImportedItem _self;
  final $Res Function(WardrobeSpreadsheetImportedItem) _then;

/// Create a copy of WardrobeSpreadsheetImportedItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? profileId = null,Object? itemId = null,Object? name = null,Object? photoId = freezed,}) {
  return _then(WardrobeSpreadsheetImportedItem(
profileId: null == profileId ? _self.profileId : profileId // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,photoId: freezed == photoId ? _self.photoId : photoId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeSpreadsheetImportedItem].
extension WardrobeSpreadsheetImportedItemPatterns on WardrobeSpreadsheetImportedItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeSpreadsheetImportedItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeSpreadsheetImportedItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeSpreadsheetImportedItem value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeSpreadsheetImportedItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeSpreadsheetImportedItem value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeSpreadsheetImportedItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String profileId,  String itemId,  String name,  String? photoId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeSpreadsheetImportedItem() when $default != null:
return $default(_that.profileId,_that.itemId,_that.name,_that.photoId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String profileId,  String itemId,  String name,  String? photoId)  $default,) {final _that = this;
switch (_that) {
case _WardrobeSpreadsheetImportedItem():
return $default(_that.profileId,_that.itemId,_that.name,_that.photoId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String profileId,  String itemId,  String name,  String? photoId)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeSpreadsheetImportedItem() when $default != null:
return $default(_that.profileId,_that.itemId,_that.name,_that.photoId);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeSpreadsheetImportedItem implements WardrobeSpreadsheetImportedItem {
  const _WardrobeSpreadsheetImportedItem({required this.profileId, required this.itemId, required this.name, this.photoId});
  factory _WardrobeSpreadsheetImportedItem.fromJson(Map<String, dynamic> json) => _$WardrobeSpreadsheetImportedItemFromJson(json);

@override final  String profileId;
@override final  String itemId;
@override final  String name;
@override final  String? photoId;

/// Create a copy of WardrobeSpreadsheetImportedItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeSpreadsheetImportedItemCopyWith<_WardrobeSpreadsheetImportedItem> get copyWith => __$WardrobeSpreadsheetImportedItemCopyWithImpl<_WardrobeSpreadsheetImportedItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeSpreadsheetImportedItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeSpreadsheetImportedItem&&(identical(other.profileId, profileId) || other.profileId == profileId)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.name, name) || other.name == name)&&(identical(other.photoId, photoId) || other.photoId == photoId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,profileId,itemId,name,photoId);
}

@override
String toString() {
    return 'WardrobeSpreadsheetImportedItem(profileId: $profileId, itemId: $itemId, name: $name, photoId: $photoId)';
}


}

/// @nodoc
abstract mixin class _$WardrobeSpreadsheetImportedItemCopyWith<$Res> implements $WardrobeSpreadsheetImportedItemCopyWith<$Res> {
  factory _$WardrobeSpreadsheetImportedItemCopyWith(_WardrobeSpreadsheetImportedItem value, $Res Function(_WardrobeSpreadsheetImportedItem) _then) = __$WardrobeSpreadsheetImportedItemCopyWithImpl;
@override @useResult
$Res call({
 String profileId, String itemId, String name, String? photoId
});




}
/// @nodoc
class __$WardrobeSpreadsheetImportedItemCopyWithImpl<$Res>
    implements _$WardrobeSpreadsheetImportedItemCopyWith<$Res> {
  __$WardrobeSpreadsheetImportedItemCopyWithImpl(this._self, this._then);

  final _WardrobeSpreadsheetImportedItem _self;
  final $Res Function(_WardrobeSpreadsheetImportedItem) _then;

/// Create a copy of WardrobeSpreadsheetImportedItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? profileId = null,Object? itemId = null,Object? name = null,Object? photoId = freezed,}) {
  return _then(_WardrobeSpreadsheetImportedItem(
profileId: null == profileId ? _self.profileId : profileId // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,photoId: freezed == photoId ? _self.photoId : photoId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WardrobeSpreadsheetResult {

 String get importSourceId; List<WardrobeSpreadsheetImportedItem> get items; List<WardrobeSpreadsheetRowError> get errors; List<int> get skippedRows;
/// Create a copy of WardrobeSpreadsheetResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeSpreadsheetResultCopyWith<WardrobeSpreadsheetResult> get copyWith => _$WardrobeSpreadsheetResultCopyWithImpl<WardrobeSpreadsheetResult>(this as WardrobeSpreadsheetResult, _$identity);

  /// Serializes this WardrobeSpreadsheetResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeSpreadsheetResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeSpreadsheetResult&&(identical(other.importSourceId, _this.importSourceId) || other.importSourceId == _this.importSourceId)&&const DeepCollectionEquality().equals(other.items, _this.items)&&const DeepCollectionEquality().equals(other.errors, _this.errors)&&const DeepCollectionEquality().equals(other.skippedRows, _this.skippedRows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeSpreadsheetResult;
  return Object.hash(runtimeType,_this.importSourceId,const DeepCollectionEquality().hash(_this.items),const DeepCollectionEquality().hash(_this.errors),const DeepCollectionEquality().hash(_this.skippedRows));
}

@override
String toString() {
  final _this = this as WardrobeSpreadsheetResult;
  return 'WardrobeSpreadsheetResult(importSourceId: ${_this.importSourceId}, items: ${_this.items}, errors: ${_this.errors}, skippedRows: ${_this.skippedRows})';
}


}

/// @nodoc
abstract mixin class $WardrobeSpreadsheetResultCopyWith<$Res>  {
  factory $WardrobeSpreadsheetResultCopyWith(WardrobeSpreadsheetResult value, $Res Function(WardrobeSpreadsheetResult) _then) = _$WardrobeSpreadsheetResultCopyWithImpl;
@useResult
$Res call({
 String importSourceId, List<WardrobeSpreadsheetImportedItem> items, List<WardrobeSpreadsheetRowError> errors, List<int> skippedRows
});




}
/// @nodoc
class _$WardrobeSpreadsheetResultCopyWithImpl<$Res>
    implements $WardrobeSpreadsheetResultCopyWith<$Res> {
  _$WardrobeSpreadsheetResultCopyWithImpl(this._self, this._then);

  final WardrobeSpreadsheetResult _self;
  final $Res Function(WardrobeSpreadsheetResult) _then;

/// Create a copy of WardrobeSpreadsheetResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? importSourceId = null,Object? items = null,Object? errors = null,Object? skippedRows = null,}) {
  return _then(WardrobeSpreadsheetResult(
importSourceId: null == importSourceId ? _self.importSourceId : importSourceId // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<WardrobeSpreadsheetImportedItem>,errors: null == errors ? _self.errors : errors // ignore: cast_nullable_to_non_nullable
as List<WardrobeSpreadsheetRowError>,skippedRows: null == skippedRows ? _self.skippedRows : skippedRows // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeSpreadsheetResult].
extension WardrobeSpreadsheetResultPatterns on WardrobeSpreadsheetResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeSpreadsheetResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeSpreadsheetResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeSpreadsheetResult value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeSpreadsheetResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeSpreadsheetResult value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeSpreadsheetResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String importSourceId,  List<WardrobeSpreadsheetImportedItem> items,  List<WardrobeSpreadsheetRowError> errors,  List<int> skippedRows)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeSpreadsheetResult() when $default != null:
return $default(_that.importSourceId,_that.items,_that.errors,_that.skippedRows);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String importSourceId,  List<WardrobeSpreadsheetImportedItem> items,  List<WardrobeSpreadsheetRowError> errors,  List<int> skippedRows)  $default,) {final _that = this;
switch (_that) {
case _WardrobeSpreadsheetResult():
return $default(_that.importSourceId,_that.items,_that.errors,_that.skippedRows);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String importSourceId,  List<WardrobeSpreadsheetImportedItem> items,  List<WardrobeSpreadsheetRowError> errors,  List<int> skippedRows)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeSpreadsheetResult() when $default != null:
return $default(_that.importSourceId,_that.items,_that.errors,_that.skippedRows);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeSpreadsheetResult implements WardrobeSpreadsheetResult {
  const _WardrobeSpreadsheetResult({required this.importSourceId,  List<WardrobeSpreadsheetImportedItem> items = const [],  List<WardrobeSpreadsheetRowError> errors = const [],  List<int> skippedRows = const []}): _items = items,_errors = errors,_skippedRows = skippedRows;
  factory _WardrobeSpreadsheetResult.fromJson(Map<String, dynamic> json) => _$WardrobeSpreadsheetResultFromJson(json);

@override final  String importSourceId;
 final  List<WardrobeSpreadsheetImportedItem> _items;
@override@JsonKey() List<WardrobeSpreadsheetImportedItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  List<WardrobeSpreadsheetRowError> _errors;
@override@JsonKey() List<WardrobeSpreadsheetRowError> get errors {
  if (_errors is EqualUnmodifiableListView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_errors);
}

 final  List<int> _skippedRows;
@override@JsonKey() List<int> get skippedRows {
  if (_skippedRows is EqualUnmodifiableListView) return _skippedRows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_skippedRows);
}


/// Create a copy of WardrobeSpreadsheetResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeSpreadsheetResultCopyWith<_WardrobeSpreadsheetResult> get copyWith => __$WardrobeSpreadsheetResultCopyWithImpl<_WardrobeSpreadsheetResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeSpreadsheetResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeSpreadsheetResult&&(identical(other.importSourceId, importSourceId) || other.importSourceId == importSourceId)&&const DeepCollectionEquality().equals(other.items, _items)&&const DeepCollectionEquality().equals(other.errors, _errors)&&const DeepCollectionEquality().equals(other.skippedRows, _skippedRows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,importSourceId,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_errors),const DeepCollectionEquality().hash(_skippedRows));
}

@override
String toString() {
    return 'WardrobeSpreadsheetResult(importSourceId: $importSourceId, items: $items, errors: $errors, skippedRows: $skippedRows)';
}


}

/// @nodoc
abstract mixin class _$WardrobeSpreadsheetResultCopyWith<$Res> implements $WardrobeSpreadsheetResultCopyWith<$Res> {
  factory _$WardrobeSpreadsheetResultCopyWith(_WardrobeSpreadsheetResult value, $Res Function(_WardrobeSpreadsheetResult) _then) = __$WardrobeSpreadsheetResultCopyWithImpl;
@override @useResult
$Res call({
 String importSourceId, List<WardrobeSpreadsheetImportedItem> items, List<WardrobeSpreadsheetRowError> errors, List<int> skippedRows
});




}
/// @nodoc
class __$WardrobeSpreadsheetResultCopyWithImpl<$Res>
    implements _$WardrobeSpreadsheetResultCopyWith<$Res> {
  __$WardrobeSpreadsheetResultCopyWithImpl(this._self, this._then);

  final _WardrobeSpreadsheetResult _self;
  final $Res Function(_WardrobeSpreadsheetResult) _then;

/// Create a copy of WardrobeSpreadsheetResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? importSourceId = null,Object? items = null,Object? errors = null,Object? skippedRows = null,}) {
  return _then(_WardrobeSpreadsheetResult(
importSourceId: null == importSourceId ? _self.importSourceId : importSourceId // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<WardrobeSpreadsheetImportedItem>,errors: null == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as List<WardrobeSpreadsheetRowError>,skippedRows: null == skippedRows ? _self._skippedRows : skippedRows // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}


/// @nodoc
mixin _$WardrobeSharePolicy {

 bool get redactPurchase; bool get redactPrivatePhotos; bool get redactInternalNotes; bool get redactAiSuggestions; bool get redactSellData; bool get redactLendData; bool get redactExactTimestamps; String get viewerLabel;
/// Create a copy of WardrobeSharePolicy
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeSharePolicyCopyWith<WardrobeSharePolicy> get copyWith => _$WardrobeSharePolicyCopyWithImpl<WardrobeSharePolicy>(this as WardrobeSharePolicy, _$identity);

  /// Serializes this WardrobeSharePolicy to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeSharePolicy;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeSharePolicy&&(identical(other.redactPurchase, _this.redactPurchase) || other.redactPurchase == _this.redactPurchase)&&(identical(other.redactPrivatePhotos, _this.redactPrivatePhotos) || other.redactPrivatePhotos == _this.redactPrivatePhotos)&&(identical(other.redactInternalNotes, _this.redactInternalNotes) || other.redactInternalNotes == _this.redactInternalNotes)&&(identical(other.redactAiSuggestions, _this.redactAiSuggestions) || other.redactAiSuggestions == _this.redactAiSuggestions)&&(identical(other.redactSellData, _this.redactSellData) || other.redactSellData == _this.redactSellData)&&(identical(other.redactLendData, _this.redactLendData) || other.redactLendData == _this.redactLendData)&&(identical(other.redactExactTimestamps, _this.redactExactTimestamps) || other.redactExactTimestamps == _this.redactExactTimestamps)&&(identical(other.viewerLabel, _this.viewerLabel) || other.viewerLabel == _this.viewerLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeSharePolicy;
  return Object.hash(runtimeType,_this.redactPurchase,_this.redactPrivatePhotos,_this.redactInternalNotes,_this.redactAiSuggestions,_this.redactSellData,_this.redactLendData,_this.redactExactTimestamps,_this.viewerLabel);
}

@override
String toString() {
  final _this = this as WardrobeSharePolicy;
  return 'WardrobeSharePolicy(redactPurchase: ${_this.redactPurchase}, redactPrivatePhotos: ${_this.redactPrivatePhotos}, redactInternalNotes: ${_this.redactInternalNotes}, redactAiSuggestions: ${_this.redactAiSuggestions}, redactSellData: ${_this.redactSellData}, redactLendData: ${_this.redactLendData}, redactExactTimestamps: ${_this.redactExactTimestamps}, viewerLabel: ${_this.viewerLabel})';
}


}

/// @nodoc
abstract mixin class $WardrobeSharePolicyCopyWith<$Res>  {
  factory $WardrobeSharePolicyCopyWith(WardrobeSharePolicy value, $Res Function(WardrobeSharePolicy) _then) = _$WardrobeSharePolicyCopyWithImpl;
@useResult
$Res call({
 bool redactPurchase, bool redactPrivatePhotos, bool redactInternalNotes, bool redactAiSuggestions, bool redactSellData, bool redactLendData, bool redactExactTimestamps, String viewerLabel
});




}
/// @nodoc
class _$WardrobeSharePolicyCopyWithImpl<$Res>
    implements $WardrobeSharePolicyCopyWith<$Res> {
  _$WardrobeSharePolicyCopyWithImpl(this._self, this._then);

  final WardrobeSharePolicy _self;
  final $Res Function(WardrobeSharePolicy) _then;

/// Create a copy of WardrobeSharePolicy
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? redactPurchase = null,Object? redactPrivatePhotos = null,Object? redactInternalNotes = null,Object? redactAiSuggestions = null,Object? redactSellData = null,Object? redactLendData = null,Object? redactExactTimestamps = null,Object? viewerLabel = null,}) {
  return _then(WardrobeSharePolicy(
redactPurchase: null == redactPurchase ? _self.redactPurchase : redactPurchase // ignore: cast_nullable_to_non_nullable
as bool,redactPrivatePhotos: null == redactPrivatePhotos ? _self.redactPrivatePhotos : redactPrivatePhotos // ignore: cast_nullable_to_non_nullable
as bool,redactInternalNotes: null == redactInternalNotes ? _self.redactInternalNotes : redactInternalNotes // ignore: cast_nullable_to_non_nullable
as bool,redactAiSuggestions: null == redactAiSuggestions ? _self.redactAiSuggestions : redactAiSuggestions // ignore: cast_nullable_to_non_nullable
as bool,redactSellData: null == redactSellData ? _self.redactSellData : redactSellData // ignore: cast_nullable_to_non_nullable
as bool,redactLendData: null == redactLendData ? _self.redactLendData : redactLendData // ignore: cast_nullable_to_non_nullable
as bool,redactExactTimestamps: null == redactExactTimestamps ? _self.redactExactTimestamps : redactExactTimestamps // ignore: cast_nullable_to_non_nullable
as bool,viewerLabel: null == viewerLabel ? _self.viewerLabel : viewerLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeSharePolicy].
extension WardrobeSharePolicyPatterns on WardrobeSharePolicy {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeSharePolicy value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeSharePolicy() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeSharePolicy value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeSharePolicy():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeSharePolicy value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeSharePolicy() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool redactPurchase,  bool redactPrivatePhotos,  bool redactInternalNotes,  bool redactAiSuggestions,  bool redactSellData,  bool redactLendData,  bool redactExactTimestamps,  String viewerLabel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeSharePolicy() when $default != null:
return $default(_that.redactPurchase,_that.redactPrivatePhotos,_that.redactInternalNotes,_that.redactAiSuggestions,_that.redactSellData,_that.redactLendData,_that.redactExactTimestamps,_that.viewerLabel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool redactPurchase,  bool redactPrivatePhotos,  bool redactInternalNotes,  bool redactAiSuggestions,  bool redactSellData,  bool redactLendData,  bool redactExactTimestamps,  String viewerLabel)  $default,) {final _that = this;
switch (_that) {
case _WardrobeSharePolicy():
return $default(_that.redactPurchase,_that.redactPrivatePhotos,_that.redactInternalNotes,_that.redactAiSuggestions,_that.redactSellData,_that.redactLendData,_that.redactExactTimestamps,_that.viewerLabel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool redactPurchase,  bool redactPrivatePhotos,  bool redactInternalNotes,  bool redactAiSuggestions,  bool redactSellData,  bool redactLendData,  bool redactExactTimestamps,  String viewerLabel)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeSharePolicy() when $default != null:
return $default(_that.redactPurchase,_that.redactPrivatePhotos,_that.redactInternalNotes,_that.redactAiSuggestions,_that.redactSellData,_that.redactLendData,_that.redactExactTimestamps,_that.viewerLabel);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeSharePolicy extends WardrobeSharePolicy {
  const _WardrobeSharePolicy({this.redactPurchase = true, this.redactPrivatePhotos = true, this.redactInternalNotes = true, this.redactAiSuggestions = true, this.redactSellData = true, this.redactLendData = true, this.redactExactTimestamps = true, this.viewerLabel = ''}): super._();
  factory _WardrobeSharePolicy.fromJson(Map<String, dynamic> json) => _$WardrobeSharePolicyFromJson(json);

@override@JsonKey() final  bool redactPurchase;
@override@JsonKey() final  bool redactPrivatePhotos;
@override@JsonKey() final  bool redactInternalNotes;
@override@JsonKey() final  bool redactAiSuggestions;
@override@JsonKey() final  bool redactSellData;
@override@JsonKey() final  bool redactLendData;
@override@JsonKey() final  bool redactExactTimestamps;
@override@JsonKey() final  String viewerLabel;

/// Create a copy of WardrobeSharePolicy
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeSharePolicyCopyWith<_WardrobeSharePolicy> get copyWith => __$WardrobeSharePolicyCopyWithImpl<_WardrobeSharePolicy>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeSharePolicyToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeSharePolicy&&(identical(other.redactPurchase, redactPurchase) || other.redactPurchase == redactPurchase)&&(identical(other.redactPrivatePhotos, redactPrivatePhotos) || other.redactPrivatePhotos == redactPrivatePhotos)&&(identical(other.redactInternalNotes, redactInternalNotes) || other.redactInternalNotes == redactInternalNotes)&&(identical(other.redactAiSuggestions, redactAiSuggestions) || other.redactAiSuggestions == redactAiSuggestions)&&(identical(other.redactSellData, redactSellData) || other.redactSellData == redactSellData)&&(identical(other.redactLendData, redactLendData) || other.redactLendData == redactLendData)&&(identical(other.redactExactTimestamps, redactExactTimestamps) || other.redactExactTimestamps == redactExactTimestamps)&&(identical(other.viewerLabel, viewerLabel) || other.viewerLabel == viewerLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,redactPurchase,redactPrivatePhotos,redactInternalNotes,redactAiSuggestions,redactSellData,redactLendData,redactExactTimestamps,viewerLabel);
}

@override
String toString() {
    return 'WardrobeSharePolicy(redactPurchase: $redactPurchase, redactPrivatePhotos: $redactPrivatePhotos, redactInternalNotes: $redactInternalNotes, redactAiSuggestions: $redactAiSuggestions, redactSellData: $redactSellData, redactLendData: $redactLendData, redactExactTimestamps: $redactExactTimestamps, viewerLabel: $viewerLabel)';
}


}

/// @nodoc
abstract mixin class _$WardrobeSharePolicyCopyWith<$Res> implements $WardrobeSharePolicyCopyWith<$Res> {
  factory _$WardrobeSharePolicyCopyWith(_WardrobeSharePolicy value, $Res Function(_WardrobeSharePolicy) _then) = __$WardrobeSharePolicyCopyWithImpl;
@override @useResult
$Res call({
 bool redactPurchase, bool redactPrivatePhotos, bool redactInternalNotes, bool redactAiSuggestions, bool redactSellData, bool redactLendData, bool redactExactTimestamps, String viewerLabel
});




}
/// @nodoc
class __$WardrobeSharePolicyCopyWithImpl<$Res>
    implements _$WardrobeSharePolicyCopyWith<$Res> {
  __$WardrobeSharePolicyCopyWithImpl(this._self, this._then);

  final _WardrobeSharePolicy _self;
  final $Res Function(_WardrobeSharePolicy) _then;

/// Create a copy of WardrobeSharePolicy
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? redactPurchase = null,Object? redactPrivatePhotos = null,Object? redactInternalNotes = null,Object? redactAiSuggestions = null,Object? redactSellData = null,Object? redactLendData = null,Object? redactExactTimestamps = null,Object? viewerLabel = null,}) {
  return _then(_WardrobeSharePolicy(
redactPurchase: null == redactPurchase ? _self.redactPurchase : redactPurchase // ignore: cast_nullable_to_non_nullable
as bool,redactPrivatePhotos: null == redactPrivatePhotos ? _self.redactPrivatePhotos : redactPrivatePhotos // ignore: cast_nullable_to_non_nullable
as bool,redactInternalNotes: null == redactInternalNotes ? _self.redactInternalNotes : redactInternalNotes // ignore: cast_nullable_to_non_nullable
as bool,redactAiSuggestions: null == redactAiSuggestions ? _self.redactAiSuggestions : redactAiSuggestions // ignore: cast_nullable_to_non_nullable
as bool,redactSellData: null == redactSellData ? _self.redactSellData : redactSellData // ignore: cast_nullable_to_non_nullable
as bool,redactLendData: null == redactLendData ? _self.redactLendData : redactLendData // ignore: cast_nullable_to_non_nullable
as bool,redactExactTimestamps: null == redactExactTimestamps ? _self.redactExactTimestamps : redactExactTimestamps // ignore: cast_nullable_to_non_nullable
as bool,viewerLabel: null == viewerLabel ? _self.viewerLabel : viewerLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardrobeShareCreateRequest {

 List<String> get itemIds; String get recipientLabel; WardrobeSharePolicy get policy; String? get expiresAt;
/// Create a copy of WardrobeShareCreateRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeShareCreateRequestCopyWith<WardrobeShareCreateRequest> get copyWith => _$WardrobeShareCreateRequestCopyWithImpl<WardrobeShareCreateRequest>(this as WardrobeShareCreateRequest, _$identity);

  /// Serializes this WardrobeShareCreateRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeShareCreateRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeShareCreateRequest&&const DeepCollectionEquality().equals(other.itemIds, _this.itemIds)&&(identical(other.recipientLabel, _this.recipientLabel) || other.recipientLabel == _this.recipientLabel)&&(identical(other.policy, _this.policy) || other.policy == _this.policy)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeShareCreateRequest;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.itemIds),_this.recipientLabel,_this.policy,_this.expiresAt);
}

@override
String toString() {
  final _this = this as WardrobeShareCreateRequest;
  return 'WardrobeShareCreateRequest(itemIds: ${_this.itemIds}, recipientLabel: ${_this.recipientLabel}, policy: ${_this.policy}, expiresAt: ${_this.expiresAt})';
}


}

/// @nodoc
abstract mixin class $WardrobeShareCreateRequestCopyWith<$Res>  {
  factory $WardrobeShareCreateRequestCopyWith(WardrobeShareCreateRequest value, $Res Function(WardrobeShareCreateRequest) _then) = _$WardrobeShareCreateRequestCopyWithImpl;
@useResult
$Res call({
 List<String> itemIds, String recipientLabel, WardrobeSharePolicy policy, String? expiresAt
});


$WardrobeSharePolicyCopyWith<$Res> get policy;

}
/// @nodoc
class _$WardrobeShareCreateRequestCopyWithImpl<$Res>
    implements $WardrobeShareCreateRequestCopyWith<$Res> {
  _$WardrobeShareCreateRequestCopyWithImpl(this._self, this._then);

  final WardrobeShareCreateRequest _self;
  final $Res Function(WardrobeShareCreateRequest) _then;

/// Create a copy of WardrobeShareCreateRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemIds = null,Object? recipientLabel = null,Object? policy = null,Object? expiresAt = freezed,}) {
  return _then(WardrobeShareCreateRequest(
itemIds: null == itemIds ? _self.itemIds : itemIds // ignore: cast_nullable_to_non_nullable
as List<String>,recipientLabel: null == recipientLabel ? _self.recipientLabel : recipientLabel // ignore: cast_nullable_to_non_nullable
as String,policy: null == policy ? _self.policy : policy // ignore: cast_nullable_to_non_nullable
as WardrobeSharePolicy,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of WardrobeShareCreateRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeSharePolicyCopyWith<$Res> get policy {
  
  return $WardrobeSharePolicyCopyWith<$Res>(_self.policy, (value) {
    return _then(_self.copyWith(policy: value));
  });
}
}


/// Adds pattern-matching-related methods to [WardrobeShareCreateRequest].
extension WardrobeShareCreateRequestPatterns on WardrobeShareCreateRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeShareCreateRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeShareCreateRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeShareCreateRequest value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeShareCreateRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeShareCreateRequest value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeShareCreateRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> itemIds,  String recipientLabel,  WardrobeSharePolicy policy,  String? expiresAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeShareCreateRequest() when $default != null:
return $default(_that.itemIds,_that.recipientLabel,_that.policy,_that.expiresAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> itemIds,  String recipientLabel,  WardrobeSharePolicy policy,  String? expiresAt)  $default,) {final _that = this;
switch (_that) {
case _WardrobeShareCreateRequest():
return $default(_that.itemIds,_that.recipientLabel,_that.policy,_that.expiresAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> itemIds,  String recipientLabel,  WardrobeSharePolicy policy,  String? expiresAt)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeShareCreateRequest() when $default != null:
return $default(_that.itemIds,_that.recipientLabel,_that.policy,_that.expiresAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeShareCreateRequest implements WardrobeShareCreateRequest {
  const _WardrobeShareCreateRequest({required  List<String> itemIds, required this.recipientLabel, required this.policy, this.expiresAt}): _itemIds = itemIds;
  factory _WardrobeShareCreateRequest.fromJson(Map<String, dynamic> json) => _$WardrobeShareCreateRequestFromJson(json);

 final  List<String> _itemIds;
@override List<String> get itemIds {
  if (_itemIds is EqualUnmodifiableListView) return _itemIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_itemIds);
}

@override final  String recipientLabel;
@override final  WardrobeSharePolicy policy;
@override final  String? expiresAt;

/// Create a copy of WardrobeShareCreateRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeShareCreateRequestCopyWith<_WardrobeShareCreateRequest> get copyWith => __$WardrobeShareCreateRequestCopyWithImpl<_WardrobeShareCreateRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeShareCreateRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeShareCreateRequest&&const DeepCollectionEquality().equals(other.itemIds, _itemIds)&&(identical(other.recipientLabel, recipientLabel) || other.recipientLabel == recipientLabel)&&(identical(other.policy, policy) || other.policy == policy)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_itemIds),recipientLabel,policy,expiresAt);
}

@override
String toString() {
    return 'WardrobeShareCreateRequest(itemIds: $itemIds, recipientLabel: $recipientLabel, policy: $policy, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class _$WardrobeShareCreateRequestCopyWith<$Res> implements $WardrobeShareCreateRequestCopyWith<$Res> {
  factory _$WardrobeShareCreateRequestCopyWith(_WardrobeShareCreateRequest value, $Res Function(_WardrobeShareCreateRequest) _then) = __$WardrobeShareCreateRequestCopyWithImpl;
@override @useResult
$Res call({
 List<String> itemIds, String recipientLabel, WardrobeSharePolicy policy, String? expiresAt
});


@override $WardrobeSharePolicyCopyWith<$Res> get policy;

}
/// @nodoc
class __$WardrobeShareCreateRequestCopyWithImpl<$Res>
    implements _$WardrobeShareCreateRequestCopyWith<$Res> {
  __$WardrobeShareCreateRequestCopyWithImpl(this._self, this._then);

  final _WardrobeShareCreateRequest _self;
  final $Res Function(_WardrobeShareCreateRequest) _then;

/// Create a copy of WardrobeShareCreateRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemIds = null,Object? recipientLabel = null,Object? policy = null,Object? expiresAt = freezed,}) {
  return _then(_WardrobeShareCreateRequest(
itemIds: null == itemIds ? _self._itemIds : itemIds // ignore: cast_nullable_to_non_nullable
as List<String>,recipientLabel: null == recipientLabel ? _self.recipientLabel : recipientLabel // ignore: cast_nullable_to_non_nullable
as String,policy: null == policy ? _self.policy : policy // ignore: cast_nullable_to_non_nullable
as WardrobeSharePolicy,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of WardrobeShareCreateRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeSharePolicyCopyWith<$Res> get policy {
  
  return $WardrobeSharePolicyCopyWith<$Res>(_self.policy, (value) {
    return _then(_self.copyWith(policy: value));
  });
}
}


/// @nodoc
mixin _$WardrobeShare {

 String get id; String get shareToken; String get recipientLabel; int get itemCount; String? get expiresAt; String? get revokedAt; String get createdAt;
/// Create a copy of WardrobeShare
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeShareCopyWith<WardrobeShare> get copyWith => _$WardrobeShareCopyWithImpl<WardrobeShare>(this as WardrobeShare, _$identity);

  /// Serializes this WardrobeShare to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeShare;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeShare&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.shareToken, _this.shareToken) || other.shareToken == _this.shareToken)&&(identical(other.recipientLabel, _this.recipientLabel) || other.recipientLabel == _this.recipientLabel)&&(identical(other.itemCount, _this.itemCount) || other.itemCount == _this.itemCount)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt)&&(identical(other.revokedAt, _this.revokedAt) || other.revokedAt == _this.revokedAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeShare;
  return Object.hash(runtimeType,_this.id,_this.shareToken,_this.recipientLabel,_this.itemCount,_this.expiresAt,_this.revokedAt,_this.createdAt);
}

@override
String toString() {
  final _this = this as WardrobeShare;
  return 'WardrobeShare(id: ${_this.id}, shareToken: ${_this.shareToken}, recipientLabel: ${_this.recipientLabel}, itemCount: ${_this.itemCount}, expiresAt: ${_this.expiresAt}, revokedAt: ${_this.revokedAt}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $WardrobeShareCopyWith<$Res>  {
  factory $WardrobeShareCopyWith(WardrobeShare value, $Res Function(WardrobeShare) _then) = _$WardrobeShareCopyWithImpl;
@useResult
$Res call({
 String id, String shareToken, String recipientLabel, int itemCount, String? expiresAt, String? revokedAt, String createdAt
});




}
/// @nodoc
class _$WardrobeShareCopyWithImpl<$Res>
    implements $WardrobeShareCopyWith<$Res> {
  _$WardrobeShareCopyWithImpl(this._self, this._then);

  final WardrobeShare _self;
  final $Res Function(WardrobeShare) _then;

/// Create a copy of WardrobeShare
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? shareToken = null,Object? recipientLabel = null,Object? itemCount = null,Object? expiresAt = freezed,Object? revokedAt = freezed,Object? createdAt = null,}) {
  return _then(WardrobeShare(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,shareToken: null == shareToken ? _self.shareToken : shareToken // ignore: cast_nullable_to_non_nullable
as String,recipientLabel: null == recipientLabel ? _self.recipientLabel : recipientLabel // ignore: cast_nullable_to_non_nullable
as String,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as String?,revokedAt: freezed == revokedAt ? _self.revokedAt : revokedAt // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeShare].
extension WardrobeSharePatterns on WardrobeShare {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeShare value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeShare() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeShare value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeShare():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeShare value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeShare() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String shareToken,  String recipientLabel,  int itemCount,  String? expiresAt,  String? revokedAt,  String createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeShare() when $default != null:
return $default(_that.id,_that.shareToken,_that.recipientLabel,_that.itemCount,_that.expiresAt,_that.revokedAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String shareToken,  String recipientLabel,  int itemCount,  String? expiresAt,  String? revokedAt,  String createdAt)  $default,) {final _that = this;
switch (_that) {
case _WardrobeShare():
return $default(_that.id,_that.shareToken,_that.recipientLabel,_that.itemCount,_that.expiresAt,_that.revokedAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String shareToken,  String recipientLabel,  int itemCount,  String? expiresAt,  String? revokedAt,  String createdAt)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeShare() when $default != null:
return $default(_that.id,_that.shareToken,_that.recipientLabel,_that.itemCount,_that.expiresAt,_that.revokedAt,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeShare extends WardrobeShare {
  const _WardrobeShare({required this.id, required this.shareToken, required this.recipientLabel, this.itemCount = 0, this.expiresAt, this.revokedAt, required this.createdAt}): super._();
  factory _WardrobeShare.fromJson(Map<String, dynamic> json) => _$WardrobeShareFromJson(json);

@override final  String id;
@override final  String shareToken;
@override final  String recipientLabel;
@override@JsonKey() final  int itemCount;
@override final  String? expiresAt;
@override final  String? revokedAt;
@override final  String createdAt;

/// Create a copy of WardrobeShare
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeShareCopyWith<_WardrobeShare> get copyWith => __$WardrobeShareCopyWithImpl<_WardrobeShare>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeShareToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeShare&&(identical(other.id, id) || other.id == id)&&(identical(other.shareToken, shareToken) || other.shareToken == shareToken)&&(identical(other.recipientLabel, recipientLabel) || other.recipientLabel == recipientLabel)&&(identical(other.itemCount, itemCount) || other.itemCount == itemCount)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.revokedAt, revokedAt) || other.revokedAt == revokedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,shareToken,recipientLabel,itemCount,expiresAt,revokedAt,createdAt);
}

@override
String toString() {
    return 'WardrobeShare(id: $id, shareToken: $shareToken, recipientLabel: $recipientLabel, itemCount: $itemCount, expiresAt: $expiresAt, revokedAt: $revokedAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$WardrobeShareCopyWith<$Res> implements $WardrobeShareCopyWith<$Res> {
  factory _$WardrobeShareCopyWith(_WardrobeShare value, $Res Function(_WardrobeShare) _then) = __$WardrobeShareCopyWithImpl;
@override @useResult
$Res call({
 String id, String shareToken, String recipientLabel, int itemCount, String? expiresAt, String? revokedAt, String createdAt
});




}
/// @nodoc
class __$WardrobeShareCopyWithImpl<$Res>
    implements _$WardrobeShareCopyWith<$Res> {
  __$WardrobeShareCopyWithImpl(this._self, this._then);

  final _WardrobeShare _self;
  final $Res Function(_WardrobeShare) _then;

/// Create a copy of WardrobeShare
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? shareToken = null,Object? recipientLabel = null,Object? itemCount = null,Object? expiresAt = freezed,Object? revokedAt = freezed,Object? createdAt = null,}) {
  return _then(_WardrobeShare(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,shareToken: null == shareToken ? _self.shareToken : shareToken // ignore: cast_nullable_to_non_nullable
as String,recipientLabel: null == recipientLabel ? _self.recipientLabel : recipientLabel // ignore: cast_nullable_to_non_nullable
as String,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as String?,revokedAt: freezed == revokedAt ? _self.revokedAt : revokedAt // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardrobePublicShare {

 String get id; String get recipientLabel; WardrobeSharePolicy get policy; String? get expiresAt;
/// Create a copy of WardrobePublicShare
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobePublicShareCopyWith<WardrobePublicShare> get copyWith => _$WardrobePublicShareCopyWithImpl<WardrobePublicShare>(this as WardrobePublicShare, _$identity);

  /// Serializes this WardrobePublicShare to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobePublicShare;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobePublicShare&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.recipientLabel, _this.recipientLabel) || other.recipientLabel == _this.recipientLabel)&&(identical(other.policy, _this.policy) || other.policy == _this.policy)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobePublicShare;
  return Object.hash(runtimeType,_this.id,_this.recipientLabel,_this.policy,_this.expiresAt);
}

@override
String toString() {
  final _this = this as WardrobePublicShare;
  return 'WardrobePublicShare(id: ${_this.id}, recipientLabel: ${_this.recipientLabel}, policy: ${_this.policy}, expiresAt: ${_this.expiresAt})';
}


}

/// @nodoc
abstract mixin class $WardrobePublicShareCopyWith<$Res>  {
  factory $WardrobePublicShareCopyWith(WardrobePublicShare value, $Res Function(WardrobePublicShare) _then) = _$WardrobePublicShareCopyWithImpl;
@useResult
$Res call({
 String id, String recipientLabel, WardrobeSharePolicy policy, String? expiresAt
});


$WardrobeSharePolicyCopyWith<$Res> get policy;

}
/// @nodoc
class _$WardrobePublicShareCopyWithImpl<$Res>
    implements $WardrobePublicShareCopyWith<$Res> {
  _$WardrobePublicShareCopyWithImpl(this._self, this._then);

  final WardrobePublicShare _self;
  final $Res Function(WardrobePublicShare) _then;

/// Create a copy of WardrobePublicShare
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? recipientLabel = null,Object? policy = null,Object? expiresAt = freezed,}) {
  return _then(WardrobePublicShare(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,recipientLabel: null == recipientLabel ? _self.recipientLabel : recipientLabel // ignore: cast_nullable_to_non_nullable
as String,policy: null == policy ? _self.policy : policy // ignore: cast_nullable_to_non_nullable
as WardrobeSharePolicy,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of WardrobePublicShare
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeSharePolicyCopyWith<$Res> get policy {
  
  return $WardrobeSharePolicyCopyWith<$Res>(_self.policy, (value) {
    return _then(_self.copyWith(policy: value));
  });
}
}


/// Adds pattern-matching-related methods to [WardrobePublicShare].
extension WardrobePublicSharePatterns on WardrobePublicShare {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobePublicShare value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobePublicShare() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobePublicShare value)  $default,){
final _that = this;
switch (_that) {
case _WardrobePublicShare():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobePublicShare value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobePublicShare() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String recipientLabel,  WardrobeSharePolicy policy,  String? expiresAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobePublicShare() when $default != null:
return $default(_that.id,_that.recipientLabel,_that.policy,_that.expiresAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String recipientLabel,  WardrobeSharePolicy policy,  String? expiresAt)  $default,) {final _that = this;
switch (_that) {
case _WardrobePublicShare():
return $default(_that.id,_that.recipientLabel,_that.policy,_that.expiresAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String recipientLabel,  WardrobeSharePolicy policy,  String? expiresAt)?  $default,) {final _that = this;
switch (_that) {
case _WardrobePublicShare() when $default != null:
return $default(_that.id,_that.recipientLabel,_that.policy,_that.expiresAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobePublicShare implements WardrobePublicShare {
  const _WardrobePublicShare({required this.id, required this.recipientLabel, required this.policy, this.expiresAt});
  factory _WardrobePublicShare.fromJson(Map<String, dynamic> json) => _$WardrobePublicShareFromJson(json);

@override final  String id;
@override final  String recipientLabel;
@override final  WardrobeSharePolicy policy;
@override final  String? expiresAt;

/// Create a copy of WardrobePublicShare
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobePublicShareCopyWith<_WardrobePublicShare> get copyWith => __$WardrobePublicShareCopyWithImpl<_WardrobePublicShare>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobePublicShareToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobePublicShare&&(identical(other.id, id) || other.id == id)&&(identical(other.recipientLabel, recipientLabel) || other.recipientLabel == recipientLabel)&&(identical(other.policy, policy) || other.policy == policy)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,recipientLabel,policy,expiresAt);
}

@override
String toString() {
    return 'WardrobePublicShare(id: $id, recipientLabel: $recipientLabel, policy: $policy, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class _$WardrobePublicShareCopyWith<$Res> implements $WardrobePublicShareCopyWith<$Res> {
  factory _$WardrobePublicShareCopyWith(_WardrobePublicShare value, $Res Function(_WardrobePublicShare) _then) = __$WardrobePublicShareCopyWithImpl;
@override @useResult
$Res call({
 String id, String recipientLabel, WardrobeSharePolicy policy, String? expiresAt
});


@override $WardrobeSharePolicyCopyWith<$Res> get policy;

}
/// @nodoc
class __$WardrobePublicShareCopyWithImpl<$Res>
    implements _$WardrobePublicShareCopyWith<$Res> {
  __$WardrobePublicShareCopyWithImpl(this._self, this._then);

  final _WardrobePublicShare _self;
  final $Res Function(_WardrobePublicShare) _then;

/// Create a copy of WardrobePublicShare
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? recipientLabel = null,Object? policy = null,Object? expiresAt = freezed,}) {
  return _then(_WardrobePublicShare(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,recipientLabel: null == recipientLabel ? _self.recipientLabel : recipientLabel // ignore: cast_nullable_to_non_nullable
as String,policy: null == policy ? _self.policy : policy // ignore: cast_nullable_to_non_nullable
as WardrobeSharePolicy,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of WardrobePublicShare
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WardrobeSharePolicyCopyWith<$Res> get policy {
  
  return $WardrobeSharePolicyCopyWith<$Res>(_self.policy, (value) {
    return _then(_self.copyWith(policy: value));
  });
}
}


/// @nodoc
mixin _$WardrobeRedactedPhoto {

 String get id; String get url;
/// Create a copy of WardrobeRedactedPhoto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeRedactedPhotoCopyWith<WardrobeRedactedPhoto> get copyWith => _$WardrobeRedactedPhotoCopyWithImpl<WardrobeRedactedPhoto>(this as WardrobeRedactedPhoto, _$identity);

  /// Serializes this WardrobeRedactedPhoto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeRedactedPhoto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeRedactedPhoto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.url, _this.url) || other.url == _this.url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeRedactedPhoto;
  return Object.hash(runtimeType,_this.id,_this.url);
}

@override
String toString() {
  final _this = this as WardrobeRedactedPhoto;
  return 'WardrobeRedactedPhoto(id: ${_this.id}, url: ${_this.url})';
}


}

/// @nodoc
abstract mixin class $WardrobeRedactedPhotoCopyWith<$Res>  {
  factory $WardrobeRedactedPhotoCopyWith(WardrobeRedactedPhoto value, $Res Function(WardrobeRedactedPhoto) _then) = _$WardrobeRedactedPhotoCopyWithImpl;
@useResult
$Res call({
 String id, String url
});




}
/// @nodoc
class _$WardrobeRedactedPhotoCopyWithImpl<$Res>
    implements $WardrobeRedactedPhotoCopyWith<$Res> {
  _$WardrobeRedactedPhotoCopyWithImpl(this._self, this._then);

  final WardrobeRedactedPhoto _self;
  final $Res Function(WardrobeRedactedPhoto) _then;

/// Create a copy of WardrobeRedactedPhoto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? url = null,}) {
  return _then(WardrobeRedactedPhoto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeRedactedPhoto].
extension WardrobeRedactedPhotoPatterns on WardrobeRedactedPhoto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeRedactedPhoto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeRedactedPhoto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeRedactedPhoto value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeRedactedPhoto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeRedactedPhoto value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeRedactedPhoto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String url)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeRedactedPhoto() when $default != null:
return $default(_that.id,_that.url);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String url)  $default,) {final _that = this;
switch (_that) {
case _WardrobeRedactedPhoto():
return $default(_that.id,_that.url);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String url)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeRedactedPhoto() when $default != null:
return $default(_that.id,_that.url);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeRedactedPhoto implements WardrobeRedactedPhoto {
  const _WardrobeRedactedPhoto({required this.id, required this.url});
  factory _WardrobeRedactedPhoto.fromJson(Map<String, dynamic> json) => _$WardrobeRedactedPhotoFromJson(json);

@override final  String id;
@override final  String url;

/// Create a copy of WardrobeRedactedPhoto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeRedactedPhotoCopyWith<_WardrobeRedactedPhoto> get copyWith => __$WardrobeRedactedPhotoCopyWithImpl<_WardrobeRedactedPhoto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeRedactedPhotoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeRedactedPhoto&&(identical(other.id, id) || other.id == id)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,url);
}

@override
String toString() {
    return 'WardrobeRedactedPhoto(id: $id, url: $url)';
}


}

/// @nodoc
abstract mixin class _$WardrobeRedactedPhotoCopyWith<$Res> implements $WardrobeRedactedPhotoCopyWith<$Res> {
  factory _$WardrobeRedactedPhotoCopyWith(_WardrobeRedactedPhoto value, $Res Function(_WardrobeRedactedPhoto) _then) = __$WardrobeRedactedPhotoCopyWithImpl;
@override @useResult
$Res call({
 String id, String url
});




}
/// @nodoc
class __$WardrobeRedactedPhotoCopyWithImpl<$Res>
    implements _$WardrobeRedactedPhotoCopyWith<$Res> {
  __$WardrobeRedactedPhotoCopyWithImpl(this._self, this._then);

  final _WardrobeRedactedPhoto _self;
  final $Res Function(_WardrobeRedactedPhoto) _then;

/// Create a copy of WardrobeRedactedPhoto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? url = null,}) {
  return _then(_WardrobeRedactedPhoto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WardrobeRedactedItem {

 String get id; String get name; String? get description; String? get category;/// Free text the owner typed when [category] is `other`.
 String? get categoryOther; String? get primaryColor; List<String> get secondaryColors; String? get pattern; List<String> get materials; String? get sizeLabel; String? get sizeSystem; String? get fit; List<String> get seasons; List<String> get occasions; List<String> get styleTags; List<WardrobeRedactedPhoto> get photos;/// Date-only `YYYY-MM-DD` (`redact.go`), or `''` when the share
/// redacts exact timestamps.
 String get createdAt;
/// Create a copy of WardrobeRedactedItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WardrobeRedactedItemCopyWith<WardrobeRedactedItem> get copyWith => _$WardrobeRedactedItemCopyWithImpl<WardrobeRedactedItem>(this as WardrobeRedactedItem, _$identity);

  /// Serializes this WardrobeRedactedItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WardrobeRedactedItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WardrobeRedactedItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.categoryOther, _this.categoryOther) || other.categoryOther == _this.categoryOther)&&(identical(other.primaryColor, _this.primaryColor) || other.primaryColor == _this.primaryColor)&&const DeepCollectionEquality().equals(other.secondaryColors, _this.secondaryColors)&&(identical(other.pattern, _this.pattern) || other.pattern == _this.pattern)&&const DeepCollectionEquality().equals(other.materials, _this.materials)&&(identical(other.sizeLabel, _this.sizeLabel) || other.sizeLabel == _this.sizeLabel)&&(identical(other.sizeSystem, _this.sizeSystem) || other.sizeSystem == _this.sizeSystem)&&(identical(other.fit, _this.fit) || other.fit == _this.fit)&&const DeepCollectionEquality().equals(other.seasons, _this.seasons)&&const DeepCollectionEquality().equals(other.occasions, _this.occasions)&&const DeepCollectionEquality().equals(other.styleTags, _this.styleTags)&&const DeepCollectionEquality().equals(other.photos, _this.photos)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WardrobeRedactedItem;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.category,_this.categoryOther,_this.primaryColor,const DeepCollectionEquality().hash(_this.secondaryColors),_this.pattern,const DeepCollectionEquality().hash(_this.materials),_this.sizeLabel,_this.sizeSystem,_this.fit,const DeepCollectionEquality().hash(_this.seasons),const DeepCollectionEquality().hash(_this.occasions),const DeepCollectionEquality().hash(_this.styleTags),const DeepCollectionEquality().hash(_this.photos),_this.createdAt);
}

@override
String toString() {
  final _this = this as WardrobeRedactedItem;
  return 'WardrobeRedactedItem(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, category: ${_this.category}, categoryOther: ${_this.categoryOther}, primaryColor: ${_this.primaryColor}, secondaryColors: ${_this.secondaryColors}, pattern: ${_this.pattern}, materials: ${_this.materials}, sizeLabel: ${_this.sizeLabel}, sizeSystem: ${_this.sizeSystem}, fit: ${_this.fit}, seasons: ${_this.seasons}, occasions: ${_this.occasions}, styleTags: ${_this.styleTags}, photos: ${_this.photos}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $WardrobeRedactedItemCopyWith<$Res>  {
  factory $WardrobeRedactedItemCopyWith(WardrobeRedactedItem value, $Res Function(WardrobeRedactedItem) _then) = _$WardrobeRedactedItemCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? description, String? category, String? categoryOther, String? primaryColor, List<String> secondaryColors, String? pattern, List<String> materials, String? sizeLabel, String? sizeSystem, String? fit, List<String> seasons, List<String> occasions, List<String> styleTags, List<WardrobeRedactedPhoto> photos, String createdAt
});




}
/// @nodoc
class _$WardrobeRedactedItemCopyWithImpl<$Res>
    implements $WardrobeRedactedItemCopyWith<$Res> {
  _$WardrobeRedactedItemCopyWithImpl(this._self, this._then);

  final WardrobeRedactedItem _self;
  final $Res Function(WardrobeRedactedItem) _then;

/// Create a copy of WardrobeRedactedItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? category = freezed,Object? categoryOther = freezed,Object? primaryColor = freezed,Object? secondaryColors = null,Object? pattern = freezed,Object? materials = null,Object? sizeLabel = freezed,Object? sizeSystem = freezed,Object? fit = freezed,Object? seasons = null,Object? occasions = null,Object? styleTags = null,Object? photos = null,Object? createdAt = null,}) {
  return _then(WardrobeRedactedItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,categoryOther: freezed == categoryOther ? _self.categoryOther : categoryOther // ignore: cast_nullable_to_non_nullable
as String?,primaryColor: freezed == primaryColor ? _self.primaryColor : primaryColor // ignore: cast_nullable_to_non_nullable
as String?,secondaryColors: null == secondaryColors ? _self.secondaryColors : secondaryColors // ignore: cast_nullable_to_non_nullable
as List<String>,pattern: freezed == pattern ? _self.pattern : pattern // ignore: cast_nullable_to_non_nullable
as String?,materials: null == materials ? _self.materials : materials // ignore: cast_nullable_to_non_nullable
as List<String>,sizeLabel: freezed == sizeLabel ? _self.sizeLabel : sizeLabel // ignore: cast_nullable_to_non_nullable
as String?,sizeSystem: freezed == sizeSystem ? _self.sizeSystem : sizeSystem // ignore: cast_nullable_to_non_nullable
as String?,fit: freezed == fit ? _self.fit : fit // ignore: cast_nullable_to_non_nullable
as String?,seasons: null == seasons ? _self.seasons : seasons // ignore: cast_nullable_to_non_nullable
as List<String>,occasions: null == occasions ? _self.occasions : occasions // ignore: cast_nullable_to_non_nullable
as List<String>,styleTags: null == styleTags ? _self.styleTags : styleTags // ignore: cast_nullable_to_non_nullable
as List<String>,photos: null == photos ? _self.photos : photos // ignore: cast_nullable_to_non_nullable
as List<WardrobeRedactedPhoto>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WardrobeRedactedItem].
extension WardrobeRedactedItemPatterns on WardrobeRedactedItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WardrobeRedactedItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WardrobeRedactedItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WardrobeRedactedItem value)  $default,){
final _that = this;
switch (_that) {
case _WardrobeRedactedItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WardrobeRedactedItem value)?  $default,){
final _that = this;
switch (_that) {
case _WardrobeRedactedItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  String? category,  String? categoryOther,  String? primaryColor,  List<String> secondaryColors,  String? pattern,  List<String> materials,  String? sizeLabel,  String? sizeSystem,  String? fit,  List<String> seasons,  List<String> occasions,  List<String> styleTags,  List<WardrobeRedactedPhoto> photos,  String createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WardrobeRedactedItem() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.category,_that.categoryOther,_that.primaryColor,_that.secondaryColors,_that.pattern,_that.materials,_that.sizeLabel,_that.sizeSystem,_that.fit,_that.seasons,_that.occasions,_that.styleTags,_that.photos,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  String? category,  String? categoryOther,  String? primaryColor,  List<String> secondaryColors,  String? pattern,  List<String> materials,  String? sizeLabel,  String? sizeSystem,  String? fit,  List<String> seasons,  List<String> occasions,  List<String> styleTags,  List<WardrobeRedactedPhoto> photos,  String createdAt)  $default,) {final _that = this;
switch (_that) {
case _WardrobeRedactedItem():
return $default(_that.id,_that.name,_that.description,_that.category,_that.categoryOther,_that.primaryColor,_that.secondaryColors,_that.pattern,_that.materials,_that.sizeLabel,_that.sizeSystem,_that.fit,_that.seasons,_that.occasions,_that.styleTags,_that.photos,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? description,  String? category,  String? categoryOther,  String? primaryColor,  List<String> secondaryColors,  String? pattern,  List<String> materials,  String? sizeLabel,  String? sizeSystem,  String? fit,  List<String> seasons,  List<String> occasions,  List<String> styleTags,  List<WardrobeRedactedPhoto> photos,  String createdAt)?  $default,) {final _that = this;
switch (_that) {
case _WardrobeRedactedItem() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.category,_that.categoryOther,_that.primaryColor,_that.secondaryColors,_that.pattern,_that.materials,_that.sizeLabel,_that.sizeSystem,_that.fit,_that.seasons,_that.occasions,_that.styleTags,_that.photos,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _WardrobeRedactedItem implements WardrobeRedactedItem {
  const _WardrobeRedactedItem({required this.id, required this.name, this.description, this.category, this.categoryOther, this.primaryColor,  List<String> secondaryColors = const [], this.pattern,  List<String> materials = const [], this.sizeLabel, this.sizeSystem, this.fit,  List<String> seasons = const [],  List<String> occasions = const [],  List<String> styleTags = const [],  List<WardrobeRedactedPhoto> photos = const [], this.createdAt = ''}): _secondaryColors = secondaryColors,_materials = materials,_seasons = seasons,_occasions = occasions,_styleTags = styleTags,_photos = photos;
  factory _WardrobeRedactedItem.fromJson(Map<String, dynamic> json) => _$WardrobeRedactedItemFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? description;
@override final  String? category;
/// Free text the owner typed when [category] is `other`.
@override final  String? categoryOther;
@override final  String? primaryColor;
 final  List<String> _secondaryColors;
@override@JsonKey() List<String> get secondaryColors {
  if (_secondaryColors is EqualUnmodifiableListView) return _secondaryColors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_secondaryColors);
}

@override final  String? pattern;
 final  List<String> _materials;
@override@JsonKey() List<String> get materials {
  if (_materials is EqualUnmodifiableListView) return _materials;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_materials);
}

@override final  String? sizeLabel;
@override final  String? sizeSystem;
@override final  String? fit;
 final  List<String> _seasons;
@override@JsonKey() List<String> get seasons {
  if (_seasons is EqualUnmodifiableListView) return _seasons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_seasons);
}

 final  List<String> _occasions;
@override@JsonKey() List<String> get occasions {
  if (_occasions is EqualUnmodifiableListView) return _occasions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_occasions);
}

 final  List<String> _styleTags;
@override@JsonKey() List<String> get styleTags {
  if (_styleTags is EqualUnmodifiableListView) return _styleTags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_styleTags);
}

 final  List<WardrobeRedactedPhoto> _photos;
@override@JsonKey() List<WardrobeRedactedPhoto> get photos {
  if (_photos is EqualUnmodifiableListView) return _photos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photos);
}

/// Date-only `YYYY-MM-DD` (`redact.go`), or `''` when the share
/// redacts exact timestamps.
@override@JsonKey() final  String createdAt;

/// Create a copy of WardrobeRedactedItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WardrobeRedactedItemCopyWith<_WardrobeRedactedItem> get copyWith => __$WardrobeRedactedItemCopyWithImpl<_WardrobeRedactedItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WardrobeRedactedItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WardrobeRedactedItem&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.category, category) || other.category == category)&&(identical(other.categoryOther, categoryOther) || other.categoryOther == categoryOther)&&(identical(other.primaryColor, primaryColor) || other.primaryColor == primaryColor)&&const DeepCollectionEquality().equals(other.secondaryColors, _secondaryColors)&&(identical(other.pattern, pattern) || other.pattern == pattern)&&const DeepCollectionEquality().equals(other.materials, _materials)&&(identical(other.sizeLabel, sizeLabel) || other.sizeLabel == sizeLabel)&&(identical(other.sizeSystem, sizeSystem) || other.sizeSystem == sizeSystem)&&(identical(other.fit, fit) || other.fit == fit)&&const DeepCollectionEquality().equals(other.seasons, _seasons)&&const DeepCollectionEquality().equals(other.occasions, _occasions)&&const DeepCollectionEquality().equals(other.styleTags, _styleTags)&&const DeepCollectionEquality().equals(other.photos, _photos)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,category,categoryOther,primaryColor,const DeepCollectionEquality().hash(_secondaryColors),pattern,const DeepCollectionEquality().hash(_materials),sizeLabel,sizeSystem,fit,const DeepCollectionEquality().hash(_seasons),const DeepCollectionEquality().hash(_occasions),const DeepCollectionEquality().hash(_styleTags),const DeepCollectionEquality().hash(_photos),createdAt);
}

@override
String toString() {
    return 'WardrobeRedactedItem(id: $id, name: $name, description: $description, category: $category, categoryOther: $categoryOther, primaryColor: $primaryColor, secondaryColors: $secondaryColors, pattern: $pattern, materials: $materials, sizeLabel: $sizeLabel, sizeSystem: $sizeSystem, fit: $fit, seasons: $seasons, occasions: $occasions, styleTags: $styleTags, photos: $photos, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$WardrobeRedactedItemCopyWith<$Res> implements $WardrobeRedactedItemCopyWith<$Res> {
  factory _$WardrobeRedactedItemCopyWith(_WardrobeRedactedItem value, $Res Function(_WardrobeRedactedItem) _then) = __$WardrobeRedactedItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? description, String? category, String? categoryOther, String? primaryColor, List<String> secondaryColors, String? pattern, List<String> materials, String? sizeLabel, String? sizeSystem, String? fit, List<String> seasons, List<String> occasions, List<String> styleTags, List<WardrobeRedactedPhoto> photos, String createdAt
});




}
/// @nodoc
class __$WardrobeRedactedItemCopyWithImpl<$Res>
    implements _$WardrobeRedactedItemCopyWith<$Res> {
  __$WardrobeRedactedItemCopyWithImpl(this._self, this._then);

  final _WardrobeRedactedItem _self;
  final $Res Function(_WardrobeRedactedItem) _then;

/// Create a copy of WardrobeRedactedItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? category = freezed,Object? categoryOther = freezed,Object? primaryColor = freezed,Object? secondaryColors = null,Object? pattern = freezed,Object? materials = null,Object? sizeLabel = freezed,Object? sizeSystem = freezed,Object? fit = freezed,Object? seasons = null,Object? occasions = null,Object? styleTags = null,Object? photos = null,Object? createdAt = null,}) {
  return _then(_WardrobeRedactedItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,categoryOther: freezed == categoryOther ? _self.categoryOther : categoryOther // ignore: cast_nullable_to_non_nullable
as String?,primaryColor: freezed == primaryColor ? _self.primaryColor : primaryColor // ignore: cast_nullable_to_non_nullable
as String?,secondaryColors: null == secondaryColors ? _self._secondaryColors : secondaryColors // ignore: cast_nullable_to_non_nullable
as List<String>,pattern: freezed == pattern ? _self.pattern : pattern // ignore: cast_nullable_to_non_nullable
as String?,materials: null == materials ? _self._materials : materials // ignore: cast_nullable_to_non_nullable
as List<String>,sizeLabel: freezed == sizeLabel ? _self.sizeLabel : sizeLabel // ignore: cast_nullable_to_non_nullable
as String?,sizeSystem: freezed == sizeSystem ? _self.sizeSystem : sizeSystem // ignore: cast_nullable_to_non_nullable
as String?,fit: freezed == fit ? _self.fit : fit // ignore: cast_nullable_to_non_nullable
as String?,seasons: null == seasons ? _self._seasons : seasons // ignore: cast_nullable_to_non_nullable
as List<String>,occasions: null == occasions ? _self._occasions : occasions // ignore: cast_nullable_to_non_nullable
as List<String>,styleTags: null == styleTags ? _self._styleTags : styleTags // ignore: cast_nullable_to_non_nullable
as List<String>,photos: null == photos ? _self._photos : photos // ignore: cast_nullable_to_non_nullable
as List<WardrobeRedactedPhoto>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
