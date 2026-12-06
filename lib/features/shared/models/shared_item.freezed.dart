// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shared_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SharedItem {

 String get id; String get name; String get description; int get quantity; String? get assetId;/// Public, token-scoped thumbnail (SH3); null without a photo. The
/// server sends it relative to its origin; the repository resolves it.
 String? get thumbnailUrl;@JsonKey(readValue: _readLocationName) String? get locationName;@JsonKey(readValue: _readTagNames) List<String> get tags;
/// Create a copy of SharedItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SharedItemCopyWith<SharedItem> get copyWith => _$SharedItemCopyWithImpl<SharedItem>(this as SharedItem, _$identity);

  /// Serializes this SharedItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SharedItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SharedItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.assetId, _this.assetId) || other.assetId == _this.assetId)&&(identical(other.thumbnailUrl, _this.thumbnailUrl) || other.thumbnailUrl == _this.thumbnailUrl)&&(identical(other.locationName, _this.locationName) || other.locationName == _this.locationName)&&const DeepCollectionEquality().equals(other.tags, _this.tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SharedItem;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.quantity,_this.assetId,_this.thumbnailUrl,_this.locationName,const DeepCollectionEquality().hash(_this.tags));
}

@override
String toString() {
  final _this = this as SharedItem;
  return 'SharedItem(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, quantity: ${_this.quantity}, assetId: ${_this.assetId}, thumbnailUrl: ${_this.thumbnailUrl}, locationName: ${_this.locationName}, tags: ${_this.tags})';
}


}

/// @nodoc
abstract mixin class $SharedItemCopyWith<$Res>  {
  factory $SharedItemCopyWith(SharedItem value, $Res Function(SharedItem) _then) = _$SharedItemCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, int quantity, String? assetId, String? thumbnailUrl,@JsonKey(readValue: _readLocationName) String? locationName,@JsonKey(readValue: _readTagNames) List<String> tags
});




}
/// @nodoc
class _$SharedItemCopyWithImpl<$Res>
    implements $SharedItemCopyWith<$Res> {
  _$SharedItemCopyWithImpl(this._self, this._then);

  final SharedItem _self;
  final $Res Function(SharedItem) _then;

/// Create a copy of SharedItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? quantity = null,Object? assetId = freezed,Object? thumbnailUrl = freezed,Object? locationName = freezed,Object? tags = null,}) {
  return _then(SharedItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,assetId: freezed == assetId ? _self.assetId : assetId // ignore: cast_nullable_to_non_nullable
as String?,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,locationName: freezed == locationName ? _self.locationName : locationName // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [SharedItem].
extension SharedItemPatterns on SharedItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SharedItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SharedItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SharedItem value)  $default,){
final _that = this;
switch (_that) {
case _SharedItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SharedItem value)?  $default,){
final _that = this;
switch (_that) {
case _SharedItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  int quantity,  String? assetId,  String? thumbnailUrl, @JsonKey(readValue: _readLocationName)  String? locationName, @JsonKey(readValue: _readTagNames)  List<String> tags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SharedItem() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.quantity,_that.assetId,_that.thumbnailUrl,_that.locationName,_that.tags);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  int quantity,  String? assetId,  String? thumbnailUrl, @JsonKey(readValue: _readLocationName)  String? locationName, @JsonKey(readValue: _readTagNames)  List<String> tags)  $default,) {final _that = this;
switch (_that) {
case _SharedItem():
return $default(_that.id,_that.name,_that.description,_that.quantity,_that.assetId,_that.thumbnailUrl,_that.locationName,_that.tags);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  int quantity,  String? assetId,  String? thumbnailUrl, @JsonKey(readValue: _readLocationName)  String? locationName, @JsonKey(readValue: _readTagNames)  List<String> tags)?  $default,) {final _that = this;
switch (_that) {
case _SharedItem() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.quantity,_that.assetId,_that.thumbnailUrl,_that.locationName,_that.tags);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SharedItem implements SharedItem {
  const _SharedItem({required this.id, required this.name, this.description = '', this.quantity = 1, this.assetId, this.thumbnailUrl, @JsonKey(readValue: _readLocationName) this.locationName, @JsonKey(readValue: _readTagNames)  List<String> tags = const <String>[]}): _tags = tags;
  factory _SharedItem.fromJson(Map<String, dynamic> json) => _$SharedItemFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey() final  String description;
@override@JsonKey() final  int quantity;
@override final  String? assetId;
/// Public, token-scoped thumbnail (SH3); null without a photo. The
/// server sends it relative to its origin; the repository resolves it.
@override final  String? thumbnailUrl;
@override@JsonKey(readValue: _readLocationName) final  String? locationName;
 final  List<String> _tags;
@override@JsonKey(readValue: _readTagNames) List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}


/// Create a copy of SharedItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SharedItemCopyWith<_SharedItem> get copyWith => __$SharedItemCopyWithImpl<_SharedItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SharedItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SharedItem&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.assetId, assetId) || other.assetId == assetId)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.locationName, locationName) || other.locationName == locationName)&&const DeepCollectionEquality().equals(other.tags, _tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,quantity,assetId,thumbnailUrl,locationName,const DeepCollectionEquality().hash(_tags));
}

@override
String toString() {
    return 'SharedItem(id: $id, name: $name, description: $description, quantity: $quantity, assetId: $assetId, thumbnailUrl: $thumbnailUrl, locationName: $locationName, tags: $tags)';
}


}

/// @nodoc
abstract mixin class _$SharedItemCopyWith<$Res> implements $SharedItemCopyWith<$Res> {
  factory _$SharedItemCopyWith(_SharedItem value, $Res Function(_SharedItem) _then) = __$SharedItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, int quantity, String? assetId, String? thumbnailUrl,@JsonKey(readValue: _readLocationName) String? locationName,@JsonKey(readValue: _readTagNames) List<String> tags
});




}
/// @nodoc
class __$SharedItemCopyWithImpl<$Res>
    implements _$SharedItemCopyWith<$Res> {
  __$SharedItemCopyWithImpl(this._self, this._then);

  final _SharedItem _self;
  final $Res Function(_SharedItem) _then;

/// Create a copy of SharedItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? quantity = null,Object? assetId = freezed,Object? thumbnailUrl = freezed,Object? locationName = freezed,Object? tags = null,}) {
  return _then(_SharedItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,assetId: freezed == assetId ? _self.assetId : assetId // ignore: cast_nullable_to_non_nullable
as String?,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,locationName: freezed == locationName ? _self.locationName : locationName // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$SharedInfo {

 DateTime? get expiresAt; String get collectionName; String get ownerName;
/// Create a copy of SharedInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SharedInfoCopyWith<SharedInfo> get copyWith => _$SharedInfoCopyWithImpl<SharedInfo>(this as SharedInfo, _$identity);

  /// Serializes this SharedInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SharedInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SharedInfo&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt)&&(identical(other.collectionName, _this.collectionName) || other.collectionName == _this.collectionName)&&(identical(other.ownerName, _this.ownerName) || other.ownerName == _this.ownerName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SharedInfo;
  return Object.hash(runtimeType,_this.expiresAt,_this.collectionName,_this.ownerName);
}

@override
String toString() {
  final _this = this as SharedInfo;
  return 'SharedInfo(expiresAt: ${_this.expiresAt}, collectionName: ${_this.collectionName}, ownerName: ${_this.ownerName})';
}


}

/// @nodoc
abstract mixin class $SharedInfoCopyWith<$Res>  {
  factory $SharedInfoCopyWith(SharedInfo value, $Res Function(SharedInfo) _then) = _$SharedInfoCopyWithImpl;
@useResult
$Res call({
 DateTime? expiresAt, String collectionName, String ownerName
});




}
/// @nodoc
class _$SharedInfoCopyWithImpl<$Res>
    implements $SharedInfoCopyWith<$Res> {
  _$SharedInfoCopyWithImpl(this._self, this._then);

  final SharedInfo _self;
  final $Res Function(SharedInfo) _then;

/// Create a copy of SharedInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? expiresAt = freezed,Object? collectionName = null,Object? ownerName = null,}) {
  return _then(SharedInfo(
expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,collectionName: null == collectionName ? _self.collectionName : collectionName // ignore: cast_nullable_to_non_nullable
as String,ownerName: null == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SharedInfo].
extension SharedInfoPatterns on SharedInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SharedInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SharedInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SharedInfo value)  $default,){
final _that = this;
switch (_that) {
case _SharedInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SharedInfo value)?  $default,){
final _that = this;
switch (_that) {
case _SharedInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime? expiresAt,  String collectionName,  String ownerName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SharedInfo() when $default != null:
return $default(_that.expiresAt,_that.collectionName,_that.ownerName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime? expiresAt,  String collectionName,  String ownerName)  $default,) {final _that = this;
switch (_that) {
case _SharedInfo():
return $default(_that.expiresAt,_that.collectionName,_that.ownerName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime? expiresAt,  String collectionName,  String ownerName)?  $default,) {final _that = this;
switch (_that) {
case _SharedInfo() when $default != null:
return $default(_that.expiresAt,_that.collectionName,_that.ownerName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SharedInfo implements SharedInfo {
  const _SharedInfo({this.expiresAt, this.collectionName = '', this.ownerName = ''});
  factory _SharedInfo.fromJson(Map<String, dynamic> json) => _$SharedInfoFromJson(json);

@override final  DateTime? expiresAt;
@override@JsonKey() final  String collectionName;
@override@JsonKey() final  String ownerName;

/// Create a copy of SharedInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SharedInfoCopyWith<_SharedInfo> get copyWith => __$SharedInfoCopyWithImpl<_SharedInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SharedInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SharedInfo&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.collectionName, collectionName) || other.collectionName == collectionName)&&(identical(other.ownerName, ownerName) || other.ownerName == ownerName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,expiresAt,collectionName,ownerName);
}

@override
String toString() {
    return 'SharedInfo(expiresAt: $expiresAt, collectionName: $collectionName, ownerName: $ownerName)';
}


}

/// @nodoc
abstract mixin class _$SharedInfoCopyWith<$Res> implements $SharedInfoCopyWith<$Res> {
  factory _$SharedInfoCopyWith(_SharedInfo value, $Res Function(_SharedInfo) _then) = __$SharedInfoCopyWithImpl;
@override @useResult
$Res call({
 DateTime? expiresAt, String collectionName, String ownerName
});




}
/// @nodoc
class __$SharedInfoCopyWithImpl<$Res>
    implements _$SharedInfoCopyWith<$Res> {
  __$SharedInfoCopyWithImpl(this._self, this._then);

  final _SharedInfo _self;
  final $Res Function(_SharedInfo) _then;

/// Create a copy of SharedInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? expiresAt = freezed,Object? collectionName = null,Object? ownerName = null,}) {
  return _then(_SharedInfo(
expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,collectionName: null == collectionName ? _self.collectionName : collectionName // ignore: cast_nullable_to_non_nullable
as String,ownerName: null == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SharedPage {

 List<SharedItem> get items; int get page; int get total; SharedInfo? get share;
/// Create a copy of SharedPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SharedPageCopyWith<SharedPage> get copyWith => _$SharedPageCopyWithImpl<SharedPage>(this as SharedPage, _$identity);

  /// Serializes this SharedPage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SharedPage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SharedPage&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.share, _this.share) || other.share == _this.share));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SharedPage;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.page,_this.total,_this.share);
}

@override
String toString() {
  final _this = this as SharedPage;
  return 'SharedPage(items: ${_this.items}, page: ${_this.page}, total: ${_this.total}, share: ${_this.share})';
}


}

/// @nodoc
abstract mixin class $SharedPageCopyWith<$Res>  {
  factory $SharedPageCopyWith(SharedPage value, $Res Function(SharedPage) _then) = _$SharedPageCopyWithImpl;
@useResult
$Res call({
 List<SharedItem> items, int page, int total, SharedInfo? share
});


$SharedInfoCopyWith<$Res>? get share;

}
/// @nodoc
class _$SharedPageCopyWithImpl<$Res>
    implements $SharedPageCopyWith<$Res> {
  _$SharedPageCopyWithImpl(this._self, this._then);

  final SharedPage _self;
  final $Res Function(SharedPage) _then;

/// Create a copy of SharedPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? page = null,Object? total = null,Object? share = freezed,}) {
  return _then(SharedPage(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<SharedItem>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,share: freezed == share ? _self.share : share // ignore: cast_nullable_to_non_nullable
as SharedInfo?,
  ));
}
/// Create a copy of SharedPage
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SharedInfoCopyWith<$Res>? get share {
    if (_self.share == null) {
    return null;
  }

  return $SharedInfoCopyWith<$Res>(_self.share!, (value) {
    return _then(_self.copyWith(share: value));
  });
}
}


/// Adds pattern-matching-related methods to [SharedPage].
extension SharedPagePatterns on SharedPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SharedPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SharedPage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SharedPage value)  $default,){
final _that = this;
switch (_that) {
case _SharedPage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SharedPage value)?  $default,){
final _that = this;
switch (_that) {
case _SharedPage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<SharedItem> items,  int page,  int total,  SharedInfo? share)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SharedPage() when $default != null:
return $default(_that.items,_that.page,_that.total,_that.share);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<SharedItem> items,  int page,  int total,  SharedInfo? share)  $default,) {final _that = this;
switch (_that) {
case _SharedPage():
return $default(_that.items,_that.page,_that.total,_that.share);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<SharedItem> items,  int page,  int total,  SharedInfo? share)?  $default,) {final _that = this;
switch (_that) {
case _SharedPage() when $default != null:
return $default(_that.items,_that.page,_that.total,_that.share);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SharedPage implements SharedPage {
  const _SharedPage({ List<SharedItem> items = const <SharedItem>[], this.page = 1, this.total = 0, this.share}): _items = items;
  factory _SharedPage.fromJson(Map<String, dynamic> json) => _$SharedPageFromJson(json);

 final  List<SharedItem> _items;
@override@JsonKey() List<SharedItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  int page;
@override@JsonKey() final  int total;
@override final  SharedInfo? share;

/// Create a copy of SharedPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SharedPageCopyWith<_SharedPage> get copyWith => __$SharedPageCopyWithImpl<_SharedPage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SharedPageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SharedPage&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.page, page) || other.page == page)&&(identical(other.total, total) || other.total == total)&&(identical(other.share, share) || other.share == share));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),page,total,share);
}

@override
String toString() {
    return 'SharedPage(items: $items, page: $page, total: $total, share: $share)';
}


}

/// @nodoc
abstract mixin class _$SharedPageCopyWith<$Res> implements $SharedPageCopyWith<$Res> {
  factory _$SharedPageCopyWith(_SharedPage value, $Res Function(_SharedPage) _then) = __$SharedPageCopyWithImpl;
@override @useResult
$Res call({
 List<SharedItem> items, int page, int total, SharedInfo? share
});


@override $SharedInfoCopyWith<$Res>? get share;

}
/// @nodoc
class __$SharedPageCopyWithImpl<$Res>
    implements _$SharedPageCopyWith<$Res> {
  __$SharedPageCopyWithImpl(this._self, this._then);

  final _SharedPage _self;
  final $Res Function(_SharedPage) _then;

/// Create a copy of SharedPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? page = null,Object? total = null,Object? share = freezed,}) {
  return _then(_SharedPage(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<SharedItem>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,share: freezed == share ? _self.share : share // ignore: cast_nullable_to_non_nullable
as SharedInfo?,
  ));
}

/// Create a copy of SharedPage
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SharedInfoCopyWith<$Res>? get share {
    if (_self.share == null) {
    return null;
  }

  return $SharedInfoCopyWith<$Res>(_self.share!, (value) {
    return _then(_self.copyWith(share: value));
  });
}
}

// dart format on
