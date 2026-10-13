// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AppNotification _$AppNotificationFromJson(Map<String, dynamic> json) {
  return _AppNotification.fromJson(json);
}

/// @nodoc
mixin _$AppNotification {
  String get id => throw _privateConstructorUsedError;
  String get title =>
      throw _privateConstructorUsedError; // Backend UserNotificationOut uses `body` / `read`.
  @JsonKey(name: 'body')
  String get message => throw _privateConstructorUsedError;
  @JsonKey(name: 'read')
  bool get isRead => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  Map<String, dynamic> get payload => throw _privateConstructorUsedError;
  @JsonKey(name: 'eventTopic')
  String? get type => throw _privateConstructorUsedError;

  /// Serializes this AppNotification to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AppNotification
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AppNotificationCopyWith<AppNotification> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AppNotificationCopyWith<$Res> {
  factory $AppNotificationCopyWith(
    AppNotification value,
    $Res Function(AppNotification) then,
  ) = _$AppNotificationCopyWithImpl<$Res, AppNotification>;
  @useResult
  $Res call({
    String id,
    String title,
    @JsonKey(name: 'body') String message,
    @JsonKey(name: 'read') bool isRead,
    DateTime createdAt,
    Map<String, dynamic> payload,
    @JsonKey(name: 'eventTopic') String? type,
  });
}

/// @nodoc
class _$AppNotificationCopyWithImpl<$Res, $Val extends AppNotification>
    implements $AppNotificationCopyWith<$Res> {
  _$AppNotificationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AppNotification
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? message = null,
    Object? isRead = null,
    Object? createdAt = null,
    Object? payload = null,
    Object? type = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            isRead: null == isRead
                ? _value.isRead
                : isRead // ignore: cast_nullable_to_non_nullable
                      as bool,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            payload: null == payload
                ? _value.payload
                : payload // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
            type: freezed == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AppNotificationImplCopyWith<$Res>
    implements $AppNotificationCopyWith<$Res> {
  factory _$$AppNotificationImplCopyWith(
    _$AppNotificationImpl value,
    $Res Function(_$AppNotificationImpl) then,
  ) = __$$AppNotificationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String title,
    @JsonKey(name: 'body') String message,
    @JsonKey(name: 'read') bool isRead,
    DateTime createdAt,
    Map<String, dynamic> payload,
    @JsonKey(name: 'eventTopic') String? type,
  });
}

/// @nodoc
class __$$AppNotificationImplCopyWithImpl<$Res>
    extends _$AppNotificationCopyWithImpl<$Res, _$AppNotificationImpl>
    implements _$$AppNotificationImplCopyWith<$Res> {
  __$$AppNotificationImplCopyWithImpl(
    _$AppNotificationImpl _value,
    $Res Function(_$AppNotificationImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AppNotification
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? message = null,
    Object? isRead = null,
    Object? createdAt = null,
    Object? payload = null,
    Object? type = freezed,
  }) {
    return _then(
      _$AppNotificationImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        isRead: null == isRead
            ? _value.isRead
            : isRead // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        payload: null == payload
            ? _value._payload
            : payload // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
        type: freezed == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AppNotificationImpl implements _AppNotification {
  const _$AppNotificationImpl({
    required this.id,
    required this.title,
    @JsonKey(name: 'body') this.message = '',
    @JsonKey(name: 'read') this.isRead = false,
    required this.createdAt,
    final Map<String, dynamic> payload = const <String, dynamic>{},
    @JsonKey(name: 'eventTopic') this.type,
  }) : _payload = payload;

  factory _$AppNotificationImpl.fromJson(Map<String, dynamic> json) =>
      _$$AppNotificationImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  // Backend UserNotificationOut uses `body` / `read`.
  @override
  @JsonKey(name: 'body')
  final String message;
  @override
  @JsonKey(name: 'read')
  final bool isRead;
  @override
  final DateTime createdAt;
  final Map<String, dynamic> _payload;
  @override
  @JsonKey()
  Map<String, dynamic> get payload {
    if (_payload is EqualUnmodifiableMapView) return _payload;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_payload);
  }

  @override
  @JsonKey(name: 'eventTopic')
  final String? type;

  @override
  String toString() {
    return 'AppNotification(id: $id, title: $title, message: $message, isRead: $isRead, createdAt: $createdAt, payload: $payload, type: $type)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AppNotificationImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.isRead, isRead) || other.isRead == isRead) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            const DeepCollectionEquality().equals(other._payload, _payload) &&
            (identical(other.type, type) || other.type == type));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    title,
    message,
    isRead,
    createdAt,
    const DeepCollectionEquality().hash(_payload),
    type,
  );

  /// Create a copy of AppNotification
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AppNotificationImplCopyWith<_$AppNotificationImpl> get copyWith =>
      __$$AppNotificationImplCopyWithImpl<_$AppNotificationImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AppNotificationImplToJson(this);
  }
}

abstract class _AppNotification implements AppNotification {
  const factory _AppNotification({
    required final String id,
    required final String title,
    @JsonKey(name: 'body') final String message,
    @JsonKey(name: 'read') final bool isRead,
    required final DateTime createdAt,
    final Map<String, dynamic> payload,
    @JsonKey(name: 'eventTopic') final String? type,
  }) = _$AppNotificationImpl;

  factory _AppNotification.fromJson(Map<String, dynamic> json) =
      _$AppNotificationImpl.fromJson;

  @override
  String get id;
  @override
  String get title; // Backend UserNotificationOut uses `body` / `read`.
  @override
  @JsonKey(name: 'body')
  String get message;
  @override
  @JsonKey(name: 'read')
  bool get isRead;
  @override
  DateTime get createdAt;
  @override
  Map<String, dynamic> get payload;
  @override
  @JsonKey(name: 'eventTopic')
  String? get type;

  /// Create a copy of AppNotification
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AppNotificationImplCopyWith<_$AppNotificationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PaginatedNotifications _$PaginatedNotificationsFromJson(
  Map<String, dynamic> json,
) {
  return _PaginatedNotifications.fromJson(json);
}

/// @nodoc
mixin _$PaginatedNotifications {
  List<AppNotification> get items => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  int get page => throw _privateConstructorUsedError;
  int get pageSize => throw _privateConstructorUsedError;

  /// Serializes this PaginatedNotifications to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PaginatedNotifications
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaginatedNotificationsCopyWith<PaginatedNotifications> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaginatedNotificationsCopyWith<$Res> {
  factory $PaginatedNotificationsCopyWith(
    PaginatedNotifications value,
    $Res Function(PaginatedNotifications) then,
  ) = _$PaginatedNotificationsCopyWithImpl<$Res, PaginatedNotifications>;
  @useResult
  $Res call({List<AppNotification> items, int total, int page, int pageSize});
}

/// @nodoc
class _$PaginatedNotificationsCopyWithImpl<
  $Res,
  $Val extends PaginatedNotifications
>
    implements $PaginatedNotificationsCopyWith<$Res> {
  _$PaginatedNotificationsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PaginatedNotifications
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? total = null,
    Object? page = null,
    Object? pageSize = null,
  }) {
    return _then(
      _value.copyWith(
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<AppNotification>,
            total: null == total
                ? _value.total
                : total // ignore: cast_nullable_to_non_nullable
                      as int,
            page: null == page
                ? _value.page
                : page // ignore: cast_nullable_to_non_nullable
                      as int,
            pageSize: null == pageSize
                ? _value.pageSize
                : pageSize // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PaginatedNotificationsImplCopyWith<$Res>
    implements $PaginatedNotificationsCopyWith<$Res> {
  factory _$$PaginatedNotificationsImplCopyWith(
    _$PaginatedNotificationsImpl value,
    $Res Function(_$PaginatedNotificationsImpl) then,
  ) = __$$PaginatedNotificationsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<AppNotification> items, int total, int page, int pageSize});
}

/// @nodoc
class __$$PaginatedNotificationsImplCopyWithImpl<$Res>
    extends
        _$PaginatedNotificationsCopyWithImpl<$Res, _$PaginatedNotificationsImpl>
    implements _$$PaginatedNotificationsImplCopyWith<$Res> {
  __$$PaginatedNotificationsImplCopyWithImpl(
    _$PaginatedNotificationsImpl _value,
    $Res Function(_$PaginatedNotificationsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PaginatedNotifications
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? total = null,
    Object? page = null,
    Object? pageSize = null,
  }) {
    return _then(
      _$PaginatedNotificationsImpl(
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<AppNotification>,
        total: null == total
            ? _value.total
            : total // ignore: cast_nullable_to_non_nullable
                  as int,
        page: null == page
            ? _value.page
            : page // ignore: cast_nullable_to_non_nullable
                  as int,
        pageSize: null == pageSize
            ? _value.pageSize
            : pageSize // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PaginatedNotificationsImpl implements _PaginatedNotifications {
  const _$PaginatedNotificationsImpl({
    required final List<AppNotification> items,
    required this.total,
    this.page = 1,
    this.pageSize = 20,
  }) : _items = items;

  factory _$PaginatedNotificationsImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaginatedNotificationsImplFromJson(json);

  final List<AppNotification> _items;
  @override
  List<AppNotification> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final int total;
  @override
  @JsonKey()
  final int page;
  @override
  @JsonKey()
  final int pageSize;

  @override
  String toString() {
    return 'PaginatedNotifications(items: $items, total: $total, page: $page, pageSize: $pageSize)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaginatedNotificationsImpl &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_items),
    total,
    page,
    pageSize,
  );

  /// Create a copy of PaginatedNotifications
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaginatedNotificationsImplCopyWith<_$PaginatedNotificationsImpl>
  get copyWith =>
      __$$PaginatedNotificationsImplCopyWithImpl<_$PaginatedNotificationsImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PaginatedNotificationsImplToJson(this);
  }
}

abstract class _PaginatedNotifications implements PaginatedNotifications {
  const factory _PaginatedNotifications({
    required final List<AppNotification> items,
    required final int total,
    final int page,
    final int pageSize,
  }) = _$PaginatedNotificationsImpl;

  factory _PaginatedNotifications.fromJson(Map<String, dynamic> json) =
      _$PaginatedNotificationsImpl.fromJson;

  @override
  List<AppNotification> get items;
  @override
  int get total;
  @override
  int get page;
  @override
  int get pageSize;

  /// Create a copy of PaginatedNotifications
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaginatedNotificationsImplCopyWith<_$PaginatedNotificationsImpl>
  get copyWith => throw _privateConstructorUsedError;
}

NotificationPreference _$NotificationPreferenceFromJson(
  Map<String, dynamic> json,
) {
  return _NotificationPreference.fromJson(json);
}

/// @nodoc
mixin _$NotificationPreference {
  String? get id => throw _privateConstructorUsedError;
  String get eventTopic => throw _privateConstructorUsedError;
  bool get enabled => throw _privateConstructorUsedError;
  bool get externalEnabled => throw _privateConstructorUsedError;
  bool get inAppEnabled => throw _privateConstructorUsedError;

  /// Serializes this NotificationPreference to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NotificationPreference
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NotificationPreferenceCopyWith<NotificationPreference> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NotificationPreferenceCopyWith<$Res> {
  factory $NotificationPreferenceCopyWith(
    NotificationPreference value,
    $Res Function(NotificationPreference) then,
  ) = _$NotificationPreferenceCopyWithImpl<$Res, NotificationPreference>;
  @useResult
  $Res call({
    String? id,
    String eventTopic,
    bool enabled,
    bool externalEnabled,
    bool inAppEnabled,
  });
}

/// @nodoc
class _$NotificationPreferenceCopyWithImpl<
  $Res,
  $Val extends NotificationPreference
>
    implements $NotificationPreferenceCopyWith<$Res> {
  _$NotificationPreferenceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NotificationPreference
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? eventTopic = null,
    Object? enabled = null,
    Object? externalEnabled = null,
    Object? inAppEnabled = null,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String?,
            eventTopic: null == eventTopic
                ? _value.eventTopic
                : eventTopic // ignore: cast_nullable_to_non_nullable
                      as String,
            enabled: null == enabled
                ? _value.enabled
                : enabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            externalEnabled: null == externalEnabled
                ? _value.externalEnabled
                : externalEnabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            inAppEnabled: null == inAppEnabled
                ? _value.inAppEnabled
                : inAppEnabled // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$NotificationPreferenceImplCopyWith<$Res>
    implements $NotificationPreferenceCopyWith<$Res> {
  factory _$$NotificationPreferenceImplCopyWith(
    _$NotificationPreferenceImpl value,
    $Res Function(_$NotificationPreferenceImpl) then,
  ) = __$$NotificationPreferenceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? id,
    String eventTopic,
    bool enabled,
    bool externalEnabled,
    bool inAppEnabled,
  });
}

/// @nodoc
class __$$NotificationPreferenceImplCopyWithImpl<$Res>
    extends
        _$NotificationPreferenceCopyWithImpl<$Res, _$NotificationPreferenceImpl>
    implements _$$NotificationPreferenceImplCopyWith<$Res> {
  __$$NotificationPreferenceImplCopyWithImpl(
    _$NotificationPreferenceImpl _value,
    $Res Function(_$NotificationPreferenceImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NotificationPreference
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? eventTopic = null,
    Object? enabled = null,
    Object? externalEnabled = null,
    Object? inAppEnabled = null,
  }) {
    return _then(
      _$NotificationPreferenceImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        eventTopic: null == eventTopic
            ? _value.eventTopic
            : eventTopic // ignore: cast_nullable_to_non_nullable
                  as String,
        enabled: null == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        externalEnabled: null == externalEnabled
            ? _value.externalEnabled
            : externalEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        inAppEnabled: null == inAppEnabled
            ? _value.inAppEnabled
            : inAppEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$NotificationPreferenceImpl implements _NotificationPreference {
  const _$NotificationPreferenceImpl({
    this.id,
    required this.eventTopic,
    this.enabled = true,
    this.externalEnabled = true,
    this.inAppEnabled = true,
  });

  factory _$NotificationPreferenceImpl.fromJson(Map<String, dynamic> json) =>
      _$$NotificationPreferenceImplFromJson(json);

  @override
  final String? id;
  @override
  final String eventTopic;
  @override
  @JsonKey()
  final bool enabled;
  @override
  @JsonKey()
  final bool externalEnabled;
  @override
  @JsonKey()
  final bool inAppEnabled;

  @override
  String toString() {
    return 'NotificationPreference(id: $id, eventTopic: $eventTopic, enabled: $enabled, externalEnabled: $externalEnabled, inAppEnabled: $inAppEnabled)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NotificationPreferenceImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.eventTopic, eventTopic) ||
                other.eventTopic == eventTopic) &&
            (identical(other.enabled, enabled) || other.enabled == enabled) &&
            (identical(other.externalEnabled, externalEnabled) ||
                other.externalEnabled == externalEnabled) &&
            (identical(other.inAppEnabled, inAppEnabled) ||
                other.inAppEnabled == inAppEnabled));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    eventTopic,
    enabled,
    externalEnabled,
    inAppEnabled,
  );

  /// Create a copy of NotificationPreference
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NotificationPreferenceImplCopyWith<_$NotificationPreferenceImpl>
  get copyWith =>
      __$$NotificationPreferenceImplCopyWithImpl<_$NotificationPreferenceImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$NotificationPreferenceImplToJson(this);
  }
}

abstract class _NotificationPreference implements NotificationPreference {
  const factory _NotificationPreference({
    final String? id,
    required final String eventTopic,
    final bool enabled,
    final bool externalEnabled,
    final bool inAppEnabled,
  }) = _$NotificationPreferenceImpl;

  factory _NotificationPreference.fromJson(Map<String, dynamic> json) =
      _$NotificationPreferenceImpl.fromJson;

  @override
  String? get id;
  @override
  String get eventTopic;
  @override
  bool get enabled;
  @override
  bool get externalEnabled;
  @override
  bool get inAppEnabled;

  /// Create a copy of NotificationPreference
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NotificationPreferenceImplCopyWith<_$NotificationPreferenceImpl>
  get copyWith => throw _privateConstructorUsedError;
}

NotificationTrigger _$NotificationTriggerFromJson(Map<String, dynamic> json) {
  return _NotificationTrigger.fromJson(json);
}

/// @nodoc
mixin _$NotificationTrigger {
  String? get id => throw _privateConstructorUsedError;
  String get eventTopic => throw _privateConstructorUsedError;
  String get notifierId => throw _privateConstructorUsedError;
  bool get enabled => throw _privateConstructorUsedError;

  /// Serializes this NotificationTrigger to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NotificationTrigger
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NotificationTriggerCopyWith<NotificationTrigger> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NotificationTriggerCopyWith<$Res> {
  factory $NotificationTriggerCopyWith(
    NotificationTrigger value,
    $Res Function(NotificationTrigger) then,
  ) = _$NotificationTriggerCopyWithImpl<$Res, NotificationTrigger>;
  @useResult
  $Res call({String? id, String eventTopic, String notifierId, bool enabled});
}

/// @nodoc
class _$NotificationTriggerCopyWithImpl<$Res, $Val extends NotificationTrigger>
    implements $NotificationTriggerCopyWith<$Res> {
  _$NotificationTriggerCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NotificationTrigger
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? eventTopic = null,
    Object? notifierId = null,
    Object? enabled = null,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String?,
            eventTopic: null == eventTopic
                ? _value.eventTopic
                : eventTopic // ignore: cast_nullable_to_non_nullable
                      as String,
            notifierId: null == notifierId
                ? _value.notifierId
                : notifierId // ignore: cast_nullable_to_non_nullable
                      as String,
            enabled: null == enabled
                ? _value.enabled
                : enabled // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$NotificationTriggerImplCopyWith<$Res>
    implements $NotificationTriggerCopyWith<$Res> {
  factory _$$NotificationTriggerImplCopyWith(
    _$NotificationTriggerImpl value,
    $Res Function(_$NotificationTriggerImpl) then,
  ) = __$$NotificationTriggerImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? id, String eventTopic, String notifierId, bool enabled});
}

/// @nodoc
class __$$NotificationTriggerImplCopyWithImpl<$Res>
    extends _$NotificationTriggerCopyWithImpl<$Res, _$NotificationTriggerImpl>
    implements _$$NotificationTriggerImplCopyWith<$Res> {
  __$$NotificationTriggerImplCopyWithImpl(
    _$NotificationTriggerImpl _value,
    $Res Function(_$NotificationTriggerImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NotificationTrigger
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? eventTopic = null,
    Object? notifierId = null,
    Object? enabled = null,
  }) {
    return _then(
      _$NotificationTriggerImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        eventTopic: null == eventTopic
            ? _value.eventTopic
            : eventTopic // ignore: cast_nullable_to_non_nullable
                  as String,
        notifierId: null == notifierId
            ? _value.notifierId
            : notifierId // ignore: cast_nullable_to_non_nullable
                  as String,
        enabled: null == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$NotificationTriggerImpl implements _NotificationTrigger {
  const _$NotificationTriggerImpl({
    this.id,
    required this.eventTopic,
    required this.notifierId,
    this.enabled = false,
  });

  factory _$NotificationTriggerImpl.fromJson(Map<String, dynamic> json) =>
      _$$NotificationTriggerImplFromJson(json);

  @override
  final String? id;
  @override
  final String eventTopic;
  @override
  final String notifierId;
  @override
  @JsonKey()
  final bool enabled;

  @override
  String toString() {
    return 'NotificationTrigger(id: $id, eventTopic: $eventTopic, notifierId: $notifierId, enabled: $enabled)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NotificationTriggerImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.eventTopic, eventTopic) ||
                other.eventTopic == eventTopic) &&
            (identical(other.notifierId, notifierId) ||
                other.notifierId == notifierId) &&
            (identical(other.enabled, enabled) || other.enabled == enabled));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, eventTopic, notifierId, enabled);

  /// Create a copy of NotificationTrigger
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NotificationTriggerImplCopyWith<_$NotificationTriggerImpl> get copyWith =>
      __$$NotificationTriggerImplCopyWithImpl<_$NotificationTriggerImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$NotificationTriggerImplToJson(this);
  }
}

abstract class _NotificationTrigger implements NotificationTrigger {
  const factory _NotificationTrigger({
    final String? id,
    required final String eventTopic,
    required final String notifierId,
    final bool enabled,
  }) = _$NotificationTriggerImpl;

  factory _NotificationTrigger.fromJson(Map<String, dynamic> json) =
      _$NotificationTriggerImpl.fromJson;

  @override
  String? get id;
  @override
  String get eventTopic;
  @override
  String get notifierId;
  @override
  bool get enabled;

  /// Create a copy of NotificationTrigger
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NotificationTriggerImplCopyWith<_$NotificationTriggerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

NotificationChannelSettings _$NotificationChannelSettingsFromJson(
  Map<String, dynamic> json,
) {
  return _NotificationChannelSettings.fromJson(json);
}

/// @nodoc
mixin _$NotificationChannelSettings {
  bool get pushEnabled => throw _privateConstructorUsedError;
  bool get emailDigestEnabled => throw _privateConstructorUsedError;
  String? get quietHoursStart =>
      throw _privateConstructorUsedError; // HH:MM format, nullable
  String? get quietHoursEnd =>
      throw _privateConstructorUsedError; // HH:MM format, nullable
  /// IANA zone quiet hours are evaluated in (SN16); null means UTC.
  String? get timeZone => throw _privateConstructorUsedError;

  /// Serializes this NotificationChannelSettings to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NotificationChannelSettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NotificationChannelSettingsCopyWith<NotificationChannelSettings>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NotificationChannelSettingsCopyWith<$Res> {
  factory $NotificationChannelSettingsCopyWith(
    NotificationChannelSettings value,
    $Res Function(NotificationChannelSettings) then,
  ) =
      _$NotificationChannelSettingsCopyWithImpl<
        $Res,
        NotificationChannelSettings
      >;
  @useResult
  $Res call({
    bool pushEnabled,
    bool emailDigestEnabled,
    String? quietHoursStart,
    String? quietHoursEnd,
    String? timeZone,
  });
}

/// @nodoc
class _$NotificationChannelSettingsCopyWithImpl<
  $Res,
  $Val extends NotificationChannelSettings
>
    implements $NotificationChannelSettingsCopyWith<$Res> {
  _$NotificationChannelSettingsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NotificationChannelSettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pushEnabled = null,
    Object? emailDigestEnabled = null,
    Object? quietHoursStart = freezed,
    Object? quietHoursEnd = freezed,
    Object? timeZone = freezed,
  }) {
    return _then(
      _value.copyWith(
            pushEnabled: null == pushEnabled
                ? _value.pushEnabled
                : pushEnabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            emailDigestEnabled: null == emailDigestEnabled
                ? _value.emailDigestEnabled
                : emailDigestEnabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            quietHoursStart: freezed == quietHoursStart
                ? _value.quietHoursStart
                : quietHoursStart // ignore: cast_nullable_to_non_nullable
                      as String?,
            quietHoursEnd: freezed == quietHoursEnd
                ? _value.quietHoursEnd
                : quietHoursEnd // ignore: cast_nullable_to_non_nullable
                      as String?,
            timeZone: freezed == timeZone
                ? _value.timeZone
                : timeZone // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$NotificationChannelSettingsImplCopyWith<$Res>
    implements $NotificationChannelSettingsCopyWith<$Res> {
  factory _$$NotificationChannelSettingsImplCopyWith(
    _$NotificationChannelSettingsImpl value,
    $Res Function(_$NotificationChannelSettingsImpl) then,
  ) = __$$NotificationChannelSettingsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool pushEnabled,
    bool emailDigestEnabled,
    String? quietHoursStart,
    String? quietHoursEnd,
    String? timeZone,
  });
}

/// @nodoc
class __$$NotificationChannelSettingsImplCopyWithImpl<$Res>
    extends
        _$NotificationChannelSettingsCopyWithImpl<
          $Res,
          _$NotificationChannelSettingsImpl
        >
    implements _$$NotificationChannelSettingsImplCopyWith<$Res> {
  __$$NotificationChannelSettingsImplCopyWithImpl(
    _$NotificationChannelSettingsImpl _value,
    $Res Function(_$NotificationChannelSettingsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NotificationChannelSettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pushEnabled = null,
    Object? emailDigestEnabled = null,
    Object? quietHoursStart = freezed,
    Object? quietHoursEnd = freezed,
    Object? timeZone = freezed,
  }) {
    return _then(
      _$NotificationChannelSettingsImpl(
        pushEnabled: null == pushEnabled
            ? _value.pushEnabled
            : pushEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        emailDigestEnabled: null == emailDigestEnabled
            ? _value.emailDigestEnabled
            : emailDigestEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        quietHoursStart: freezed == quietHoursStart
            ? _value.quietHoursStart
            : quietHoursStart // ignore: cast_nullable_to_non_nullable
                  as String?,
        quietHoursEnd: freezed == quietHoursEnd
            ? _value.quietHoursEnd
            : quietHoursEnd // ignore: cast_nullable_to_non_nullable
                  as String?,
        timeZone: freezed == timeZone
            ? _value.timeZone
            : timeZone // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$NotificationChannelSettingsImpl
    implements _NotificationChannelSettings {
  const _$NotificationChannelSettingsImpl({
    this.pushEnabled = true,
    this.emailDigestEnabled = false,
    this.quietHoursStart,
    this.quietHoursEnd,
    this.timeZone,
  });

  factory _$NotificationChannelSettingsImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$NotificationChannelSettingsImplFromJson(json);

  @override
  @JsonKey()
  final bool pushEnabled;
  @override
  @JsonKey()
  final bool emailDigestEnabled;
  @override
  final String? quietHoursStart;
  // HH:MM format, nullable
  @override
  final String? quietHoursEnd;
  // HH:MM format, nullable
  /// IANA zone quiet hours are evaluated in (SN16); null means UTC.
  @override
  final String? timeZone;

  @override
  String toString() {
    return 'NotificationChannelSettings(pushEnabled: $pushEnabled, emailDigestEnabled: $emailDigestEnabled, quietHoursStart: $quietHoursStart, quietHoursEnd: $quietHoursEnd, timeZone: $timeZone)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NotificationChannelSettingsImpl &&
            (identical(other.pushEnabled, pushEnabled) ||
                other.pushEnabled == pushEnabled) &&
            (identical(other.emailDigestEnabled, emailDigestEnabled) ||
                other.emailDigestEnabled == emailDigestEnabled) &&
            (identical(other.quietHoursStart, quietHoursStart) ||
                other.quietHoursStart == quietHoursStart) &&
            (identical(other.quietHoursEnd, quietHoursEnd) ||
                other.quietHoursEnd == quietHoursEnd) &&
            (identical(other.timeZone, timeZone) ||
                other.timeZone == timeZone));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    pushEnabled,
    emailDigestEnabled,
    quietHoursStart,
    quietHoursEnd,
    timeZone,
  );

  /// Create a copy of NotificationChannelSettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NotificationChannelSettingsImplCopyWith<_$NotificationChannelSettingsImpl>
  get copyWith =>
      __$$NotificationChannelSettingsImplCopyWithImpl<
        _$NotificationChannelSettingsImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NotificationChannelSettingsImplToJson(this);
  }
}

abstract class _NotificationChannelSettings
    implements NotificationChannelSettings {
  const factory _NotificationChannelSettings({
    final bool pushEnabled,
    final bool emailDigestEnabled,
    final String? quietHoursStart,
    final String? quietHoursEnd,
    final String? timeZone,
  }) = _$NotificationChannelSettingsImpl;

  factory _NotificationChannelSettings.fromJson(Map<String, dynamic> json) =
      _$NotificationChannelSettingsImpl.fromJson;

  @override
  bool get pushEnabled;
  @override
  bool get emailDigestEnabled;
  @override
  String? get quietHoursStart; // HH:MM format, nullable
  @override
  String? get quietHoursEnd; // HH:MM format, nullable
  /// IANA zone quiet hours are evaluated in (SN16); null means UTC.
  @override
  String? get timeZone;

  /// Create a copy of NotificationChannelSettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NotificationChannelSettingsImplCopyWith<_$NotificationChannelSettingsImpl>
  get copyWith => throw _privateConstructorUsedError;
}
