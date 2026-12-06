// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscription_tracker_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TrackedSubscriptionCreate {

 String get name; String get provider; String? get url; String? get icon; String get category;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get amount; String get currency; String get billingCycle; int? get customDays;@JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson) DateTime get nextBilling;@JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson) DateTime get startedAt; bool get autoRenew; String? get paymentMethod; String get contractDuration;@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? get cancelBy; String get notes; List<String> get tags;@JsonKey(unknownEnumValue: SubscriptionVisibility.home) SubscriptionVisibility get visibility;
/// Create a copy of TrackedSubscriptionCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackedSubscriptionCreateCopyWith<TrackedSubscriptionCreate> get copyWith => _$TrackedSubscriptionCreateCopyWithImpl<TrackedSubscriptionCreate>(this as TrackedSubscriptionCreate, _$identity);

  /// Serializes this TrackedSubscriptionCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TrackedSubscriptionCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrackedSubscriptionCreate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.provider, _this.provider) || other.provider == _this.provider)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.billingCycle, _this.billingCycle) || other.billingCycle == _this.billingCycle)&&(identical(other.customDays, _this.customDays) || other.customDays == _this.customDays)&&(identical(other.nextBilling, _this.nextBilling) || other.nextBilling == _this.nextBilling)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.autoRenew, _this.autoRenew) || other.autoRenew == _this.autoRenew)&&(identical(other.paymentMethod, _this.paymentMethod) || other.paymentMethod == _this.paymentMethod)&&(identical(other.contractDuration, _this.contractDuration) || other.contractDuration == _this.contractDuration)&&(identical(other.cancelBy, _this.cancelBy) || other.cancelBy == _this.cancelBy)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&(identical(other.visibility, _this.visibility) || other.visibility == _this.visibility));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TrackedSubscriptionCreate;
  return Object.hash(runtimeType,_this.name,_this.provider,_this.url,_this.icon,_this.category,_this.amount,_this.currency,_this.billingCycle,_this.customDays,_this.nextBilling,_this.startedAt,_this.autoRenew,_this.paymentMethod,_this.contractDuration,_this.cancelBy,_this.notes,const DeepCollectionEquality().hash(_this.tags),_this.visibility);
}

@override
String toString() {
  final _this = this as TrackedSubscriptionCreate;
  return 'TrackedSubscriptionCreate(name: ${_this.name}, provider: ${_this.provider}, url: ${_this.url}, icon: ${_this.icon}, category: ${_this.category}, amount: ${_this.amount}, currency: ${_this.currency}, billingCycle: ${_this.billingCycle}, customDays: ${_this.customDays}, nextBilling: ${_this.nextBilling}, startedAt: ${_this.startedAt}, autoRenew: ${_this.autoRenew}, paymentMethod: ${_this.paymentMethod}, contractDuration: ${_this.contractDuration}, cancelBy: ${_this.cancelBy}, notes: ${_this.notes}, tags: ${_this.tags}, visibility: ${_this.visibility})';
}


}

/// @nodoc
abstract mixin class $TrackedSubscriptionCreateCopyWith<$Res>  {
  factory $TrackedSubscriptionCreateCopyWith(TrackedSubscriptionCreate value, $Res Function(TrackedSubscriptionCreate) _then) = _$TrackedSubscriptionCreateCopyWithImpl;
@useResult
$Res call({
 String name, String provider, String? url, String? icon, String category,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double amount, String currency, String billingCycle, int? customDays,@JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson) DateTime nextBilling,@JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson) DateTime startedAt, bool autoRenew, String? paymentMethod, String contractDuration,@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? cancelBy, String notes, List<String> tags,@JsonKey(unknownEnumValue: SubscriptionVisibility.home) SubscriptionVisibility visibility
});




}
/// @nodoc
class _$TrackedSubscriptionCreateCopyWithImpl<$Res>
    implements $TrackedSubscriptionCreateCopyWith<$Res> {
  _$TrackedSubscriptionCreateCopyWithImpl(this._self, this._then);

  final TrackedSubscriptionCreate _self;
  final $Res Function(TrackedSubscriptionCreate) _then;

/// Create a copy of TrackedSubscriptionCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? provider = null,Object? url = freezed,Object? icon = freezed,Object? category = null,Object? amount = null,Object? currency = null,Object? billingCycle = null,Object? customDays = freezed,Object? nextBilling = null,Object? startedAt = null,Object? autoRenew = null,Object? paymentMethod = freezed,Object? contractDuration = null,Object? cancelBy = freezed,Object? notes = null,Object? tags = null,Object? visibility = null,}) {
  return _then(TrackedSubscriptionCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,billingCycle: null == billingCycle ? _self.billingCycle : billingCycle // ignore: cast_nullable_to_non_nullable
as String,customDays: freezed == customDays ? _self.customDays : customDays // ignore: cast_nullable_to_non_nullable
as int?,nextBilling: null == nextBilling ? _self.nextBilling : nextBilling // ignore: cast_nullable_to_non_nullable
as DateTime,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,autoRenew: null == autoRenew ? _self.autoRenew : autoRenew // ignore: cast_nullable_to_non_nullable
as bool,paymentMethod: freezed == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String?,contractDuration: null == contractDuration ? _self.contractDuration : contractDuration // ignore: cast_nullable_to_non_nullable
as String,cancelBy: freezed == cancelBy ? _self.cancelBy : cancelBy // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as SubscriptionVisibility,
  ));
}

}


/// Adds pattern-matching-related methods to [TrackedSubscriptionCreate].
extension TrackedSubscriptionCreatePatterns on TrackedSubscriptionCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrackedSubscriptionCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrackedSubscriptionCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrackedSubscriptionCreate value)  $default,){
final _that = this;
switch (_that) {
case _TrackedSubscriptionCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrackedSubscriptionCreate value)?  $default,){
final _that = this;
switch (_that) {
case _TrackedSubscriptionCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String provider,  String? url,  String? icon,  String category, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double amount,  String currency,  String billingCycle,  int? customDays, @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)  DateTime nextBilling, @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)  DateTime startedAt,  bool autoRenew,  String? paymentMethod,  String contractDuration, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? cancelBy,  String notes,  List<String> tags, @JsonKey(unknownEnumValue: SubscriptionVisibility.home)  SubscriptionVisibility visibility)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrackedSubscriptionCreate() when $default != null:
return $default(_that.name,_that.provider,_that.url,_that.icon,_that.category,_that.amount,_that.currency,_that.billingCycle,_that.customDays,_that.nextBilling,_that.startedAt,_that.autoRenew,_that.paymentMethod,_that.contractDuration,_that.cancelBy,_that.notes,_that.tags,_that.visibility);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String provider,  String? url,  String? icon,  String category, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double amount,  String currency,  String billingCycle,  int? customDays, @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)  DateTime nextBilling, @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)  DateTime startedAt,  bool autoRenew,  String? paymentMethod,  String contractDuration, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? cancelBy,  String notes,  List<String> tags, @JsonKey(unknownEnumValue: SubscriptionVisibility.home)  SubscriptionVisibility visibility)  $default,) {final _that = this;
switch (_that) {
case _TrackedSubscriptionCreate():
return $default(_that.name,_that.provider,_that.url,_that.icon,_that.category,_that.amount,_that.currency,_that.billingCycle,_that.customDays,_that.nextBilling,_that.startedAt,_that.autoRenew,_that.paymentMethod,_that.contractDuration,_that.cancelBy,_that.notes,_that.tags,_that.visibility);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String provider,  String? url,  String? icon,  String category, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double amount,  String currency,  String billingCycle,  int? customDays, @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)  DateTime nextBilling, @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)  DateTime startedAt,  bool autoRenew,  String? paymentMethod,  String contractDuration, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? cancelBy,  String notes,  List<String> tags, @JsonKey(unknownEnumValue: SubscriptionVisibility.home)  SubscriptionVisibility visibility)?  $default,) {final _that = this;
switch (_that) {
case _TrackedSubscriptionCreate() when $default != null:
return $default(_that.name,_that.provider,_that.url,_that.icon,_that.category,_that.amount,_that.currency,_that.billingCycle,_that.customDays,_that.nextBilling,_that.startedAt,_that.autoRenew,_that.paymentMethod,_that.contractDuration,_that.cancelBy,_that.notes,_that.tags,_that.visibility);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TrackedSubscriptionCreate implements TrackedSubscriptionCreate {
  const _TrackedSubscriptionCreate({required this.name, this.provider = '', this.url, this.icon, required this.category, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) required this.amount, required this.currency, required this.billingCycle, this.customDays, @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson) required this.nextBilling, @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson) required this.startedAt, this.autoRenew = true, this.paymentMethod, this.contractDuration = '', @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) this.cancelBy, this.notes = '',  List<String> tags = const <String>[], @JsonKey(unknownEnumValue: SubscriptionVisibility.home) this.visibility = SubscriptionVisibility.home}): _tags = tags;
  factory _TrackedSubscriptionCreate.fromJson(Map<String, dynamic> json) => _$TrackedSubscriptionCreateFromJson(json);

@override final  String name;
@override@JsonKey() final  String provider;
@override final  String? url;
@override final  String? icon;
@override final  String category;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double amount;
@override final  String currency;
@override final  String billingCycle;
@override final  int? customDays;
@override@JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson) final  DateTime nextBilling;
@override@JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson) final  DateTime startedAt;
@override@JsonKey() final  bool autoRenew;
@override final  String? paymentMethod;
@override@JsonKey() final  String contractDuration;
@override@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) final  DateTime? cancelBy;
@override@JsonKey() final  String notes;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override@JsonKey(unknownEnumValue: SubscriptionVisibility.home) final  SubscriptionVisibility visibility;

/// Create a copy of TrackedSubscriptionCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackedSubscriptionCreateCopyWith<_TrackedSubscriptionCreate> get copyWith => __$TrackedSubscriptionCreateCopyWithImpl<_TrackedSubscriptionCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrackedSubscriptionCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrackedSubscriptionCreate&&(identical(other.name, name) || other.name == name)&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.url, url) || other.url == url)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.category, category) || other.category == category)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.billingCycle, billingCycle) || other.billingCycle == billingCycle)&&(identical(other.customDays, customDays) || other.customDays == customDays)&&(identical(other.nextBilling, nextBilling) || other.nextBilling == nextBilling)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.autoRenew, autoRenew) || other.autoRenew == autoRenew)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.contractDuration, contractDuration) || other.contractDuration == contractDuration)&&(identical(other.cancelBy, cancelBy) || other.cancelBy == cancelBy)&&(identical(other.notes, notes) || other.notes == notes)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.visibility, visibility) || other.visibility == visibility));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,provider,url,icon,category,amount,currency,billingCycle,customDays,nextBilling,startedAt,autoRenew,paymentMethod,contractDuration,cancelBy,notes,const DeepCollectionEquality().hash(_tags),visibility);
}

@override
String toString() {
    return 'TrackedSubscriptionCreate(name: $name, provider: $provider, url: $url, icon: $icon, category: $category, amount: $amount, currency: $currency, billingCycle: $billingCycle, customDays: $customDays, nextBilling: $nextBilling, startedAt: $startedAt, autoRenew: $autoRenew, paymentMethod: $paymentMethod, contractDuration: $contractDuration, cancelBy: $cancelBy, notes: $notes, tags: $tags, visibility: $visibility)';
}


}

/// @nodoc
abstract mixin class _$TrackedSubscriptionCreateCopyWith<$Res> implements $TrackedSubscriptionCreateCopyWith<$Res> {
  factory _$TrackedSubscriptionCreateCopyWith(_TrackedSubscriptionCreate value, $Res Function(_TrackedSubscriptionCreate) _then) = __$TrackedSubscriptionCreateCopyWithImpl;
@override @useResult
$Res call({
 String name, String provider, String? url, String? icon, String category,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double amount, String currency, String billingCycle, int? customDays,@JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson) DateTime nextBilling,@JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson) DateTime startedAt, bool autoRenew, String? paymentMethod, String contractDuration,@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? cancelBy, String notes, List<String> tags,@JsonKey(unknownEnumValue: SubscriptionVisibility.home) SubscriptionVisibility visibility
});




}
/// @nodoc
class __$TrackedSubscriptionCreateCopyWithImpl<$Res>
    implements _$TrackedSubscriptionCreateCopyWith<$Res> {
  __$TrackedSubscriptionCreateCopyWithImpl(this._self, this._then);

  final _TrackedSubscriptionCreate _self;
  final $Res Function(_TrackedSubscriptionCreate) _then;

/// Create a copy of TrackedSubscriptionCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? provider = null,Object? url = freezed,Object? icon = freezed,Object? category = null,Object? amount = null,Object? currency = null,Object? billingCycle = null,Object? customDays = freezed,Object? nextBilling = null,Object? startedAt = null,Object? autoRenew = null,Object? paymentMethod = freezed,Object? contractDuration = null,Object? cancelBy = freezed,Object? notes = null,Object? tags = null,Object? visibility = null,}) {
  return _then(_TrackedSubscriptionCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,billingCycle: null == billingCycle ? _self.billingCycle : billingCycle // ignore: cast_nullable_to_non_nullable
as String,customDays: freezed == customDays ? _self.customDays : customDays // ignore: cast_nullable_to_non_nullable
as int?,nextBilling: null == nextBilling ? _self.nextBilling : nextBilling // ignore: cast_nullable_to_non_nullable
as DateTime,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,autoRenew: null == autoRenew ? _self.autoRenew : autoRenew // ignore: cast_nullable_to_non_nullable
as bool,paymentMethod: freezed == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String?,contractDuration: null == contractDuration ? _self.contractDuration : contractDuration // ignore: cast_nullable_to_non_nullable
as String,cancelBy: freezed == cancelBy ? _self.cancelBy : cancelBy // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as SubscriptionVisibility,
  ));
}


}


/// @nodoc
mixin _$TrackedSubscriptionUpdate {

 String? get name; String? get provider; String? get url; bool? get clearUrl; String? get icon; bool? get clearIcon; String? get category;@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? get amount; String? get currency; String? get billingCycle; int? get customDays; bool? get clearCustomDays;@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? get nextBilling;@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? get startedAt; bool? get autoRenew; String? get paymentMethod; bool? get clearPaymentMethod; String? get contractDuration;@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? get cancelBy; bool? get clearCancelBy; String? get notes; List<String>? get tags;@JsonKey(unknownEnumValue: SubscriptionVisibility.home) SubscriptionVisibility? get visibility;
/// Create a copy of TrackedSubscriptionUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackedSubscriptionUpdateCopyWith<TrackedSubscriptionUpdate> get copyWith => _$TrackedSubscriptionUpdateCopyWithImpl<TrackedSubscriptionUpdate>(this as TrackedSubscriptionUpdate, _$identity);

  /// Serializes this TrackedSubscriptionUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TrackedSubscriptionUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrackedSubscriptionUpdate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.provider, _this.provider) || other.provider == _this.provider)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.clearUrl, _this.clearUrl) || other.clearUrl == _this.clearUrl)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.clearIcon, _this.clearIcon) || other.clearIcon == _this.clearIcon)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.billingCycle, _this.billingCycle) || other.billingCycle == _this.billingCycle)&&(identical(other.customDays, _this.customDays) || other.customDays == _this.customDays)&&(identical(other.clearCustomDays, _this.clearCustomDays) || other.clearCustomDays == _this.clearCustomDays)&&(identical(other.nextBilling, _this.nextBilling) || other.nextBilling == _this.nextBilling)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.autoRenew, _this.autoRenew) || other.autoRenew == _this.autoRenew)&&(identical(other.paymentMethod, _this.paymentMethod) || other.paymentMethod == _this.paymentMethod)&&(identical(other.clearPaymentMethod, _this.clearPaymentMethod) || other.clearPaymentMethod == _this.clearPaymentMethod)&&(identical(other.contractDuration, _this.contractDuration) || other.contractDuration == _this.contractDuration)&&(identical(other.cancelBy, _this.cancelBy) || other.cancelBy == _this.cancelBy)&&(identical(other.clearCancelBy, _this.clearCancelBy) || other.clearCancelBy == _this.clearCancelBy)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&(identical(other.visibility, _this.visibility) || other.visibility == _this.visibility));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TrackedSubscriptionUpdate;
  return Object.hashAll([runtimeType,_this.name,_this.provider,_this.url,_this.clearUrl,_this.icon,_this.clearIcon,_this.category,_this.amount,_this.currency,_this.billingCycle,_this.customDays,_this.clearCustomDays,_this.nextBilling,_this.startedAt,_this.autoRenew,_this.paymentMethod,_this.clearPaymentMethod,_this.contractDuration,_this.cancelBy,_this.clearCancelBy,_this.notes,const DeepCollectionEquality().hash(_this.tags),_this.visibility]);
}

@override
String toString() {
  final _this = this as TrackedSubscriptionUpdate;
  return 'TrackedSubscriptionUpdate(name: ${_this.name}, provider: ${_this.provider}, url: ${_this.url}, clearUrl: ${_this.clearUrl}, icon: ${_this.icon}, clearIcon: ${_this.clearIcon}, category: ${_this.category}, amount: ${_this.amount}, currency: ${_this.currency}, billingCycle: ${_this.billingCycle}, customDays: ${_this.customDays}, clearCustomDays: ${_this.clearCustomDays}, nextBilling: ${_this.nextBilling}, startedAt: ${_this.startedAt}, autoRenew: ${_this.autoRenew}, paymentMethod: ${_this.paymentMethod}, clearPaymentMethod: ${_this.clearPaymentMethod}, contractDuration: ${_this.contractDuration}, cancelBy: ${_this.cancelBy}, clearCancelBy: ${_this.clearCancelBy}, notes: ${_this.notes}, tags: ${_this.tags}, visibility: ${_this.visibility})';
}


}

/// @nodoc
abstract mixin class $TrackedSubscriptionUpdateCopyWith<$Res>  {
  factory $TrackedSubscriptionUpdateCopyWith(TrackedSubscriptionUpdate value, $Res Function(TrackedSubscriptionUpdate) _then) = _$TrackedSubscriptionUpdateCopyWithImpl;
@useResult
$Res call({
 String? name, String? provider, String? url, bool? clearUrl, String? icon, bool? clearIcon, String? category,@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? amount, String? currency, String? billingCycle, int? customDays, bool? clearCustomDays,@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? nextBilling,@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? startedAt, bool? autoRenew, String? paymentMethod, bool? clearPaymentMethod, String? contractDuration,@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? cancelBy, bool? clearCancelBy, String? notes, List<String>? tags,@JsonKey(unknownEnumValue: SubscriptionVisibility.home) SubscriptionVisibility? visibility
});




}
/// @nodoc
class _$TrackedSubscriptionUpdateCopyWithImpl<$Res>
    implements $TrackedSubscriptionUpdateCopyWith<$Res> {
  _$TrackedSubscriptionUpdateCopyWithImpl(this._self, this._then);

  final TrackedSubscriptionUpdate _self;
  final $Res Function(TrackedSubscriptionUpdate) _then;

/// Create a copy of TrackedSubscriptionUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? provider = freezed,Object? url = freezed,Object? clearUrl = freezed,Object? icon = freezed,Object? clearIcon = freezed,Object? category = freezed,Object? amount = freezed,Object? currency = freezed,Object? billingCycle = freezed,Object? customDays = freezed,Object? clearCustomDays = freezed,Object? nextBilling = freezed,Object? startedAt = freezed,Object? autoRenew = freezed,Object? paymentMethod = freezed,Object? clearPaymentMethod = freezed,Object? contractDuration = freezed,Object? cancelBy = freezed,Object? clearCancelBy = freezed,Object? notes = freezed,Object? tags = freezed,Object? visibility = freezed,}) {
  return _then(TrackedSubscriptionUpdate(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,provider: freezed == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,clearUrl: freezed == clearUrl ? _self.clearUrl : clearUrl // ignore: cast_nullable_to_non_nullable
as bool?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,clearIcon: freezed == clearIcon ? _self.clearIcon : clearIcon // ignore: cast_nullable_to_non_nullable
as bool?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,billingCycle: freezed == billingCycle ? _self.billingCycle : billingCycle // ignore: cast_nullable_to_non_nullable
as String?,customDays: freezed == customDays ? _self.customDays : customDays // ignore: cast_nullable_to_non_nullable
as int?,clearCustomDays: freezed == clearCustomDays ? _self.clearCustomDays : clearCustomDays // ignore: cast_nullable_to_non_nullable
as bool?,nextBilling: freezed == nextBilling ? _self.nextBilling : nextBilling // ignore: cast_nullable_to_non_nullable
as DateTime?,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,autoRenew: freezed == autoRenew ? _self.autoRenew : autoRenew // ignore: cast_nullable_to_non_nullable
as bool?,paymentMethod: freezed == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String?,clearPaymentMethod: freezed == clearPaymentMethod ? _self.clearPaymentMethod : clearPaymentMethod // ignore: cast_nullable_to_non_nullable
as bool?,contractDuration: freezed == contractDuration ? _self.contractDuration : contractDuration // ignore: cast_nullable_to_non_nullable
as String?,cancelBy: freezed == cancelBy ? _self.cancelBy : cancelBy // ignore: cast_nullable_to_non_nullable
as DateTime?,clearCancelBy: freezed == clearCancelBy ? _self.clearCancelBy : clearCancelBy // ignore: cast_nullable_to_non_nullable
as bool?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,tags: freezed == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>?,visibility: freezed == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as SubscriptionVisibility?,
  ));
}

}


/// Adds pattern-matching-related methods to [TrackedSubscriptionUpdate].
extension TrackedSubscriptionUpdatePatterns on TrackedSubscriptionUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrackedSubscriptionUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrackedSubscriptionUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrackedSubscriptionUpdate value)  $default,){
final _that = this;
switch (_that) {
case _TrackedSubscriptionUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrackedSubscriptionUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _TrackedSubscriptionUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  String? provider,  String? url,  bool? clearUrl,  String? icon,  bool? clearIcon,  String? category, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? amount,  String? currency,  String? billingCycle,  int? customDays,  bool? clearCustomDays, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? nextBilling, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? startedAt,  bool? autoRenew,  String? paymentMethod,  bool? clearPaymentMethod,  String? contractDuration, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? cancelBy,  bool? clearCancelBy,  String? notes,  List<String>? tags, @JsonKey(unknownEnumValue: SubscriptionVisibility.home)  SubscriptionVisibility? visibility)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrackedSubscriptionUpdate() when $default != null:
return $default(_that.name,_that.provider,_that.url,_that.clearUrl,_that.icon,_that.clearIcon,_that.category,_that.amount,_that.currency,_that.billingCycle,_that.customDays,_that.clearCustomDays,_that.nextBilling,_that.startedAt,_that.autoRenew,_that.paymentMethod,_that.clearPaymentMethod,_that.contractDuration,_that.cancelBy,_that.clearCancelBy,_that.notes,_that.tags,_that.visibility);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  String? provider,  String? url,  bool? clearUrl,  String? icon,  bool? clearIcon,  String? category, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? amount,  String? currency,  String? billingCycle,  int? customDays,  bool? clearCustomDays, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? nextBilling, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? startedAt,  bool? autoRenew,  String? paymentMethod,  bool? clearPaymentMethod,  String? contractDuration, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? cancelBy,  bool? clearCancelBy,  String? notes,  List<String>? tags, @JsonKey(unknownEnumValue: SubscriptionVisibility.home)  SubscriptionVisibility? visibility)  $default,) {final _that = this;
switch (_that) {
case _TrackedSubscriptionUpdate():
return $default(_that.name,_that.provider,_that.url,_that.clearUrl,_that.icon,_that.clearIcon,_that.category,_that.amount,_that.currency,_that.billingCycle,_that.customDays,_that.clearCustomDays,_that.nextBilling,_that.startedAt,_that.autoRenew,_that.paymentMethod,_that.clearPaymentMethod,_that.contractDuration,_that.cancelBy,_that.clearCancelBy,_that.notes,_that.tags,_that.visibility);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  String? provider,  String? url,  bool? clearUrl,  String? icon,  bool? clearIcon,  String? category, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? amount,  String? currency,  String? billingCycle,  int? customDays,  bool? clearCustomDays, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? nextBilling, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? startedAt,  bool? autoRenew,  String? paymentMethod,  bool? clearPaymentMethod,  String? contractDuration, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? cancelBy,  bool? clearCancelBy,  String? notes,  List<String>? tags, @JsonKey(unknownEnumValue: SubscriptionVisibility.home)  SubscriptionVisibility? visibility)?  $default,) {final _that = this;
switch (_that) {
case _TrackedSubscriptionUpdate() when $default != null:
return $default(_that.name,_that.provider,_that.url,_that.clearUrl,_that.icon,_that.clearIcon,_that.category,_that.amount,_that.currency,_that.billingCycle,_that.customDays,_that.clearCustomDays,_that.nextBilling,_that.startedAt,_that.autoRenew,_that.paymentMethod,_that.clearPaymentMethod,_that.contractDuration,_that.cancelBy,_that.clearCancelBy,_that.notes,_that.tags,_that.visibility);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _TrackedSubscriptionUpdate implements TrackedSubscriptionUpdate {
  const _TrackedSubscriptionUpdate({this.name, this.provider, this.url, this.clearUrl, this.icon, this.clearIcon, this.category, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) this.amount, this.currency, this.billingCycle, this.customDays, this.clearCustomDays, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) this.nextBilling, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) this.startedAt, this.autoRenew, this.paymentMethod, this.clearPaymentMethod, this.contractDuration, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) this.cancelBy, this.clearCancelBy, this.notes,  List<String>? tags, @JsonKey(unknownEnumValue: SubscriptionVisibility.home) this.visibility}): _tags = tags;
  factory _TrackedSubscriptionUpdate.fromJson(Map<String, dynamic> json) => _$TrackedSubscriptionUpdateFromJson(json);

@override final  String? name;
@override final  String? provider;
@override final  String? url;
@override final  bool? clearUrl;
@override final  String? icon;
@override final  bool? clearIcon;
@override final  String? category;
@override@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) final  double? amount;
@override final  String? currency;
@override final  String? billingCycle;
@override final  int? customDays;
@override final  bool? clearCustomDays;
@override@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) final  DateTime? nextBilling;
@override@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) final  DateTime? startedAt;
@override final  bool? autoRenew;
@override final  String? paymentMethod;
@override final  bool? clearPaymentMethod;
@override final  String? contractDuration;
@override@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) final  DateTime? cancelBy;
@override final  bool? clearCancelBy;
@override final  String? notes;
 final  List<String>? _tags;
@override List<String>? get tags {
  final value = _tags;
  if (value == null) return null;
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(unknownEnumValue: SubscriptionVisibility.home) final  SubscriptionVisibility? visibility;

/// Create a copy of TrackedSubscriptionUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackedSubscriptionUpdateCopyWith<_TrackedSubscriptionUpdate> get copyWith => __$TrackedSubscriptionUpdateCopyWithImpl<_TrackedSubscriptionUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrackedSubscriptionUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrackedSubscriptionUpdate&&(identical(other.name, name) || other.name == name)&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.url, url) || other.url == url)&&(identical(other.clearUrl, clearUrl) || other.clearUrl == clearUrl)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.clearIcon, clearIcon) || other.clearIcon == clearIcon)&&(identical(other.category, category) || other.category == category)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.billingCycle, billingCycle) || other.billingCycle == billingCycle)&&(identical(other.customDays, customDays) || other.customDays == customDays)&&(identical(other.clearCustomDays, clearCustomDays) || other.clearCustomDays == clearCustomDays)&&(identical(other.nextBilling, nextBilling) || other.nextBilling == nextBilling)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.autoRenew, autoRenew) || other.autoRenew == autoRenew)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.clearPaymentMethod, clearPaymentMethod) || other.clearPaymentMethod == clearPaymentMethod)&&(identical(other.contractDuration, contractDuration) || other.contractDuration == contractDuration)&&(identical(other.cancelBy, cancelBy) || other.cancelBy == cancelBy)&&(identical(other.clearCancelBy, clearCancelBy) || other.clearCancelBy == clearCancelBy)&&(identical(other.notes, notes) || other.notes == notes)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.visibility, visibility) || other.visibility == visibility));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,name,provider,url,clearUrl,icon,clearIcon,category,amount,currency,billingCycle,customDays,clearCustomDays,nextBilling,startedAt,autoRenew,paymentMethod,clearPaymentMethod,contractDuration,cancelBy,clearCancelBy,notes,const DeepCollectionEquality().hash(_tags),visibility]);
}

@override
String toString() {
    return 'TrackedSubscriptionUpdate(name: $name, provider: $provider, url: $url, clearUrl: $clearUrl, icon: $icon, clearIcon: $clearIcon, category: $category, amount: $amount, currency: $currency, billingCycle: $billingCycle, customDays: $customDays, clearCustomDays: $clearCustomDays, nextBilling: $nextBilling, startedAt: $startedAt, autoRenew: $autoRenew, paymentMethod: $paymentMethod, clearPaymentMethod: $clearPaymentMethod, contractDuration: $contractDuration, cancelBy: $cancelBy, clearCancelBy: $clearCancelBy, notes: $notes, tags: $tags, visibility: $visibility)';
}


}

/// @nodoc
abstract mixin class _$TrackedSubscriptionUpdateCopyWith<$Res> implements $TrackedSubscriptionUpdateCopyWith<$Res> {
  factory _$TrackedSubscriptionUpdateCopyWith(_TrackedSubscriptionUpdate value, $Res Function(_TrackedSubscriptionUpdate) _then) = __$TrackedSubscriptionUpdateCopyWithImpl;
@override @useResult
$Res call({
 String? name, String? provider, String? url, bool? clearUrl, String? icon, bool? clearIcon, String? category,@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? amount, String? currency, String? billingCycle, int? customDays, bool? clearCustomDays,@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? nextBilling,@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? startedAt, bool? autoRenew, String? paymentMethod, bool? clearPaymentMethod, String? contractDuration,@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? cancelBy, bool? clearCancelBy, String? notes, List<String>? tags,@JsonKey(unknownEnumValue: SubscriptionVisibility.home) SubscriptionVisibility? visibility
});




}
/// @nodoc
class __$TrackedSubscriptionUpdateCopyWithImpl<$Res>
    implements _$TrackedSubscriptionUpdateCopyWith<$Res> {
  __$TrackedSubscriptionUpdateCopyWithImpl(this._self, this._then);

  final _TrackedSubscriptionUpdate _self;
  final $Res Function(_TrackedSubscriptionUpdate) _then;

/// Create a copy of TrackedSubscriptionUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? provider = freezed,Object? url = freezed,Object? clearUrl = freezed,Object? icon = freezed,Object? clearIcon = freezed,Object? category = freezed,Object? amount = freezed,Object? currency = freezed,Object? billingCycle = freezed,Object? customDays = freezed,Object? clearCustomDays = freezed,Object? nextBilling = freezed,Object? startedAt = freezed,Object? autoRenew = freezed,Object? paymentMethod = freezed,Object? clearPaymentMethod = freezed,Object? contractDuration = freezed,Object? cancelBy = freezed,Object? clearCancelBy = freezed,Object? notes = freezed,Object? tags = freezed,Object? visibility = freezed,}) {
  return _then(_TrackedSubscriptionUpdate(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,provider: freezed == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,clearUrl: freezed == clearUrl ? _self.clearUrl : clearUrl // ignore: cast_nullable_to_non_nullable
as bool?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,clearIcon: freezed == clearIcon ? _self.clearIcon : clearIcon // ignore: cast_nullable_to_non_nullable
as bool?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,billingCycle: freezed == billingCycle ? _self.billingCycle : billingCycle // ignore: cast_nullable_to_non_nullable
as String?,customDays: freezed == customDays ? _self.customDays : customDays // ignore: cast_nullable_to_non_nullable
as int?,clearCustomDays: freezed == clearCustomDays ? _self.clearCustomDays : clearCustomDays // ignore: cast_nullable_to_non_nullable
as bool?,nextBilling: freezed == nextBilling ? _self.nextBilling : nextBilling // ignore: cast_nullable_to_non_nullable
as DateTime?,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,autoRenew: freezed == autoRenew ? _self.autoRenew : autoRenew // ignore: cast_nullable_to_non_nullable
as bool?,paymentMethod: freezed == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String?,clearPaymentMethod: freezed == clearPaymentMethod ? _self.clearPaymentMethod : clearPaymentMethod // ignore: cast_nullable_to_non_nullable
as bool?,contractDuration: freezed == contractDuration ? _self.contractDuration : contractDuration // ignore: cast_nullable_to_non_nullable
as String?,cancelBy: freezed == cancelBy ? _self.cancelBy : cancelBy // ignore: cast_nullable_to_non_nullable
as DateTime?,clearCancelBy: freezed == clearCancelBy ? _self.clearCancelBy : clearCancelBy // ignore: cast_nullable_to_non_nullable
as bool?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,tags: freezed == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>?,visibility: freezed == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as SubscriptionVisibility?,
  ));
}


}


/// @nodoc
mixin _$TrackedSubscriptionOut {

 String get id; String get name; String get provider; String? get url; String? get icon; String get category;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get amount; String get currency; String get billingCycle; int? get customDays;@JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson) DateTime get nextBilling;@JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson) DateTime get startedAt;@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? get cancelledAt;@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? get pausedAt;@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? get pausedUntil; bool get isPaused; bool get autoRenew; String? get paymentMethod; String get contractDuration;@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? get cancelBy; String get notes; List<String> get tags;@JsonKey(unknownEnumValue: SubscriptionVisibility.home) SubscriptionVisibility get visibility;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get monthlyAmount;@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? get updatedAt;
/// Create a copy of TrackedSubscriptionOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackedSubscriptionOutCopyWith<TrackedSubscriptionOut> get copyWith => _$TrackedSubscriptionOutCopyWithImpl<TrackedSubscriptionOut>(this as TrackedSubscriptionOut, _$identity);

  /// Serializes this TrackedSubscriptionOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TrackedSubscriptionOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrackedSubscriptionOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.provider, _this.provider) || other.provider == _this.provider)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.billingCycle, _this.billingCycle) || other.billingCycle == _this.billingCycle)&&(identical(other.customDays, _this.customDays) || other.customDays == _this.customDays)&&(identical(other.nextBilling, _this.nextBilling) || other.nextBilling == _this.nextBilling)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.cancelledAt, _this.cancelledAt) || other.cancelledAt == _this.cancelledAt)&&(identical(other.pausedAt, _this.pausedAt) || other.pausedAt == _this.pausedAt)&&(identical(other.pausedUntil, _this.pausedUntil) || other.pausedUntil == _this.pausedUntil)&&(identical(other.isPaused, _this.isPaused) || other.isPaused == _this.isPaused)&&(identical(other.autoRenew, _this.autoRenew) || other.autoRenew == _this.autoRenew)&&(identical(other.paymentMethod, _this.paymentMethod) || other.paymentMethod == _this.paymentMethod)&&(identical(other.contractDuration, _this.contractDuration) || other.contractDuration == _this.contractDuration)&&(identical(other.cancelBy, _this.cancelBy) || other.cancelBy == _this.cancelBy)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&(identical(other.visibility, _this.visibility) || other.visibility == _this.visibility)&&(identical(other.monthlyAmount, _this.monthlyAmount) || other.monthlyAmount == _this.monthlyAmount)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TrackedSubscriptionOut;
  return Object.hashAll([runtimeType,_this.id,_this.name,_this.provider,_this.url,_this.icon,_this.category,_this.amount,_this.currency,_this.billingCycle,_this.customDays,_this.nextBilling,_this.startedAt,_this.cancelledAt,_this.pausedAt,_this.pausedUntil,_this.isPaused,_this.autoRenew,_this.paymentMethod,_this.contractDuration,_this.cancelBy,_this.notes,const DeepCollectionEquality().hash(_this.tags),_this.visibility,_this.monthlyAmount,_this.createdAt,_this.updatedAt]);
}

@override
String toString() {
  final _this = this as TrackedSubscriptionOut;
  return 'TrackedSubscriptionOut(id: ${_this.id}, name: ${_this.name}, provider: ${_this.provider}, url: ${_this.url}, icon: ${_this.icon}, category: ${_this.category}, amount: ${_this.amount}, currency: ${_this.currency}, billingCycle: ${_this.billingCycle}, customDays: ${_this.customDays}, nextBilling: ${_this.nextBilling}, startedAt: ${_this.startedAt}, cancelledAt: ${_this.cancelledAt}, pausedAt: ${_this.pausedAt}, pausedUntil: ${_this.pausedUntil}, isPaused: ${_this.isPaused}, autoRenew: ${_this.autoRenew}, paymentMethod: ${_this.paymentMethod}, contractDuration: ${_this.contractDuration}, cancelBy: ${_this.cancelBy}, notes: ${_this.notes}, tags: ${_this.tags}, visibility: ${_this.visibility}, monthlyAmount: ${_this.monthlyAmount}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $TrackedSubscriptionOutCopyWith<$Res>  {
  factory $TrackedSubscriptionOutCopyWith(TrackedSubscriptionOut value, $Res Function(TrackedSubscriptionOut) _then) = _$TrackedSubscriptionOutCopyWithImpl;
@useResult
$Res call({
 String id, String name, String provider, String? url, String? icon, String category,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double amount, String currency, String billingCycle, int? customDays,@JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson) DateTime nextBilling,@JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson) DateTime startedAt,@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? cancelledAt,@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? pausedAt,@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? pausedUntil, bool isPaused, bool autoRenew, String? paymentMethod, String contractDuration,@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? cancelBy, String notes, List<String> tags,@JsonKey(unknownEnumValue: SubscriptionVisibility.home) SubscriptionVisibility visibility,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double monthlyAmount,@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class _$TrackedSubscriptionOutCopyWithImpl<$Res>
    implements $TrackedSubscriptionOutCopyWith<$Res> {
  _$TrackedSubscriptionOutCopyWithImpl(this._self, this._then);

  final TrackedSubscriptionOut _self;
  final $Res Function(TrackedSubscriptionOut) _then;

/// Create a copy of TrackedSubscriptionOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? provider = null,Object? url = freezed,Object? icon = freezed,Object? category = null,Object? amount = null,Object? currency = null,Object? billingCycle = null,Object? customDays = freezed,Object? nextBilling = null,Object? startedAt = null,Object? cancelledAt = freezed,Object? pausedAt = freezed,Object? pausedUntil = freezed,Object? isPaused = null,Object? autoRenew = null,Object? paymentMethod = freezed,Object? contractDuration = null,Object? cancelBy = freezed,Object? notes = null,Object? tags = null,Object? visibility = null,Object? monthlyAmount = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(TrackedSubscriptionOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,billingCycle: null == billingCycle ? _self.billingCycle : billingCycle // ignore: cast_nullable_to_non_nullable
as String,customDays: freezed == customDays ? _self.customDays : customDays // ignore: cast_nullable_to_non_nullable
as int?,nextBilling: null == nextBilling ? _self.nextBilling : nextBilling // ignore: cast_nullable_to_non_nullable
as DateTime,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,cancelledAt: freezed == cancelledAt ? _self.cancelledAt : cancelledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,pausedAt: freezed == pausedAt ? _self.pausedAt : pausedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,pausedUntil: freezed == pausedUntil ? _self.pausedUntil : pausedUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,isPaused: null == isPaused ? _self.isPaused : isPaused // ignore: cast_nullable_to_non_nullable
as bool,autoRenew: null == autoRenew ? _self.autoRenew : autoRenew // ignore: cast_nullable_to_non_nullable
as bool,paymentMethod: freezed == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String?,contractDuration: null == contractDuration ? _self.contractDuration : contractDuration // ignore: cast_nullable_to_non_nullable
as String,cancelBy: freezed == cancelBy ? _self.cancelBy : cancelBy // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as SubscriptionVisibility,monthlyAmount: null == monthlyAmount ? _self.monthlyAmount : monthlyAmount // ignore: cast_nullable_to_non_nullable
as double,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [TrackedSubscriptionOut].
extension TrackedSubscriptionOutPatterns on TrackedSubscriptionOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrackedSubscriptionOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrackedSubscriptionOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrackedSubscriptionOut value)  $default,){
final _that = this;
switch (_that) {
case _TrackedSubscriptionOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrackedSubscriptionOut value)?  $default,){
final _that = this;
switch (_that) {
case _TrackedSubscriptionOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String provider,  String? url,  String? icon,  String category, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double amount,  String currency,  String billingCycle,  int? customDays, @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)  DateTime nextBilling, @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)  DateTime startedAt, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? cancelledAt, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? pausedAt, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? pausedUntil,  bool isPaused,  bool autoRenew,  String? paymentMethod,  String contractDuration, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? cancelBy,  String notes,  List<String> tags, @JsonKey(unknownEnumValue: SubscriptionVisibility.home)  SubscriptionVisibility visibility, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double monthlyAmount, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrackedSubscriptionOut() when $default != null:
return $default(_that.id,_that.name,_that.provider,_that.url,_that.icon,_that.category,_that.amount,_that.currency,_that.billingCycle,_that.customDays,_that.nextBilling,_that.startedAt,_that.cancelledAt,_that.pausedAt,_that.pausedUntil,_that.isPaused,_that.autoRenew,_that.paymentMethod,_that.contractDuration,_that.cancelBy,_that.notes,_that.tags,_that.visibility,_that.monthlyAmount,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String provider,  String? url,  String? icon,  String category, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double amount,  String currency,  String billingCycle,  int? customDays, @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)  DateTime nextBilling, @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)  DateTime startedAt, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? cancelledAt, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? pausedAt, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? pausedUntil,  bool isPaused,  bool autoRenew,  String? paymentMethod,  String contractDuration, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? cancelBy,  String notes,  List<String> tags, @JsonKey(unknownEnumValue: SubscriptionVisibility.home)  SubscriptionVisibility visibility, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double monthlyAmount, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _TrackedSubscriptionOut():
return $default(_that.id,_that.name,_that.provider,_that.url,_that.icon,_that.category,_that.amount,_that.currency,_that.billingCycle,_that.customDays,_that.nextBilling,_that.startedAt,_that.cancelledAt,_that.pausedAt,_that.pausedUntil,_that.isPaused,_that.autoRenew,_that.paymentMethod,_that.contractDuration,_that.cancelBy,_that.notes,_that.tags,_that.visibility,_that.monthlyAmount,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String provider,  String? url,  String? icon,  String category, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double amount,  String currency,  String billingCycle,  int? customDays, @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)  DateTime nextBilling, @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)  DateTime startedAt, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? cancelledAt, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? pausedAt, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? pausedUntil,  bool isPaused,  bool autoRenew,  String? paymentMethod,  String contractDuration, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? cancelBy,  String notes,  List<String> tags, @JsonKey(unknownEnumValue: SubscriptionVisibility.home)  SubscriptionVisibility visibility, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double monthlyAmount, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _TrackedSubscriptionOut() when $default != null:
return $default(_that.id,_that.name,_that.provider,_that.url,_that.icon,_that.category,_that.amount,_that.currency,_that.billingCycle,_that.customDays,_that.nextBilling,_that.startedAt,_that.cancelledAt,_that.pausedAt,_that.pausedUntil,_that.isPaused,_that.autoRenew,_that.paymentMethod,_that.contractDuration,_that.cancelBy,_that.notes,_that.tags,_that.visibility,_that.monthlyAmount,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TrackedSubscriptionOut implements TrackedSubscriptionOut {
  const _TrackedSubscriptionOut({required this.id, required this.name, this.provider = '', this.url, this.icon, required this.category, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) required this.amount, this.currency = 'USD', this.billingCycle = 'monthly', this.customDays, @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson) required this.nextBilling, @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson) required this.startedAt, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) this.cancelledAt, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) this.pausedAt, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) this.pausedUntil, this.isPaused = false, this.autoRenew = true, this.paymentMethod, this.contractDuration = '', @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) this.cancelBy, this.notes = '',  List<String> tags = const <String>[], @JsonKey(unknownEnumValue: SubscriptionVisibility.home) this.visibility = SubscriptionVisibility.home, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.monthlyAmount = 0, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) this.updatedAt}): _tags = tags;
  factory _TrackedSubscriptionOut.fromJson(Map<String, dynamic> json) => _$TrackedSubscriptionOutFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey() final  String provider;
@override final  String? url;
@override final  String? icon;
@override final  String category;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double amount;
@override@JsonKey() final  String currency;
@override@JsonKey() final  String billingCycle;
@override final  int? customDays;
@override@JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson) final  DateTime nextBilling;
@override@JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson) final  DateTime startedAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) final  DateTime? cancelledAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) final  DateTime? pausedAt;
@override@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) final  DateTime? pausedUntil;
@override@JsonKey() final  bool isPaused;
@override@JsonKey() final  bool autoRenew;
@override final  String? paymentMethod;
@override@JsonKey() final  String contractDuration;
@override@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) final  DateTime? cancelBy;
@override@JsonKey() final  String notes;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override@JsonKey(unknownEnumValue: SubscriptionVisibility.home) final  SubscriptionVisibility visibility;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double monthlyAmount;
@override@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;

/// Create a copy of TrackedSubscriptionOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackedSubscriptionOutCopyWith<_TrackedSubscriptionOut> get copyWith => __$TrackedSubscriptionOutCopyWithImpl<_TrackedSubscriptionOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrackedSubscriptionOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrackedSubscriptionOut&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.url, url) || other.url == url)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.category, category) || other.category == category)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.billingCycle, billingCycle) || other.billingCycle == billingCycle)&&(identical(other.customDays, customDays) || other.customDays == customDays)&&(identical(other.nextBilling, nextBilling) || other.nextBilling == nextBilling)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.cancelledAt, cancelledAt) || other.cancelledAt == cancelledAt)&&(identical(other.pausedAt, pausedAt) || other.pausedAt == pausedAt)&&(identical(other.pausedUntil, pausedUntil) || other.pausedUntil == pausedUntil)&&(identical(other.isPaused, isPaused) || other.isPaused == isPaused)&&(identical(other.autoRenew, autoRenew) || other.autoRenew == autoRenew)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.contractDuration, contractDuration) || other.contractDuration == contractDuration)&&(identical(other.cancelBy, cancelBy) || other.cancelBy == cancelBy)&&(identical(other.notes, notes) || other.notes == notes)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.visibility, visibility) || other.visibility == visibility)&&(identical(other.monthlyAmount, monthlyAmount) || other.monthlyAmount == monthlyAmount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,name,provider,url,icon,category,amount,currency,billingCycle,customDays,nextBilling,startedAt,cancelledAt,pausedAt,pausedUntil,isPaused,autoRenew,paymentMethod,contractDuration,cancelBy,notes,const DeepCollectionEquality().hash(_tags),visibility,monthlyAmount,createdAt,updatedAt]);
}

@override
String toString() {
    return 'TrackedSubscriptionOut(id: $id, name: $name, provider: $provider, url: $url, icon: $icon, category: $category, amount: $amount, currency: $currency, billingCycle: $billingCycle, customDays: $customDays, nextBilling: $nextBilling, startedAt: $startedAt, cancelledAt: $cancelledAt, pausedAt: $pausedAt, pausedUntil: $pausedUntil, isPaused: $isPaused, autoRenew: $autoRenew, paymentMethod: $paymentMethod, contractDuration: $contractDuration, cancelBy: $cancelBy, notes: $notes, tags: $tags, visibility: $visibility, monthlyAmount: $monthlyAmount, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$TrackedSubscriptionOutCopyWith<$Res> implements $TrackedSubscriptionOutCopyWith<$Res> {
  factory _$TrackedSubscriptionOutCopyWith(_TrackedSubscriptionOut value, $Res Function(_TrackedSubscriptionOut) _then) = __$TrackedSubscriptionOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String provider, String? url, String? icon, String category,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double amount, String currency, String billingCycle, int? customDays,@JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson) DateTime nextBilling,@JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson) DateTime startedAt,@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? cancelledAt,@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? pausedAt,@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? pausedUntil, bool isPaused, bool autoRenew, String? paymentMethod, String contractDuration,@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? cancelBy, String notes, List<String> tags,@JsonKey(unknownEnumValue: SubscriptionVisibility.home) SubscriptionVisibility visibility,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double monthlyAmount,@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class __$TrackedSubscriptionOutCopyWithImpl<$Res>
    implements _$TrackedSubscriptionOutCopyWith<$Res> {
  __$TrackedSubscriptionOutCopyWithImpl(this._self, this._then);

  final _TrackedSubscriptionOut _self;
  final $Res Function(_TrackedSubscriptionOut) _then;

/// Create a copy of TrackedSubscriptionOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? provider = null,Object? url = freezed,Object? icon = freezed,Object? category = null,Object? amount = null,Object? currency = null,Object? billingCycle = null,Object? customDays = freezed,Object? nextBilling = null,Object? startedAt = null,Object? cancelledAt = freezed,Object? pausedAt = freezed,Object? pausedUntil = freezed,Object? isPaused = null,Object? autoRenew = null,Object? paymentMethod = freezed,Object? contractDuration = null,Object? cancelBy = freezed,Object? notes = null,Object? tags = null,Object? visibility = null,Object? monthlyAmount = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_TrackedSubscriptionOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,billingCycle: null == billingCycle ? _self.billingCycle : billingCycle // ignore: cast_nullable_to_non_nullable
as String,customDays: freezed == customDays ? _self.customDays : customDays // ignore: cast_nullable_to_non_nullable
as int?,nextBilling: null == nextBilling ? _self.nextBilling : nextBilling // ignore: cast_nullable_to_non_nullable
as DateTime,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,cancelledAt: freezed == cancelledAt ? _self.cancelledAt : cancelledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,pausedAt: freezed == pausedAt ? _self.pausedAt : pausedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,pausedUntil: freezed == pausedUntil ? _self.pausedUntil : pausedUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,isPaused: null == isPaused ? _self.isPaused : isPaused // ignore: cast_nullable_to_non_nullable
as bool,autoRenew: null == autoRenew ? _self.autoRenew : autoRenew // ignore: cast_nullable_to_non_nullable
as bool,paymentMethod: freezed == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String?,contractDuration: null == contractDuration ? _self.contractDuration : contractDuration // ignore: cast_nullable_to_non_nullable
as String,cancelBy: freezed == cancelBy ? _self.cancelBy : cancelBy // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as SubscriptionVisibility,monthlyAmount: null == monthlyAmount ? _self.monthlyAmount : monthlyAmount // ignore: cast_nullable_to_non_nullable
as double,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$TrackedSubscriptionPauseInput {

@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson, includeIfNull: false) DateTime? get pauseUntil;
/// Create a copy of TrackedSubscriptionPauseInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackedSubscriptionPauseInputCopyWith<TrackedSubscriptionPauseInput> get copyWith => _$TrackedSubscriptionPauseInputCopyWithImpl<TrackedSubscriptionPauseInput>(this as TrackedSubscriptionPauseInput, _$identity);

  /// Serializes this TrackedSubscriptionPauseInput to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TrackedSubscriptionPauseInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrackedSubscriptionPauseInput&&(identical(other.pauseUntil, _this.pauseUntil) || other.pauseUntil == _this.pauseUntil));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TrackedSubscriptionPauseInput;
  return Object.hash(runtimeType,_this.pauseUntil);
}

@override
String toString() {
  final _this = this as TrackedSubscriptionPauseInput;
  return 'TrackedSubscriptionPauseInput(pauseUntil: ${_this.pauseUntil})';
}


}

/// @nodoc
abstract mixin class $TrackedSubscriptionPauseInputCopyWith<$Res>  {
  factory $TrackedSubscriptionPauseInputCopyWith(TrackedSubscriptionPauseInput value, $Res Function(TrackedSubscriptionPauseInput) _then) = _$TrackedSubscriptionPauseInputCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson, includeIfNull: false) DateTime? pauseUntil
});




}
/// @nodoc
class _$TrackedSubscriptionPauseInputCopyWithImpl<$Res>
    implements $TrackedSubscriptionPauseInputCopyWith<$Res> {
  _$TrackedSubscriptionPauseInputCopyWithImpl(this._self, this._then);

  final TrackedSubscriptionPauseInput _self;
  final $Res Function(TrackedSubscriptionPauseInput) _then;

/// Create a copy of TrackedSubscriptionPauseInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pauseUntil = freezed,}) {
  return _then(TrackedSubscriptionPauseInput(
pauseUntil: freezed == pauseUntil ? _self.pauseUntil : pauseUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [TrackedSubscriptionPauseInput].
extension TrackedSubscriptionPauseInputPatterns on TrackedSubscriptionPauseInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrackedSubscriptionPauseInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrackedSubscriptionPauseInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrackedSubscriptionPauseInput value)  $default,){
final _that = this;
switch (_that) {
case _TrackedSubscriptionPauseInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrackedSubscriptionPauseInput value)?  $default,){
final _that = this;
switch (_that) {
case _TrackedSubscriptionPauseInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson, includeIfNull: false)  DateTime? pauseUntil)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrackedSubscriptionPauseInput() when $default != null:
return $default(_that.pauseUntil);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson, includeIfNull: false)  DateTime? pauseUntil)  $default,) {final _that = this;
switch (_that) {
case _TrackedSubscriptionPauseInput():
return $default(_that.pauseUntil);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson, includeIfNull: false)  DateTime? pauseUntil)?  $default,) {final _that = this;
switch (_that) {
case _TrackedSubscriptionPauseInput() when $default != null:
return $default(_that.pauseUntil);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TrackedSubscriptionPauseInput implements TrackedSubscriptionPauseInput {
  const _TrackedSubscriptionPauseInput({@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson, includeIfNull: false) this.pauseUntil});
  factory _TrackedSubscriptionPauseInput.fromJson(Map<String, dynamic> json) => _$TrackedSubscriptionPauseInputFromJson(json);

@override@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson, includeIfNull: false) final  DateTime? pauseUntil;

/// Create a copy of TrackedSubscriptionPauseInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackedSubscriptionPauseInputCopyWith<_TrackedSubscriptionPauseInput> get copyWith => __$TrackedSubscriptionPauseInputCopyWithImpl<_TrackedSubscriptionPauseInput>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrackedSubscriptionPauseInputToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrackedSubscriptionPauseInput&&(identical(other.pauseUntil, pauseUntil) || other.pauseUntil == pauseUntil));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,pauseUntil);
}

@override
String toString() {
    return 'TrackedSubscriptionPauseInput(pauseUntil: $pauseUntil)';
}


}

/// @nodoc
abstract mixin class _$TrackedSubscriptionPauseInputCopyWith<$Res> implements $TrackedSubscriptionPauseInputCopyWith<$Res> {
  factory _$TrackedSubscriptionPauseInputCopyWith(_TrackedSubscriptionPauseInput value, $Res Function(_TrackedSubscriptionPauseInput) _then) = __$TrackedSubscriptionPauseInputCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson, includeIfNull: false) DateTime? pauseUntil
});




}
/// @nodoc
class __$TrackedSubscriptionPauseInputCopyWithImpl<$Res>
    implements _$TrackedSubscriptionPauseInputCopyWith<$Res> {
  __$TrackedSubscriptionPauseInputCopyWithImpl(this._self, this._then);

  final _TrackedSubscriptionPauseInput _self;
  final $Res Function(_TrackedSubscriptionPauseInput) _then;

/// Create a copy of TrackedSubscriptionPauseInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pauseUntil = freezed,}) {
  return _then(_TrackedSubscriptionPauseInput(
pauseUntil: freezed == pauseUntil ? _self.pauseUntil : pauseUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$PaginatedSubscriptions {

 List<TrackedSubscriptionOut> get data; int get total;
/// Create a copy of PaginatedSubscriptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaginatedSubscriptionsCopyWith<PaginatedSubscriptions> get copyWith => _$PaginatedSubscriptionsCopyWithImpl<PaginatedSubscriptions>(this as PaginatedSubscriptions, _$identity);

  /// Serializes this PaginatedSubscriptions to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PaginatedSubscriptions;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaginatedSubscriptions&&const DeepCollectionEquality().equals(other.data, _this.data)&&(identical(other.total, _this.total) || other.total == _this.total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PaginatedSubscriptions;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.data),_this.total);
}

@override
String toString() {
  final _this = this as PaginatedSubscriptions;
  return 'PaginatedSubscriptions(data: ${_this.data}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $PaginatedSubscriptionsCopyWith<$Res>  {
  factory $PaginatedSubscriptionsCopyWith(PaginatedSubscriptions value, $Res Function(PaginatedSubscriptions) _then) = _$PaginatedSubscriptionsCopyWithImpl;
@useResult
$Res call({
 List<TrackedSubscriptionOut> data, int total
});




}
/// @nodoc
class _$PaginatedSubscriptionsCopyWithImpl<$Res>
    implements $PaginatedSubscriptionsCopyWith<$Res> {
  _$PaginatedSubscriptionsCopyWithImpl(this._self, this._then);

  final PaginatedSubscriptions _self;
  final $Res Function(PaginatedSubscriptions) _then;

/// Create a copy of PaginatedSubscriptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,Object? total = null,}) {
  return _then(PaginatedSubscriptions(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<TrackedSubscriptionOut>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PaginatedSubscriptions].
extension PaginatedSubscriptionsPatterns on PaginatedSubscriptions {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaginatedSubscriptions value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaginatedSubscriptions() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaginatedSubscriptions value)  $default,){
final _that = this;
switch (_that) {
case _PaginatedSubscriptions():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaginatedSubscriptions value)?  $default,){
final _that = this;
switch (_that) {
case _PaginatedSubscriptions() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<TrackedSubscriptionOut> data,  int total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaginatedSubscriptions() when $default != null:
return $default(_that.data,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<TrackedSubscriptionOut> data,  int total)  $default,) {final _that = this;
switch (_that) {
case _PaginatedSubscriptions():
return $default(_that.data,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<TrackedSubscriptionOut> data,  int total)?  $default,) {final _that = this;
switch (_that) {
case _PaginatedSubscriptions() when $default != null:
return $default(_that.data,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PaginatedSubscriptions implements PaginatedSubscriptions {
  const _PaginatedSubscriptions({ List<TrackedSubscriptionOut> data = const <TrackedSubscriptionOut>[], this.total = 0}): _data = data;
  factory _PaginatedSubscriptions.fromJson(Map<String, dynamic> json) => _$PaginatedSubscriptionsFromJson(json);

 final  List<TrackedSubscriptionOut> _data;
@override@JsonKey() List<TrackedSubscriptionOut> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}

@override@JsonKey() final  int total;

/// Create a copy of PaginatedSubscriptions
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaginatedSubscriptionsCopyWith<_PaginatedSubscriptions> get copyWith => __$PaginatedSubscriptionsCopyWithImpl<_PaginatedSubscriptions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaginatedSubscriptionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaginatedSubscriptions&&const DeepCollectionEquality().equals(other.data, _data)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_data),total);
}

@override
String toString() {
    return 'PaginatedSubscriptions(data: $data, total: $total)';
}


}

/// @nodoc
abstract mixin class _$PaginatedSubscriptionsCopyWith<$Res> implements $PaginatedSubscriptionsCopyWith<$Res> {
  factory _$PaginatedSubscriptionsCopyWith(_PaginatedSubscriptions value, $Res Function(_PaginatedSubscriptions) _then) = __$PaginatedSubscriptionsCopyWithImpl;
@override @useResult
$Res call({
 List<TrackedSubscriptionOut> data, int total
});




}
/// @nodoc
class __$PaginatedSubscriptionsCopyWithImpl<$Res>
    implements _$PaginatedSubscriptionsCopyWith<$Res> {
  __$PaginatedSubscriptionsCopyWithImpl(this._self, this._then);

  final _PaginatedSubscriptions _self;
  final $Res Function(_PaginatedSubscriptions) _then;

/// Create a copy of PaginatedSubscriptions
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,Object? total = null,}) {
  return _then(_PaginatedSubscriptions(
data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<TrackedSubscriptionOut>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$SubscriptionTrackerStats {

@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get monthlyTotal;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get yearlyTotal; String? get primaryCurrency;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get lastMonthTotal; TrackedSubscriptionOut? get nextPayment; List<CategoryTotal> get byCategory; List<CurrencyTotal> get byCurrency; int get activeCount; int get cancelledCount;
/// Create a copy of SubscriptionTrackerStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscriptionTrackerStatsCopyWith<SubscriptionTrackerStats> get copyWith => _$SubscriptionTrackerStatsCopyWithImpl<SubscriptionTrackerStats>(this as SubscriptionTrackerStats, _$identity);

  /// Serializes this SubscriptionTrackerStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SubscriptionTrackerStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionTrackerStats&&(identical(other.monthlyTotal, _this.monthlyTotal) || other.monthlyTotal == _this.monthlyTotal)&&(identical(other.yearlyTotal, _this.yearlyTotal) || other.yearlyTotal == _this.yearlyTotal)&&(identical(other.primaryCurrency, _this.primaryCurrency) || other.primaryCurrency == _this.primaryCurrency)&&(identical(other.lastMonthTotal, _this.lastMonthTotal) || other.lastMonthTotal == _this.lastMonthTotal)&&(identical(other.nextPayment, _this.nextPayment) || other.nextPayment == _this.nextPayment)&&const DeepCollectionEquality().equals(other.byCategory, _this.byCategory)&&const DeepCollectionEquality().equals(other.byCurrency, _this.byCurrency)&&(identical(other.activeCount, _this.activeCount) || other.activeCount == _this.activeCount)&&(identical(other.cancelledCount, _this.cancelledCount) || other.cancelledCount == _this.cancelledCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SubscriptionTrackerStats;
  return Object.hash(runtimeType,_this.monthlyTotal,_this.yearlyTotal,_this.primaryCurrency,_this.lastMonthTotal,_this.nextPayment,const DeepCollectionEquality().hash(_this.byCategory),const DeepCollectionEquality().hash(_this.byCurrency),_this.activeCount,_this.cancelledCount);
}

@override
String toString() {
  final _this = this as SubscriptionTrackerStats;
  return 'SubscriptionTrackerStats(monthlyTotal: ${_this.monthlyTotal}, yearlyTotal: ${_this.yearlyTotal}, primaryCurrency: ${_this.primaryCurrency}, lastMonthTotal: ${_this.lastMonthTotal}, nextPayment: ${_this.nextPayment}, byCategory: ${_this.byCategory}, byCurrency: ${_this.byCurrency}, activeCount: ${_this.activeCount}, cancelledCount: ${_this.cancelledCount})';
}


}

/// @nodoc
abstract mixin class $SubscriptionTrackerStatsCopyWith<$Res>  {
  factory $SubscriptionTrackerStatsCopyWith(SubscriptionTrackerStats value, $Res Function(SubscriptionTrackerStats) _then) = _$SubscriptionTrackerStatsCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double monthlyTotal,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double yearlyTotal, String? primaryCurrency,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double lastMonthTotal, TrackedSubscriptionOut? nextPayment, List<CategoryTotal> byCategory, List<CurrencyTotal> byCurrency, int activeCount, int cancelledCount
});


$TrackedSubscriptionOutCopyWith<$Res>? get nextPayment;

}
/// @nodoc
class _$SubscriptionTrackerStatsCopyWithImpl<$Res>
    implements $SubscriptionTrackerStatsCopyWith<$Res> {
  _$SubscriptionTrackerStatsCopyWithImpl(this._self, this._then);

  final SubscriptionTrackerStats _self;
  final $Res Function(SubscriptionTrackerStats) _then;

/// Create a copy of SubscriptionTrackerStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? monthlyTotal = null,Object? yearlyTotal = null,Object? primaryCurrency = freezed,Object? lastMonthTotal = null,Object? nextPayment = freezed,Object? byCategory = null,Object? byCurrency = null,Object? activeCount = null,Object? cancelledCount = null,}) {
  return _then(SubscriptionTrackerStats(
monthlyTotal: null == monthlyTotal ? _self.monthlyTotal : monthlyTotal // ignore: cast_nullable_to_non_nullable
as double,yearlyTotal: null == yearlyTotal ? _self.yearlyTotal : yearlyTotal // ignore: cast_nullable_to_non_nullable
as double,primaryCurrency: freezed == primaryCurrency ? _self.primaryCurrency : primaryCurrency // ignore: cast_nullable_to_non_nullable
as String?,lastMonthTotal: null == lastMonthTotal ? _self.lastMonthTotal : lastMonthTotal // ignore: cast_nullable_to_non_nullable
as double,nextPayment: freezed == nextPayment ? _self.nextPayment : nextPayment // ignore: cast_nullable_to_non_nullable
as TrackedSubscriptionOut?,byCategory: null == byCategory ? _self.byCategory : byCategory // ignore: cast_nullable_to_non_nullable
as List<CategoryTotal>,byCurrency: null == byCurrency ? _self.byCurrency : byCurrency // ignore: cast_nullable_to_non_nullable
as List<CurrencyTotal>,activeCount: null == activeCount ? _self.activeCount : activeCount // ignore: cast_nullable_to_non_nullable
as int,cancelledCount: null == cancelledCount ? _self.cancelledCount : cancelledCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of SubscriptionTrackerStats
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrackedSubscriptionOutCopyWith<$Res>? get nextPayment {
    if (_self.nextPayment == null) {
    return null;
  }

  return $TrackedSubscriptionOutCopyWith<$Res>(_self.nextPayment!, (value) {
    return _then(_self.copyWith(nextPayment: value));
  });
}
}


/// Adds pattern-matching-related methods to [SubscriptionTrackerStats].
extension SubscriptionTrackerStatsPatterns on SubscriptionTrackerStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubscriptionTrackerStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubscriptionTrackerStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubscriptionTrackerStats value)  $default,){
final _that = this;
switch (_that) {
case _SubscriptionTrackerStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubscriptionTrackerStats value)?  $default,){
final _that = this;
switch (_that) {
case _SubscriptionTrackerStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double monthlyTotal, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double yearlyTotal,  String? primaryCurrency, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double lastMonthTotal,  TrackedSubscriptionOut? nextPayment,  List<CategoryTotal> byCategory,  List<CurrencyTotal> byCurrency,  int activeCount,  int cancelledCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubscriptionTrackerStats() when $default != null:
return $default(_that.monthlyTotal,_that.yearlyTotal,_that.primaryCurrency,_that.lastMonthTotal,_that.nextPayment,_that.byCategory,_that.byCurrency,_that.activeCount,_that.cancelledCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double monthlyTotal, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double yearlyTotal,  String? primaryCurrency, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double lastMonthTotal,  TrackedSubscriptionOut? nextPayment,  List<CategoryTotal> byCategory,  List<CurrencyTotal> byCurrency,  int activeCount,  int cancelledCount)  $default,) {final _that = this;
switch (_that) {
case _SubscriptionTrackerStats():
return $default(_that.monthlyTotal,_that.yearlyTotal,_that.primaryCurrency,_that.lastMonthTotal,_that.nextPayment,_that.byCategory,_that.byCurrency,_that.activeCount,_that.cancelledCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double monthlyTotal, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double yearlyTotal,  String? primaryCurrency, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double lastMonthTotal,  TrackedSubscriptionOut? nextPayment,  List<CategoryTotal> byCategory,  List<CurrencyTotal> byCurrency,  int activeCount,  int cancelledCount)?  $default,) {final _that = this;
switch (_that) {
case _SubscriptionTrackerStats() when $default != null:
return $default(_that.monthlyTotal,_that.yearlyTotal,_that.primaryCurrency,_that.lastMonthTotal,_that.nextPayment,_that.byCategory,_that.byCurrency,_that.activeCount,_that.cancelledCount);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _SubscriptionTrackerStats extends SubscriptionTrackerStats {
  const _SubscriptionTrackerStats({@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.monthlyTotal = 0, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.yearlyTotal = 0, this.primaryCurrency, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.lastMonthTotal = 0, this.nextPayment,  List<CategoryTotal> byCategory = const <CategoryTotal>[],  List<CurrencyTotal> byCurrency = const <CurrencyTotal>[], this.activeCount = 0, this.cancelledCount = 0}): _byCategory = byCategory,_byCurrency = byCurrency,super._();
  factory _SubscriptionTrackerStats.fromJson(Map<String, dynamic> json) => _$SubscriptionTrackerStatsFromJson(json);

@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double monthlyTotal;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double yearlyTotal;
@override final  String? primaryCurrency;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double lastMonthTotal;
@override final  TrackedSubscriptionOut? nextPayment;
 final  List<CategoryTotal> _byCategory;
@override@JsonKey() List<CategoryTotal> get byCategory {
  if (_byCategory is EqualUnmodifiableListView) return _byCategory;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_byCategory);
}

 final  List<CurrencyTotal> _byCurrency;
@override@JsonKey() List<CurrencyTotal> get byCurrency {
  if (_byCurrency is EqualUnmodifiableListView) return _byCurrency;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_byCurrency);
}

@override@JsonKey() final  int activeCount;
@override@JsonKey() final  int cancelledCount;

/// Create a copy of SubscriptionTrackerStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubscriptionTrackerStatsCopyWith<_SubscriptionTrackerStats> get copyWith => __$SubscriptionTrackerStatsCopyWithImpl<_SubscriptionTrackerStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubscriptionTrackerStatsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubscriptionTrackerStats&&(identical(other.monthlyTotal, monthlyTotal) || other.monthlyTotal == monthlyTotal)&&(identical(other.yearlyTotal, yearlyTotal) || other.yearlyTotal == yearlyTotal)&&(identical(other.primaryCurrency, primaryCurrency) || other.primaryCurrency == primaryCurrency)&&(identical(other.lastMonthTotal, lastMonthTotal) || other.lastMonthTotal == lastMonthTotal)&&(identical(other.nextPayment, nextPayment) || other.nextPayment == nextPayment)&&const DeepCollectionEquality().equals(other.byCategory, _byCategory)&&const DeepCollectionEquality().equals(other.byCurrency, _byCurrency)&&(identical(other.activeCount, activeCount) || other.activeCount == activeCount)&&(identical(other.cancelledCount, cancelledCount) || other.cancelledCount == cancelledCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,monthlyTotal,yearlyTotal,primaryCurrency,lastMonthTotal,nextPayment,const DeepCollectionEquality().hash(_byCategory),const DeepCollectionEquality().hash(_byCurrency),activeCount,cancelledCount);
}

@override
String toString() {
    return 'SubscriptionTrackerStats(monthlyTotal: $monthlyTotal, yearlyTotal: $yearlyTotal, primaryCurrency: $primaryCurrency, lastMonthTotal: $lastMonthTotal, nextPayment: $nextPayment, byCategory: $byCategory, byCurrency: $byCurrency, activeCount: $activeCount, cancelledCount: $cancelledCount)';
}


}

/// @nodoc
abstract mixin class _$SubscriptionTrackerStatsCopyWith<$Res> implements $SubscriptionTrackerStatsCopyWith<$Res> {
  factory _$SubscriptionTrackerStatsCopyWith(_SubscriptionTrackerStats value, $Res Function(_SubscriptionTrackerStats) _then) = __$SubscriptionTrackerStatsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double monthlyTotal,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double yearlyTotal, String? primaryCurrency,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double lastMonthTotal, TrackedSubscriptionOut? nextPayment, List<CategoryTotal> byCategory, List<CurrencyTotal> byCurrency, int activeCount, int cancelledCount
});


@override $TrackedSubscriptionOutCopyWith<$Res>? get nextPayment;

}
/// @nodoc
class __$SubscriptionTrackerStatsCopyWithImpl<$Res>
    implements _$SubscriptionTrackerStatsCopyWith<$Res> {
  __$SubscriptionTrackerStatsCopyWithImpl(this._self, this._then);

  final _SubscriptionTrackerStats _self;
  final $Res Function(_SubscriptionTrackerStats) _then;

/// Create a copy of SubscriptionTrackerStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? monthlyTotal = null,Object? yearlyTotal = null,Object? primaryCurrency = freezed,Object? lastMonthTotal = null,Object? nextPayment = freezed,Object? byCategory = null,Object? byCurrency = null,Object? activeCount = null,Object? cancelledCount = null,}) {
  return _then(_SubscriptionTrackerStats(
monthlyTotal: null == monthlyTotal ? _self.monthlyTotal : monthlyTotal // ignore: cast_nullable_to_non_nullable
as double,yearlyTotal: null == yearlyTotal ? _self.yearlyTotal : yearlyTotal // ignore: cast_nullable_to_non_nullable
as double,primaryCurrency: freezed == primaryCurrency ? _self.primaryCurrency : primaryCurrency // ignore: cast_nullable_to_non_nullable
as String?,lastMonthTotal: null == lastMonthTotal ? _self.lastMonthTotal : lastMonthTotal // ignore: cast_nullable_to_non_nullable
as double,nextPayment: freezed == nextPayment ? _self.nextPayment : nextPayment // ignore: cast_nullable_to_non_nullable
as TrackedSubscriptionOut?,byCategory: null == byCategory ? _self._byCategory : byCategory // ignore: cast_nullable_to_non_nullable
as List<CategoryTotal>,byCurrency: null == byCurrency ? _self._byCurrency : byCurrency // ignore: cast_nullable_to_non_nullable
as List<CurrencyTotal>,activeCount: null == activeCount ? _self.activeCount : activeCount // ignore: cast_nullable_to_non_nullable
as int,cancelledCount: null == cancelledCount ? _self.cancelledCount : cancelledCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of SubscriptionTrackerStats
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrackedSubscriptionOutCopyWith<$Res>? get nextPayment {
    if (_self.nextPayment == null) {
    return null;
  }

  return $TrackedSubscriptionOutCopyWith<$Res>(_self.nextPayment!, (value) {
    return _then(_self.copyWith(nextPayment: value));
  });
}
}


/// @nodoc
mixin _$CategoryTotal {

 String get category; String get currency;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get monthlyTotal; int get count;
/// Create a copy of CategoryTotal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryTotalCopyWith<CategoryTotal> get copyWith => _$CategoryTotalCopyWithImpl<CategoryTotal>(this as CategoryTotal, _$identity);

  /// Serializes this CategoryTotal to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CategoryTotal;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryTotal&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.monthlyTotal, _this.monthlyTotal) || other.monthlyTotal == _this.monthlyTotal)&&(identical(other.count, _this.count) || other.count == _this.count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CategoryTotal;
  return Object.hash(runtimeType,_this.category,_this.currency,_this.monthlyTotal,_this.count);
}

@override
String toString() {
  final _this = this as CategoryTotal;
  return 'CategoryTotal(category: ${_this.category}, currency: ${_this.currency}, monthlyTotal: ${_this.monthlyTotal}, count: ${_this.count})';
}


}

/// @nodoc
abstract mixin class $CategoryTotalCopyWith<$Res>  {
  factory $CategoryTotalCopyWith(CategoryTotal value, $Res Function(CategoryTotal) _then) = _$CategoryTotalCopyWithImpl;
@useResult
$Res call({
 String category, String currency,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double monthlyTotal, int count
});




}
/// @nodoc
class _$CategoryTotalCopyWithImpl<$Res>
    implements $CategoryTotalCopyWith<$Res> {
  _$CategoryTotalCopyWithImpl(this._self, this._then);

  final CategoryTotal _self;
  final $Res Function(CategoryTotal) _then;

/// Create a copy of CategoryTotal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? category = null,Object? currency = null,Object? monthlyTotal = null,Object? count = null,}) {
  return _then(CategoryTotal(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,monthlyTotal: null == monthlyTotal ? _self.monthlyTotal : monthlyTotal // ignore: cast_nullable_to_non_nullable
as double,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CategoryTotal].
extension CategoryTotalPatterns on CategoryTotal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryTotal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryTotal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryTotal value)  $default,){
final _that = this;
switch (_that) {
case _CategoryTotal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryTotal value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryTotal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String category,  String currency, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double monthlyTotal,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryTotal() when $default != null:
return $default(_that.category,_that.currency,_that.monthlyTotal,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String category,  String currency, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double monthlyTotal,  int count)  $default,) {final _that = this;
switch (_that) {
case _CategoryTotal():
return $default(_that.category,_that.currency,_that.monthlyTotal,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String category,  String currency, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double monthlyTotal,  int count)?  $default,) {final _that = this;
switch (_that) {
case _CategoryTotal() when $default != null:
return $default(_that.category,_that.currency,_that.monthlyTotal,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CategoryTotal implements CategoryTotal {
  const _CategoryTotal({required this.category, this.currency = '', @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.monthlyTotal = 0, this.count = 0});
  factory _CategoryTotal.fromJson(Map<String, dynamic> json) => _$CategoryTotalFromJson(json);

@override final  String category;
@override@JsonKey() final  String currency;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double monthlyTotal;
@override@JsonKey() final  int count;

/// Create a copy of CategoryTotal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryTotalCopyWith<_CategoryTotal> get copyWith => __$CategoryTotalCopyWithImpl<_CategoryTotal>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CategoryTotalToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryTotal&&(identical(other.category, category) || other.category == category)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.monthlyTotal, monthlyTotal) || other.monthlyTotal == monthlyTotal)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,category,currency,monthlyTotal,count);
}

@override
String toString() {
    return 'CategoryTotal(category: $category, currency: $currency, monthlyTotal: $monthlyTotal, count: $count)';
}


}

/// @nodoc
abstract mixin class _$CategoryTotalCopyWith<$Res> implements $CategoryTotalCopyWith<$Res> {
  factory _$CategoryTotalCopyWith(_CategoryTotal value, $Res Function(_CategoryTotal) _then) = __$CategoryTotalCopyWithImpl;
@override @useResult
$Res call({
 String category, String currency,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double monthlyTotal, int count
});




}
/// @nodoc
class __$CategoryTotalCopyWithImpl<$Res>
    implements _$CategoryTotalCopyWith<$Res> {
  __$CategoryTotalCopyWithImpl(this._self, this._then);

  final _CategoryTotal _self;
  final $Res Function(_CategoryTotal) _then;

/// Create a copy of CategoryTotal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? category = null,Object? currency = null,Object? monthlyTotal = null,Object? count = null,}) {
  return _then(_CategoryTotal(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,monthlyTotal: null == monthlyTotal ? _self.monthlyTotal : monthlyTotal // ignore: cast_nullable_to_non_nullable
as double,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$CurrencyTotal {

 String get currency;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get monthlyTotal;/// Only sent by `GET /subscriptions/stats`.
@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? get yearlyTotal;@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? get lastMonthTotal; int get count;
/// Create a copy of CurrencyTotal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CurrencyTotalCopyWith<CurrencyTotal> get copyWith => _$CurrencyTotalCopyWithImpl<CurrencyTotal>(this as CurrencyTotal, _$identity);

  /// Serializes this CurrencyTotal to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CurrencyTotal;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CurrencyTotal&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.monthlyTotal, _this.monthlyTotal) || other.monthlyTotal == _this.monthlyTotal)&&(identical(other.yearlyTotal, _this.yearlyTotal) || other.yearlyTotal == _this.yearlyTotal)&&(identical(other.lastMonthTotal, _this.lastMonthTotal) || other.lastMonthTotal == _this.lastMonthTotal)&&(identical(other.count, _this.count) || other.count == _this.count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CurrencyTotal;
  return Object.hash(runtimeType,_this.currency,_this.monthlyTotal,_this.yearlyTotal,_this.lastMonthTotal,_this.count);
}

@override
String toString() {
  final _this = this as CurrencyTotal;
  return 'CurrencyTotal(currency: ${_this.currency}, monthlyTotal: ${_this.monthlyTotal}, yearlyTotal: ${_this.yearlyTotal}, lastMonthTotal: ${_this.lastMonthTotal}, count: ${_this.count})';
}


}

/// @nodoc
abstract mixin class $CurrencyTotalCopyWith<$Res>  {
  factory $CurrencyTotalCopyWith(CurrencyTotal value, $Res Function(CurrencyTotal) _then) = _$CurrencyTotalCopyWithImpl;
@useResult
$Res call({
 String currency,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double monthlyTotal,@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? yearlyTotal,@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? lastMonthTotal, int count
});




}
/// @nodoc
class _$CurrencyTotalCopyWithImpl<$Res>
    implements $CurrencyTotalCopyWith<$Res> {
  _$CurrencyTotalCopyWithImpl(this._self, this._then);

  final CurrencyTotal _self;
  final $Res Function(CurrencyTotal) _then;

/// Create a copy of CurrencyTotal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currency = null,Object? monthlyTotal = null,Object? yearlyTotal = freezed,Object? lastMonthTotal = freezed,Object? count = null,}) {
  return _then(CurrencyTotal(
currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,monthlyTotal: null == monthlyTotal ? _self.monthlyTotal : monthlyTotal // ignore: cast_nullable_to_non_nullable
as double,yearlyTotal: freezed == yearlyTotal ? _self.yearlyTotal : yearlyTotal // ignore: cast_nullable_to_non_nullable
as double?,lastMonthTotal: freezed == lastMonthTotal ? _self.lastMonthTotal : lastMonthTotal // ignore: cast_nullable_to_non_nullable
as double?,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CurrencyTotal].
extension CurrencyTotalPatterns on CurrencyTotal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CurrencyTotal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CurrencyTotal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CurrencyTotal value)  $default,){
final _that = this;
switch (_that) {
case _CurrencyTotal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CurrencyTotal value)?  $default,){
final _that = this;
switch (_that) {
case _CurrencyTotal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String currency, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double monthlyTotal, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? yearlyTotal, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? lastMonthTotal,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CurrencyTotal() when $default != null:
return $default(_that.currency,_that.monthlyTotal,_that.yearlyTotal,_that.lastMonthTotal,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String currency, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double monthlyTotal, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? yearlyTotal, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? lastMonthTotal,  int count)  $default,) {final _that = this;
switch (_that) {
case _CurrencyTotal():
return $default(_that.currency,_that.monthlyTotal,_that.yearlyTotal,_that.lastMonthTotal,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String currency, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double monthlyTotal, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? yearlyTotal, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)  double? lastMonthTotal,  int count)?  $default,) {final _that = this;
switch (_that) {
case _CurrencyTotal() when $default != null:
return $default(_that.currency,_that.monthlyTotal,_that.yearlyTotal,_that.lastMonthTotal,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CurrencyTotal implements CurrencyTotal {
  const _CurrencyTotal({required this.currency, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.monthlyTotal = 0, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) this.yearlyTotal, @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) this.lastMonthTotal, this.count = 0});
  factory _CurrencyTotal.fromJson(Map<String, dynamic> json) => _$CurrencyTotalFromJson(json);

@override final  String currency;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double monthlyTotal;
/// Only sent by `GET /subscriptions/stats`.
@override@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) final  double? yearlyTotal;
@override@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) final  double? lastMonthTotal;
@override@JsonKey() final  int count;

/// Create a copy of CurrencyTotal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CurrencyTotalCopyWith<_CurrencyTotal> get copyWith => __$CurrencyTotalCopyWithImpl<_CurrencyTotal>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CurrencyTotalToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CurrencyTotal&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.monthlyTotal, monthlyTotal) || other.monthlyTotal == monthlyTotal)&&(identical(other.yearlyTotal, yearlyTotal) || other.yearlyTotal == yearlyTotal)&&(identical(other.lastMonthTotal, lastMonthTotal) || other.lastMonthTotal == lastMonthTotal)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,currency,monthlyTotal,yearlyTotal,lastMonthTotal,count);
}

@override
String toString() {
    return 'CurrencyTotal(currency: $currency, monthlyTotal: $monthlyTotal, yearlyTotal: $yearlyTotal, lastMonthTotal: $lastMonthTotal, count: $count)';
}


}

/// @nodoc
abstract mixin class _$CurrencyTotalCopyWith<$Res> implements $CurrencyTotalCopyWith<$Res> {
  factory _$CurrencyTotalCopyWith(_CurrencyTotal value, $Res Function(_CurrencyTotal) _then) = __$CurrencyTotalCopyWithImpl;
@override @useResult
$Res call({
 String currency,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double monthlyTotal,@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? yearlyTotal,@JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson) double? lastMonthTotal, int count
});




}
/// @nodoc
class __$CurrencyTotalCopyWithImpl<$Res>
    implements _$CurrencyTotalCopyWith<$Res> {
  __$CurrencyTotalCopyWithImpl(this._self, this._then);

  final _CurrencyTotal _self;
  final $Res Function(_CurrencyTotal) _then;

/// Create a copy of CurrencyTotal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currency = null,Object? monthlyTotal = null,Object? yearlyTotal = freezed,Object? lastMonthTotal = freezed,Object? count = null,}) {
  return _then(_CurrencyTotal(
currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,monthlyTotal: null == monthlyTotal ? _self.monthlyTotal : monthlyTotal // ignore: cast_nullable_to_non_nullable
as double,yearlyTotal: freezed == yearlyTotal ? _self.yearlyTotal : yearlyTotal // ignore: cast_nullable_to_non_nullable
as double?,lastMonthTotal: freezed == lastMonthTotal ? _self.lastMonthTotal : lastMonthTotal // ignore: cast_nullable_to_non_nullable
as double?,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$MonthlySpend {

 String get month;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get total; List<MonthlySpendAmount> get byCurrency;
/// Create a copy of MonthlySpend
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthlySpendCopyWith<MonthlySpend> get copyWith => _$MonthlySpendCopyWithImpl<MonthlySpend>(this as MonthlySpend, _$identity);

  /// Serializes this MonthlySpend to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MonthlySpend;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthlySpend&&(identical(other.month, _this.month) || other.month == _this.month)&&(identical(other.total, _this.total) || other.total == _this.total)&&const DeepCollectionEquality().equals(other.byCurrency, _this.byCurrency));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MonthlySpend;
  return Object.hash(runtimeType,_this.month,_this.total,const DeepCollectionEquality().hash(_this.byCurrency));
}

@override
String toString() {
  final _this = this as MonthlySpend;
  return 'MonthlySpend(month: ${_this.month}, total: ${_this.total}, byCurrency: ${_this.byCurrency})';
}


}

/// @nodoc
abstract mixin class $MonthlySpendCopyWith<$Res>  {
  factory $MonthlySpendCopyWith(MonthlySpend value, $Res Function(MonthlySpend) _then) = _$MonthlySpendCopyWithImpl;
@useResult
$Res call({
 String month,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double total, List<MonthlySpendAmount> byCurrency
});




}
/// @nodoc
class _$MonthlySpendCopyWithImpl<$Res>
    implements $MonthlySpendCopyWith<$Res> {
  _$MonthlySpendCopyWithImpl(this._self, this._then);

  final MonthlySpend _self;
  final $Res Function(MonthlySpend) _then;

/// Create a copy of MonthlySpend
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? month = null,Object? total = null,Object? byCurrency = null,}) {
  return _then(MonthlySpend(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,byCurrency: null == byCurrency ? _self.byCurrency : byCurrency // ignore: cast_nullable_to_non_nullable
as List<MonthlySpendAmount>,
  ));
}

}


/// Adds pattern-matching-related methods to [MonthlySpend].
extension MonthlySpendPatterns on MonthlySpend {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonthlySpend value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonthlySpend() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonthlySpend value)  $default,){
final _that = this;
switch (_that) {
case _MonthlySpend():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonthlySpend value)?  $default,){
final _that = this;
switch (_that) {
case _MonthlySpend() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String month, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double total,  List<MonthlySpendAmount> byCurrency)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonthlySpend() when $default != null:
return $default(_that.month,_that.total,_that.byCurrency);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String month, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double total,  List<MonthlySpendAmount> byCurrency)  $default,) {final _that = this;
switch (_that) {
case _MonthlySpend():
return $default(_that.month,_that.total,_that.byCurrency);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String month, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double total,  List<MonthlySpendAmount> byCurrency)?  $default,) {final _that = this;
switch (_that) {
case _MonthlySpend() when $default != null:
return $default(_that.month,_that.total,_that.byCurrency);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _MonthlySpend extends MonthlySpend {
  const _MonthlySpend({required this.month, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.total = 0,  List<MonthlySpendAmount> byCurrency = const <MonthlySpendAmount>[]}): _byCurrency = byCurrency,super._();
  factory _MonthlySpend.fromJson(Map<String, dynamic> json) => _$MonthlySpendFromJson(json);

@override final  String month;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double total;
 final  List<MonthlySpendAmount> _byCurrency;
@override@JsonKey() List<MonthlySpendAmount> get byCurrency {
  if (_byCurrency is EqualUnmodifiableListView) return _byCurrency;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_byCurrency);
}


/// Create a copy of MonthlySpend
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonthlySpendCopyWith<_MonthlySpend> get copyWith => __$MonthlySpendCopyWithImpl<_MonthlySpend>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MonthlySpendToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonthlySpend&&(identical(other.month, month) || other.month == month)&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other.byCurrency, _byCurrency));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,month,total,const DeepCollectionEquality().hash(_byCurrency));
}

@override
String toString() {
    return 'MonthlySpend(month: $month, total: $total, byCurrency: $byCurrency)';
}


}

/// @nodoc
abstract mixin class _$MonthlySpendCopyWith<$Res> implements $MonthlySpendCopyWith<$Res> {
  factory _$MonthlySpendCopyWith(_MonthlySpend value, $Res Function(_MonthlySpend) _then) = __$MonthlySpendCopyWithImpl;
@override @useResult
$Res call({
 String month,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double total, List<MonthlySpendAmount> byCurrency
});




}
/// @nodoc
class __$MonthlySpendCopyWithImpl<$Res>
    implements _$MonthlySpendCopyWith<$Res> {
  __$MonthlySpendCopyWithImpl(this._self, this._then);

  final _MonthlySpend _self;
  final $Res Function(_MonthlySpend) _then;

/// Create a copy of MonthlySpend
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? month = null,Object? total = null,Object? byCurrency = null,}) {
  return _then(_MonthlySpend(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,byCurrency: null == byCurrency ? _self._byCurrency : byCurrency // ignore: cast_nullable_to_non_nullable
as List<MonthlySpendAmount>,
  ));
}


}


/// @nodoc
mixin _$MonthlySpendAmount {

 String get currency;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get total;
/// Create a copy of MonthlySpendAmount
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthlySpendAmountCopyWith<MonthlySpendAmount> get copyWith => _$MonthlySpendAmountCopyWithImpl<MonthlySpendAmount>(this as MonthlySpendAmount, _$identity);

  /// Serializes this MonthlySpendAmount to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MonthlySpendAmount;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthlySpendAmount&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.total, _this.total) || other.total == _this.total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MonthlySpendAmount;
  return Object.hash(runtimeType,_this.currency,_this.total);
}

@override
String toString() {
  final _this = this as MonthlySpendAmount;
  return 'MonthlySpendAmount(currency: ${_this.currency}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $MonthlySpendAmountCopyWith<$Res>  {
  factory $MonthlySpendAmountCopyWith(MonthlySpendAmount value, $Res Function(MonthlySpendAmount) _then) = _$MonthlySpendAmountCopyWithImpl;
@useResult
$Res call({
 String currency,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double total
});




}
/// @nodoc
class _$MonthlySpendAmountCopyWithImpl<$Res>
    implements $MonthlySpendAmountCopyWith<$Res> {
  _$MonthlySpendAmountCopyWithImpl(this._self, this._then);

  final MonthlySpendAmount _self;
  final $Res Function(MonthlySpendAmount) _then;

/// Create a copy of MonthlySpendAmount
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currency = null,Object? total = null,}) {
  return _then(MonthlySpendAmount(
currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [MonthlySpendAmount].
extension MonthlySpendAmountPatterns on MonthlySpendAmount {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonthlySpendAmount value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonthlySpendAmount() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonthlySpendAmount value)  $default,){
final _that = this;
switch (_that) {
case _MonthlySpendAmount():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonthlySpendAmount value)?  $default,){
final _that = this;
switch (_that) {
case _MonthlySpendAmount() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String currency, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonthlySpendAmount() when $default != null:
return $default(_that.currency,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String currency, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double total)  $default,) {final _that = this;
switch (_that) {
case _MonthlySpendAmount():
return $default(_that.currency,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String currency, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double total)?  $default,) {final _that = this;
switch (_that) {
case _MonthlySpendAmount() when $default != null:
return $default(_that.currency,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MonthlySpendAmount implements MonthlySpendAmount {
  const _MonthlySpendAmount({required this.currency, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.total = 0});
  factory _MonthlySpendAmount.fromJson(Map<String, dynamic> json) => _$MonthlySpendAmountFromJson(json);

@override final  String currency;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double total;

/// Create a copy of MonthlySpendAmount
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonthlySpendAmountCopyWith<_MonthlySpendAmount> get copyWith => __$MonthlySpendAmountCopyWithImpl<_MonthlySpendAmount>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MonthlySpendAmountToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonthlySpendAmount&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,currency,total);
}

@override
String toString() {
    return 'MonthlySpendAmount(currency: $currency, total: $total)';
}


}

/// @nodoc
abstract mixin class _$MonthlySpendAmountCopyWith<$Res> implements $MonthlySpendAmountCopyWith<$Res> {
  factory _$MonthlySpendAmountCopyWith(_MonthlySpendAmount value, $Res Function(_MonthlySpendAmount) _then) = __$MonthlySpendAmountCopyWithImpl;
@override @useResult
$Res call({
 String currency,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double total
});




}
/// @nodoc
class __$MonthlySpendAmountCopyWithImpl<$Res>
    implements _$MonthlySpendAmountCopyWith<$Res> {
  __$MonthlySpendAmountCopyWithImpl(this._self, this._then);

  final _MonthlySpendAmount _self;
  final $Res Function(_MonthlySpendAmount) _then;

/// Create a copy of MonthlySpendAmount
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currency = null,Object? total = null,}) {
  return _then(_MonthlySpendAmount(
currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$SubscriptionRenewalForecast {

@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? get nextBilling; int get daysUntil;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get monthlyAmount;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get annualizedAmount; String? get currency;
/// Create a copy of SubscriptionRenewalForecast
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscriptionRenewalForecastCopyWith<SubscriptionRenewalForecast> get copyWith => _$SubscriptionRenewalForecastCopyWithImpl<SubscriptionRenewalForecast>(this as SubscriptionRenewalForecast, _$identity);

  /// Serializes this SubscriptionRenewalForecast to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SubscriptionRenewalForecast;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionRenewalForecast&&(identical(other.nextBilling, _this.nextBilling) || other.nextBilling == _this.nextBilling)&&(identical(other.daysUntil, _this.daysUntil) || other.daysUntil == _this.daysUntil)&&(identical(other.monthlyAmount, _this.monthlyAmount) || other.monthlyAmount == _this.monthlyAmount)&&(identical(other.annualizedAmount, _this.annualizedAmount) || other.annualizedAmount == _this.annualizedAmount)&&(identical(other.currency, _this.currency) || other.currency == _this.currency));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SubscriptionRenewalForecast;
  return Object.hash(runtimeType,_this.nextBilling,_this.daysUntil,_this.monthlyAmount,_this.annualizedAmount,_this.currency);
}

@override
String toString() {
  final _this = this as SubscriptionRenewalForecast;
  return 'SubscriptionRenewalForecast(nextBilling: ${_this.nextBilling}, daysUntil: ${_this.daysUntil}, monthlyAmount: ${_this.monthlyAmount}, annualizedAmount: ${_this.annualizedAmount}, currency: ${_this.currency})';
}


}

/// @nodoc
abstract mixin class $SubscriptionRenewalForecastCopyWith<$Res>  {
  factory $SubscriptionRenewalForecastCopyWith(SubscriptionRenewalForecast value, $Res Function(SubscriptionRenewalForecast) _then) = _$SubscriptionRenewalForecastCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? nextBilling, int daysUntil,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double monthlyAmount,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double annualizedAmount, String? currency
});




}
/// @nodoc
class _$SubscriptionRenewalForecastCopyWithImpl<$Res>
    implements $SubscriptionRenewalForecastCopyWith<$Res> {
  _$SubscriptionRenewalForecastCopyWithImpl(this._self, this._then);

  final SubscriptionRenewalForecast _self;
  final $Res Function(SubscriptionRenewalForecast) _then;

/// Create a copy of SubscriptionRenewalForecast
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nextBilling = freezed,Object? daysUntil = null,Object? monthlyAmount = null,Object? annualizedAmount = null,Object? currency = freezed,}) {
  return _then(SubscriptionRenewalForecast(
nextBilling: freezed == nextBilling ? _self.nextBilling : nextBilling // ignore: cast_nullable_to_non_nullable
as DateTime?,daysUntil: null == daysUntil ? _self.daysUntil : daysUntil // ignore: cast_nullable_to_non_nullable
as int,monthlyAmount: null == monthlyAmount ? _self.monthlyAmount : monthlyAmount // ignore: cast_nullable_to_non_nullable
as double,annualizedAmount: null == annualizedAmount ? _self.annualizedAmount : annualizedAmount // ignore: cast_nullable_to_non_nullable
as double,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SubscriptionRenewalForecast].
extension SubscriptionRenewalForecastPatterns on SubscriptionRenewalForecast {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubscriptionRenewalForecast value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubscriptionRenewalForecast() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubscriptionRenewalForecast value)  $default,){
final _that = this;
switch (_that) {
case _SubscriptionRenewalForecast():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubscriptionRenewalForecast value)?  $default,){
final _that = this;
switch (_that) {
case _SubscriptionRenewalForecast() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? nextBilling,  int daysUntil, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double monthlyAmount, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double annualizedAmount,  String? currency)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubscriptionRenewalForecast() when $default != null:
return $default(_that.nextBilling,_that.daysUntil,_that.monthlyAmount,_that.annualizedAmount,_that.currency);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? nextBilling,  int daysUntil, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double monthlyAmount, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double annualizedAmount,  String? currency)  $default,) {final _that = this;
switch (_that) {
case _SubscriptionRenewalForecast():
return $default(_that.nextBilling,_that.daysUntil,_that.monthlyAmount,_that.annualizedAmount,_that.currency);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? nextBilling,  int daysUntil, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double monthlyAmount, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double annualizedAmount,  String? currency)?  $default,) {final _that = this;
switch (_that) {
case _SubscriptionRenewalForecast() when $default != null:
return $default(_that.nextBilling,_that.daysUntil,_that.monthlyAmount,_that.annualizedAmount,_that.currency);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubscriptionRenewalForecast implements SubscriptionRenewalForecast {
  const _SubscriptionRenewalForecast({@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) this.nextBilling, this.daysUntil = 0, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.monthlyAmount = 0, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.annualizedAmount = 0, this.currency});
  factory _SubscriptionRenewalForecast.fromJson(Map<String, dynamic> json) => _$SubscriptionRenewalForecastFromJson(json);

@override@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) final  DateTime? nextBilling;
@override@JsonKey() final  int daysUntil;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double monthlyAmount;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double annualizedAmount;
@override final  String? currency;

/// Create a copy of SubscriptionRenewalForecast
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubscriptionRenewalForecastCopyWith<_SubscriptionRenewalForecast> get copyWith => __$SubscriptionRenewalForecastCopyWithImpl<_SubscriptionRenewalForecast>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubscriptionRenewalForecastToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubscriptionRenewalForecast&&(identical(other.nextBilling, nextBilling) || other.nextBilling == nextBilling)&&(identical(other.daysUntil, daysUntil) || other.daysUntil == daysUntil)&&(identical(other.monthlyAmount, monthlyAmount) || other.monthlyAmount == monthlyAmount)&&(identical(other.annualizedAmount, annualizedAmount) || other.annualizedAmount == annualizedAmount)&&(identical(other.currency, currency) || other.currency == currency));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,nextBilling,daysUntil,monthlyAmount,annualizedAmount,currency);
}

@override
String toString() {
    return 'SubscriptionRenewalForecast(nextBilling: $nextBilling, daysUntil: $daysUntil, monthlyAmount: $monthlyAmount, annualizedAmount: $annualizedAmount, currency: $currency)';
}


}

/// @nodoc
abstract mixin class _$SubscriptionRenewalForecastCopyWith<$Res> implements $SubscriptionRenewalForecastCopyWith<$Res> {
  factory _$SubscriptionRenewalForecastCopyWith(_SubscriptionRenewalForecast value, $Res Function(_SubscriptionRenewalForecast) _then) = __$SubscriptionRenewalForecastCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? nextBilling, int daysUntil,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double monthlyAmount,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double annualizedAmount, String? currency
});




}
/// @nodoc
class __$SubscriptionRenewalForecastCopyWithImpl<$Res>
    implements _$SubscriptionRenewalForecastCopyWith<$Res> {
  __$SubscriptionRenewalForecastCopyWithImpl(this._self, this._then);

  final _SubscriptionRenewalForecast _self;
  final $Res Function(_SubscriptionRenewalForecast) _then;

/// Create a copy of SubscriptionRenewalForecast
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nextBilling = freezed,Object? daysUntil = null,Object? monthlyAmount = null,Object? annualizedAmount = null,Object? currency = freezed,}) {
  return _then(_SubscriptionRenewalForecast(
nextBilling: freezed == nextBilling ? _self.nextBilling : nextBilling // ignore: cast_nullable_to_non_nullable
as DateTime?,daysUntil: null == daysUntil ? _self.daysUntil : daysUntil // ignore: cast_nullable_to_non_nullable
as int,monthlyAmount: null == monthlyAmount ? _self.monthlyAmount : monthlyAmount // ignore: cast_nullable_to_non_nullable
as double,annualizedAmount: null == annualizedAmount ? _self.annualizedAmount : annualizedAmount // ignore: cast_nullable_to_non_nullable
as double,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SubscriptionPriceEventOut {

 String get id;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get amount; String get currency; String get billingCycle; int? get customDays;@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? get createdAt;
/// Create a copy of SubscriptionPriceEventOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscriptionPriceEventOutCopyWith<SubscriptionPriceEventOut> get copyWith => _$SubscriptionPriceEventOutCopyWithImpl<SubscriptionPriceEventOut>(this as SubscriptionPriceEventOut, _$identity);

  /// Serializes this SubscriptionPriceEventOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SubscriptionPriceEventOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionPriceEventOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.billingCycle, _this.billingCycle) || other.billingCycle == _this.billingCycle)&&(identical(other.customDays, _this.customDays) || other.customDays == _this.customDays)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SubscriptionPriceEventOut;
  return Object.hash(runtimeType,_this.id,_this.amount,_this.currency,_this.billingCycle,_this.customDays,_this.createdAt);
}

@override
String toString() {
  final _this = this as SubscriptionPriceEventOut;
  return 'SubscriptionPriceEventOut(id: ${_this.id}, amount: ${_this.amount}, currency: ${_this.currency}, billingCycle: ${_this.billingCycle}, customDays: ${_this.customDays}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $SubscriptionPriceEventOutCopyWith<$Res>  {
  factory $SubscriptionPriceEventOutCopyWith(SubscriptionPriceEventOut value, $Res Function(SubscriptionPriceEventOut) _then) = _$SubscriptionPriceEventOutCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double amount, String currency, String billingCycle, int? customDays,@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? createdAt
});




}
/// @nodoc
class _$SubscriptionPriceEventOutCopyWithImpl<$Res>
    implements $SubscriptionPriceEventOutCopyWith<$Res> {
  _$SubscriptionPriceEventOutCopyWithImpl(this._self, this._then);

  final SubscriptionPriceEventOut _self;
  final $Res Function(SubscriptionPriceEventOut) _then;

/// Create a copy of SubscriptionPriceEventOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? amount = null,Object? currency = null,Object? billingCycle = null,Object? customDays = freezed,Object? createdAt = freezed,}) {
  return _then(SubscriptionPriceEventOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,billingCycle: null == billingCycle ? _self.billingCycle : billingCycle // ignore: cast_nullable_to_non_nullable
as String,customDays: freezed == customDays ? _self.customDays : customDays // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [SubscriptionPriceEventOut].
extension SubscriptionPriceEventOutPatterns on SubscriptionPriceEventOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubscriptionPriceEventOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubscriptionPriceEventOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubscriptionPriceEventOut value)  $default,){
final _that = this;
switch (_that) {
case _SubscriptionPriceEventOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubscriptionPriceEventOut value)?  $default,){
final _that = this;
switch (_that) {
case _SubscriptionPriceEventOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double amount,  String currency,  String billingCycle,  int? customDays, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubscriptionPriceEventOut() when $default != null:
return $default(_that.id,_that.amount,_that.currency,_that.billingCycle,_that.customDays,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double amount,  String currency,  String billingCycle,  int? customDays, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _SubscriptionPriceEventOut():
return $default(_that.id,_that.amount,_that.currency,_that.billingCycle,_that.customDays,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double amount,  String currency,  String billingCycle,  int? customDays, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _SubscriptionPriceEventOut() when $default != null:
return $default(_that.id,_that.amount,_that.currency,_that.billingCycle,_that.customDays,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubscriptionPriceEventOut implements SubscriptionPriceEventOut {
  const _SubscriptionPriceEventOut({required this.id, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.amount = 0, this.currency = 'USD', this.billingCycle = 'monthly', this.customDays, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) this.createdAt});
  factory _SubscriptionPriceEventOut.fromJson(Map<String, dynamic> json) => _$SubscriptionPriceEventOutFromJson(json);

@override final  String id;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double amount;
@override@JsonKey() final  String currency;
@override@JsonKey() final  String billingCycle;
@override final  int? customDays;
@override@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) final  DateTime? createdAt;

/// Create a copy of SubscriptionPriceEventOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubscriptionPriceEventOutCopyWith<_SubscriptionPriceEventOut> get copyWith => __$SubscriptionPriceEventOutCopyWithImpl<_SubscriptionPriceEventOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubscriptionPriceEventOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubscriptionPriceEventOut&&(identical(other.id, id) || other.id == id)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.billingCycle, billingCycle) || other.billingCycle == billingCycle)&&(identical(other.customDays, customDays) || other.customDays == customDays)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,amount,currency,billingCycle,customDays,createdAt);
}

@override
String toString() {
    return 'SubscriptionPriceEventOut(id: $id, amount: $amount, currency: $currency, billingCycle: $billingCycle, customDays: $customDays, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$SubscriptionPriceEventOutCopyWith<$Res> implements $SubscriptionPriceEventOutCopyWith<$Res> {
  factory _$SubscriptionPriceEventOutCopyWith(_SubscriptionPriceEventOut value, $Res Function(_SubscriptionPriceEventOut) _then) = __$SubscriptionPriceEventOutCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double amount, String currency, String billingCycle, int? customDays,@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? createdAt
});




}
/// @nodoc
class __$SubscriptionPriceEventOutCopyWithImpl<$Res>
    implements _$SubscriptionPriceEventOutCopyWith<$Res> {
  __$SubscriptionPriceEventOutCopyWithImpl(this._self, this._then);

  final _SubscriptionPriceEventOut _self;
  final $Res Function(_SubscriptionPriceEventOut) _then;

/// Create a copy of SubscriptionPriceEventOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? amount = null,Object? currency = null,Object? billingCycle = null,Object? customDays = freezed,Object? createdAt = freezed,}) {
  return _then(_SubscriptionPriceEventOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,billingCycle: null == billingCycle ? _self.billingCycle : billingCycle // ignore: cast_nullable_to_non_nullable
as String,customDays: freezed == customDays ? _self.customDays : customDays // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$SubscriptionActivityEventOut {

 String get id; String get eventType; String get message;@JsonKey(fromJson: _activityMetadataFromJson, toJson: _activityMetadataToJson) Map<String, dynamic> get metadata;@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? get createdAt;
/// Create a copy of SubscriptionActivityEventOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscriptionActivityEventOutCopyWith<SubscriptionActivityEventOut> get copyWith => _$SubscriptionActivityEventOutCopyWithImpl<SubscriptionActivityEventOut>(this as SubscriptionActivityEventOut, _$identity);

  /// Serializes this SubscriptionActivityEventOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SubscriptionActivityEventOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionActivityEventOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.eventType, _this.eventType) || other.eventType == _this.eventType)&&(identical(other.message, _this.message) || other.message == _this.message)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SubscriptionActivityEventOut;
  return Object.hash(runtimeType,_this.id,_this.eventType,_this.message,const DeepCollectionEquality().hash(_this.metadata),_this.createdAt);
}

@override
String toString() {
  final _this = this as SubscriptionActivityEventOut;
  return 'SubscriptionActivityEventOut(id: ${_this.id}, eventType: ${_this.eventType}, message: ${_this.message}, metadata: ${_this.metadata}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $SubscriptionActivityEventOutCopyWith<$Res>  {
  factory $SubscriptionActivityEventOutCopyWith(SubscriptionActivityEventOut value, $Res Function(SubscriptionActivityEventOut) _then) = _$SubscriptionActivityEventOutCopyWithImpl;
@useResult
$Res call({
 String id, String eventType, String message,@JsonKey(fromJson: _activityMetadataFromJson, toJson: _activityMetadataToJson) Map<String, dynamic> metadata,@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? createdAt
});




}
/// @nodoc
class _$SubscriptionActivityEventOutCopyWithImpl<$Res>
    implements $SubscriptionActivityEventOutCopyWith<$Res> {
  _$SubscriptionActivityEventOutCopyWithImpl(this._self, this._then);

  final SubscriptionActivityEventOut _self;
  final $Res Function(SubscriptionActivityEventOut) _then;

/// Create a copy of SubscriptionActivityEventOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? eventType = null,Object? message = null,Object? metadata = null,Object? createdAt = freezed,}) {
  return _then(SubscriptionActivityEventOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,eventType: null == eventType ? _self.eventType : eventType // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [SubscriptionActivityEventOut].
extension SubscriptionActivityEventOutPatterns on SubscriptionActivityEventOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubscriptionActivityEventOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubscriptionActivityEventOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubscriptionActivityEventOut value)  $default,){
final _that = this;
switch (_that) {
case _SubscriptionActivityEventOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubscriptionActivityEventOut value)?  $default,){
final _that = this;
switch (_that) {
case _SubscriptionActivityEventOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String eventType,  String message, @JsonKey(fromJson: _activityMetadataFromJson, toJson: _activityMetadataToJson)  Map<String, dynamic> metadata, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubscriptionActivityEventOut() when $default != null:
return $default(_that.id,_that.eventType,_that.message,_that.metadata,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String eventType,  String message, @JsonKey(fromJson: _activityMetadataFromJson, toJson: _activityMetadataToJson)  Map<String, dynamic> metadata, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _SubscriptionActivityEventOut():
return $default(_that.id,_that.eventType,_that.message,_that.metadata,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String eventType,  String message, @JsonKey(fromJson: _activityMetadataFromJson, toJson: _activityMetadataToJson)  Map<String, dynamic> metadata, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _SubscriptionActivityEventOut() when $default != null:
return $default(_that.id,_that.eventType,_that.message,_that.metadata,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubscriptionActivityEventOut implements SubscriptionActivityEventOut {
  const _SubscriptionActivityEventOut({required this.id, required this.eventType, this.message = '', @JsonKey(fromJson: _activityMetadataFromJson, toJson: _activityMetadataToJson)  Map<String, dynamic> metadata = const <String, dynamic>{}, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) this.createdAt}): _metadata = metadata;
  factory _SubscriptionActivityEventOut.fromJson(Map<String, dynamic> json) => _$SubscriptionActivityEventOutFromJson(json);

@override final  String id;
@override final  String eventType;
@override@JsonKey() final  String message;
 final  Map<String, dynamic> _metadata;
@override@JsonKey(fromJson: _activityMetadataFromJson, toJson: _activityMetadataToJson) Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}

@override@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) final  DateTime? createdAt;

/// Create a copy of SubscriptionActivityEventOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubscriptionActivityEventOutCopyWith<_SubscriptionActivityEventOut> get copyWith => __$SubscriptionActivityEventOutCopyWithImpl<_SubscriptionActivityEventOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubscriptionActivityEventOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubscriptionActivityEventOut&&(identical(other.id, id) || other.id == id)&&(identical(other.eventType, eventType) || other.eventType == eventType)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.metadata, _metadata)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,eventType,message,const DeepCollectionEquality().hash(_metadata),createdAt);
}

@override
String toString() {
    return 'SubscriptionActivityEventOut(id: $id, eventType: $eventType, message: $message, metadata: $metadata, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$SubscriptionActivityEventOutCopyWith<$Res> implements $SubscriptionActivityEventOutCopyWith<$Res> {
  factory _$SubscriptionActivityEventOutCopyWith(_SubscriptionActivityEventOut value, $Res Function(_SubscriptionActivityEventOut) _then) = __$SubscriptionActivityEventOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String eventType, String message,@JsonKey(fromJson: _activityMetadataFromJson, toJson: _activityMetadataToJson) Map<String, dynamic> metadata,@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? createdAt
});




}
/// @nodoc
class __$SubscriptionActivityEventOutCopyWithImpl<$Res>
    implements _$SubscriptionActivityEventOutCopyWith<$Res> {
  __$SubscriptionActivityEventOutCopyWithImpl(this._self, this._then);

  final _SubscriptionActivityEventOut _self;
  final $Res Function(_SubscriptionActivityEventOut) _then;

/// Create a copy of SubscriptionActivityEventOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? eventType = null,Object? message = null,Object? metadata = null,Object? createdAt = freezed,}) {
  return _then(_SubscriptionActivityEventOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,eventType: null == eventType ? _self.eventType : eventType // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$SubscriptionDetailInsights {

 SubscriptionRenewalForecast get renewalForecast;@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? get cancelReminder; String get paymentHealth; SubscriptionDocumentsSummary get documents; List<SubscriptionPriceEventOut> get priceHistory; List<SubscriptionActivityEventOut> get activity;
/// Create a copy of SubscriptionDetailInsights
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscriptionDetailInsightsCopyWith<SubscriptionDetailInsights> get copyWith => _$SubscriptionDetailInsightsCopyWithImpl<SubscriptionDetailInsights>(this as SubscriptionDetailInsights, _$identity);

  /// Serializes this SubscriptionDetailInsights to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SubscriptionDetailInsights;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionDetailInsights&&(identical(other.renewalForecast, _this.renewalForecast) || other.renewalForecast == _this.renewalForecast)&&(identical(other.cancelReminder, _this.cancelReminder) || other.cancelReminder == _this.cancelReminder)&&(identical(other.paymentHealth, _this.paymentHealth) || other.paymentHealth == _this.paymentHealth)&&(identical(other.documents, _this.documents) || other.documents == _this.documents)&&const DeepCollectionEquality().equals(other.priceHistory, _this.priceHistory)&&const DeepCollectionEquality().equals(other.activity, _this.activity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SubscriptionDetailInsights;
  return Object.hash(runtimeType,_this.renewalForecast,_this.cancelReminder,_this.paymentHealth,_this.documents,const DeepCollectionEquality().hash(_this.priceHistory),const DeepCollectionEquality().hash(_this.activity));
}

@override
String toString() {
  final _this = this as SubscriptionDetailInsights;
  return 'SubscriptionDetailInsights(renewalForecast: ${_this.renewalForecast}, cancelReminder: ${_this.cancelReminder}, paymentHealth: ${_this.paymentHealth}, documents: ${_this.documents}, priceHistory: ${_this.priceHistory}, activity: ${_this.activity})';
}


}

/// @nodoc
abstract mixin class $SubscriptionDetailInsightsCopyWith<$Res>  {
  factory $SubscriptionDetailInsightsCopyWith(SubscriptionDetailInsights value, $Res Function(SubscriptionDetailInsights) _then) = _$SubscriptionDetailInsightsCopyWithImpl;
@useResult
$Res call({
 SubscriptionRenewalForecast renewalForecast,@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? cancelReminder, String paymentHealth, SubscriptionDocumentsSummary documents, List<SubscriptionPriceEventOut> priceHistory, List<SubscriptionActivityEventOut> activity
});


$SubscriptionRenewalForecastCopyWith<$Res> get renewalForecast;$SubscriptionDocumentsSummaryCopyWith<$Res> get documents;

}
/// @nodoc
class _$SubscriptionDetailInsightsCopyWithImpl<$Res>
    implements $SubscriptionDetailInsightsCopyWith<$Res> {
  _$SubscriptionDetailInsightsCopyWithImpl(this._self, this._then);

  final SubscriptionDetailInsights _self;
  final $Res Function(SubscriptionDetailInsights) _then;

/// Create a copy of SubscriptionDetailInsights
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? renewalForecast = null,Object? cancelReminder = freezed,Object? paymentHealth = null,Object? documents = null,Object? priceHistory = null,Object? activity = null,}) {
  return _then(SubscriptionDetailInsights(
renewalForecast: null == renewalForecast ? _self.renewalForecast : renewalForecast // ignore: cast_nullable_to_non_nullable
as SubscriptionRenewalForecast,cancelReminder: freezed == cancelReminder ? _self.cancelReminder : cancelReminder // ignore: cast_nullable_to_non_nullable
as DateTime?,paymentHealth: null == paymentHealth ? _self.paymentHealth : paymentHealth // ignore: cast_nullable_to_non_nullable
as String,documents: null == documents ? _self.documents : documents // ignore: cast_nullable_to_non_nullable
as SubscriptionDocumentsSummary,priceHistory: null == priceHistory ? _self.priceHistory : priceHistory // ignore: cast_nullable_to_non_nullable
as List<SubscriptionPriceEventOut>,activity: null == activity ? _self.activity : activity // ignore: cast_nullable_to_non_nullable
as List<SubscriptionActivityEventOut>,
  ));
}
/// Create a copy of SubscriptionDetailInsights
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SubscriptionRenewalForecastCopyWith<$Res> get renewalForecast {
  
  return $SubscriptionRenewalForecastCopyWith<$Res>(_self.renewalForecast, (value) {
    return _then(_self.copyWith(renewalForecast: value));
  });
}/// Create a copy of SubscriptionDetailInsights
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SubscriptionDocumentsSummaryCopyWith<$Res> get documents {
  
  return $SubscriptionDocumentsSummaryCopyWith<$Res>(_self.documents, (value) {
    return _then(_self.copyWith(documents: value));
  });
}
}


/// Adds pattern-matching-related methods to [SubscriptionDetailInsights].
extension SubscriptionDetailInsightsPatterns on SubscriptionDetailInsights {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubscriptionDetailInsights value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubscriptionDetailInsights() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubscriptionDetailInsights value)  $default,){
final _that = this;
switch (_that) {
case _SubscriptionDetailInsights():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubscriptionDetailInsights value)?  $default,){
final _that = this;
switch (_that) {
case _SubscriptionDetailInsights() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SubscriptionRenewalForecast renewalForecast, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? cancelReminder,  String paymentHealth,  SubscriptionDocumentsSummary documents,  List<SubscriptionPriceEventOut> priceHistory,  List<SubscriptionActivityEventOut> activity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubscriptionDetailInsights() when $default != null:
return $default(_that.renewalForecast,_that.cancelReminder,_that.paymentHealth,_that.documents,_that.priceHistory,_that.activity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SubscriptionRenewalForecast renewalForecast, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? cancelReminder,  String paymentHealth,  SubscriptionDocumentsSummary documents,  List<SubscriptionPriceEventOut> priceHistory,  List<SubscriptionActivityEventOut> activity)  $default,) {final _that = this;
switch (_that) {
case _SubscriptionDetailInsights():
return $default(_that.renewalForecast,_that.cancelReminder,_that.paymentHealth,_that.documents,_that.priceHistory,_that.activity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SubscriptionRenewalForecast renewalForecast, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? cancelReminder,  String paymentHealth,  SubscriptionDocumentsSummary documents,  List<SubscriptionPriceEventOut> priceHistory,  List<SubscriptionActivityEventOut> activity)?  $default,) {final _that = this;
switch (_that) {
case _SubscriptionDetailInsights() when $default != null:
return $default(_that.renewalForecast,_that.cancelReminder,_that.paymentHealth,_that.documents,_that.priceHistory,_that.activity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubscriptionDetailInsights implements SubscriptionDetailInsights {
  const _SubscriptionDetailInsights({this.renewalForecast = const SubscriptionRenewalForecast(), @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) this.cancelReminder, this.paymentHealth = '', this.documents = const SubscriptionDocumentsSummary(),  List<SubscriptionPriceEventOut> priceHistory = const <SubscriptionPriceEventOut>[],  List<SubscriptionActivityEventOut> activity = const <SubscriptionActivityEventOut>[]}): _priceHistory = priceHistory,_activity = activity;
  factory _SubscriptionDetailInsights.fromJson(Map<String, dynamic> json) => _$SubscriptionDetailInsightsFromJson(json);

@override@JsonKey() final  SubscriptionRenewalForecast renewalForecast;
@override@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) final  DateTime? cancelReminder;
@override@JsonKey() final  String paymentHealth;
@override@JsonKey() final  SubscriptionDocumentsSummary documents;
 final  List<SubscriptionPriceEventOut> _priceHistory;
@override@JsonKey() List<SubscriptionPriceEventOut> get priceHistory {
  if (_priceHistory is EqualUnmodifiableListView) return _priceHistory;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_priceHistory);
}

 final  List<SubscriptionActivityEventOut> _activity;
@override@JsonKey() List<SubscriptionActivityEventOut> get activity {
  if (_activity is EqualUnmodifiableListView) return _activity;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_activity);
}


/// Create a copy of SubscriptionDetailInsights
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubscriptionDetailInsightsCopyWith<_SubscriptionDetailInsights> get copyWith => __$SubscriptionDetailInsightsCopyWithImpl<_SubscriptionDetailInsights>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubscriptionDetailInsightsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubscriptionDetailInsights&&(identical(other.renewalForecast, renewalForecast) || other.renewalForecast == renewalForecast)&&(identical(other.cancelReminder, cancelReminder) || other.cancelReminder == cancelReminder)&&(identical(other.paymentHealth, paymentHealth) || other.paymentHealth == paymentHealth)&&(identical(other.documents, documents) || other.documents == documents)&&const DeepCollectionEquality().equals(other.priceHistory, _priceHistory)&&const DeepCollectionEquality().equals(other.activity, _activity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,renewalForecast,cancelReminder,paymentHealth,documents,const DeepCollectionEquality().hash(_priceHistory),const DeepCollectionEquality().hash(_activity));
}

@override
String toString() {
    return 'SubscriptionDetailInsights(renewalForecast: $renewalForecast, cancelReminder: $cancelReminder, paymentHealth: $paymentHealth, documents: $documents, priceHistory: $priceHistory, activity: $activity)';
}


}

/// @nodoc
abstract mixin class _$SubscriptionDetailInsightsCopyWith<$Res> implements $SubscriptionDetailInsightsCopyWith<$Res> {
  factory _$SubscriptionDetailInsightsCopyWith(_SubscriptionDetailInsights value, $Res Function(_SubscriptionDetailInsights) _then) = __$SubscriptionDetailInsightsCopyWithImpl;
@override @useResult
$Res call({
 SubscriptionRenewalForecast renewalForecast,@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? cancelReminder, String paymentHealth, SubscriptionDocumentsSummary documents, List<SubscriptionPriceEventOut> priceHistory, List<SubscriptionActivityEventOut> activity
});


@override $SubscriptionRenewalForecastCopyWith<$Res> get renewalForecast;@override $SubscriptionDocumentsSummaryCopyWith<$Res> get documents;

}
/// @nodoc
class __$SubscriptionDetailInsightsCopyWithImpl<$Res>
    implements _$SubscriptionDetailInsightsCopyWith<$Res> {
  __$SubscriptionDetailInsightsCopyWithImpl(this._self, this._then);

  final _SubscriptionDetailInsights _self;
  final $Res Function(_SubscriptionDetailInsights) _then;

/// Create a copy of SubscriptionDetailInsights
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? renewalForecast = null,Object? cancelReminder = freezed,Object? paymentHealth = null,Object? documents = null,Object? priceHistory = null,Object? activity = null,}) {
  return _then(_SubscriptionDetailInsights(
renewalForecast: null == renewalForecast ? _self.renewalForecast : renewalForecast // ignore: cast_nullable_to_non_nullable
as SubscriptionRenewalForecast,cancelReminder: freezed == cancelReminder ? _self.cancelReminder : cancelReminder // ignore: cast_nullable_to_non_nullable
as DateTime?,paymentHealth: null == paymentHealth ? _self.paymentHealth : paymentHealth // ignore: cast_nullable_to_non_nullable
as String,documents: null == documents ? _self.documents : documents // ignore: cast_nullable_to_non_nullable
as SubscriptionDocumentsSummary,priceHistory: null == priceHistory ? _self._priceHistory : priceHistory // ignore: cast_nullable_to_non_nullable
as List<SubscriptionPriceEventOut>,activity: null == activity ? _self._activity : activity // ignore: cast_nullable_to_non_nullable
as List<SubscriptionActivityEventOut>,
  ));
}

/// Create a copy of SubscriptionDetailInsights
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SubscriptionRenewalForecastCopyWith<$Res> get renewalForecast {
  
  return $SubscriptionRenewalForecastCopyWith<$Res>(_self.renewalForecast, (value) {
    return _then(_self.copyWith(renewalForecast: value));
  });
}/// Create a copy of SubscriptionDetailInsights
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SubscriptionDocumentsSummaryCopyWith<$Res> get documents {
  
  return $SubscriptionDocumentsSummaryCopyWith<$Res>(_self.documents, (value) {
    return _then(_self.copyWith(documents: value));
  });
}
}


/// @nodoc
mixin _$SubscriptionDocumentOut {

 String get id; String get title; String get documentType; String? get url;@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? get documentDate; String get notes;
/// Create a copy of SubscriptionDocumentOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscriptionDocumentOutCopyWith<SubscriptionDocumentOut> get copyWith => _$SubscriptionDocumentOutCopyWithImpl<SubscriptionDocumentOut>(this as SubscriptionDocumentOut, _$identity);

  /// Serializes this SubscriptionDocumentOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SubscriptionDocumentOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionDocumentOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.documentType, _this.documentType) || other.documentType == _this.documentType)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.documentDate, _this.documentDate) || other.documentDate == _this.documentDate)&&(identical(other.notes, _this.notes) || other.notes == _this.notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SubscriptionDocumentOut;
  return Object.hash(runtimeType,_this.id,_this.title,_this.documentType,_this.url,_this.documentDate,_this.notes);
}

@override
String toString() {
  final _this = this as SubscriptionDocumentOut;
  return 'SubscriptionDocumentOut(id: ${_this.id}, title: ${_this.title}, documentType: ${_this.documentType}, url: ${_this.url}, documentDate: ${_this.documentDate}, notes: ${_this.notes})';
}


}

/// @nodoc
abstract mixin class $SubscriptionDocumentOutCopyWith<$Res>  {
  factory $SubscriptionDocumentOutCopyWith(SubscriptionDocumentOut value, $Res Function(SubscriptionDocumentOut) _then) = _$SubscriptionDocumentOutCopyWithImpl;
@useResult
$Res call({
 String id, String title, String documentType, String? url,@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? documentDate, String notes
});




}
/// @nodoc
class _$SubscriptionDocumentOutCopyWithImpl<$Res>
    implements $SubscriptionDocumentOutCopyWith<$Res> {
  _$SubscriptionDocumentOutCopyWithImpl(this._self, this._then);

  final SubscriptionDocumentOut _self;
  final $Res Function(SubscriptionDocumentOut) _then;

/// Create a copy of SubscriptionDocumentOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? documentType = null,Object? url = freezed,Object? documentDate = freezed,Object? notes = null,}) {
  return _then(SubscriptionDocumentOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,documentType: null == documentType ? _self.documentType : documentType // ignore: cast_nullable_to_non_nullable
as String,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,documentDate: freezed == documentDate ? _self.documentDate : documentDate // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SubscriptionDocumentOut].
extension SubscriptionDocumentOutPatterns on SubscriptionDocumentOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubscriptionDocumentOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubscriptionDocumentOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubscriptionDocumentOut value)  $default,){
final _that = this;
switch (_that) {
case _SubscriptionDocumentOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubscriptionDocumentOut value)?  $default,){
final _that = this;
switch (_that) {
case _SubscriptionDocumentOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String documentType,  String? url, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? documentDate,  String notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubscriptionDocumentOut() when $default != null:
return $default(_that.id,_that.title,_that.documentType,_that.url,_that.documentDate,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String documentType,  String? url, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? documentDate,  String notes)  $default,) {final _that = this;
switch (_that) {
case _SubscriptionDocumentOut():
return $default(_that.id,_that.title,_that.documentType,_that.url,_that.documentDate,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String documentType,  String? url, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? documentDate,  String notes)?  $default,) {final _that = this;
switch (_that) {
case _SubscriptionDocumentOut() when $default != null:
return $default(_that.id,_that.title,_that.documentType,_that.url,_that.documentDate,_that.notes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubscriptionDocumentOut implements SubscriptionDocumentOut {
  const _SubscriptionDocumentOut({required this.id, required this.title, this.documentType = 'document', this.url, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) this.documentDate, this.notes = ''});
  factory _SubscriptionDocumentOut.fromJson(Map<String, dynamic> json) => _$SubscriptionDocumentOutFromJson(json);

@override final  String id;
@override final  String title;
@override@JsonKey() final  String documentType;
@override final  String? url;
@override@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) final  DateTime? documentDate;
@override@JsonKey() final  String notes;

/// Create a copy of SubscriptionDocumentOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubscriptionDocumentOutCopyWith<_SubscriptionDocumentOut> get copyWith => __$SubscriptionDocumentOutCopyWithImpl<_SubscriptionDocumentOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubscriptionDocumentOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubscriptionDocumentOut&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.documentType, documentType) || other.documentType == documentType)&&(identical(other.url, url) || other.url == url)&&(identical(other.documentDate, documentDate) || other.documentDate == documentDate)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,documentType,url,documentDate,notes);
}

@override
String toString() {
    return 'SubscriptionDocumentOut(id: $id, title: $title, documentType: $documentType, url: $url, documentDate: $documentDate, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$SubscriptionDocumentOutCopyWith<$Res> implements $SubscriptionDocumentOutCopyWith<$Res> {
  factory _$SubscriptionDocumentOutCopyWith(_SubscriptionDocumentOut value, $Res Function(_SubscriptionDocumentOut) _then) = __$SubscriptionDocumentOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String documentType, String? url,@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? documentDate, String notes
});




}
/// @nodoc
class __$SubscriptionDocumentOutCopyWithImpl<$Res>
    implements _$SubscriptionDocumentOutCopyWith<$Res> {
  __$SubscriptionDocumentOutCopyWithImpl(this._self, this._then);

  final _SubscriptionDocumentOut _self;
  final $Res Function(_SubscriptionDocumentOut) _then;

/// Create a copy of SubscriptionDocumentOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? documentType = null,Object? url = freezed,Object? documentDate = freezed,Object? notes = null,}) {
  return _then(_SubscriptionDocumentOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,documentType: null == documentType ? _self.documentType : documentType // ignore: cast_nullable_to_non_nullable
as String,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,documentDate: freezed == documentDate ? _self.documentDate : documentDate // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SubscriptionDocumentCreate {

 String get title; String get documentType; String? get url;@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? get documentDate; String get notes;
/// Create a copy of SubscriptionDocumentCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscriptionDocumentCreateCopyWith<SubscriptionDocumentCreate> get copyWith => _$SubscriptionDocumentCreateCopyWithImpl<SubscriptionDocumentCreate>(this as SubscriptionDocumentCreate, _$identity);

  /// Serializes this SubscriptionDocumentCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SubscriptionDocumentCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionDocumentCreate&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.documentType, _this.documentType) || other.documentType == _this.documentType)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.documentDate, _this.documentDate) || other.documentDate == _this.documentDate)&&(identical(other.notes, _this.notes) || other.notes == _this.notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SubscriptionDocumentCreate;
  return Object.hash(runtimeType,_this.title,_this.documentType,_this.url,_this.documentDate,_this.notes);
}

@override
String toString() {
  final _this = this as SubscriptionDocumentCreate;
  return 'SubscriptionDocumentCreate(title: ${_this.title}, documentType: ${_this.documentType}, url: ${_this.url}, documentDate: ${_this.documentDate}, notes: ${_this.notes})';
}


}

/// @nodoc
abstract mixin class $SubscriptionDocumentCreateCopyWith<$Res>  {
  factory $SubscriptionDocumentCreateCopyWith(SubscriptionDocumentCreate value, $Res Function(SubscriptionDocumentCreate) _then) = _$SubscriptionDocumentCreateCopyWithImpl;
@useResult
$Res call({
 String title, String documentType, String? url,@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? documentDate, String notes
});




}
/// @nodoc
class _$SubscriptionDocumentCreateCopyWithImpl<$Res>
    implements $SubscriptionDocumentCreateCopyWith<$Res> {
  _$SubscriptionDocumentCreateCopyWithImpl(this._self, this._then);

  final SubscriptionDocumentCreate _self;
  final $Res Function(SubscriptionDocumentCreate) _then;

/// Create a copy of SubscriptionDocumentCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? documentType = null,Object? url = freezed,Object? documentDate = freezed,Object? notes = null,}) {
  return _then(SubscriptionDocumentCreate(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,documentType: null == documentType ? _self.documentType : documentType // ignore: cast_nullable_to_non_nullable
as String,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,documentDate: freezed == documentDate ? _self.documentDate : documentDate // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SubscriptionDocumentCreate].
extension SubscriptionDocumentCreatePatterns on SubscriptionDocumentCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubscriptionDocumentCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubscriptionDocumentCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubscriptionDocumentCreate value)  $default,){
final _that = this;
switch (_that) {
case _SubscriptionDocumentCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubscriptionDocumentCreate value)?  $default,){
final _that = this;
switch (_that) {
case _SubscriptionDocumentCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String documentType,  String? url, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? documentDate,  String notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubscriptionDocumentCreate() when $default != null:
return $default(_that.title,_that.documentType,_that.url,_that.documentDate,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String documentType,  String? url, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? documentDate,  String notes)  $default,) {final _that = this;
switch (_that) {
case _SubscriptionDocumentCreate():
return $default(_that.title,_that.documentType,_that.url,_that.documentDate,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String documentType,  String? url, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? documentDate,  String notes)?  $default,) {final _that = this;
switch (_that) {
case _SubscriptionDocumentCreate() when $default != null:
return $default(_that.title,_that.documentType,_that.url,_that.documentDate,_that.notes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubscriptionDocumentCreate implements SubscriptionDocumentCreate {
  const _SubscriptionDocumentCreate({required this.title, this.documentType = 'document', this.url, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) this.documentDate, this.notes = ''});
  factory _SubscriptionDocumentCreate.fromJson(Map<String, dynamic> json) => _$SubscriptionDocumentCreateFromJson(json);

@override final  String title;
@override@JsonKey() final  String documentType;
@override final  String? url;
@override@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) final  DateTime? documentDate;
@override@JsonKey() final  String notes;

/// Create a copy of SubscriptionDocumentCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubscriptionDocumentCreateCopyWith<_SubscriptionDocumentCreate> get copyWith => __$SubscriptionDocumentCreateCopyWithImpl<_SubscriptionDocumentCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubscriptionDocumentCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubscriptionDocumentCreate&&(identical(other.title, title) || other.title == title)&&(identical(other.documentType, documentType) || other.documentType == documentType)&&(identical(other.url, url) || other.url == url)&&(identical(other.documentDate, documentDate) || other.documentDate == documentDate)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,documentType,url,documentDate,notes);
}

@override
String toString() {
    return 'SubscriptionDocumentCreate(title: $title, documentType: $documentType, url: $url, documentDate: $documentDate, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$SubscriptionDocumentCreateCopyWith<$Res> implements $SubscriptionDocumentCreateCopyWith<$Res> {
  factory _$SubscriptionDocumentCreateCopyWith(_SubscriptionDocumentCreate value, $Res Function(_SubscriptionDocumentCreate) _then) = __$SubscriptionDocumentCreateCopyWithImpl;
@override @useResult
$Res call({
 String title, String documentType, String? url,@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? documentDate, String notes
});




}
/// @nodoc
class __$SubscriptionDocumentCreateCopyWithImpl<$Res>
    implements _$SubscriptionDocumentCreateCopyWith<$Res> {
  __$SubscriptionDocumentCreateCopyWithImpl(this._self, this._then);

  final _SubscriptionDocumentCreate _self;
  final $Res Function(_SubscriptionDocumentCreate) _then;

/// Create a copy of SubscriptionDocumentCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? documentType = null,Object? url = freezed,Object? documentDate = freezed,Object? notes = null,}) {
  return _then(_SubscriptionDocumentCreate(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,documentType: null == documentType ? _self.documentType : documentType // ignore: cast_nullable_to_non_nullable
as String,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,documentDate: freezed == documentDate ? _self.documentDate : documentDate // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SubscriptionDocumentsSummary {

 int get count; SubscriptionDocumentOut? get latest; List<SubscriptionDocumentOut> get documents;
/// Create a copy of SubscriptionDocumentsSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscriptionDocumentsSummaryCopyWith<SubscriptionDocumentsSummary> get copyWith => _$SubscriptionDocumentsSummaryCopyWithImpl<SubscriptionDocumentsSummary>(this as SubscriptionDocumentsSummary, _$identity);

  /// Serializes this SubscriptionDocumentsSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SubscriptionDocumentsSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionDocumentsSummary&&(identical(other.count, _this.count) || other.count == _this.count)&&(identical(other.latest, _this.latest) || other.latest == _this.latest)&&const DeepCollectionEquality().equals(other.documents, _this.documents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SubscriptionDocumentsSummary;
  return Object.hash(runtimeType,_this.count,_this.latest,const DeepCollectionEquality().hash(_this.documents));
}

@override
String toString() {
  final _this = this as SubscriptionDocumentsSummary;
  return 'SubscriptionDocumentsSummary(count: ${_this.count}, latest: ${_this.latest}, documents: ${_this.documents})';
}


}

/// @nodoc
abstract mixin class $SubscriptionDocumentsSummaryCopyWith<$Res>  {
  factory $SubscriptionDocumentsSummaryCopyWith(SubscriptionDocumentsSummary value, $Res Function(SubscriptionDocumentsSummary) _then) = _$SubscriptionDocumentsSummaryCopyWithImpl;
@useResult
$Res call({
 int count, SubscriptionDocumentOut? latest, List<SubscriptionDocumentOut> documents
});


$SubscriptionDocumentOutCopyWith<$Res>? get latest;

}
/// @nodoc
class _$SubscriptionDocumentsSummaryCopyWithImpl<$Res>
    implements $SubscriptionDocumentsSummaryCopyWith<$Res> {
  _$SubscriptionDocumentsSummaryCopyWithImpl(this._self, this._then);

  final SubscriptionDocumentsSummary _self;
  final $Res Function(SubscriptionDocumentsSummary) _then;

/// Create a copy of SubscriptionDocumentsSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,Object? latest = freezed,Object? documents = null,}) {
  return _then(SubscriptionDocumentsSummary(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,latest: freezed == latest ? _self.latest : latest // ignore: cast_nullable_to_non_nullable
as SubscriptionDocumentOut?,documents: null == documents ? _self.documents : documents // ignore: cast_nullable_to_non_nullable
as List<SubscriptionDocumentOut>,
  ));
}
/// Create a copy of SubscriptionDocumentsSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SubscriptionDocumentOutCopyWith<$Res>? get latest {
    if (_self.latest == null) {
    return null;
  }

  return $SubscriptionDocumentOutCopyWith<$Res>(_self.latest!, (value) {
    return _then(_self.copyWith(latest: value));
  });
}
}


/// Adds pattern-matching-related methods to [SubscriptionDocumentsSummary].
extension SubscriptionDocumentsSummaryPatterns on SubscriptionDocumentsSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubscriptionDocumentsSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubscriptionDocumentsSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubscriptionDocumentsSummary value)  $default,){
final _that = this;
switch (_that) {
case _SubscriptionDocumentsSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubscriptionDocumentsSummary value)?  $default,){
final _that = this;
switch (_that) {
case _SubscriptionDocumentsSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count,  SubscriptionDocumentOut? latest,  List<SubscriptionDocumentOut> documents)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubscriptionDocumentsSummary() when $default != null:
return $default(_that.count,_that.latest,_that.documents);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count,  SubscriptionDocumentOut? latest,  List<SubscriptionDocumentOut> documents)  $default,) {final _that = this;
switch (_that) {
case _SubscriptionDocumentsSummary():
return $default(_that.count,_that.latest,_that.documents);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count,  SubscriptionDocumentOut? latest,  List<SubscriptionDocumentOut> documents)?  $default,) {final _that = this;
switch (_that) {
case _SubscriptionDocumentsSummary() when $default != null:
return $default(_that.count,_that.latest,_that.documents);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubscriptionDocumentsSummary implements SubscriptionDocumentsSummary {
  const _SubscriptionDocumentsSummary({this.count = 0, this.latest,  List<SubscriptionDocumentOut> documents = const <SubscriptionDocumentOut>[]}): _documents = documents;
  factory _SubscriptionDocumentsSummary.fromJson(Map<String, dynamic> json) => _$SubscriptionDocumentsSummaryFromJson(json);

@override@JsonKey() final  int count;
@override final  SubscriptionDocumentOut? latest;
 final  List<SubscriptionDocumentOut> _documents;
@override@JsonKey() List<SubscriptionDocumentOut> get documents {
  if (_documents is EqualUnmodifiableListView) return _documents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_documents);
}


/// Create a copy of SubscriptionDocumentsSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubscriptionDocumentsSummaryCopyWith<_SubscriptionDocumentsSummary> get copyWith => __$SubscriptionDocumentsSummaryCopyWithImpl<_SubscriptionDocumentsSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubscriptionDocumentsSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubscriptionDocumentsSummary&&(identical(other.count, count) || other.count == count)&&(identical(other.latest, latest) || other.latest == latest)&&const DeepCollectionEquality().equals(other.documents, _documents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,count,latest,const DeepCollectionEquality().hash(_documents));
}

@override
String toString() {
    return 'SubscriptionDocumentsSummary(count: $count, latest: $latest, documents: $documents)';
}


}

/// @nodoc
abstract mixin class _$SubscriptionDocumentsSummaryCopyWith<$Res> implements $SubscriptionDocumentsSummaryCopyWith<$Res> {
  factory _$SubscriptionDocumentsSummaryCopyWith(_SubscriptionDocumentsSummary value, $Res Function(_SubscriptionDocumentsSummary) _then) = __$SubscriptionDocumentsSummaryCopyWithImpl;
@override @useResult
$Res call({
 int count, SubscriptionDocumentOut? latest, List<SubscriptionDocumentOut> documents
});


@override $SubscriptionDocumentOutCopyWith<$Res>? get latest;

}
/// @nodoc
class __$SubscriptionDocumentsSummaryCopyWithImpl<$Res>
    implements _$SubscriptionDocumentsSummaryCopyWith<$Res> {
  __$SubscriptionDocumentsSummaryCopyWithImpl(this._self, this._then);

  final _SubscriptionDocumentsSummary _self;
  final $Res Function(_SubscriptionDocumentsSummary) _then;

/// Create a copy of SubscriptionDocumentsSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,Object? latest = freezed,Object? documents = null,}) {
  return _then(_SubscriptionDocumentsSummary(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,latest: freezed == latest ? _self.latest : latest // ignore: cast_nullable_to_non_nullable
as SubscriptionDocumentOut?,documents: null == documents ? _self._documents : documents // ignore: cast_nullable_to_non_nullable
as List<SubscriptionDocumentOut>,
  ));
}

/// Create a copy of SubscriptionDocumentsSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SubscriptionDocumentOutCopyWith<$Res>? get latest {
    if (_self.latest == null) {
    return null;
  }

  return $SubscriptionDocumentOutCopyWith<$Res>(_self.latest!, (value) {
    return _then(_self.copyWith(latest: value));
  });
}
}


/// @nodoc
mixin _$SubscriptionRadarBucket {

 int get days; int get count; List<CurrencyTotal> get byCurrency;
/// Create a copy of SubscriptionRadarBucket
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscriptionRadarBucketCopyWith<SubscriptionRadarBucket> get copyWith => _$SubscriptionRadarBucketCopyWithImpl<SubscriptionRadarBucket>(this as SubscriptionRadarBucket, _$identity);

  /// Serializes this SubscriptionRadarBucket to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SubscriptionRadarBucket;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionRadarBucket&&(identical(other.days, _this.days) || other.days == _this.days)&&(identical(other.count, _this.count) || other.count == _this.count)&&const DeepCollectionEquality().equals(other.byCurrency, _this.byCurrency));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SubscriptionRadarBucket;
  return Object.hash(runtimeType,_this.days,_this.count,const DeepCollectionEquality().hash(_this.byCurrency));
}

@override
String toString() {
  final _this = this as SubscriptionRadarBucket;
  return 'SubscriptionRadarBucket(days: ${_this.days}, count: ${_this.count}, byCurrency: ${_this.byCurrency})';
}


}

/// @nodoc
abstract mixin class $SubscriptionRadarBucketCopyWith<$Res>  {
  factory $SubscriptionRadarBucketCopyWith(SubscriptionRadarBucket value, $Res Function(SubscriptionRadarBucket) _then) = _$SubscriptionRadarBucketCopyWithImpl;
@useResult
$Res call({
 int days, int count, List<CurrencyTotal> byCurrency
});




}
/// @nodoc
class _$SubscriptionRadarBucketCopyWithImpl<$Res>
    implements $SubscriptionRadarBucketCopyWith<$Res> {
  _$SubscriptionRadarBucketCopyWithImpl(this._self, this._then);

  final SubscriptionRadarBucket _self;
  final $Res Function(SubscriptionRadarBucket) _then;

/// Create a copy of SubscriptionRadarBucket
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? days = null,Object? count = null,Object? byCurrency = null,}) {
  return _then(SubscriptionRadarBucket(
days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,byCurrency: null == byCurrency ? _self.byCurrency : byCurrency // ignore: cast_nullable_to_non_nullable
as List<CurrencyTotal>,
  ));
}

}


/// Adds pattern-matching-related methods to [SubscriptionRadarBucket].
extension SubscriptionRadarBucketPatterns on SubscriptionRadarBucket {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubscriptionRadarBucket value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubscriptionRadarBucket() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubscriptionRadarBucket value)  $default,){
final _that = this;
switch (_that) {
case _SubscriptionRadarBucket():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubscriptionRadarBucket value)?  $default,){
final _that = this;
switch (_that) {
case _SubscriptionRadarBucket() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int days,  int count,  List<CurrencyTotal> byCurrency)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubscriptionRadarBucket() when $default != null:
return $default(_that.days,_that.count,_that.byCurrency);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int days,  int count,  List<CurrencyTotal> byCurrency)  $default,) {final _that = this;
switch (_that) {
case _SubscriptionRadarBucket():
return $default(_that.days,_that.count,_that.byCurrency);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int days,  int count,  List<CurrencyTotal> byCurrency)?  $default,) {final _that = this;
switch (_that) {
case _SubscriptionRadarBucket() when $default != null:
return $default(_that.days,_that.count,_that.byCurrency);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubscriptionRadarBucket implements SubscriptionRadarBucket {
  const _SubscriptionRadarBucket({this.days = 0, this.count = 0,  List<CurrencyTotal> byCurrency = const <CurrencyTotal>[]}): _byCurrency = byCurrency;
  factory _SubscriptionRadarBucket.fromJson(Map<String, dynamic> json) => _$SubscriptionRadarBucketFromJson(json);

@override@JsonKey() final  int days;
@override@JsonKey() final  int count;
 final  List<CurrencyTotal> _byCurrency;
@override@JsonKey() List<CurrencyTotal> get byCurrency {
  if (_byCurrency is EqualUnmodifiableListView) return _byCurrency;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_byCurrency);
}


/// Create a copy of SubscriptionRadarBucket
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubscriptionRadarBucketCopyWith<_SubscriptionRadarBucket> get copyWith => __$SubscriptionRadarBucketCopyWithImpl<_SubscriptionRadarBucket>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubscriptionRadarBucketToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubscriptionRadarBucket&&(identical(other.days, days) || other.days == days)&&(identical(other.count, count) || other.count == count)&&const DeepCollectionEquality().equals(other.byCurrency, _byCurrency));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,days,count,const DeepCollectionEquality().hash(_byCurrency));
}

@override
String toString() {
    return 'SubscriptionRadarBucket(days: $days, count: $count, byCurrency: $byCurrency)';
}


}

/// @nodoc
abstract mixin class _$SubscriptionRadarBucketCopyWith<$Res> implements $SubscriptionRadarBucketCopyWith<$Res> {
  factory _$SubscriptionRadarBucketCopyWith(_SubscriptionRadarBucket value, $Res Function(_SubscriptionRadarBucket) _then) = __$SubscriptionRadarBucketCopyWithImpl;
@override @useResult
$Res call({
 int days, int count, List<CurrencyTotal> byCurrency
});




}
/// @nodoc
class __$SubscriptionRadarBucketCopyWithImpl<$Res>
    implements _$SubscriptionRadarBucketCopyWith<$Res> {
  __$SubscriptionRadarBucketCopyWithImpl(this._self, this._then);

  final _SubscriptionRadarBucket _self;
  final $Res Function(_SubscriptionRadarBucket) _then;

/// Create a copy of SubscriptionRadarBucket
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? days = null,Object? count = null,Object? byCurrency = null,}) {
  return _then(_SubscriptionRadarBucket(
days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,byCurrency: null == byCurrency ? _self._byCurrency : byCurrency // ignore: cast_nullable_to_non_nullable
as List<CurrencyTotal>,
  ));
}


}


/// @nodoc
mixin _$SubscriptionPaymentExposure {

 String get method; int get count;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get monthlyTotal;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get percent;
/// Create a copy of SubscriptionPaymentExposure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscriptionPaymentExposureCopyWith<SubscriptionPaymentExposure> get copyWith => _$SubscriptionPaymentExposureCopyWithImpl<SubscriptionPaymentExposure>(this as SubscriptionPaymentExposure, _$identity);

  /// Serializes this SubscriptionPaymentExposure to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SubscriptionPaymentExposure;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionPaymentExposure&&(identical(other.method, _this.method) || other.method == _this.method)&&(identical(other.count, _this.count) || other.count == _this.count)&&(identical(other.monthlyTotal, _this.monthlyTotal) || other.monthlyTotal == _this.monthlyTotal)&&(identical(other.percent, _this.percent) || other.percent == _this.percent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SubscriptionPaymentExposure;
  return Object.hash(runtimeType,_this.method,_this.count,_this.monthlyTotal,_this.percent);
}

@override
String toString() {
  final _this = this as SubscriptionPaymentExposure;
  return 'SubscriptionPaymentExposure(method: ${_this.method}, count: ${_this.count}, monthlyTotal: ${_this.monthlyTotal}, percent: ${_this.percent})';
}


}

/// @nodoc
abstract mixin class $SubscriptionPaymentExposureCopyWith<$Res>  {
  factory $SubscriptionPaymentExposureCopyWith(SubscriptionPaymentExposure value, $Res Function(SubscriptionPaymentExposure) _then) = _$SubscriptionPaymentExposureCopyWithImpl;
@useResult
$Res call({
 String method, int count,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double monthlyTotal,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double percent
});




}
/// @nodoc
class _$SubscriptionPaymentExposureCopyWithImpl<$Res>
    implements $SubscriptionPaymentExposureCopyWith<$Res> {
  _$SubscriptionPaymentExposureCopyWithImpl(this._self, this._then);

  final SubscriptionPaymentExposure _self;
  final $Res Function(SubscriptionPaymentExposure) _then;

/// Create a copy of SubscriptionPaymentExposure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? method = null,Object? count = null,Object? monthlyTotal = null,Object? percent = null,}) {
  return _then(SubscriptionPaymentExposure(
method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,monthlyTotal: null == monthlyTotal ? _self.monthlyTotal : monthlyTotal // ignore: cast_nullable_to_non_nullable
as double,percent: null == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [SubscriptionPaymentExposure].
extension SubscriptionPaymentExposurePatterns on SubscriptionPaymentExposure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubscriptionPaymentExposure value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubscriptionPaymentExposure() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubscriptionPaymentExposure value)  $default,){
final _that = this;
switch (_that) {
case _SubscriptionPaymentExposure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubscriptionPaymentExposure value)?  $default,){
final _that = this;
switch (_that) {
case _SubscriptionPaymentExposure() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String method,  int count, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double monthlyTotal, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double percent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubscriptionPaymentExposure() when $default != null:
return $default(_that.method,_that.count,_that.monthlyTotal,_that.percent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String method,  int count, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double monthlyTotal, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double percent)  $default,) {final _that = this;
switch (_that) {
case _SubscriptionPaymentExposure():
return $default(_that.method,_that.count,_that.monthlyTotal,_that.percent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String method,  int count, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double monthlyTotal, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double percent)?  $default,) {final _that = this;
switch (_that) {
case _SubscriptionPaymentExposure() when $default != null:
return $default(_that.method,_that.count,_that.monthlyTotal,_that.percent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubscriptionPaymentExposure implements SubscriptionPaymentExposure {
  const _SubscriptionPaymentExposure({this.method = '', this.count = 0, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.monthlyTotal = 0, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.percent = 0});
  factory _SubscriptionPaymentExposure.fromJson(Map<String, dynamic> json) => _$SubscriptionPaymentExposureFromJson(json);

@override@JsonKey() final  String method;
@override@JsonKey() final  int count;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double monthlyTotal;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double percent;

/// Create a copy of SubscriptionPaymentExposure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubscriptionPaymentExposureCopyWith<_SubscriptionPaymentExposure> get copyWith => __$SubscriptionPaymentExposureCopyWithImpl<_SubscriptionPaymentExposure>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubscriptionPaymentExposureToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubscriptionPaymentExposure&&(identical(other.method, method) || other.method == method)&&(identical(other.count, count) || other.count == count)&&(identical(other.monthlyTotal, monthlyTotal) || other.monthlyTotal == monthlyTotal)&&(identical(other.percent, percent) || other.percent == percent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,method,count,monthlyTotal,percent);
}

@override
String toString() {
    return 'SubscriptionPaymentExposure(method: $method, count: $count, monthlyTotal: $monthlyTotal, percent: $percent)';
}


}

/// @nodoc
abstract mixin class _$SubscriptionPaymentExposureCopyWith<$Res> implements $SubscriptionPaymentExposureCopyWith<$Res> {
  factory _$SubscriptionPaymentExposureCopyWith(_SubscriptionPaymentExposure value, $Res Function(_SubscriptionPaymentExposure) _then) = __$SubscriptionPaymentExposureCopyWithImpl;
@override @useResult
$Res call({
 String method, int count,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double monthlyTotal,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double percent
});




}
/// @nodoc
class __$SubscriptionPaymentExposureCopyWithImpl<$Res>
    implements _$SubscriptionPaymentExposureCopyWith<$Res> {
  __$SubscriptionPaymentExposureCopyWithImpl(this._self, this._then);

  final _SubscriptionPaymentExposure _self;
  final $Res Function(_SubscriptionPaymentExposure) _then;

/// Create a copy of SubscriptionPaymentExposure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? method = null,Object? count = null,Object? monthlyTotal = null,Object? percent = null,}) {
  return _then(_SubscriptionPaymentExposure(
method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,monthlyTotal: null == monthlyTotal ? _self.monthlyTotal : monthlyTotal // ignore: cast_nullable_to_non_nullable
as double,percent: null == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$SubscriptionSavingsOpportunity {

 String get key; String get label;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get estimatedAnnual; String? get subscriptionId;
/// Create a copy of SubscriptionSavingsOpportunity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscriptionSavingsOpportunityCopyWith<SubscriptionSavingsOpportunity> get copyWith => _$SubscriptionSavingsOpportunityCopyWithImpl<SubscriptionSavingsOpportunity>(this as SubscriptionSavingsOpportunity, _$identity);

  /// Serializes this SubscriptionSavingsOpportunity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SubscriptionSavingsOpportunity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionSavingsOpportunity&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.estimatedAnnual, _this.estimatedAnnual) || other.estimatedAnnual == _this.estimatedAnnual)&&(identical(other.subscriptionId, _this.subscriptionId) || other.subscriptionId == _this.subscriptionId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SubscriptionSavingsOpportunity;
  return Object.hash(runtimeType,_this.key,_this.label,_this.estimatedAnnual,_this.subscriptionId);
}

@override
String toString() {
  final _this = this as SubscriptionSavingsOpportunity;
  return 'SubscriptionSavingsOpportunity(key: ${_this.key}, label: ${_this.label}, estimatedAnnual: ${_this.estimatedAnnual}, subscriptionId: ${_this.subscriptionId})';
}


}

/// @nodoc
abstract mixin class $SubscriptionSavingsOpportunityCopyWith<$Res>  {
  factory $SubscriptionSavingsOpportunityCopyWith(SubscriptionSavingsOpportunity value, $Res Function(SubscriptionSavingsOpportunity) _then) = _$SubscriptionSavingsOpportunityCopyWithImpl;
@useResult
$Res call({
 String key, String label,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double estimatedAnnual, String? subscriptionId
});




}
/// @nodoc
class _$SubscriptionSavingsOpportunityCopyWithImpl<$Res>
    implements $SubscriptionSavingsOpportunityCopyWith<$Res> {
  _$SubscriptionSavingsOpportunityCopyWithImpl(this._self, this._then);

  final SubscriptionSavingsOpportunity _self;
  final $Res Function(SubscriptionSavingsOpportunity) _then;

/// Create a copy of SubscriptionSavingsOpportunity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? label = null,Object? estimatedAnnual = null,Object? subscriptionId = freezed,}) {
  return _then(SubscriptionSavingsOpportunity(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,estimatedAnnual: null == estimatedAnnual ? _self.estimatedAnnual : estimatedAnnual // ignore: cast_nullable_to_non_nullable
as double,subscriptionId: freezed == subscriptionId ? _self.subscriptionId : subscriptionId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SubscriptionSavingsOpportunity].
extension SubscriptionSavingsOpportunityPatterns on SubscriptionSavingsOpportunity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubscriptionSavingsOpportunity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubscriptionSavingsOpportunity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubscriptionSavingsOpportunity value)  $default,){
final _that = this;
switch (_that) {
case _SubscriptionSavingsOpportunity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubscriptionSavingsOpportunity value)?  $default,){
final _that = this;
switch (_that) {
case _SubscriptionSavingsOpportunity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String label, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double estimatedAnnual,  String? subscriptionId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubscriptionSavingsOpportunity() when $default != null:
return $default(_that.key,_that.label,_that.estimatedAnnual,_that.subscriptionId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String label, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double estimatedAnnual,  String? subscriptionId)  $default,) {final _that = this;
switch (_that) {
case _SubscriptionSavingsOpportunity():
return $default(_that.key,_that.label,_that.estimatedAnnual,_that.subscriptionId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String label, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double estimatedAnnual,  String? subscriptionId)?  $default,) {final _that = this;
switch (_that) {
case _SubscriptionSavingsOpportunity() when $default != null:
return $default(_that.key,_that.label,_that.estimatedAnnual,_that.subscriptionId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubscriptionSavingsOpportunity implements SubscriptionSavingsOpportunity {
  const _SubscriptionSavingsOpportunity({this.key = '', this.label = '', @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.estimatedAnnual = 0, this.subscriptionId});
  factory _SubscriptionSavingsOpportunity.fromJson(Map<String, dynamic> json) => _$SubscriptionSavingsOpportunityFromJson(json);

@override@JsonKey() final  String key;
@override@JsonKey() final  String label;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double estimatedAnnual;
@override final  String? subscriptionId;

/// Create a copy of SubscriptionSavingsOpportunity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubscriptionSavingsOpportunityCopyWith<_SubscriptionSavingsOpportunity> get copyWith => __$SubscriptionSavingsOpportunityCopyWithImpl<_SubscriptionSavingsOpportunity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubscriptionSavingsOpportunityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubscriptionSavingsOpportunity&&(identical(other.key, key) || other.key == key)&&(identical(other.label, label) || other.label == label)&&(identical(other.estimatedAnnual, estimatedAnnual) || other.estimatedAnnual == estimatedAnnual)&&(identical(other.subscriptionId, subscriptionId) || other.subscriptionId == subscriptionId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,key,label,estimatedAnnual,subscriptionId);
}

@override
String toString() {
    return 'SubscriptionSavingsOpportunity(key: $key, label: $label, estimatedAnnual: $estimatedAnnual, subscriptionId: $subscriptionId)';
}


}

/// @nodoc
abstract mixin class _$SubscriptionSavingsOpportunityCopyWith<$Res> implements $SubscriptionSavingsOpportunityCopyWith<$Res> {
  factory _$SubscriptionSavingsOpportunityCopyWith(_SubscriptionSavingsOpportunity value, $Res Function(_SubscriptionSavingsOpportunity) _then) = __$SubscriptionSavingsOpportunityCopyWithImpl;
@override @useResult
$Res call({
 String key, String label,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double estimatedAnnual, String? subscriptionId
});




}
/// @nodoc
class __$SubscriptionSavingsOpportunityCopyWithImpl<$Res>
    implements _$SubscriptionSavingsOpportunityCopyWith<$Res> {
  __$SubscriptionSavingsOpportunityCopyWithImpl(this._self, this._then);

  final _SubscriptionSavingsOpportunity _self;
  final $Res Function(_SubscriptionSavingsOpportunity) _then;

/// Create a copy of SubscriptionSavingsOpportunity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? label = null,Object? estimatedAnnual = null,Object? subscriptionId = freezed,}) {
  return _then(_SubscriptionSavingsOpportunity(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,estimatedAnnual: null == estimatedAnnual ? _self.estimatedAnnual : estimatedAnnual // ignore: cast_nullable_to_non_nullable
as double,subscriptionId: freezed == subscriptionId ? _self.subscriptionId : subscriptionId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SubscriptionContractEndingOut {

 String get id; String get name; String get provider; String? get url; String? get icon; String get category;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get amount; String get currency; String get billingCycle; int? get customDays;@JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson) DateTime get nextBilling;@JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson) DateTime get startedAt;@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? get cancelledAt;@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? get pausedAt;@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? get pausedUntil; bool get isPaused; bool get autoRenew; String? get paymentMethod; String get contractDuration;@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? get cancelBy; String get notes; List<String> get tags;@JsonKey(unknownEnumValue: SubscriptionVisibility.home) SubscriptionVisibility get visibility;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get monthlyAmount;@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? get updatedAt;@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? get contractEndDate;
/// Create a copy of SubscriptionContractEndingOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscriptionContractEndingOutCopyWith<SubscriptionContractEndingOut> get copyWith => _$SubscriptionContractEndingOutCopyWithImpl<SubscriptionContractEndingOut>(this as SubscriptionContractEndingOut, _$identity);

  /// Serializes this SubscriptionContractEndingOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SubscriptionContractEndingOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionContractEndingOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.provider, _this.provider) || other.provider == _this.provider)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.billingCycle, _this.billingCycle) || other.billingCycle == _this.billingCycle)&&(identical(other.customDays, _this.customDays) || other.customDays == _this.customDays)&&(identical(other.nextBilling, _this.nextBilling) || other.nextBilling == _this.nextBilling)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.cancelledAt, _this.cancelledAt) || other.cancelledAt == _this.cancelledAt)&&(identical(other.pausedAt, _this.pausedAt) || other.pausedAt == _this.pausedAt)&&(identical(other.pausedUntil, _this.pausedUntil) || other.pausedUntil == _this.pausedUntil)&&(identical(other.isPaused, _this.isPaused) || other.isPaused == _this.isPaused)&&(identical(other.autoRenew, _this.autoRenew) || other.autoRenew == _this.autoRenew)&&(identical(other.paymentMethod, _this.paymentMethod) || other.paymentMethod == _this.paymentMethod)&&(identical(other.contractDuration, _this.contractDuration) || other.contractDuration == _this.contractDuration)&&(identical(other.cancelBy, _this.cancelBy) || other.cancelBy == _this.cancelBy)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&(identical(other.visibility, _this.visibility) || other.visibility == _this.visibility)&&(identical(other.monthlyAmount, _this.monthlyAmount) || other.monthlyAmount == _this.monthlyAmount)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.contractEndDate, _this.contractEndDate) || other.contractEndDate == _this.contractEndDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SubscriptionContractEndingOut;
  return Object.hashAll([runtimeType,_this.id,_this.name,_this.provider,_this.url,_this.icon,_this.category,_this.amount,_this.currency,_this.billingCycle,_this.customDays,_this.nextBilling,_this.startedAt,_this.cancelledAt,_this.pausedAt,_this.pausedUntil,_this.isPaused,_this.autoRenew,_this.paymentMethod,_this.contractDuration,_this.cancelBy,_this.notes,const DeepCollectionEquality().hash(_this.tags),_this.visibility,_this.monthlyAmount,_this.createdAt,_this.updatedAt,_this.contractEndDate]);
}

@override
String toString() {
  final _this = this as SubscriptionContractEndingOut;
  return 'SubscriptionContractEndingOut(id: ${_this.id}, name: ${_this.name}, provider: ${_this.provider}, url: ${_this.url}, icon: ${_this.icon}, category: ${_this.category}, amount: ${_this.amount}, currency: ${_this.currency}, billingCycle: ${_this.billingCycle}, customDays: ${_this.customDays}, nextBilling: ${_this.nextBilling}, startedAt: ${_this.startedAt}, cancelledAt: ${_this.cancelledAt}, pausedAt: ${_this.pausedAt}, pausedUntil: ${_this.pausedUntil}, isPaused: ${_this.isPaused}, autoRenew: ${_this.autoRenew}, paymentMethod: ${_this.paymentMethod}, contractDuration: ${_this.contractDuration}, cancelBy: ${_this.cancelBy}, notes: ${_this.notes}, tags: ${_this.tags}, visibility: ${_this.visibility}, monthlyAmount: ${_this.monthlyAmount}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, contractEndDate: ${_this.contractEndDate})';
}


}

/// @nodoc
abstract mixin class $SubscriptionContractEndingOutCopyWith<$Res>  {
  factory $SubscriptionContractEndingOutCopyWith(SubscriptionContractEndingOut value, $Res Function(SubscriptionContractEndingOut) _then) = _$SubscriptionContractEndingOutCopyWithImpl;
@useResult
$Res call({
 String id, String name, String provider, String? url, String? icon, String category,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double amount, String currency, String billingCycle, int? customDays,@JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson) DateTime nextBilling,@JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson) DateTime startedAt,@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? cancelledAt,@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? pausedAt,@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? pausedUntil, bool isPaused, bool autoRenew, String? paymentMethod, String contractDuration,@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? cancelBy, String notes, List<String> tags,@JsonKey(unknownEnumValue: SubscriptionVisibility.home) SubscriptionVisibility visibility,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double monthlyAmount,@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? updatedAt,@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? contractEndDate
});




}
/// @nodoc
class _$SubscriptionContractEndingOutCopyWithImpl<$Res>
    implements $SubscriptionContractEndingOutCopyWith<$Res> {
  _$SubscriptionContractEndingOutCopyWithImpl(this._self, this._then);

  final SubscriptionContractEndingOut _self;
  final $Res Function(SubscriptionContractEndingOut) _then;

/// Create a copy of SubscriptionContractEndingOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? provider = null,Object? url = freezed,Object? icon = freezed,Object? category = null,Object? amount = null,Object? currency = null,Object? billingCycle = null,Object? customDays = freezed,Object? nextBilling = null,Object? startedAt = null,Object? cancelledAt = freezed,Object? pausedAt = freezed,Object? pausedUntil = freezed,Object? isPaused = null,Object? autoRenew = null,Object? paymentMethod = freezed,Object? contractDuration = null,Object? cancelBy = freezed,Object? notes = null,Object? tags = null,Object? visibility = null,Object? monthlyAmount = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? contractEndDate = freezed,}) {
  return _then(SubscriptionContractEndingOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,billingCycle: null == billingCycle ? _self.billingCycle : billingCycle // ignore: cast_nullable_to_non_nullable
as String,customDays: freezed == customDays ? _self.customDays : customDays // ignore: cast_nullable_to_non_nullable
as int?,nextBilling: null == nextBilling ? _self.nextBilling : nextBilling // ignore: cast_nullable_to_non_nullable
as DateTime,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,cancelledAt: freezed == cancelledAt ? _self.cancelledAt : cancelledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,pausedAt: freezed == pausedAt ? _self.pausedAt : pausedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,pausedUntil: freezed == pausedUntil ? _self.pausedUntil : pausedUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,isPaused: null == isPaused ? _self.isPaused : isPaused // ignore: cast_nullable_to_non_nullable
as bool,autoRenew: null == autoRenew ? _self.autoRenew : autoRenew // ignore: cast_nullable_to_non_nullable
as bool,paymentMethod: freezed == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String?,contractDuration: null == contractDuration ? _self.contractDuration : contractDuration // ignore: cast_nullable_to_non_nullable
as String,cancelBy: freezed == cancelBy ? _self.cancelBy : cancelBy // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as SubscriptionVisibility,monthlyAmount: null == monthlyAmount ? _self.monthlyAmount : monthlyAmount // ignore: cast_nullable_to_non_nullable
as double,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,contractEndDate: freezed == contractEndDate ? _self.contractEndDate : contractEndDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [SubscriptionContractEndingOut].
extension SubscriptionContractEndingOutPatterns on SubscriptionContractEndingOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubscriptionContractEndingOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubscriptionContractEndingOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubscriptionContractEndingOut value)  $default,){
final _that = this;
switch (_that) {
case _SubscriptionContractEndingOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubscriptionContractEndingOut value)?  $default,){
final _that = this;
switch (_that) {
case _SubscriptionContractEndingOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String provider,  String? url,  String? icon,  String category, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double amount,  String currency,  String billingCycle,  int? customDays, @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)  DateTime nextBilling, @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)  DateTime startedAt, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? cancelledAt, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? pausedAt, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? pausedUntil,  bool isPaused,  bool autoRenew,  String? paymentMethod,  String contractDuration, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? cancelBy,  String notes,  List<String> tags, @JsonKey(unknownEnumValue: SubscriptionVisibility.home)  SubscriptionVisibility visibility, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double monthlyAmount, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? updatedAt, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? contractEndDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubscriptionContractEndingOut() when $default != null:
return $default(_that.id,_that.name,_that.provider,_that.url,_that.icon,_that.category,_that.amount,_that.currency,_that.billingCycle,_that.customDays,_that.nextBilling,_that.startedAt,_that.cancelledAt,_that.pausedAt,_that.pausedUntil,_that.isPaused,_that.autoRenew,_that.paymentMethod,_that.contractDuration,_that.cancelBy,_that.notes,_that.tags,_that.visibility,_that.monthlyAmount,_that.createdAt,_that.updatedAt,_that.contractEndDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String provider,  String? url,  String? icon,  String category, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double amount,  String currency,  String billingCycle,  int? customDays, @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)  DateTime nextBilling, @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)  DateTime startedAt, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? cancelledAt, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? pausedAt, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? pausedUntil,  bool isPaused,  bool autoRenew,  String? paymentMethod,  String contractDuration, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? cancelBy,  String notes,  List<String> tags, @JsonKey(unknownEnumValue: SubscriptionVisibility.home)  SubscriptionVisibility visibility, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double monthlyAmount, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? updatedAt, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? contractEndDate)  $default,) {final _that = this;
switch (_that) {
case _SubscriptionContractEndingOut():
return $default(_that.id,_that.name,_that.provider,_that.url,_that.icon,_that.category,_that.amount,_that.currency,_that.billingCycle,_that.customDays,_that.nextBilling,_that.startedAt,_that.cancelledAt,_that.pausedAt,_that.pausedUntil,_that.isPaused,_that.autoRenew,_that.paymentMethod,_that.contractDuration,_that.cancelBy,_that.notes,_that.tags,_that.visibility,_that.monthlyAmount,_that.createdAt,_that.updatedAt,_that.contractEndDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String provider,  String? url,  String? icon,  String category, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double amount,  String currency,  String billingCycle,  int? customDays, @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)  DateTime nextBilling, @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)  DateTime startedAt, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? cancelledAt, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? pausedAt, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? pausedUntil,  bool isPaused,  bool autoRenew,  String? paymentMethod,  String contractDuration, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? cancelBy,  String notes,  List<String> tags, @JsonKey(unknownEnumValue: SubscriptionVisibility.home)  SubscriptionVisibility visibility, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double monthlyAmount, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? updatedAt, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson)  DateTime? contractEndDate)?  $default,) {final _that = this;
switch (_that) {
case _SubscriptionContractEndingOut() when $default != null:
return $default(_that.id,_that.name,_that.provider,_that.url,_that.icon,_that.category,_that.amount,_that.currency,_that.billingCycle,_that.customDays,_that.nextBilling,_that.startedAt,_that.cancelledAt,_that.pausedAt,_that.pausedUntil,_that.isPaused,_that.autoRenew,_that.paymentMethod,_that.contractDuration,_that.cancelBy,_that.notes,_that.tags,_that.visibility,_that.monthlyAmount,_that.createdAt,_that.updatedAt,_that.contractEndDate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubscriptionContractEndingOut implements SubscriptionContractEndingOut {
  const _SubscriptionContractEndingOut({required this.id, required this.name, this.provider = '', this.url, this.icon, required this.category, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) required this.amount, this.currency = 'USD', this.billingCycle = 'monthly', this.customDays, @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson) required this.nextBilling, @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson) required this.startedAt, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) this.cancelledAt, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) this.pausedAt, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) this.pausedUntil, this.isPaused = false, this.autoRenew = true, this.paymentMethod, this.contractDuration = '', @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) this.cancelBy, this.notes = '',  List<String> tags = const <String>[], @JsonKey(unknownEnumValue: SubscriptionVisibility.home) this.visibility = SubscriptionVisibility.home, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.monthlyAmount = 0, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) this.updatedAt, @JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) this.contractEndDate}): _tags = tags;
  factory _SubscriptionContractEndingOut.fromJson(Map<String, dynamic> json) => _$SubscriptionContractEndingOutFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey() final  String provider;
@override final  String? url;
@override final  String? icon;
@override final  String category;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double amount;
@override@JsonKey() final  String currency;
@override@JsonKey() final  String billingCycle;
@override final  int? customDays;
@override@JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson) final  DateTime nextBilling;
@override@JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson) final  DateTime startedAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) final  DateTime? cancelledAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) final  DateTime? pausedAt;
@override@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) final  DateTime? pausedUntil;
@override@JsonKey() final  bool isPaused;
@override@JsonKey() final  bool autoRenew;
@override final  String? paymentMethod;
@override@JsonKey() final  String contractDuration;
@override@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) final  DateTime? cancelBy;
@override@JsonKey() final  String notes;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override@JsonKey(unknownEnumValue: SubscriptionVisibility.home) final  SubscriptionVisibility visibility;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double monthlyAmount;
@override@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;
@override@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) final  DateTime? contractEndDate;

/// Create a copy of SubscriptionContractEndingOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubscriptionContractEndingOutCopyWith<_SubscriptionContractEndingOut> get copyWith => __$SubscriptionContractEndingOutCopyWithImpl<_SubscriptionContractEndingOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubscriptionContractEndingOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubscriptionContractEndingOut&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.url, url) || other.url == url)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.category, category) || other.category == category)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.billingCycle, billingCycle) || other.billingCycle == billingCycle)&&(identical(other.customDays, customDays) || other.customDays == customDays)&&(identical(other.nextBilling, nextBilling) || other.nextBilling == nextBilling)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.cancelledAt, cancelledAt) || other.cancelledAt == cancelledAt)&&(identical(other.pausedAt, pausedAt) || other.pausedAt == pausedAt)&&(identical(other.pausedUntil, pausedUntil) || other.pausedUntil == pausedUntil)&&(identical(other.isPaused, isPaused) || other.isPaused == isPaused)&&(identical(other.autoRenew, autoRenew) || other.autoRenew == autoRenew)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.contractDuration, contractDuration) || other.contractDuration == contractDuration)&&(identical(other.cancelBy, cancelBy) || other.cancelBy == cancelBy)&&(identical(other.notes, notes) || other.notes == notes)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.visibility, visibility) || other.visibility == visibility)&&(identical(other.monthlyAmount, monthlyAmount) || other.monthlyAmount == monthlyAmount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.contractEndDate, contractEndDate) || other.contractEndDate == contractEndDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,name,provider,url,icon,category,amount,currency,billingCycle,customDays,nextBilling,startedAt,cancelledAt,pausedAt,pausedUntil,isPaused,autoRenew,paymentMethod,contractDuration,cancelBy,notes,const DeepCollectionEquality().hash(_tags),visibility,monthlyAmount,createdAt,updatedAt,contractEndDate]);
}

@override
String toString() {
    return 'SubscriptionContractEndingOut(id: $id, name: $name, provider: $provider, url: $url, icon: $icon, category: $category, amount: $amount, currency: $currency, billingCycle: $billingCycle, customDays: $customDays, nextBilling: $nextBilling, startedAt: $startedAt, cancelledAt: $cancelledAt, pausedAt: $pausedAt, pausedUntil: $pausedUntil, isPaused: $isPaused, autoRenew: $autoRenew, paymentMethod: $paymentMethod, contractDuration: $contractDuration, cancelBy: $cancelBy, notes: $notes, tags: $tags, visibility: $visibility, monthlyAmount: $monthlyAmount, createdAt: $createdAt, updatedAt: $updatedAt, contractEndDate: $contractEndDate)';
}


}

/// @nodoc
abstract mixin class _$SubscriptionContractEndingOutCopyWith<$Res> implements $SubscriptionContractEndingOutCopyWith<$Res> {
  factory _$SubscriptionContractEndingOutCopyWith(_SubscriptionContractEndingOut value, $Res Function(_SubscriptionContractEndingOut) _then) = __$SubscriptionContractEndingOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String provider, String? url, String? icon, String category,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double amount, String currency, String billingCycle, int? customDays,@JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson) DateTime nextBilling,@JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson) DateTime startedAt,@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? cancelledAt,@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? pausedAt,@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? pausedUntil, bool isPaused, bool autoRenew, String? paymentMethod, String contractDuration,@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? cancelBy, String notes, List<String> tags,@JsonKey(unknownEnumValue: SubscriptionVisibility.home) SubscriptionVisibility visibility,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double monthlyAmount,@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? updatedAt,@JsonKey(fromJson: nullableCalendarDateFromJson, toJson: nullableCalendarDateToJson) DateTime? contractEndDate
});




}
/// @nodoc
class __$SubscriptionContractEndingOutCopyWithImpl<$Res>
    implements _$SubscriptionContractEndingOutCopyWith<$Res> {
  __$SubscriptionContractEndingOutCopyWithImpl(this._self, this._then);

  final _SubscriptionContractEndingOut _self;
  final $Res Function(_SubscriptionContractEndingOut) _then;

/// Create a copy of SubscriptionContractEndingOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? provider = null,Object? url = freezed,Object? icon = freezed,Object? category = null,Object? amount = null,Object? currency = null,Object? billingCycle = null,Object? customDays = freezed,Object? nextBilling = null,Object? startedAt = null,Object? cancelledAt = freezed,Object? pausedAt = freezed,Object? pausedUntil = freezed,Object? isPaused = null,Object? autoRenew = null,Object? paymentMethod = freezed,Object? contractDuration = null,Object? cancelBy = freezed,Object? notes = null,Object? tags = null,Object? visibility = null,Object? monthlyAmount = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? contractEndDate = freezed,}) {
  return _then(_SubscriptionContractEndingOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,billingCycle: null == billingCycle ? _self.billingCycle : billingCycle // ignore: cast_nullable_to_non_nullable
as String,customDays: freezed == customDays ? _self.customDays : customDays // ignore: cast_nullable_to_non_nullable
as int?,nextBilling: null == nextBilling ? _self.nextBilling : nextBilling // ignore: cast_nullable_to_non_nullable
as DateTime,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,cancelledAt: freezed == cancelledAt ? _self.cancelledAt : cancelledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,pausedAt: freezed == pausedAt ? _self.pausedAt : pausedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,pausedUntil: freezed == pausedUntil ? _self.pausedUntil : pausedUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,isPaused: null == isPaused ? _self.isPaused : isPaused // ignore: cast_nullable_to_non_nullable
as bool,autoRenew: null == autoRenew ? _self.autoRenew : autoRenew // ignore: cast_nullable_to_non_nullable
as bool,paymentMethod: freezed == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String?,contractDuration: null == contractDuration ? _self.contractDuration : contractDuration // ignore: cast_nullable_to_non_nullable
as String,cancelBy: freezed == cancelBy ? _self.cancelBy : cancelBy // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as SubscriptionVisibility,monthlyAmount: null == monthlyAmount ? _self.monthlyAmount : monthlyAmount // ignore: cast_nullable_to_non_nullable
as double,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,contractEndDate: freezed == contractEndDate ? _self.contractEndDate : contractEndDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$SubscriptionDashboardInsights {

 List<SubscriptionRadarBucket> get renewalRadar; List<MonthlySpend> get spendTrend; List<SubscriptionPaymentExposure> get paymentExposure; List<SubscriptionSavingsOpportunity> get savingsOpportunities; List<TrackedSubscriptionOut> get cancellationDeadlines; List<SubscriptionContractEndingOut> get contractsEnding; List<TrackedSubscriptionOut> get pausedSubscriptions;
/// Create a copy of SubscriptionDashboardInsights
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscriptionDashboardInsightsCopyWith<SubscriptionDashboardInsights> get copyWith => _$SubscriptionDashboardInsightsCopyWithImpl<SubscriptionDashboardInsights>(this as SubscriptionDashboardInsights, _$identity);

  /// Serializes this SubscriptionDashboardInsights to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SubscriptionDashboardInsights;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionDashboardInsights&&const DeepCollectionEquality().equals(other.renewalRadar, _this.renewalRadar)&&const DeepCollectionEquality().equals(other.spendTrend, _this.spendTrend)&&const DeepCollectionEquality().equals(other.paymentExposure, _this.paymentExposure)&&const DeepCollectionEquality().equals(other.savingsOpportunities, _this.savingsOpportunities)&&const DeepCollectionEquality().equals(other.cancellationDeadlines, _this.cancellationDeadlines)&&const DeepCollectionEquality().equals(other.contractsEnding, _this.contractsEnding)&&const DeepCollectionEquality().equals(other.pausedSubscriptions, _this.pausedSubscriptions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SubscriptionDashboardInsights;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.renewalRadar),const DeepCollectionEquality().hash(_this.spendTrend),const DeepCollectionEquality().hash(_this.paymentExposure),const DeepCollectionEquality().hash(_this.savingsOpportunities),const DeepCollectionEquality().hash(_this.cancellationDeadlines),const DeepCollectionEquality().hash(_this.contractsEnding),const DeepCollectionEquality().hash(_this.pausedSubscriptions));
}

@override
String toString() {
  final _this = this as SubscriptionDashboardInsights;
  return 'SubscriptionDashboardInsights(renewalRadar: ${_this.renewalRadar}, spendTrend: ${_this.spendTrend}, paymentExposure: ${_this.paymentExposure}, savingsOpportunities: ${_this.savingsOpportunities}, cancellationDeadlines: ${_this.cancellationDeadlines}, contractsEnding: ${_this.contractsEnding}, pausedSubscriptions: ${_this.pausedSubscriptions})';
}


}

/// @nodoc
abstract mixin class $SubscriptionDashboardInsightsCopyWith<$Res>  {
  factory $SubscriptionDashboardInsightsCopyWith(SubscriptionDashboardInsights value, $Res Function(SubscriptionDashboardInsights) _then) = _$SubscriptionDashboardInsightsCopyWithImpl;
@useResult
$Res call({
 List<SubscriptionRadarBucket> renewalRadar, List<MonthlySpend> spendTrend, List<SubscriptionPaymentExposure> paymentExposure, List<SubscriptionSavingsOpportunity> savingsOpportunities, List<TrackedSubscriptionOut> cancellationDeadlines, List<SubscriptionContractEndingOut> contractsEnding, List<TrackedSubscriptionOut> pausedSubscriptions
});




}
/// @nodoc
class _$SubscriptionDashboardInsightsCopyWithImpl<$Res>
    implements $SubscriptionDashboardInsightsCopyWith<$Res> {
  _$SubscriptionDashboardInsightsCopyWithImpl(this._self, this._then);

  final SubscriptionDashboardInsights _self;
  final $Res Function(SubscriptionDashboardInsights) _then;

/// Create a copy of SubscriptionDashboardInsights
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? renewalRadar = null,Object? spendTrend = null,Object? paymentExposure = null,Object? savingsOpportunities = null,Object? cancellationDeadlines = null,Object? contractsEnding = null,Object? pausedSubscriptions = null,}) {
  return _then(SubscriptionDashboardInsights(
renewalRadar: null == renewalRadar ? _self.renewalRadar : renewalRadar // ignore: cast_nullable_to_non_nullable
as List<SubscriptionRadarBucket>,spendTrend: null == spendTrend ? _self.spendTrend : spendTrend // ignore: cast_nullable_to_non_nullable
as List<MonthlySpend>,paymentExposure: null == paymentExposure ? _self.paymentExposure : paymentExposure // ignore: cast_nullable_to_non_nullable
as List<SubscriptionPaymentExposure>,savingsOpportunities: null == savingsOpportunities ? _self.savingsOpportunities : savingsOpportunities // ignore: cast_nullable_to_non_nullable
as List<SubscriptionSavingsOpportunity>,cancellationDeadlines: null == cancellationDeadlines ? _self.cancellationDeadlines : cancellationDeadlines // ignore: cast_nullable_to_non_nullable
as List<TrackedSubscriptionOut>,contractsEnding: null == contractsEnding ? _self.contractsEnding : contractsEnding // ignore: cast_nullable_to_non_nullable
as List<SubscriptionContractEndingOut>,pausedSubscriptions: null == pausedSubscriptions ? _self.pausedSubscriptions : pausedSubscriptions // ignore: cast_nullable_to_non_nullable
as List<TrackedSubscriptionOut>,
  ));
}

}


/// Adds pattern-matching-related methods to [SubscriptionDashboardInsights].
extension SubscriptionDashboardInsightsPatterns on SubscriptionDashboardInsights {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubscriptionDashboardInsights value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubscriptionDashboardInsights() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubscriptionDashboardInsights value)  $default,){
final _that = this;
switch (_that) {
case _SubscriptionDashboardInsights():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubscriptionDashboardInsights value)?  $default,){
final _that = this;
switch (_that) {
case _SubscriptionDashboardInsights() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<SubscriptionRadarBucket> renewalRadar,  List<MonthlySpend> spendTrend,  List<SubscriptionPaymentExposure> paymentExposure,  List<SubscriptionSavingsOpportunity> savingsOpportunities,  List<TrackedSubscriptionOut> cancellationDeadlines,  List<SubscriptionContractEndingOut> contractsEnding,  List<TrackedSubscriptionOut> pausedSubscriptions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubscriptionDashboardInsights() when $default != null:
return $default(_that.renewalRadar,_that.spendTrend,_that.paymentExposure,_that.savingsOpportunities,_that.cancellationDeadlines,_that.contractsEnding,_that.pausedSubscriptions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<SubscriptionRadarBucket> renewalRadar,  List<MonthlySpend> spendTrend,  List<SubscriptionPaymentExposure> paymentExposure,  List<SubscriptionSavingsOpportunity> savingsOpportunities,  List<TrackedSubscriptionOut> cancellationDeadlines,  List<SubscriptionContractEndingOut> contractsEnding,  List<TrackedSubscriptionOut> pausedSubscriptions)  $default,) {final _that = this;
switch (_that) {
case _SubscriptionDashboardInsights():
return $default(_that.renewalRadar,_that.spendTrend,_that.paymentExposure,_that.savingsOpportunities,_that.cancellationDeadlines,_that.contractsEnding,_that.pausedSubscriptions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<SubscriptionRadarBucket> renewalRadar,  List<MonthlySpend> spendTrend,  List<SubscriptionPaymentExposure> paymentExposure,  List<SubscriptionSavingsOpportunity> savingsOpportunities,  List<TrackedSubscriptionOut> cancellationDeadlines,  List<SubscriptionContractEndingOut> contractsEnding,  List<TrackedSubscriptionOut> pausedSubscriptions)?  $default,) {final _that = this;
switch (_that) {
case _SubscriptionDashboardInsights() when $default != null:
return $default(_that.renewalRadar,_that.spendTrend,_that.paymentExposure,_that.savingsOpportunities,_that.cancellationDeadlines,_that.contractsEnding,_that.pausedSubscriptions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubscriptionDashboardInsights implements SubscriptionDashboardInsights {
  const _SubscriptionDashboardInsights({ List<SubscriptionRadarBucket> renewalRadar = const <SubscriptionRadarBucket>[],  List<MonthlySpend> spendTrend = const <MonthlySpend>[],  List<SubscriptionPaymentExposure> paymentExposure = const <SubscriptionPaymentExposure>[],  List<SubscriptionSavingsOpportunity> savingsOpportunities = const <SubscriptionSavingsOpportunity>[],  List<TrackedSubscriptionOut> cancellationDeadlines = const <TrackedSubscriptionOut>[],  List<SubscriptionContractEndingOut> contractsEnding = const <SubscriptionContractEndingOut>[],  List<TrackedSubscriptionOut> pausedSubscriptions = const <TrackedSubscriptionOut>[]}): _renewalRadar = renewalRadar,_spendTrend = spendTrend,_paymentExposure = paymentExposure,_savingsOpportunities = savingsOpportunities,_cancellationDeadlines = cancellationDeadlines,_contractsEnding = contractsEnding,_pausedSubscriptions = pausedSubscriptions;
  factory _SubscriptionDashboardInsights.fromJson(Map<String, dynamic> json) => _$SubscriptionDashboardInsightsFromJson(json);

 final  List<SubscriptionRadarBucket> _renewalRadar;
@override@JsonKey() List<SubscriptionRadarBucket> get renewalRadar {
  if (_renewalRadar is EqualUnmodifiableListView) return _renewalRadar;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_renewalRadar);
}

 final  List<MonthlySpend> _spendTrend;
@override@JsonKey() List<MonthlySpend> get spendTrend {
  if (_spendTrend is EqualUnmodifiableListView) return _spendTrend;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_spendTrend);
}

 final  List<SubscriptionPaymentExposure> _paymentExposure;
@override@JsonKey() List<SubscriptionPaymentExposure> get paymentExposure {
  if (_paymentExposure is EqualUnmodifiableListView) return _paymentExposure;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_paymentExposure);
}

 final  List<SubscriptionSavingsOpportunity> _savingsOpportunities;
@override@JsonKey() List<SubscriptionSavingsOpportunity> get savingsOpportunities {
  if (_savingsOpportunities is EqualUnmodifiableListView) return _savingsOpportunities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_savingsOpportunities);
}

 final  List<TrackedSubscriptionOut> _cancellationDeadlines;
@override@JsonKey() List<TrackedSubscriptionOut> get cancellationDeadlines {
  if (_cancellationDeadlines is EqualUnmodifiableListView) return _cancellationDeadlines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cancellationDeadlines);
}

 final  List<SubscriptionContractEndingOut> _contractsEnding;
@override@JsonKey() List<SubscriptionContractEndingOut> get contractsEnding {
  if (_contractsEnding is EqualUnmodifiableListView) return _contractsEnding;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_contractsEnding);
}

 final  List<TrackedSubscriptionOut> _pausedSubscriptions;
@override@JsonKey() List<TrackedSubscriptionOut> get pausedSubscriptions {
  if (_pausedSubscriptions is EqualUnmodifiableListView) return _pausedSubscriptions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pausedSubscriptions);
}


/// Create a copy of SubscriptionDashboardInsights
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubscriptionDashboardInsightsCopyWith<_SubscriptionDashboardInsights> get copyWith => __$SubscriptionDashboardInsightsCopyWithImpl<_SubscriptionDashboardInsights>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubscriptionDashboardInsightsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubscriptionDashboardInsights&&const DeepCollectionEquality().equals(other.renewalRadar, _renewalRadar)&&const DeepCollectionEquality().equals(other.spendTrend, _spendTrend)&&const DeepCollectionEquality().equals(other.paymentExposure, _paymentExposure)&&const DeepCollectionEquality().equals(other.savingsOpportunities, _savingsOpportunities)&&const DeepCollectionEquality().equals(other.cancellationDeadlines, _cancellationDeadlines)&&const DeepCollectionEquality().equals(other.contractsEnding, _contractsEnding)&&const DeepCollectionEquality().equals(other.pausedSubscriptions, _pausedSubscriptions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_renewalRadar),const DeepCollectionEquality().hash(_spendTrend),const DeepCollectionEquality().hash(_paymentExposure),const DeepCollectionEquality().hash(_savingsOpportunities),const DeepCollectionEquality().hash(_cancellationDeadlines),const DeepCollectionEquality().hash(_contractsEnding),const DeepCollectionEquality().hash(_pausedSubscriptions));
}

@override
String toString() {
    return 'SubscriptionDashboardInsights(renewalRadar: $renewalRadar, spendTrend: $spendTrend, paymentExposure: $paymentExposure, savingsOpportunities: $savingsOpportunities, cancellationDeadlines: $cancellationDeadlines, contractsEnding: $contractsEnding, pausedSubscriptions: $pausedSubscriptions)';
}


}

/// @nodoc
abstract mixin class _$SubscriptionDashboardInsightsCopyWith<$Res> implements $SubscriptionDashboardInsightsCopyWith<$Res> {
  factory _$SubscriptionDashboardInsightsCopyWith(_SubscriptionDashboardInsights value, $Res Function(_SubscriptionDashboardInsights) _then) = __$SubscriptionDashboardInsightsCopyWithImpl;
@override @useResult
$Res call({
 List<SubscriptionRadarBucket> renewalRadar, List<MonthlySpend> spendTrend, List<SubscriptionPaymentExposure> paymentExposure, List<SubscriptionSavingsOpportunity> savingsOpportunities, List<TrackedSubscriptionOut> cancellationDeadlines, List<SubscriptionContractEndingOut> contractsEnding, List<TrackedSubscriptionOut> pausedSubscriptions
});




}
/// @nodoc
class __$SubscriptionDashboardInsightsCopyWithImpl<$Res>
    implements _$SubscriptionDashboardInsightsCopyWith<$Res> {
  __$SubscriptionDashboardInsightsCopyWithImpl(this._self, this._then);

  final _SubscriptionDashboardInsights _self;
  final $Res Function(_SubscriptionDashboardInsights) _then;

/// Create a copy of SubscriptionDashboardInsights
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? renewalRadar = null,Object? spendTrend = null,Object? paymentExposure = null,Object? savingsOpportunities = null,Object? cancellationDeadlines = null,Object? contractsEnding = null,Object? pausedSubscriptions = null,}) {
  return _then(_SubscriptionDashboardInsights(
renewalRadar: null == renewalRadar ? _self._renewalRadar : renewalRadar // ignore: cast_nullable_to_non_nullable
as List<SubscriptionRadarBucket>,spendTrend: null == spendTrend ? _self._spendTrend : spendTrend // ignore: cast_nullable_to_non_nullable
as List<MonthlySpend>,paymentExposure: null == paymentExposure ? _self._paymentExposure : paymentExposure // ignore: cast_nullable_to_non_nullable
as List<SubscriptionPaymentExposure>,savingsOpportunities: null == savingsOpportunities ? _self._savingsOpportunities : savingsOpportunities // ignore: cast_nullable_to_non_nullable
as List<SubscriptionSavingsOpportunity>,cancellationDeadlines: null == cancellationDeadlines ? _self._cancellationDeadlines : cancellationDeadlines // ignore: cast_nullable_to_non_nullable
as List<TrackedSubscriptionOut>,contractsEnding: null == contractsEnding ? _self._contractsEnding : contractsEnding // ignore: cast_nullable_to_non_nullable
as List<SubscriptionContractEndingOut>,pausedSubscriptions: null == pausedSubscriptions ? _self._pausedSubscriptions : pausedSubscriptions // ignore: cast_nullable_to_non_nullable
as List<TrackedSubscriptionOut>,
  ));
}


}


/// @nodoc
mixin _$SubscriptionCalendarOut {

 Map<String, List<TrackedSubscriptionOut>> get days;
/// Create a copy of SubscriptionCalendarOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscriptionCalendarOutCopyWith<SubscriptionCalendarOut> get copyWith => _$SubscriptionCalendarOutCopyWithImpl<SubscriptionCalendarOut>(this as SubscriptionCalendarOut, _$identity);

  /// Serializes this SubscriptionCalendarOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SubscriptionCalendarOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionCalendarOut&&const DeepCollectionEquality().equals(other.days, _this.days));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SubscriptionCalendarOut;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.days));
}

@override
String toString() {
  final _this = this as SubscriptionCalendarOut;
  return 'SubscriptionCalendarOut(days: ${_this.days})';
}


}

/// @nodoc
abstract mixin class $SubscriptionCalendarOutCopyWith<$Res>  {
  factory $SubscriptionCalendarOutCopyWith(SubscriptionCalendarOut value, $Res Function(SubscriptionCalendarOut) _then) = _$SubscriptionCalendarOutCopyWithImpl;
@useResult
$Res call({
 Map<String, List<TrackedSubscriptionOut>> days
});




}
/// @nodoc
class _$SubscriptionCalendarOutCopyWithImpl<$Res>
    implements $SubscriptionCalendarOutCopyWith<$Res> {
  _$SubscriptionCalendarOutCopyWithImpl(this._self, this._then);

  final SubscriptionCalendarOut _self;
  final $Res Function(SubscriptionCalendarOut) _then;

/// Create a copy of SubscriptionCalendarOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? days = null,}) {
  return _then(SubscriptionCalendarOut(
days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as Map<String, List<TrackedSubscriptionOut>>,
  ));
}

}


/// Adds pattern-matching-related methods to [SubscriptionCalendarOut].
extension SubscriptionCalendarOutPatterns on SubscriptionCalendarOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubscriptionCalendarOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubscriptionCalendarOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubscriptionCalendarOut value)  $default,){
final _that = this;
switch (_that) {
case _SubscriptionCalendarOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubscriptionCalendarOut value)?  $default,){
final _that = this;
switch (_that) {
case _SubscriptionCalendarOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, List<TrackedSubscriptionOut>> days)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubscriptionCalendarOut() when $default != null:
return $default(_that.days);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, List<TrackedSubscriptionOut>> days)  $default,) {final _that = this;
switch (_that) {
case _SubscriptionCalendarOut():
return $default(_that.days);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, List<TrackedSubscriptionOut>> days)?  $default,) {final _that = this;
switch (_that) {
case _SubscriptionCalendarOut() when $default != null:
return $default(_that.days);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubscriptionCalendarOut implements SubscriptionCalendarOut {
  const _SubscriptionCalendarOut({ Map<String, List<TrackedSubscriptionOut>> days = const <String, List<TrackedSubscriptionOut>>{}}): _days = days;
  factory _SubscriptionCalendarOut.fromJson(Map<String, dynamic> json) => _$SubscriptionCalendarOutFromJson(json);

 final  Map<String, List<TrackedSubscriptionOut>> _days;
@override@JsonKey() Map<String, List<TrackedSubscriptionOut>> get days {
  if (_days is EqualUnmodifiableMapView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_days);
}


/// Create a copy of SubscriptionCalendarOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubscriptionCalendarOutCopyWith<_SubscriptionCalendarOut> get copyWith => __$SubscriptionCalendarOutCopyWithImpl<_SubscriptionCalendarOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubscriptionCalendarOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubscriptionCalendarOut&&const DeepCollectionEquality().equals(other.days, _days));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_days));
}

@override
String toString() {
    return 'SubscriptionCalendarOut(days: $days)';
}


}

/// @nodoc
abstract mixin class _$SubscriptionCalendarOutCopyWith<$Res> implements $SubscriptionCalendarOutCopyWith<$Res> {
  factory _$SubscriptionCalendarOutCopyWith(_SubscriptionCalendarOut value, $Res Function(_SubscriptionCalendarOut) _then) = __$SubscriptionCalendarOutCopyWithImpl;
@override @useResult
$Res call({
 Map<String, List<TrackedSubscriptionOut>> days
});




}
/// @nodoc
class __$SubscriptionCalendarOutCopyWithImpl<$Res>
    implements _$SubscriptionCalendarOutCopyWith<$Res> {
  __$SubscriptionCalendarOutCopyWithImpl(this._self, this._then);

  final _SubscriptionCalendarOut _self;
  final $Res Function(_SubscriptionCalendarOut) _then;

/// Create a copy of SubscriptionCalendarOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? days = null,}) {
  return _then(_SubscriptionCalendarOut(
days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as Map<String, List<TrackedSubscriptionOut>>,
  ));
}


}


/// @nodoc
mixin _$ManagedCategory {

 String get name; int get count; bool get isCustom; String get color;
/// Create a copy of ManagedCategory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManagedCategoryCopyWith<ManagedCategory> get copyWith => _$ManagedCategoryCopyWithImpl<ManagedCategory>(this as ManagedCategory, _$identity);

  /// Serializes this ManagedCategory to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ManagedCategory;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ManagedCategory&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.count, _this.count) || other.count == _this.count)&&(identical(other.isCustom, _this.isCustom) || other.isCustom == _this.isCustom)&&(identical(other.color, _this.color) || other.color == _this.color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ManagedCategory;
  return Object.hash(runtimeType,_this.name,_this.count,_this.isCustom,_this.color);
}

@override
String toString() {
  final _this = this as ManagedCategory;
  return 'ManagedCategory(name: ${_this.name}, count: ${_this.count}, isCustom: ${_this.isCustom}, color: ${_this.color})';
}


}

/// @nodoc
abstract mixin class $ManagedCategoryCopyWith<$Res>  {
  factory $ManagedCategoryCopyWith(ManagedCategory value, $Res Function(ManagedCategory) _then) = _$ManagedCategoryCopyWithImpl;
@useResult
$Res call({
 String name, int count, bool isCustom, String color
});




}
/// @nodoc
class _$ManagedCategoryCopyWithImpl<$Res>
    implements $ManagedCategoryCopyWith<$Res> {
  _$ManagedCategoryCopyWithImpl(this._self, this._then);

  final ManagedCategory _self;
  final $Res Function(ManagedCategory) _then;

/// Create a copy of ManagedCategory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? count = null,Object? isCustom = null,Object? color = null,}) {
  return _then(ManagedCategory(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,isCustom: null == isCustom ? _self.isCustom : isCustom // ignore: cast_nullable_to_non_nullable
as bool,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ManagedCategory].
extension ManagedCategoryPatterns on ManagedCategory {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ManagedCategory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ManagedCategory() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ManagedCategory value)  $default,){
final _that = this;
switch (_that) {
case _ManagedCategory():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ManagedCategory value)?  $default,){
final _that = this;
switch (_that) {
case _ManagedCategory() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  int count,  bool isCustom,  String color)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ManagedCategory() when $default != null:
return $default(_that.name,_that.count,_that.isCustom,_that.color);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  int count,  bool isCustom,  String color)  $default,) {final _that = this;
switch (_that) {
case _ManagedCategory():
return $default(_that.name,_that.count,_that.isCustom,_that.color);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  int count,  bool isCustom,  String color)?  $default,) {final _that = this;
switch (_that) {
case _ManagedCategory() when $default != null:
return $default(_that.name,_that.count,_that.isCustom,_that.color);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ManagedCategory implements ManagedCategory {
  const _ManagedCategory({required this.name, this.count = 0, this.isCustom = false, this.color = ''});
  factory _ManagedCategory.fromJson(Map<String, dynamic> json) => _$ManagedCategoryFromJson(json);

@override final  String name;
@override@JsonKey() final  int count;
@override@JsonKey() final  bool isCustom;
@override@JsonKey() final  String color;

/// Create a copy of ManagedCategory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ManagedCategoryCopyWith<_ManagedCategory> get copyWith => __$ManagedCategoryCopyWithImpl<_ManagedCategory>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ManagedCategoryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ManagedCategory&&(identical(other.name, name) || other.name == name)&&(identical(other.count, count) || other.count == count)&&(identical(other.isCustom, isCustom) || other.isCustom == isCustom)&&(identical(other.color, color) || other.color == color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,count,isCustom,color);
}

@override
String toString() {
    return 'ManagedCategory(name: $name, count: $count, isCustom: $isCustom, color: $color)';
}


}

/// @nodoc
abstract mixin class _$ManagedCategoryCopyWith<$Res> implements $ManagedCategoryCopyWith<$Res> {
  factory _$ManagedCategoryCopyWith(_ManagedCategory value, $Res Function(_ManagedCategory) _then) = __$ManagedCategoryCopyWithImpl;
@override @useResult
$Res call({
 String name, int count, bool isCustom, String color
});




}
/// @nodoc
class __$ManagedCategoryCopyWithImpl<$Res>
    implements _$ManagedCategoryCopyWith<$Res> {
  __$ManagedCategoryCopyWithImpl(this._self, this._then);

  final _ManagedCategory _self;
  final $Res Function(_ManagedCategory) _then;

/// Create a copy of ManagedCategory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? count = null,Object? isCustom = null,Object? color = null,}) {
  return _then(_ManagedCategory(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,isCustom: null == isCustom ? _self.isCustom : isCustom // ignore: cast_nullable_to_non_nullable
as bool,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$BudgetStatusOut {

 bool get set;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get limit; String get currency;@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get spent; List<String> get excludedCurrencies;
/// Create a copy of BudgetStatusOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BudgetStatusOutCopyWith<BudgetStatusOut> get copyWith => _$BudgetStatusOutCopyWithImpl<BudgetStatusOut>(this as BudgetStatusOut, _$identity);

  /// Serializes this BudgetStatusOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BudgetStatusOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BudgetStatusOut&&(identical(other.set, _this.set) || other.set == _this.set)&&(identical(other.limit, _this.limit) || other.limit == _this.limit)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.spent, _this.spent) || other.spent == _this.spent)&&const DeepCollectionEquality().equals(other.excludedCurrencies, _this.excludedCurrencies));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BudgetStatusOut;
  return Object.hash(runtimeType,_this.set,_this.limit,_this.currency,_this.spent,const DeepCollectionEquality().hash(_this.excludedCurrencies));
}

@override
String toString() {
  final _this = this as BudgetStatusOut;
  return 'BudgetStatusOut(set: ${_this.set}, limit: ${_this.limit}, currency: ${_this.currency}, spent: ${_this.spent}, excludedCurrencies: ${_this.excludedCurrencies})';
}


}

/// @nodoc
abstract mixin class $BudgetStatusOutCopyWith<$Res>  {
  factory $BudgetStatusOutCopyWith(BudgetStatusOut value, $Res Function(BudgetStatusOut) _then) = _$BudgetStatusOutCopyWithImpl;
@useResult
$Res call({
 bool set,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double limit, String currency,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double spent, List<String> excludedCurrencies
});




}
/// @nodoc
class _$BudgetStatusOutCopyWithImpl<$Res>
    implements $BudgetStatusOutCopyWith<$Res> {
  _$BudgetStatusOutCopyWithImpl(this._self, this._then);

  final BudgetStatusOut _self;
  final $Res Function(BudgetStatusOut) _then;

/// Create a copy of BudgetStatusOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? set = null,Object? limit = null,Object? currency = null,Object? spent = null,Object? excludedCurrencies = null,}) {
  return _then(BudgetStatusOut(
set: null == set ? _self.set : set // ignore: cast_nullable_to_non_nullable
as bool,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,spent: null == spent ? _self.spent : spent // ignore: cast_nullable_to_non_nullable
as double,excludedCurrencies: null == excludedCurrencies ? _self.excludedCurrencies : excludedCurrencies // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [BudgetStatusOut].
extension BudgetStatusOutPatterns on BudgetStatusOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BudgetStatusOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BudgetStatusOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BudgetStatusOut value)  $default,){
final _that = this;
switch (_that) {
case _BudgetStatusOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BudgetStatusOut value)?  $default,){
final _that = this;
switch (_that) {
case _BudgetStatusOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool set, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double limit,  String currency, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double spent,  List<String> excludedCurrencies)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BudgetStatusOut() when $default != null:
return $default(_that.set,_that.limit,_that.currency,_that.spent,_that.excludedCurrencies);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool set, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double limit,  String currency, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double spent,  List<String> excludedCurrencies)  $default,) {final _that = this;
switch (_that) {
case _BudgetStatusOut():
return $default(_that.set,_that.limit,_that.currency,_that.spent,_that.excludedCurrencies);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool set, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double limit,  String currency, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double spent,  List<String> excludedCurrencies)?  $default,) {final _that = this;
switch (_that) {
case _BudgetStatusOut() when $default != null:
return $default(_that.set,_that.limit,_that.currency,_that.spent,_that.excludedCurrencies);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BudgetStatusOut implements BudgetStatusOut {
  const _BudgetStatusOut({this.set = false, @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.limit = 0, this.currency = 'USD', @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.spent = 0,  List<String> excludedCurrencies = const <String>[]}): _excludedCurrencies = excludedCurrencies;
  factory _BudgetStatusOut.fromJson(Map<String, dynamic> json) => _$BudgetStatusOutFromJson(json);

@override@JsonKey() final  bool set;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double limit;
@override@JsonKey() final  String currency;
@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double spent;
 final  List<String> _excludedCurrencies;
@override@JsonKey() List<String> get excludedCurrencies {
  if (_excludedCurrencies is EqualUnmodifiableListView) return _excludedCurrencies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_excludedCurrencies);
}


/// Create a copy of BudgetStatusOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BudgetStatusOutCopyWith<_BudgetStatusOut> get copyWith => __$BudgetStatusOutCopyWithImpl<_BudgetStatusOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BudgetStatusOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BudgetStatusOut&&(identical(other.set, set) || other.set == set)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.spent, spent) || other.spent == spent)&&const DeepCollectionEquality().equals(other.excludedCurrencies, _excludedCurrencies));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,set,limit,currency,spent,const DeepCollectionEquality().hash(_excludedCurrencies));
}

@override
String toString() {
    return 'BudgetStatusOut(set: $set, limit: $limit, currency: $currency, spent: $spent, excludedCurrencies: $excludedCurrencies)';
}


}

/// @nodoc
abstract mixin class _$BudgetStatusOutCopyWith<$Res> implements $BudgetStatusOutCopyWith<$Res> {
  factory _$BudgetStatusOutCopyWith(_BudgetStatusOut value, $Res Function(_BudgetStatusOut) _then) = __$BudgetStatusOutCopyWithImpl;
@override @useResult
$Res call({
 bool set,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double limit, String currency,@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double spent, List<String> excludedCurrencies
});




}
/// @nodoc
class __$BudgetStatusOutCopyWithImpl<$Res>
    implements _$BudgetStatusOutCopyWith<$Res> {
  __$BudgetStatusOutCopyWithImpl(this._self, this._then);

  final _BudgetStatusOut _self;
  final $Res Function(_BudgetStatusOut) _then;

/// Create a copy of BudgetStatusOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? set = null,Object? limit = null,Object? currency = null,Object? spent = null,Object? excludedCurrencies = null,}) {
  return _then(_BudgetStatusOut(
set: null == set ? _self.set : set // ignore: cast_nullable_to_non_nullable
as bool,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,spent: null == spent ? _self.spent : spent // ignore: cast_nullable_to_non_nullable
as double,excludedCurrencies: null == excludedCurrencies ? _self._excludedCurrencies : excludedCurrencies // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$BudgetsStatusOut {

 List<BudgetStatusOut> get budgets;
/// Create a copy of BudgetsStatusOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BudgetsStatusOutCopyWith<BudgetsStatusOut> get copyWith => _$BudgetsStatusOutCopyWithImpl<BudgetsStatusOut>(this as BudgetsStatusOut, _$identity);

  /// Serializes this BudgetsStatusOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BudgetsStatusOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BudgetsStatusOut&&const DeepCollectionEquality().equals(other.budgets, _this.budgets));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BudgetsStatusOut;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.budgets));
}

@override
String toString() {
  final _this = this as BudgetsStatusOut;
  return 'BudgetsStatusOut(budgets: ${_this.budgets})';
}


}

/// @nodoc
abstract mixin class $BudgetsStatusOutCopyWith<$Res>  {
  factory $BudgetsStatusOutCopyWith(BudgetsStatusOut value, $Res Function(BudgetsStatusOut) _then) = _$BudgetsStatusOutCopyWithImpl;
@useResult
$Res call({
 List<BudgetStatusOut> budgets
});




}
/// @nodoc
class _$BudgetsStatusOutCopyWithImpl<$Res>
    implements $BudgetsStatusOutCopyWith<$Res> {
  _$BudgetsStatusOutCopyWithImpl(this._self, this._then);

  final BudgetsStatusOut _self;
  final $Res Function(BudgetsStatusOut) _then;

/// Create a copy of BudgetsStatusOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? budgets = null,}) {
  return _then(BudgetsStatusOut(
budgets: null == budgets ? _self.budgets : budgets // ignore: cast_nullable_to_non_nullable
as List<BudgetStatusOut>,
  ));
}

}


/// Adds pattern-matching-related methods to [BudgetsStatusOut].
extension BudgetsStatusOutPatterns on BudgetsStatusOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BudgetsStatusOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BudgetsStatusOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BudgetsStatusOut value)  $default,){
final _that = this;
switch (_that) {
case _BudgetsStatusOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BudgetsStatusOut value)?  $default,){
final _that = this;
switch (_that) {
case _BudgetsStatusOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<BudgetStatusOut> budgets)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BudgetsStatusOut() when $default != null:
return $default(_that.budgets);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<BudgetStatusOut> budgets)  $default,) {final _that = this;
switch (_that) {
case _BudgetsStatusOut():
return $default(_that.budgets);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<BudgetStatusOut> budgets)?  $default,) {final _that = this;
switch (_that) {
case _BudgetsStatusOut() when $default != null:
return $default(_that.budgets);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BudgetsStatusOut implements BudgetsStatusOut {
  const _BudgetsStatusOut({ List<BudgetStatusOut> budgets = const <BudgetStatusOut>[]}): _budgets = budgets;
  factory _BudgetsStatusOut.fromJson(Map<String, dynamic> json) => _$BudgetsStatusOutFromJson(json);

 final  List<BudgetStatusOut> _budgets;
@override@JsonKey() List<BudgetStatusOut> get budgets {
  if (_budgets is EqualUnmodifiableListView) return _budgets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_budgets);
}


/// Create a copy of BudgetsStatusOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BudgetsStatusOutCopyWith<_BudgetsStatusOut> get copyWith => __$BudgetsStatusOutCopyWithImpl<_BudgetsStatusOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BudgetsStatusOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BudgetsStatusOut&&const DeepCollectionEquality().equals(other.budgets, _budgets));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_budgets));
}

@override
String toString() {
    return 'BudgetsStatusOut(budgets: $budgets)';
}


}

/// @nodoc
abstract mixin class _$BudgetsStatusOutCopyWith<$Res> implements $BudgetsStatusOutCopyWith<$Res> {
  factory _$BudgetsStatusOutCopyWith(_BudgetsStatusOut value, $Res Function(_BudgetsStatusOut) _then) = __$BudgetsStatusOutCopyWithImpl;
@override @useResult
$Res call({
 List<BudgetStatusOut> budgets
});




}
/// @nodoc
class __$BudgetsStatusOutCopyWithImpl<$Res>
    implements _$BudgetsStatusOutCopyWith<$Res> {
  __$BudgetsStatusOutCopyWithImpl(this._self, this._then);

  final _BudgetsStatusOut _self;
  final $Res Function(_BudgetsStatusOut) _then;

/// Create a copy of BudgetsStatusOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? budgets = null,}) {
  return _then(_BudgetsStatusOut(
budgets: null == budgets ? _self._budgets : budgets // ignore: cast_nullable_to_non_nullable
as List<BudgetStatusOut>,
  ));
}


}


/// @nodoc
mixin _$BudgetSetInput {

@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double get monthlyLimit; String get currency;
/// Create a copy of BudgetSetInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BudgetSetInputCopyWith<BudgetSetInput> get copyWith => _$BudgetSetInputCopyWithImpl<BudgetSetInput>(this as BudgetSetInput, _$identity);

  /// Serializes this BudgetSetInput to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BudgetSetInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BudgetSetInput&&(identical(other.monthlyLimit, _this.monthlyLimit) || other.monthlyLimit == _this.monthlyLimit)&&(identical(other.currency, _this.currency) || other.currency == _this.currency));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BudgetSetInput;
  return Object.hash(runtimeType,_this.monthlyLimit,_this.currency);
}

@override
String toString() {
  final _this = this as BudgetSetInput;
  return 'BudgetSetInput(monthlyLimit: ${_this.monthlyLimit}, currency: ${_this.currency})';
}


}

/// @nodoc
abstract mixin class $BudgetSetInputCopyWith<$Res>  {
  factory $BudgetSetInputCopyWith(BudgetSetInput value, $Res Function(BudgetSetInput) _then) = _$BudgetSetInputCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double monthlyLimit, String currency
});




}
/// @nodoc
class _$BudgetSetInputCopyWithImpl<$Res>
    implements $BudgetSetInputCopyWith<$Res> {
  _$BudgetSetInputCopyWithImpl(this._self, this._then);

  final BudgetSetInput _self;
  final $Res Function(BudgetSetInput) _then;

/// Create a copy of BudgetSetInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? monthlyLimit = null,Object? currency = null,}) {
  return _then(BudgetSetInput(
monthlyLimit: null == monthlyLimit ? _self.monthlyLimit : monthlyLimit // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BudgetSetInput].
extension BudgetSetInputPatterns on BudgetSetInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BudgetSetInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BudgetSetInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BudgetSetInput value)  $default,){
final _that = this;
switch (_that) {
case _BudgetSetInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BudgetSetInput value)?  $default,){
final _that = this;
switch (_that) {
case _BudgetSetInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double monthlyLimit,  String currency)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BudgetSetInput() when $default != null:
return $default(_that.monthlyLimit,_that.currency);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double monthlyLimit,  String currency)  $default,) {final _that = this;
switch (_that) {
case _BudgetSetInput():
return $default(_that.monthlyLimit,_that.currency);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)  double monthlyLimit,  String currency)?  $default,) {final _that = this;
switch (_that) {
case _BudgetSetInput() when $default != null:
return $default(_that.monthlyLimit,_that.currency);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BudgetSetInput implements BudgetSetInput {
  const _BudgetSetInput({@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) required this.monthlyLimit, required this.currency});
  factory _BudgetSetInput.fromJson(Map<String, dynamic> json) => _$BudgetSetInputFromJson(json);

@override@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) final  double monthlyLimit;
@override final  String currency;

/// Create a copy of BudgetSetInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BudgetSetInputCopyWith<_BudgetSetInput> get copyWith => __$BudgetSetInputCopyWithImpl<_BudgetSetInput>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BudgetSetInputToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BudgetSetInput&&(identical(other.monthlyLimit, monthlyLimit) || other.monthlyLimit == monthlyLimit)&&(identical(other.currency, currency) || other.currency == currency));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,monthlyLimit,currency);
}

@override
String toString() {
    return 'BudgetSetInput(monthlyLimit: $monthlyLimit, currency: $currency)';
}


}

/// @nodoc
abstract mixin class _$BudgetSetInputCopyWith<$Res> implements $BudgetSetInputCopyWith<$Res> {
  factory _$BudgetSetInputCopyWith(_BudgetSetInput value, $Res Function(_BudgetSetInput) _then) = __$BudgetSetInputCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double monthlyLimit, String currency
});




}
/// @nodoc
class __$BudgetSetInputCopyWithImpl<$Res>
    implements _$BudgetSetInputCopyWith<$Res> {
  __$BudgetSetInputCopyWithImpl(this._self, this._then);

  final _BudgetSetInput _self;
  final $Res Function(_BudgetSetInput) _then;

/// Create a copy of BudgetSetInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? monthlyLimit = null,Object? currency = null,}) {
  return _then(_BudgetSetInput(
monthlyLimit: null == monthlyLimit ? _self.monthlyLimit : monthlyLimit // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$BudgetsSetInput {

 List<BudgetSetInput> get budgets;
/// Create a copy of BudgetsSetInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BudgetsSetInputCopyWith<BudgetsSetInput> get copyWith => _$BudgetsSetInputCopyWithImpl<BudgetsSetInput>(this as BudgetsSetInput, _$identity);

  /// Serializes this BudgetsSetInput to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BudgetsSetInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BudgetsSetInput&&const DeepCollectionEquality().equals(other.budgets, _this.budgets));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BudgetsSetInput;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.budgets));
}

@override
String toString() {
  final _this = this as BudgetsSetInput;
  return 'BudgetsSetInput(budgets: ${_this.budgets})';
}


}

/// @nodoc
abstract mixin class $BudgetsSetInputCopyWith<$Res>  {
  factory $BudgetsSetInputCopyWith(BudgetsSetInput value, $Res Function(BudgetsSetInput) _then) = _$BudgetsSetInputCopyWithImpl;
@useResult
$Res call({
 List<BudgetSetInput> budgets
});




}
/// @nodoc
class _$BudgetsSetInputCopyWithImpl<$Res>
    implements $BudgetsSetInputCopyWith<$Res> {
  _$BudgetsSetInputCopyWithImpl(this._self, this._then);

  final BudgetsSetInput _self;
  final $Res Function(BudgetsSetInput) _then;

/// Create a copy of BudgetsSetInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? budgets = null,}) {
  return _then(BudgetsSetInput(
budgets: null == budgets ? _self.budgets : budgets // ignore: cast_nullable_to_non_nullable
as List<BudgetSetInput>,
  ));
}

}


/// Adds pattern-matching-related methods to [BudgetsSetInput].
extension BudgetsSetInputPatterns on BudgetsSetInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BudgetsSetInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BudgetsSetInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BudgetsSetInput value)  $default,){
final _that = this;
switch (_that) {
case _BudgetsSetInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BudgetsSetInput value)?  $default,){
final _that = this;
switch (_that) {
case _BudgetsSetInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<BudgetSetInput> budgets)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BudgetsSetInput() when $default != null:
return $default(_that.budgets);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<BudgetSetInput> budgets)  $default,) {final _that = this;
switch (_that) {
case _BudgetsSetInput():
return $default(_that.budgets);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<BudgetSetInput> budgets)?  $default,) {final _that = this;
switch (_that) {
case _BudgetsSetInput() when $default != null:
return $default(_that.budgets);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BudgetsSetInput implements BudgetsSetInput {
  const _BudgetsSetInput({ List<BudgetSetInput> budgets = const <BudgetSetInput>[]}): _budgets = budgets;
  factory _BudgetsSetInput.fromJson(Map<String, dynamic> json) => _$BudgetsSetInputFromJson(json);

 final  List<BudgetSetInput> _budgets;
@override@JsonKey() List<BudgetSetInput> get budgets {
  if (_budgets is EqualUnmodifiableListView) return _budgets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_budgets);
}


/// Create a copy of BudgetsSetInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BudgetsSetInputCopyWith<_BudgetsSetInput> get copyWith => __$BudgetsSetInputCopyWithImpl<_BudgetsSetInput>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BudgetsSetInputToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BudgetsSetInput&&const DeepCollectionEquality().equals(other.budgets, _budgets));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_budgets));
}

@override
String toString() {
    return 'BudgetsSetInput(budgets: $budgets)';
}


}

/// @nodoc
abstract mixin class _$BudgetsSetInputCopyWith<$Res> implements $BudgetsSetInputCopyWith<$Res> {
  factory _$BudgetsSetInputCopyWith(_BudgetsSetInput value, $Res Function(_BudgetsSetInput) _then) = __$BudgetsSetInputCopyWithImpl;
@override @useResult
$Res call({
 List<BudgetSetInput> budgets
});




}
/// @nodoc
class __$BudgetsSetInputCopyWithImpl<$Res>
    implements _$BudgetsSetInputCopyWith<$Res> {
  __$BudgetsSetInputCopyWithImpl(this._self, this._then);

  final _BudgetsSetInput _self;
  final $Res Function(_BudgetsSetInput) _then;

/// Create a copy of BudgetsSetInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? budgets = null,}) {
  return _then(_BudgetsSetInput(
budgets: null == budgets ? _self._budgets : budgets // ignore: cast_nullable_to_non_nullable
as List<BudgetSetInput>,
  ));
}


}


/// @nodoc
mixin _$SubscriptionSavedView {

 String get key; String get label; String get search; String get category; String get status; String get due; bool get risk; String get sortKey; bool get sortAsc;
/// Create a copy of SubscriptionSavedView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscriptionSavedViewCopyWith<SubscriptionSavedView> get copyWith => _$SubscriptionSavedViewCopyWithImpl<SubscriptionSavedView>(this as SubscriptionSavedView, _$identity);

  /// Serializes this SubscriptionSavedView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SubscriptionSavedView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionSavedView&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.search, _this.search) || other.search == _this.search)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.due, _this.due) || other.due == _this.due)&&(identical(other.risk, _this.risk) || other.risk == _this.risk)&&(identical(other.sortKey, _this.sortKey) || other.sortKey == _this.sortKey)&&(identical(other.sortAsc, _this.sortAsc) || other.sortAsc == _this.sortAsc));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SubscriptionSavedView;
  return Object.hash(runtimeType,_this.key,_this.label,_this.search,_this.category,_this.status,_this.due,_this.risk,_this.sortKey,_this.sortAsc);
}

@override
String toString() {
  final _this = this as SubscriptionSavedView;
  return 'SubscriptionSavedView(key: ${_this.key}, label: ${_this.label}, search: ${_this.search}, category: ${_this.category}, status: ${_this.status}, due: ${_this.due}, risk: ${_this.risk}, sortKey: ${_this.sortKey}, sortAsc: ${_this.sortAsc})';
}


}

/// @nodoc
abstract mixin class $SubscriptionSavedViewCopyWith<$Res>  {
  factory $SubscriptionSavedViewCopyWith(SubscriptionSavedView value, $Res Function(SubscriptionSavedView) _then) = _$SubscriptionSavedViewCopyWithImpl;
@useResult
$Res call({
 String key, String label, String search, String category, String status, String due, bool risk, String sortKey, bool sortAsc
});




}
/// @nodoc
class _$SubscriptionSavedViewCopyWithImpl<$Res>
    implements $SubscriptionSavedViewCopyWith<$Res> {
  _$SubscriptionSavedViewCopyWithImpl(this._self, this._then);

  final SubscriptionSavedView _self;
  final $Res Function(SubscriptionSavedView) _then;

/// Create a copy of SubscriptionSavedView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? label = null,Object? search = null,Object? category = null,Object? status = null,Object? due = null,Object? risk = null,Object? sortKey = null,Object? sortAsc = null,}) {
  return _then(SubscriptionSavedView(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,due: null == due ? _self.due : due // ignore: cast_nullable_to_non_nullable
as String,risk: null == risk ? _self.risk : risk // ignore: cast_nullable_to_non_nullable
as bool,sortKey: null == sortKey ? _self.sortKey : sortKey // ignore: cast_nullable_to_non_nullable
as String,sortAsc: null == sortAsc ? _self.sortAsc : sortAsc // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SubscriptionSavedView].
extension SubscriptionSavedViewPatterns on SubscriptionSavedView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubscriptionSavedView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubscriptionSavedView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubscriptionSavedView value)  $default,){
final _that = this;
switch (_that) {
case _SubscriptionSavedView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubscriptionSavedView value)?  $default,){
final _that = this;
switch (_that) {
case _SubscriptionSavedView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String label,  String search,  String category,  String status,  String due,  bool risk,  String sortKey,  bool sortAsc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubscriptionSavedView() when $default != null:
return $default(_that.key,_that.label,_that.search,_that.category,_that.status,_that.due,_that.risk,_that.sortKey,_that.sortAsc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String label,  String search,  String category,  String status,  String due,  bool risk,  String sortKey,  bool sortAsc)  $default,) {final _that = this;
switch (_that) {
case _SubscriptionSavedView():
return $default(_that.key,_that.label,_that.search,_that.category,_that.status,_that.due,_that.risk,_that.sortKey,_that.sortAsc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String label,  String search,  String category,  String status,  String due,  bool risk,  String sortKey,  bool sortAsc)?  $default,) {final _that = this;
switch (_that) {
case _SubscriptionSavedView() when $default != null:
return $default(_that.key,_that.label,_that.search,_that.category,_that.status,_that.due,_that.risk,_that.sortKey,_that.sortAsc);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubscriptionSavedView implements SubscriptionSavedView {
  const _SubscriptionSavedView({required this.key, required this.label, this.search = '', this.category = '', this.status = 'all', this.due = '', this.risk = false, this.sortKey = 'nextBilling', this.sortAsc = true});
  factory _SubscriptionSavedView.fromJson(Map<String, dynamic> json) => _$SubscriptionSavedViewFromJson(json);

@override final  String key;
@override final  String label;
@override@JsonKey() final  String search;
@override@JsonKey() final  String category;
@override@JsonKey() final  String status;
@override@JsonKey() final  String due;
@override@JsonKey() final  bool risk;
@override@JsonKey() final  String sortKey;
@override@JsonKey() final  bool sortAsc;

/// Create a copy of SubscriptionSavedView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubscriptionSavedViewCopyWith<_SubscriptionSavedView> get copyWith => __$SubscriptionSavedViewCopyWithImpl<_SubscriptionSavedView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubscriptionSavedViewToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubscriptionSavedView&&(identical(other.key, key) || other.key == key)&&(identical(other.label, label) || other.label == label)&&(identical(other.search, search) || other.search == search)&&(identical(other.category, category) || other.category == category)&&(identical(other.status, status) || other.status == status)&&(identical(other.due, due) || other.due == due)&&(identical(other.risk, risk) || other.risk == risk)&&(identical(other.sortKey, sortKey) || other.sortKey == sortKey)&&(identical(other.sortAsc, sortAsc) || other.sortAsc == sortAsc));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,key,label,search,category,status,due,risk,sortKey,sortAsc);
}

@override
String toString() {
    return 'SubscriptionSavedView(key: $key, label: $label, search: $search, category: $category, status: $status, due: $due, risk: $risk, sortKey: $sortKey, sortAsc: $sortAsc)';
}


}

/// @nodoc
abstract mixin class _$SubscriptionSavedViewCopyWith<$Res> implements $SubscriptionSavedViewCopyWith<$Res> {
  factory _$SubscriptionSavedViewCopyWith(_SubscriptionSavedView value, $Res Function(_SubscriptionSavedView) _then) = __$SubscriptionSavedViewCopyWithImpl;
@override @useResult
$Res call({
 String key, String label, String search, String category, String status, String due, bool risk, String sortKey, bool sortAsc
});




}
/// @nodoc
class __$SubscriptionSavedViewCopyWithImpl<$Res>
    implements _$SubscriptionSavedViewCopyWith<$Res> {
  __$SubscriptionSavedViewCopyWithImpl(this._self, this._then);

  final _SubscriptionSavedView _self;
  final $Res Function(_SubscriptionSavedView) _then;

/// Create a copy of SubscriptionSavedView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? label = null,Object? search = null,Object? category = null,Object? status = null,Object? due = null,Object? risk = null,Object? sortKey = null,Object? sortAsc = null,}) {
  return _then(_SubscriptionSavedView(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,due: null == due ? _self.due : due // ignore: cast_nullable_to_non_nullable
as String,risk: null == risk ? _self.risk : risk // ignore: cast_nullable_to_non_nullable
as bool,sortKey: null == sortKey ? _self.sortKey : sortKey // ignore: cast_nullable_to_non_nullable
as String,sortAsc: null == sortAsc ? _self.sortAsc : sortAsc // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$SubscriptionBulkReminderRequest {

 List<String> get subscriptionIds;@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? get reminderAt; String get note;
/// Create a copy of SubscriptionBulkReminderRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscriptionBulkReminderRequestCopyWith<SubscriptionBulkReminderRequest> get copyWith => _$SubscriptionBulkReminderRequestCopyWithImpl<SubscriptionBulkReminderRequest>(this as SubscriptionBulkReminderRequest, _$identity);

  /// Serializes this SubscriptionBulkReminderRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SubscriptionBulkReminderRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionBulkReminderRequest&&const DeepCollectionEquality().equals(other.subscriptionIds, _this.subscriptionIds)&&(identical(other.reminderAt, _this.reminderAt) || other.reminderAt == _this.reminderAt)&&(identical(other.note, _this.note) || other.note == _this.note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SubscriptionBulkReminderRequest;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.subscriptionIds),_this.reminderAt,_this.note);
}

@override
String toString() {
  final _this = this as SubscriptionBulkReminderRequest;
  return 'SubscriptionBulkReminderRequest(subscriptionIds: ${_this.subscriptionIds}, reminderAt: ${_this.reminderAt}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $SubscriptionBulkReminderRequestCopyWith<$Res>  {
  factory $SubscriptionBulkReminderRequestCopyWith(SubscriptionBulkReminderRequest value, $Res Function(SubscriptionBulkReminderRequest) _then) = _$SubscriptionBulkReminderRequestCopyWithImpl;
@useResult
$Res call({
 List<String> subscriptionIds,@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? reminderAt, String note
});




}
/// @nodoc
class _$SubscriptionBulkReminderRequestCopyWithImpl<$Res>
    implements $SubscriptionBulkReminderRequestCopyWith<$Res> {
  _$SubscriptionBulkReminderRequestCopyWithImpl(this._self, this._then);

  final SubscriptionBulkReminderRequest _self;
  final $Res Function(SubscriptionBulkReminderRequest) _then;

/// Create a copy of SubscriptionBulkReminderRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? subscriptionIds = null,Object? reminderAt = freezed,Object? note = null,}) {
  return _then(SubscriptionBulkReminderRequest(
subscriptionIds: null == subscriptionIds ? _self.subscriptionIds : subscriptionIds // ignore: cast_nullable_to_non_nullable
as List<String>,reminderAt: freezed == reminderAt ? _self.reminderAt : reminderAt // ignore: cast_nullable_to_non_nullable
as DateTime?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SubscriptionBulkReminderRequest].
extension SubscriptionBulkReminderRequestPatterns on SubscriptionBulkReminderRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubscriptionBulkReminderRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubscriptionBulkReminderRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubscriptionBulkReminderRequest value)  $default,){
final _that = this;
switch (_that) {
case _SubscriptionBulkReminderRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubscriptionBulkReminderRequest value)?  $default,){
final _that = this;
switch (_that) {
case _SubscriptionBulkReminderRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> subscriptionIds, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? reminderAt,  String note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubscriptionBulkReminderRequest() when $default != null:
return $default(_that.subscriptionIds,_that.reminderAt,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> subscriptionIds, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? reminderAt,  String note)  $default,) {final _that = this;
switch (_that) {
case _SubscriptionBulkReminderRequest():
return $default(_that.subscriptionIds,_that.reminderAt,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> subscriptionIds, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull)  DateTime? reminderAt,  String note)?  $default,) {final _that = this;
switch (_that) {
case _SubscriptionBulkReminderRequest() when $default != null:
return $default(_that.subscriptionIds,_that.reminderAt,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubscriptionBulkReminderRequest implements SubscriptionBulkReminderRequest {
  const _SubscriptionBulkReminderRequest({required  List<String> subscriptionIds, @JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) this.reminderAt, this.note = ''}): _subscriptionIds = subscriptionIds;
  factory _SubscriptionBulkReminderRequest.fromJson(Map<String, dynamic> json) => _$SubscriptionBulkReminderRequestFromJson(json);

 final  List<String> _subscriptionIds;
@override List<String> get subscriptionIds {
  if (_subscriptionIds is EqualUnmodifiableListView) return _subscriptionIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subscriptionIds);
}

@override@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) final  DateTime? reminderAt;
@override@JsonKey() final  String note;

/// Create a copy of SubscriptionBulkReminderRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubscriptionBulkReminderRequestCopyWith<_SubscriptionBulkReminderRequest> get copyWith => __$SubscriptionBulkReminderRequestCopyWithImpl<_SubscriptionBulkReminderRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubscriptionBulkReminderRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubscriptionBulkReminderRequest&&const DeepCollectionEquality().equals(other.subscriptionIds, _subscriptionIds)&&(identical(other.reminderAt, reminderAt) || other.reminderAt == reminderAt)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_subscriptionIds),reminderAt,note);
}

@override
String toString() {
    return 'SubscriptionBulkReminderRequest(subscriptionIds: $subscriptionIds, reminderAt: $reminderAt, note: $note)';
}


}

/// @nodoc
abstract mixin class _$SubscriptionBulkReminderRequestCopyWith<$Res> implements $SubscriptionBulkReminderRequestCopyWith<$Res> {
  factory _$SubscriptionBulkReminderRequestCopyWith(_SubscriptionBulkReminderRequest value, $Res Function(_SubscriptionBulkReminderRequest) _then) = __$SubscriptionBulkReminderRequestCopyWithImpl;
@override @useResult
$Res call({
 List<String> subscriptionIds,@JsonKey(fromJson: _nullableDateTimeFromJsonLocal, toJson: apiDateTimeOrNull) DateTime? reminderAt, String note
});




}
/// @nodoc
class __$SubscriptionBulkReminderRequestCopyWithImpl<$Res>
    implements _$SubscriptionBulkReminderRequestCopyWith<$Res> {
  __$SubscriptionBulkReminderRequestCopyWithImpl(this._self, this._then);

  final _SubscriptionBulkReminderRequest _self;
  final $Res Function(_SubscriptionBulkReminderRequest) _then;

/// Create a copy of SubscriptionBulkReminderRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? subscriptionIds = null,Object? reminderAt = freezed,Object? note = null,}) {
  return _then(_SubscriptionBulkReminderRequest(
subscriptionIds: null == subscriptionIds ? _self._subscriptionIds : subscriptionIds // ignore: cast_nullable_to_non_nullable
as List<String>,reminderAt: freezed == reminderAt ? _self.reminderAt : reminderAt // ignore: cast_nullable_to_non_nullable
as DateTime?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SubscriptionBulkReminderResponse {

 int get count;
/// Create a copy of SubscriptionBulkReminderResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscriptionBulkReminderResponseCopyWith<SubscriptionBulkReminderResponse> get copyWith => _$SubscriptionBulkReminderResponseCopyWithImpl<SubscriptionBulkReminderResponse>(this as SubscriptionBulkReminderResponse, _$identity);

  /// Serializes this SubscriptionBulkReminderResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SubscriptionBulkReminderResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionBulkReminderResponse&&(identical(other.count, _this.count) || other.count == _this.count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SubscriptionBulkReminderResponse;
  return Object.hash(runtimeType,_this.count);
}

@override
String toString() {
  final _this = this as SubscriptionBulkReminderResponse;
  return 'SubscriptionBulkReminderResponse(count: ${_this.count})';
}


}

/// @nodoc
abstract mixin class $SubscriptionBulkReminderResponseCopyWith<$Res>  {
  factory $SubscriptionBulkReminderResponseCopyWith(SubscriptionBulkReminderResponse value, $Res Function(SubscriptionBulkReminderResponse) _then) = _$SubscriptionBulkReminderResponseCopyWithImpl;
@useResult
$Res call({
 int count
});




}
/// @nodoc
class _$SubscriptionBulkReminderResponseCopyWithImpl<$Res>
    implements $SubscriptionBulkReminderResponseCopyWith<$Res> {
  _$SubscriptionBulkReminderResponseCopyWithImpl(this._self, this._then);

  final SubscriptionBulkReminderResponse _self;
  final $Res Function(SubscriptionBulkReminderResponse) _then;

/// Create a copy of SubscriptionBulkReminderResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,}) {
  return _then(SubscriptionBulkReminderResponse(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SubscriptionBulkReminderResponse].
extension SubscriptionBulkReminderResponsePatterns on SubscriptionBulkReminderResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubscriptionBulkReminderResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubscriptionBulkReminderResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubscriptionBulkReminderResponse value)  $default,){
final _that = this;
switch (_that) {
case _SubscriptionBulkReminderResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubscriptionBulkReminderResponse value)?  $default,){
final _that = this;
switch (_that) {
case _SubscriptionBulkReminderResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubscriptionBulkReminderResponse() when $default != null:
return $default(_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count)  $default,) {final _that = this;
switch (_that) {
case _SubscriptionBulkReminderResponse():
return $default(_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count)?  $default,) {final _that = this;
switch (_that) {
case _SubscriptionBulkReminderResponse() when $default != null:
return $default(_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubscriptionBulkReminderResponse implements SubscriptionBulkReminderResponse {
  const _SubscriptionBulkReminderResponse({this.count = 0});
  factory _SubscriptionBulkReminderResponse.fromJson(Map<String, dynamic> json) => _$SubscriptionBulkReminderResponseFromJson(json);

@override@JsonKey() final  int count;

/// Create a copy of SubscriptionBulkReminderResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubscriptionBulkReminderResponseCopyWith<_SubscriptionBulkReminderResponse> get copyWith => __$SubscriptionBulkReminderResponseCopyWithImpl<_SubscriptionBulkReminderResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubscriptionBulkReminderResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubscriptionBulkReminderResponse&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,count);
}

@override
String toString() {
    return 'SubscriptionBulkReminderResponse(count: $count)';
}


}

/// @nodoc
abstract mixin class _$SubscriptionBulkReminderResponseCopyWith<$Res> implements $SubscriptionBulkReminderResponseCopyWith<$Res> {
  factory _$SubscriptionBulkReminderResponseCopyWith(_SubscriptionBulkReminderResponse value, $Res Function(_SubscriptionBulkReminderResponse) _then) = __$SubscriptionBulkReminderResponseCopyWithImpl;
@override @useResult
$Res call({
 int count
});




}
/// @nodoc
class __$SubscriptionBulkReminderResponseCopyWithImpl<$Res>
    implements _$SubscriptionBulkReminderResponseCopyWith<$Res> {
  __$SubscriptionBulkReminderResponseCopyWithImpl(this._self, this._then);

  final _SubscriptionBulkReminderResponse _self;
  final $Res Function(_SubscriptionBulkReminderResponse) _then;

/// Create a copy of SubscriptionBulkReminderResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,}) {
  return _then(_SubscriptionBulkReminderResponse(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$SubscriptionExportRequest {

 SubscriptionExportFormat get format; String? get presetKey; List<String> get subscriptionIds; String? get search; String? get category; String? get status; String? get due; bool? get risk;
/// Create a copy of SubscriptionExportRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscriptionExportRequestCopyWith<SubscriptionExportRequest> get copyWith => _$SubscriptionExportRequestCopyWithImpl<SubscriptionExportRequest>(this as SubscriptionExportRequest, _$identity);

  /// Serializes this SubscriptionExportRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SubscriptionExportRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionExportRequest&&(identical(other.format, _this.format) || other.format == _this.format)&&(identical(other.presetKey, _this.presetKey) || other.presetKey == _this.presetKey)&&const DeepCollectionEquality().equals(other.subscriptionIds, _this.subscriptionIds)&&(identical(other.search, _this.search) || other.search == _this.search)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.due, _this.due) || other.due == _this.due)&&(identical(other.risk, _this.risk) || other.risk == _this.risk));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SubscriptionExportRequest;
  return Object.hash(runtimeType,_this.format,_this.presetKey,const DeepCollectionEquality().hash(_this.subscriptionIds),_this.search,_this.category,_this.status,_this.due,_this.risk);
}

@override
String toString() {
  final _this = this as SubscriptionExportRequest;
  return 'SubscriptionExportRequest(format: ${_this.format}, presetKey: ${_this.presetKey}, subscriptionIds: ${_this.subscriptionIds}, search: ${_this.search}, category: ${_this.category}, status: ${_this.status}, due: ${_this.due}, risk: ${_this.risk})';
}


}

/// @nodoc
abstract mixin class $SubscriptionExportRequestCopyWith<$Res>  {
  factory $SubscriptionExportRequestCopyWith(SubscriptionExportRequest value, $Res Function(SubscriptionExportRequest) _then) = _$SubscriptionExportRequestCopyWithImpl;
@useResult
$Res call({
 SubscriptionExportFormat format, String? presetKey, List<String> subscriptionIds, String? search, String? category, String? status, String? due, bool? risk
});




}
/// @nodoc
class _$SubscriptionExportRequestCopyWithImpl<$Res>
    implements $SubscriptionExportRequestCopyWith<$Res> {
  _$SubscriptionExportRequestCopyWithImpl(this._self, this._then);

  final SubscriptionExportRequest _self;
  final $Res Function(SubscriptionExportRequest) _then;

/// Create a copy of SubscriptionExportRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? format = null,Object? presetKey = freezed,Object? subscriptionIds = null,Object? search = freezed,Object? category = freezed,Object? status = freezed,Object? due = freezed,Object? risk = freezed,}) {
  return _then(SubscriptionExportRequest(
format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as SubscriptionExportFormat,presetKey: freezed == presetKey ? _self.presetKey : presetKey // ignore: cast_nullable_to_non_nullable
as String?,subscriptionIds: null == subscriptionIds ? _self.subscriptionIds : subscriptionIds // ignore: cast_nullable_to_non_nullable
as List<String>,search: freezed == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,due: freezed == due ? _self.due : due // ignore: cast_nullable_to_non_nullable
as String?,risk: freezed == risk ? _self.risk : risk // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [SubscriptionExportRequest].
extension SubscriptionExportRequestPatterns on SubscriptionExportRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubscriptionExportRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubscriptionExportRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubscriptionExportRequest value)  $default,){
final _that = this;
switch (_that) {
case _SubscriptionExportRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubscriptionExportRequest value)?  $default,){
final _that = this;
switch (_that) {
case _SubscriptionExportRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SubscriptionExportFormat format,  String? presetKey,  List<String> subscriptionIds,  String? search,  String? category,  String? status,  String? due,  bool? risk)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubscriptionExportRequest() when $default != null:
return $default(_that.format,_that.presetKey,_that.subscriptionIds,_that.search,_that.category,_that.status,_that.due,_that.risk);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SubscriptionExportFormat format,  String? presetKey,  List<String> subscriptionIds,  String? search,  String? category,  String? status,  String? due,  bool? risk)  $default,) {final _that = this;
switch (_that) {
case _SubscriptionExportRequest():
return $default(_that.format,_that.presetKey,_that.subscriptionIds,_that.search,_that.category,_that.status,_that.due,_that.risk);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SubscriptionExportFormat format,  String? presetKey,  List<String> subscriptionIds,  String? search,  String? category,  String? status,  String? due,  bool? risk)?  $default,) {final _that = this;
switch (_that) {
case _SubscriptionExportRequest() when $default != null:
return $default(_that.format,_that.presetKey,_that.subscriptionIds,_that.search,_that.category,_that.status,_that.due,_that.risk);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubscriptionExportRequest implements SubscriptionExportRequest {
  const _SubscriptionExportRequest({this.format = SubscriptionExportFormat.csv, this.presetKey,  List<String> subscriptionIds = const <String>[], this.search, this.category, this.status, this.due, this.risk}): _subscriptionIds = subscriptionIds;
  factory _SubscriptionExportRequest.fromJson(Map<String, dynamic> json) => _$SubscriptionExportRequestFromJson(json);

@override@JsonKey() final  SubscriptionExportFormat format;
@override final  String? presetKey;
 final  List<String> _subscriptionIds;
@override@JsonKey() List<String> get subscriptionIds {
  if (_subscriptionIds is EqualUnmodifiableListView) return _subscriptionIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subscriptionIds);
}

@override final  String? search;
@override final  String? category;
@override final  String? status;
@override final  String? due;
@override final  bool? risk;

/// Create a copy of SubscriptionExportRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubscriptionExportRequestCopyWith<_SubscriptionExportRequest> get copyWith => __$SubscriptionExportRequestCopyWithImpl<_SubscriptionExportRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubscriptionExportRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubscriptionExportRequest&&(identical(other.format, format) || other.format == format)&&(identical(other.presetKey, presetKey) || other.presetKey == presetKey)&&const DeepCollectionEquality().equals(other.subscriptionIds, _subscriptionIds)&&(identical(other.search, search) || other.search == search)&&(identical(other.category, category) || other.category == category)&&(identical(other.status, status) || other.status == status)&&(identical(other.due, due) || other.due == due)&&(identical(other.risk, risk) || other.risk == risk));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,format,presetKey,const DeepCollectionEquality().hash(_subscriptionIds),search,category,status,due,risk);
}

@override
String toString() {
    return 'SubscriptionExportRequest(format: $format, presetKey: $presetKey, subscriptionIds: $subscriptionIds, search: $search, category: $category, status: $status, due: $due, risk: $risk)';
}


}

/// @nodoc
abstract mixin class _$SubscriptionExportRequestCopyWith<$Res> implements $SubscriptionExportRequestCopyWith<$Res> {
  factory _$SubscriptionExportRequestCopyWith(_SubscriptionExportRequest value, $Res Function(_SubscriptionExportRequest) _then) = __$SubscriptionExportRequestCopyWithImpl;
@override @useResult
$Res call({
 SubscriptionExportFormat format, String? presetKey, List<String> subscriptionIds, String? search, String? category, String? status, String? due, bool? risk
});




}
/// @nodoc
class __$SubscriptionExportRequestCopyWithImpl<$Res>
    implements _$SubscriptionExportRequestCopyWith<$Res> {
  __$SubscriptionExportRequestCopyWithImpl(this._self, this._then);

  final _SubscriptionExportRequest _self;
  final $Res Function(_SubscriptionExportRequest) _then;

/// Create a copy of SubscriptionExportRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? format = null,Object? presetKey = freezed,Object? subscriptionIds = null,Object? search = freezed,Object? category = freezed,Object? status = freezed,Object? due = freezed,Object? risk = freezed,}) {
  return _then(_SubscriptionExportRequest(
format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as SubscriptionExportFormat,presetKey: freezed == presetKey ? _self.presetKey : presetKey // ignore: cast_nullable_to_non_nullable
as String?,subscriptionIds: null == subscriptionIds ? _self._subscriptionIds : subscriptionIds // ignore: cast_nullable_to_non_nullable
as List<String>,search: freezed == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,due: freezed == due ? _self.due : due // ignore: cast_nullable_to_non_nullable
as String?,risk: freezed == risk ? _self.risk : risk // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$SubscriptionExportResponse {

 String get filename; String get mimeType; String get content;
/// Create a copy of SubscriptionExportResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscriptionExportResponseCopyWith<SubscriptionExportResponse> get copyWith => _$SubscriptionExportResponseCopyWithImpl<SubscriptionExportResponse>(this as SubscriptionExportResponse, _$identity);

  /// Serializes this SubscriptionExportResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SubscriptionExportResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionExportResponse&&(identical(other.filename, _this.filename) || other.filename == _this.filename)&&(identical(other.mimeType, _this.mimeType) || other.mimeType == _this.mimeType)&&(identical(other.content, _this.content) || other.content == _this.content));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SubscriptionExportResponse;
  return Object.hash(runtimeType,_this.filename,_this.mimeType,_this.content);
}

@override
String toString() {
  final _this = this as SubscriptionExportResponse;
  return 'SubscriptionExportResponse(filename: ${_this.filename}, mimeType: ${_this.mimeType}, content: ${_this.content})';
}


}

/// @nodoc
abstract mixin class $SubscriptionExportResponseCopyWith<$Res>  {
  factory $SubscriptionExportResponseCopyWith(SubscriptionExportResponse value, $Res Function(SubscriptionExportResponse) _then) = _$SubscriptionExportResponseCopyWithImpl;
@useResult
$Res call({
 String filename, String mimeType, String content
});




}
/// @nodoc
class _$SubscriptionExportResponseCopyWithImpl<$Res>
    implements $SubscriptionExportResponseCopyWith<$Res> {
  _$SubscriptionExportResponseCopyWithImpl(this._self, this._then);

  final SubscriptionExportResponse _self;
  final $Res Function(SubscriptionExportResponse) _then;

/// Create a copy of SubscriptionExportResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? filename = null,Object? mimeType = null,Object? content = null,}) {
  return _then(SubscriptionExportResponse(
filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,mimeType: null == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SubscriptionExportResponse].
extension SubscriptionExportResponsePatterns on SubscriptionExportResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubscriptionExportResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubscriptionExportResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubscriptionExportResponse value)  $default,){
final _that = this;
switch (_that) {
case _SubscriptionExportResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubscriptionExportResponse value)?  $default,){
final _that = this;
switch (_that) {
case _SubscriptionExportResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String filename,  String mimeType,  String content)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubscriptionExportResponse() when $default != null:
return $default(_that.filename,_that.mimeType,_that.content);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String filename,  String mimeType,  String content)  $default,) {final _that = this;
switch (_that) {
case _SubscriptionExportResponse():
return $default(_that.filename,_that.mimeType,_that.content);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String filename,  String mimeType,  String content)?  $default,) {final _that = this;
switch (_that) {
case _SubscriptionExportResponse() when $default != null:
return $default(_that.filename,_that.mimeType,_that.content);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubscriptionExportResponse implements SubscriptionExportResponse {
  const _SubscriptionExportResponse({required this.filename, required this.mimeType, required this.content});
  factory _SubscriptionExportResponse.fromJson(Map<String, dynamic> json) => _$SubscriptionExportResponseFromJson(json);

@override final  String filename;
@override final  String mimeType;
@override final  String content;

/// Create a copy of SubscriptionExportResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubscriptionExportResponseCopyWith<_SubscriptionExportResponse> get copyWith => __$SubscriptionExportResponseCopyWithImpl<_SubscriptionExportResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubscriptionExportResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubscriptionExportResponse&&(identical(other.filename, filename) || other.filename == filename)&&(identical(other.mimeType, mimeType) || other.mimeType == mimeType)&&(identical(other.content, content) || other.content == content));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,filename,mimeType,content);
}

@override
String toString() {
    return 'SubscriptionExportResponse(filename: $filename, mimeType: $mimeType, content: $content)';
}


}

/// @nodoc
abstract mixin class _$SubscriptionExportResponseCopyWith<$Res> implements $SubscriptionExportResponseCopyWith<$Res> {
  factory _$SubscriptionExportResponseCopyWith(_SubscriptionExportResponse value, $Res Function(_SubscriptionExportResponse) _then) = __$SubscriptionExportResponseCopyWithImpl;
@override @useResult
$Res call({
 String filename, String mimeType, String content
});




}
/// @nodoc
class __$SubscriptionExportResponseCopyWithImpl<$Res>
    implements _$SubscriptionExportResponseCopyWith<$Res> {
  __$SubscriptionExportResponseCopyWithImpl(this._self, this._then);

  final _SubscriptionExportResponse _self;
  final $Res Function(_SubscriptionExportResponse) _then;

/// Create a copy of SubscriptionExportResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? filename = null,Object? mimeType = null,Object? content = null,}) {
  return _then(_SubscriptionExportResponse(
filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,mimeType: null == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ImportPreview {

 List<String> get headers; List<List<String>> get rows; int get totalRows; Map<String, String> get autoMapping;
/// Create a copy of ImportPreview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportPreviewCopyWith<ImportPreview> get copyWith => _$ImportPreviewCopyWithImpl<ImportPreview>(this as ImportPreview, _$identity);

  /// Serializes this ImportPreview to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ImportPreview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportPreview&&const DeepCollectionEquality().equals(other.headers, _this.headers)&&const DeepCollectionEquality().equals(other.rows, _this.rows)&&(identical(other.totalRows, _this.totalRows) || other.totalRows == _this.totalRows)&&const DeepCollectionEquality().equals(other.autoMapping, _this.autoMapping));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ImportPreview;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.headers),const DeepCollectionEquality().hash(_this.rows),_this.totalRows,const DeepCollectionEquality().hash(_this.autoMapping));
}

@override
String toString() {
  final _this = this as ImportPreview;
  return 'ImportPreview(headers: ${_this.headers}, rows: ${_this.rows}, totalRows: ${_this.totalRows}, autoMapping: ${_this.autoMapping})';
}


}

/// @nodoc
abstract mixin class $ImportPreviewCopyWith<$Res>  {
  factory $ImportPreviewCopyWith(ImportPreview value, $Res Function(ImportPreview) _then) = _$ImportPreviewCopyWithImpl;
@useResult
$Res call({
 List<String> headers, List<List<String>> rows, int totalRows, Map<String, String> autoMapping
});




}
/// @nodoc
class _$ImportPreviewCopyWithImpl<$Res>
    implements $ImportPreviewCopyWith<$Res> {
  _$ImportPreviewCopyWithImpl(this._self, this._then);

  final ImportPreview _self;
  final $Res Function(ImportPreview) _then;

/// Create a copy of ImportPreview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? headers = null,Object? rows = null,Object? totalRows = null,Object? autoMapping = null,}) {
  return _then(ImportPreview(
headers: null == headers ? _self.headers : headers // ignore: cast_nullable_to_non_nullable
as List<String>,rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<List<String>>,totalRows: null == totalRows ? _self.totalRows : totalRows // ignore: cast_nullable_to_non_nullable
as int,autoMapping: null == autoMapping ? _self.autoMapping : autoMapping // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ImportPreview].
extension ImportPreviewPatterns on ImportPreview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportPreview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportPreview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportPreview value)  $default,){
final _that = this;
switch (_that) {
case _ImportPreview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportPreview value)?  $default,){
final _that = this;
switch (_that) {
case _ImportPreview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> headers,  List<List<String>> rows,  int totalRows,  Map<String, String> autoMapping)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportPreview() when $default != null:
return $default(_that.headers,_that.rows,_that.totalRows,_that.autoMapping);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> headers,  List<List<String>> rows,  int totalRows,  Map<String, String> autoMapping)  $default,) {final _that = this;
switch (_that) {
case _ImportPreview():
return $default(_that.headers,_that.rows,_that.totalRows,_that.autoMapping);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> headers,  List<List<String>> rows,  int totalRows,  Map<String, String> autoMapping)?  $default,) {final _that = this;
switch (_that) {
case _ImportPreview() when $default != null:
return $default(_that.headers,_that.rows,_that.totalRows,_that.autoMapping);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ImportPreview implements ImportPreview {
  const _ImportPreview({ List<String> headers = const <String>[],  List<List<String>> rows = const <List<String>>[], this.totalRows = 0,  Map<String, String> autoMapping = const <String, String>{}}): _headers = headers,_rows = rows,_autoMapping = autoMapping;
  factory _ImportPreview.fromJson(Map<String, dynamic> json) => _$ImportPreviewFromJson(json);

 final  List<String> _headers;
@override@JsonKey() List<String> get headers {
  if (_headers is EqualUnmodifiableListView) return _headers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_headers);
}

 final  List<List<String>> _rows;
@override@JsonKey() List<List<String>> get rows {
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rows);
}

@override@JsonKey() final  int totalRows;
 final  Map<String, String> _autoMapping;
@override@JsonKey() Map<String, String> get autoMapping {
  if (_autoMapping is EqualUnmodifiableMapView) return _autoMapping;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_autoMapping);
}


/// Create a copy of ImportPreview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportPreviewCopyWith<_ImportPreview> get copyWith => __$ImportPreviewCopyWithImpl<_ImportPreview>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImportPreviewToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportPreview&&const DeepCollectionEquality().equals(other.headers, _headers)&&const DeepCollectionEquality().equals(other.rows, _rows)&&(identical(other.totalRows, totalRows) || other.totalRows == totalRows)&&const DeepCollectionEquality().equals(other.autoMapping, _autoMapping));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_headers),const DeepCollectionEquality().hash(_rows),totalRows,const DeepCollectionEquality().hash(_autoMapping));
}

@override
String toString() {
    return 'ImportPreview(headers: $headers, rows: $rows, totalRows: $totalRows, autoMapping: $autoMapping)';
}


}

/// @nodoc
abstract mixin class _$ImportPreviewCopyWith<$Res> implements $ImportPreviewCopyWith<$Res> {
  factory _$ImportPreviewCopyWith(_ImportPreview value, $Res Function(_ImportPreview) _then) = __$ImportPreviewCopyWithImpl;
@override @useResult
$Res call({
 List<String> headers, List<List<String>> rows, int totalRows, Map<String, String> autoMapping
});




}
/// @nodoc
class __$ImportPreviewCopyWithImpl<$Res>
    implements _$ImportPreviewCopyWith<$Res> {
  __$ImportPreviewCopyWithImpl(this._self, this._then);

  final _ImportPreview _self;
  final $Res Function(_ImportPreview) _then;

/// Create a copy of ImportPreview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? headers = null,Object? rows = null,Object? totalRows = null,Object? autoMapping = null,}) {
  return _then(_ImportPreview(
headers: null == headers ? _self._headers : headers // ignore: cast_nullable_to_non_nullable
as List<String>,rows: null == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<List<String>>,totalRows: null == totalRows ? _self.totalRows : totalRows // ignore: cast_nullable_to_non_nullable
as int,autoMapping: null == autoMapping ? _self._autoMapping : autoMapping // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}


}


/// @nodoc
mixin _$ImportError {

 int get row; String get message;
/// Create a copy of ImportError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportErrorCopyWith<ImportError> get copyWith => _$ImportErrorCopyWithImpl<ImportError>(this as ImportError, _$identity);

  /// Serializes this ImportError to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ImportError;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportError&&(identical(other.row, _this.row) || other.row == _this.row)&&(identical(other.message, _this.message) || other.message == _this.message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ImportError;
  return Object.hash(runtimeType,_this.row,_this.message);
}

@override
String toString() {
  final _this = this as ImportError;
  return 'ImportError(row: ${_this.row}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $ImportErrorCopyWith<$Res>  {
  factory $ImportErrorCopyWith(ImportError value, $Res Function(ImportError) _then) = _$ImportErrorCopyWithImpl;
@useResult
$Res call({
 int row, String message
});




}
/// @nodoc
class _$ImportErrorCopyWithImpl<$Res>
    implements $ImportErrorCopyWith<$Res> {
  _$ImportErrorCopyWithImpl(this._self, this._then);

  final ImportError _self;
  final $Res Function(ImportError) _then;

/// Create a copy of ImportError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? row = null,Object? message = null,}) {
  return _then(ImportError(
row: null == row ? _self.row : row // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ImportError].
extension ImportErrorPatterns on ImportError {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportError value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportError() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportError value)  $default,){
final _that = this;
switch (_that) {
case _ImportError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportError value)?  $default,){
final _that = this;
switch (_that) {
case _ImportError() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int row,  String message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportError() when $default != null:
return $default(_that.row,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int row,  String message)  $default,) {final _that = this;
switch (_that) {
case _ImportError():
return $default(_that.row,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int row,  String message)?  $default,) {final _that = this;
switch (_that) {
case _ImportError() when $default != null:
return $default(_that.row,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ImportError implements ImportError {
  const _ImportError({required this.row, required this.message});
  factory _ImportError.fromJson(Map<String, dynamic> json) => _$ImportErrorFromJson(json);

@override final  int row;
@override final  String message;

/// Create a copy of ImportError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportErrorCopyWith<_ImportError> get copyWith => __$ImportErrorCopyWithImpl<_ImportError>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImportErrorToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportError&&(identical(other.row, row) || other.row == row)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,row,message);
}

@override
String toString() {
    return 'ImportError(row: $row, message: $message)';
}


}

/// @nodoc
abstract mixin class _$ImportErrorCopyWith<$Res> implements $ImportErrorCopyWith<$Res> {
  factory _$ImportErrorCopyWith(_ImportError value, $Res Function(_ImportError) _then) = __$ImportErrorCopyWithImpl;
@override @useResult
$Res call({
 int row, String message
});




}
/// @nodoc
class __$ImportErrorCopyWithImpl<$Res>
    implements _$ImportErrorCopyWith<$Res> {
  __$ImportErrorCopyWithImpl(this._self, this._then);

  final _ImportError _self;
  final $Res Function(_ImportError) _then;

/// Create a copy of ImportError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? row = null,Object? message = null,}) {
  return _then(_ImportError(
row: null == row ? _self.row : row // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SubscriptionsImportResult {

 int get created; int get failed; List<ImportError> get errors;
/// Create a copy of SubscriptionsImportResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscriptionsImportResultCopyWith<SubscriptionsImportResult> get copyWith => _$SubscriptionsImportResultCopyWithImpl<SubscriptionsImportResult>(this as SubscriptionsImportResult, _$identity);

  /// Serializes this SubscriptionsImportResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SubscriptionsImportResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionsImportResult&&(identical(other.created, _this.created) || other.created == _this.created)&&(identical(other.failed, _this.failed) || other.failed == _this.failed)&&const DeepCollectionEquality().equals(other.errors, _this.errors));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SubscriptionsImportResult;
  return Object.hash(runtimeType,_this.created,_this.failed,const DeepCollectionEquality().hash(_this.errors));
}

@override
String toString() {
  final _this = this as SubscriptionsImportResult;
  return 'SubscriptionsImportResult(created: ${_this.created}, failed: ${_this.failed}, errors: ${_this.errors})';
}


}

/// @nodoc
abstract mixin class $SubscriptionsImportResultCopyWith<$Res>  {
  factory $SubscriptionsImportResultCopyWith(SubscriptionsImportResult value, $Res Function(SubscriptionsImportResult) _then) = _$SubscriptionsImportResultCopyWithImpl;
@useResult
$Res call({
 int created, int failed, List<ImportError> errors
});




}
/// @nodoc
class _$SubscriptionsImportResultCopyWithImpl<$Res>
    implements $SubscriptionsImportResultCopyWith<$Res> {
  _$SubscriptionsImportResultCopyWithImpl(this._self, this._then);

  final SubscriptionsImportResult _self;
  final $Res Function(SubscriptionsImportResult) _then;

/// Create a copy of SubscriptionsImportResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? created = null,Object? failed = null,Object? errors = null,}) {
  return _then(SubscriptionsImportResult(
created: null == created ? _self.created : created // ignore: cast_nullable_to_non_nullable
as int,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as int,errors: null == errors ? _self.errors : errors // ignore: cast_nullable_to_non_nullable
as List<ImportError>,
  ));
}

}


/// Adds pattern-matching-related methods to [SubscriptionsImportResult].
extension SubscriptionsImportResultPatterns on SubscriptionsImportResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubscriptionsImportResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubscriptionsImportResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubscriptionsImportResult value)  $default,){
final _that = this;
switch (_that) {
case _SubscriptionsImportResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubscriptionsImportResult value)?  $default,){
final _that = this;
switch (_that) {
case _SubscriptionsImportResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int created,  int failed,  List<ImportError> errors)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubscriptionsImportResult() when $default != null:
return $default(_that.created,_that.failed,_that.errors);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int created,  int failed,  List<ImportError> errors)  $default,) {final _that = this;
switch (_that) {
case _SubscriptionsImportResult():
return $default(_that.created,_that.failed,_that.errors);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int created,  int failed,  List<ImportError> errors)?  $default,) {final _that = this;
switch (_that) {
case _SubscriptionsImportResult() when $default != null:
return $default(_that.created,_that.failed,_that.errors);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubscriptionsImportResult implements SubscriptionsImportResult {
  const _SubscriptionsImportResult({this.created = 0, this.failed = 0,  List<ImportError> errors = const <ImportError>[]}): _errors = errors;
  factory _SubscriptionsImportResult.fromJson(Map<String, dynamic> json) => _$SubscriptionsImportResultFromJson(json);

@override@JsonKey() final  int created;
@override@JsonKey() final  int failed;
 final  List<ImportError> _errors;
@override@JsonKey() List<ImportError> get errors {
  if (_errors is EqualUnmodifiableListView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_errors);
}


/// Create a copy of SubscriptionsImportResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubscriptionsImportResultCopyWith<_SubscriptionsImportResult> get copyWith => __$SubscriptionsImportResultCopyWithImpl<_SubscriptionsImportResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubscriptionsImportResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubscriptionsImportResult&&(identical(other.created, created) || other.created == created)&&(identical(other.failed, failed) || other.failed == failed)&&const DeepCollectionEquality().equals(other.errors, _errors));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,created,failed,const DeepCollectionEquality().hash(_errors));
}

@override
String toString() {
    return 'SubscriptionsImportResult(created: $created, failed: $failed, errors: $errors)';
}


}

/// @nodoc
abstract mixin class _$SubscriptionsImportResultCopyWith<$Res> implements $SubscriptionsImportResultCopyWith<$Res> {
  factory _$SubscriptionsImportResultCopyWith(_SubscriptionsImportResult value, $Res Function(_SubscriptionsImportResult) _then) = __$SubscriptionsImportResultCopyWithImpl;
@override @useResult
$Res call({
 int created, int failed, List<ImportError> errors
});




}
/// @nodoc
class __$SubscriptionsImportResultCopyWithImpl<$Res>
    implements _$SubscriptionsImportResultCopyWith<$Res> {
  __$SubscriptionsImportResultCopyWithImpl(this._self, this._then);

  final _SubscriptionsImportResult _self;
  final $Res Function(_SubscriptionsImportResult) _then;

/// Create a copy of SubscriptionsImportResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? created = null,Object? failed = null,Object? errors = null,}) {
  return _then(_SubscriptionsImportResult(
created: null == created ? _self.created : created // ignore: cast_nullable_to_non_nullable
as int,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as int,errors: null == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as List<ImportError>,
  ));
}


}

// dart format on
