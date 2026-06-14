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
  DateTime get nextBilling => throw _privateConstructorUsedError;
  DateTime get startedAt => throw _privateConstructorUsedError;
  bool get autoRenew => throw _privateConstructorUsedError;
  String? get paymentMethod => throw _privateConstructorUsedError;
  String get contractDuration => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get cancelBy => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  String get visibility => throw _privateConstructorUsedError;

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
    DateTime nextBilling,
    DateTime startedAt,
    bool autoRenew,
    String? paymentMethod,
    String contractDuration,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? cancelBy,
    String notes,
    String visibility,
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
            visibility: null == visibility
                ? _value.visibility
                : visibility // ignore: cast_nullable_to_non_nullable
                      as String,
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
    DateTime nextBilling,
    DateTime startedAt,
    bool autoRenew,
    String? paymentMethod,
    String contractDuration,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? cancelBy,
    String notes,
    String visibility,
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
        visibility: null == visibility
            ? _value.visibility
            : visibility // ignore: cast_nullable_to_non_nullable
                  as String,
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
    required this.nextBilling,
    required this.startedAt,
    this.autoRenew = true,
    this.paymentMethod,
    this.contractDuration = '',
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.cancelBy,
    this.notes = '',
    this.visibility = 'home',
  });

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
  final DateTime nextBilling;
  @override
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
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? cancelBy;
  @override
  @JsonKey()
  final String notes;
  @override
  @JsonKey()
  final String visibility;

  @override
  String toString() {
    return 'TrackedSubscriptionCreate(name: $name, provider: $provider, url: $url, icon: $icon, category: $category, amount: $amount, currency: $currency, billingCycle: $billingCycle, customDays: $customDays, nextBilling: $nextBilling, startedAt: $startedAt, autoRenew: $autoRenew, paymentMethod: $paymentMethod, contractDuration: $contractDuration, cancelBy: $cancelBy, notes: $notes, visibility: $visibility)';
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
    required final DateTime nextBilling,
    required final DateTime startedAt,
    final bool autoRenew,
    final String? paymentMethod,
    final String contractDuration,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? cancelBy,
    final String notes,
    final String visibility,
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
  DateTime get nextBilling;
  @override
  DateTime get startedAt;
  @override
  bool get autoRenew;
  @override
  String? get paymentMethod;
  @override
  String get contractDuration;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get cancelBy;
  @override
  String get notes;
  @override
  String get visibility;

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
  String? get icon => throw _privateConstructorUsedError;
  String? get category => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get amount => throw _privateConstructorUsedError;
  String? get currency => throw _privateConstructorUsedError;
  String? get billingCycle => throw _privateConstructorUsedError;
  int? get customDays => throw _privateConstructorUsedError;
  DateTime? get nextBilling => throw _privateConstructorUsedError;
  DateTime? get startedAt => throw _privateConstructorUsedError;
  bool? get autoRenew => throw _privateConstructorUsedError;
  String? get paymentMethod => throw _privateConstructorUsedError;
  String? get contractDuration => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get cancelBy => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  String? get visibility => throw _privateConstructorUsedError;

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
    String? icon,
    String? category,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? amount,
    String? currency,
    String? billingCycle,
    int? customDays,
    DateTime? nextBilling,
    DateTime? startedAt,
    bool? autoRenew,
    String? paymentMethod,
    String? contractDuration,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? cancelBy,
    String? notes,
    String? visibility,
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
    Object? icon = freezed,
    Object? category = freezed,
    Object? amount = freezed,
    Object? currency = freezed,
    Object? billingCycle = freezed,
    Object? customDays = freezed,
    Object? nextBilling = freezed,
    Object? startedAt = freezed,
    Object? autoRenew = freezed,
    Object? paymentMethod = freezed,
    Object? contractDuration = freezed,
    Object? cancelBy = freezed,
    Object? notes = freezed,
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
            icon: freezed == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as String?,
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
            contractDuration: freezed == contractDuration
                ? _value.contractDuration
                : contractDuration // ignore: cast_nullable_to_non_nullable
                      as String?,
            cancelBy: freezed == cancelBy
                ? _value.cancelBy
                : cancelBy // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            visibility: freezed == visibility
                ? _value.visibility
                : visibility // ignore: cast_nullable_to_non_nullable
                      as String?,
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
    String? icon,
    String? category,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? amount,
    String? currency,
    String? billingCycle,
    int? customDays,
    DateTime? nextBilling,
    DateTime? startedAt,
    bool? autoRenew,
    String? paymentMethod,
    String? contractDuration,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? cancelBy,
    String? notes,
    String? visibility,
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
    Object? icon = freezed,
    Object? category = freezed,
    Object? amount = freezed,
    Object? currency = freezed,
    Object? billingCycle = freezed,
    Object? customDays = freezed,
    Object? nextBilling = freezed,
    Object? startedAt = freezed,
    Object? autoRenew = freezed,
    Object? paymentMethod = freezed,
    Object? contractDuration = freezed,
    Object? cancelBy = freezed,
    Object? notes = freezed,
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
        icon: freezed == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as String?,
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
        contractDuration: freezed == contractDuration
            ? _value.contractDuration
            : contractDuration // ignore: cast_nullable_to_non_nullable
                  as String?,
        cancelBy: freezed == cancelBy
            ? _value.cancelBy
            : cancelBy // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        visibility: freezed == visibility
            ? _value.visibility
            : visibility // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TrackedSubscriptionUpdateImpl implements _TrackedSubscriptionUpdate {
  const _$TrackedSubscriptionUpdateImpl({
    this.name,
    this.provider,
    this.url,
    this.icon,
    this.category,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    this.amount,
    this.currency,
    this.billingCycle,
    this.customDays,
    this.nextBilling,
    this.startedAt,
    this.autoRenew,
    this.paymentMethod,
    this.contractDuration,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.cancelBy,
    this.notes,
    this.visibility,
  });

  factory _$TrackedSubscriptionUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$TrackedSubscriptionUpdateImplFromJson(json);

  @override
  final String? name;
  @override
  final String? provider;
  @override
  final String? url;
  @override
  final String? icon;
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
  final DateTime? nextBilling;
  @override
  final DateTime? startedAt;
  @override
  final bool? autoRenew;
  @override
  final String? paymentMethod;
  @override
  final String? contractDuration;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? cancelBy;
  @override
  final String? notes;
  @override
  final String? visibility;

  @override
  String toString() {
    return 'TrackedSubscriptionUpdate(name: $name, provider: $provider, url: $url, icon: $icon, category: $category, amount: $amount, currency: $currency, billingCycle: $billingCycle, customDays: $customDays, nextBilling: $nextBilling, startedAt: $startedAt, autoRenew: $autoRenew, paymentMethod: $paymentMethod, contractDuration: $contractDuration, cancelBy: $cancelBy, notes: $notes, visibility: $visibility)';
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
    visibility,
  );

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
    final String? icon,
    final String? category,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    final double? amount,
    final String? currency,
    final String? billingCycle,
    final int? customDays,
    final DateTime? nextBilling,
    final DateTime? startedAt,
    final bool? autoRenew,
    final String? paymentMethod,
    final String? contractDuration,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? cancelBy,
    final String? notes,
    final String? visibility,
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
  String? get icon;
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
  DateTime? get nextBilling;
  @override
  DateTime? get startedAt;
  @override
  bool? get autoRenew;
  @override
  String? get paymentMethod;
  @override
  String? get contractDuration;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get cancelBy;
  @override
  String? get notes;
  @override
  String? get visibility;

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
  DateTime get nextBilling => throw _privateConstructorUsedError;
  DateTime get startedAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get cancelledAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get pausedAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get pausedUntil => throw _privateConstructorUsedError;
  bool get isPaused => throw _privateConstructorUsedError;
  bool get autoRenew => throw _privateConstructorUsedError;
  String? get paymentMethod => throw _privateConstructorUsedError;
  String get contractDuration => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get cancelBy => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  String get visibility => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get monthlyAmount => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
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
    DateTime nextBilling,
    DateTime startedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? cancelledAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? pausedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? pausedUntil,
    bool isPaused,
    bool autoRenew,
    String? paymentMethod,
    String contractDuration,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? cancelBy,
    String notes,
    String visibility,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double monthlyAmount,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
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
            visibility: null == visibility
                ? _value.visibility
                : visibility // ignore: cast_nullable_to_non_nullable
                      as String,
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
    DateTime nextBilling,
    DateTime startedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? cancelledAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? pausedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? pausedUntil,
    bool isPaused,
    bool autoRenew,
    String? paymentMethod,
    String contractDuration,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? cancelBy,
    String notes,
    String visibility,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double monthlyAmount,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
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
        visibility: null == visibility
            ? _value.visibility
            : visibility // ignore: cast_nullable_to_non_nullable
                  as String,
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
    this.currency = 'usd',
    this.billingCycle = 'monthly',
    this.customDays,
    required this.nextBilling,
    required this.startedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.cancelledAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.pausedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.pausedUntil,
    this.isPaused = false,
    this.autoRenew = true,
    this.paymentMethod,
    this.contractDuration = '',
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.cancelBy,
    this.notes = '',
    this.visibility = 'home',
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.monthlyAmount = 0,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.updatedAt,
  });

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
  final DateTime nextBilling;
  @override
  final DateTime startedAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? cancelledAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? pausedAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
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
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? cancelBy;
  @override
  @JsonKey()
  final String notes;
  @override
  @JsonKey()
  final String visibility;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double monthlyAmount;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'TrackedSubscriptionOut(id: $id, name: $name, provider: $provider, url: $url, icon: $icon, category: $category, amount: $amount, currency: $currency, billingCycle: $billingCycle, customDays: $customDays, nextBilling: $nextBilling, startedAt: $startedAt, cancelledAt: $cancelledAt, pausedAt: $pausedAt, pausedUntil: $pausedUntil, isPaused: $isPaused, autoRenew: $autoRenew, paymentMethod: $paymentMethod, contractDuration: $contractDuration, cancelBy: $cancelBy, notes: $notes, visibility: $visibility, monthlyAmount: $monthlyAmount, createdAt: $createdAt, updatedAt: $updatedAt)';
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
    required final DateTime nextBilling,
    required final DateTime startedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? cancelledAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? pausedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? pausedUntil,
    final bool isPaused,
    final bool autoRenew,
    final String? paymentMethod,
    final String contractDuration,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? cancelBy,
    final String notes,
    final String visibility,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double monthlyAmount,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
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
  DateTime get nextBilling;
  @override
  DateTime get startedAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get cancelledAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get pausedAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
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
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get cancelBy;
  @override
  String get notes;
  @override
  String get visibility;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get monthlyAmount;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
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
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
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
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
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
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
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
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.pauseUntil,
  });

  factory _$TrackedSubscriptionPauseInputImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$TrackedSubscriptionPauseInputImplFromJson(json);

  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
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
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? pauseUntil,
  }) = _$TrackedSubscriptionPauseInputImpl;

  factory _TrackedSubscriptionPauseInput.fromJson(Map<String, dynamic> json) =
      _$TrackedSubscriptionPauseInputImpl.fromJson;

  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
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
class _$SubscriptionTrackerStatsImpl implements _SubscriptionTrackerStats {
  const _$SubscriptionTrackerStatsImpl({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.monthlyTotal = 0,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.yearlyTotal = 0,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.lastMonthTotal = 0,
    this.nextPayment,
    final List<CategoryTotal> byCategory = const <CategoryTotal>[],
    final List<CurrencyTotal> byCurrency = const <CurrencyTotal>[],
    this.activeCount = 0,
    this.cancelledCount = 0,
  }) : _byCategory = byCategory,
       _byCurrency = byCurrency;

  factory _$SubscriptionTrackerStatsImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionTrackerStatsImplFromJson(json);

  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double monthlyTotal;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double yearlyTotal;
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
    return 'SubscriptionTrackerStats(monthlyTotal: $monthlyTotal, yearlyTotal: $yearlyTotal, lastMonthTotal: $lastMonthTotal, nextPayment: $nextPayment, byCategory: $byCategory, byCurrency: $byCurrency, activeCount: $activeCount, cancelledCount: $cancelledCount)';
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

abstract class _SubscriptionTrackerStats implements SubscriptionTrackerStats {
  const factory _SubscriptionTrackerStats({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double monthlyTotal,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double yearlyTotal,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double lastMonthTotal,
    final TrackedSubscriptionOut? nextPayment,
    final List<CategoryTotal> byCategory,
    final List<CurrencyTotal> byCurrency,
    final int activeCount,
    final int cancelledCount,
  }) = _$SubscriptionTrackerStatsImpl;

  factory _SubscriptionTrackerStats.fromJson(Map<String, dynamic> json) =
      _$SubscriptionTrackerStatsImpl.fromJson;

  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get monthlyTotal;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get yearlyTotal;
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
    Object? monthlyTotal = null,
    Object? count = null,
  }) {
    return _then(
      _value.copyWith(
            category: null == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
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
    Object? monthlyTotal = null,
    Object? count = null,
  }) {
    return _then(
      _$CategoryTotalImpl(
        category: null == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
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
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.monthlyTotal = 0,
    this.count = 0,
  });

  factory _$CategoryTotalImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryTotalImplFromJson(json);

  @override
  final String category;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double monthlyTotal;
  @override
  @JsonKey()
  final int count;

  @override
  String toString() {
    return 'CategoryTotal(category: $category, monthlyTotal: $monthlyTotal, count: $count)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryTotalImpl &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.monthlyTotal, monthlyTotal) ||
                other.monthlyTotal == monthlyTotal) &&
            (identical(other.count, count) || other.count == count));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, category, monthlyTotal, count);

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
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double monthlyTotal,
    final int count,
  }) = _$CategoryTotalImpl;

  factory _CategoryTotal.fromJson(Map<String, dynamic> json) =
      _$CategoryTotalImpl.fromJson;

  @override
  String get category;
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
    this.count = 0,
  });

  factory _$CurrencyTotalImpl.fromJson(Map<String, dynamic> json) =>
      _$$CurrencyTotalImplFromJson(json);

  @override
  final String currency;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double monthlyTotal;
  @override
  @JsonKey()
  final int count;

  @override
  String toString() {
    return 'CurrencyTotal(currency: $currency, monthlyTotal: $monthlyTotal, count: $count)';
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
            (identical(other.count, count) || other.count == count));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, currency, monthlyTotal, count);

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
    final int count,
  }) = _$CurrencyTotalImpl;

  factory _CurrencyTotal.fromJson(Map<String, dynamic> json) =
      _$CurrencyTotalImpl.fromJson;

  @override
  String get currency;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get monthlyTotal;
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
  $Res call({Object? month = null, Object? total = null}) {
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
  $Res call({Object? month = null, Object? total = null}) {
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
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MonthlySpendImpl implements _MonthlySpend {
  const _$MonthlySpendImpl({
    required this.month,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.total = 0,
  });

  factory _$MonthlySpendImpl.fromJson(Map<String, dynamic> json) =>
      _$$MonthlySpendImplFromJson(json);

  @override
  final String month;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double total;

  @override
  String toString() {
    return 'MonthlySpend(month: $month, total: $total)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MonthlySpendImpl &&
            (identical(other.month, month) || other.month == month) &&
            (identical(other.total, total) || other.total == total));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, month, total);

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

abstract class _MonthlySpend implements MonthlySpend {
  const factory _MonthlySpend({
    required final String month,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double total,
  }) = _$MonthlySpendImpl;

  factory _MonthlySpend.fromJson(Map<String, dynamic> json) =
      _$MonthlySpendImpl.fromJson;

  @override
  String get month;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get total;

  /// Create a copy of MonthlySpend
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MonthlySpendImplCopyWith<_$MonthlySpendImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
