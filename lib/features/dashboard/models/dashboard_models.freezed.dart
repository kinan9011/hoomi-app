// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GroupStatistics {

 int get totalUsers; int get totalItems; int get totalLocations; int get totalTags; num get totalItemPrice; int get totalWithWarranty;
/// Create a copy of GroupStatistics
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupStatisticsCopyWith<GroupStatistics> get copyWith => _$GroupStatisticsCopyWithImpl<GroupStatistics>(this as GroupStatistics, _$identity);

  /// Serializes this GroupStatistics to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GroupStatistics;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupStatistics&&(identical(other.totalUsers, _this.totalUsers) || other.totalUsers == _this.totalUsers)&&(identical(other.totalItems, _this.totalItems) || other.totalItems == _this.totalItems)&&(identical(other.totalLocations, _this.totalLocations) || other.totalLocations == _this.totalLocations)&&(identical(other.totalTags, _this.totalTags) || other.totalTags == _this.totalTags)&&(identical(other.totalItemPrice, _this.totalItemPrice) || other.totalItemPrice == _this.totalItemPrice)&&(identical(other.totalWithWarranty, _this.totalWithWarranty) || other.totalWithWarranty == _this.totalWithWarranty));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GroupStatistics;
  return Object.hash(runtimeType,_this.totalUsers,_this.totalItems,_this.totalLocations,_this.totalTags,_this.totalItemPrice,_this.totalWithWarranty);
}

@override
String toString() {
  final _this = this as GroupStatistics;
  return 'GroupStatistics(totalUsers: ${_this.totalUsers}, totalItems: ${_this.totalItems}, totalLocations: ${_this.totalLocations}, totalTags: ${_this.totalTags}, totalItemPrice: ${_this.totalItemPrice}, totalWithWarranty: ${_this.totalWithWarranty})';
}


}

/// @nodoc
abstract mixin class $GroupStatisticsCopyWith<$Res>  {
  factory $GroupStatisticsCopyWith(GroupStatistics value, $Res Function(GroupStatistics) _then) = _$GroupStatisticsCopyWithImpl;
@useResult
$Res call({
 int totalUsers, int totalItems, int totalLocations, int totalTags, num totalItemPrice, int totalWithWarranty
});




}
/// @nodoc
class _$GroupStatisticsCopyWithImpl<$Res>
    implements $GroupStatisticsCopyWith<$Res> {
  _$GroupStatisticsCopyWithImpl(this._self, this._then);

  final GroupStatistics _self;
  final $Res Function(GroupStatistics) _then;

/// Create a copy of GroupStatistics
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalUsers = null,Object? totalItems = null,Object? totalLocations = null,Object? totalTags = null,Object? totalItemPrice = null,Object? totalWithWarranty = null,}) {
  return _then(GroupStatistics(
totalUsers: null == totalUsers ? _self.totalUsers : totalUsers // ignore: cast_nullable_to_non_nullable
as int,totalItems: null == totalItems ? _self.totalItems : totalItems // ignore: cast_nullable_to_non_nullable
as int,totalLocations: null == totalLocations ? _self.totalLocations : totalLocations // ignore: cast_nullable_to_non_nullable
as int,totalTags: null == totalTags ? _self.totalTags : totalTags // ignore: cast_nullable_to_non_nullable
as int,totalItemPrice: null == totalItemPrice ? _self.totalItemPrice : totalItemPrice // ignore: cast_nullable_to_non_nullable
as num,totalWithWarranty: null == totalWithWarranty ? _self.totalWithWarranty : totalWithWarranty // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [GroupStatistics].
extension GroupStatisticsPatterns on GroupStatistics {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GroupStatistics value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GroupStatistics() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GroupStatistics value)  $default,){
final _that = this;
switch (_that) {
case _GroupStatistics():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GroupStatistics value)?  $default,){
final _that = this;
switch (_that) {
case _GroupStatistics() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int totalUsers,  int totalItems,  int totalLocations,  int totalTags,  num totalItemPrice,  int totalWithWarranty)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GroupStatistics() when $default != null:
return $default(_that.totalUsers,_that.totalItems,_that.totalLocations,_that.totalTags,_that.totalItemPrice,_that.totalWithWarranty);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int totalUsers,  int totalItems,  int totalLocations,  int totalTags,  num totalItemPrice,  int totalWithWarranty)  $default,) {final _that = this;
switch (_that) {
case _GroupStatistics():
return $default(_that.totalUsers,_that.totalItems,_that.totalLocations,_that.totalTags,_that.totalItemPrice,_that.totalWithWarranty);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int totalUsers,  int totalItems,  int totalLocations,  int totalTags,  num totalItemPrice,  int totalWithWarranty)?  $default,) {final _that = this;
switch (_that) {
case _GroupStatistics() when $default != null:
return $default(_that.totalUsers,_that.totalItems,_that.totalLocations,_that.totalTags,_that.totalItemPrice,_that.totalWithWarranty);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GroupStatistics implements GroupStatistics {
  const _GroupStatistics({required this.totalUsers, required this.totalItems, required this.totalLocations, required this.totalTags, required this.totalItemPrice, required this.totalWithWarranty});
  factory _GroupStatistics.fromJson(Map<String, dynamic> json) => _$GroupStatisticsFromJson(json);

@override final  int totalUsers;
@override final  int totalItems;
@override final  int totalLocations;
@override final  int totalTags;
@override final  num totalItemPrice;
@override final  int totalWithWarranty;

/// Create a copy of GroupStatistics
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GroupStatisticsCopyWith<_GroupStatistics> get copyWith => __$GroupStatisticsCopyWithImpl<_GroupStatistics>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GroupStatisticsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GroupStatistics&&(identical(other.totalUsers, totalUsers) || other.totalUsers == totalUsers)&&(identical(other.totalItems, totalItems) || other.totalItems == totalItems)&&(identical(other.totalLocations, totalLocations) || other.totalLocations == totalLocations)&&(identical(other.totalTags, totalTags) || other.totalTags == totalTags)&&(identical(other.totalItemPrice, totalItemPrice) || other.totalItemPrice == totalItemPrice)&&(identical(other.totalWithWarranty, totalWithWarranty) || other.totalWithWarranty == totalWithWarranty));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,totalUsers,totalItems,totalLocations,totalTags,totalItemPrice,totalWithWarranty);
}

@override
String toString() {
    return 'GroupStatistics(totalUsers: $totalUsers, totalItems: $totalItems, totalLocations: $totalLocations, totalTags: $totalTags, totalItemPrice: $totalItemPrice, totalWithWarranty: $totalWithWarranty)';
}


}

/// @nodoc
abstract mixin class _$GroupStatisticsCopyWith<$Res> implements $GroupStatisticsCopyWith<$Res> {
  factory _$GroupStatisticsCopyWith(_GroupStatistics value, $Res Function(_GroupStatistics) _then) = __$GroupStatisticsCopyWithImpl;
@override @useResult
$Res call({
 int totalUsers, int totalItems, int totalLocations, int totalTags, num totalItemPrice, int totalWithWarranty
});




}
/// @nodoc
class __$GroupStatisticsCopyWithImpl<$Res>
    implements _$GroupStatisticsCopyWith<$Res> {
  __$GroupStatisticsCopyWithImpl(this._self, this._then);

  final _GroupStatistics _self;
  final $Res Function(_GroupStatistics) _then;

/// Create a copy of GroupStatistics
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalUsers = null,Object? totalItems = null,Object? totalLocations = null,Object? totalTags = null,Object? totalItemPrice = null,Object? totalWithWarranty = null,}) {
  return _then(_GroupStatistics(
totalUsers: null == totalUsers ? _self.totalUsers : totalUsers // ignore: cast_nullable_to_non_nullable
as int,totalItems: null == totalItems ? _self.totalItems : totalItems // ignore: cast_nullable_to_non_nullable
as int,totalLocations: null == totalLocations ? _self.totalLocations : totalLocations // ignore: cast_nullable_to_non_nullable
as int,totalTags: null == totalTags ? _self.totalTags : totalTags // ignore: cast_nullable_to_non_nullable
as int,totalItemPrice: null == totalItemPrice ? _self.totalItemPrice : totalItemPrice // ignore: cast_nullable_to_non_nullable
as num,totalWithWarranty: null == totalWithWarranty ? _self.totalWithWarranty : totalWithWarranty // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$DashboardLocationSummary {

 String get id; String get name;
/// Create a copy of DashboardLocationSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardLocationSummaryCopyWith<DashboardLocationSummary> get copyWith => _$DashboardLocationSummaryCopyWithImpl<DashboardLocationSummary>(this as DashboardLocationSummary, _$identity);

  /// Serializes this DashboardLocationSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DashboardLocationSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardLocationSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DashboardLocationSummary;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as DashboardLocationSummary;
  return 'DashboardLocationSummary(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $DashboardLocationSummaryCopyWith<$Res>  {
  factory $DashboardLocationSummaryCopyWith(DashboardLocationSummary value, $Res Function(DashboardLocationSummary) _then) = _$DashboardLocationSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class _$DashboardLocationSummaryCopyWithImpl<$Res>
    implements $DashboardLocationSummaryCopyWith<$Res> {
  _$DashboardLocationSummaryCopyWithImpl(this._self, this._then);

  final DashboardLocationSummary _self;
  final $Res Function(DashboardLocationSummary) _then;

/// Create a copy of DashboardLocationSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(DashboardLocationSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [DashboardLocationSummary].
extension DashboardLocationSummaryPatterns on DashboardLocationSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardLocationSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardLocationSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardLocationSummary value)  $default,){
final _that = this;
switch (_that) {
case _DashboardLocationSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardLocationSummary value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardLocationSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardLocationSummary() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name)  $default,) {final _that = this;
switch (_that) {
case _DashboardLocationSummary():
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _DashboardLocationSummary() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DashboardLocationSummary implements DashboardLocationSummary {
  const _DashboardLocationSummary({required this.id, required this.name});
  factory _DashboardLocationSummary.fromJson(Map<String, dynamic> json) => _$DashboardLocationSummaryFromJson(json);

@override final  String id;
@override final  String name;

/// Create a copy of DashboardLocationSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardLocationSummaryCopyWith<_DashboardLocationSummary> get copyWith => __$DashboardLocationSummaryCopyWithImpl<_DashboardLocationSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DashboardLocationSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardLocationSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'DashboardLocationSummary(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$DashboardLocationSummaryCopyWith<$Res> implements $DashboardLocationSummaryCopyWith<$Res> {
  factory _$DashboardLocationSummaryCopyWith(_DashboardLocationSummary value, $Res Function(_DashboardLocationSummary) _then) = __$DashboardLocationSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class __$DashboardLocationSummaryCopyWithImpl<$Res>
    implements _$DashboardLocationSummaryCopyWith<$Res> {
  __$DashboardLocationSummaryCopyWithImpl(this._self, this._then);

  final _DashboardLocationSummary _self;
  final $Res Function(_DashboardLocationSummary) _then;

/// Create a copy of DashboardLocationSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_DashboardLocationSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$RecentDashboardItem {

 String get id; String get assetId; String get name; String? get description; int get quantity; num? get purchasePrice; num? get insuranceValue; DateTime get createdAt; DateTime get updatedAt; DashboardLocationSummary? get location; String? get thumbnailId; String? get imageId;
/// Create a copy of RecentDashboardItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecentDashboardItemCopyWith<RecentDashboardItem> get copyWith => _$RecentDashboardItemCopyWithImpl<RecentDashboardItem>(this as RecentDashboardItem, _$identity);

  /// Serializes this RecentDashboardItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecentDashboardItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecentDashboardItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.assetId, _this.assetId) || other.assetId == _this.assetId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.purchasePrice, _this.purchasePrice) || other.purchasePrice == _this.purchasePrice)&&(identical(other.insuranceValue, _this.insuranceValue) || other.insuranceValue == _this.insuranceValue)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.location, _this.location) || other.location == _this.location)&&(identical(other.thumbnailId, _this.thumbnailId) || other.thumbnailId == _this.thumbnailId)&&(identical(other.imageId, _this.imageId) || other.imageId == _this.imageId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecentDashboardItem;
  return Object.hash(runtimeType,_this.id,_this.assetId,_this.name,_this.description,_this.quantity,_this.purchasePrice,_this.insuranceValue,_this.createdAt,_this.updatedAt,_this.location,_this.thumbnailId,_this.imageId);
}

@override
String toString() {
  final _this = this as RecentDashboardItem;
  return 'RecentDashboardItem(id: ${_this.id}, assetId: ${_this.assetId}, name: ${_this.name}, description: ${_this.description}, quantity: ${_this.quantity}, purchasePrice: ${_this.purchasePrice}, insuranceValue: ${_this.insuranceValue}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, location: ${_this.location}, thumbnailId: ${_this.thumbnailId}, imageId: ${_this.imageId})';
}


}

/// @nodoc
abstract mixin class $RecentDashboardItemCopyWith<$Res>  {
  factory $RecentDashboardItemCopyWith(RecentDashboardItem value, $Res Function(RecentDashboardItem) _then) = _$RecentDashboardItemCopyWithImpl;
@useResult
$Res call({
 String id, String assetId, String name, String? description, int quantity, num? purchasePrice, num? insuranceValue, DateTime createdAt, DateTime updatedAt, DashboardLocationSummary? location, String? thumbnailId, String? imageId
});


$DashboardLocationSummaryCopyWith<$Res>? get location;

}
/// @nodoc
class _$RecentDashboardItemCopyWithImpl<$Res>
    implements $RecentDashboardItemCopyWith<$Res> {
  _$RecentDashboardItemCopyWithImpl(this._self, this._then);

  final RecentDashboardItem _self;
  final $Res Function(RecentDashboardItem) _then;

/// Create a copy of RecentDashboardItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? assetId = null,Object? name = null,Object? description = freezed,Object? quantity = null,Object? purchasePrice = freezed,Object? insuranceValue = freezed,Object? createdAt = null,Object? updatedAt = null,Object? location = freezed,Object? thumbnailId = freezed,Object? imageId = freezed,}) {
  return _then(RecentDashboardItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,assetId: null == assetId ? _self.assetId : assetId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,purchasePrice: freezed == purchasePrice ? _self.purchasePrice : purchasePrice // ignore: cast_nullable_to_non_nullable
as num?,insuranceValue: freezed == insuranceValue ? _self.insuranceValue : insuranceValue // ignore: cast_nullable_to_non_nullable
as num?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as DashboardLocationSummary?,thumbnailId: freezed == thumbnailId ? _self.thumbnailId : thumbnailId // ignore: cast_nullable_to_non_nullable
as String?,imageId: freezed == imageId ? _self.imageId : imageId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of RecentDashboardItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DashboardLocationSummaryCopyWith<$Res>? get location {
    if (_self.location == null) {
    return null;
  }

  return $DashboardLocationSummaryCopyWith<$Res>(_self.location!, (value) {
    return _then(_self.copyWith(location: value));
  });
}
}


/// Adds pattern-matching-related methods to [RecentDashboardItem].
extension RecentDashboardItemPatterns on RecentDashboardItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecentDashboardItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecentDashboardItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecentDashboardItem value)  $default,){
final _that = this;
switch (_that) {
case _RecentDashboardItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecentDashboardItem value)?  $default,){
final _that = this;
switch (_that) {
case _RecentDashboardItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String assetId,  String name,  String? description,  int quantity,  num? purchasePrice,  num? insuranceValue,  DateTime createdAt,  DateTime updatedAt,  DashboardLocationSummary? location,  String? thumbnailId,  String? imageId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecentDashboardItem() when $default != null:
return $default(_that.id,_that.assetId,_that.name,_that.description,_that.quantity,_that.purchasePrice,_that.insuranceValue,_that.createdAt,_that.updatedAt,_that.location,_that.thumbnailId,_that.imageId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String assetId,  String name,  String? description,  int quantity,  num? purchasePrice,  num? insuranceValue,  DateTime createdAt,  DateTime updatedAt,  DashboardLocationSummary? location,  String? thumbnailId,  String? imageId)  $default,) {final _that = this;
switch (_that) {
case _RecentDashboardItem():
return $default(_that.id,_that.assetId,_that.name,_that.description,_that.quantity,_that.purchasePrice,_that.insuranceValue,_that.createdAt,_that.updatedAt,_that.location,_that.thumbnailId,_that.imageId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String assetId,  String name,  String? description,  int quantity,  num? purchasePrice,  num? insuranceValue,  DateTime createdAt,  DateTime updatedAt,  DashboardLocationSummary? location,  String? thumbnailId,  String? imageId)?  $default,) {final _that = this;
switch (_that) {
case _RecentDashboardItem() when $default != null:
return $default(_that.id,_that.assetId,_that.name,_that.description,_that.quantity,_that.purchasePrice,_that.insuranceValue,_that.createdAt,_that.updatedAt,_that.location,_that.thumbnailId,_that.imageId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RecentDashboardItem implements RecentDashboardItem {
  const _RecentDashboardItem({required this.id, required this.assetId, required this.name, this.description, required this.quantity, this.purchasePrice, this.insuranceValue, required this.createdAt, required this.updatedAt, this.location, this.thumbnailId, this.imageId});
  factory _RecentDashboardItem.fromJson(Map<String, dynamic> json) => _$RecentDashboardItemFromJson(json);

@override final  String id;
@override final  String assetId;
@override final  String name;
@override final  String? description;
@override final  int quantity;
@override final  num? purchasePrice;
@override final  num? insuranceValue;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  DashboardLocationSummary? location;
@override final  String? thumbnailId;
@override final  String? imageId;

/// Create a copy of RecentDashboardItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecentDashboardItemCopyWith<_RecentDashboardItem> get copyWith => __$RecentDashboardItemCopyWithImpl<_RecentDashboardItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecentDashboardItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecentDashboardItem&&(identical(other.id, id) || other.id == id)&&(identical(other.assetId, assetId) || other.assetId == assetId)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.purchasePrice, purchasePrice) || other.purchasePrice == purchasePrice)&&(identical(other.insuranceValue, insuranceValue) || other.insuranceValue == insuranceValue)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.location, location) || other.location == location)&&(identical(other.thumbnailId, thumbnailId) || other.thumbnailId == thumbnailId)&&(identical(other.imageId, imageId) || other.imageId == imageId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,assetId,name,description,quantity,purchasePrice,insuranceValue,createdAt,updatedAt,location,thumbnailId,imageId);
}

@override
String toString() {
    return 'RecentDashboardItem(id: $id, assetId: $assetId, name: $name, description: $description, quantity: $quantity, purchasePrice: $purchasePrice, insuranceValue: $insuranceValue, createdAt: $createdAt, updatedAt: $updatedAt, location: $location, thumbnailId: $thumbnailId, imageId: $imageId)';
}


}

/// @nodoc
abstract mixin class _$RecentDashboardItemCopyWith<$Res> implements $RecentDashboardItemCopyWith<$Res> {
  factory _$RecentDashboardItemCopyWith(_RecentDashboardItem value, $Res Function(_RecentDashboardItem) _then) = __$RecentDashboardItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String assetId, String name, String? description, int quantity, num? purchasePrice, num? insuranceValue, DateTime createdAt, DateTime updatedAt, DashboardLocationSummary? location, String? thumbnailId, String? imageId
});


@override $DashboardLocationSummaryCopyWith<$Res>? get location;

}
/// @nodoc
class __$RecentDashboardItemCopyWithImpl<$Res>
    implements _$RecentDashboardItemCopyWith<$Res> {
  __$RecentDashboardItemCopyWithImpl(this._self, this._then);

  final _RecentDashboardItem _self;
  final $Res Function(_RecentDashboardItem) _then;

/// Create a copy of RecentDashboardItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? assetId = null,Object? name = null,Object? description = freezed,Object? quantity = null,Object? purchasePrice = freezed,Object? insuranceValue = freezed,Object? createdAt = null,Object? updatedAt = null,Object? location = freezed,Object? thumbnailId = freezed,Object? imageId = freezed,}) {
  return _then(_RecentDashboardItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,assetId: null == assetId ? _self.assetId : assetId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,purchasePrice: freezed == purchasePrice ? _self.purchasePrice : purchasePrice // ignore: cast_nullable_to_non_nullable
as num?,insuranceValue: freezed == insuranceValue ? _self.insuranceValue : insuranceValue // ignore: cast_nullable_to_non_nullable
as num?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as DashboardLocationSummary?,thumbnailId: freezed == thumbnailId ? _self.thumbnailId : thumbnailId // ignore: cast_nullable_to_non_nullable
as String?,imageId: freezed == imageId ? _self.imageId : imageId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of RecentDashboardItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DashboardLocationSummaryCopyWith<$Res>? get location {
    if (_self.location == null) {
    return null;
  }

  return $DashboardLocationSummaryCopyWith<$Res>(_self.location!, (value) {
    return _then(_self.copyWith(location: value));
  });
}
}


/// @nodoc
mixin _$RecentItemsPage {

 int get page; int get pageSize; int get total; List<RecentDashboardItem> get items;
/// Create a copy of RecentItemsPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecentItemsPageCopyWith<RecentItemsPage> get copyWith => _$RecentItemsPageCopyWithImpl<RecentItemsPage>(this as RecentItemsPage, _$identity);

  /// Serializes this RecentItemsPage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecentItemsPage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecentItemsPage&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.pageSize, _this.pageSize) || other.pageSize == _this.pageSize)&&(identical(other.total, _this.total) || other.total == _this.total)&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecentItemsPage;
  return Object.hash(runtimeType,_this.page,_this.pageSize,_this.total,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as RecentItemsPage;
  return 'RecentItemsPage(page: ${_this.page}, pageSize: ${_this.pageSize}, total: ${_this.total}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $RecentItemsPageCopyWith<$Res>  {
  factory $RecentItemsPageCopyWith(RecentItemsPage value, $Res Function(RecentItemsPage) _then) = _$RecentItemsPageCopyWithImpl;
@useResult
$Res call({
 int page, int pageSize, int total, List<RecentDashboardItem> items
});




}
/// @nodoc
class _$RecentItemsPageCopyWithImpl<$Res>
    implements $RecentItemsPageCopyWith<$Res> {
  _$RecentItemsPageCopyWithImpl(this._self, this._then);

  final RecentItemsPage _self;
  final $Res Function(RecentItemsPage) _then;

/// Create a copy of RecentItemsPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? page = null,Object? pageSize = null,Object? total = null,Object? items = null,}) {
  return _then(RecentItemsPage(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<RecentDashboardItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [RecentItemsPage].
extension RecentItemsPagePatterns on RecentItemsPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecentItemsPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecentItemsPage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecentItemsPage value)  $default,){
final _that = this;
switch (_that) {
case _RecentItemsPage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecentItemsPage value)?  $default,){
final _that = this;
switch (_that) {
case _RecentItemsPage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int page,  int pageSize,  int total,  List<RecentDashboardItem> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecentItemsPage() when $default != null:
return $default(_that.page,_that.pageSize,_that.total,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int page,  int pageSize,  int total,  List<RecentDashboardItem> items)  $default,) {final _that = this;
switch (_that) {
case _RecentItemsPage():
return $default(_that.page,_that.pageSize,_that.total,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int page,  int pageSize,  int total,  List<RecentDashboardItem> items)?  $default,) {final _that = this;
switch (_that) {
case _RecentItemsPage() when $default != null:
return $default(_that.page,_that.pageSize,_that.total,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RecentItemsPage implements RecentItemsPage {
  const _RecentItemsPage({required this.page, required this.pageSize, required this.total, required  List<RecentDashboardItem> items}): _items = items;
  factory _RecentItemsPage.fromJson(Map<String, dynamic> json) => _$RecentItemsPageFromJson(json);

@override final  int page;
@override final  int pageSize;
@override final  int total;
 final  List<RecentDashboardItem> _items;
@override List<RecentDashboardItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of RecentItemsPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecentItemsPageCopyWith<_RecentItemsPage> get copyWith => __$RecentItemsPageCopyWithImpl<_RecentItemsPage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecentItemsPageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecentItemsPage&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,page,pageSize,total,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'RecentItemsPage(page: $page, pageSize: $pageSize, total: $total, items: $items)';
}


}

/// @nodoc
abstract mixin class _$RecentItemsPageCopyWith<$Res> implements $RecentItemsPageCopyWith<$Res> {
  factory _$RecentItemsPageCopyWith(_RecentItemsPage value, $Res Function(_RecentItemsPage) _then) = __$RecentItemsPageCopyWithImpl;
@override @useResult
$Res call({
 int page, int pageSize, int total, List<RecentDashboardItem> items
});




}
/// @nodoc
class __$RecentItemsPageCopyWithImpl<$Res>
    implements _$RecentItemsPageCopyWith<$Res> {
  __$RecentItemsPageCopyWithImpl(this._self, this._then);

  final _RecentItemsPage _self;
  final $Res Function(_RecentItemsPage) _then;

/// Create a copy of RecentItemsPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? page = null,Object? pageSize = null,Object? total = null,Object? items = null,}) {
  return _then(_RecentItemsPage(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<RecentDashboardItem>,
  ));
}


}


/// @nodoc
mixin _$MaintenanceAlert {

 String get id; String get itemId; String get itemName; String get name;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? get scheduledDate;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? get completedDate; String? get description;@JsonKey(fromJson: _numFromJson) num get cost; int get recurringIntervalDays;
/// Create a copy of MaintenanceAlert
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MaintenanceAlertCopyWith<MaintenanceAlert> get copyWith => _$MaintenanceAlertCopyWithImpl<MaintenanceAlert>(this as MaintenanceAlert, _$identity);

  /// Serializes this MaintenanceAlert to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MaintenanceAlert;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MaintenanceAlert&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.itemName, _this.itemName) || other.itemName == _this.itemName)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.scheduledDate, _this.scheduledDate) || other.scheduledDate == _this.scheduledDate)&&(identical(other.completedDate, _this.completedDate) || other.completedDate == _this.completedDate)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.cost, _this.cost) || other.cost == _this.cost)&&(identical(other.recurringIntervalDays, _this.recurringIntervalDays) || other.recurringIntervalDays == _this.recurringIntervalDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MaintenanceAlert;
  return Object.hash(runtimeType,_this.id,_this.itemId,_this.itemName,_this.name,_this.scheduledDate,_this.completedDate,_this.description,_this.cost,_this.recurringIntervalDays);
}

@override
String toString() {
  final _this = this as MaintenanceAlert;
  return 'MaintenanceAlert(id: ${_this.id}, itemId: ${_this.itemId}, itemName: ${_this.itemName}, name: ${_this.name}, scheduledDate: ${_this.scheduledDate}, completedDate: ${_this.completedDate}, description: ${_this.description}, cost: ${_this.cost}, recurringIntervalDays: ${_this.recurringIntervalDays})';
}


}

/// @nodoc
abstract mixin class $MaintenanceAlertCopyWith<$Res>  {
  factory $MaintenanceAlertCopyWith(MaintenanceAlert value, $Res Function(MaintenanceAlert) _then) = _$MaintenanceAlertCopyWithImpl;
@useResult
$Res call({
 String id, String itemId, String itemName, String name,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? scheduledDate,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? completedDate, String? description,@JsonKey(fromJson: _numFromJson) num cost, int recurringIntervalDays
});




}
/// @nodoc
class _$MaintenanceAlertCopyWithImpl<$Res>
    implements $MaintenanceAlertCopyWith<$Res> {
  _$MaintenanceAlertCopyWithImpl(this._self, this._then);

  final MaintenanceAlert _self;
  final $Res Function(MaintenanceAlert) _then;

/// Create a copy of MaintenanceAlert
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? itemId = null,Object? itemName = null,Object? name = null,Object? scheduledDate = freezed,Object? completedDate = freezed,Object? description = freezed,Object? cost = null,Object? recurringIntervalDays = null,}) {
  return _then(MaintenanceAlert(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,scheduledDate: freezed == scheduledDate ? _self.scheduledDate : scheduledDate // ignore: cast_nullable_to_non_nullable
as DateTime?,completedDate: freezed == completedDate ? _self.completedDate : completedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as num,recurringIntervalDays: null == recurringIntervalDays ? _self.recurringIntervalDays : recurringIntervalDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MaintenanceAlert].
extension MaintenanceAlertPatterns on MaintenanceAlert {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MaintenanceAlert value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MaintenanceAlert() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MaintenanceAlert value)  $default,){
final _that = this;
switch (_that) {
case _MaintenanceAlert():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MaintenanceAlert value)?  $default,){
final _that = this;
switch (_that) {
case _MaintenanceAlert() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String itemId,  String itemName,  String name, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? scheduledDate, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? completedDate,  String? description, @JsonKey(fromJson: _numFromJson)  num cost,  int recurringIntervalDays)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MaintenanceAlert() when $default != null:
return $default(_that.id,_that.itemId,_that.itemName,_that.name,_that.scheduledDate,_that.completedDate,_that.description,_that.cost,_that.recurringIntervalDays);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String itemId,  String itemName,  String name, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? scheduledDate, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? completedDate,  String? description, @JsonKey(fromJson: _numFromJson)  num cost,  int recurringIntervalDays)  $default,) {final _that = this;
switch (_that) {
case _MaintenanceAlert():
return $default(_that.id,_that.itemId,_that.itemName,_that.name,_that.scheduledDate,_that.completedDate,_that.description,_that.cost,_that.recurringIntervalDays);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String itemId,  String itemName,  String name, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? scheduledDate, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? completedDate,  String? description, @JsonKey(fromJson: _numFromJson)  num cost,  int recurringIntervalDays)?  $default,) {final _that = this;
switch (_that) {
case _MaintenanceAlert() when $default != null:
return $default(_that.id,_that.itemId,_that.itemName,_that.name,_that.scheduledDate,_that.completedDate,_that.description,_that.cost,_that.recurringIntervalDays);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MaintenanceAlert implements MaintenanceAlert {
  const _MaintenanceAlert({required this.id, required this.itemId, required this.itemName, required this.name, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) required this.scheduledDate, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) this.completedDate, this.description, @JsonKey(fromJson: _numFromJson) this.cost = 0, this.recurringIntervalDays = 0});
  factory _MaintenanceAlert.fromJson(Map<String, dynamic> json) => _$MaintenanceAlertFromJson(json);

@override final  String id;
@override final  String itemId;
@override final  String itemName;
@override final  String name;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) final  DateTime? scheduledDate;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) final  DateTime? completedDate;
@override final  String? description;
@override@JsonKey(fromJson: _numFromJson) final  num cost;
@override@JsonKey() final  int recurringIntervalDays;

/// Create a copy of MaintenanceAlert
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MaintenanceAlertCopyWith<_MaintenanceAlert> get copyWith => __$MaintenanceAlertCopyWithImpl<_MaintenanceAlert>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MaintenanceAlertToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MaintenanceAlert&&(identical(other.id, id) || other.id == id)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.name, name) || other.name == name)&&(identical(other.scheduledDate, scheduledDate) || other.scheduledDate == scheduledDate)&&(identical(other.completedDate, completedDate) || other.completedDate == completedDate)&&(identical(other.description, description) || other.description == description)&&(identical(other.cost, cost) || other.cost == cost)&&(identical(other.recurringIntervalDays, recurringIntervalDays) || other.recurringIntervalDays == recurringIntervalDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,itemId,itemName,name,scheduledDate,completedDate,description,cost,recurringIntervalDays);
}

@override
String toString() {
    return 'MaintenanceAlert(id: $id, itemId: $itemId, itemName: $itemName, name: $name, scheduledDate: $scheduledDate, completedDate: $completedDate, description: $description, cost: $cost, recurringIntervalDays: $recurringIntervalDays)';
}


}

/// @nodoc
abstract mixin class _$MaintenanceAlertCopyWith<$Res> implements $MaintenanceAlertCopyWith<$Res> {
  factory _$MaintenanceAlertCopyWith(_MaintenanceAlert value, $Res Function(_MaintenanceAlert) _then) = __$MaintenanceAlertCopyWithImpl;
@override @useResult
$Res call({
 String id, String itemId, String itemName, String name,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? scheduledDate,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? completedDate, String? description,@JsonKey(fromJson: _numFromJson) num cost, int recurringIntervalDays
});




}
/// @nodoc
class __$MaintenanceAlertCopyWithImpl<$Res>
    implements _$MaintenanceAlertCopyWith<$Res> {
  __$MaintenanceAlertCopyWithImpl(this._self, this._then);

  final _MaintenanceAlert _self;
  final $Res Function(_MaintenanceAlert) _then;

/// Create a copy of MaintenanceAlert
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? itemId = null,Object? itemName = null,Object? name = null,Object? scheduledDate = freezed,Object? completedDate = freezed,Object? description = freezed,Object? cost = null,Object? recurringIntervalDays = null,}) {
  return _then(_MaintenanceAlert(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,scheduledDate: freezed == scheduledDate ? _self.scheduledDate : scheduledDate // ignore: cast_nullable_to_non_nullable
as DateTime?,completedDate: freezed == completedDate ? _self.completedDate : completedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as num,recurringIntervalDays: null == recurringIntervalDays ? _self.recurringIntervalDays : recurringIntervalDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
