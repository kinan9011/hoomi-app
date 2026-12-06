// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppNotification {

 String get id; String get title;@JsonKey(name: 'body') String get message;@JsonKey(name: 'read') bool get isRead; DateTime get createdAt; Map<String, dynamic> get payload;@JsonKey(name: 'eventTopic') String? get type;
/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppNotificationCopyWith<AppNotification> get copyWith => _$AppNotificationCopyWithImpl<AppNotification>(this as AppNotification, _$identity);

  /// Serializes this AppNotification to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AppNotification;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppNotification&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.isRead, _this.isRead) || other.isRead == _this.isRead)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&const DeepCollectionEquality().equals(other.payload, _this.payload)&&(identical(other.type, _this.type) || other.type == _this.type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AppNotification;
  return Object.hash(runtimeType,_this.id,_this.title,_this.message,_this.isRead,_this.createdAt,const DeepCollectionEquality().hash(_this.payload),_this.type);
}

@override
String toString() {
  final _this = this as AppNotification;
  return 'AppNotification(id: ${_this.id}, title: ${_this.title}, message: ${_this.message}, isRead: ${_this.isRead}, createdAt: ${_this.createdAt}, payload: ${_this.payload}, type: ${_this.type})';
}


}

/// @nodoc
abstract mixin class $AppNotificationCopyWith<$Res>  {
  factory $AppNotificationCopyWith(AppNotification value, $Res Function(AppNotification) _then) = _$AppNotificationCopyWithImpl;
@useResult
$Res call({
 String id, String title,@JsonKey(name: 'body') String message,@JsonKey(name: 'read') bool isRead, DateTime createdAt, Map<String, dynamic> payload,@JsonKey(name: 'eventTopic') String? type
});




}
/// @nodoc
class _$AppNotificationCopyWithImpl<$Res>
    implements $AppNotificationCopyWith<$Res> {
  _$AppNotificationCopyWithImpl(this._self, this._then);

  final AppNotification _self;
  final $Res Function(AppNotification) _then;

/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? message = null,Object? isRead = null,Object? createdAt = null,Object? payload = null,Object? type = freezed,}) {
  return _then(AppNotification(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AppNotification].
extension AppNotificationPatterns on AppNotification {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppNotification value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppNotification() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppNotification value)  $default,){
final _that = this;
switch (_that) {
case _AppNotification():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppNotification value)?  $default,){
final _that = this;
switch (_that) {
case _AppNotification() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title, @JsonKey(name: 'body')  String message, @JsonKey(name: 'read')  bool isRead,  DateTime createdAt,  Map<String, dynamic> payload, @JsonKey(name: 'eventTopic')  String? type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppNotification() when $default != null:
return $default(_that.id,_that.title,_that.message,_that.isRead,_that.createdAt,_that.payload,_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title, @JsonKey(name: 'body')  String message, @JsonKey(name: 'read')  bool isRead,  DateTime createdAt,  Map<String, dynamic> payload, @JsonKey(name: 'eventTopic')  String? type)  $default,) {final _that = this;
switch (_that) {
case _AppNotification():
return $default(_that.id,_that.title,_that.message,_that.isRead,_that.createdAt,_that.payload,_that.type);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title, @JsonKey(name: 'body')  String message, @JsonKey(name: 'read')  bool isRead,  DateTime createdAt,  Map<String, dynamic> payload, @JsonKey(name: 'eventTopic')  String? type)?  $default,) {final _that = this;
switch (_that) {
case _AppNotification() when $default != null:
return $default(_that.id,_that.title,_that.message,_that.isRead,_that.createdAt,_that.payload,_that.type);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppNotification implements AppNotification {
  const _AppNotification({required this.id, required this.title, @JsonKey(name: 'body') this.message = '', @JsonKey(name: 'read') this.isRead = false, required this.createdAt,  Map<String, dynamic> payload = const <String, dynamic>{}, @JsonKey(name: 'eventTopic') this.type}): _payload = payload;
  factory _AppNotification.fromJson(Map<String, dynamic> json) => _$AppNotificationFromJson(json);

@override final  String id;
@override final  String title;
@override@JsonKey(name: 'body') final  String message;
@override@JsonKey(name: 'read') final  bool isRead;
@override final  DateTime createdAt;
 final  Map<String, dynamic> _payload;
@override@JsonKey() Map<String, dynamic> get payload {
  if (_payload is EqualUnmodifiableMapView) return _payload;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_payload);
}

@override@JsonKey(name: 'eventTopic') final  String? type;

/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppNotificationCopyWith<_AppNotification> get copyWith => __$AppNotificationCopyWithImpl<_AppNotification>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppNotificationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppNotification&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.message, message) || other.message == message)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other.payload, _payload)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,message,isRead,createdAt,const DeepCollectionEquality().hash(_payload),type);
}

@override
String toString() {
    return 'AppNotification(id: $id, title: $title, message: $message, isRead: $isRead, createdAt: $createdAt, payload: $payload, type: $type)';
}


}

/// @nodoc
abstract mixin class _$AppNotificationCopyWith<$Res> implements $AppNotificationCopyWith<$Res> {
  factory _$AppNotificationCopyWith(_AppNotification value, $Res Function(_AppNotification) _then) = __$AppNotificationCopyWithImpl;
@override @useResult
$Res call({
 String id, String title,@JsonKey(name: 'body') String message,@JsonKey(name: 'read') bool isRead, DateTime createdAt, Map<String, dynamic> payload,@JsonKey(name: 'eventTopic') String? type
});




}
/// @nodoc
class __$AppNotificationCopyWithImpl<$Res>
    implements _$AppNotificationCopyWith<$Res> {
  __$AppNotificationCopyWithImpl(this._self, this._then);

  final _AppNotification _self;
  final $Res Function(_AppNotification) _then;

/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? message = null,Object? isRead = null,Object? createdAt = null,Object? payload = null,Object? type = freezed,}) {
  return _then(_AppNotification(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,payload: null == payload ? _self._payload : payload // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PaginatedNotifications {

 List<AppNotification> get items; int get total; int get page; int get pageSize;
/// Create a copy of PaginatedNotifications
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaginatedNotificationsCopyWith<PaginatedNotifications> get copyWith => _$PaginatedNotificationsCopyWithImpl<PaginatedNotifications>(this as PaginatedNotifications, _$identity);

  /// Serializes this PaginatedNotifications to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PaginatedNotifications;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaginatedNotifications&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.pageSize, _this.pageSize) || other.pageSize == _this.pageSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PaginatedNotifications;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.total,_this.page,_this.pageSize);
}

@override
String toString() {
  final _this = this as PaginatedNotifications;
  return 'PaginatedNotifications(items: ${_this.items}, total: ${_this.total}, page: ${_this.page}, pageSize: ${_this.pageSize})';
}


}

/// @nodoc
abstract mixin class $PaginatedNotificationsCopyWith<$Res>  {
  factory $PaginatedNotificationsCopyWith(PaginatedNotifications value, $Res Function(PaginatedNotifications) _then) = _$PaginatedNotificationsCopyWithImpl;
@useResult
$Res call({
 List<AppNotification> items, int total, int page, int pageSize
});




}
/// @nodoc
class _$PaginatedNotificationsCopyWithImpl<$Res>
    implements $PaginatedNotificationsCopyWith<$Res> {
  _$PaginatedNotificationsCopyWithImpl(this._self, this._then);

  final PaginatedNotifications _self;
  final $Res Function(PaginatedNotifications) _then;

/// Create a copy of PaginatedNotifications
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? total = null,Object? page = null,Object? pageSize = null,}) {
  return _then(PaginatedNotifications(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<AppNotification>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PaginatedNotifications].
extension PaginatedNotificationsPatterns on PaginatedNotifications {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaginatedNotifications value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaginatedNotifications() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaginatedNotifications value)  $default,){
final _that = this;
switch (_that) {
case _PaginatedNotifications():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaginatedNotifications value)?  $default,){
final _that = this;
switch (_that) {
case _PaginatedNotifications() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AppNotification> items,  int total,  int page,  int pageSize)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaginatedNotifications() when $default != null:
return $default(_that.items,_that.total,_that.page,_that.pageSize);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AppNotification> items,  int total,  int page,  int pageSize)  $default,) {final _that = this;
switch (_that) {
case _PaginatedNotifications():
return $default(_that.items,_that.total,_that.page,_that.pageSize);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AppNotification> items,  int total,  int page,  int pageSize)?  $default,) {final _that = this;
switch (_that) {
case _PaginatedNotifications() when $default != null:
return $default(_that.items,_that.total,_that.page,_that.pageSize);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PaginatedNotifications implements PaginatedNotifications {
  const _PaginatedNotifications({required  List<AppNotification> items, required this.total, this.page = 1, this.pageSize = 20}): _items = items;
  factory _PaginatedNotifications.fromJson(Map<String, dynamic> json) => _$PaginatedNotificationsFromJson(json);

 final  List<AppNotification> _items;
@override List<AppNotification> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int total;
@override@JsonKey() final  int page;
@override@JsonKey() final  int pageSize;

/// Create a copy of PaginatedNotifications
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaginatedNotificationsCopyWith<_PaginatedNotifications> get copyWith => __$PaginatedNotificationsCopyWithImpl<_PaginatedNotifications>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaginatedNotificationsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaginatedNotifications&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),total,page,pageSize);
}

@override
String toString() {
    return 'PaginatedNotifications(items: $items, total: $total, page: $page, pageSize: $pageSize)';
}


}

/// @nodoc
abstract mixin class _$PaginatedNotificationsCopyWith<$Res> implements $PaginatedNotificationsCopyWith<$Res> {
  factory _$PaginatedNotificationsCopyWith(_PaginatedNotifications value, $Res Function(_PaginatedNotifications) _then) = __$PaginatedNotificationsCopyWithImpl;
@override @useResult
$Res call({
 List<AppNotification> items, int total, int page, int pageSize
});




}
/// @nodoc
class __$PaginatedNotificationsCopyWithImpl<$Res>
    implements _$PaginatedNotificationsCopyWith<$Res> {
  __$PaginatedNotificationsCopyWithImpl(this._self, this._then);

  final _PaginatedNotifications _self;
  final $Res Function(_PaginatedNotifications) _then;

/// Create a copy of PaginatedNotifications
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? total = null,Object? page = null,Object? pageSize = null,}) {
  return _then(_PaginatedNotifications(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<AppNotification>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$NotificationPreference {

 String? get id; String get eventTopic; bool get enabled; bool get externalEnabled; bool get inAppEnabled;
/// Create a copy of NotificationPreference
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationPreferenceCopyWith<NotificationPreference> get copyWith => _$NotificationPreferenceCopyWithImpl<NotificationPreference>(this as NotificationPreference, _$identity);

  /// Serializes this NotificationPreference to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NotificationPreference;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationPreference&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.eventTopic, _this.eventTopic) || other.eventTopic == _this.eventTopic)&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.externalEnabled, _this.externalEnabled) || other.externalEnabled == _this.externalEnabled)&&(identical(other.inAppEnabled, _this.inAppEnabled) || other.inAppEnabled == _this.inAppEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NotificationPreference;
  return Object.hash(runtimeType,_this.id,_this.eventTopic,_this.enabled,_this.externalEnabled,_this.inAppEnabled);
}

@override
String toString() {
  final _this = this as NotificationPreference;
  return 'NotificationPreference(id: ${_this.id}, eventTopic: ${_this.eventTopic}, enabled: ${_this.enabled}, externalEnabled: ${_this.externalEnabled}, inAppEnabled: ${_this.inAppEnabled})';
}


}

/// @nodoc
abstract mixin class $NotificationPreferenceCopyWith<$Res>  {
  factory $NotificationPreferenceCopyWith(NotificationPreference value, $Res Function(NotificationPreference) _then) = _$NotificationPreferenceCopyWithImpl;
@useResult
$Res call({
 String? id, String eventTopic, bool enabled, bool externalEnabled, bool inAppEnabled
});




}
/// @nodoc
class _$NotificationPreferenceCopyWithImpl<$Res>
    implements $NotificationPreferenceCopyWith<$Res> {
  _$NotificationPreferenceCopyWithImpl(this._self, this._then);

  final NotificationPreference _self;
  final $Res Function(NotificationPreference) _then;

/// Create a copy of NotificationPreference
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? eventTopic = null,Object? enabled = null,Object? externalEnabled = null,Object? inAppEnabled = null,}) {
  return _then(NotificationPreference(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,eventTopic: null == eventTopic ? _self.eventTopic : eventTopic // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,externalEnabled: null == externalEnabled ? _self.externalEnabled : externalEnabled // ignore: cast_nullable_to_non_nullable
as bool,inAppEnabled: null == inAppEnabled ? _self.inAppEnabled : inAppEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationPreference].
extension NotificationPreferencePatterns on NotificationPreference {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationPreference value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationPreference() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationPreference value)  $default,){
final _that = this;
switch (_that) {
case _NotificationPreference():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationPreference value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationPreference() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String eventTopic,  bool enabled,  bool externalEnabled,  bool inAppEnabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationPreference() when $default != null:
return $default(_that.id,_that.eventTopic,_that.enabled,_that.externalEnabled,_that.inAppEnabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String eventTopic,  bool enabled,  bool externalEnabled,  bool inAppEnabled)  $default,) {final _that = this;
switch (_that) {
case _NotificationPreference():
return $default(_that.id,_that.eventTopic,_that.enabled,_that.externalEnabled,_that.inAppEnabled);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String eventTopic,  bool enabled,  bool externalEnabled,  bool inAppEnabled)?  $default,) {final _that = this;
switch (_that) {
case _NotificationPreference() when $default != null:
return $default(_that.id,_that.eventTopic,_that.enabled,_that.externalEnabled,_that.inAppEnabled);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotificationPreference implements NotificationPreference {
  const _NotificationPreference({this.id, required this.eventTopic, this.enabled = true, this.externalEnabled = true, this.inAppEnabled = true});
  factory _NotificationPreference.fromJson(Map<String, dynamic> json) => _$NotificationPreferenceFromJson(json);

@override final  String? id;
@override final  String eventTopic;
@override@JsonKey() final  bool enabled;
@override@JsonKey() final  bool externalEnabled;
@override@JsonKey() final  bool inAppEnabled;

/// Create a copy of NotificationPreference
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationPreferenceCopyWith<_NotificationPreference> get copyWith => __$NotificationPreferenceCopyWithImpl<_NotificationPreference>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationPreferenceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationPreference&&(identical(other.id, id) || other.id == id)&&(identical(other.eventTopic, eventTopic) || other.eventTopic == eventTopic)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.externalEnabled, externalEnabled) || other.externalEnabled == externalEnabled)&&(identical(other.inAppEnabled, inAppEnabled) || other.inAppEnabled == inAppEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,eventTopic,enabled,externalEnabled,inAppEnabled);
}

@override
String toString() {
    return 'NotificationPreference(id: $id, eventTopic: $eventTopic, enabled: $enabled, externalEnabled: $externalEnabled, inAppEnabled: $inAppEnabled)';
}


}

/// @nodoc
abstract mixin class _$NotificationPreferenceCopyWith<$Res> implements $NotificationPreferenceCopyWith<$Res> {
  factory _$NotificationPreferenceCopyWith(_NotificationPreference value, $Res Function(_NotificationPreference) _then) = __$NotificationPreferenceCopyWithImpl;
@override @useResult
$Res call({
 String? id, String eventTopic, bool enabled, bool externalEnabled, bool inAppEnabled
});




}
/// @nodoc
class __$NotificationPreferenceCopyWithImpl<$Res>
    implements _$NotificationPreferenceCopyWith<$Res> {
  __$NotificationPreferenceCopyWithImpl(this._self, this._then);

  final _NotificationPreference _self;
  final $Res Function(_NotificationPreference) _then;

/// Create a copy of NotificationPreference
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? eventTopic = null,Object? enabled = null,Object? externalEnabled = null,Object? inAppEnabled = null,}) {
  return _then(_NotificationPreference(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,eventTopic: null == eventTopic ? _self.eventTopic : eventTopic // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,externalEnabled: null == externalEnabled ? _self.externalEnabled : externalEnabled // ignore: cast_nullable_to_non_nullable
as bool,inAppEnabled: null == inAppEnabled ? _self.inAppEnabled : inAppEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$NotificationTrigger {

 String? get id; String get eventTopic; String get notifierId; bool get enabled;
/// Create a copy of NotificationTrigger
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationTriggerCopyWith<NotificationTrigger> get copyWith => _$NotificationTriggerCopyWithImpl<NotificationTrigger>(this as NotificationTrigger, _$identity);

  /// Serializes this NotificationTrigger to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NotificationTrigger;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationTrigger&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.eventTopic, _this.eventTopic) || other.eventTopic == _this.eventTopic)&&(identical(other.notifierId, _this.notifierId) || other.notifierId == _this.notifierId)&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NotificationTrigger;
  return Object.hash(runtimeType,_this.id,_this.eventTopic,_this.notifierId,_this.enabled);
}

@override
String toString() {
  final _this = this as NotificationTrigger;
  return 'NotificationTrigger(id: ${_this.id}, eventTopic: ${_this.eventTopic}, notifierId: ${_this.notifierId}, enabled: ${_this.enabled})';
}


}

/// @nodoc
abstract mixin class $NotificationTriggerCopyWith<$Res>  {
  factory $NotificationTriggerCopyWith(NotificationTrigger value, $Res Function(NotificationTrigger) _then) = _$NotificationTriggerCopyWithImpl;
@useResult
$Res call({
 String? id, String eventTopic, String notifierId, bool enabled
});




}
/// @nodoc
class _$NotificationTriggerCopyWithImpl<$Res>
    implements $NotificationTriggerCopyWith<$Res> {
  _$NotificationTriggerCopyWithImpl(this._self, this._then);

  final NotificationTrigger _self;
  final $Res Function(NotificationTrigger) _then;

/// Create a copy of NotificationTrigger
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? eventTopic = null,Object? notifierId = null,Object? enabled = null,}) {
  return _then(NotificationTrigger(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,eventTopic: null == eventTopic ? _self.eventTopic : eventTopic // ignore: cast_nullable_to_non_nullable
as String,notifierId: null == notifierId ? _self.notifierId : notifierId // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationTrigger].
extension NotificationTriggerPatterns on NotificationTrigger {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationTrigger value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationTrigger() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationTrigger value)  $default,){
final _that = this;
switch (_that) {
case _NotificationTrigger():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationTrigger value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationTrigger() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String eventTopic,  String notifierId,  bool enabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationTrigger() when $default != null:
return $default(_that.id,_that.eventTopic,_that.notifierId,_that.enabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String eventTopic,  String notifierId,  bool enabled)  $default,) {final _that = this;
switch (_that) {
case _NotificationTrigger():
return $default(_that.id,_that.eventTopic,_that.notifierId,_that.enabled);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String eventTopic,  String notifierId,  bool enabled)?  $default,) {final _that = this;
switch (_that) {
case _NotificationTrigger() when $default != null:
return $default(_that.id,_that.eventTopic,_that.notifierId,_that.enabled);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotificationTrigger implements NotificationTrigger {
  const _NotificationTrigger({this.id, required this.eventTopic, required this.notifierId, this.enabled = false});
  factory _NotificationTrigger.fromJson(Map<String, dynamic> json) => _$NotificationTriggerFromJson(json);

@override final  String? id;
@override final  String eventTopic;
@override final  String notifierId;
@override@JsonKey() final  bool enabled;

/// Create a copy of NotificationTrigger
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationTriggerCopyWith<_NotificationTrigger> get copyWith => __$NotificationTriggerCopyWithImpl<_NotificationTrigger>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationTriggerToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationTrigger&&(identical(other.id, id) || other.id == id)&&(identical(other.eventTopic, eventTopic) || other.eventTopic == eventTopic)&&(identical(other.notifierId, notifierId) || other.notifierId == notifierId)&&(identical(other.enabled, enabled) || other.enabled == enabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,eventTopic,notifierId,enabled);
}

@override
String toString() {
    return 'NotificationTrigger(id: $id, eventTopic: $eventTopic, notifierId: $notifierId, enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class _$NotificationTriggerCopyWith<$Res> implements $NotificationTriggerCopyWith<$Res> {
  factory _$NotificationTriggerCopyWith(_NotificationTrigger value, $Res Function(_NotificationTrigger) _then) = __$NotificationTriggerCopyWithImpl;
@override @useResult
$Res call({
 String? id, String eventTopic, String notifierId, bool enabled
});




}
/// @nodoc
class __$NotificationTriggerCopyWithImpl<$Res>
    implements _$NotificationTriggerCopyWith<$Res> {
  __$NotificationTriggerCopyWithImpl(this._self, this._then);

  final _NotificationTrigger _self;
  final $Res Function(_NotificationTrigger) _then;

/// Create a copy of NotificationTrigger
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? eventTopic = null,Object? notifierId = null,Object? enabled = null,}) {
  return _then(_NotificationTrigger(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,eventTopic: null == eventTopic ? _self.eventTopic : eventTopic // ignore: cast_nullable_to_non_nullable
as String,notifierId: null == notifierId ? _self.notifierId : notifierId // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$NotificationChannelSettings {

 bool get pushEnabled; bool get emailDigestEnabled; String? get quietHoursStart; String? get quietHoursEnd;/// IANA zone quiet hours are evaluated in (SN16); null means UTC.
 String? get timeZone;
/// Create a copy of NotificationChannelSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationChannelSettingsCopyWith<NotificationChannelSettings> get copyWith => _$NotificationChannelSettingsCopyWithImpl<NotificationChannelSettings>(this as NotificationChannelSettings, _$identity);

  /// Serializes this NotificationChannelSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NotificationChannelSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationChannelSettings&&(identical(other.pushEnabled, _this.pushEnabled) || other.pushEnabled == _this.pushEnabled)&&(identical(other.emailDigestEnabled, _this.emailDigestEnabled) || other.emailDigestEnabled == _this.emailDigestEnabled)&&(identical(other.quietHoursStart, _this.quietHoursStart) || other.quietHoursStart == _this.quietHoursStart)&&(identical(other.quietHoursEnd, _this.quietHoursEnd) || other.quietHoursEnd == _this.quietHoursEnd)&&(identical(other.timeZone, _this.timeZone) || other.timeZone == _this.timeZone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NotificationChannelSettings;
  return Object.hash(runtimeType,_this.pushEnabled,_this.emailDigestEnabled,_this.quietHoursStart,_this.quietHoursEnd,_this.timeZone);
}

@override
String toString() {
  final _this = this as NotificationChannelSettings;
  return 'NotificationChannelSettings(pushEnabled: ${_this.pushEnabled}, emailDigestEnabled: ${_this.emailDigestEnabled}, quietHoursStart: ${_this.quietHoursStart}, quietHoursEnd: ${_this.quietHoursEnd}, timeZone: ${_this.timeZone})';
}


}

/// @nodoc
abstract mixin class $NotificationChannelSettingsCopyWith<$Res>  {
  factory $NotificationChannelSettingsCopyWith(NotificationChannelSettings value, $Res Function(NotificationChannelSettings) _then) = _$NotificationChannelSettingsCopyWithImpl;
@useResult
$Res call({
 bool pushEnabled, bool emailDigestEnabled, String? quietHoursStart, String? quietHoursEnd, String? timeZone
});




}
/// @nodoc
class _$NotificationChannelSettingsCopyWithImpl<$Res>
    implements $NotificationChannelSettingsCopyWith<$Res> {
  _$NotificationChannelSettingsCopyWithImpl(this._self, this._then);

  final NotificationChannelSettings _self;
  final $Res Function(NotificationChannelSettings) _then;

/// Create a copy of NotificationChannelSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pushEnabled = null,Object? emailDigestEnabled = null,Object? quietHoursStart = freezed,Object? quietHoursEnd = freezed,Object? timeZone = freezed,}) {
  return _then(NotificationChannelSettings(
pushEnabled: null == pushEnabled ? _self.pushEnabled : pushEnabled // ignore: cast_nullable_to_non_nullable
as bool,emailDigestEnabled: null == emailDigestEnabled ? _self.emailDigestEnabled : emailDigestEnabled // ignore: cast_nullable_to_non_nullable
as bool,quietHoursStart: freezed == quietHoursStart ? _self.quietHoursStart : quietHoursStart // ignore: cast_nullable_to_non_nullable
as String?,quietHoursEnd: freezed == quietHoursEnd ? _self.quietHoursEnd : quietHoursEnd // ignore: cast_nullable_to_non_nullable
as String?,timeZone: freezed == timeZone ? _self.timeZone : timeZone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationChannelSettings].
extension NotificationChannelSettingsPatterns on NotificationChannelSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationChannelSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationChannelSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationChannelSettings value)  $default,){
final _that = this;
switch (_that) {
case _NotificationChannelSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationChannelSettings value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationChannelSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool pushEnabled,  bool emailDigestEnabled,  String? quietHoursStart,  String? quietHoursEnd,  String? timeZone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationChannelSettings() when $default != null:
return $default(_that.pushEnabled,_that.emailDigestEnabled,_that.quietHoursStart,_that.quietHoursEnd,_that.timeZone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool pushEnabled,  bool emailDigestEnabled,  String? quietHoursStart,  String? quietHoursEnd,  String? timeZone)  $default,) {final _that = this;
switch (_that) {
case _NotificationChannelSettings():
return $default(_that.pushEnabled,_that.emailDigestEnabled,_that.quietHoursStart,_that.quietHoursEnd,_that.timeZone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool pushEnabled,  bool emailDigestEnabled,  String? quietHoursStart,  String? quietHoursEnd,  String? timeZone)?  $default,) {final _that = this;
switch (_that) {
case _NotificationChannelSettings() when $default != null:
return $default(_that.pushEnabled,_that.emailDigestEnabled,_that.quietHoursStart,_that.quietHoursEnd,_that.timeZone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotificationChannelSettings implements NotificationChannelSettings {
  const _NotificationChannelSettings({this.pushEnabled = true, this.emailDigestEnabled = false, this.quietHoursStart, this.quietHoursEnd, this.timeZone});
  factory _NotificationChannelSettings.fromJson(Map<String, dynamic> json) => _$NotificationChannelSettingsFromJson(json);

@override@JsonKey() final  bool pushEnabled;
@override@JsonKey() final  bool emailDigestEnabled;
@override final  String? quietHoursStart;
@override final  String? quietHoursEnd;
/// IANA zone quiet hours are evaluated in (SN16); null means UTC.
@override final  String? timeZone;

/// Create a copy of NotificationChannelSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationChannelSettingsCopyWith<_NotificationChannelSettings> get copyWith => __$NotificationChannelSettingsCopyWithImpl<_NotificationChannelSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationChannelSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationChannelSettings&&(identical(other.pushEnabled, pushEnabled) || other.pushEnabled == pushEnabled)&&(identical(other.emailDigestEnabled, emailDigestEnabled) || other.emailDigestEnabled == emailDigestEnabled)&&(identical(other.quietHoursStart, quietHoursStart) || other.quietHoursStart == quietHoursStart)&&(identical(other.quietHoursEnd, quietHoursEnd) || other.quietHoursEnd == quietHoursEnd)&&(identical(other.timeZone, timeZone) || other.timeZone == timeZone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,pushEnabled,emailDigestEnabled,quietHoursStart,quietHoursEnd,timeZone);
}

@override
String toString() {
    return 'NotificationChannelSettings(pushEnabled: $pushEnabled, emailDigestEnabled: $emailDigestEnabled, quietHoursStart: $quietHoursStart, quietHoursEnd: $quietHoursEnd, timeZone: $timeZone)';
}


}

/// @nodoc
abstract mixin class _$NotificationChannelSettingsCopyWith<$Res> implements $NotificationChannelSettingsCopyWith<$Res> {
  factory _$NotificationChannelSettingsCopyWith(_NotificationChannelSettings value, $Res Function(_NotificationChannelSettings) _then) = __$NotificationChannelSettingsCopyWithImpl;
@override @useResult
$Res call({
 bool pushEnabled, bool emailDigestEnabled, String? quietHoursStart, String? quietHoursEnd, String? timeZone
});




}
/// @nodoc
class __$NotificationChannelSettingsCopyWithImpl<$Res>
    implements _$NotificationChannelSettingsCopyWith<$Res> {
  __$NotificationChannelSettingsCopyWithImpl(this._self, this._then);

  final _NotificationChannelSettings _self;
  final $Res Function(_NotificationChannelSettings) _then;

/// Create a copy of NotificationChannelSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pushEnabled = null,Object? emailDigestEnabled = null,Object? quietHoursStart = freezed,Object? quietHoursEnd = freezed,Object? timeZone = freezed,}) {
  return _then(_NotificationChannelSettings(
pushEnabled: null == pushEnabled ? _self.pushEnabled : pushEnabled // ignore: cast_nullable_to_non_nullable
as bool,emailDigestEnabled: null == emailDigestEnabled ? _self.emailDigestEnabled : emailDigestEnabled // ignore: cast_nullable_to_non_nullable
as bool,quietHoursStart: freezed == quietHoursStart ? _self.quietHoursStart : quietHoursStart // ignore: cast_nullable_to_non_nullable
as String?,quietHoursEnd: freezed == quietHoursEnd ? _self.quietHoursEnd : quietHoursEnd // ignore: cast_nullable_to_non_nullable
as String?,timeZone: freezed == timeZone ? _self.timeZone : timeZone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
