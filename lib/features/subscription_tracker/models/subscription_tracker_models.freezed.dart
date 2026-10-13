// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscription_tracker_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TrackedSubscriptionCreate _$TrackedSubscriptionCreateFromJson(
  Map<String, dynamic> json,
) {
  return _TrackedSubscriptionCreate.fromJson(json);
}

/// @nodoc
mixin _$TrackedSubscriptionCreate {
  String get name => throw _privateConstructorUsedError;
  String get provider => throw _privateConstructorUsedError;
  String? get url => throw _privateConstructorUsedError;
  String? get icon => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get amount => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  String get billingCycle => throw _privateConstructorUsedError;
  int? get customDays => throw _privateConstructorUsedError;
  @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
  DateTime get nextBilling => throw _privateConstructorUsedError;
  @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
  DateTime get startedAt => throw _privateConstructorUsedError;
  bool get autoRenew => throw _privateConstructorUsedError;
  String? get paymentMethod => throw _privateConstructorUsedError;
  String get contractDuration => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  DateTime? get cancelBy => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  List<String> get tags => throw _privateConstructorUsedError;
  @JsonKey(unknownEnumValue: SubscriptionVisibility.home)
  SubscriptionVisibility get visibility => throw _privateConstructorUsedError;

  /// Serializes this TrackedSubscriptionCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TrackedSubscriptionCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TrackedSubscriptionCreateCopyWith<TrackedSubscriptionCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TrackedSubscriptionCreateCopyWith<$Res> {
  factory $TrackedSubscriptionCreateCopyWith(
    TrackedSubscriptionCreate value,
    $Res Function(TrackedSubscriptionCreate) then,
  ) = _$TrackedSubscriptionCreateCopyWithImpl<$Res, TrackedSubscriptionCreate>;
  @useResult
  $Res call({
    String name,
    String provider,
    String? url,
    String? icon,
    String category,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double amount,
    String currency,
    String billingCycle,
    int? customDays,
    @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
    DateTime nextBilling,
    @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
    DateTime startedAt,
    bool autoRenew,
    String? paymentMethod,
    String contractDuration,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? cancelBy,
    String notes,
    List<String> tags,
    @JsonKey(unknownEnumValue: SubscriptionVisibility.home)
    SubscriptionVisibility visibility,
  });
}

/// @nodoc
class _$TrackedSubscriptionCreateCopyWithImpl<
  $Res,
  $Val extends TrackedSubscriptionCreate
>
    implements $TrackedSubscriptionCreateCopyWith<$Res> {
  _$TrackedSubscriptionCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TrackedSubscriptionCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? provider = null,
    Object? url = freezed,
    Object? icon = freezed,
    Object? category = null,
    Object? amount = null,
    Object? currency = null,
    Object? billingCycle = null,
    Object? customDays = freezed,
    Object? nextBilling = null,
    Object? startedAt = null,
    Object? autoRenew = null,
    Object? paymentMethod = freezed,
    Object? contractDuration = null,
    Object? cancelBy = freezed,
    Object? notes = null,
    Object? tags = null,
    Object? visibility = null,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            provider: null == provider
                ? _value.provider
                : provider // ignore: cast_nullable_to_non_nullable
                      as String,
            url: freezed == url
                ? _value.url
                : url // ignore: cast_nullable_to_non_nullable
                      as String?,
            icon: freezed == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as String?,
            category: null == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as double,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            billingCycle: null == billingCycle
                ? _value.billingCycle
                : billingCycle // ignore: cast_nullable_to_non_nullable
                      as String,
            customDays: freezed == customDays
                ? _value.customDays
                : customDays // ignore: cast_nullable_to_non_nullable
                      as int?,
            nextBilling: null == nextBilling
                ? _value.nextBilling
                : nextBilling // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            startedAt: null == startedAt
                ? _value.startedAt
                : startedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            autoRenew: null == autoRenew
                ? _value.autoRenew
                : autoRenew // ignore: cast_nullable_to_non_nullable
                      as bool,
            paymentMethod: freezed == paymentMethod
                ? _value.paymentMethod
                : paymentMethod // ignore: cast_nullable_to_non_nullable
                      as String?,
            contractDuration: null == contractDuration
                ? _value.contractDuration
                : contractDuration // ignore: cast_nullable_to_non_nullable
                      as String,
            cancelBy: freezed == cancelBy
                ? _value.cancelBy
                : cancelBy // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String,
            tags: null == tags
                ? _value.tags
                : tags // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            visibility: null == visibility
                ? _value.visibility
                : visibility // ignore: cast_nullable_to_non_nullable
                      as SubscriptionVisibility,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TrackedSubscriptionCreateImplCopyWith<$Res>
    implements $TrackedSubscriptionCreateCopyWith<$Res> {
  factory _$$TrackedSubscriptionCreateImplCopyWith(
    _$TrackedSubscriptionCreateImpl value,
    $Res Function(_$TrackedSubscriptionCreateImpl) then,
  ) = __$$TrackedSubscriptionCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    String provider,
    String? url,
    String? icon,
    String category,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double amount,
    String currency,
    String billingCycle,
    int? customDays,
    @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
    DateTime nextBilling,
    @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
    DateTime startedAt,
    bool autoRenew,
    String? paymentMethod,
    String contractDuration,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? cancelBy,
    String notes,
    List<String> tags,
    @JsonKey(unknownEnumValue: SubscriptionVisibility.home)
    SubscriptionVisibility visibility,
  });
}

/// @nodoc
class __$$TrackedSubscriptionCreateImplCopyWithImpl<$Res>
    extends
        _$TrackedSubscriptionCreateCopyWithImpl<
          $Res,
          _$TrackedSubscriptionCreateImpl
        >
    implements _$$TrackedSubscriptionCreateImplCopyWith<$Res> {
  __$$TrackedSubscriptionCreateImplCopyWithImpl(
    _$TrackedSubscriptionCreateImpl _value,
    $Res Function(_$TrackedSubscriptionCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TrackedSubscriptionCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? provider = null,
    Object? url = freezed,
    Object? icon = freezed,
    Object? category = null,
    Object? amount = null,
    Object? currency = null,
    Object? billingCycle = null,
    Object? customDays = freezed,
    Object? nextBilling = null,
    Object? startedAt = null,
    Object? autoRenew = null,
    Object? paymentMethod = freezed,
    Object? contractDuration = null,
    Object? cancelBy = freezed,
    Object? notes = null,
    Object? tags = null,
    Object? visibility = null,
  }) {
    return _then(
      _$TrackedSubscriptionCreateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        provider: null == provider
            ? _value.provider
            : provider // ignore: cast_nullable_to_non_nullable
                  as String,
        url: freezed == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String?,
        icon: freezed == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as String?,
        category: null == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        billingCycle: null == billingCycle
            ? _value.billingCycle
            : billingCycle // ignore: cast_nullable_to_non_nullable
                  as String,
        customDays: freezed == customDays
            ? _value.customDays
            : customDays // ignore: cast_nullable_to_non_nullable
                  as int?,
        nextBilling: null == nextBilling
            ? _value.nextBilling
            : nextBilling // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        startedAt: null == startedAt
            ? _value.startedAt
            : startedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        autoRenew: null == autoRenew
            ? _value.autoRenew
            : autoRenew // ignore: cast_nullable_to_non_nullable
                  as bool,
        paymentMethod: freezed == paymentMethod
            ? _value.paymentMethod
            : paymentMethod // ignore: cast_nullable_to_non_nullable
                  as String?,
        contractDuration: null == contractDuration
            ? _value.contractDuration
            : contractDuration // ignore: cast_nullable_to_non_nullable
                  as String,
        cancelBy: freezed == cancelBy
            ? _value.cancelBy
            : cancelBy // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
        tags: null == tags
            ? _value._tags
            : tags // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        visibility: null == visibility
            ? _value.visibility
            : visibility // ignore: cast_nullable_to_non_nullable
                  as SubscriptionVisibility,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TrackedSubscriptionCreateImpl implements _TrackedSubscriptionCreate {
  const _$TrackedSubscriptionCreateImpl({
    required this.name,
    this.provider = '',
    this.url,
    this.icon,
    required this.category,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    required this.amount,
    required this.currency,
    required this.billingCycle,
    this.customDays,
    @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
    required this.nextBilling,
    @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
    required this.startedAt,
    this.autoRenew = true,
    this.paymentMethod,
    this.contractDuration = '',
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    this.cancelBy,
    this.notes = '',
    final List<String> tags = const <String>[],
    @JsonKey(unknownEnumValue: SubscriptionVisibility.home)
    this.visibility = SubscriptionVisibility.home,
  }) : _tags = tags;

  factory _$TrackedSubscriptionCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$TrackedSubscriptionCreateImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey()
  final String provider;
  @override
  final String? url;
  @override
  final String? icon;
  @override
  final String category;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double amount;
  @override
  final String currency;
  @override
  final String billingCycle;
  @override
  final int? customDays;
  @override
  @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
  final DateTime nextBilling;
  @override
  @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
  final DateTime startedAt;
  @override
  @JsonKey()
  final bool autoRenew;
  @override
  final String? paymentMethod;
  @override
  @JsonKey()
  final String contractDuration;
  @override
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  final DateTime? cancelBy;
  @override
  @JsonKey()
  final String notes;
  final List<String> _tags;
  @override
  @JsonKey()
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  @JsonKey(unknownEnumValue: SubscriptionVisibility.home)
  final SubscriptionVisibility visibility;

  @override
  String toString() {
    return 'TrackedSubscriptionCreate(name: $name, provider: $provider, url: $url, icon: $icon, category: $category, amount: $amount, currency: $currency, billingCycle: $billingCycle, customDays: $customDays, nextBilling: $nextBilling, startedAt: $startedAt, autoRenew: $autoRenew, paymentMethod: $paymentMethod, contractDuration: $contractDuration, cancelBy: $cancelBy, notes: $notes, tags: $tags, visibility: $visibility)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TrackedSubscriptionCreateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.provider, provider) ||
                other.provider == provider) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.billingCycle, billingCycle) ||
                other.billingCycle == billingCycle) &&
            (identical(other.customDays, customDays) ||
                other.customDays == customDays) &&
            (identical(other.nextBilling, nextBilling) ||
                other.nextBilling == nextBilling) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.autoRenew, autoRenew) ||
                other.autoRenew == autoRenew) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            (identical(other.contractDuration, contractDuration) ||
                other.contractDuration == contractDuration) &&
            (identical(other.cancelBy, cancelBy) ||
                other.cancelBy == cancelBy) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.visibility, visibility) ||
                other.visibility == visibility));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    provider,
    url,
    icon,
    category,
    amount,
    currency,
    billingCycle,
    customDays,
    nextBilling,
    startedAt,
    autoRenew,
    paymentMethod,
    contractDuration,
    cancelBy,
    notes,
    const DeepCollectionEquality().hash(_tags),
    visibility,
  );

  /// Create a copy of TrackedSubscriptionCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TrackedSubscriptionCreateImplCopyWith<_$TrackedSubscriptionCreateImpl>
  get copyWith =>
      __$$TrackedSubscriptionCreateImplCopyWithImpl<
        _$TrackedSubscriptionCreateImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TrackedSubscriptionCreateImplToJson(this);
  }
}

abstract class _TrackedSubscriptionCreate implements TrackedSubscriptionCreate {
  const factory _TrackedSubscriptionCreate({
    required final String name,
    final String provider,
    final String? url,
    final String? icon,
    required final String category,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    required final double amount,
    required final String currency,
    required final String billingCycle,
    final int? customDays,
    @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
    required final DateTime nextBilling,
    @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
    required final DateTime startedAt,
    final bool autoRenew,
    final String? paymentMethod,
    final String contractDuration,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    final DateTime? cancelBy,
    final String notes,
    final List<String> tags,
    @JsonKey(unknownEnumValue: SubscriptionVisibility.home)
    final SubscriptionVisibility visibility,
  }) = _$TrackedSubscriptionCreateImpl;

  factory _TrackedSubscriptionCreate.fromJson(Map<String, dynamic> json) =
      _$TrackedSubscriptionCreateImpl.fromJson;

  @override
  String get name;
  @override
  String get provider;
  @override
  String? get url;
  @override
  String? get icon;
  @override
  String get category;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get amount;
  @override
  String get currency;
  @override
  String get billingCycle;
  @override
  int? get customDays;
  @override
  @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
  DateTime get nextBilling;
  @override
  @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
  DateTime get startedAt;
  @override
  bool get autoRenew;
  @override
  String? get paymentMethod;
  @override
  String get contractDuration;
  @override
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  DateTime? get cancelBy;
  @override
  String get notes;
  @override
  List<String> get tags;
  @override
  @JsonKey(unknownEnumValue: SubscriptionVisibility.home)
  SubscriptionVisibility get visibility;

  /// Create a copy of TrackedSubscriptionCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TrackedSubscriptionCreateImplCopyWith<_$TrackedSubscriptionCreateImpl>
  get copyWith => throw _privateConstructorUsedError;
}

TrackedSubscriptionUpdate _$TrackedSubscriptionUpdateFromJson(
  Map<String, dynamic> json,
) {
  return _TrackedSubscriptionUpdate.fromJson(json);
}

/// @nodoc
mixin _$TrackedSubscriptionUpdate {
  String? get name => throw _privateConstructorUsedError;
  String? get provider => throw _privateConstructorUsedError;
  String? get url => throw _privateConstructorUsedError;
  bool? get clearUrl => throw _privateConstructorUsedError;
  String? get icon => throw _privateConstructorUsedError;
  bool? get clearIcon => throw _privateConstructorUsedError;
  String? get category => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get amount => throw _privateConstructorUsedError;
  String? get currency => throw _privateConstructorUsedError;
  String? get billingCycle => throw _privateConstructorUsedError;
  int? get customDays => throw _privateConstructorUsedError;
  bool? get clearCustomDays => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  DateTime? get nextBilling => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  DateTime? get startedAt => throw _privateConstructorUsedError;
  bool? get autoRenew => throw _privateConstructorUsedError;
  String? get paymentMethod => throw _privateConstructorUsedError;
  bool? get clearPaymentMethod => throw _privateConstructorUsedError;
  String? get contractDuration => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  DateTime? get cancelBy => throw _privateConstructorUsedError;
  bool? get clearCancelBy => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  List<String>? get tags => throw _privateConstructorUsedError;
  @JsonKey(unknownEnumValue: SubscriptionVisibility.home)
  SubscriptionVisibility? get visibility => throw _privateConstructorUsedError;

  /// Serializes this TrackedSubscriptionUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TrackedSubscriptionUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TrackedSubscriptionUpdateCopyWith<TrackedSubscriptionUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TrackedSubscriptionUpdateCopyWith<$Res> {
  factory $TrackedSubscriptionUpdateCopyWith(
    TrackedSubscriptionUpdate value,
    $Res Function(TrackedSubscriptionUpdate) then,
  ) = _$TrackedSubscriptionUpdateCopyWithImpl<$Res, TrackedSubscriptionUpdate>;
  @useResult
  $Res call({
    String? name,
    String? provider,
    String? url,
    bool? clearUrl,
    String? icon,
    bool? clearIcon,
    String? category,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? amount,
    String? currency,
    String? billingCycle,
    int? customDays,
    bool? clearCustomDays,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? nextBilling,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? startedAt,
    bool? autoRenew,
    String? paymentMethod,
    bool? clearPaymentMethod,
    String? contractDuration,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? cancelBy,
    bool? clearCancelBy,
    String? notes,
    List<String>? tags,
    @JsonKey(unknownEnumValue: SubscriptionVisibility.home)
    SubscriptionVisibility? visibility,
  });
}

/// @nodoc
class _$TrackedSubscriptionUpdateCopyWithImpl<
  $Res,
  $Val extends TrackedSubscriptionUpdate
>
    implements $TrackedSubscriptionUpdateCopyWith<$Res> {
  _$TrackedSubscriptionUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TrackedSubscriptionUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? provider = freezed,
    Object? url = freezed,
    Object? clearUrl = freezed,
    Object? icon = freezed,
    Object? clearIcon = freezed,
    Object? category = freezed,
    Object? amount = freezed,
    Object? currency = freezed,
    Object? billingCycle = freezed,
    Object? customDays = freezed,
    Object? clearCustomDays = freezed,
    Object? nextBilling = freezed,
    Object? startedAt = freezed,
    Object? autoRenew = freezed,
    Object? paymentMethod = freezed,
    Object? clearPaymentMethod = freezed,
    Object? contractDuration = freezed,
    Object? cancelBy = freezed,
    Object? clearCancelBy = freezed,
    Object? notes = freezed,
    Object? tags = freezed,
    Object? visibility = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            provider: freezed == provider
                ? _value.provider
                : provider // ignore: cast_nullable_to_non_nullable
                      as String?,
            url: freezed == url
                ? _value.url
                : url // ignore: cast_nullable_to_non_nullable
                      as String?,
            clearUrl: freezed == clearUrl
                ? _value.clearUrl
                : clearUrl // ignore: cast_nullable_to_non_nullable
                      as bool?,
            icon: freezed == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as String?,
            clearIcon: freezed == clearIcon
                ? _value.clearIcon
                : clearIcon // ignore: cast_nullable_to_non_nullable
                      as bool?,
            category: freezed == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String?,
            amount: freezed == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as double?,
            currency: freezed == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String?,
            billingCycle: freezed == billingCycle
                ? _value.billingCycle
                : billingCycle // ignore: cast_nullable_to_non_nullable
                      as String?,
            customDays: freezed == customDays
                ? _value.customDays
                : customDays // ignore: cast_nullable_to_non_nullable
                      as int?,
            clearCustomDays: freezed == clearCustomDays
                ? _value.clearCustomDays
                : clearCustomDays // ignore: cast_nullable_to_non_nullable
                      as bool?,
            nextBilling: freezed == nextBilling
                ? _value.nextBilling
                : nextBilling // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            startedAt: freezed == startedAt
                ? _value.startedAt
                : startedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            autoRenew: freezed == autoRenew
                ? _value.autoRenew
                : autoRenew // ignore: cast_nullable_to_non_nullable
                      as bool?,
            paymentMethod: freezed == paymentMethod
                ? _value.paymentMethod
                : paymentMethod // ignore: cast_nullable_to_non_nullable
                      as String?,
            clearPaymentMethod: freezed == clearPaymentMethod
                ? _value.clearPaymentMethod
                : clearPaymentMethod // ignore: cast_nullable_to_non_nullable
                      as bool?,
            contractDuration: freezed == contractDuration
                ? _value.contractDuration
                : contractDuration // ignore: cast_nullable_to_non_nullable
                      as String?,
            cancelBy: freezed == cancelBy
                ? _value.cancelBy
                : cancelBy // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            clearCancelBy: freezed == clearCancelBy
                ? _value.clearCancelBy
                : clearCancelBy // ignore: cast_nullable_to_non_nullable
                      as bool?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            tags: freezed == tags
                ? _value.tags
                : tags // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            visibility: freezed == visibility
                ? _value.visibility
                : visibility // ignore: cast_nullable_to_non_nullable
                      as SubscriptionVisibility?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TrackedSubscriptionUpdateImplCopyWith<$Res>
    implements $TrackedSubscriptionUpdateCopyWith<$Res> {
  factory _$$TrackedSubscriptionUpdateImplCopyWith(
    _$TrackedSubscriptionUpdateImpl value,
    $Res Function(_$TrackedSubscriptionUpdateImpl) then,
  ) = __$$TrackedSubscriptionUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? name,
    String? provider,
    String? url,
    bool? clearUrl,
    String? icon,
    bool? clearIcon,
    String? category,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? amount,
    String? currency,
    String? billingCycle,
    int? customDays,
    bool? clearCustomDays,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? nextBilling,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? startedAt,
    bool? autoRenew,
    String? paymentMethod,
    bool? clearPaymentMethod,
    String? contractDuration,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? cancelBy,
    bool? clearCancelBy,
    String? notes,
    List<String>? tags,
    @JsonKey(unknownEnumValue: SubscriptionVisibility.home)
    SubscriptionVisibility? visibility,
  });
}

/// @nodoc
class __$$TrackedSubscriptionUpdateImplCopyWithImpl<$Res>
    extends
        _$TrackedSubscriptionUpdateCopyWithImpl<
          $Res,
          _$TrackedSubscriptionUpdateImpl
        >
    implements _$$TrackedSubscriptionUpdateImplCopyWith<$Res> {
  __$$TrackedSubscriptionUpdateImplCopyWithImpl(
    _$TrackedSubscriptionUpdateImpl _value,
    $Res Function(_$TrackedSubscriptionUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TrackedSubscriptionUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? provider = freezed,
    Object? url = freezed,
    Object? clearUrl = freezed,
    Object? icon = freezed,
    Object? clearIcon = freezed,
    Object? category = freezed,
    Object? amount = freezed,
    Object? currency = freezed,
    Object? billingCycle = freezed,
    Object? customDays = freezed,
    Object? clearCustomDays = freezed,
    Object? nextBilling = freezed,
    Object? startedAt = freezed,
    Object? autoRenew = freezed,
    Object? paymentMethod = freezed,
    Object? clearPaymentMethod = freezed,
    Object? contractDuration = freezed,
    Object? cancelBy = freezed,
    Object? clearCancelBy = freezed,
    Object? notes = freezed,
    Object? tags = freezed,
    Object? visibility = freezed,
  }) {
    return _then(
      _$TrackedSubscriptionUpdateImpl(
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        provider: freezed == provider
            ? _value.provider
            : provider // ignore: cast_nullable_to_non_nullable
                  as String?,
        url: freezed == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String?,
        clearUrl: freezed == clearUrl
            ? _value.clearUrl
            : clearUrl // ignore: cast_nullable_to_non_nullable
                  as bool?,
        icon: freezed == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as String?,
        clearIcon: freezed == clearIcon
            ? _value.clearIcon
            : clearIcon // ignore: cast_nullable_to_non_nullable
                  as bool?,
        category: freezed == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String?,
        amount: freezed == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double?,
        currency: freezed == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String?,
        billingCycle: freezed == billingCycle
            ? _value.billingCycle
            : billingCycle // ignore: cast_nullable_to_non_nullable
                  as String?,
        customDays: freezed == customDays
            ? _value.customDays
            : customDays // ignore: cast_nullable_to_non_nullable
                  as int?,
        clearCustomDays: freezed == clearCustomDays
            ? _value.clearCustomDays
            : clearCustomDays // ignore: cast_nullable_to_non_nullable
                  as bool?,
        nextBilling: freezed == nextBilling
            ? _value.nextBilling
            : nextBilling // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        startedAt: freezed == startedAt
            ? _value.startedAt
            : startedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        autoRenew: freezed == autoRenew
            ? _value.autoRenew
            : autoRenew // ignore: cast_nullable_to_non_nullable
                  as bool?,
        paymentMethod: freezed == paymentMethod
            ? _value.paymentMethod
            : paymentMethod // ignore: cast_nullable_to_non_nullable
                  as String?,
        clearPaymentMethod: freezed == clearPaymentMethod
            ? _value.clearPaymentMethod
            : clearPaymentMethod // ignore: cast_nullable_to_non_nullable
                  as bool?,
        contractDuration: freezed == contractDuration
            ? _value.contractDuration
            : contractDuration // ignore: cast_nullable_to_non_nullable
                  as String?,
        cancelBy: freezed == cancelBy
            ? _value.cancelBy
            : cancelBy // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        clearCancelBy: freezed == clearCancelBy
            ? _value.clearCancelBy
            : clearCancelBy // ignore: cast_nullable_to_non_nullable
                  as bool?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        tags: freezed == tags
            ? _value._tags
            : tags // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        visibility: freezed == visibility
            ? _value.visibility
            : visibility // ignore: cast_nullable_to_non_nullable
                  as SubscriptionVisibility?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _$TrackedSubscriptionUpdateImpl implements _TrackedSubscriptionUpdate {
  const _$TrackedSubscriptionUpdateImpl({
    this.name,
    this.provider,
    this.url,
    this.clearUrl,
    this.icon,
    this.clearIcon,
    this.category,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    this.amount,
    this.currency,
    this.billingCycle,
    this.customDays,
    this.clearCustomDays,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    this.nextBilling,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    this.startedAt,
    this.autoRenew,
    this.paymentMethod,
    this.clearPaymentMethod,
    this.contractDuration,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    this.cancelBy,
    this.clearCancelBy,
    this.notes,
    final List<String>? tags,
    @JsonKey(unknownEnumValue: SubscriptionVisibility.home) this.visibility,
  }) : _tags = tags;

  factory _$TrackedSubscriptionUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$TrackedSubscriptionUpdateImplFromJson(json);

  @override
  final String? name;
  @override
  final String? provider;
  @override
  final String? url;
  @override
  final bool? clearUrl;
  @override
  final String? icon;
  @override
  final bool? clearIcon;
  @override
  final String? category;
  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  final double? amount;
  @override
  final String? currency;
  @override
  final String? billingCycle;
  @override
  final int? customDays;
  @override
  final bool? clearCustomDays;
  @override
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  final DateTime? nextBilling;
  @override
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  final DateTime? startedAt;
  @override
  final bool? autoRenew;
  @override
  final String? paymentMethod;
  @override
  final bool? clearPaymentMethod;
  @override
  final String? contractDuration;
  @override
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  final DateTime? cancelBy;
  @override
  final bool? clearCancelBy;
  @override
  final String? notes;
  final List<String>? _tags;
  @override
  List<String>? get tags {
    final value = _tags;
    if (value == null) return null;
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(unknownEnumValue: SubscriptionVisibility.home)
  final SubscriptionVisibility? visibility;

  @override
  String toString() {
    return 'TrackedSubscriptionUpdate(name: $name, provider: $provider, url: $url, clearUrl: $clearUrl, icon: $icon, clearIcon: $clearIcon, category: $category, amount: $amount, currency: $currency, billingCycle: $billingCycle, customDays: $customDays, clearCustomDays: $clearCustomDays, nextBilling: $nextBilling, startedAt: $startedAt, autoRenew: $autoRenew, paymentMethod: $paymentMethod, clearPaymentMethod: $clearPaymentMethod, contractDuration: $contractDuration, cancelBy: $cancelBy, clearCancelBy: $clearCancelBy, notes: $notes, tags: $tags, visibility: $visibility)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TrackedSubscriptionUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.provider, provider) ||
                other.provider == provider) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.clearUrl, clearUrl) ||
                other.clearUrl == clearUrl) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.clearIcon, clearIcon) ||
                other.clearIcon == clearIcon) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.billingCycle, billingCycle) ||
                other.billingCycle == billingCycle) &&
            (identical(other.customDays, customDays) ||
                other.customDays == customDays) &&
            (identical(other.clearCustomDays, clearCustomDays) ||
                other.clearCustomDays == clearCustomDays) &&
            (identical(other.nextBilling, nextBilling) ||
                other.nextBilling == nextBilling) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.autoRenew, autoRenew) ||
                other.autoRenew == autoRenew) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            (identical(other.clearPaymentMethod, clearPaymentMethod) ||
                other.clearPaymentMethod == clearPaymentMethod) &&
            (identical(other.contractDuration, contractDuration) ||
                other.contractDuration == contractDuration) &&
            (identical(other.cancelBy, cancelBy) ||
                other.cancelBy == cancelBy) &&
            (identical(other.clearCancelBy, clearCancelBy) ||
                other.clearCancelBy == clearCancelBy) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.visibility, visibility) ||
                other.visibility == visibility));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    name,
    provider,
    url,
    clearUrl,
    icon,
    clearIcon,
    category,
    amount,
    currency,
    billingCycle,
    customDays,
    clearCustomDays,
    nextBilling,
    startedAt,
    autoRenew,
    paymentMethod,
    clearPaymentMethod,
    contractDuration,
    cancelBy,
    clearCancelBy,
    notes,
    const DeepCollectionEquality().hash(_tags),
    visibility,
  ]);

  /// Create a copy of TrackedSubscriptionUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TrackedSubscriptionUpdateImplCopyWith<_$TrackedSubscriptionUpdateImpl>
  get copyWith =>
      __$$TrackedSubscriptionUpdateImplCopyWithImpl<
        _$TrackedSubscriptionUpdateImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TrackedSubscriptionUpdateImplToJson(this);
  }
}

abstract class _TrackedSubscriptionUpdate implements TrackedSubscriptionUpdate {
  const factory _TrackedSubscriptionUpdate({
    final String? name,
    final String? provider,
    final String? url,
    final bool? clearUrl,
    final String? icon,
    final bool? clearIcon,
    final String? category,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    final double? amount,
    final String? currency,
    final String? billingCycle,
    final int? customDays,
    final bool? clearCustomDays,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    final DateTime? nextBilling,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    final DateTime? startedAt,
    final bool? autoRenew,
    final String? paymentMethod,
    final bool? clearPaymentMethod,
    final String? contractDuration,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    final DateTime? cancelBy,
    final bool? clearCancelBy,
    final String? notes,
    final List<String>? tags,
    @JsonKey(unknownEnumValue: SubscriptionVisibility.home)
    final SubscriptionVisibility? visibility,
  }) = _$TrackedSubscriptionUpdateImpl;

  factory _TrackedSubscriptionUpdate.fromJson(Map<String, dynamic> json) =
      _$TrackedSubscriptionUpdateImpl.fromJson;

  @override
  String? get name;
  @override
  String? get provider;
  @override
  String? get url;
  @override
  bool? get clearUrl;
  @override
  String? get icon;
  @override
  bool? get clearIcon;
  @override
  String? get category;
  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get amount;
  @override
  String? get currency;
  @override
  String? get billingCycle;
  @override
  int? get customDays;
  @override
  bool? get clearCustomDays;
  @override
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  DateTime? get nextBilling;
  @override
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  DateTime? get startedAt;
  @override
  bool? get autoRenew;
  @override
  String? get paymentMethod;
  @override
  bool? get clearPaymentMethod;
  @override
  String? get contractDuration;
  @override
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  DateTime? get cancelBy;
  @override
  bool? get clearCancelBy;
  @override
  String? get notes;
  @override
  List<String>? get tags;
  @override
  @JsonKey(unknownEnumValue: SubscriptionVisibility.home)
  SubscriptionVisibility? get visibility;

  /// Create a copy of TrackedSubscriptionUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TrackedSubscriptionUpdateImplCopyWith<_$TrackedSubscriptionUpdateImpl>
  get copyWith => throw _privateConstructorUsedError;
}

TrackedSubscriptionOut _$TrackedSubscriptionOutFromJson(
  Map<String, dynamic> json,
) {
  return _TrackedSubscriptionOut.fromJson(json);
}

/// @nodoc
mixin _$TrackedSubscriptionOut {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get provider => throw _privateConstructorUsedError;
  String? get url => throw _privateConstructorUsedError;
  String? get icon => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get amount => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  String get billingCycle => throw _privateConstructorUsedError;
  int? get customDays => throw _privateConstructorUsedError;
  @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
  DateTime get nextBilling => throw _privateConstructorUsedError;
  @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
  DateTime get startedAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  DateTime? get cancelledAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  DateTime? get pausedAt => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  DateTime? get pausedUntil => throw _privateConstructorUsedError;
  bool get isPaused => throw _privateConstructorUsedError;
  bool get autoRenew => throw _privateConstructorUsedError;
  String? get paymentMethod => throw _privateConstructorUsedError;
  String get contractDuration => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  DateTime? get cancelBy => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  List<String> get tags => throw _privateConstructorUsedError;
  @JsonKey(unknownEnumValue: SubscriptionVisibility.home)
  SubscriptionVisibility get visibility => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get monthlyAmount => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this TrackedSubscriptionOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TrackedSubscriptionOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TrackedSubscriptionOutCopyWith<TrackedSubscriptionOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TrackedSubscriptionOutCopyWith<$Res> {
  factory $TrackedSubscriptionOutCopyWith(
    TrackedSubscriptionOut value,
    $Res Function(TrackedSubscriptionOut) then,
  ) = _$TrackedSubscriptionOutCopyWithImpl<$Res, TrackedSubscriptionOut>;
  @useResult
  $Res call({
    String id,
    String name,
    String provider,
    String? url,
    String? icon,
    String category,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double amount,
    String currency,
    String billingCycle,
    int? customDays,
    @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
    DateTime nextBilling,
    @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
    DateTime startedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? cancelledAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? pausedAt,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? pausedUntil,
    bool isPaused,
    bool autoRenew,
    String? paymentMethod,
    String contractDuration,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? cancelBy,
    String notes,
    List<String> tags,
    @JsonKey(unknownEnumValue: SubscriptionVisibility.home)
    SubscriptionVisibility visibility,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double monthlyAmount,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$TrackedSubscriptionOutCopyWithImpl<
  $Res,
  $Val extends TrackedSubscriptionOut
>
    implements $TrackedSubscriptionOutCopyWith<$Res> {
  _$TrackedSubscriptionOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TrackedSubscriptionOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? provider = null,
    Object? url = freezed,
    Object? icon = freezed,
    Object? category = null,
    Object? amount = null,
    Object? currency = null,
    Object? billingCycle = null,
    Object? customDays = freezed,
    Object? nextBilling = null,
    Object? startedAt = null,
    Object? cancelledAt = freezed,
    Object? pausedAt = freezed,
    Object? pausedUntil = freezed,
    Object? isPaused = null,
    Object? autoRenew = null,
    Object? paymentMethod = freezed,
    Object? contractDuration = null,
    Object? cancelBy = freezed,
    Object? notes = null,
    Object? tags = null,
    Object? visibility = null,
    Object? monthlyAmount = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            provider: null == provider
                ? _value.provider
                : provider // ignore: cast_nullable_to_non_nullable
                      as String,
            url: freezed == url
                ? _value.url
                : url // ignore: cast_nullable_to_non_nullable
                      as String?,
            icon: freezed == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as String?,
            category: null == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as double,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            billingCycle: null == billingCycle
                ? _value.billingCycle
                : billingCycle // ignore: cast_nullable_to_non_nullable
                      as String,
            customDays: freezed == customDays
                ? _value.customDays
                : customDays // ignore: cast_nullable_to_non_nullable
                      as int?,
            nextBilling: null == nextBilling
                ? _value.nextBilling
                : nextBilling // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            startedAt: null == startedAt
                ? _value.startedAt
                : startedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            cancelledAt: freezed == cancelledAt
                ? _value.cancelledAt
                : cancelledAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            pausedAt: freezed == pausedAt
                ? _value.pausedAt
                : pausedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            pausedUntil: freezed == pausedUntil
                ? _value.pausedUntil
                : pausedUntil // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            isPaused: null == isPaused
                ? _value.isPaused
                : isPaused // ignore: cast_nullable_to_non_nullable
                      as bool,
            autoRenew: null == autoRenew
                ? _value.autoRenew
                : autoRenew // ignore: cast_nullable_to_non_nullable
                      as bool,
            paymentMethod: freezed == paymentMethod
                ? _value.paymentMethod
                : paymentMethod // ignore: cast_nullable_to_non_nullable
                      as String?,
            contractDuration: null == contractDuration
                ? _value.contractDuration
                : contractDuration // ignore: cast_nullable_to_non_nullable
                      as String,
            cancelBy: freezed == cancelBy
                ? _value.cancelBy
                : cancelBy // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String,
            tags: null == tags
                ? _value.tags
                : tags // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            visibility: null == visibility
                ? _value.visibility
                : visibility // ignore: cast_nullable_to_non_nullable
                      as SubscriptionVisibility,
            monthlyAmount: null == monthlyAmount
                ? _value.monthlyAmount
                : monthlyAmount // ignore: cast_nullable_to_non_nullable
                      as double,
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
abstract class _$$TrackedSubscriptionOutImplCopyWith<$Res>
    implements $TrackedSubscriptionOutCopyWith<$Res> {
  factory _$$TrackedSubscriptionOutImplCopyWith(
    _$TrackedSubscriptionOutImpl value,
    $Res Function(_$TrackedSubscriptionOutImpl) then,
  ) = __$$TrackedSubscriptionOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String provider,
    String? url,
    String? icon,
    String category,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double amount,
    String currency,
    String billingCycle,
    int? customDays,
    @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
    DateTime nextBilling,
    @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
    DateTime startedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? cancelledAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? pausedAt,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? pausedUntil,
    bool isPaused,
    bool autoRenew,
    String? paymentMethod,
    String contractDuration,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? cancelBy,
    String notes,
    List<String> tags,
    @JsonKey(unknownEnumValue: SubscriptionVisibility.home)
    SubscriptionVisibility visibility,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double monthlyAmount,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$TrackedSubscriptionOutImplCopyWithImpl<$Res>
    extends
        _$TrackedSubscriptionOutCopyWithImpl<$Res, _$TrackedSubscriptionOutImpl>
    implements _$$TrackedSubscriptionOutImplCopyWith<$Res> {
  __$$TrackedSubscriptionOutImplCopyWithImpl(
    _$TrackedSubscriptionOutImpl _value,
    $Res Function(_$TrackedSubscriptionOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TrackedSubscriptionOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? provider = null,
    Object? url = freezed,
    Object? icon = freezed,
    Object? category = null,
    Object? amount = null,
    Object? currency = null,
    Object? billingCycle = null,
    Object? customDays = freezed,
    Object? nextBilling = null,
    Object? startedAt = null,
    Object? cancelledAt = freezed,
    Object? pausedAt = freezed,
    Object? pausedUntil = freezed,
    Object? isPaused = null,
    Object? autoRenew = null,
    Object? paymentMethod = freezed,
    Object? contractDuration = null,
    Object? cancelBy = freezed,
    Object? notes = null,
    Object? tags = null,
    Object? visibility = null,
    Object? monthlyAmount = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$TrackedSubscriptionOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        provider: null == provider
            ? _value.provider
            : provider // ignore: cast_nullable_to_non_nullable
                  as String,
        url: freezed == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String?,
        icon: freezed == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as String?,
        category: null == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        billingCycle: null == billingCycle
            ? _value.billingCycle
            : billingCycle // ignore: cast_nullable_to_non_nullable
                  as String,
        customDays: freezed == customDays
            ? _value.customDays
            : customDays // ignore: cast_nullable_to_non_nullable
                  as int?,
        nextBilling: null == nextBilling
            ? _value.nextBilling
            : nextBilling // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        startedAt: null == startedAt
            ? _value.startedAt
            : startedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        cancelledAt: freezed == cancelledAt
            ? _value.cancelledAt
            : cancelledAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        pausedAt: freezed == pausedAt
            ? _value.pausedAt
            : pausedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        pausedUntil: freezed == pausedUntil
            ? _value.pausedUntil
            : pausedUntil // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        isPaused: null == isPaused
            ? _value.isPaused
            : isPaused // ignore: cast_nullable_to_non_nullable
                  as bool,
        autoRenew: null == autoRenew
            ? _value.autoRenew
            : autoRenew // ignore: cast_nullable_to_non_nullable
                  as bool,
        paymentMethod: freezed == paymentMethod
            ? _value.paymentMethod
            : paymentMethod // ignore: cast_nullable_to_non_nullable
                  as String?,
        contractDuration: null == contractDuration
            ? _value.contractDuration
            : contractDuration // ignore: cast_nullable_to_non_nullable
                  as String,
        cancelBy: freezed == cancelBy
            ? _value.cancelBy
            : cancelBy // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
        tags: null == tags
            ? _value._tags
            : tags // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        visibility: null == visibility
            ? _value.visibility
            : visibility // ignore: cast_nullable_to_non_nullable
                  as SubscriptionVisibility,
        monthlyAmount: null == monthlyAmount
            ? _value.monthlyAmount
            : monthlyAmount // ignore: cast_nullable_to_non_nullable
                  as double,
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
class _$TrackedSubscriptionOutImpl implements _TrackedSubscriptionOut {
  const _$TrackedSubscriptionOutImpl({
    required this.id,
    required this.name,
    this.provider = '',
    this.url,
    this.icon,
    required this.category,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    required this.amount,
    this.currency = 'USD',
    this.billingCycle = 'monthly',
    this.customDays,
    @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
    required this.nextBilling,
    @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
    required this.startedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    this.cancelledAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    this.pausedAt,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    this.pausedUntil,
    this.isPaused = false,
    this.autoRenew = true,
    this.paymentMethod,
    this.contractDuration = '',
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    this.cancelBy,
    this.notes = '',
    final List<String> tags = const <String>[],
    @JsonKey(unknownEnumValue: SubscriptionVisibility.home)
    this.visibility = SubscriptionVisibility.home,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.monthlyAmount = 0,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    this.createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    this.updatedAt,
  }) : _tags = tags;

  factory _$TrackedSubscriptionOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$TrackedSubscriptionOutImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey()
  final String provider;
  @override
  final String? url;
  @override
  final String? icon;
  @override
  final String category;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double amount;
  @override
  @JsonKey()
  final String currency;
  @override
  @JsonKey()
  final String billingCycle;
  @override
  final int? customDays;
  @override
  @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
  final DateTime nextBilling;
  @override
  @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
  final DateTime startedAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  final DateTime? cancelledAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  final DateTime? pausedAt;
  @override
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  final DateTime? pausedUntil;
  @override
  @JsonKey()
  final bool isPaused;
  @override
  @JsonKey()
  final bool autoRenew;
  @override
  final String? paymentMethod;
  @override
  @JsonKey()
  final String contractDuration;
  @override
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  final DateTime? cancelBy;
  @override
  @JsonKey()
  final String notes;
  final List<String> _tags;
  @override
  @JsonKey()
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  @JsonKey(unknownEnumValue: SubscriptionVisibility.home)
  final SubscriptionVisibility visibility;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double monthlyAmount;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'TrackedSubscriptionOut(id: $id, name: $name, provider: $provider, url: $url, icon: $icon, category: $category, amount: $amount, currency: $currency, billingCycle: $billingCycle, customDays: $customDays, nextBilling: $nextBilling, startedAt: $startedAt, cancelledAt: $cancelledAt, pausedAt: $pausedAt, pausedUntil: $pausedUntil, isPaused: $isPaused, autoRenew: $autoRenew, paymentMethod: $paymentMethod, contractDuration: $contractDuration, cancelBy: $cancelBy, notes: $notes, tags: $tags, visibility: $visibility, monthlyAmount: $monthlyAmount, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TrackedSubscriptionOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.provider, provider) ||
                other.provider == provider) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.billingCycle, billingCycle) ||
                other.billingCycle == billingCycle) &&
            (identical(other.customDays, customDays) ||
                other.customDays == customDays) &&
            (identical(other.nextBilling, nextBilling) ||
                other.nextBilling == nextBilling) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.cancelledAt, cancelledAt) ||
                other.cancelledAt == cancelledAt) &&
            (identical(other.pausedAt, pausedAt) ||
                other.pausedAt == pausedAt) &&
            (identical(other.pausedUntil, pausedUntil) ||
                other.pausedUntil == pausedUntil) &&
            (identical(other.isPaused, isPaused) ||
                other.isPaused == isPaused) &&
            (identical(other.autoRenew, autoRenew) ||
                other.autoRenew == autoRenew) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            (identical(other.contractDuration, contractDuration) ||
                other.contractDuration == contractDuration) &&
            (identical(other.cancelBy, cancelBy) ||
                other.cancelBy == cancelBy) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.visibility, visibility) ||
                other.visibility == visibility) &&
            (identical(other.monthlyAmount, monthlyAmount) ||
                other.monthlyAmount == monthlyAmount) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    name,
    provider,
    url,
    icon,
    category,
    amount,
    currency,
    billingCycle,
    customDays,
    nextBilling,
    startedAt,
    cancelledAt,
    pausedAt,
    pausedUntil,
    isPaused,
    autoRenew,
    paymentMethod,
    contractDuration,
    cancelBy,
    notes,
    const DeepCollectionEquality().hash(_tags),
    visibility,
    monthlyAmount,
    createdAt,
    updatedAt,
  ]);

  /// Create a copy of TrackedSubscriptionOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TrackedSubscriptionOutImplCopyWith<_$TrackedSubscriptionOutImpl>
  get copyWith =>
      __$$TrackedSubscriptionOutImplCopyWithImpl<_$TrackedSubscriptionOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TrackedSubscriptionOutImplToJson(this);
  }
}

abstract class _TrackedSubscriptionOut implements TrackedSubscriptionOut {
  const factory _TrackedSubscriptionOut({
    required final String id,
    required final String name,
    final String provider,
    final String? url,
    final String? icon,
    required final String category,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    required final double amount,
    final String currency,
    final String billingCycle,
    final int? customDays,
    @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
    required final DateTime nextBilling,
    @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
    required final DateTime startedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    final DateTime? cancelledAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    final DateTime? pausedAt,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    final DateTime? pausedUntil,
    final bool isPaused,
    final bool autoRenew,
    final String? paymentMethod,
    final String contractDuration,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    final DateTime? cancelBy,
    final String notes,
    final List<String> tags,
    @JsonKey(unknownEnumValue: SubscriptionVisibility.home)
    final SubscriptionVisibility visibility,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double monthlyAmount,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    final DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    final DateTime? updatedAt,
  }) = _$TrackedSubscriptionOutImpl;

  factory _TrackedSubscriptionOut.fromJson(Map<String, dynamic> json) =
      _$TrackedSubscriptionOutImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get provider;
  @override
  String? get url;
  @override
  String? get icon;
  @override
  String get category;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get amount;
  @override
  String get currency;
  @override
  String get billingCycle;
  @override
  int? get customDays;
  @override
  @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
  DateTime get nextBilling;
  @override
  @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
  DateTime get startedAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  DateTime? get cancelledAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  DateTime? get pausedAt;
  @override
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  DateTime? get pausedUntil;
  @override
  bool get isPaused;
  @override
  bool get autoRenew;
  @override
  String? get paymentMethod;
  @override
  String get contractDuration;
  @override
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  DateTime? get cancelBy;
  @override
  String get notes;
  @override
  List<String> get tags;
  @override
  @JsonKey(unknownEnumValue: SubscriptionVisibility.home)
  SubscriptionVisibility get visibility;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get monthlyAmount;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;

  /// Create a copy of TrackedSubscriptionOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TrackedSubscriptionOutImplCopyWith<_$TrackedSubscriptionOutImpl>
  get copyWith => throw _privateConstructorUsedError;
}

TrackedSubscriptionPauseInput _$TrackedSubscriptionPauseInputFromJson(
  Map<String, dynamic> json,
) {
  return _TrackedSubscriptionPauseInput.fromJson(json);
}

/// @nodoc
mixin _$TrackedSubscriptionPauseInput {
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
    includeIfNull: false,
  )
  DateTime? get pauseUntil => throw _privateConstructorUsedError;

  /// Serializes this TrackedSubscriptionPauseInput to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TrackedSubscriptionPauseInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TrackedSubscriptionPauseInputCopyWith<TrackedSubscriptionPauseInput>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TrackedSubscriptionPauseInputCopyWith<$Res> {
  factory $TrackedSubscriptionPauseInputCopyWith(
    TrackedSubscriptionPauseInput value,
    $Res Function(TrackedSubscriptionPauseInput) then,
  ) =
      _$TrackedSubscriptionPauseInputCopyWithImpl<
        $Res,
        TrackedSubscriptionPauseInput
      >;
  @useResult
  $Res call({
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
      includeIfNull: false,
    )
    DateTime? pauseUntil,
  });
}

/// @nodoc
class _$TrackedSubscriptionPauseInputCopyWithImpl<
  $Res,
  $Val extends TrackedSubscriptionPauseInput
>
    implements $TrackedSubscriptionPauseInputCopyWith<$Res> {
  _$TrackedSubscriptionPauseInputCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TrackedSubscriptionPauseInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? pauseUntil = freezed}) {
    return _then(
      _value.copyWith(
            pauseUntil: freezed == pauseUntil
                ? _value.pauseUntil
                : pauseUntil // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TrackedSubscriptionPauseInputImplCopyWith<$Res>
    implements $TrackedSubscriptionPauseInputCopyWith<$Res> {
  factory _$$TrackedSubscriptionPauseInputImplCopyWith(
    _$TrackedSubscriptionPauseInputImpl value,
    $Res Function(_$TrackedSubscriptionPauseInputImpl) then,
  ) = __$$TrackedSubscriptionPauseInputImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
      includeIfNull: false,
    )
    DateTime? pauseUntil,
  });
}

/// @nodoc
class __$$TrackedSubscriptionPauseInputImplCopyWithImpl<$Res>
    extends
        _$TrackedSubscriptionPauseInputCopyWithImpl<
          $Res,
          _$TrackedSubscriptionPauseInputImpl
        >
    implements _$$TrackedSubscriptionPauseInputImplCopyWith<$Res> {
  __$$TrackedSubscriptionPauseInputImplCopyWithImpl(
    _$TrackedSubscriptionPauseInputImpl _value,
    $Res Function(_$TrackedSubscriptionPauseInputImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TrackedSubscriptionPauseInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? pauseUntil = freezed}) {
    return _then(
      _$TrackedSubscriptionPauseInputImpl(
        pauseUntil: freezed == pauseUntil
            ? _value.pauseUntil
            : pauseUntil // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TrackedSubscriptionPauseInputImpl
    implements _TrackedSubscriptionPauseInput {
  const _$TrackedSubscriptionPauseInputImpl({
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
      includeIfNull: false,
    )
    this.pauseUntil,
  });

  factory _$TrackedSubscriptionPauseInputImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$TrackedSubscriptionPauseInputImplFromJson(json);

  @override
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
    includeIfNull: false,
  )
  final DateTime? pauseUntil;

  @override
  String toString() {
    return 'TrackedSubscriptionPauseInput(pauseUntil: $pauseUntil)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TrackedSubscriptionPauseInputImpl &&
            (identical(other.pauseUntil, pauseUntil) ||
                other.pauseUntil == pauseUntil));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, pauseUntil);

  /// Create a copy of TrackedSubscriptionPauseInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TrackedSubscriptionPauseInputImplCopyWith<
    _$TrackedSubscriptionPauseInputImpl
  >
  get copyWith =>
      __$$TrackedSubscriptionPauseInputImplCopyWithImpl<
        _$TrackedSubscriptionPauseInputImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TrackedSubscriptionPauseInputImplToJson(this);
  }
}

abstract class _TrackedSubscriptionPauseInput
    implements TrackedSubscriptionPauseInput {
  const factory _TrackedSubscriptionPauseInput({
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
      includeIfNull: false,
    )
    final DateTime? pauseUntil,
  }) = _$TrackedSubscriptionPauseInputImpl;

  factory _TrackedSubscriptionPauseInput.fromJson(Map<String, dynamic> json) =
      _$TrackedSubscriptionPauseInputImpl.fromJson;

  @override
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
    includeIfNull: false,
  )
  DateTime? get pauseUntil;

  /// Create a copy of TrackedSubscriptionPauseInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TrackedSubscriptionPauseInputImplCopyWith<
    _$TrackedSubscriptionPauseInputImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

PaginatedSubscriptions _$PaginatedSubscriptionsFromJson(
  Map<String, dynamic> json,
) {
  return _PaginatedSubscriptions.fromJson(json);
}

/// @nodoc
mixin _$PaginatedSubscriptions {
  List<TrackedSubscriptionOut> get data => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;

  /// Serializes this PaginatedSubscriptions to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PaginatedSubscriptions
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaginatedSubscriptionsCopyWith<PaginatedSubscriptions> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaginatedSubscriptionsCopyWith<$Res> {
  factory $PaginatedSubscriptionsCopyWith(
    PaginatedSubscriptions value,
    $Res Function(PaginatedSubscriptions) then,
  ) = _$PaginatedSubscriptionsCopyWithImpl<$Res, PaginatedSubscriptions>;
  @useResult
  $Res call({List<TrackedSubscriptionOut> data, int total});
}

/// @nodoc
class _$PaginatedSubscriptionsCopyWithImpl<
  $Res,
  $Val extends PaginatedSubscriptions
>
    implements $PaginatedSubscriptionsCopyWith<$Res> {
  _$PaginatedSubscriptionsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PaginatedSubscriptions
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? data = null, Object? total = null}) {
    return _then(
      _value.copyWith(
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<TrackedSubscriptionOut>,
            total: null == total
                ? _value.total
                : total // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PaginatedSubscriptionsImplCopyWith<$Res>
    implements $PaginatedSubscriptionsCopyWith<$Res> {
  factory _$$PaginatedSubscriptionsImplCopyWith(
    _$PaginatedSubscriptionsImpl value,
    $Res Function(_$PaginatedSubscriptionsImpl) then,
  ) = __$$PaginatedSubscriptionsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<TrackedSubscriptionOut> data, int total});
}

/// @nodoc
class __$$PaginatedSubscriptionsImplCopyWithImpl<$Res>
    extends
        _$PaginatedSubscriptionsCopyWithImpl<$Res, _$PaginatedSubscriptionsImpl>
    implements _$$PaginatedSubscriptionsImplCopyWith<$Res> {
  __$$PaginatedSubscriptionsImplCopyWithImpl(
    _$PaginatedSubscriptionsImpl _value,
    $Res Function(_$PaginatedSubscriptionsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PaginatedSubscriptions
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? data = null, Object? total = null}) {
    return _then(
      _$PaginatedSubscriptionsImpl(
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<TrackedSubscriptionOut>,
        total: null == total
            ? _value.total
            : total // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PaginatedSubscriptionsImpl implements _PaginatedSubscriptions {
  const _$PaginatedSubscriptionsImpl({
    final List<TrackedSubscriptionOut> data = const <TrackedSubscriptionOut>[],
    this.total = 0,
  }) : _data = data;

  factory _$PaginatedSubscriptionsImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaginatedSubscriptionsImplFromJson(json);

  final List<TrackedSubscriptionOut> _data;
  @override
  @JsonKey()
  List<TrackedSubscriptionOut> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  @JsonKey()
  final int total;

  @override
  String toString() {
    return 'PaginatedSubscriptions(data: $data, total: $total)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaginatedSubscriptionsImpl &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.total, total) || other.total == total));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_data),
    total,
  );

  /// Create a copy of PaginatedSubscriptions
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaginatedSubscriptionsImplCopyWith<_$PaginatedSubscriptionsImpl>
  get copyWith =>
      __$$PaginatedSubscriptionsImplCopyWithImpl<_$PaginatedSubscriptionsImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PaginatedSubscriptionsImplToJson(this);
  }
}

abstract class _PaginatedSubscriptions implements PaginatedSubscriptions {
  const factory _PaginatedSubscriptions({
    final List<TrackedSubscriptionOut> data,
    final int total,
  }) = _$PaginatedSubscriptionsImpl;

  factory _PaginatedSubscriptions.fromJson(Map<String, dynamic> json) =
      _$PaginatedSubscriptionsImpl.fromJson;

  @override
  List<TrackedSubscriptionOut> get data;
  @override
  int get total;

  /// Create a copy of PaginatedSubscriptions
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaginatedSubscriptionsImplCopyWith<_$PaginatedSubscriptionsImpl>
  get copyWith => throw _privateConstructorUsedError;
}

SubscriptionTrackerStats _$SubscriptionTrackerStatsFromJson(
  Map<String, dynamic> json,
) {
  return _SubscriptionTrackerStats.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionTrackerStats {
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get monthlyTotal => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get yearlyTotal => throw _privateConstructorUsedError;
  String? get primaryCurrency => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get lastMonthTotal => throw _privateConstructorUsedError;
  TrackedSubscriptionOut? get nextPayment => throw _privateConstructorUsedError;
  List<CategoryTotal> get byCategory => throw _privateConstructorUsedError;
  List<CurrencyTotal> get byCurrency => throw _privateConstructorUsedError;
  int get activeCount => throw _privateConstructorUsedError;
  int get cancelledCount => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionTrackerStats to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionTrackerStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionTrackerStatsCopyWith<SubscriptionTrackerStats> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionTrackerStatsCopyWith<$Res> {
  factory $SubscriptionTrackerStatsCopyWith(
    SubscriptionTrackerStats value,
    $Res Function(SubscriptionTrackerStats) then,
  ) = _$SubscriptionTrackerStatsCopyWithImpl<$Res, SubscriptionTrackerStats>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double monthlyTotal,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double yearlyTotal,
    String? primaryCurrency,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double lastMonthTotal,
    TrackedSubscriptionOut? nextPayment,
    List<CategoryTotal> byCategory,
    List<CurrencyTotal> byCurrency,
    int activeCount,
    int cancelledCount,
  });

  $TrackedSubscriptionOutCopyWith<$Res>? get nextPayment;
}

/// @nodoc
class _$SubscriptionTrackerStatsCopyWithImpl<
  $Res,
  $Val extends SubscriptionTrackerStats
>
    implements $SubscriptionTrackerStatsCopyWith<$Res> {
  _$SubscriptionTrackerStatsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionTrackerStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? monthlyTotal = null,
    Object? yearlyTotal = null,
    Object? primaryCurrency = freezed,
    Object? lastMonthTotal = null,
    Object? nextPayment = freezed,
    Object? byCategory = null,
    Object? byCurrency = null,
    Object? activeCount = null,
    Object? cancelledCount = null,
  }) {
    return _then(
      _value.copyWith(
            monthlyTotal: null == monthlyTotal
                ? _value.monthlyTotal
                : monthlyTotal // ignore: cast_nullable_to_non_nullable
                      as double,
            yearlyTotal: null == yearlyTotal
                ? _value.yearlyTotal
                : yearlyTotal // ignore: cast_nullable_to_non_nullable
                      as double,
            primaryCurrency: freezed == primaryCurrency
                ? _value.primaryCurrency
                : primaryCurrency // ignore: cast_nullable_to_non_nullable
                      as String?,
            lastMonthTotal: null == lastMonthTotal
                ? _value.lastMonthTotal
                : lastMonthTotal // ignore: cast_nullable_to_non_nullable
                      as double,
            nextPayment: freezed == nextPayment
                ? _value.nextPayment
                : nextPayment // ignore: cast_nullable_to_non_nullable
                      as TrackedSubscriptionOut?,
            byCategory: null == byCategory
                ? _value.byCategory
                : byCategory // ignore: cast_nullable_to_non_nullable
                      as List<CategoryTotal>,
            byCurrency: null == byCurrency
                ? _value.byCurrency
                : byCurrency // ignore: cast_nullable_to_non_nullable
                      as List<CurrencyTotal>,
            activeCount: null == activeCount
                ? _value.activeCount
                : activeCount // ignore: cast_nullable_to_non_nullable
                      as int,
            cancelledCount: null == cancelledCount
                ? _value.cancelledCount
                : cancelledCount // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }

  /// Create a copy of SubscriptionTrackerStats
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TrackedSubscriptionOutCopyWith<$Res>? get nextPayment {
    if (_value.nextPayment == null) {
      return null;
    }

    return $TrackedSubscriptionOutCopyWith<$Res>(_value.nextPayment!, (value) {
      return _then(_value.copyWith(nextPayment: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SubscriptionTrackerStatsImplCopyWith<$Res>
    implements $SubscriptionTrackerStatsCopyWith<$Res> {
  factory _$$SubscriptionTrackerStatsImplCopyWith(
    _$SubscriptionTrackerStatsImpl value,
    $Res Function(_$SubscriptionTrackerStatsImpl) then,
  ) = __$$SubscriptionTrackerStatsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double monthlyTotal,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double yearlyTotal,
    String? primaryCurrency,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double lastMonthTotal,
    TrackedSubscriptionOut? nextPayment,
    List<CategoryTotal> byCategory,
    List<CurrencyTotal> byCurrency,
    int activeCount,
    int cancelledCount,
  });

  @override
  $TrackedSubscriptionOutCopyWith<$Res>? get nextPayment;
}

/// @nodoc
class __$$SubscriptionTrackerStatsImplCopyWithImpl<$Res>
    extends
        _$SubscriptionTrackerStatsCopyWithImpl<
          $Res,
          _$SubscriptionTrackerStatsImpl
        >
    implements _$$SubscriptionTrackerStatsImplCopyWith<$Res> {
  __$$SubscriptionTrackerStatsImplCopyWithImpl(
    _$SubscriptionTrackerStatsImpl _value,
    $Res Function(_$SubscriptionTrackerStatsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubscriptionTrackerStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? monthlyTotal = null,
    Object? yearlyTotal = null,
    Object? primaryCurrency = freezed,
    Object? lastMonthTotal = null,
    Object? nextPayment = freezed,
    Object? byCategory = null,
    Object? byCurrency = null,
    Object? activeCount = null,
    Object? cancelledCount = null,
  }) {
    return _then(
      _$SubscriptionTrackerStatsImpl(
        monthlyTotal: null == monthlyTotal
            ? _value.monthlyTotal
            : monthlyTotal // ignore: cast_nullable_to_non_nullable
                  as double,
        yearlyTotal: null == yearlyTotal
            ? _value.yearlyTotal
            : yearlyTotal // ignore: cast_nullable_to_non_nullable
                  as double,
        primaryCurrency: freezed == primaryCurrency
            ? _value.primaryCurrency
            : primaryCurrency // ignore: cast_nullable_to_non_nullable
                  as String?,
        lastMonthTotal: null == lastMonthTotal
            ? _value.lastMonthTotal
            : lastMonthTotal // ignore: cast_nullable_to_non_nullable
                  as double,
        nextPayment: freezed == nextPayment
            ? _value.nextPayment
            : nextPayment // ignore: cast_nullable_to_non_nullable
                  as TrackedSubscriptionOut?,
        byCategory: null == byCategory
            ? _value._byCategory
            : byCategory // ignore: cast_nullable_to_non_nullable
                  as List<CategoryTotal>,
        byCurrency: null == byCurrency
            ? _value._byCurrency
            : byCurrency // ignore: cast_nullable_to_non_nullable
                  as List<CurrencyTotal>,
        activeCount: null == activeCount
            ? _value.activeCount
            : activeCount // ignore: cast_nullable_to_non_nullable
                  as int,
        cancelledCount: null == cancelledCount
            ? _value.cancelledCount
            : cancelledCount // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$SubscriptionTrackerStatsImpl extends _SubscriptionTrackerStats {
  const _$SubscriptionTrackerStatsImpl({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.monthlyTotal = 0,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.yearlyTotal = 0,
    this.primaryCurrency,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.lastMonthTotal = 0,
    this.nextPayment,
    final List<CategoryTotal> byCategory = const <CategoryTotal>[],
    final List<CurrencyTotal> byCurrency = const <CurrencyTotal>[],
    this.activeCount = 0,
    this.cancelledCount = 0,
  }) : _byCategory = byCategory,
       _byCurrency = byCurrency,
       super._();

  factory _$SubscriptionTrackerStatsImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionTrackerStatsImplFromJson(json);

  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double monthlyTotal;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double yearlyTotal;
  @override
  final String? primaryCurrency;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double lastMonthTotal;
  @override
  final TrackedSubscriptionOut? nextPayment;
  final List<CategoryTotal> _byCategory;
  @override
  @JsonKey()
  List<CategoryTotal> get byCategory {
    if (_byCategory is EqualUnmodifiableListView) return _byCategory;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_byCategory);
  }

  final List<CurrencyTotal> _byCurrency;
  @override
  @JsonKey()
  List<CurrencyTotal> get byCurrency {
    if (_byCurrency is EqualUnmodifiableListView) return _byCurrency;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_byCurrency);
  }

  @override
  @JsonKey()
  final int activeCount;
  @override
  @JsonKey()
  final int cancelledCount;

  @override
  String toString() {
    return 'SubscriptionTrackerStats(monthlyTotal: $monthlyTotal, yearlyTotal: $yearlyTotal, primaryCurrency: $primaryCurrency, lastMonthTotal: $lastMonthTotal, nextPayment: $nextPayment, byCategory: $byCategory, byCurrency: $byCurrency, activeCount: $activeCount, cancelledCount: $cancelledCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionTrackerStatsImpl &&
            (identical(other.monthlyTotal, monthlyTotal) ||
                other.monthlyTotal == monthlyTotal) &&
            (identical(other.yearlyTotal, yearlyTotal) ||
                other.yearlyTotal == yearlyTotal) &&
            (identical(other.primaryCurrency, primaryCurrency) ||
                other.primaryCurrency == primaryCurrency) &&
            (identical(other.lastMonthTotal, lastMonthTotal) ||
                other.lastMonthTotal == lastMonthTotal) &&
            (identical(other.nextPayment, nextPayment) ||
                other.nextPayment == nextPayment) &&
            const DeepCollectionEquality().equals(
              other._byCategory,
              _byCategory,
            ) &&
            const DeepCollectionEquality().equals(
              other._byCurrency,
              _byCurrency,
            ) &&
            (identical(other.activeCount, activeCount) ||
                other.activeCount == activeCount) &&
            (identical(other.cancelledCount, cancelledCount) ||
                other.cancelledCount == cancelledCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    monthlyTotal,
    yearlyTotal,
    primaryCurrency,
    lastMonthTotal,
    nextPayment,
    const DeepCollectionEquality().hash(_byCategory),
    const DeepCollectionEquality().hash(_byCurrency),
    activeCount,
    cancelledCount,
  );

  /// Create a copy of SubscriptionTrackerStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionTrackerStatsImplCopyWith<_$SubscriptionTrackerStatsImpl>
  get copyWith =>
      __$$SubscriptionTrackerStatsImplCopyWithImpl<
        _$SubscriptionTrackerStatsImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionTrackerStatsImplToJson(this);
  }
}

abstract class _SubscriptionTrackerStats extends SubscriptionTrackerStats {
  const factory _SubscriptionTrackerStats({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double monthlyTotal,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double yearlyTotal,
    final String? primaryCurrency,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double lastMonthTotal,
    final TrackedSubscriptionOut? nextPayment,
    final List<CategoryTotal> byCategory,
    final List<CurrencyTotal> byCurrency,
    final int activeCount,
    final int cancelledCount,
  }) = _$SubscriptionTrackerStatsImpl;
  const _SubscriptionTrackerStats._() : super._();

  factory _SubscriptionTrackerStats.fromJson(Map<String, dynamic> json) =
      _$SubscriptionTrackerStatsImpl.fromJson;

  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get monthlyTotal;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get yearlyTotal;
  @override
  String? get primaryCurrency;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get lastMonthTotal;
  @override
  TrackedSubscriptionOut? get nextPayment;
  @override
  List<CategoryTotal> get byCategory;
  @override
  List<CurrencyTotal> get byCurrency;
  @override
  int get activeCount;
  @override
  int get cancelledCount;

  /// Create a copy of SubscriptionTrackerStats
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionTrackerStatsImplCopyWith<_$SubscriptionTrackerStatsImpl>
  get copyWith => throw _privateConstructorUsedError;
}

CategoryTotal _$CategoryTotalFromJson(Map<String, dynamic> json) {
  return _CategoryTotal.fromJson(json);
}

/// @nodoc
mixin _$CategoryTotal {
  String get category => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get monthlyTotal => throw _privateConstructorUsedError;
  int get count => throw _privateConstructorUsedError;

  /// Serializes this CategoryTotal to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CategoryTotal
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CategoryTotalCopyWith<CategoryTotal> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoryTotalCopyWith<$Res> {
  factory $CategoryTotalCopyWith(
    CategoryTotal value,
    $Res Function(CategoryTotal) then,
  ) = _$CategoryTotalCopyWithImpl<$Res, CategoryTotal>;
  @useResult
  $Res call({
    String category,
    String currency,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double monthlyTotal,
    int count,
  });
}

/// @nodoc
class _$CategoryTotalCopyWithImpl<$Res, $Val extends CategoryTotal>
    implements $CategoryTotalCopyWith<$Res> {
  _$CategoryTotalCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CategoryTotal
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? category = null,
    Object? currency = null,
    Object? monthlyTotal = null,
    Object? count = null,
  }) {
    return _then(
      _value.copyWith(
            category: null == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            monthlyTotal: null == monthlyTotal
                ? _value.monthlyTotal
                : monthlyTotal // ignore: cast_nullable_to_non_nullable
                      as double,
            count: null == count
                ? _value.count
                : count // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CategoryTotalImplCopyWith<$Res>
    implements $CategoryTotalCopyWith<$Res> {
  factory _$$CategoryTotalImplCopyWith(
    _$CategoryTotalImpl value,
    $Res Function(_$CategoryTotalImpl) then,
  ) = __$$CategoryTotalImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String category,
    String currency,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double monthlyTotal,
    int count,
  });
}

/// @nodoc
class __$$CategoryTotalImplCopyWithImpl<$Res>
    extends _$CategoryTotalCopyWithImpl<$Res, _$CategoryTotalImpl>
    implements _$$CategoryTotalImplCopyWith<$Res> {
  __$$CategoryTotalImplCopyWithImpl(
    _$CategoryTotalImpl _value,
    $Res Function(_$CategoryTotalImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CategoryTotal
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? category = null,
    Object? currency = null,
    Object? monthlyTotal = null,
    Object? count = null,
  }) {
    return _then(
      _$CategoryTotalImpl(
        category: null == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        monthlyTotal: null == monthlyTotal
            ? _value.monthlyTotal
            : monthlyTotal // ignore: cast_nullable_to_non_nullable
                  as double,
        count: null == count
            ? _value.count
            : count // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CategoryTotalImpl implements _CategoryTotal {
  const _$CategoryTotalImpl({
    required this.category,
    this.currency = '',
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.monthlyTotal = 0,
    this.count = 0,
  });

  factory _$CategoryTotalImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryTotalImplFromJson(json);

  @override
  final String category;
  @override
  @JsonKey()
  final String currency;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double monthlyTotal;
  @override
  @JsonKey()
  final int count;

  @override
  String toString() {
    return 'CategoryTotal(category: $category, currency: $currency, monthlyTotal: $monthlyTotal, count: $count)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryTotalImpl &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.monthlyTotal, monthlyTotal) ||
                other.monthlyTotal == monthlyTotal) &&
            (identical(other.count, count) || other.count == count));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, category, currency, monthlyTotal, count);

  /// Create a copy of CategoryTotal
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CategoryTotalImplCopyWith<_$CategoryTotalImpl> get copyWith =>
      __$$CategoryTotalImplCopyWithImpl<_$CategoryTotalImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CategoryTotalImplToJson(this);
  }
}

abstract class _CategoryTotal implements CategoryTotal {
  const factory _CategoryTotal({
    required final String category,
    final String currency,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double monthlyTotal,
    final int count,
  }) = _$CategoryTotalImpl;

  factory _CategoryTotal.fromJson(Map<String, dynamic> json) =
      _$CategoryTotalImpl.fromJson;

  @override
  String get category;
  @override
  String get currency;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get monthlyTotal;
  @override
  int get count;

  /// Create a copy of CategoryTotal
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CategoryTotalImplCopyWith<_$CategoryTotalImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CurrencyTotal _$CurrencyTotalFromJson(Map<String, dynamic> json) {
  return _CurrencyTotal.fromJson(json);
}

/// @nodoc
mixin _$CurrencyTotal {
  String get currency => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get monthlyTotal => throw _privateConstructorUsedError;

  /// Only sent by `GET /subscriptions/stats`.
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get yearlyTotal => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get lastMonthTotal => throw _privateConstructorUsedError;
  int get count => throw _privateConstructorUsedError;

  /// Serializes this CurrencyTotal to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CurrencyTotal
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CurrencyTotalCopyWith<CurrencyTotal> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CurrencyTotalCopyWith<$Res> {
  factory $CurrencyTotalCopyWith(
    CurrencyTotal value,
    $Res Function(CurrencyTotal) then,
  ) = _$CurrencyTotalCopyWithImpl<$Res, CurrencyTotal>;
  @useResult
  $Res call({
    String currency,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double monthlyTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? yearlyTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? lastMonthTotal,
    int count,
  });
}

/// @nodoc
class _$CurrencyTotalCopyWithImpl<$Res, $Val extends CurrencyTotal>
    implements $CurrencyTotalCopyWith<$Res> {
  _$CurrencyTotalCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CurrencyTotal
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currency = null,
    Object? monthlyTotal = null,
    Object? yearlyTotal = freezed,
    Object? lastMonthTotal = freezed,
    Object? count = null,
  }) {
    return _then(
      _value.copyWith(
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            monthlyTotal: null == monthlyTotal
                ? _value.monthlyTotal
                : monthlyTotal // ignore: cast_nullable_to_non_nullable
                      as double,
            yearlyTotal: freezed == yearlyTotal
                ? _value.yearlyTotal
                : yearlyTotal // ignore: cast_nullable_to_non_nullable
                      as double?,
            lastMonthTotal: freezed == lastMonthTotal
                ? _value.lastMonthTotal
                : lastMonthTotal // ignore: cast_nullable_to_non_nullable
                      as double?,
            count: null == count
                ? _value.count
                : count // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CurrencyTotalImplCopyWith<$Res>
    implements $CurrencyTotalCopyWith<$Res> {
  factory _$$CurrencyTotalImplCopyWith(
    _$CurrencyTotalImpl value,
    $Res Function(_$CurrencyTotalImpl) then,
  ) = __$$CurrencyTotalImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String currency,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double monthlyTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? yearlyTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? lastMonthTotal,
    int count,
  });
}

/// @nodoc
class __$$CurrencyTotalImplCopyWithImpl<$Res>
    extends _$CurrencyTotalCopyWithImpl<$Res, _$CurrencyTotalImpl>
    implements _$$CurrencyTotalImplCopyWith<$Res> {
  __$$CurrencyTotalImplCopyWithImpl(
    _$CurrencyTotalImpl _value,
    $Res Function(_$CurrencyTotalImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CurrencyTotal
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currency = null,
    Object? monthlyTotal = null,
    Object? yearlyTotal = freezed,
    Object? lastMonthTotal = freezed,
    Object? count = null,
  }) {
    return _then(
      _$CurrencyTotalImpl(
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        monthlyTotal: null == monthlyTotal
            ? _value.monthlyTotal
            : monthlyTotal // ignore: cast_nullable_to_non_nullable
                  as double,
        yearlyTotal: freezed == yearlyTotal
            ? _value.yearlyTotal
            : yearlyTotal // ignore: cast_nullable_to_non_nullable
                  as double?,
        lastMonthTotal: freezed == lastMonthTotal
            ? _value.lastMonthTotal
            : lastMonthTotal // ignore: cast_nullable_to_non_nullable
                  as double?,
        count: null == count
            ? _value.count
            : count // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CurrencyTotalImpl implements _CurrencyTotal {
  const _$CurrencyTotalImpl({
    required this.currency,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.monthlyTotal = 0,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    this.yearlyTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    this.lastMonthTotal,
    this.count = 0,
  });

  factory _$CurrencyTotalImpl.fromJson(Map<String, dynamic> json) =>
      _$$CurrencyTotalImplFromJson(json);

  @override
  final String currency;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double monthlyTotal;

  /// Only sent by `GET /subscriptions/stats`.
  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  final double? yearlyTotal;
  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  final double? lastMonthTotal;
  @override
  @JsonKey()
  final int count;

  @override
  String toString() {
    return 'CurrencyTotal(currency: $currency, monthlyTotal: $monthlyTotal, yearlyTotal: $yearlyTotal, lastMonthTotal: $lastMonthTotal, count: $count)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CurrencyTotalImpl &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.monthlyTotal, monthlyTotal) ||
                other.monthlyTotal == monthlyTotal) &&
            (identical(other.yearlyTotal, yearlyTotal) ||
                other.yearlyTotal == yearlyTotal) &&
            (identical(other.lastMonthTotal, lastMonthTotal) ||
                other.lastMonthTotal == lastMonthTotal) &&
            (identical(other.count, count) || other.count == count));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    currency,
    monthlyTotal,
    yearlyTotal,
    lastMonthTotal,
    count,
  );

  /// Create a copy of CurrencyTotal
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CurrencyTotalImplCopyWith<_$CurrencyTotalImpl> get copyWith =>
      __$$CurrencyTotalImplCopyWithImpl<_$CurrencyTotalImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CurrencyTotalImplToJson(this);
  }
}

abstract class _CurrencyTotal implements CurrencyTotal {
  const factory _CurrencyTotal({
    required final String currency,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double monthlyTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    final double? yearlyTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    final double? lastMonthTotal,
    final int count,
  }) = _$CurrencyTotalImpl;

  factory _CurrencyTotal.fromJson(Map<String, dynamic> json) =
      _$CurrencyTotalImpl.fromJson;

  @override
  String get currency;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get monthlyTotal;

  /// Only sent by `GET /subscriptions/stats`.
  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get yearlyTotal;
  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get lastMonthTotal;
  @override
  int get count;

  /// Create a copy of CurrencyTotal
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CurrencyTotalImplCopyWith<_$CurrencyTotalImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MonthlySpend _$MonthlySpendFromJson(Map<String, dynamic> json) {
  return _MonthlySpend.fromJson(json);
}

/// @nodoc
mixin _$MonthlySpend {
  String get month => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get total => throw _privateConstructorUsedError;
  List<MonthlySpendAmount> get byCurrency => throw _privateConstructorUsedError;

  /// Serializes this MonthlySpend to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MonthlySpend
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MonthlySpendCopyWith<MonthlySpend> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MonthlySpendCopyWith<$Res> {
  factory $MonthlySpendCopyWith(
    MonthlySpend value,
    $Res Function(MonthlySpend) then,
  ) = _$MonthlySpendCopyWithImpl<$Res, MonthlySpend>;
  @useResult
  $Res call({
    String month,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double total,
    List<MonthlySpendAmount> byCurrency,
  });
}

/// @nodoc
class _$MonthlySpendCopyWithImpl<$Res, $Val extends MonthlySpend>
    implements $MonthlySpendCopyWith<$Res> {
  _$MonthlySpendCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MonthlySpend
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? month = null,
    Object? total = null,
    Object? byCurrency = null,
  }) {
    return _then(
      _value.copyWith(
            month: null == month
                ? _value.month
                : month // ignore: cast_nullable_to_non_nullable
                      as String,
            total: null == total
                ? _value.total
                : total // ignore: cast_nullable_to_non_nullable
                      as double,
            byCurrency: null == byCurrency
                ? _value.byCurrency
                : byCurrency // ignore: cast_nullable_to_non_nullable
                      as List<MonthlySpendAmount>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MonthlySpendImplCopyWith<$Res>
    implements $MonthlySpendCopyWith<$Res> {
  factory _$$MonthlySpendImplCopyWith(
    _$MonthlySpendImpl value,
    $Res Function(_$MonthlySpendImpl) then,
  ) = __$$MonthlySpendImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String month,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double total,
    List<MonthlySpendAmount> byCurrency,
  });
}

/// @nodoc
class __$$MonthlySpendImplCopyWithImpl<$Res>
    extends _$MonthlySpendCopyWithImpl<$Res, _$MonthlySpendImpl>
    implements _$$MonthlySpendImplCopyWith<$Res> {
  __$$MonthlySpendImplCopyWithImpl(
    _$MonthlySpendImpl _value,
    $Res Function(_$MonthlySpendImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MonthlySpend
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? month = null,
    Object? total = null,
    Object? byCurrency = null,
  }) {
    return _then(
      _$MonthlySpendImpl(
        month: null == month
            ? _value.month
            : month // ignore: cast_nullable_to_non_nullable
                  as String,
        total: null == total
            ? _value.total
            : total // ignore: cast_nullable_to_non_nullable
                  as double,
        byCurrency: null == byCurrency
            ? _value._byCurrency
            : byCurrency // ignore: cast_nullable_to_non_nullable
                  as List<MonthlySpendAmount>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$MonthlySpendImpl extends _MonthlySpend {
  const _$MonthlySpendImpl({
    required this.month,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.total = 0,
    final List<MonthlySpendAmount> byCurrency = const <MonthlySpendAmount>[],
  }) : _byCurrency = byCurrency,
       super._();

  factory _$MonthlySpendImpl.fromJson(Map<String, dynamic> json) =>
      _$$MonthlySpendImplFromJson(json);

  @override
  final String month;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double total;
  final List<MonthlySpendAmount> _byCurrency;
  @override
  @JsonKey()
  List<MonthlySpendAmount> get byCurrency {
    if (_byCurrency is EqualUnmodifiableListView) return _byCurrency;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_byCurrency);
  }

  @override
  String toString() {
    return 'MonthlySpend(month: $month, total: $total, byCurrency: $byCurrency)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MonthlySpendImpl &&
            (identical(other.month, month) || other.month == month) &&
            (identical(other.total, total) || other.total == total) &&
            const DeepCollectionEquality().equals(
              other._byCurrency,
              _byCurrency,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    month,
    total,
    const DeepCollectionEquality().hash(_byCurrency),
  );

  /// Create a copy of MonthlySpend
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MonthlySpendImplCopyWith<_$MonthlySpendImpl> get copyWith =>
      __$$MonthlySpendImplCopyWithImpl<_$MonthlySpendImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MonthlySpendImplToJson(this);
  }
}

abstract class _MonthlySpend extends MonthlySpend {
  const factory _MonthlySpend({
    required final String month,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double total,
    final List<MonthlySpendAmount> byCurrency,
  }) = _$MonthlySpendImpl;
  const _MonthlySpend._() : super._();

  factory _MonthlySpend.fromJson(Map<String, dynamic> json) =
      _$MonthlySpendImpl.fromJson;

  @override
  String get month;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get total;
  @override
  List<MonthlySpendAmount> get byCurrency;

  /// Create a copy of MonthlySpend
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MonthlySpendImplCopyWith<_$MonthlySpendImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MonthlySpendAmount _$MonthlySpendAmountFromJson(Map<String, dynamic> json) {
  return _MonthlySpendAmount.fromJson(json);
}

/// @nodoc
mixin _$MonthlySpendAmount {
  String get currency => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get total => throw _privateConstructorUsedError;

  /// Serializes this MonthlySpendAmount to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MonthlySpendAmount
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MonthlySpendAmountCopyWith<MonthlySpendAmount> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MonthlySpendAmountCopyWith<$Res> {
  factory $MonthlySpendAmountCopyWith(
    MonthlySpendAmount value,
    $Res Function(MonthlySpendAmount) then,
  ) = _$MonthlySpendAmountCopyWithImpl<$Res, MonthlySpendAmount>;
  @useResult
  $Res call({
    String currency,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double total,
  });
}

/// @nodoc
class _$MonthlySpendAmountCopyWithImpl<$Res, $Val extends MonthlySpendAmount>
    implements $MonthlySpendAmountCopyWith<$Res> {
  _$MonthlySpendAmountCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MonthlySpendAmount
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? currency = null, Object? total = null}) {
    return _then(
      _value.copyWith(
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            total: null == total
                ? _value.total
                : total // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MonthlySpendAmountImplCopyWith<$Res>
    implements $MonthlySpendAmountCopyWith<$Res> {
  factory _$$MonthlySpendAmountImplCopyWith(
    _$MonthlySpendAmountImpl value,
    $Res Function(_$MonthlySpendAmountImpl) then,
  ) = __$$MonthlySpendAmountImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String currency,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double total,
  });
}

/// @nodoc
class __$$MonthlySpendAmountImplCopyWithImpl<$Res>
    extends _$MonthlySpendAmountCopyWithImpl<$Res, _$MonthlySpendAmountImpl>
    implements _$$MonthlySpendAmountImplCopyWith<$Res> {
  __$$MonthlySpendAmountImplCopyWithImpl(
    _$MonthlySpendAmountImpl _value,
    $Res Function(_$MonthlySpendAmountImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MonthlySpendAmount
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? currency = null, Object? total = null}) {
    return _then(
      _$MonthlySpendAmountImpl(
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        total: null == total
            ? _value.total
            : total // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MonthlySpendAmountImpl implements _MonthlySpendAmount {
  const _$MonthlySpendAmountImpl({
    required this.currency,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.total = 0,
  });

  factory _$MonthlySpendAmountImpl.fromJson(Map<String, dynamic> json) =>
      _$$MonthlySpendAmountImplFromJson(json);

  @override
  final String currency;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double total;

  @override
  String toString() {
    return 'MonthlySpendAmount(currency: $currency, total: $total)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MonthlySpendAmountImpl &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.total, total) || other.total == total));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, currency, total);

  /// Create a copy of MonthlySpendAmount
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MonthlySpendAmountImplCopyWith<_$MonthlySpendAmountImpl> get copyWith =>
      __$$MonthlySpendAmountImplCopyWithImpl<_$MonthlySpendAmountImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MonthlySpendAmountImplToJson(this);
  }
}

abstract class _MonthlySpendAmount implements MonthlySpendAmount {
  const factory _MonthlySpendAmount({
    required final String currency,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double total,
  }) = _$MonthlySpendAmountImpl;

  factory _MonthlySpendAmount.fromJson(Map<String, dynamic> json) =
      _$MonthlySpendAmountImpl.fromJson;

  @override
  String get currency;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get total;

  /// Create a copy of MonthlySpendAmount
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MonthlySpendAmountImplCopyWith<_$MonthlySpendAmountImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SubscriptionRenewalForecast _$SubscriptionRenewalForecastFromJson(
  Map<String, dynamic> json,
) {
  return _SubscriptionRenewalForecast.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionRenewalForecast {
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  DateTime? get nextBilling => throw _privateConstructorUsedError;
  int get daysUntil => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get monthlyAmount => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get annualizedAmount => throw _privateConstructorUsedError;
  String? get currency => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionRenewalForecast to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionRenewalForecast
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionRenewalForecastCopyWith<SubscriptionRenewalForecast>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionRenewalForecastCopyWith<$Res> {
  factory $SubscriptionRenewalForecastCopyWith(
    SubscriptionRenewalForecast value,
    $Res Function(SubscriptionRenewalForecast) then,
  ) =
      _$SubscriptionRenewalForecastCopyWithImpl<
        $Res,
        SubscriptionRenewalForecast
      >;
  @useResult
  $Res call({
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? nextBilling,
    int daysUntil,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double monthlyAmount,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double annualizedAmount,
    String? currency,
  });
}

/// @nodoc
class _$SubscriptionRenewalForecastCopyWithImpl<
  $Res,
  $Val extends SubscriptionRenewalForecast
>
    implements $SubscriptionRenewalForecastCopyWith<$Res> {
  _$SubscriptionRenewalForecastCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionRenewalForecast
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? nextBilling = freezed,
    Object? daysUntil = null,
    Object? monthlyAmount = null,
    Object? annualizedAmount = null,
    Object? currency = freezed,
  }) {
    return _then(
      _value.copyWith(
            nextBilling: freezed == nextBilling
                ? _value.nextBilling
                : nextBilling // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            daysUntil: null == daysUntil
                ? _value.daysUntil
                : daysUntil // ignore: cast_nullable_to_non_nullable
                      as int,
            monthlyAmount: null == monthlyAmount
                ? _value.monthlyAmount
                : monthlyAmount // ignore: cast_nullable_to_non_nullable
                      as double,
            annualizedAmount: null == annualizedAmount
                ? _value.annualizedAmount
                : annualizedAmount // ignore: cast_nullable_to_non_nullable
                      as double,
            currency: freezed == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SubscriptionRenewalForecastImplCopyWith<$Res>
    implements $SubscriptionRenewalForecastCopyWith<$Res> {
  factory _$$SubscriptionRenewalForecastImplCopyWith(
    _$SubscriptionRenewalForecastImpl value,
    $Res Function(_$SubscriptionRenewalForecastImpl) then,
  ) = __$$SubscriptionRenewalForecastImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? nextBilling,
    int daysUntil,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double monthlyAmount,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double annualizedAmount,
    String? currency,
  });
}

/// @nodoc
class __$$SubscriptionRenewalForecastImplCopyWithImpl<$Res>
    extends
        _$SubscriptionRenewalForecastCopyWithImpl<
          $Res,
          _$SubscriptionRenewalForecastImpl
        >
    implements _$$SubscriptionRenewalForecastImplCopyWith<$Res> {
  __$$SubscriptionRenewalForecastImplCopyWithImpl(
    _$SubscriptionRenewalForecastImpl _value,
    $Res Function(_$SubscriptionRenewalForecastImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubscriptionRenewalForecast
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? nextBilling = freezed,
    Object? daysUntil = null,
    Object? monthlyAmount = null,
    Object? annualizedAmount = null,
    Object? currency = freezed,
  }) {
    return _then(
      _$SubscriptionRenewalForecastImpl(
        nextBilling: freezed == nextBilling
            ? _value.nextBilling
            : nextBilling // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        daysUntil: null == daysUntil
            ? _value.daysUntil
            : daysUntil // ignore: cast_nullable_to_non_nullable
                  as int,
        monthlyAmount: null == monthlyAmount
            ? _value.monthlyAmount
            : monthlyAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        annualizedAmount: null == annualizedAmount
            ? _value.annualizedAmount
            : annualizedAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        currency: freezed == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionRenewalForecastImpl
    implements _SubscriptionRenewalForecast {
  const _$SubscriptionRenewalForecastImpl({
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    this.nextBilling,
    this.daysUntil = 0,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.monthlyAmount = 0,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.annualizedAmount = 0,
    this.currency,
  });

  factory _$SubscriptionRenewalForecastImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$SubscriptionRenewalForecastImplFromJson(json);

  @override
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  final DateTime? nextBilling;
  @override
  @JsonKey()
  final int daysUntil;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double monthlyAmount;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double annualizedAmount;
  @override
  final String? currency;

  @override
  String toString() {
    return 'SubscriptionRenewalForecast(nextBilling: $nextBilling, daysUntil: $daysUntil, monthlyAmount: $monthlyAmount, annualizedAmount: $annualizedAmount, currency: $currency)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionRenewalForecastImpl &&
            (identical(other.nextBilling, nextBilling) ||
                other.nextBilling == nextBilling) &&
            (identical(other.daysUntil, daysUntil) ||
                other.daysUntil == daysUntil) &&
            (identical(other.monthlyAmount, monthlyAmount) ||
                other.monthlyAmount == monthlyAmount) &&
            (identical(other.annualizedAmount, annualizedAmount) ||
                other.annualizedAmount == annualizedAmount) &&
            (identical(other.currency, currency) ||
                other.currency == currency));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    nextBilling,
    daysUntil,
    monthlyAmount,
    annualizedAmount,
    currency,
  );

  /// Create a copy of SubscriptionRenewalForecast
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionRenewalForecastImplCopyWith<_$SubscriptionRenewalForecastImpl>
  get copyWith =>
      __$$SubscriptionRenewalForecastImplCopyWithImpl<
        _$SubscriptionRenewalForecastImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionRenewalForecastImplToJson(this);
  }
}

abstract class _SubscriptionRenewalForecast
    implements SubscriptionRenewalForecast {
  const factory _SubscriptionRenewalForecast({
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    final DateTime? nextBilling,
    final int daysUntil,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double monthlyAmount,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double annualizedAmount,
    final String? currency,
  }) = _$SubscriptionRenewalForecastImpl;

  factory _SubscriptionRenewalForecast.fromJson(Map<String, dynamic> json) =
      _$SubscriptionRenewalForecastImpl.fromJson;

  @override
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  DateTime? get nextBilling;
  @override
  int get daysUntil;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get monthlyAmount;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get annualizedAmount;
  @override
  String? get currency;

  /// Create a copy of SubscriptionRenewalForecast
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionRenewalForecastImplCopyWith<_$SubscriptionRenewalForecastImpl>
  get copyWith => throw _privateConstructorUsedError;
}

SubscriptionPriceEventOut _$SubscriptionPriceEventOutFromJson(
  Map<String, dynamic> json,
) {
  return _SubscriptionPriceEventOut.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionPriceEventOut {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get amount => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  String get billingCycle => throw _privateConstructorUsedError;
  int? get customDays => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionPriceEventOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionPriceEventOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionPriceEventOutCopyWith<SubscriptionPriceEventOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionPriceEventOutCopyWith<$Res> {
  factory $SubscriptionPriceEventOutCopyWith(
    SubscriptionPriceEventOut value,
    $Res Function(SubscriptionPriceEventOut) then,
  ) = _$SubscriptionPriceEventOutCopyWithImpl<$Res, SubscriptionPriceEventOut>;
  @useResult
  $Res call({
    String id,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double amount,
    String currency,
    String billingCycle,
    int? customDays,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? createdAt,
  });
}

/// @nodoc
class _$SubscriptionPriceEventOutCopyWithImpl<
  $Res,
  $Val extends SubscriptionPriceEventOut
>
    implements $SubscriptionPriceEventOutCopyWith<$Res> {
  _$SubscriptionPriceEventOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionPriceEventOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? amount = null,
    Object? currency = null,
    Object? billingCycle = null,
    Object? customDays = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as double,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            billingCycle: null == billingCycle
                ? _value.billingCycle
                : billingCycle // ignore: cast_nullable_to_non_nullable
                      as String,
            customDays: freezed == customDays
                ? _value.customDays
                : customDays // ignore: cast_nullable_to_non_nullable
                      as int?,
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
abstract class _$$SubscriptionPriceEventOutImplCopyWith<$Res>
    implements $SubscriptionPriceEventOutCopyWith<$Res> {
  factory _$$SubscriptionPriceEventOutImplCopyWith(
    _$SubscriptionPriceEventOutImpl value,
    $Res Function(_$SubscriptionPriceEventOutImpl) then,
  ) = __$$SubscriptionPriceEventOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double amount,
    String currency,
    String billingCycle,
    int? customDays,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? createdAt,
  });
}

/// @nodoc
class __$$SubscriptionPriceEventOutImplCopyWithImpl<$Res>
    extends
        _$SubscriptionPriceEventOutCopyWithImpl<
          $Res,
          _$SubscriptionPriceEventOutImpl
        >
    implements _$$SubscriptionPriceEventOutImplCopyWith<$Res> {
  __$$SubscriptionPriceEventOutImplCopyWithImpl(
    _$SubscriptionPriceEventOutImpl _value,
    $Res Function(_$SubscriptionPriceEventOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubscriptionPriceEventOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? amount = null,
    Object? currency = null,
    Object? billingCycle = null,
    Object? customDays = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$SubscriptionPriceEventOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        billingCycle: null == billingCycle
            ? _value.billingCycle
            : billingCycle // ignore: cast_nullable_to_non_nullable
                  as String,
        customDays: freezed == customDays
            ? _value.customDays
            : customDays // ignore: cast_nullable_to_non_nullable
                  as int?,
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
class _$SubscriptionPriceEventOutImpl implements _SubscriptionPriceEventOut {
  const _$SubscriptionPriceEventOutImpl({
    required this.id,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.amount = 0,
    this.currency = 'USD',
    this.billingCycle = 'monthly',
    this.customDays,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    this.createdAt,
  });

  factory _$SubscriptionPriceEventOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionPriceEventOutImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double amount;
  @override
  @JsonKey()
  final String currency;
  @override
  @JsonKey()
  final String billingCycle;
  @override
  final int? customDays;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;

  @override
  String toString() {
    return 'SubscriptionPriceEventOut(id: $id, amount: $amount, currency: $currency, billingCycle: $billingCycle, customDays: $customDays, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionPriceEventOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.billingCycle, billingCycle) ||
                other.billingCycle == billingCycle) &&
            (identical(other.customDays, customDays) ||
                other.customDays == customDays) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    amount,
    currency,
    billingCycle,
    customDays,
    createdAt,
  );

  /// Create a copy of SubscriptionPriceEventOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionPriceEventOutImplCopyWith<_$SubscriptionPriceEventOutImpl>
  get copyWith =>
      __$$SubscriptionPriceEventOutImplCopyWithImpl<
        _$SubscriptionPriceEventOutImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionPriceEventOutImplToJson(this);
  }
}

abstract class _SubscriptionPriceEventOut implements SubscriptionPriceEventOut {
  const factory _SubscriptionPriceEventOut({
    required final String id,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double amount,
    final String currency,
    final String billingCycle,
    final int? customDays,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    final DateTime? createdAt,
  }) = _$SubscriptionPriceEventOutImpl;

  factory _SubscriptionPriceEventOut.fromJson(Map<String, dynamic> json) =
      _$SubscriptionPriceEventOutImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get amount;
  @override
  String get currency;
  @override
  String get billingCycle;
  @override
  int? get customDays;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;

  /// Create a copy of SubscriptionPriceEventOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionPriceEventOutImplCopyWith<_$SubscriptionPriceEventOutImpl>
  get copyWith => throw _privateConstructorUsedError;
}

SubscriptionActivityEventOut _$SubscriptionActivityEventOutFromJson(
  Map<String, dynamic> json,
) {
  return _SubscriptionActivityEventOut.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionActivityEventOut {
  String get id => throw _privateConstructorUsedError;
  String get eventType => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _activityMetadataFromJson, toJson: _activityMetadataToJson)
  Map<String, dynamic> get metadata => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionActivityEventOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionActivityEventOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionActivityEventOutCopyWith<SubscriptionActivityEventOut>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionActivityEventOutCopyWith<$Res> {
  factory $SubscriptionActivityEventOutCopyWith(
    SubscriptionActivityEventOut value,
    $Res Function(SubscriptionActivityEventOut) then,
  ) =
      _$SubscriptionActivityEventOutCopyWithImpl<
        $Res,
        SubscriptionActivityEventOut
      >;
  @useResult
  $Res call({
    String id,
    String eventType,
    String message,
    @JsonKey(
      fromJson: _activityMetadataFromJson,
      toJson: _activityMetadataToJson,
    )
    Map<String, dynamic> metadata,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? createdAt,
  });
}

/// @nodoc
class _$SubscriptionActivityEventOutCopyWithImpl<
  $Res,
  $Val extends SubscriptionActivityEventOut
>
    implements $SubscriptionActivityEventOutCopyWith<$Res> {
  _$SubscriptionActivityEventOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionActivityEventOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? eventType = null,
    Object? message = null,
    Object? metadata = null,
    Object? createdAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            eventType: null == eventType
                ? _value.eventType
                : eventType // ignore: cast_nullable_to_non_nullable
                      as String,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            metadata: null == metadata
                ? _value.metadata
                : metadata // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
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
abstract class _$$SubscriptionActivityEventOutImplCopyWith<$Res>
    implements $SubscriptionActivityEventOutCopyWith<$Res> {
  factory _$$SubscriptionActivityEventOutImplCopyWith(
    _$SubscriptionActivityEventOutImpl value,
    $Res Function(_$SubscriptionActivityEventOutImpl) then,
  ) = __$$SubscriptionActivityEventOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String eventType,
    String message,
    @JsonKey(
      fromJson: _activityMetadataFromJson,
      toJson: _activityMetadataToJson,
    )
    Map<String, dynamic> metadata,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? createdAt,
  });
}

/// @nodoc
class __$$SubscriptionActivityEventOutImplCopyWithImpl<$Res>
    extends
        _$SubscriptionActivityEventOutCopyWithImpl<
          $Res,
          _$SubscriptionActivityEventOutImpl
        >
    implements _$$SubscriptionActivityEventOutImplCopyWith<$Res> {
  __$$SubscriptionActivityEventOutImplCopyWithImpl(
    _$SubscriptionActivityEventOutImpl _value,
    $Res Function(_$SubscriptionActivityEventOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubscriptionActivityEventOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? eventType = null,
    Object? message = null,
    Object? metadata = null,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$SubscriptionActivityEventOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        eventType: null == eventType
            ? _value.eventType
            : eventType // ignore: cast_nullable_to_non_nullable
                  as String,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        metadata: null == metadata
            ? _value._metadata
            : metadata // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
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
class _$SubscriptionActivityEventOutImpl
    implements _SubscriptionActivityEventOut {
  const _$SubscriptionActivityEventOutImpl({
    required this.id,
    required this.eventType,
    this.message = '',
    @JsonKey(
      fromJson: _activityMetadataFromJson,
      toJson: _activityMetadataToJson,
    )
    final Map<String, dynamic> metadata = const <String, dynamic>{},
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    this.createdAt,
  }) : _metadata = metadata;

  factory _$SubscriptionActivityEventOutImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$SubscriptionActivityEventOutImplFromJson(json);

  @override
  final String id;
  @override
  final String eventType;
  @override
  @JsonKey()
  final String message;
  final Map<String, dynamic> _metadata;
  @override
  @JsonKey(fromJson: _activityMetadataFromJson, toJson: _activityMetadataToJson)
  Map<String, dynamic> get metadata {
    if (_metadata is EqualUnmodifiableMapView) return _metadata;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_metadata);
  }

  @override
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;

  @override
  String toString() {
    return 'SubscriptionActivityEventOut(id: $id, eventType: $eventType, message: $message, metadata: $metadata, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionActivityEventOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.eventType, eventType) ||
                other.eventType == eventType) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    eventType,
    message,
    const DeepCollectionEquality().hash(_metadata),
    createdAt,
  );

  /// Create a copy of SubscriptionActivityEventOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionActivityEventOutImplCopyWith<
    _$SubscriptionActivityEventOutImpl
  >
  get copyWith =>
      __$$SubscriptionActivityEventOutImplCopyWithImpl<
        _$SubscriptionActivityEventOutImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionActivityEventOutImplToJson(this);
  }
}

abstract class _SubscriptionActivityEventOut
    implements SubscriptionActivityEventOut {
  const factory _SubscriptionActivityEventOut({
    required final String id,
    required final String eventType,
    final String message,
    @JsonKey(
      fromJson: _activityMetadataFromJson,
      toJson: _activityMetadataToJson,
    )
    final Map<String, dynamic> metadata,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    final DateTime? createdAt,
  }) = _$SubscriptionActivityEventOutImpl;

  factory _SubscriptionActivityEventOut.fromJson(Map<String, dynamic> json) =
      _$SubscriptionActivityEventOutImpl.fromJson;

  @override
  String get id;
  @override
  String get eventType;
  @override
  String get message;
  @override
  @JsonKey(fromJson: _activityMetadataFromJson, toJson: _activityMetadataToJson)
  Map<String, dynamic> get metadata;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;

  /// Create a copy of SubscriptionActivityEventOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionActivityEventOutImplCopyWith<
    _$SubscriptionActivityEventOutImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

SubscriptionDetailInsights _$SubscriptionDetailInsightsFromJson(
  Map<String, dynamic> json,
) {
  return _SubscriptionDetailInsights.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionDetailInsights {
  SubscriptionRenewalForecast get renewalForecast =>
      throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  DateTime? get cancelReminder => throw _privateConstructorUsedError;
  String get paymentHealth => throw _privateConstructorUsedError;
  SubscriptionDocumentsSummary get documents =>
      throw _privateConstructorUsedError;
  List<SubscriptionPriceEventOut> get priceHistory =>
      throw _privateConstructorUsedError;
  List<SubscriptionActivityEventOut> get activity =>
      throw _privateConstructorUsedError;

  /// Serializes this SubscriptionDetailInsights to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionDetailInsights
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionDetailInsightsCopyWith<SubscriptionDetailInsights>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionDetailInsightsCopyWith<$Res> {
  factory $SubscriptionDetailInsightsCopyWith(
    SubscriptionDetailInsights value,
    $Res Function(SubscriptionDetailInsights) then,
  ) =
      _$SubscriptionDetailInsightsCopyWithImpl<
        $Res,
        SubscriptionDetailInsights
      >;
  @useResult
  $Res call({
    SubscriptionRenewalForecast renewalForecast,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? cancelReminder,
    String paymentHealth,
    SubscriptionDocumentsSummary documents,
    List<SubscriptionPriceEventOut> priceHistory,
    List<SubscriptionActivityEventOut> activity,
  });

  $SubscriptionRenewalForecastCopyWith<$Res> get renewalForecast;
  $SubscriptionDocumentsSummaryCopyWith<$Res> get documents;
}

/// @nodoc
class _$SubscriptionDetailInsightsCopyWithImpl<
  $Res,
  $Val extends SubscriptionDetailInsights
>
    implements $SubscriptionDetailInsightsCopyWith<$Res> {
  _$SubscriptionDetailInsightsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionDetailInsights
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? renewalForecast = null,
    Object? cancelReminder = freezed,
    Object? paymentHealth = null,
    Object? documents = null,
    Object? priceHistory = null,
    Object? activity = null,
  }) {
    return _then(
      _value.copyWith(
            renewalForecast: null == renewalForecast
                ? _value.renewalForecast
                : renewalForecast // ignore: cast_nullable_to_non_nullable
                      as SubscriptionRenewalForecast,
            cancelReminder: freezed == cancelReminder
                ? _value.cancelReminder
                : cancelReminder // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            paymentHealth: null == paymentHealth
                ? _value.paymentHealth
                : paymentHealth // ignore: cast_nullable_to_non_nullable
                      as String,
            documents: null == documents
                ? _value.documents
                : documents // ignore: cast_nullable_to_non_nullable
                      as SubscriptionDocumentsSummary,
            priceHistory: null == priceHistory
                ? _value.priceHistory
                : priceHistory // ignore: cast_nullable_to_non_nullable
                      as List<SubscriptionPriceEventOut>,
            activity: null == activity
                ? _value.activity
                : activity // ignore: cast_nullable_to_non_nullable
                      as List<SubscriptionActivityEventOut>,
          )
          as $Val,
    );
  }

  /// Create a copy of SubscriptionDetailInsights
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SubscriptionRenewalForecastCopyWith<$Res> get renewalForecast {
    return $SubscriptionRenewalForecastCopyWith<$Res>(_value.renewalForecast, (
      value,
    ) {
      return _then(_value.copyWith(renewalForecast: value) as $Val);
    });
  }

  /// Create a copy of SubscriptionDetailInsights
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SubscriptionDocumentsSummaryCopyWith<$Res> get documents {
    return $SubscriptionDocumentsSummaryCopyWith<$Res>(_value.documents, (
      value,
    ) {
      return _then(_value.copyWith(documents: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SubscriptionDetailInsightsImplCopyWith<$Res>
    implements $SubscriptionDetailInsightsCopyWith<$Res> {
  factory _$$SubscriptionDetailInsightsImplCopyWith(
    _$SubscriptionDetailInsightsImpl value,
    $Res Function(_$SubscriptionDetailInsightsImpl) then,
  ) = __$$SubscriptionDetailInsightsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    SubscriptionRenewalForecast renewalForecast,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? cancelReminder,
    String paymentHealth,
    SubscriptionDocumentsSummary documents,
    List<SubscriptionPriceEventOut> priceHistory,
    List<SubscriptionActivityEventOut> activity,
  });

  @override
  $SubscriptionRenewalForecastCopyWith<$Res> get renewalForecast;
  @override
  $SubscriptionDocumentsSummaryCopyWith<$Res> get documents;
}

/// @nodoc
class __$$SubscriptionDetailInsightsImplCopyWithImpl<$Res>
    extends
        _$SubscriptionDetailInsightsCopyWithImpl<
          $Res,
          _$SubscriptionDetailInsightsImpl
        >
    implements _$$SubscriptionDetailInsightsImplCopyWith<$Res> {
  __$$SubscriptionDetailInsightsImplCopyWithImpl(
    _$SubscriptionDetailInsightsImpl _value,
    $Res Function(_$SubscriptionDetailInsightsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubscriptionDetailInsights
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? renewalForecast = null,
    Object? cancelReminder = freezed,
    Object? paymentHealth = null,
    Object? documents = null,
    Object? priceHistory = null,
    Object? activity = null,
  }) {
    return _then(
      _$SubscriptionDetailInsightsImpl(
        renewalForecast: null == renewalForecast
            ? _value.renewalForecast
            : renewalForecast // ignore: cast_nullable_to_non_nullable
                  as SubscriptionRenewalForecast,
        cancelReminder: freezed == cancelReminder
            ? _value.cancelReminder
            : cancelReminder // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        paymentHealth: null == paymentHealth
            ? _value.paymentHealth
            : paymentHealth // ignore: cast_nullable_to_non_nullable
                  as String,
        documents: null == documents
            ? _value.documents
            : documents // ignore: cast_nullable_to_non_nullable
                  as SubscriptionDocumentsSummary,
        priceHistory: null == priceHistory
            ? _value._priceHistory
            : priceHistory // ignore: cast_nullable_to_non_nullable
                  as List<SubscriptionPriceEventOut>,
        activity: null == activity
            ? _value._activity
            : activity // ignore: cast_nullable_to_non_nullable
                  as List<SubscriptionActivityEventOut>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionDetailInsightsImpl implements _SubscriptionDetailInsights {
  const _$SubscriptionDetailInsightsImpl({
    this.renewalForecast = const SubscriptionRenewalForecast(),
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    this.cancelReminder,
    this.paymentHealth = '',
    this.documents = const SubscriptionDocumentsSummary(),
    final List<SubscriptionPriceEventOut> priceHistory =
        const <SubscriptionPriceEventOut>[],
    final List<SubscriptionActivityEventOut> activity =
        const <SubscriptionActivityEventOut>[],
  }) : _priceHistory = priceHistory,
       _activity = activity;

  factory _$SubscriptionDetailInsightsImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$SubscriptionDetailInsightsImplFromJson(json);

  @override
  @JsonKey()
  final SubscriptionRenewalForecast renewalForecast;
  @override
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  final DateTime? cancelReminder;
  @override
  @JsonKey()
  final String paymentHealth;
  @override
  @JsonKey()
  final SubscriptionDocumentsSummary documents;
  final List<SubscriptionPriceEventOut> _priceHistory;
  @override
  @JsonKey()
  List<SubscriptionPriceEventOut> get priceHistory {
    if (_priceHistory is EqualUnmodifiableListView) return _priceHistory;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_priceHistory);
  }

  final List<SubscriptionActivityEventOut> _activity;
  @override
  @JsonKey()
  List<SubscriptionActivityEventOut> get activity {
    if (_activity is EqualUnmodifiableListView) return _activity;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_activity);
  }

  @override
  String toString() {
    return 'SubscriptionDetailInsights(renewalForecast: $renewalForecast, cancelReminder: $cancelReminder, paymentHealth: $paymentHealth, documents: $documents, priceHistory: $priceHistory, activity: $activity)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionDetailInsightsImpl &&
            (identical(other.renewalForecast, renewalForecast) ||
                other.renewalForecast == renewalForecast) &&
            (identical(other.cancelReminder, cancelReminder) ||
                other.cancelReminder == cancelReminder) &&
            (identical(other.paymentHealth, paymentHealth) ||
                other.paymentHealth == paymentHealth) &&
            (identical(other.documents, documents) ||
                other.documents == documents) &&
            const DeepCollectionEquality().equals(
              other._priceHistory,
              _priceHistory,
            ) &&
            const DeepCollectionEquality().equals(other._activity, _activity));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    renewalForecast,
    cancelReminder,
    paymentHealth,
    documents,
    const DeepCollectionEquality().hash(_priceHistory),
    const DeepCollectionEquality().hash(_activity),
  );

  /// Create a copy of SubscriptionDetailInsights
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionDetailInsightsImplCopyWith<_$SubscriptionDetailInsightsImpl>
  get copyWith =>
      __$$SubscriptionDetailInsightsImplCopyWithImpl<
        _$SubscriptionDetailInsightsImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionDetailInsightsImplToJson(this);
  }
}

abstract class _SubscriptionDetailInsights
    implements SubscriptionDetailInsights {
  const factory _SubscriptionDetailInsights({
    final SubscriptionRenewalForecast renewalForecast,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    final DateTime? cancelReminder,
    final String paymentHealth,
    final SubscriptionDocumentsSummary documents,
    final List<SubscriptionPriceEventOut> priceHistory,
    final List<SubscriptionActivityEventOut> activity,
  }) = _$SubscriptionDetailInsightsImpl;

  factory _SubscriptionDetailInsights.fromJson(Map<String, dynamic> json) =
      _$SubscriptionDetailInsightsImpl.fromJson;

  @override
  SubscriptionRenewalForecast get renewalForecast;
  @override
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  DateTime? get cancelReminder;
  @override
  String get paymentHealth;
  @override
  SubscriptionDocumentsSummary get documents;
  @override
  List<SubscriptionPriceEventOut> get priceHistory;
  @override
  List<SubscriptionActivityEventOut> get activity;

  /// Create a copy of SubscriptionDetailInsights
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionDetailInsightsImplCopyWith<_$SubscriptionDetailInsightsImpl>
  get copyWith => throw _privateConstructorUsedError;
}

SubscriptionDocumentOut _$SubscriptionDocumentOutFromJson(
  Map<String, dynamic> json,
) {
  return _SubscriptionDocumentOut.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionDocumentOut {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get documentType => throw _privateConstructorUsedError;
  String? get url => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  DateTime? get documentDate => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionDocumentOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionDocumentOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionDocumentOutCopyWith<SubscriptionDocumentOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionDocumentOutCopyWith<$Res> {
  factory $SubscriptionDocumentOutCopyWith(
    SubscriptionDocumentOut value,
    $Res Function(SubscriptionDocumentOut) then,
  ) = _$SubscriptionDocumentOutCopyWithImpl<$Res, SubscriptionDocumentOut>;
  @useResult
  $Res call({
    String id,
    String title,
    String documentType,
    String? url,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? documentDate,
    String notes,
  });
}

/// @nodoc
class _$SubscriptionDocumentOutCopyWithImpl<
  $Res,
  $Val extends SubscriptionDocumentOut
>
    implements $SubscriptionDocumentOutCopyWith<$Res> {
  _$SubscriptionDocumentOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionDocumentOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? documentType = null,
    Object? url = freezed,
    Object? documentDate = freezed,
    Object? notes = null,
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
            documentType: null == documentType
                ? _value.documentType
                : documentType // ignore: cast_nullable_to_non_nullable
                      as String,
            url: freezed == url
                ? _value.url
                : url // ignore: cast_nullable_to_non_nullable
                      as String?,
            documentDate: freezed == documentDate
                ? _value.documentDate
                : documentDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SubscriptionDocumentOutImplCopyWith<$Res>
    implements $SubscriptionDocumentOutCopyWith<$Res> {
  factory _$$SubscriptionDocumentOutImplCopyWith(
    _$SubscriptionDocumentOutImpl value,
    $Res Function(_$SubscriptionDocumentOutImpl) then,
  ) = __$$SubscriptionDocumentOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String title,
    String documentType,
    String? url,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? documentDate,
    String notes,
  });
}

/// @nodoc
class __$$SubscriptionDocumentOutImplCopyWithImpl<$Res>
    extends
        _$SubscriptionDocumentOutCopyWithImpl<
          $Res,
          _$SubscriptionDocumentOutImpl
        >
    implements _$$SubscriptionDocumentOutImplCopyWith<$Res> {
  __$$SubscriptionDocumentOutImplCopyWithImpl(
    _$SubscriptionDocumentOutImpl _value,
    $Res Function(_$SubscriptionDocumentOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubscriptionDocumentOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? documentType = null,
    Object? url = freezed,
    Object? documentDate = freezed,
    Object? notes = null,
  }) {
    return _then(
      _$SubscriptionDocumentOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        documentType: null == documentType
            ? _value.documentType
            : documentType // ignore: cast_nullable_to_non_nullable
                  as String,
        url: freezed == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String?,
        documentDate: freezed == documentDate
            ? _value.documentDate
            : documentDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionDocumentOutImpl implements _SubscriptionDocumentOut {
  const _$SubscriptionDocumentOutImpl({
    required this.id,
    required this.title,
    this.documentType = 'document',
    this.url,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    this.documentDate,
    this.notes = '',
  });

  factory _$SubscriptionDocumentOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionDocumentOutImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  @JsonKey()
  final String documentType;
  @override
  final String? url;
  @override
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  final DateTime? documentDate;
  @override
  @JsonKey()
  final String notes;

  @override
  String toString() {
    return 'SubscriptionDocumentOut(id: $id, title: $title, documentType: $documentType, url: $url, documentDate: $documentDate, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionDocumentOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.documentType, documentType) ||
                other.documentType == documentType) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.documentDate, documentDate) ||
                other.documentDate == documentDate) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    title,
    documentType,
    url,
    documentDate,
    notes,
  );

  /// Create a copy of SubscriptionDocumentOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionDocumentOutImplCopyWith<_$SubscriptionDocumentOutImpl>
  get copyWith =>
      __$$SubscriptionDocumentOutImplCopyWithImpl<
        _$SubscriptionDocumentOutImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionDocumentOutImplToJson(this);
  }
}

abstract class _SubscriptionDocumentOut implements SubscriptionDocumentOut {
  const factory _SubscriptionDocumentOut({
    required final String id,
    required final String title,
    final String documentType,
    final String? url,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    final DateTime? documentDate,
    final String notes,
  }) = _$SubscriptionDocumentOutImpl;

  factory _SubscriptionDocumentOut.fromJson(Map<String, dynamic> json) =
      _$SubscriptionDocumentOutImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get documentType;
  @override
  String? get url;
  @override
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  DateTime? get documentDate;
  @override
  String get notes;

  /// Create a copy of SubscriptionDocumentOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionDocumentOutImplCopyWith<_$SubscriptionDocumentOutImpl>
  get copyWith => throw _privateConstructorUsedError;
}

SubscriptionDocumentCreate _$SubscriptionDocumentCreateFromJson(
  Map<String, dynamic> json,
) {
  return _SubscriptionDocumentCreate.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionDocumentCreate {
  String get title => throw _privateConstructorUsedError;
  String get documentType => throw _privateConstructorUsedError;
  String? get url => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  DateTime? get documentDate => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionDocumentCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionDocumentCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionDocumentCreateCopyWith<SubscriptionDocumentCreate>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionDocumentCreateCopyWith<$Res> {
  factory $SubscriptionDocumentCreateCopyWith(
    SubscriptionDocumentCreate value,
    $Res Function(SubscriptionDocumentCreate) then,
  ) =
      _$SubscriptionDocumentCreateCopyWithImpl<
        $Res,
        SubscriptionDocumentCreate
      >;
  @useResult
  $Res call({
    String title,
    String documentType,
    String? url,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? documentDate,
    String notes,
  });
}

/// @nodoc
class _$SubscriptionDocumentCreateCopyWithImpl<
  $Res,
  $Val extends SubscriptionDocumentCreate
>
    implements $SubscriptionDocumentCreateCopyWith<$Res> {
  _$SubscriptionDocumentCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionDocumentCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? documentType = null,
    Object? url = freezed,
    Object? documentDate = freezed,
    Object? notes = null,
  }) {
    return _then(
      _value.copyWith(
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            documentType: null == documentType
                ? _value.documentType
                : documentType // ignore: cast_nullable_to_non_nullable
                      as String,
            url: freezed == url
                ? _value.url
                : url // ignore: cast_nullable_to_non_nullable
                      as String?,
            documentDate: freezed == documentDate
                ? _value.documentDate
                : documentDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SubscriptionDocumentCreateImplCopyWith<$Res>
    implements $SubscriptionDocumentCreateCopyWith<$Res> {
  factory _$$SubscriptionDocumentCreateImplCopyWith(
    _$SubscriptionDocumentCreateImpl value,
    $Res Function(_$SubscriptionDocumentCreateImpl) then,
  ) = __$$SubscriptionDocumentCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String title,
    String documentType,
    String? url,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? documentDate,
    String notes,
  });
}

/// @nodoc
class __$$SubscriptionDocumentCreateImplCopyWithImpl<$Res>
    extends
        _$SubscriptionDocumentCreateCopyWithImpl<
          $Res,
          _$SubscriptionDocumentCreateImpl
        >
    implements _$$SubscriptionDocumentCreateImplCopyWith<$Res> {
  __$$SubscriptionDocumentCreateImplCopyWithImpl(
    _$SubscriptionDocumentCreateImpl _value,
    $Res Function(_$SubscriptionDocumentCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubscriptionDocumentCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? documentType = null,
    Object? url = freezed,
    Object? documentDate = freezed,
    Object? notes = null,
  }) {
    return _then(
      _$SubscriptionDocumentCreateImpl(
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        documentType: null == documentType
            ? _value.documentType
            : documentType // ignore: cast_nullable_to_non_nullable
                  as String,
        url: freezed == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String?,
        documentDate: freezed == documentDate
            ? _value.documentDate
            : documentDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionDocumentCreateImpl implements _SubscriptionDocumentCreate {
  const _$SubscriptionDocumentCreateImpl({
    required this.title,
    this.documentType = 'document',
    this.url,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    this.documentDate,
    this.notes = '',
  });

  factory _$SubscriptionDocumentCreateImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$SubscriptionDocumentCreateImplFromJson(json);

  @override
  final String title;
  @override
  @JsonKey()
  final String documentType;
  @override
  final String? url;
  @override
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  final DateTime? documentDate;
  @override
  @JsonKey()
  final String notes;

  @override
  String toString() {
    return 'SubscriptionDocumentCreate(title: $title, documentType: $documentType, url: $url, documentDate: $documentDate, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionDocumentCreateImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.documentType, documentType) ||
                other.documentType == documentType) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.documentDate, documentDate) ||
                other.documentDate == documentDate) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, title, documentType, url, documentDate, notes);

  /// Create a copy of SubscriptionDocumentCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionDocumentCreateImplCopyWith<_$SubscriptionDocumentCreateImpl>
  get copyWith =>
      __$$SubscriptionDocumentCreateImplCopyWithImpl<
        _$SubscriptionDocumentCreateImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionDocumentCreateImplToJson(this);
  }
}

abstract class _SubscriptionDocumentCreate
    implements SubscriptionDocumentCreate {
  const factory _SubscriptionDocumentCreate({
    required final String title,
    final String documentType,
    final String? url,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    final DateTime? documentDate,
    final String notes,
  }) = _$SubscriptionDocumentCreateImpl;

  factory _SubscriptionDocumentCreate.fromJson(Map<String, dynamic> json) =
      _$SubscriptionDocumentCreateImpl.fromJson;

  @override
  String get title;
  @override
  String get documentType;
  @override
  String? get url;
  @override
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  DateTime? get documentDate;
  @override
  String get notes;

  /// Create a copy of SubscriptionDocumentCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionDocumentCreateImplCopyWith<_$SubscriptionDocumentCreateImpl>
  get copyWith => throw _privateConstructorUsedError;
}

SubscriptionDocumentsSummary _$SubscriptionDocumentsSummaryFromJson(
  Map<String, dynamic> json,
) {
  return _SubscriptionDocumentsSummary.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionDocumentsSummary {
  int get count => throw _privateConstructorUsedError;
  SubscriptionDocumentOut? get latest => throw _privateConstructorUsedError;
  List<SubscriptionDocumentOut> get documents =>
      throw _privateConstructorUsedError;

  /// Serializes this SubscriptionDocumentsSummary to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionDocumentsSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionDocumentsSummaryCopyWith<SubscriptionDocumentsSummary>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionDocumentsSummaryCopyWith<$Res> {
  factory $SubscriptionDocumentsSummaryCopyWith(
    SubscriptionDocumentsSummary value,
    $Res Function(SubscriptionDocumentsSummary) then,
  ) =
      _$SubscriptionDocumentsSummaryCopyWithImpl<
        $Res,
        SubscriptionDocumentsSummary
      >;
  @useResult
  $Res call({
    int count,
    SubscriptionDocumentOut? latest,
    List<SubscriptionDocumentOut> documents,
  });

  $SubscriptionDocumentOutCopyWith<$Res>? get latest;
}

/// @nodoc
class _$SubscriptionDocumentsSummaryCopyWithImpl<
  $Res,
  $Val extends SubscriptionDocumentsSummary
>
    implements $SubscriptionDocumentsSummaryCopyWith<$Res> {
  _$SubscriptionDocumentsSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionDocumentsSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? count = null,
    Object? latest = freezed,
    Object? documents = null,
  }) {
    return _then(
      _value.copyWith(
            count: null == count
                ? _value.count
                : count // ignore: cast_nullable_to_non_nullable
                      as int,
            latest: freezed == latest
                ? _value.latest
                : latest // ignore: cast_nullable_to_non_nullable
                      as SubscriptionDocumentOut?,
            documents: null == documents
                ? _value.documents
                : documents // ignore: cast_nullable_to_non_nullable
                      as List<SubscriptionDocumentOut>,
          )
          as $Val,
    );
  }

  /// Create a copy of SubscriptionDocumentsSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SubscriptionDocumentOutCopyWith<$Res>? get latest {
    if (_value.latest == null) {
      return null;
    }

    return $SubscriptionDocumentOutCopyWith<$Res>(_value.latest!, (value) {
      return _then(_value.copyWith(latest: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SubscriptionDocumentsSummaryImplCopyWith<$Res>
    implements $SubscriptionDocumentsSummaryCopyWith<$Res> {
  factory _$$SubscriptionDocumentsSummaryImplCopyWith(
    _$SubscriptionDocumentsSummaryImpl value,
    $Res Function(_$SubscriptionDocumentsSummaryImpl) then,
  ) = __$$SubscriptionDocumentsSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int count,
    SubscriptionDocumentOut? latest,
    List<SubscriptionDocumentOut> documents,
  });

  @override
  $SubscriptionDocumentOutCopyWith<$Res>? get latest;
}

/// @nodoc
class __$$SubscriptionDocumentsSummaryImplCopyWithImpl<$Res>
    extends
        _$SubscriptionDocumentsSummaryCopyWithImpl<
          $Res,
          _$SubscriptionDocumentsSummaryImpl
        >
    implements _$$SubscriptionDocumentsSummaryImplCopyWith<$Res> {
  __$$SubscriptionDocumentsSummaryImplCopyWithImpl(
    _$SubscriptionDocumentsSummaryImpl _value,
    $Res Function(_$SubscriptionDocumentsSummaryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubscriptionDocumentsSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? count = null,
    Object? latest = freezed,
    Object? documents = null,
  }) {
    return _then(
      _$SubscriptionDocumentsSummaryImpl(
        count: null == count
            ? _value.count
            : count // ignore: cast_nullable_to_non_nullable
                  as int,
        latest: freezed == latest
            ? _value.latest
            : latest // ignore: cast_nullable_to_non_nullable
                  as SubscriptionDocumentOut?,
        documents: null == documents
            ? _value._documents
            : documents // ignore: cast_nullable_to_non_nullable
                  as List<SubscriptionDocumentOut>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionDocumentsSummaryImpl
    implements _SubscriptionDocumentsSummary {
  const _$SubscriptionDocumentsSummaryImpl({
    this.count = 0,
    this.latest,
    final List<SubscriptionDocumentOut> documents =
        const <SubscriptionDocumentOut>[],
  }) : _documents = documents;

  factory _$SubscriptionDocumentsSummaryImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$SubscriptionDocumentsSummaryImplFromJson(json);

  @override
  @JsonKey()
  final int count;
  @override
  final SubscriptionDocumentOut? latest;
  final List<SubscriptionDocumentOut> _documents;
  @override
  @JsonKey()
  List<SubscriptionDocumentOut> get documents {
    if (_documents is EqualUnmodifiableListView) return _documents;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_documents);
  }

  @override
  String toString() {
    return 'SubscriptionDocumentsSummary(count: $count, latest: $latest, documents: $documents)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionDocumentsSummaryImpl &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.latest, latest) || other.latest == latest) &&
            const DeepCollectionEquality().equals(
              other._documents,
              _documents,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    count,
    latest,
    const DeepCollectionEquality().hash(_documents),
  );

  /// Create a copy of SubscriptionDocumentsSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionDocumentsSummaryImplCopyWith<
    _$SubscriptionDocumentsSummaryImpl
  >
  get copyWith =>
      __$$SubscriptionDocumentsSummaryImplCopyWithImpl<
        _$SubscriptionDocumentsSummaryImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionDocumentsSummaryImplToJson(this);
  }
}

abstract class _SubscriptionDocumentsSummary
    implements SubscriptionDocumentsSummary {
  const factory _SubscriptionDocumentsSummary({
    final int count,
    final SubscriptionDocumentOut? latest,
    final List<SubscriptionDocumentOut> documents,
  }) = _$SubscriptionDocumentsSummaryImpl;

  factory _SubscriptionDocumentsSummary.fromJson(Map<String, dynamic> json) =
      _$SubscriptionDocumentsSummaryImpl.fromJson;

  @override
  int get count;
  @override
  SubscriptionDocumentOut? get latest;
  @override
  List<SubscriptionDocumentOut> get documents;

  /// Create a copy of SubscriptionDocumentsSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionDocumentsSummaryImplCopyWith<
    _$SubscriptionDocumentsSummaryImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

SubscriptionRadarBucket _$SubscriptionRadarBucketFromJson(
  Map<String, dynamic> json,
) {
  return _SubscriptionRadarBucket.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionRadarBucket {
  int get days => throw _privateConstructorUsedError;
  int get count => throw _privateConstructorUsedError;
  List<CurrencyTotal> get byCurrency => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionRadarBucket to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionRadarBucket
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionRadarBucketCopyWith<SubscriptionRadarBucket> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionRadarBucketCopyWith<$Res> {
  factory $SubscriptionRadarBucketCopyWith(
    SubscriptionRadarBucket value,
    $Res Function(SubscriptionRadarBucket) then,
  ) = _$SubscriptionRadarBucketCopyWithImpl<$Res, SubscriptionRadarBucket>;
  @useResult
  $Res call({int days, int count, List<CurrencyTotal> byCurrency});
}

/// @nodoc
class _$SubscriptionRadarBucketCopyWithImpl<
  $Res,
  $Val extends SubscriptionRadarBucket
>
    implements $SubscriptionRadarBucketCopyWith<$Res> {
  _$SubscriptionRadarBucketCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionRadarBucket
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? days = null,
    Object? count = null,
    Object? byCurrency = null,
  }) {
    return _then(
      _value.copyWith(
            days: null == days
                ? _value.days
                : days // ignore: cast_nullable_to_non_nullable
                      as int,
            count: null == count
                ? _value.count
                : count // ignore: cast_nullable_to_non_nullable
                      as int,
            byCurrency: null == byCurrency
                ? _value.byCurrency
                : byCurrency // ignore: cast_nullable_to_non_nullable
                      as List<CurrencyTotal>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SubscriptionRadarBucketImplCopyWith<$Res>
    implements $SubscriptionRadarBucketCopyWith<$Res> {
  factory _$$SubscriptionRadarBucketImplCopyWith(
    _$SubscriptionRadarBucketImpl value,
    $Res Function(_$SubscriptionRadarBucketImpl) then,
  ) = __$$SubscriptionRadarBucketImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int days, int count, List<CurrencyTotal> byCurrency});
}

/// @nodoc
class __$$SubscriptionRadarBucketImplCopyWithImpl<$Res>
    extends
        _$SubscriptionRadarBucketCopyWithImpl<
          $Res,
          _$SubscriptionRadarBucketImpl
        >
    implements _$$SubscriptionRadarBucketImplCopyWith<$Res> {
  __$$SubscriptionRadarBucketImplCopyWithImpl(
    _$SubscriptionRadarBucketImpl _value,
    $Res Function(_$SubscriptionRadarBucketImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubscriptionRadarBucket
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? days = null,
    Object? count = null,
    Object? byCurrency = null,
  }) {
    return _then(
      _$SubscriptionRadarBucketImpl(
        days: null == days
            ? _value.days
            : days // ignore: cast_nullable_to_non_nullable
                  as int,
        count: null == count
            ? _value.count
            : count // ignore: cast_nullable_to_non_nullable
                  as int,
        byCurrency: null == byCurrency
            ? _value._byCurrency
            : byCurrency // ignore: cast_nullable_to_non_nullable
                  as List<CurrencyTotal>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionRadarBucketImpl implements _SubscriptionRadarBucket {
  const _$SubscriptionRadarBucketImpl({
    this.days = 0,
    this.count = 0,
    final List<CurrencyTotal> byCurrency = const <CurrencyTotal>[],
  }) : _byCurrency = byCurrency;

  factory _$SubscriptionRadarBucketImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionRadarBucketImplFromJson(json);

  @override
  @JsonKey()
  final int days;
  @override
  @JsonKey()
  final int count;
  final List<CurrencyTotal> _byCurrency;
  @override
  @JsonKey()
  List<CurrencyTotal> get byCurrency {
    if (_byCurrency is EqualUnmodifiableListView) return _byCurrency;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_byCurrency);
  }

  @override
  String toString() {
    return 'SubscriptionRadarBucket(days: $days, count: $count, byCurrency: $byCurrency)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionRadarBucketImpl &&
            (identical(other.days, days) || other.days == days) &&
            (identical(other.count, count) || other.count == count) &&
            const DeepCollectionEquality().equals(
              other._byCurrency,
              _byCurrency,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    days,
    count,
    const DeepCollectionEquality().hash(_byCurrency),
  );

  /// Create a copy of SubscriptionRadarBucket
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionRadarBucketImplCopyWith<_$SubscriptionRadarBucketImpl>
  get copyWith =>
      __$$SubscriptionRadarBucketImplCopyWithImpl<
        _$SubscriptionRadarBucketImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionRadarBucketImplToJson(this);
  }
}

abstract class _SubscriptionRadarBucket implements SubscriptionRadarBucket {
  const factory _SubscriptionRadarBucket({
    final int days,
    final int count,
    final List<CurrencyTotal> byCurrency,
  }) = _$SubscriptionRadarBucketImpl;

  factory _SubscriptionRadarBucket.fromJson(Map<String, dynamic> json) =
      _$SubscriptionRadarBucketImpl.fromJson;

  @override
  int get days;
  @override
  int get count;
  @override
  List<CurrencyTotal> get byCurrency;

  /// Create a copy of SubscriptionRadarBucket
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionRadarBucketImplCopyWith<_$SubscriptionRadarBucketImpl>
  get copyWith => throw _privateConstructorUsedError;
}

SubscriptionPaymentExposure _$SubscriptionPaymentExposureFromJson(
  Map<String, dynamic> json,
) {
  return _SubscriptionPaymentExposure.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionPaymentExposure {
  String get method => throw _privateConstructorUsedError;
  int get count => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get monthlyTotal => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get percent => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionPaymentExposure to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionPaymentExposure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionPaymentExposureCopyWith<SubscriptionPaymentExposure>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionPaymentExposureCopyWith<$Res> {
  factory $SubscriptionPaymentExposureCopyWith(
    SubscriptionPaymentExposure value,
    $Res Function(SubscriptionPaymentExposure) then,
  ) =
      _$SubscriptionPaymentExposureCopyWithImpl<
        $Res,
        SubscriptionPaymentExposure
      >;
  @useResult
  $Res call({
    String method,
    int count,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double monthlyTotal,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double percent,
  });
}

/// @nodoc
class _$SubscriptionPaymentExposureCopyWithImpl<
  $Res,
  $Val extends SubscriptionPaymentExposure
>
    implements $SubscriptionPaymentExposureCopyWith<$Res> {
  _$SubscriptionPaymentExposureCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionPaymentExposure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? method = null,
    Object? count = null,
    Object? monthlyTotal = null,
    Object? percent = null,
  }) {
    return _then(
      _value.copyWith(
            method: null == method
                ? _value.method
                : method // ignore: cast_nullable_to_non_nullable
                      as String,
            count: null == count
                ? _value.count
                : count // ignore: cast_nullable_to_non_nullable
                      as int,
            monthlyTotal: null == monthlyTotal
                ? _value.monthlyTotal
                : monthlyTotal // ignore: cast_nullable_to_non_nullable
                      as double,
            percent: null == percent
                ? _value.percent
                : percent // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SubscriptionPaymentExposureImplCopyWith<$Res>
    implements $SubscriptionPaymentExposureCopyWith<$Res> {
  factory _$$SubscriptionPaymentExposureImplCopyWith(
    _$SubscriptionPaymentExposureImpl value,
    $Res Function(_$SubscriptionPaymentExposureImpl) then,
  ) = __$$SubscriptionPaymentExposureImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String method,
    int count,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double monthlyTotal,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double percent,
  });
}

/// @nodoc
class __$$SubscriptionPaymentExposureImplCopyWithImpl<$Res>
    extends
        _$SubscriptionPaymentExposureCopyWithImpl<
          $Res,
          _$SubscriptionPaymentExposureImpl
        >
    implements _$$SubscriptionPaymentExposureImplCopyWith<$Res> {
  __$$SubscriptionPaymentExposureImplCopyWithImpl(
    _$SubscriptionPaymentExposureImpl _value,
    $Res Function(_$SubscriptionPaymentExposureImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubscriptionPaymentExposure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? method = null,
    Object? count = null,
    Object? monthlyTotal = null,
    Object? percent = null,
  }) {
    return _then(
      _$SubscriptionPaymentExposureImpl(
        method: null == method
            ? _value.method
            : method // ignore: cast_nullable_to_non_nullable
                  as String,
        count: null == count
            ? _value.count
            : count // ignore: cast_nullable_to_non_nullable
                  as int,
        monthlyTotal: null == monthlyTotal
            ? _value.monthlyTotal
            : monthlyTotal // ignore: cast_nullable_to_non_nullable
                  as double,
        percent: null == percent
            ? _value.percent
            : percent // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionPaymentExposureImpl
    implements _SubscriptionPaymentExposure {
  const _$SubscriptionPaymentExposureImpl({
    this.method = '',
    this.count = 0,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.monthlyTotal = 0,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.percent = 0,
  });

  factory _$SubscriptionPaymentExposureImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$SubscriptionPaymentExposureImplFromJson(json);

  @override
  @JsonKey()
  final String method;
  @override
  @JsonKey()
  final int count;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double monthlyTotal;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double percent;

  @override
  String toString() {
    return 'SubscriptionPaymentExposure(method: $method, count: $count, monthlyTotal: $monthlyTotal, percent: $percent)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionPaymentExposureImpl &&
            (identical(other.method, method) || other.method == method) &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.monthlyTotal, monthlyTotal) ||
                other.monthlyTotal == monthlyTotal) &&
            (identical(other.percent, percent) || other.percent == percent));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, method, count, monthlyTotal, percent);

  /// Create a copy of SubscriptionPaymentExposure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionPaymentExposureImplCopyWith<_$SubscriptionPaymentExposureImpl>
  get copyWith =>
      __$$SubscriptionPaymentExposureImplCopyWithImpl<
        _$SubscriptionPaymentExposureImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionPaymentExposureImplToJson(this);
  }
}

abstract class _SubscriptionPaymentExposure
    implements SubscriptionPaymentExposure {
  const factory _SubscriptionPaymentExposure({
    final String method,
    final int count,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double monthlyTotal,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double percent,
  }) = _$SubscriptionPaymentExposureImpl;

  factory _SubscriptionPaymentExposure.fromJson(Map<String, dynamic> json) =
      _$SubscriptionPaymentExposureImpl.fromJson;

  @override
  String get method;
  @override
  int get count;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get monthlyTotal;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get percent;

  /// Create a copy of SubscriptionPaymentExposure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionPaymentExposureImplCopyWith<_$SubscriptionPaymentExposureImpl>
  get copyWith => throw _privateConstructorUsedError;
}

SubscriptionSavingsOpportunity _$SubscriptionSavingsOpportunityFromJson(
  Map<String, dynamic> json,
) {
  return _SubscriptionSavingsOpportunity.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionSavingsOpportunity {
  String get key => throw _privateConstructorUsedError;
  String get label => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get estimatedAnnual => throw _privateConstructorUsedError;
  String? get subscriptionId => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionSavingsOpportunity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionSavingsOpportunity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionSavingsOpportunityCopyWith<SubscriptionSavingsOpportunity>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionSavingsOpportunityCopyWith<$Res> {
  factory $SubscriptionSavingsOpportunityCopyWith(
    SubscriptionSavingsOpportunity value,
    $Res Function(SubscriptionSavingsOpportunity) then,
  ) =
      _$SubscriptionSavingsOpportunityCopyWithImpl<
        $Res,
        SubscriptionSavingsOpportunity
      >;
  @useResult
  $Res call({
    String key,
    String label,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double estimatedAnnual,
    String? subscriptionId,
  });
}

/// @nodoc
class _$SubscriptionSavingsOpportunityCopyWithImpl<
  $Res,
  $Val extends SubscriptionSavingsOpportunity
>
    implements $SubscriptionSavingsOpportunityCopyWith<$Res> {
  _$SubscriptionSavingsOpportunityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionSavingsOpportunity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? key = null,
    Object? label = null,
    Object? estimatedAnnual = null,
    Object? subscriptionId = freezed,
  }) {
    return _then(
      _value.copyWith(
            key: null == key
                ? _value.key
                : key // ignore: cast_nullable_to_non_nullable
                      as String,
            label: null == label
                ? _value.label
                : label // ignore: cast_nullable_to_non_nullable
                      as String,
            estimatedAnnual: null == estimatedAnnual
                ? _value.estimatedAnnual
                : estimatedAnnual // ignore: cast_nullable_to_non_nullable
                      as double,
            subscriptionId: freezed == subscriptionId
                ? _value.subscriptionId
                : subscriptionId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SubscriptionSavingsOpportunityImplCopyWith<$Res>
    implements $SubscriptionSavingsOpportunityCopyWith<$Res> {
  factory _$$SubscriptionSavingsOpportunityImplCopyWith(
    _$SubscriptionSavingsOpportunityImpl value,
    $Res Function(_$SubscriptionSavingsOpportunityImpl) then,
  ) = __$$SubscriptionSavingsOpportunityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String key,
    String label,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double estimatedAnnual,
    String? subscriptionId,
  });
}

/// @nodoc
class __$$SubscriptionSavingsOpportunityImplCopyWithImpl<$Res>
    extends
        _$SubscriptionSavingsOpportunityCopyWithImpl<
          $Res,
          _$SubscriptionSavingsOpportunityImpl
        >
    implements _$$SubscriptionSavingsOpportunityImplCopyWith<$Res> {
  __$$SubscriptionSavingsOpportunityImplCopyWithImpl(
    _$SubscriptionSavingsOpportunityImpl _value,
    $Res Function(_$SubscriptionSavingsOpportunityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubscriptionSavingsOpportunity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? key = null,
    Object? label = null,
    Object? estimatedAnnual = null,
    Object? subscriptionId = freezed,
  }) {
    return _then(
      _$SubscriptionSavingsOpportunityImpl(
        key: null == key
            ? _value.key
            : key // ignore: cast_nullable_to_non_nullable
                  as String,
        label: null == label
            ? _value.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String,
        estimatedAnnual: null == estimatedAnnual
            ? _value.estimatedAnnual
            : estimatedAnnual // ignore: cast_nullable_to_non_nullable
                  as double,
        subscriptionId: freezed == subscriptionId
            ? _value.subscriptionId
            : subscriptionId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionSavingsOpportunityImpl
    implements _SubscriptionSavingsOpportunity {
  const _$SubscriptionSavingsOpportunityImpl({
    this.key = '',
    this.label = '',
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.estimatedAnnual = 0,
    this.subscriptionId,
  });

  factory _$SubscriptionSavingsOpportunityImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$SubscriptionSavingsOpportunityImplFromJson(json);

  @override
  @JsonKey()
  final String key;
  @override
  @JsonKey()
  final String label;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double estimatedAnnual;
  @override
  final String? subscriptionId;

  @override
  String toString() {
    return 'SubscriptionSavingsOpportunity(key: $key, label: $label, estimatedAnnual: $estimatedAnnual, subscriptionId: $subscriptionId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionSavingsOpportunityImpl &&
            (identical(other.key, key) || other.key == key) &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.estimatedAnnual, estimatedAnnual) ||
                other.estimatedAnnual == estimatedAnnual) &&
            (identical(other.subscriptionId, subscriptionId) ||
                other.subscriptionId == subscriptionId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, key, label, estimatedAnnual, subscriptionId);

  /// Create a copy of SubscriptionSavingsOpportunity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionSavingsOpportunityImplCopyWith<
    _$SubscriptionSavingsOpportunityImpl
  >
  get copyWith =>
      __$$SubscriptionSavingsOpportunityImplCopyWithImpl<
        _$SubscriptionSavingsOpportunityImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionSavingsOpportunityImplToJson(this);
  }
}

abstract class _SubscriptionSavingsOpportunity
    implements SubscriptionSavingsOpportunity {
  const factory _SubscriptionSavingsOpportunity({
    final String key,
    final String label,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double estimatedAnnual,
    final String? subscriptionId,
  }) = _$SubscriptionSavingsOpportunityImpl;

  factory _SubscriptionSavingsOpportunity.fromJson(Map<String, dynamic> json) =
      _$SubscriptionSavingsOpportunityImpl.fromJson;

  @override
  String get key;
  @override
  String get label;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get estimatedAnnual;
  @override
  String? get subscriptionId;

  /// Create a copy of SubscriptionSavingsOpportunity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionSavingsOpportunityImplCopyWith<
    _$SubscriptionSavingsOpportunityImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

SubscriptionContractEndingOut _$SubscriptionContractEndingOutFromJson(
  Map<String, dynamic> json,
) {
  return _SubscriptionContractEndingOut.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionContractEndingOut {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get provider => throw _privateConstructorUsedError;
  String? get url => throw _privateConstructorUsedError;
  String? get icon => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get amount => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  String get billingCycle => throw _privateConstructorUsedError;
  int? get customDays => throw _privateConstructorUsedError;
  @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
  DateTime get nextBilling => throw _privateConstructorUsedError;
  @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
  DateTime get startedAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  DateTime? get cancelledAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  DateTime? get pausedAt => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  DateTime? get pausedUntil => throw _privateConstructorUsedError;
  bool get isPaused => throw _privateConstructorUsedError;
  bool get autoRenew => throw _privateConstructorUsedError;
  String? get paymentMethod => throw _privateConstructorUsedError;
  String get contractDuration => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  DateTime? get cancelBy => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  List<String> get tags => throw _privateConstructorUsedError;
  @JsonKey(unknownEnumValue: SubscriptionVisibility.home)
  SubscriptionVisibility get visibility => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get monthlyAmount => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  DateTime? get contractEndDate => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionContractEndingOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionContractEndingOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionContractEndingOutCopyWith<SubscriptionContractEndingOut>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionContractEndingOutCopyWith<$Res> {
  factory $SubscriptionContractEndingOutCopyWith(
    SubscriptionContractEndingOut value,
    $Res Function(SubscriptionContractEndingOut) then,
  ) =
      _$SubscriptionContractEndingOutCopyWithImpl<
        $Res,
        SubscriptionContractEndingOut
      >;
  @useResult
  $Res call({
    String id,
    String name,
    String provider,
    String? url,
    String? icon,
    String category,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double amount,
    String currency,
    String billingCycle,
    int? customDays,
    @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
    DateTime nextBilling,
    @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
    DateTime startedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? cancelledAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? pausedAt,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? pausedUntil,
    bool isPaused,
    bool autoRenew,
    String? paymentMethod,
    String contractDuration,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? cancelBy,
    String notes,
    List<String> tags,
    @JsonKey(unknownEnumValue: SubscriptionVisibility.home)
    SubscriptionVisibility visibility,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double monthlyAmount,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? updatedAt,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? contractEndDate,
  });
}

/// @nodoc
class _$SubscriptionContractEndingOutCopyWithImpl<
  $Res,
  $Val extends SubscriptionContractEndingOut
>
    implements $SubscriptionContractEndingOutCopyWith<$Res> {
  _$SubscriptionContractEndingOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionContractEndingOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? provider = null,
    Object? url = freezed,
    Object? icon = freezed,
    Object? category = null,
    Object? amount = null,
    Object? currency = null,
    Object? billingCycle = null,
    Object? customDays = freezed,
    Object? nextBilling = null,
    Object? startedAt = null,
    Object? cancelledAt = freezed,
    Object? pausedAt = freezed,
    Object? pausedUntil = freezed,
    Object? isPaused = null,
    Object? autoRenew = null,
    Object? paymentMethod = freezed,
    Object? contractDuration = null,
    Object? cancelBy = freezed,
    Object? notes = null,
    Object? tags = null,
    Object? visibility = null,
    Object? monthlyAmount = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? contractEndDate = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            provider: null == provider
                ? _value.provider
                : provider // ignore: cast_nullable_to_non_nullable
                      as String,
            url: freezed == url
                ? _value.url
                : url // ignore: cast_nullable_to_non_nullable
                      as String?,
            icon: freezed == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as String?,
            category: null == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as double,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            billingCycle: null == billingCycle
                ? _value.billingCycle
                : billingCycle // ignore: cast_nullable_to_non_nullable
                      as String,
            customDays: freezed == customDays
                ? _value.customDays
                : customDays // ignore: cast_nullable_to_non_nullable
                      as int?,
            nextBilling: null == nextBilling
                ? _value.nextBilling
                : nextBilling // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            startedAt: null == startedAt
                ? _value.startedAt
                : startedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            cancelledAt: freezed == cancelledAt
                ? _value.cancelledAt
                : cancelledAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            pausedAt: freezed == pausedAt
                ? _value.pausedAt
                : pausedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            pausedUntil: freezed == pausedUntil
                ? _value.pausedUntil
                : pausedUntil // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            isPaused: null == isPaused
                ? _value.isPaused
                : isPaused // ignore: cast_nullable_to_non_nullable
                      as bool,
            autoRenew: null == autoRenew
                ? _value.autoRenew
                : autoRenew // ignore: cast_nullable_to_non_nullable
                      as bool,
            paymentMethod: freezed == paymentMethod
                ? _value.paymentMethod
                : paymentMethod // ignore: cast_nullable_to_non_nullable
                      as String?,
            contractDuration: null == contractDuration
                ? _value.contractDuration
                : contractDuration // ignore: cast_nullable_to_non_nullable
                      as String,
            cancelBy: freezed == cancelBy
                ? _value.cancelBy
                : cancelBy // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String,
            tags: null == tags
                ? _value.tags
                : tags // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            visibility: null == visibility
                ? _value.visibility
                : visibility // ignore: cast_nullable_to_non_nullable
                      as SubscriptionVisibility,
            monthlyAmount: null == monthlyAmount
                ? _value.monthlyAmount
                : monthlyAmount // ignore: cast_nullable_to_non_nullable
                      as double,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            contractEndDate: freezed == contractEndDate
                ? _value.contractEndDate
                : contractEndDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SubscriptionContractEndingOutImplCopyWith<$Res>
    implements $SubscriptionContractEndingOutCopyWith<$Res> {
  factory _$$SubscriptionContractEndingOutImplCopyWith(
    _$SubscriptionContractEndingOutImpl value,
    $Res Function(_$SubscriptionContractEndingOutImpl) then,
  ) = __$$SubscriptionContractEndingOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String provider,
    String? url,
    String? icon,
    String category,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double amount,
    String currency,
    String billingCycle,
    int? customDays,
    @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
    DateTime nextBilling,
    @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
    DateTime startedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? cancelledAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? pausedAt,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? pausedUntil,
    bool isPaused,
    bool autoRenew,
    String? paymentMethod,
    String contractDuration,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? cancelBy,
    String notes,
    List<String> tags,
    @JsonKey(unknownEnumValue: SubscriptionVisibility.home)
    SubscriptionVisibility visibility,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double monthlyAmount,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? updatedAt,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? contractEndDate,
  });
}

/// @nodoc
class __$$SubscriptionContractEndingOutImplCopyWithImpl<$Res>
    extends
        _$SubscriptionContractEndingOutCopyWithImpl<
          $Res,
          _$SubscriptionContractEndingOutImpl
        >
    implements _$$SubscriptionContractEndingOutImplCopyWith<$Res> {
  __$$SubscriptionContractEndingOutImplCopyWithImpl(
    _$SubscriptionContractEndingOutImpl _value,
    $Res Function(_$SubscriptionContractEndingOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubscriptionContractEndingOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? provider = null,
    Object? url = freezed,
    Object? icon = freezed,
    Object? category = null,
    Object? amount = null,
    Object? currency = null,
    Object? billingCycle = null,
    Object? customDays = freezed,
    Object? nextBilling = null,
    Object? startedAt = null,
    Object? cancelledAt = freezed,
    Object? pausedAt = freezed,
    Object? pausedUntil = freezed,
    Object? isPaused = null,
    Object? autoRenew = null,
    Object? paymentMethod = freezed,
    Object? contractDuration = null,
    Object? cancelBy = freezed,
    Object? notes = null,
    Object? tags = null,
    Object? visibility = null,
    Object? monthlyAmount = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? contractEndDate = freezed,
  }) {
    return _then(
      _$SubscriptionContractEndingOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        provider: null == provider
            ? _value.provider
            : provider // ignore: cast_nullable_to_non_nullable
                  as String,
        url: freezed == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String?,
        icon: freezed == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as String?,
        category: null == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        billingCycle: null == billingCycle
            ? _value.billingCycle
            : billingCycle // ignore: cast_nullable_to_non_nullable
                  as String,
        customDays: freezed == customDays
            ? _value.customDays
            : customDays // ignore: cast_nullable_to_non_nullable
                  as int?,
        nextBilling: null == nextBilling
            ? _value.nextBilling
            : nextBilling // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        startedAt: null == startedAt
            ? _value.startedAt
            : startedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        cancelledAt: freezed == cancelledAt
            ? _value.cancelledAt
            : cancelledAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        pausedAt: freezed == pausedAt
            ? _value.pausedAt
            : pausedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        pausedUntil: freezed == pausedUntil
            ? _value.pausedUntil
            : pausedUntil // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        isPaused: null == isPaused
            ? _value.isPaused
            : isPaused // ignore: cast_nullable_to_non_nullable
                  as bool,
        autoRenew: null == autoRenew
            ? _value.autoRenew
            : autoRenew // ignore: cast_nullable_to_non_nullable
                  as bool,
        paymentMethod: freezed == paymentMethod
            ? _value.paymentMethod
            : paymentMethod // ignore: cast_nullable_to_non_nullable
                  as String?,
        contractDuration: null == contractDuration
            ? _value.contractDuration
            : contractDuration // ignore: cast_nullable_to_non_nullable
                  as String,
        cancelBy: freezed == cancelBy
            ? _value.cancelBy
            : cancelBy // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
        tags: null == tags
            ? _value._tags
            : tags // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        visibility: null == visibility
            ? _value.visibility
            : visibility // ignore: cast_nullable_to_non_nullable
                  as SubscriptionVisibility,
        monthlyAmount: null == monthlyAmount
            ? _value.monthlyAmount
            : monthlyAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        contractEndDate: freezed == contractEndDate
            ? _value.contractEndDate
            : contractEndDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionContractEndingOutImpl
    implements _SubscriptionContractEndingOut {
  const _$SubscriptionContractEndingOutImpl({
    required this.id,
    required this.name,
    this.provider = '',
    this.url,
    this.icon,
    required this.category,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    required this.amount,
    this.currency = 'USD',
    this.billingCycle = 'monthly',
    this.customDays,
    @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
    required this.nextBilling,
    @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
    required this.startedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    this.cancelledAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    this.pausedAt,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    this.pausedUntil,
    this.isPaused = false,
    this.autoRenew = true,
    this.paymentMethod,
    this.contractDuration = '',
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    this.cancelBy,
    this.notes = '',
    final List<String> tags = const <String>[],
    @JsonKey(unknownEnumValue: SubscriptionVisibility.home)
    this.visibility = SubscriptionVisibility.home,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.monthlyAmount = 0,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    this.createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    this.updatedAt,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    this.contractEndDate,
  }) : _tags = tags;

  factory _$SubscriptionContractEndingOutImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$SubscriptionContractEndingOutImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey()
  final String provider;
  @override
  final String? url;
  @override
  final String? icon;
  @override
  final String category;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double amount;
  @override
  @JsonKey()
  final String currency;
  @override
  @JsonKey()
  final String billingCycle;
  @override
  final int? customDays;
  @override
  @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
  final DateTime nextBilling;
  @override
  @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
  final DateTime startedAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  final DateTime? cancelledAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  final DateTime? pausedAt;
  @override
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  final DateTime? pausedUntil;
  @override
  @JsonKey()
  final bool isPaused;
  @override
  @JsonKey()
  final bool autoRenew;
  @override
  final String? paymentMethod;
  @override
  @JsonKey()
  final String contractDuration;
  @override
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  final DateTime? cancelBy;
  @override
  @JsonKey()
  final String notes;
  final List<String> _tags;
  @override
  @JsonKey()
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  @JsonKey(unknownEnumValue: SubscriptionVisibility.home)
  final SubscriptionVisibility visibility;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double monthlyAmount;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;
  @override
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  final DateTime? contractEndDate;

  @override
  String toString() {
    return 'SubscriptionContractEndingOut(id: $id, name: $name, provider: $provider, url: $url, icon: $icon, category: $category, amount: $amount, currency: $currency, billingCycle: $billingCycle, customDays: $customDays, nextBilling: $nextBilling, startedAt: $startedAt, cancelledAt: $cancelledAt, pausedAt: $pausedAt, pausedUntil: $pausedUntil, isPaused: $isPaused, autoRenew: $autoRenew, paymentMethod: $paymentMethod, contractDuration: $contractDuration, cancelBy: $cancelBy, notes: $notes, tags: $tags, visibility: $visibility, monthlyAmount: $monthlyAmount, createdAt: $createdAt, updatedAt: $updatedAt, contractEndDate: $contractEndDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionContractEndingOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.provider, provider) ||
                other.provider == provider) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.billingCycle, billingCycle) ||
                other.billingCycle == billingCycle) &&
            (identical(other.customDays, customDays) ||
                other.customDays == customDays) &&
            (identical(other.nextBilling, nextBilling) ||
                other.nextBilling == nextBilling) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.cancelledAt, cancelledAt) ||
                other.cancelledAt == cancelledAt) &&
            (identical(other.pausedAt, pausedAt) ||
                other.pausedAt == pausedAt) &&
            (identical(other.pausedUntil, pausedUntil) ||
                other.pausedUntil == pausedUntil) &&
            (identical(other.isPaused, isPaused) ||
                other.isPaused == isPaused) &&
            (identical(other.autoRenew, autoRenew) ||
                other.autoRenew == autoRenew) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            (identical(other.contractDuration, contractDuration) ||
                other.contractDuration == contractDuration) &&
            (identical(other.cancelBy, cancelBy) ||
                other.cancelBy == cancelBy) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.visibility, visibility) ||
                other.visibility == visibility) &&
            (identical(other.monthlyAmount, monthlyAmount) ||
                other.monthlyAmount == monthlyAmount) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.contractEndDate, contractEndDate) ||
                other.contractEndDate == contractEndDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    name,
    provider,
    url,
    icon,
    category,
    amount,
    currency,
    billingCycle,
    customDays,
    nextBilling,
    startedAt,
    cancelledAt,
    pausedAt,
    pausedUntil,
    isPaused,
    autoRenew,
    paymentMethod,
    contractDuration,
    cancelBy,
    notes,
    const DeepCollectionEquality().hash(_tags),
    visibility,
    monthlyAmount,
    createdAt,
    updatedAt,
    contractEndDate,
  ]);

  /// Create a copy of SubscriptionContractEndingOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionContractEndingOutImplCopyWith<
    _$SubscriptionContractEndingOutImpl
  >
  get copyWith =>
      __$$SubscriptionContractEndingOutImplCopyWithImpl<
        _$SubscriptionContractEndingOutImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionContractEndingOutImplToJson(this);
  }
}

abstract class _SubscriptionContractEndingOut
    implements SubscriptionContractEndingOut {
  const factory _SubscriptionContractEndingOut({
    required final String id,
    required final String name,
    final String provider,
    final String? url,
    final String? icon,
    required final String category,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    required final double amount,
    final String currency,
    final String billingCycle,
    final int? customDays,
    @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
    required final DateTime nextBilling,
    @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
    required final DateTime startedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    final DateTime? cancelledAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    final DateTime? pausedAt,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    final DateTime? pausedUntil,
    final bool isPaused,
    final bool autoRenew,
    final String? paymentMethod,
    final String contractDuration,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    final DateTime? cancelBy,
    final String notes,
    final List<String> tags,
    @JsonKey(unknownEnumValue: SubscriptionVisibility.home)
    final SubscriptionVisibility visibility,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double monthlyAmount,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    final DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    final DateTime? updatedAt,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    final DateTime? contractEndDate,
  }) = _$SubscriptionContractEndingOutImpl;

  factory _SubscriptionContractEndingOut.fromJson(Map<String, dynamic> json) =
      _$SubscriptionContractEndingOutImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get provider;
  @override
  String? get url;
  @override
  String? get icon;
  @override
  String get category;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get amount;
  @override
  String get currency;
  @override
  String get billingCycle;
  @override
  int? get customDays;
  @override
  @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
  DateTime get nextBilling;
  @override
  @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
  DateTime get startedAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  DateTime? get cancelledAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  DateTime? get pausedAt;
  @override
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  DateTime? get pausedUntil;
  @override
  bool get isPaused;
  @override
  bool get autoRenew;
  @override
  String? get paymentMethod;
  @override
  String get contractDuration;
  @override
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  DateTime? get cancelBy;
  @override
  String get notes;
  @override
  List<String> get tags;
  @override
  @JsonKey(unknownEnumValue: SubscriptionVisibility.home)
  SubscriptionVisibility get visibility;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get monthlyAmount;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;
  @override
  @JsonKey(
    fromJson: nullableCalendarDateFromJson,
    toJson: nullableCalendarDateToJson,
  )
  DateTime? get contractEndDate;

  /// Create a copy of SubscriptionContractEndingOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionContractEndingOutImplCopyWith<
    _$SubscriptionContractEndingOutImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

SubscriptionDashboardInsights _$SubscriptionDashboardInsightsFromJson(
  Map<String, dynamic> json,
) {
  return _SubscriptionDashboardInsights.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionDashboardInsights {
  List<SubscriptionRadarBucket> get renewalRadar =>
      throw _privateConstructorUsedError;
  List<MonthlySpend> get spendTrend => throw _privateConstructorUsedError;
  List<SubscriptionPaymentExposure> get paymentExposure =>
      throw _privateConstructorUsedError;
  List<SubscriptionSavingsOpportunity> get savingsOpportunities =>
      throw _privateConstructorUsedError;
  List<TrackedSubscriptionOut> get cancellationDeadlines =>
      throw _privateConstructorUsedError;
  List<SubscriptionContractEndingOut> get contractsEnding =>
      throw _privateConstructorUsedError;
  List<TrackedSubscriptionOut> get pausedSubscriptions =>
      throw _privateConstructorUsedError;

  /// Serializes this SubscriptionDashboardInsights to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionDashboardInsights
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionDashboardInsightsCopyWith<SubscriptionDashboardInsights>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionDashboardInsightsCopyWith<$Res> {
  factory $SubscriptionDashboardInsightsCopyWith(
    SubscriptionDashboardInsights value,
    $Res Function(SubscriptionDashboardInsights) then,
  ) =
      _$SubscriptionDashboardInsightsCopyWithImpl<
        $Res,
        SubscriptionDashboardInsights
      >;
  @useResult
  $Res call({
    List<SubscriptionRadarBucket> renewalRadar,
    List<MonthlySpend> spendTrend,
    List<SubscriptionPaymentExposure> paymentExposure,
    List<SubscriptionSavingsOpportunity> savingsOpportunities,
    List<TrackedSubscriptionOut> cancellationDeadlines,
    List<SubscriptionContractEndingOut> contractsEnding,
    List<TrackedSubscriptionOut> pausedSubscriptions,
  });
}

/// @nodoc
class _$SubscriptionDashboardInsightsCopyWithImpl<
  $Res,
  $Val extends SubscriptionDashboardInsights
>
    implements $SubscriptionDashboardInsightsCopyWith<$Res> {
  _$SubscriptionDashboardInsightsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionDashboardInsights
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? renewalRadar = null,
    Object? spendTrend = null,
    Object? paymentExposure = null,
    Object? savingsOpportunities = null,
    Object? cancellationDeadlines = null,
    Object? contractsEnding = null,
    Object? pausedSubscriptions = null,
  }) {
    return _then(
      _value.copyWith(
            renewalRadar: null == renewalRadar
                ? _value.renewalRadar
                : renewalRadar // ignore: cast_nullable_to_non_nullable
                      as List<SubscriptionRadarBucket>,
            spendTrend: null == spendTrend
                ? _value.spendTrend
                : spendTrend // ignore: cast_nullable_to_non_nullable
                      as List<MonthlySpend>,
            paymentExposure: null == paymentExposure
                ? _value.paymentExposure
                : paymentExposure // ignore: cast_nullable_to_non_nullable
                      as List<SubscriptionPaymentExposure>,
            savingsOpportunities: null == savingsOpportunities
                ? _value.savingsOpportunities
                : savingsOpportunities // ignore: cast_nullable_to_non_nullable
                      as List<SubscriptionSavingsOpportunity>,
            cancellationDeadlines: null == cancellationDeadlines
                ? _value.cancellationDeadlines
                : cancellationDeadlines // ignore: cast_nullable_to_non_nullable
                      as List<TrackedSubscriptionOut>,
            contractsEnding: null == contractsEnding
                ? _value.contractsEnding
                : contractsEnding // ignore: cast_nullable_to_non_nullable
                      as List<SubscriptionContractEndingOut>,
            pausedSubscriptions: null == pausedSubscriptions
                ? _value.pausedSubscriptions
                : pausedSubscriptions // ignore: cast_nullable_to_non_nullable
                      as List<TrackedSubscriptionOut>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SubscriptionDashboardInsightsImplCopyWith<$Res>
    implements $SubscriptionDashboardInsightsCopyWith<$Res> {
  factory _$$SubscriptionDashboardInsightsImplCopyWith(
    _$SubscriptionDashboardInsightsImpl value,
    $Res Function(_$SubscriptionDashboardInsightsImpl) then,
  ) = __$$SubscriptionDashboardInsightsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<SubscriptionRadarBucket> renewalRadar,
    List<MonthlySpend> spendTrend,
    List<SubscriptionPaymentExposure> paymentExposure,
    List<SubscriptionSavingsOpportunity> savingsOpportunities,
    List<TrackedSubscriptionOut> cancellationDeadlines,
    List<SubscriptionContractEndingOut> contractsEnding,
    List<TrackedSubscriptionOut> pausedSubscriptions,
  });
}

/// @nodoc
class __$$SubscriptionDashboardInsightsImplCopyWithImpl<$Res>
    extends
        _$SubscriptionDashboardInsightsCopyWithImpl<
          $Res,
          _$SubscriptionDashboardInsightsImpl
        >
    implements _$$SubscriptionDashboardInsightsImplCopyWith<$Res> {
  __$$SubscriptionDashboardInsightsImplCopyWithImpl(
    _$SubscriptionDashboardInsightsImpl _value,
    $Res Function(_$SubscriptionDashboardInsightsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubscriptionDashboardInsights
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? renewalRadar = null,
    Object? spendTrend = null,
    Object? paymentExposure = null,
    Object? savingsOpportunities = null,
    Object? cancellationDeadlines = null,
    Object? contractsEnding = null,
    Object? pausedSubscriptions = null,
  }) {
    return _then(
      _$SubscriptionDashboardInsightsImpl(
        renewalRadar: null == renewalRadar
            ? _value._renewalRadar
            : renewalRadar // ignore: cast_nullable_to_non_nullable
                  as List<SubscriptionRadarBucket>,
        spendTrend: null == spendTrend
            ? _value._spendTrend
            : spendTrend // ignore: cast_nullable_to_non_nullable
                  as List<MonthlySpend>,
        paymentExposure: null == paymentExposure
            ? _value._paymentExposure
            : paymentExposure // ignore: cast_nullable_to_non_nullable
                  as List<SubscriptionPaymentExposure>,
        savingsOpportunities: null == savingsOpportunities
            ? _value._savingsOpportunities
            : savingsOpportunities // ignore: cast_nullable_to_non_nullable
                  as List<SubscriptionSavingsOpportunity>,
        cancellationDeadlines: null == cancellationDeadlines
            ? _value._cancellationDeadlines
            : cancellationDeadlines // ignore: cast_nullable_to_non_nullable
                  as List<TrackedSubscriptionOut>,
        contractsEnding: null == contractsEnding
            ? _value._contractsEnding
            : contractsEnding // ignore: cast_nullable_to_non_nullable
                  as List<SubscriptionContractEndingOut>,
        pausedSubscriptions: null == pausedSubscriptions
            ? _value._pausedSubscriptions
            : pausedSubscriptions // ignore: cast_nullable_to_non_nullable
                  as List<TrackedSubscriptionOut>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionDashboardInsightsImpl
    implements _SubscriptionDashboardInsights {
  const _$SubscriptionDashboardInsightsImpl({
    final List<SubscriptionRadarBucket> renewalRadar =
        const <SubscriptionRadarBucket>[],
    final List<MonthlySpend> spendTrend = const <MonthlySpend>[],
    final List<SubscriptionPaymentExposure> paymentExposure =
        const <SubscriptionPaymentExposure>[],
    final List<SubscriptionSavingsOpportunity> savingsOpportunities =
        const <SubscriptionSavingsOpportunity>[],
    final List<TrackedSubscriptionOut> cancellationDeadlines =
        const <TrackedSubscriptionOut>[],
    final List<SubscriptionContractEndingOut> contractsEnding =
        const <SubscriptionContractEndingOut>[],
    final List<TrackedSubscriptionOut> pausedSubscriptions =
        const <TrackedSubscriptionOut>[],
  }) : _renewalRadar = renewalRadar,
       _spendTrend = spendTrend,
       _paymentExposure = paymentExposure,
       _savingsOpportunities = savingsOpportunities,
       _cancellationDeadlines = cancellationDeadlines,
       _contractsEnding = contractsEnding,
       _pausedSubscriptions = pausedSubscriptions;

  factory _$SubscriptionDashboardInsightsImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$SubscriptionDashboardInsightsImplFromJson(json);

  final List<SubscriptionRadarBucket> _renewalRadar;
  @override
  @JsonKey()
  List<SubscriptionRadarBucket> get renewalRadar {
    if (_renewalRadar is EqualUnmodifiableListView) return _renewalRadar;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_renewalRadar);
  }

  final List<MonthlySpend> _spendTrend;
  @override
  @JsonKey()
  List<MonthlySpend> get spendTrend {
    if (_spendTrend is EqualUnmodifiableListView) return _spendTrend;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_spendTrend);
  }

  final List<SubscriptionPaymentExposure> _paymentExposure;
  @override
  @JsonKey()
  List<SubscriptionPaymentExposure> get paymentExposure {
    if (_paymentExposure is EqualUnmodifiableListView) return _paymentExposure;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_paymentExposure);
  }

  final List<SubscriptionSavingsOpportunity> _savingsOpportunities;
  @override
  @JsonKey()
  List<SubscriptionSavingsOpportunity> get savingsOpportunities {
    if (_savingsOpportunities is EqualUnmodifiableListView)
      return _savingsOpportunities;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_savingsOpportunities);
  }

  final List<TrackedSubscriptionOut> _cancellationDeadlines;
  @override
  @JsonKey()
  List<TrackedSubscriptionOut> get cancellationDeadlines {
    if (_cancellationDeadlines is EqualUnmodifiableListView)
      return _cancellationDeadlines;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_cancellationDeadlines);
  }

  final List<SubscriptionContractEndingOut> _contractsEnding;
  @override
  @JsonKey()
  List<SubscriptionContractEndingOut> get contractsEnding {
    if (_contractsEnding is EqualUnmodifiableListView) return _contractsEnding;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_contractsEnding);
  }

  final List<TrackedSubscriptionOut> _pausedSubscriptions;
  @override
  @JsonKey()
  List<TrackedSubscriptionOut> get pausedSubscriptions {
    if (_pausedSubscriptions is EqualUnmodifiableListView)
      return _pausedSubscriptions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_pausedSubscriptions);
  }

  @override
  String toString() {
    return 'SubscriptionDashboardInsights(renewalRadar: $renewalRadar, spendTrend: $spendTrend, paymentExposure: $paymentExposure, savingsOpportunities: $savingsOpportunities, cancellationDeadlines: $cancellationDeadlines, contractsEnding: $contractsEnding, pausedSubscriptions: $pausedSubscriptions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionDashboardInsightsImpl &&
            const DeepCollectionEquality().equals(
              other._renewalRadar,
              _renewalRadar,
            ) &&
            const DeepCollectionEquality().equals(
              other._spendTrend,
              _spendTrend,
            ) &&
            const DeepCollectionEquality().equals(
              other._paymentExposure,
              _paymentExposure,
            ) &&
            const DeepCollectionEquality().equals(
              other._savingsOpportunities,
              _savingsOpportunities,
            ) &&
            const DeepCollectionEquality().equals(
              other._cancellationDeadlines,
              _cancellationDeadlines,
            ) &&
            const DeepCollectionEquality().equals(
              other._contractsEnding,
              _contractsEnding,
            ) &&
            const DeepCollectionEquality().equals(
              other._pausedSubscriptions,
              _pausedSubscriptions,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_renewalRadar),
    const DeepCollectionEquality().hash(_spendTrend),
    const DeepCollectionEquality().hash(_paymentExposure),
    const DeepCollectionEquality().hash(_savingsOpportunities),
    const DeepCollectionEquality().hash(_cancellationDeadlines),
    const DeepCollectionEquality().hash(_contractsEnding),
    const DeepCollectionEquality().hash(_pausedSubscriptions),
  );

  /// Create a copy of SubscriptionDashboardInsights
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionDashboardInsightsImplCopyWith<
    _$SubscriptionDashboardInsightsImpl
  >
  get copyWith =>
      __$$SubscriptionDashboardInsightsImplCopyWithImpl<
        _$SubscriptionDashboardInsightsImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionDashboardInsightsImplToJson(this);
  }
}

abstract class _SubscriptionDashboardInsights
    implements SubscriptionDashboardInsights {
  const factory _SubscriptionDashboardInsights({
    final List<SubscriptionRadarBucket> renewalRadar,
    final List<MonthlySpend> spendTrend,
    final List<SubscriptionPaymentExposure> paymentExposure,
    final List<SubscriptionSavingsOpportunity> savingsOpportunities,
    final List<TrackedSubscriptionOut> cancellationDeadlines,
    final List<SubscriptionContractEndingOut> contractsEnding,
    final List<TrackedSubscriptionOut> pausedSubscriptions,
  }) = _$SubscriptionDashboardInsightsImpl;

  factory _SubscriptionDashboardInsights.fromJson(Map<String, dynamic> json) =
      _$SubscriptionDashboardInsightsImpl.fromJson;

  @override
  List<SubscriptionRadarBucket> get renewalRadar;
  @override
  List<MonthlySpend> get spendTrend;
  @override
  List<SubscriptionPaymentExposure> get paymentExposure;
  @override
  List<SubscriptionSavingsOpportunity> get savingsOpportunities;
  @override
  List<TrackedSubscriptionOut> get cancellationDeadlines;
  @override
  List<SubscriptionContractEndingOut> get contractsEnding;
  @override
  List<TrackedSubscriptionOut> get pausedSubscriptions;

  /// Create a copy of SubscriptionDashboardInsights
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionDashboardInsightsImplCopyWith<
    _$SubscriptionDashboardInsightsImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

SubscriptionCalendarOut _$SubscriptionCalendarOutFromJson(
  Map<String, dynamic> json,
) {
  return _SubscriptionCalendarOut.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionCalendarOut {
  Map<String, List<TrackedSubscriptionOut>> get days =>
      throw _privateConstructorUsedError;

  /// Serializes this SubscriptionCalendarOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionCalendarOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionCalendarOutCopyWith<SubscriptionCalendarOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionCalendarOutCopyWith<$Res> {
  factory $SubscriptionCalendarOutCopyWith(
    SubscriptionCalendarOut value,
    $Res Function(SubscriptionCalendarOut) then,
  ) = _$SubscriptionCalendarOutCopyWithImpl<$Res, SubscriptionCalendarOut>;
  @useResult
  $Res call({Map<String, List<TrackedSubscriptionOut>> days});
}

/// @nodoc
class _$SubscriptionCalendarOutCopyWithImpl<
  $Res,
  $Val extends SubscriptionCalendarOut
>
    implements $SubscriptionCalendarOutCopyWith<$Res> {
  _$SubscriptionCalendarOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionCalendarOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? days = null}) {
    return _then(
      _value.copyWith(
            days: null == days
                ? _value.days
                : days // ignore: cast_nullable_to_non_nullable
                      as Map<String, List<TrackedSubscriptionOut>>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SubscriptionCalendarOutImplCopyWith<$Res>
    implements $SubscriptionCalendarOutCopyWith<$Res> {
  factory _$$SubscriptionCalendarOutImplCopyWith(
    _$SubscriptionCalendarOutImpl value,
    $Res Function(_$SubscriptionCalendarOutImpl) then,
  ) = __$$SubscriptionCalendarOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Map<String, List<TrackedSubscriptionOut>> days});
}

/// @nodoc
class __$$SubscriptionCalendarOutImplCopyWithImpl<$Res>
    extends
        _$SubscriptionCalendarOutCopyWithImpl<
          $Res,
          _$SubscriptionCalendarOutImpl
        >
    implements _$$SubscriptionCalendarOutImplCopyWith<$Res> {
  __$$SubscriptionCalendarOutImplCopyWithImpl(
    _$SubscriptionCalendarOutImpl _value,
    $Res Function(_$SubscriptionCalendarOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubscriptionCalendarOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? days = null}) {
    return _then(
      _$SubscriptionCalendarOutImpl(
        days: null == days
            ? _value._days
            : days // ignore: cast_nullable_to_non_nullable
                  as Map<String, List<TrackedSubscriptionOut>>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionCalendarOutImpl implements _SubscriptionCalendarOut {
  const _$SubscriptionCalendarOutImpl({
    final Map<String, List<TrackedSubscriptionOut>> days =
        const <String, List<TrackedSubscriptionOut>>{},
  }) : _days = days;

  factory _$SubscriptionCalendarOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionCalendarOutImplFromJson(json);

  final Map<String, List<TrackedSubscriptionOut>> _days;
  @override
  @JsonKey()
  Map<String, List<TrackedSubscriptionOut>> get days {
    if (_days is EqualUnmodifiableMapView) return _days;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_days);
  }

  @override
  String toString() {
    return 'SubscriptionCalendarOut(days: $days)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionCalendarOutImpl &&
            const DeepCollectionEquality().equals(other._days, _days));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_days));

  /// Create a copy of SubscriptionCalendarOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionCalendarOutImplCopyWith<_$SubscriptionCalendarOutImpl>
  get copyWith =>
      __$$SubscriptionCalendarOutImplCopyWithImpl<
        _$SubscriptionCalendarOutImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionCalendarOutImplToJson(this);
  }
}

abstract class _SubscriptionCalendarOut implements SubscriptionCalendarOut {
  const factory _SubscriptionCalendarOut({
    final Map<String, List<TrackedSubscriptionOut>> days,
  }) = _$SubscriptionCalendarOutImpl;

  factory _SubscriptionCalendarOut.fromJson(Map<String, dynamic> json) =
      _$SubscriptionCalendarOutImpl.fromJson;

  @override
  Map<String, List<TrackedSubscriptionOut>> get days;

  /// Create a copy of SubscriptionCalendarOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionCalendarOutImplCopyWith<_$SubscriptionCalendarOutImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ManagedCategory _$ManagedCategoryFromJson(Map<String, dynamic> json) {
  return _ManagedCategory.fromJson(json);
}

/// @nodoc
mixin _$ManagedCategory {
  String get name => throw _privateConstructorUsedError;
  int get count => throw _privateConstructorUsedError;
  bool get isCustom => throw _privateConstructorUsedError;
  String get color => throw _privateConstructorUsedError;

  /// Serializes this ManagedCategory to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ManagedCategory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ManagedCategoryCopyWith<ManagedCategory> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ManagedCategoryCopyWith<$Res> {
  factory $ManagedCategoryCopyWith(
    ManagedCategory value,
    $Res Function(ManagedCategory) then,
  ) = _$ManagedCategoryCopyWithImpl<$Res, ManagedCategory>;
  @useResult
  $Res call({String name, int count, bool isCustom, String color});
}

/// @nodoc
class _$ManagedCategoryCopyWithImpl<$Res, $Val extends ManagedCategory>
    implements $ManagedCategoryCopyWith<$Res> {
  _$ManagedCategoryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ManagedCategory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? count = null,
    Object? isCustom = null,
    Object? color = null,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            count: null == count
                ? _value.count
                : count // ignore: cast_nullable_to_non_nullable
                      as int,
            isCustom: null == isCustom
                ? _value.isCustom
                : isCustom // ignore: cast_nullable_to_non_nullable
                      as bool,
            color: null == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ManagedCategoryImplCopyWith<$Res>
    implements $ManagedCategoryCopyWith<$Res> {
  factory _$$ManagedCategoryImplCopyWith(
    _$ManagedCategoryImpl value,
    $Res Function(_$ManagedCategoryImpl) then,
  ) = __$$ManagedCategoryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, int count, bool isCustom, String color});
}

/// @nodoc
class __$$ManagedCategoryImplCopyWithImpl<$Res>
    extends _$ManagedCategoryCopyWithImpl<$Res, _$ManagedCategoryImpl>
    implements _$$ManagedCategoryImplCopyWith<$Res> {
  __$$ManagedCategoryImplCopyWithImpl(
    _$ManagedCategoryImpl _value,
    $Res Function(_$ManagedCategoryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ManagedCategory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? count = null,
    Object? isCustom = null,
    Object? color = null,
  }) {
    return _then(
      _$ManagedCategoryImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        count: null == count
            ? _value.count
            : count // ignore: cast_nullable_to_non_nullable
                  as int,
        isCustom: null == isCustom
            ? _value.isCustom
            : isCustom // ignore: cast_nullable_to_non_nullable
                  as bool,
        color: null == color
            ? _value.color
            : color // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ManagedCategoryImpl implements _ManagedCategory {
  const _$ManagedCategoryImpl({
    required this.name,
    this.count = 0,
    this.isCustom = false,
    this.color = '',
  });

  factory _$ManagedCategoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$ManagedCategoryImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey()
  final int count;
  @override
  @JsonKey()
  final bool isCustom;
  @override
  @JsonKey()
  final String color;

  @override
  String toString() {
    return 'ManagedCategory(name: $name, count: $count, isCustom: $isCustom, color: $color)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ManagedCategoryImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.isCustom, isCustom) ||
                other.isCustom == isCustom) &&
            (identical(other.color, color) || other.color == color));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, count, isCustom, color);

  /// Create a copy of ManagedCategory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ManagedCategoryImplCopyWith<_$ManagedCategoryImpl> get copyWith =>
      __$$ManagedCategoryImplCopyWithImpl<_$ManagedCategoryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ManagedCategoryImplToJson(this);
  }
}

abstract class _ManagedCategory implements ManagedCategory {
  const factory _ManagedCategory({
    required final String name,
    final int count,
    final bool isCustom,
    final String color,
  }) = _$ManagedCategoryImpl;

  factory _ManagedCategory.fromJson(Map<String, dynamic> json) =
      _$ManagedCategoryImpl.fromJson;

  @override
  String get name;
  @override
  int get count;
  @override
  bool get isCustom;
  @override
  String get color;

  /// Create a copy of ManagedCategory
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ManagedCategoryImplCopyWith<_$ManagedCategoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BudgetStatusOut _$BudgetStatusOutFromJson(Map<String, dynamic> json) {
  return _BudgetStatusOut.fromJson(json);
}

/// @nodoc
mixin _$BudgetStatusOut {
  bool get set => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get limit => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get spent => throw _privateConstructorUsedError;
  List<String> get excludedCurrencies => throw _privateConstructorUsedError;

  /// Serializes this BudgetStatusOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BudgetStatusOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BudgetStatusOutCopyWith<BudgetStatusOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BudgetStatusOutCopyWith<$Res> {
  factory $BudgetStatusOutCopyWith(
    BudgetStatusOut value,
    $Res Function(BudgetStatusOut) then,
  ) = _$BudgetStatusOutCopyWithImpl<$Res, BudgetStatusOut>;
  @useResult
  $Res call({
    bool set,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double limit,
    String currency,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double spent,
    List<String> excludedCurrencies,
  });
}

/// @nodoc
class _$BudgetStatusOutCopyWithImpl<$Res, $Val extends BudgetStatusOut>
    implements $BudgetStatusOutCopyWith<$Res> {
  _$BudgetStatusOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BudgetStatusOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? set = null,
    Object? limit = null,
    Object? currency = null,
    Object? spent = null,
    Object? excludedCurrencies = null,
  }) {
    return _then(
      _value.copyWith(
            set: null == set
                ? _value.set
                : set // ignore: cast_nullable_to_non_nullable
                      as bool,
            limit: null == limit
                ? _value.limit
                : limit // ignore: cast_nullable_to_non_nullable
                      as double,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            spent: null == spent
                ? _value.spent
                : spent // ignore: cast_nullable_to_non_nullable
                      as double,
            excludedCurrencies: null == excludedCurrencies
                ? _value.excludedCurrencies
                : excludedCurrencies // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BudgetStatusOutImplCopyWith<$Res>
    implements $BudgetStatusOutCopyWith<$Res> {
  factory _$$BudgetStatusOutImplCopyWith(
    _$BudgetStatusOutImpl value,
    $Res Function(_$BudgetStatusOutImpl) then,
  ) = __$$BudgetStatusOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool set,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double limit,
    String currency,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double spent,
    List<String> excludedCurrencies,
  });
}

/// @nodoc
class __$$BudgetStatusOutImplCopyWithImpl<$Res>
    extends _$BudgetStatusOutCopyWithImpl<$Res, _$BudgetStatusOutImpl>
    implements _$$BudgetStatusOutImplCopyWith<$Res> {
  __$$BudgetStatusOutImplCopyWithImpl(
    _$BudgetStatusOutImpl _value,
    $Res Function(_$BudgetStatusOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BudgetStatusOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? set = null,
    Object? limit = null,
    Object? currency = null,
    Object? spent = null,
    Object? excludedCurrencies = null,
  }) {
    return _then(
      _$BudgetStatusOutImpl(
        set: null == set
            ? _value.set
            : set // ignore: cast_nullable_to_non_nullable
                  as bool,
        limit: null == limit
            ? _value.limit
            : limit // ignore: cast_nullable_to_non_nullable
                  as double,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        spent: null == spent
            ? _value.spent
            : spent // ignore: cast_nullable_to_non_nullable
                  as double,
        excludedCurrencies: null == excludedCurrencies
            ? _value._excludedCurrencies
            : excludedCurrencies // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BudgetStatusOutImpl implements _BudgetStatusOut {
  const _$BudgetStatusOutImpl({
    this.set = false,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.limit = 0,
    this.currency = 'USD',
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.spent = 0,
    final List<String> excludedCurrencies = const <String>[],
  }) : _excludedCurrencies = excludedCurrencies;

  factory _$BudgetStatusOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$BudgetStatusOutImplFromJson(json);

  @override
  @JsonKey()
  final bool set;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double limit;
  @override
  @JsonKey()
  final String currency;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double spent;
  final List<String> _excludedCurrencies;
  @override
  @JsonKey()
  List<String> get excludedCurrencies {
    if (_excludedCurrencies is EqualUnmodifiableListView)
      return _excludedCurrencies;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_excludedCurrencies);
  }

  @override
  String toString() {
    return 'BudgetStatusOut(set: $set, limit: $limit, currency: $currency, spent: $spent, excludedCurrencies: $excludedCurrencies)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BudgetStatusOutImpl &&
            (identical(other.set, set) || other.set == set) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.spent, spent) || other.spent == spent) &&
            const DeepCollectionEquality().equals(
              other._excludedCurrencies,
              _excludedCurrencies,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    set,
    limit,
    currency,
    spent,
    const DeepCollectionEquality().hash(_excludedCurrencies),
  );

  /// Create a copy of BudgetStatusOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BudgetStatusOutImplCopyWith<_$BudgetStatusOutImpl> get copyWith =>
      __$$BudgetStatusOutImplCopyWithImpl<_$BudgetStatusOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$BudgetStatusOutImplToJson(this);
  }
}

abstract class _BudgetStatusOut implements BudgetStatusOut {
  const factory _BudgetStatusOut({
    final bool set,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double limit,
    final String currency,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double spent,
    final List<String> excludedCurrencies,
  }) = _$BudgetStatusOutImpl;

  factory _BudgetStatusOut.fromJson(Map<String, dynamic> json) =
      _$BudgetStatusOutImpl.fromJson;

  @override
  bool get set;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get limit;
  @override
  String get currency;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get spent;
  @override
  List<String> get excludedCurrencies;

  /// Create a copy of BudgetStatusOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BudgetStatusOutImplCopyWith<_$BudgetStatusOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BudgetsStatusOut _$BudgetsStatusOutFromJson(Map<String, dynamic> json) {
  return _BudgetsStatusOut.fromJson(json);
}

/// @nodoc
mixin _$BudgetsStatusOut {
  List<BudgetStatusOut> get budgets => throw _privateConstructorUsedError;

  /// Serializes this BudgetsStatusOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BudgetsStatusOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BudgetsStatusOutCopyWith<BudgetsStatusOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BudgetsStatusOutCopyWith<$Res> {
  factory $BudgetsStatusOutCopyWith(
    BudgetsStatusOut value,
    $Res Function(BudgetsStatusOut) then,
  ) = _$BudgetsStatusOutCopyWithImpl<$Res, BudgetsStatusOut>;
  @useResult
  $Res call({List<BudgetStatusOut> budgets});
}

/// @nodoc
class _$BudgetsStatusOutCopyWithImpl<$Res, $Val extends BudgetsStatusOut>
    implements $BudgetsStatusOutCopyWith<$Res> {
  _$BudgetsStatusOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BudgetsStatusOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? budgets = null}) {
    return _then(
      _value.copyWith(
            budgets: null == budgets
                ? _value.budgets
                : budgets // ignore: cast_nullable_to_non_nullable
                      as List<BudgetStatusOut>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BudgetsStatusOutImplCopyWith<$Res>
    implements $BudgetsStatusOutCopyWith<$Res> {
  factory _$$BudgetsStatusOutImplCopyWith(
    _$BudgetsStatusOutImpl value,
    $Res Function(_$BudgetsStatusOutImpl) then,
  ) = __$$BudgetsStatusOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<BudgetStatusOut> budgets});
}

/// @nodoc
class __$$BudgetsStatusOutImplCopyWithImpl<$Res>
    extends _$BudgetsStatusOutCopyWithImpl<$Res, _$BudgetsStatusOutImpl>
    implements _$$BudgetsStatusOutImplCopyWith<$Res> {
  __$$BudgetsStatusOutImplCopyWithImpl(
    _$BudgetsStatusOutImpl _value,
    $Res Function(_$BudgetsStatusOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BudgetsStatusOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? budgets = null}) {
    return _then(
      _$BudgetsStatusOutImpl(
        budgets: null == budgets
            ? _value._budgets
            : budgets // ignore: cast_nullable_to_non_nullable
                  as List<BudgetStatusOut>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BudgetsStatusOutImpl implements _BudgetsStatusOut {
  const _$BudgetsStatusOutImpl({
    final List<BudgetStatusOut> budgets = const <BudgetStatusOut>[],
  }) : _budgets = budgets;

  factory _$BudgetsStatusOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$BudgetsStatusOutImplFromJson(json);

  final List<BudgetStatusOut> _budgets;
  @override
  @JsonKey()
  List<BudgetStatusOut> get budgets {
    if (_budgets is EqualUnmodifiableListView) return _budgets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_budgets);
  }

  @override
  String toString() {
    return 'BudgetsStatusOut(budgets: $budgets)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BudgetsStatusOutImpl &&
            const DeepCollectionEquality().equals(other._budgets, _budgets));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_budgets));

  /// Create a copy of BudgetsStatusOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BudgetsStatusOutImplCopyWith<_$BudgetsStatusOutImpl> get copyWith =>
      __$$BudgetsStatusOutImplCopyWithImpl<_$BudgetsStatusOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$BudgetsStatusOutImplToJson(this);
  }
}

abstract class _BudgetsStatusOut implements BudgetsStatusOut {
  const factory _BudgetsStatusOut({final List<BudgetStatusOut> budgets}) =
      _$BudgetsStatusOutImpl;

  factory _BudgetsStatusOut.fromJson(Map<String, dynamic> json) =
      _$BudgetsStatusOutImpl.fromJson;

  @override
  List<BudgetStatusOut> get budgets;

  /// Create a copy of BudgetsStatusOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BudgetsStatusOutImplCopyWith<_$BudgetsStatusOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BudgetSetInput _$BudgetSetInputFromJson(Map<String, dynamic> json) {
  return _BudgetSetInput.fromJson(json);
}

/// @nodoc
mixin _$BudgetSetInput {
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get monthlyLimit => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;

  /// Serializes this BudgetSetInput to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BudgetSetInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BudgetSetInputCopyWith<BudgetSetInput> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BudgetSetInputCopyWith<$Res> {
  factory $BudgetSetInputCopyWith(
    BudgetSetInput value,
    $Res Function(BudgetSetInput) then,
  ) = _$BudgetSetInputCopyWithImpl<$Res, BudgetSetInput>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double monthlyLimit,
    String currency,
  });
}

/// @nodoc
class _$BudgetSetInputCopyWithImpl<$Res, $Val extends BudgetSetInput>
    implements $BudgetSetInputCopyWith<$Res> {
  _$BudgetSetInputCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BudgetSetInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? monthlyLimit = null, Object? currency = null}) {
    return _then(
      _value.copyWith(
            monthlyLimit: null == monthlyLimit
                ? _value.monthlyLimit
                : monthlyLimit // ignore: cast_nullable_to_non_nullable
                      as double,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BudgetSetInputImplCopyWith<$Res>
    implements $BudgetSetInputCopyWith<$Res> {
  factory _$$BudgetSetInputImplCopyWith(
    _$BudgetSetInputImpl value,
    $Res Function(_$BudgetSetInputImpl) then,
  ) = __$$BudgetSetInputImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double monthlyLimit,
    String currency,
  });
}

/// @nodoc
class __$$BudgetSetInputImplCopyWithImpl<$Res>
    extends _$BudgetSetInputCopyWithImpl<$Res, _$BudgetSetInputImpl>
    implements _$$BudgetSetInputImplCopyWith<$Res> {
  __$$BudgetSetInputImplCopyWithImpl(
    _$BudgetSetInputImpl _value,
    $Res Function(_$BudgetSetInputImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BudgetSetInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? monthlyLimit = null, Object? currency = null}) {
    return _then(
      _$BudgetSetInputImpl(
        monthlyLimit: null == monthlyLimit
            ? _value.monthlyLimit
            : monthlyLimit // ignore: cast_nullable_to_non_nullable
                  as double,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BudgetSetInputImpl implements _BudgetSetInput {
  const _$BudgetSetInputImpl({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    required this.monthlyLimit,
    required this.currency,
  });

  factory _$BudgetSetInputImpl.fromJson(Map<String, dynamic> json) =>
      _$$BudgetSetInputImplFromJson(json);

  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double monthlyLimit;
  @override
  final String currency;

  @override
  String toString() {
    return 'BudgetSetInput(monthlyLimit: $monthlyLimit, currency: $currency)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BudgetSetInputImpl &&
            (identical(other.monthlyLimit, monthlyLimit) ||
                other.monthlyLimit == monthlyLimit) &&
            (identical(other.currency, currency) ||
                other.currency == currency));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, monthlyLimit, currency);

  /// Create a copy of BudgetSetInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BudgetSetInputImplCopyWith<_$BudgetSetInputImpl> get copyWith =>
      __$$BudgetSetInputImplCopyWithImpl<_$BudgetSetInputImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$BudgetSetInputImplToJson(this);
  }
}

abstract class _BudgetSetInput implements BudgetSetInput {
  const factory _BudgetSetInput({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    required final double monthlyLimit,
    required final String currency,
  }) = _$BudgetSetInputImpl;

  factory _BudgetSetInput.fromJson(Map<String, dynamic> json) =
      _$BudgetSetInputImpl.fromJson;

  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get monthlyLimit;
  @override
  String get currency;

  /// Create a copy of BudgetSetInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BudgetSetInputImplCopyWith<_$BudgetSetInputImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BudgetsSetInput _$BudgetsSetInputFromJson(Map<String, dynamic> json) {
  return _BudgetsSetInput.fromJson(json);
}

/// @nodoc
mixin _$BudgetsSetInput {
  List<BudgetSetInput> get budgets => throw _privateConstructorUsedError;

  /// Serializes this BudgetsSetInput to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BudgetsSetInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BudgetsSetInputCopyWith<BudgetsSetInput> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BudgetsSetInputCopyWith<$Res> {
  factory $BudgetsSetInputCopyWith(
    BudgetsSetInput value,
    $Res Function(BudgetsSetInput) then,
  ) = _$BudgetsSetInputCopyWithImpl<$Res, BudgetsSetInput>;
  @useResult
  $Res call({List<BudgetSetInput> budgets});
}

/// @nodoc
class _$BudgetsSetInputCopyWithImpl<$Res, $Val extends BudgetsSetInput>
    implements $BudgetsSetInputCopyWith<$Res> {
  _$BudgetsSetInputCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BudgetsSetInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? budgets = null}) {
    return _then(
      _value.copyWith(
            budgets: null == budgets
                ? _value.budgets
                : budgets // ignore: cast_nullable_to_non_nullable
                      as List<BudgetSetInput>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BudgetsSetInputImplCopyWith<$Res>
    implements $BudgetsSetInputCopyWith<$Res> {
  factory _$$BudgetsSetInputImplCopyWith(
    _$BudgetsSetInputImpl value,
    $Res Function(_$BudgetsSetInputImpl) then,
  ) = __$$BudgetsSetInputImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<BudgetSetInput> budgets});
}

/// @nodoc
class __$$BudgetsSetInputImplCopyWithImpl<$Res>
    extends _$BudgetsSetInputCopyWithImpl<$Res, _$BudgetsSetInputImpl>
    implements _$$BudgetsSetInputImplCopyWith<$Res> {
  __$$BudgetsSetInputImplCopyWithImpl(
    _$BudgetsSetInputImpl _value,
    $Res Function(_$BudgetsSetInputImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BudgetsSetInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? budgets = null}) {
    return _then(
      _$BudgetsSetInputImpl(
        budgets: null == budgets
            ? _value._budgets
            : budgets // ignore: cast_nullable_to_non_nullable
                  as List<BudgetSetInput>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BudgetsSetInputImpl implements _BudgetsSetInput {
  const _$BudgetsSetInputImpl({
    final List<BudgetSetInput> budgets = const <BudgetSetInput>[],
  }) : _budgets = budgets;

  factory _$BudgetsSetInputImpl.fromJson(Map<String, dynamic> json) =>
      _$$BudgetsSetInputImplFromJson(json);

  final List<BudgetSetInput> _budgets;
  @override
  @JsonKey()
  List<BudgetSetInput> get budgets {
    if (_budgets is EqualUnmodifiableListView) return _budgets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_budgets);
  }

  @override
  String toString() {
    return 'BudgetsSetInput(budgets: $budgets)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BudgetsSetInputImpl &&
            const DeepCollectionEquality().equals(other._budgets, _budgets));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_budgets));

  /// Create a copy of BudgetsSetInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BudgetsSetInputImplCopyWith<_$BudgetsSetInputImpl> get copyWith =>
      __$$BudgetsSetInputImplCopyWithImpl<_$BudgetsSetInputImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$BudgetsSetInputImplToJson(this);
  }
}

abstract class _BudgetsSetInput implements BudgetsSetInput {
  const factory _BudgetsSetInput({final List<BudgetSetInput> budgets}) =
      _$BudgetsSetInputImpl;

  factory _BudgetsSetInput.fromJson(Map<String, dynamic> json) =
      _$BudgetsSetInputImpl.fromJson;

  @override
  List<BudgetSetInput> get budgets;

  /// Create a copy of BudgetsSetInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BudgetsSetInputImplCopyWith<_$BudgetsSetInputImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SubscriptionSavedView _$SubscriptionSavedViewFromJson(
  Map<String, dynamic> json,
) {
  return _SubscriptionSavedView.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionSavedView {
  String get key => throw _privateConstructorUsedError;
  String get label => throw _privateConstructorUsedError;
  String get search => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get due => throw _privateConstructorUsedError;
  bool get risk => throw _privateConstructorUsedError;
  String get sortKey => throw _privateConstructorUsedError;
  bool get sortAsc => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionSavedView to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionSavedView
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionSavedViewCopyWith<SubscriptionSavedView> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionSavedViewCopyWith<$Res> {
  factory $SubscriptionSavedViewCopyWith(
    SubscriptionSavedView value,
    $Res Function(SubscriptionSavedView) then,
  ) = _$SubscriptionSavedViewCopyWithImpl<$Res, SubscriptionSavedView>;
  @useResult
  $Res call({
    String key,
    String label,
    String search,
    String category,
    String status,
    String due,
    bool risk,
    String sortKey,
    bool sortAsc,
  });
}

/// @nodoc
class _$SubscriptionSavedViewCopyWithImpl<
  $Res,
  $Val extends SubscriptionSavedView
>
    implements $SubscriptionSavedViewCopyWith<$Res> {
  _$SubscriptionSavedViewCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionSavedView
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? key = null,
    Object? label = null,
    Object? search = null,
    Object? category = null,
    Object? status = null,
    Object? due = null,
    Object? risk = null,
    Object? sortKey = null,
    Object? sortAsc = null,
  }) {
    return _then(
      _value.copyWith(
            key: null == key
                ? _value.key
                : key // ignore: cast_nullable_to_non_nullable
                      as String,
            label: null == label
                ? _value.label
                : label // ignore: cast_nullable_to_non_nullable
                      as String,
            search: null == search
                ? _value.search
                : search // ignore: cast_nullable_to_non_nullable
                      as String,
            category: null == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            due: null == due
                ? _value.due
                : due // ignore: cast_nullable_to_non_nullable
                      as String,
            risk: null == risk
                ? _value.risk
                : risk // ignore: cast_nullable_to_non_nullable
                      as bool,
            sortKey: null == sortKey
                ? _value.sortKey
                : sortKey // ignore: cast_nullable_to_non_nullable
                      as String,
            sortAsc: null == sortAsc
                ? _value.sortAsc
                : sortAsc // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SubscriptionSavedViewImplCopyWith<$Res>
    implements $SubscriptionSavedViewCopyWith<$Res> {
  factory _$$SubscriptionSavedViewImplCopyWith(
    _$SubscriptionSavedViewImpl value,
    $Res Function(_$SubscriptionSavedViewImpl) then,
  ) = __$$SubscriptionSavedViewImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String key,
    String label,
    String search,
    String category,
    String status,
    String due,
    bool risk,
    String sortKey,
    bool sortAsc,
  });
}

/// @nodoc
class __$$SubscriptionSavedViewImplCopyWithImpl<$Res>
    extends
        _$SubscriptionSavedViewCopyWithImpl<$Res, _$SubscriptionSavedViewImpl>
    implements _$$SubscriptionSavedViewImplCopyWith<$Res> {
  __$$SubscriptionSavedViewImplCopyWithImpl(
    _$SubscriptionSavedViewImpl _value,
    $Res Function(_$SubscriptionSavedViewImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubscriptionSavedView
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? key = null,
    Object? label = null,
    Object? search = null,
    Object? category = null,
    Object? status = null,
    Object? due = null,
    Object? risk = null,
    Object? sortKey = null,
    Object? sortAsc = null,
  }) {
    return _then(
      _$SubscriptionSavedViewImpl(
        key: null == key
            ? _value.key
            : key // ignore: cast_nullable_to_non_nullable
                  as String,
        label: null == label
            ? _value.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String,
        search: null == search
            ? _value.search
            : search // ignore: cast_nullable_to_non_nullable
                  as String,
        category: null == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        due: null == due
            ? _value.due
            : due // ignore: cast_nullable_to_non_nullable
                  as String,
        risk: null == risk
            ? _value.risk
            : risk // ignore: cast_nullable_to_non_nullable
                  as bool,
        sortKey: null == sortKey
            ? _value.sortKey
            : sortKey // ignore: cast_nullable_to_non_nullable
                  as String,
        sortAsc: null == sortAsc
            ? _value.sortAsc
            : sortAsc // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionSavedViewImpl implements _SubscriptionSavedView {
  const _$SubscriptionSavedViewImpl({
    required this.key,
    required this.label,
    this.search = '',
    this.category = '',
    this.status = 'all',
    this.due = '',
    this.risk = false,
    this.sortKey = 'nextBilling',
    this.sortAsc = true,
  });

  factory _$SubscriptionSavedViewImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionSavedViewImplFromJson(json);

  @override
  final String key;
  @override
  final String label;
  @override
  @JsonKey()
  final String search;
  @override
  @JsonKey()
  final String category;
  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey()
  final String due;
  @override
  @JsonKey()
  final bool risk;
  @override
  @JsonKey()
  final String sortKey;
  @override
  @JsonKey()
  final bool sortAsc;

  @override
  String toString() {
    return 'SubscriptionSavedView(key: $key, label: $label, search: $search, category: $category, status: $status, due: $due, risk: $risk, sortKey: $sortKey, sortAsc: $sortAsc)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionSavedViewImpl &&
            (identical(other.key, key) || other.key == key) &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.search, search) || other.search == search) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.due, due) || other.due == due) &&
            (identical(other.risk, risk) || other.risk == risk) &&
            (identical(other.sortKey, sortKey) || other.sortKey == sortKey) &&
            (identical(other.sortAsc, sortAsc) || other.sortAsc == sortAsc));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    key,
    label,
    search,
    category,
    status,
    due,
    risk,
    sortKey,
    sortAsc,
  );

  /// Create a copy of SubscriptionSavedView
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionSavedViewImplCopyWith<_$SubscriptionSavedViewImpl>
  get copyWith =>
      __$$SubscriptionSavedViewImplCopyWithImpl<_$SubscriptionSavedViewImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionSavedViewImplToJson(this);
  }
}

abstract class _SubscriptionSavedView implements SubscriptionSavedView {
  const factory _SubscriptionSavedView({
    required final String key,
    required final String label,
    final String search,
    final String category,
    final String status,
    final String due,
    final bool risk,
    final String sortKey,
    final bool sortAsc,
  }) = _$SubscriptionSavedViewImpl;

  factory _SubscriptionSavedView.fromJson(Map<String, dynamic> json) =
      _$SubscriptionSavedViewImpl.fromJson;

  @override
  String get key;
  @override
  String get label;
  @override
  String get search;
  @override
  String get category;
  @override
  String get status;
  @override
  String get due;
  @override
  bool get risk;
  @override
  String get sortKey;
  @override
  bool get sortAsc;

  /// Create a copy of SubscriptionSavedView
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionSavedViewImplCopyWith<_$SubscriptionSavedViewImpl>
  get copyWith => throw _privateConstructorUsedError;
}

SubscriptionBulkReminderRequest _$SubscriptionBulkReminderRequestFromJson(
  Map<String, dynamic> json,
) {
  return _SubscriptionBulkReminderRequest.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionBulkReminderRequest {
  List<String> get subscriptionIds => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  DateTime? get reminderAt => throw _privateConstructorUsedError;
  String get note => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionBulkReminderRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionBulkReminderRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionBulkReminderRequestCopyWith<SubscriptionBulkReminderRequest>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionBulkReminderRequestCopyWith<$Res> {
  factory $SubscriptionBulkReminderRequestCopyWith(
    SubscriptionBulkReminderRequest value,
    $Res Function(SubscriptionBulkReminderRequest) then,
  ) =
      _$SubscriptionBulkReminderRequestCopyWithImpl<
        $Res,
        SubscriptionBulkReminderRequest
      >;
  @useResult
  $Res call({
    List<String> subscriptionIds,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? reminderAt,
    String note,
  });
}

/// @nodoc
class _$SubscriptionBulkReminderRequestCopyWithImpl<
  $Res,
  $Val extends SubscriptionBulkReminderRequest
>
    implements $SubscriptionBulkReminderRequestCopyWith<$Res> {
  _$SubscriptionBulkReminderRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionBulkReminderRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? subscriptionIds = null,
    Object? reminderAt = freezed,
    Object? note = null,
  }) {
    return _then(
      _value.copyWith(
            subscriptionIds: null == subscriptionIds
                ? _value.subscriptionIds
                : subscriptionIds // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            reminderAt: freezed == reminderAt
                ? _value.reminderAt
                : reminderAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            note: null == note
                ? _value.note
                : note // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SubscriptionBulkReminderRequestImplCopyWith<$Res>
    implements $SubscriptionBulkReminderRequestCopyWith<$Res> {
  factory _$$SubscriptionBulkReminderRequestImplCopyWith(
    _$SubscriptionBulkReminderRequestImpl value,
    $Res Function(_$SubscriptionBulkReminderRequestImpl) then,
  ) = __$$SubscriptionBulkReminderRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<String> subscriptionIds,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? reminderAt,
    String note,
  });
}

/// @nodoc
class __$$SubscriptionBulkReminderRequestImplCopyWithImpl<$Res>
    extends
        _$SubscriptionBulkReminderRequestCopyWithImpl<
          $Res,
          _$SubscriptionBulkReminderRequestImpl
        >
    implements _$$SubscriptionBulkReminderRequestImplCopyWith<$Res> {
  __$$SubscriptionBulkReminderRequestImplCopyWithImpl(
    _$SubscriptionBulkReminderRequestImpl _value,
    $Res Function(_$SubscriptionBulkReminderRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubscriptionBulkReminderRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? subscriptionIds = null,
    Object? reminderAt = freezed,
    Object? note = null,
  }) {
    return _then(
      _$SubscriptionBulkReminderRequestImpl(
        subscriptionIds: null == subscriptionIds
            ? _value._subscriptionIds
            : subscriptionIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        reminderAt: freezed == reminderAt
            ? _value.reminderAt
            : reminderAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        note: null == note
            ? _value.note
            : note // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionBulkReminderRequestImpl
    implements _SubscriptionBulkReminderRequest {
  const _$SubscriptionBulkReminderRequestImpl({
    required final List<String> subscriptionIds,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    this.reminderAt,
    this.note = '',
  }) : _subscriptionIds = subscriptionIds;

  factory _$SubscriptionBulkReminderRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$SubscriptionBulkReminderRequestImplFromJson(json);

  final List<String> _subscriptionIds;
  @override
  List<String> get subscriptionIds {
    if (_subscriptionIds is EqualUnmodifiableListView) return _subscriptionIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_subscriptionIds);
  }

  @override
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  final DateTime? reminderAt;
  @override
  @JsonKey()
  final String note;

  @override
  String toString() {
    return 'SubscriptionBulkReminderRequest(subscriptionIds: $subscriptionIds, reminderAt: $reminderAt, note: $note)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionBulkReminderRequestImpl &&
            const DeepCollectionEquality().equals(
              other._subscriptionIds,
              _subscriptionIds,
            ) &&
            (identical(other.reminderAt, reminderAt) ||
                other.reminderAt == reminderAt) &&
            (identical(other.note, note) || other.note == note));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_subscriptionIds),
    reminderAt,
    note,
  );

  /// Create a copy of SubscriptionBulkReminderRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionBulkReminderRequestImplCopyWith<
    _$SubscriptionBulkReminderRequestImpl
  >
  get copyWith =>
      __$$SubscriptionBulkReminderRequestImplCopyWithImpl<
        _$SubscriptionBulkReminderRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionBulkReminderRequestImplToJson(this);
  }
}

abstract class _SubscriptionBulkReminderRequest
    implements SubscriptionBulkReminderRequest {
  const factory _SubscriptionBulkReminderRequest({
    required final List<String> subscriptionIds,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    final DateTime? reminderAt,
    final String note,
  }) = _$SubscriptionBulkReminderRequestImpl;

  factory _SubscriptionBulkReminderRequest.fromJson(Map<String, dynamic> json) =
      _$SubscriptionBulkReminderRequestImpl.fromJson;

  @override
  List<String> get subscriptionIds;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)
  DateTime? get reminderAt;
  @override
  String get note;

  /// Create a copy of SubscriptionBulkReminderRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionBulkReminderRequestImplCopyWith<
    _$SubscriptionBulkReminderRequestImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

SubscriptionBulkReminderResponse _$SubscriptionBulkReminderResponseFromJson(
  Map<String, dynamic> json,
) {
  return _SubscriptionBulkReminderResponse.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionBulkReminderResponse {
  int get count => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionBulkReminderResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionBulkReminderResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionBulkReminderResponseCopyWith<SubscriptionBulkReminderResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionBulkReminderResponseCopyWith<$Res> {
  factory $SubscriptionBulkReminderResponseCopyWith(
    SubscriptionBulkReminderResponse value,
    $Res Function(SubscriptionBulkReminderResponse) then,
  ) =
      _$SubscriptionBulkReminderResponseCopyWithImpl<
        $Res,
        SubscriptionBulkReminderResponse
      >;
  @useResult
  $Res call({int count});
}

/// @nodoc
class _$SubscriptionBulkReminderResponseCopyWithImpl<
  $Res,
  $Val extends SubscriptionBulkReminderResponse
>
    implements $SubscriptionBulkReminderResponseCopyWith<$Res> {
  _$SubscriptionBulkReminderResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionBulkReminderResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? count = null}) {
    return _then(
      _value.copyWith(
            count: null == count
                ? _value.count
                : count // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SubscriptionBulkReminderResponseImplCopyWith<$Res>
    implements $SubscriptionBulkReminderResponseCopyWith<$Res> {
  factory _$$SubscriptionBulkReminderResponseImplCopyWith(
    _$SubscriptionBulkReminderResponseImpl value,
    $Res Function(_$SubscriptionBulkReminderResponseImpl) then,
  ) = __$$SubscriptionBulkReminderResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int count});
}

/// @nodoc
class __$$SubscriptionBulkReminderResponseImplCopyWithImpl<$Res>
    extends
        _$SubscriptionBulkReminderResponseCopyWithImpl<
          $Res,
          _$SubscriptionBulkReminderResponseImpl
        >
    implements _$$SubscriptionBulkReminderResponseImplCopyWith<$Res> {
  __$$SubscriptionBulkReminderResponseImplCopyWithImpl(
    _$SubscriptionBulkReminderResponseImpl _value,
    $Res Function(_$SubscriptionBulkReminderResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubscriptionBulkReminderResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? count = null}) {
    return _then(
      _$SubscriptionBulkReminderResponseImpl(
        count: null == count
            ? _value.count
            : count // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionBulkReminderResponseImpl
    implements _SubscriptionBulkReminderResponse {
  const _$SubscriptionBulkReminderResponseImpl({this.count = 0});

  factory _$SubscriptionBulkReminderResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$SubscriptionBulkReminderResponseImplFromJson(json);

  @override
  @JsonKey()
  final int count;

  @override
  String toString() {
    return 'SubscriptionBulkReminderResponse(count: $count)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionBulkReminderResponseImpl &&
            (identical(other.count, count) || other.count == count));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, count);

  /// Create a copy of SubscriptionBulkReminderResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionBulkReminderResponseImplCopyWith<
    _$SubscriptionBulkReminderResponseImpl
  >
  get copyWith =>
      __$$SubscriptionBulkReminderResponseImplCopyWithImpl<
        _$SubscriptionBulkReminderResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionBulkReminderResponseImplToJson(this);
  }
}

abstract class _SubscriptionBulkReminderResponse
    implements SubscriptionBulkReminderResponse {
  const factory _SubscriptionBulkReminderResponse({final int count}) =
      _$SubscriptionBulkReminderResponseImpl;

  factory _SubscriptionBulkReminderResponse.fromJson(
    Map<String, dynamic> json,
  ) = _$SubscriptionBulkReminderResponseImpl.fromJson;

  @override
  int get count;

  /// Create a copy of SubscriptionBulkReminderResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionBulkReminderResponseImplCopyWith<
    _$SubscriptionBulkReminderResponseImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

SubscriptionExportRequest _$SubscriptionExportRequestFromJson(
  Map<String, dynamic> json,
) {
  return _SubscriptionExportRequest.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionExportRequest {
  SubscriptionExportFormat get format => throw _privateConstructorUsedError;
  String? get presetKey => throw _privateConstructorUsedError;
  List<String> get subscriptionIds => throw _privateConstructorUsedError;
  String? get search => throw _privateConstructorUsedError;
  String? get category => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  String? get due => throw _privateConstructorUsedError;
  bool? get risk => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionExportRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionExportRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionExportRequestCopyWith<SubscriptionExportRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionExportRequestCopyWith<$Res> {
  factory $SubscriptionExportRequestCopyWith(
    SubscriptionExportRequest value,
    $Res Function(SubscriptionExportRequest) then,
  ) = _$SubscriptionExportRequestCopyWithImpl<$Res, SubscriptionExportRequest>;
  @useResult
  $Res call({
    SubscriptionExportFormat format,
    String? presetKey,
    List<String> subscriptionIds,
    String? search,
    String? category,
    String? status,
    String? due,
    bool? risk,
  });
}

/// @nodoc
class _$SubscriptionExportRequestCopyWithImpl<
  $Res,
  $Val extends SubscriptionExportRequest
>
    implements $SubscriptionExportRequestCopyWith<$Res> {
  _$SubscriptionExportRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionExportRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? format = null,
    Object? presetKey = freezed,
    Object? subscriptionIds = null,
    Object? search = freezed,
    Object? category = freezed,
    Object? status = freezed,
    Object? due = freezed,
    Object? risk = freezed,
  }) {
    return _then(
      _value.copyWith(
            format: null == format
                ? _value.format
                : format // ignore: cast_nullable_to_non_nullable
                      as SubscriptionExportFormat,
            presetKey: freezed == presetKey
                ? _value.presetKey
                : presetKey // ignore: cast_nullable_to_non_nullable
                      as String?,
            subscriptionIds: null == subscriptionIds
                ? _value.subscriptionIds
                : subscriptionIds // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            search: freezed == search
                ? _value.search
                : search // ignore: cast_nullable_to_non_nullable
                      as String?,
            category: freezed == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String?,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String?,
            due: freezed == due
                ? _value.due
                : due // ignore: cast_nullable_to_non_nullable
                      as String?,
            risk: freezed == risk
                ? _value.risk
                : risk // ignore: cast_nullable_to_non_nullable
                      as bool?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SubscriptionExportRequestImplCopyWith<$Res>
    implements $SubscriptionExportRequestCopyWith<$Res> {
  factory _$$SubscriptionExportRequestImplCopyWith(
    _$SubscriptionExportRequestImpl value,
    $Res Function(_$SubscriptionExportRequestImpl) then,
  ) = __$$SubscriptionExportRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    SubscriptionExportFormat format,
    String? presetKey,
    List<String> subscriptionIds,
    String? search,
    String? category,
    String? status,
    String? due,
    bool? risk,
  });
}

/// @nodoc
class __$$SubscriptionExportRequestImplCopyWithImpl<$Res>
    extends
        _$SubscriptionExportRequestCopyWithImpl<
          $Res,
          _$SubscriptionExportRequestImpl
        >
    implements _$$SubscriptionExportRequestImplCopyWith<$Res> {
  __$$SubscriptionExportRequestImplCopyWithImpl(
    _$SubscriptionExportRequestImpl _value,
    $Res Function(_$SubscriptionExportRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubscriptionExportRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? format = null,
    Object? presetKey = freezed,
    Object? subscriptionIds = null,
    Object? search = freezed,
    Object? category = freezed,
    Object? status = freezed,
    Object? due = freezed,
    Object? risk = freezed,
  }) {
    return _then(
      _$SubscriptionExportRequestImpl(
        format: null == format
            ? _value.format
            : format // ignore: cast_nullable_to_non_nullable
                  as SubscriptionExportFormat,
        presetKey: freezed == presetKey
            ? _value.presetKey
            : presetKey // ignore: cast_nullable_to_non_nullable
                  as String?,
        subscriptionIds: null == subscriptionIds
            ? _value._subscriptionIds
            : subscriptionIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        search: freezed == search
            ? _value.search
            : search // ignore: cast_nullable_to_non_nullable
                  as String?,
        category: freezed == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String?,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String?,
        due: freezed == due
            ? _value.due
            : due // ignore: cast_nullable_to_non_nullable
                  as String?,
        risk: freezed == risk
            ? _value.risk
            : risk // ignore: cast_nullable_to_non_nullable
                  as bool?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionExportRequestImpl implements _SubscriptionExportRequest {
  const _$SubscriptionExportRequestImpl({
    this.format = SubscriptionExportFormat.csv,
    this.presetKey,
    final List<String> subscriptionIds = const <String>[],
    this.search,
    this.category,
    this.status,
    this.due,
    this.risk,
  }) : _subscriptionIds = subscriptionIds;

  factory _$SubscriptionExportRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionExportRequestImplFromJson(json);

  @override
  @JsonKey()
  final SubscriptionExportFormat format;
  @override
  final String? presetKey;
  final List<String> _subscriptionIds;
  @override
  @JsonKey()
  List<String> get subscriptionIds {
    if (_subscriptionIds is EqualUnmodifiableListView) return _subscriptionIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_subscriptionIds);
  }

  @override
  final String? search;
  @override
  final String? category;
  @override
  final String? status;
  @override
  final String? due;
  @override
  final bool? risk;

  @override
  String toString() {
    return 'SubscriptionExportRequest(format: $format, presetKey: $presetKey, subscriptionIds: $subscriptionIds, search: $search, category: $category, status: $status, due: $due, risk: $risk)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionExportRequestImpl &&
            (identical(other.format, format) || other.format == format) &&
            (identical(other.presetKey, presetKey) ||
                other.presetKey == presetKey) &&
            const DeepCollectionEquality().equals(
              other._subscriptionIds,
              _subscriptionIds,
            ) &&
            (identical(other.search, search) || other.search == search) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.due, due) || other.due == due) &&
            (identical(other.risk, risk) || other.risk == risk));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    format,
    presetKey,
    const DeepCollectionEquality().hash(_subscriptionIds),
    search,
    category,
    status,
    due,
    risk,
  );

  /// Create a copy of SubscriptionExportRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionExportRequestImplCopyWith<_$SubscriptionExportRequestImpl>
  get copyWith =>
      __$$SubscriptionExportRequestImplCopyWithImpl<
        _$SubscriptionExportRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionExportRequestImplToJson(this);
  }
}

abstract class _SubscriptionExportRequest implements SubscriptionExportRequest {
  const factory _SubscriptionExportRequest({
    final SubscriptionExportFormat format,
    final String? presetKey,
    final List<String> subscriptionIds,
    final String? search,
    final String? category,
    final String? status,
    final String? due,
    final bool? risk,
  }) = _$SubscriptionExportRequestImpl;

  factory _SubscriptionExportRequest.fromJson(Map<String, dynamic> json) =
      _$SubscriptionExportRequestImpl.fromJson;

  @override
  SubscriptionExportFormat get format;
  @override
  String? get presetKey;
  @override
  List<String> get subscriptionIds;
  @override
  String? get search;
  @override
  String? get category;
  @override
  String? get status;
  @override
  String? get due;
  @override
  bool? get risk;

  /// Create a copy of SubscriptionExportRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionExportRequestImplCopyWith<_$SubscriptionExportRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

SubscriptionExportResponse _$SubscriptionExportResponseFromJson(
  Map<String, dynamic> json,
) {
  return _SubscriptionExportResponse.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionExportResponse {
  String get filename => throw _privateConstructorUsedError;
  String get mimeType => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionExportResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionExportResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionExportResponseCopyWith<SubscriptionExportResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionExportResponseCopyWith<$Res> {
  factory $SubscriptionExportResponseCopyWith(
    SubscriptionExportResponse value,
    $Res Function(SubscriptionExportResponse) then,
  ) =
      _$SubscriptionExportResponseCopyWithImpl<
        $Res,
        SubscriptionExportResponse
      >;
  @useResult
  $Res call({String filename, String mimeType, String content});
}

/// @nodoc
class _$SubscriptionExportResponseCopyWithImpl<
  $Res,
  $Val extends SubscriptionExportResponse
>
    implements $SubscriptionExportResponseCopyWith<$Res> {
  _$SubscriptionExportResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionExportResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? filename = null,
    Object? mimeType = null,
    Object? content = null,
  }) {
    return _then(
      _value.copyWith(
            filename: null == filename
                ? _value.filename
                : filename // ignore: cast_nullable_to_non_nullable
                      as String,
            mimeType: null == mimeType
                ? _value.mimeType
                : mimeType // ignore: cast_nullable_to_non_nullable
                      as String,
            content: null == content
                ? _value.content
                : content // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SubscriptionExportResponseImplCopyWith<$Res>
    implements $SubscriptionExportResponseCopyWith<$Res> {
  factory _$$SubscriptionExportResponseImplCopyWith(
    _$SubscriptionExportResponseImpl value,
    $Res Function(_$SubscriptionExportResponseImpl) then,
  ) = __$$SubscriptionExportResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String filename, String mimeType, String content});
}

/// @nodoc
class __$$SubscriptionExportResponseImplCopyWithImpl<$Res>
    extends
        _$SubscriptionExportResponseCopyWithImpl<
          $Res,
          _$SubscriptionExportResponseImpl
        >
    implements _$$SubscriptionExportResponseImplCopyWith<$Res> {
  __$$SubscriptionExportResponseImplCopyWithImpl(
    _$SubscriptionExportResponseImpl _value,
    $Res Function(_$SubscriptionExportResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubscriptionExportResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? filename = null,
    Object? mimeType = null,
    Object? content = null,
  }) {
    return _then(
      _$SubscriptionExportResponseImpl(
        filename: null == filename
            ? _value.filename
            : filename // ignore: cast_nullable_to_non_nullable
                  as String,
        mimeType: null == mimeType
            ? _value.mimeType
            : mimeType // ignore: cast_nullable_to_non_nullable
                  as String,
        content: null == content
            ? _value.content
            : content // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionExportResponseImpl implements _SubscriptionExportResponse {
  const _$SubscriptionExportResponseImpl({
    required this.filename,
    required this.mimeType,
    required this.content,
  });

  factory _$SubscriptionExportResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$SubscriptionExportResponseImplFromJson(json);

  @override
  final String filename;
  @override
  final String mimeType;
  @override
  final String content;

  @override
  String toString() {
    return 'SubscriptionExportResponse(filename: $filename, mimeType: $mimeType, content: $content)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionExportResponseImpl &&
            (identical(other.filename, filename) ||
                other.filename == filename) &&
            (identical(other.mimeType, mimeType) ||
                other.mimeType == mimeType) &&
            (identical(other.content, content) || other.content == content));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, filename, mimeType, content);

  /// Create a copy of SubscriptionExportResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionExportResponseImplCopyWith<_$SubscriptionExportResponseImpl>
  get copyWith =>
      __$$SubscriptionExportResponseImplCopyWithImpl<
        _$SubscriptionExportResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionExportResponseImplToJson(this);
  }
}

abstract class _SubscriptionExportResponse
    implements SubscriptionExportResponse {
  const factory _SubscriptionExportResponse({
    required final String filename,
    required final String mimeType,
    required final String content,
  }) = _$SubscriptionExportResponseImpl;

  factory _SubscriptionExportResponse.fromJson(Map<String, dynamic> json) =
      _$SubscriptionExportResponseImpl.fromJson;

  @override
  String get filename;
  @override
  String get mimeType;
  @override
  String get content;

  /// Create a copy of SubscriptionExportResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionExportResponseImplCopyWith<_$SubscriptionExportResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ImportPreview _$ImportPreviewFromJson(Map<String, dynamic> json) {
  return _ImportPreview.fromJson(json);
}

/// @nodoc
mixin _$ImportPreview {
  List<String> get headers => throw _privateConstructorUsedError;
  List<List<String>> get rows => throw _privateConstructorUsedError;
  int get totalRows => throw _privateConstructorUsedError;
  Map<String, String> get autoMapping => throw _privateConstructorUsedError;

  /// Serializes this ImportPreview to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ImportPreview
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ImportPreviewCopyWith<ImportPreview> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ImportPreviewCopyWith<$Res> {
  factory $ImportPreviewCopyWith(
    ImportPreview value,
    $Res Function(ImportPreview) then,
  ) = _$ImportPreviewCopyWithImpl<$Res, ImportPreview>;
  @useResult
  $Res call({
    List<String> headers,
    List<List<String>> rows,
    int totalRows,
    Map<String, String> autoMapping,
  });
}

/// @nodoc
class _$ImportPreviewCopyWithImpl<$Res, $Val extends ImportPreview>
    implements $ImportPreviewCopyWith<$Res> {
  _$ImportPreviewCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ImportPreview
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? headers = null,
    Object? rows = null,
    Object? totalRows = null,
    Object? autoMapping = null,
  }) {
    return _then(
      _value.copyWith(
            headers: null == headers
                ? _value.headers
                : headers // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            rows: null == rows
                ? _value.rows
                : rows // ignore: cast_nullable_to_non_nullable
                      as List<List<String>>,
            totalRows: null == totalRows
                ? _value.totalRows
                : totalRows // ignore: cast_nullable_to_non_nullable
                      as int,
            autoMapping: null == autoMapping
                ? _value.autoMapping
                : autoMapping // ignore: cast_nullable_to_non_nullable
                      as Map<String, String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ImportPreviewImplCopyWith<$Res>
    implements $ImportPreviewCopyWith<$Res> {
  factory _$$ImportPreviewImplCopyWith(
    _$ImportPreviewImpl value,
    $Res Function(_$ImportPreviewImpl) then,
  ) = __$$ImportPreviewImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<String> headers,
    List<List<String>> rows,
    int totalRows,
    Map<String, String> autoMapping,
  });
}

/// @nodoc
class __$$ImportPreviewImplCopyWithImpl<$Res>
    extends _$ImportPreviewCopyWithImpl<$Res, _$ImportPreviewImpl>
    implements _$$ImportPreviewImplCopyWith<$Res> {
  __$$ImportPreviewImplCopyWithImpl(
    _$ImportPreviewImpl _value,
    $Res Function(_$ImportPreviewImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ImportPreview
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? headers = null,
    Object? rows = null,
    Object? totalRows = null,
    Object? autoMapping = null,
  }) {
    return _then(
      _$ImportPreviewImpl(
        headers: null == headers
            ? _value._headers
            : headers // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        rows: null == rows
            ? _value._rows
            : rows // ignore: cast_nullable_to_non_nullable
                  as List<List<String>>,
        totalRows: null == totalRows
            ? _value.totalRows
            : totalRows // ignore: cast_nullable_to_non_nullable
                  as int,
        autoMapping: null == autoMapping
            ? _value._autoMapping
            : autoMapping // ignore: cast_nullable_to_non_nullable
                  as Map<String, String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ImportPreviewImpl implements _ImportPreview {
  const _$ImportPreviewImpl({
    final List<String> headers = const <String>[],
    final List<List<String>> rows = const <List<String>>[],
    this.totalRows = 0,
    final Map<String, String> autoMapping = const <String, String>{},
  }) : _headers = headers,
       _rows = rows,
       _autoMapping = autoMapping;

  factory _$ImportPreviewImpl.fromJson(Map<String, dynamic> json) =>
      _$$ImportPreviewImplFromJson(json);

  final List<String> _headers;
  @override
  @JsonKey()
  List<String> get headers {
    if (_headers is EqualUnmodifiableListView) return _headers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_headers);
  }

  final List<List<String>> _rows;
  @override
  @JsonKey()
  List<List<String>> get rows {
    if (_rows is EqualUnmodifiableListView) return _rows;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rows);
  }

  @override
  @JsonKey()
  final int totalRows;
  final Map<String, String> _autoMapping;
  @override
  @JsonKey()
  Map<String, String> get autoMapping {
    if (_autoMapping is EqualUnmodifiableMapView) return _autoMapping;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_autoMapping);
  }

  @override
  String toString() {
    return 'ImportPreview(headers: $headers, rows: $rows, totalRows: $totalRows, autoMapping: $autoMapping)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ImportPreviewImpl &&
            const DeepCollectionEquality().equals(other._headers, _headers) &&
            const DeepCollectionEquality().equals(other._rows, _rows) &&
            (identical(other.totalRows, totalRows) ||
                other.totalRows == totalRows) &&
            const DeepCollectionEquality().equals(
              other._autoMapping,
              _autoMapping,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_headers),
    const DeepCollectionEquality().hash(_rows),
    totalRows,
    const DeepCollectionEquality().hash(_autoMapping),
  );

  /// Create a copy of ImportPreview
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ImportPreviewImplCopyWith<_$ImportPreviewImpl> get copyWith =>
      __$$ImportPreviewImplCopyWithImpl<_$ImportPreviewImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ImportPreviewImplToJson(this);
  }
}

abstract class _ImportPreview implements ImportPreview {
  const factory _ImportPreview({
    final List<String> headers,
    final List<List<String>> rows,
    final int totalRows,
    final Map<String, String> autoMapping,
  }) = _$ImportPreviewImpl;

  factory _ImportPreview.fromJson(Map<String, dynamic> json) =
      _$ImportPreviewImpl.fromJson;

  @override
  List<String> get headers;
  @override
  List<List<String>> get rows;
  @override
  int get totalRows;
  @override
  Map<String, String> get autoMapping;

  /// Create a copy of ImportPreview
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ImportPreviewImplCopyWith<_$ImportPreviewImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ImportError _$ImportErrorFromJson(Map<String, dynamic> json) {
  return _ImportError.fromJson(json);
}

/// @nodoc
mixin _$ImportError {
  int get row => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  /// Serializes this ImportError to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ImportError
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ImportErrorCopyWith<ImportError> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ImportErrorCopyWith<$Res> {
  factory $ImportErrorCopyWith(
    ImportError value,
    $Res Function(ImportError) then,
  ) = _$ImportErrorCopyWithImpl<$Res, ImportError>;
  @useResult
  $Res call({int row, String message});
}

/// @nodoc
class _$ImportErrorCopyWithImpl<$Res, $Val extends ImportError>
    implements $ImportErrorCopyWith<$Res> {
  _$ImportErrorCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ImportError
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? row = null, Object? message = null}) {
    return _then(
      _value.copyWith(
            row: null == row
                ? _value.row
                : row // ignore: cast_nullable_to_non_nullable
                      as int,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ImportErrorImplCopyWith<$Res>
    implements $ImportErrorCopyWith<$Res> {
  factory _$$ImportErrorImplCopyWith(
    _$ImportErrorImpl value,
    $Res Function(_$ImportErrorImpl) then,
  ) = __$$ImportErrorImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int row, String message});
}

/// @nodoc
class __$$ImportErrorImplCopyWithImpl<$Res>
    extends _$ImportErrorCopyWithImpl<$Res, _$ImportErrorImpl>
    implements _$$ImportErrorImplCopyWith<$Res> {
  __$$ImportErrorImplCopyWithImpl(
    _$ImportErrorImpl _value,
    $Res Function(_$ImportErrorImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ImportError
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? row = null, Object? message = null}) {
    return _then(
      _$ImportErrorImpl(
        row: null == row
            ? _value.row
            : row // ignore: cast_nullable_to_non_nullable
                  as int,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ImportErrorImpl implements _ImportError {
  const _$ImportErrorImpl({required this.row, required this.message});

  factory _$ImportErrorImpl.fromJson(Map<String, dynamic> json) =>
      _$$ImportErrorImplFromJson(json);

  @override
  final int row;
  @override
  final String message;

  @override
  String toString() {
    return 'ImportError(row: $row, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ImportErrorImpl &&
            (identical(other.row, row) || other.row == row) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, row, message);

  /// Create a copy of ImportError
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ImportErrorImplCopyWith<_$ImportErrorImpl> get copyWith =>
      __$$ImportErrorImplCopyWithImpl<_$ImportErrorImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ImportErrorImplToJson(this);
  }
}

abstract class _ImportError implements ImportError {
  const factory _ImportError({
    required final int row,
    required final String message,
  }) = _$ImportErrorImpl;

  factory _ImportError.fromJson(Map<String, dynamic> json) =
      _$ImportErrorImpl.fromJson;

  @override
  int get row;
  @override
  String get message;

  /// Create a copy of ImportError
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ImportErrorImplCopyWith<_$ImportErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SubscriptionsImportResult _$SubscriptionsImportResultFromJson(
  Map<String, dynamic> json,
) {
  return _SubscriptionsImportResult.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionsImportResult {
  int get created => throw _privateConstructorUsedError;
  int get failed => throw _privateConstructorUsedError;
  List<ImportError> get errors => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionsImportResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionsImportResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionsImportResultCopyWith<SubscriptionsImportResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionsImportResultCopyWith<$Res> {
  factory $SubscriptionsImportResultCopyWith(
    SubscriptionsImportResult value,
    $Res Function(SubscriptionsImportResult) then,
  ) = _$SubscriptionsImportResultCopyWithImpl<$Res, SubscriptionsImportResult>;
  @useResult
  $Res call({int created, int failed, List<ImportError> errors});
}

/// @nodoc
class _$SubscriptionsImportResultCopyWithImpl<
  $Res,
  $Val extends SubscriptionsImportResult
>
    implements $SubscriptionsImportResultCopyWith<$Res> {
  _$SubscriptionsImportResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionsImportResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? created = null,
    Object? failed = null,
    Object? errors = null,
  }) {
    return _then(
      _value.copyWith(
            created: null == created
                ? _value.created
                : created // ignore: cast_nullable_to_non_nullable
                      as int,
            failed: null == failed
                ? _value.failed
                : failed // ignore: cast_nullable_to_non_nullable
                      as int,
            errors: null == errors
                ? _value.errors
                : errors // ignore: cast_nullable_to_non_nullable
                      as List<ImportError>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SubscriptionsImportResultImplCopyWith<$Res>
    implements $SubscriptionsImportResultCopyWith<$Res> {
  factory _$$SubscriptionsImportResultImplCopyWith(
    _$SubscriptionsImportResultImpl value,
    $Res Function(_$SubscriptionsImportResultImpl) then,
  ) = __$$SubscriptionsImportResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int created, int failed, List<ImportError> errors});
}

/// @nodoc
class __$$SubscriptionsImportResultImplCopyWithImpl<$Res>
    extends
        _$SubscriptionsImportResultCopyWithImpl<
          $Res,
          _$SubscriptionsImportResultImpl
        >
    implements _$$SubscriptionsImportResultImplCopyWith<$Res> {
  __$$SubscriptionsImportResultImplCopyWithImpl(
    _$SubscriptionsImportResultImpl _value,
    $Res Function(_$SubscriptionsImportResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubscriptionsImportResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? created = null,
    Object? failed = null,
    Object? errors = null,
  }) {
    return _then(
      _$SubscriptionsImportResultImpl(
        created: null == created
            ? _value.created
            : created // ignore: cast_nullable_to_non_nullable
                  as int,
        failed: null == failed
            ? _value.failed
            : failed // ignore: cast_nullable_to_non_nullable
                  as int,
        errors: null == errors
            ? _value._errors
            : errors // ignore: cast_nullable_to_non_nullable
                  as List<ImportError>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionsImportResultImpl implements _SubscriptionsImportResult {
  const _$SubscriptionsImportResultImpl({
    this.created = 0,
    this.failed = 0,
    final List<ImportError> errors = const <ImportError>[],
  }) : _errors = errors;

  factory _$SubscriptionsImportResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionsImportResultImplFromJson(json);

  @override
  @JsonKey()
  final int created;
  @override
  @JsonKey()
  final int failed;
  final List<ImportError> _errors;
  @override
  @JsonKey()
  List<ImportError> get errors {
    if (_errors is EqualUnmodifiableListView) return _errors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_errors);
  }

  @override
  String toString() {
    return 'SubscriptionsImportResult(created: $created, failed: $failed, errors: $errors)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionsImportResultImpl &&
            (identical(other.created, created) || other.created == created) &&
            (identical(other.failed, failed) || other.failed == failed) &&
            const DeepCollectionEquality().equals(other._errors, _errors));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    created,
    failed,
    const DeepCollectionEquality().hash(_errors),
  );

  /// Create a copy of SubscriptionsImportResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionsImportResultImplCopyWith<_$SubscriptionsImportResultImpl>
  get copyWith =>
      __$$SubscriptionsImportResultImplCopyWithImpl<
        _$SubscriptionsImportResultImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionsImportResultImplToJson(this);
  }
}

abstract class _SubscriptionsImportResult implements SubscriptionsImportResult {
  const factory _SubscriptionsImportResult({
    final int created,
    final int failed,
    final List<ImportError> errors,
  }) = _$SubscriptionsImportResultImpl;

  factory _SubscriptionsImportResult.fromJson(Map<String, dynamic> json) =
      _$SubscriptionsImportResultImpl.fromJson;

  @override
  int get created;
  @override
  int get failed;
  @override
  List<ImportError> get errors;

  /// Create a copy of SubscriptionsImportResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionsImportResultImplCopyWith<_$SubscriptionsImportResultImpl>
  get copyWith => throw _privateConstructorUsedError;
}
