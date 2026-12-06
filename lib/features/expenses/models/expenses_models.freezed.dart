// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'expenses_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AccountCreate {

 String get name;@JsonKey(name: 'category') String get category;@JsonKey(name: 'accountType') String get accountType;@JsonKey(name: 'parentAccountId') String? get parentAccountId; String get currency;@JsonKey(name: 'icon') String get icon;@JsonKey(name: 'color') String get color;@JsonKey(name: 'initialBalance') String get initialBalance;@JsonKey(name: 'comment') String get comment;@JsonKey(name: 'status') AccountStatus? get status;
/// Create a copy of AccountCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountCreateCopyWith<AccountCreate> get copyWith => _$AccountCreateCopyWithImpl<AccountCreate>(this as AccountCreate, _$identity);

  /// Serializes this AccountCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AccountCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountCreate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.accountType, _this.accountType) || other.accountType == _this.accountType)&&(identical(other.parentAccountId, _this.parentAccountId) || other.parentAccountId == _this.parentAccountId)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.initialBalance, _this.initialBalance) || other.initialBalance == _this.initialBalance)&&(identical(other.comment, _this.comment) || other.comment == _this.comment)&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AccountCreate;
  return Object.hash(runtimeType,_this.name,_this.category,_this.accountType,_this.parentAccountId,_this.currency,_this.icon,_this.color,_this.initialBalance,_this.comment,_this.status);
}

@override
String toString() {
  final _this = this as AccountCreate;
  return 'AccountCreate(name: ${_this.name}, category: ${_this.category}, accountType: ${_this.accountType}, parentAccountId: ${_this.parentAccountId}, currency: ${_this.currency}, icon: ${_this.icon}, color: ${_this.color}, initialBalance: ${_this.initialBalance}, comment: ${_this.comment}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $AccountCreateCopyWith<$Res>  {
  factory $AccountCreateCopyWith(AccountCreate value, $Res Function(AccountCreate) _then) = _$AccountCreateCopyWithImpl;
@useResult
$Res call({
 String name,@JsonKey(name: 'category') String category,@JsonKey(name: 'accountType') String accountType,@JsonKey(name: 'parentAccountId') String? parentAccountId, String currency,@JsonKey(name: 'icon') String icon,@JsonKey(name: 'color') String color,@JsonKey(name: 'initialBalance') String initialBalance,@JsonKey(name: 'comment') String comment,@JsonKey(name: 'status') AccountStatus? status
});




}
/// @nodoc
class _$AccountCreateCopyWithImpl<$Res>
    implements $AccountCreateCopyWith<$Res> {
  _$AccountCreateCopyWithImpl(this._self, this._then);

  final AccountCreate _self;
  final $Res Function(AccountCreate) _then;

/// Create a copy of AccountCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? category = null,Object? accountType = null,Object? parentAccountId = freezed,Object? currency = null,Object? icon = null,Object? color = null,Object? initialBalance = null,Object? comment = null,Object? status = freezed,}) {
  return _then(AccountCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,accountType: null == accountType ? _self.accountType : accountType // ignore: cast_nullable_to_non_nullable
as String,parentAccountId: freezed == parentAccountId ? _self.parentAccountId : parentAccountId // ignore: cast_nullable_to_non_nullable
as String?,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,initialBalance: null == initialBalance ? _self.initialBalance : initialBalance // ignore: cast_nullable_to_non_nullable
as String,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AccountStatus?,
  ));
}

}


/// Adds pattern-matching-related methods to [AccountCreate].
extension AccountCreatePatterns on AccountCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AccountCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AccountCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AccountCreate value)  $default,){
final _that = this;
switch (_that) {
case _AccountCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AccountCreate value)?  $default,){
final _that = this;
switch (_that) {
case _AccountCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name, @JsonKey(name: 'category')  String category, @JsonKey(name: 'accountType')  String accountType, @JsonKey(name: 'parentAccountId')  String? parentAccountId,  String currency, @JsonKey(name: 'icon')  String icon, @JsonKey(name: 'color')  String color, @JsonKey(name: 'initialBalance')  String initialBalance, @JsonKey(name: 'comment')  String comment, @JsonKey(name: 'status')  AccountStatus? status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AccountCreate() when $default != null:
return $default(_that.name,_that.category,_that.accountType,_that.parentAccountId,_that.currency,_that.icon,_that.color,_that.initialBalance,_that.comment,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name, @JsonKey(name: 'category')  String category, @JsonKey(name: 'accountType')  String accountType, @JsonKey(name: 'parentAccountId')  String? parentAccountId,  String currency, @JsonKey(name: 'icon')  String icon, @JsonKey(name: 'color')  String color, @JsonKey(name: 'initialBalance')  String initialBalance, @JsonKey(name: 'comment')  String comment, @JsonKey(name: 'status')  AccountStatus? status)  $default,) {final _that = this;
switch (_that) {
case _AccountCreate():
return $default(_that.name,_that.category,_that.accountType,_that.parentAccountId,_that.currency,_that.icon,_that.color,_that.initialBalance,_that.comment,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name, @JsonKey(name: 'category')  String category, @JsonKey(name: 'accountType')  String accountType, @JsonKey(name: 'parentAccountId')  String? parentAccountId,  String currency, @JsonKey(name: 'icon')  String icon, @JsonKey(name: 'color')  String color, @JsonKey(name: 'initialBalance')  String initialBalance, @JsonKey(name: 'comment')  String comment, @JsonKey(name: 'status')  AccountStatus? status)?  $default,) {final _that = this;
switch (_that) {
case _AccountCreate() when $default != null:
return $default(_that.name,_that.category,_that.accountType,_that.parentAccountId,_that.currency,_that.icon,_that.color,_that.initialBalance,_that.comment,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AccountCreate implements AccountCreate {
  const _AccountCreate({required this.name, @JsonKey(name: 'category') this.category = '', @JsonKey(name: 'accountType') this.accountType = '', @JsonKey(name: 'parentAccountId') this.parentAccountId, this.currency = 'eur', @JsonKey(name: 'icon') this.icon = '0', @JsonKey(name: 'color') this.color = '#9E9E9E', @JsonKey(name: 'initialBalance') this.initialBalance = '0', @JsonKey(name: 'comment') this.comment = '', @JsonKey(name: 'status') this.status});
  factory _AccountCreate.fromJson(Map<String, dynamic> json) => _$AccountCreateFromJson(json);

@override final  String name;
@override@JsonKey(name: 'category') final  String category;
@override@JsonKey(name: 'accountType') final  String accountType;
@override@JsonKey(name: 'parentAccountId') final  String? parentAccountId;
@override@JsonKey() final  String currency;
@override@JsonKey(name: 'icon') final  String icon;
@override@JsonKey(name: 'color') final  String color;
@override@JsonKey(name: 'initialBalance') final  String initialBalance;
@override@JsonKey(name: 'comment') final  String comment;
@override@JsonKey(name: 'status') final  AccountStatus? status;

/// Create a copy of AccountCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccountCreateCopyWith<_AccountCreate> get copyWith => __$AccountCreateCopyWithImpl<_AccountCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AccountCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccountCreate&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.accountType, accountType) || other.accountType == accountType)&&(identical(other.parentAccountId, parentAccountId) || other.parentAccountId == parentAccountId)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.color, color) || other.color == color)&&(identical(other.initialBalance, initialBalance) || other.initialBalance == initialBalance)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,category,accountType,parentAccountId,currency,icon,color,initialBalance,comment,status);
}

@override
String toString() {
    return 'AccountCreate(name: $name, category: $category, accountType: $accountType, parentAccountId: $parentAccountId, currency: $currency, icon: $icon, color: $color, initialBalance: $initialBalance, comment: $comment, status: $status)';
}


}

/// @nodoc
abstract mixin class _$AccountCreateCopyWith<$Res> implements $AccountCreateCopyWith<$Res> {
  factory _$AccountCreateCopyWith(_AccountCreate value, $Res Function(_AccountCreate) _then) = __$AccountCreateCopyWithImpl;
@override @useResult
$Res call({
 String name,@JsonKey(name: 'category') String category,@JsonKey(name: 'accountType') String accountType,@JsonKey(name: 'parentAccountId') String? parentAccountId, String currency,@JsonKey(name: 'icon') String icon,@JsonKey(name: 'color') String color,@JsonKey(name: 'initialBalance') String initialBalance,@JsonKey(name: 'comment') String comment,@JsonKey(name: 'status') AccountStatus? status
});




}
/// @nodoc
class __$AccountCreateCopyWithImpl<$Res>
    implements _$AccountCreateCopyWith<$Res> {
  __$AccountCreateCopyWithImpl(this._self, this._then);

  final _AccountCreate _self;
  final $Res Function(_AccountCreate) _then;

/// Create a copy of AccountCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? category = null,Object? accountType = null,Object? parentAccountId = freezed,Object? currency = null,Object? icon = null,Object? color = null,Object? initialBalance = null,Object? comment = null,Object? status = freezed,}) {
  return _then(_AccountCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,accountType: null == accountType ? _self.accountType : accountType // ignore: cast_nullable_to_non_nullable
as String,parentAccountId: freezed == parentAccountId ? _self.parentAccountId : parentAccountId // ignore: cast_nullable_to_non_nullable
as String?,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,initialBalance: null == initialBalance ? _self.initialBalance : initialBalance // ignore: cast_nullable_to_non_nullable
as String,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AccountStatus?,
  ));
}


}


/// @nodoc
mixin _$AccountUpdate {

 String? get name;@JsonKey(name: 'category') String? get category;@JsonKey(name: 'accountType') String? get accountType;@JsonKey(name: 'parentAccountId') String? get parentAccountId;@JsonKey(name: 'currency') String? get currency;@JsonKey(name: 'icon') String? get icon;@JsonKey(name: 'color') String? get color;@JsonKey(name: 'comment') String? get comment;@JsonKey(name: 'hidden') bool? get hidden;@JsonKey(name: 'displayOrder') int? get displayOrder;@JsonKey(name: 'status') AccountStatus? get status;
/// Create a copy of AccountUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountUpdateCopyWith<AccountUpdate> get copyWith => _$AccountUpdateCopyWithImpl<AccountUpdate>(this as AccountUpdate, _$identity);

  /// Serializes this AccountUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AccountUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountUpdate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.accountType, _this.accountType) || other.accountType == _this.accountType)&&(identical(other.parentAccountId, _this.parentAccountId) || other.parentAccountId == _this.parentAccountId)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.comment, _this.comment) || other.comment == _this.comment)&&(identical(other.hidden, _this.hidden) || other.hidden == _this.hidden)&&(identical(other.displayOrder, _this.displayOrder) || other.displayOrder == _this.displayOrder)&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AccountUpdate;
  return Object.hash(runtimeType,_this.name,_this.category,_this.accountType,_this.parentAccountId,_this.currency,_this.icon,_this.color,_this.comment,_this.hidden,_this.displayOrder,_this.status);
}

@override
String toString() {
  final _this = this as AccountUpdate;
  return 'AccountUpdate(name: ${_this.name}, category: ${_this.category}, accountType: ${_this.accountType}, parentAccountId: ${_this.parentAccountId}, currency: ${_this.currency}, icon: ${_this.icon}, color: ${_this.color}, comment: ${_this.comment}, hidden: ${_this.hidden}, displayOrder: ${_this.displayOrder}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $AccountUpdateCopyWith<$Res>  {
  factory $AccountUpdateCopyWith(AccountUpdate value, $Res Function(AccountUpdate) _then) = _$AccountUpdateCopyWithImpl;
@useResult
$Res call({
 String? name,@JsonKey(name: 'category') String? category,@JsonKey(name: 'accountType') String? accountType,@JsonKey(name: 'parentAccountId') String? parentAccountId,@JsonKey(name: 'currency') String? currency,@JsonKey(name: 'icon') String? icon,@JsonKey(name: 'color') String? color,@JsonKey(name: 'comment') String? comment,@JsonKey(name: 'hidden') bool? hidden,@JsonKey(name: 'displayOrder') int? displayOrder,@JsonKey(name: 'status') AccountStatus? status
});




}
/// @nodoc
class _$AccountUpdateCopyWithImpl<$Res>
    implements $AccountUpdateCopyWith<$Res> {
  _$AccountUpdateCopyWithImpl(this._self, this._then);

  final AccountUpdate _self;
  final $Res Function(AccountUpdate) _then;

/// Create a copy of AccountUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? category = freezed,Object? accountType = freezed,Object? parentAccountId = freezed,Object? currency = freezed,Object? icon = freezed,Object? color = freezed,Object? comment = freezed,Object? hidden = freezed,Object? displayOrder = freezed,Object? status = freezed,}) {
  return _then(AccountUpdate(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,accountType: freezed == accountType ? _self.accountType : accountType // ignore: cast_nullable_to_non_nullable
as String?,parentAccountId: freezed == parentAccountId ? _self.parentAccountId : parentAccountId // ignore: cast_nullable_to_non_nullable
as String?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,comment: freezed == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String?,hidden: freezed == hidden ? _self.hidden : hidden // ignore: cast_nullable_to_non_nullable
as bool?,displayOrder: freezed == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AccountStatus?,
  ));
}

}


/// Adds pattern-matching-related methods to [AccountUpdate].
extension AccountUpdatePatterns on AccountUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AccountUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AccountUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AccountUpdate value)  $default,){
final _that = this;
switch (_that) {
case _AccountUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AccountUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _AccountUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name, @JsonKey(name: 'category')  String? category, @JsonKey(name: 'accountType')  String? accountType, @JsonKey(name: 'parentAccountId')  String? parentAccountId, @JsonKey(name: 'currency')  String? currency, @JsonKey(name: 'icon')  String? icon, @JsonKey(name: 'color')  String? color, @JsonKey(name: 'comment')  String? comment, @JsonKey(name: 'hidden')  bool? hidden, @JsonKey(name: 'displayOrder')  int? displayOrder, @JsonKey(name: 'status')  AccountStatus? status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AccountUpdate() when $default != null:
return $default(_that.name,_that.category,_that.accountType,_that.parentAccountId,_that.currency,_that.icon,_that.color,_that.comment,_that.hidden,_that.displayOrder,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name, @JsonKey(name: 'category')  String? category, @JsonKey(name: 'accountType')  String? accountType, @JsonKey(name: 'parentAccountId')  String? parentAccountId, @JsonKey(name: 'currency')  String? currency, @JsonKey(name: 'icon')  String? icon, @JsonKey(name: 'color')  String? color, @JsonKey(name: 'comment')  String? comment, @JsonKey(name: 'hidden')  bool? hidden, @JsonKey(name: 'displayOrder')  int? displayOrder, @JsonKey(name: 'status')  AccountStatus? status)  $default,) {final _that = this;
switch (_that) {
case _AccountUpdate():
return $default(_that.name,_that.category,_that.accountType,_that.parentAccountId,_that.currency,_that.icon,_that.color,_that.comment,_that.hidden,_that.displayOrder,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name, @JsonKey(name: 'category')  String? category, @JsonKey(name: 'accountType')  String? accountType, @JsonKey(name: 'parentAccountId')  String? parentAccountId, @JsonKey(name: 'currency')  String? currency, @JsonKey(name: 'icon')  String? icon, @JsonKey(name: 'color')  String? color, @JsonKey(name: 'comment')  String? comment, @JsonKey(name: 'hidden')  bool? hidden, @JsonKey(name: 'displayOrder')  int? displayOrder, @JsonKey(name: 'status')  AccountStatus? status)?  $default,) {final _that = this;
switch (_that) {
case _AccountUpdate() when $default != null:
return $default(_that.name,_that.category,_that.accountType,_that.parentAccountId,_that.currency,_that.icon,_that.color,_that.comment,_that.hidden,_that.displayOrder,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AccountUpdate implements AccountUpdate {
  const _AccountUpdate({this.name, @JsonKey(name: 'category') this.category, @JsonKey(name: 'accountType') this.accountType, @JsonKey(name: 'parentAccountId') this.parentAccountId, @JsonKey(name: 'currency') this.currency, @JsonKey(name: 'icon') this.icon, @JsonKey(name: 'color') this.color, @JsonKey(name: 'comment') this.comment, @JsonKey(name: 'hidden') this.hidden, @JsonKey(name: 'displayOrder') this.displayOrder, @JsonKey(name: 'status') this.status});
  factory _AccountUpdate.fromJson(Map<String, dynamic> json) => _$AccountUpdateFromJson(json);

@override final  String? name;
@override@JsonKey(name: 'category') final  String? category;
@override@JsonKey(name: 'accountType') final  String? accountType;
@override@JsonKey(name: 'parentAccountId') final  String? parentAccountId;
@override@JsonKey(name: 'currency') final  String? currency;
@override@JsonKey(name: 'icon') final  String? icon;
@override@JsonKey(name: 'color') final  String? color;
@override@JsonKey(name: 'comment') final  String? comment;
@override@JsonKey(name: 'hidden') final  bool? hidden;
@override@JsonKey(name: 'displayOrder') final  int? displayOrder;
@override@JsonKey(name: 'status') final  AccountStatus? status;

/// Create a copy of AccountUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccountUpdateCopyWith<_AccountUpdate> get copyWith => __$AccountUpdateCopyWithImpl<_AccountUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AccountUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccountUpdate&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.accountType, accountType) || other.accountType == accountType)&&(identical(other.parentAccountId, parentAccountId) || other.parentAccountId == parentAccountId)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.color, color) || other.color == color)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.hidden, hidden) || other.hidden == hidden)&&(identical(other.displayOrder, displayOrder) || other.displayOrder == displayOrder)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,category,accountType,parentAccountId,currency,icon,color,comment,hidden,displayOrder,status);
}

@override
String toString() {
    return 'AccountUpdate(name: $name, category: $category, accountType: $accountType, parentAccountId: $parentAccountId, currency: $currency, icon: $icon, color: $color, comment: $comment, hidden: $hidden, displayOrder: $displayOrder, status: $status)';
}


}

/// @nodoc
abstract mixin class _$AccountUpdateCopyWith<$Res> implements $AccountUpdateCopyWith<$Res> {
  factory _$AccountUpdateCopyWith(_AccountUpdate value, $Res Function(_AccountUpdate) _then) = __$AccountUpdateCopyWithImpl;
@override @useResult
$Res call({
 String? name,@JsonKey(name: 'category') String? category,@JsonKey(name: 'accountType') String? accountType,@JsonKey(name: 'parentAccountId') String? parentAccountId,@JsonKey(name: 'currency') String? currency,@JsonKey(name: 'icon') String? icon,@JsonKey(name: 'color') String? color,@JsonKey(name: 'comment') String? comment,@JsonKey(name: 'hidden') bool? hidden,@JsonKey(name: 'displayOrder') int? displayOrder,@JsonKey(name: 'status') AccountStatus? status
});




}
/// @nodoc
class __$AccountUpdateCopyWithImpl<$Res>
    implements _$AccountUpdateCopyWith<$Res> {
  __$AccountUpdateCopyWithImpl(this._self, this._then);

  final _AccountUpdate _self;
  final $Res Function(_AccountUpdate) _then;

/// Create a copy of AccountUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? category = freezed,Object? accountType = freezed,Object? parentAccountId = freezed,Object? currency = freezed,Object? icon = freezed,Object? color = freezed,Object? comment = freezed,Object? hidden = freezed,Object? displayOrder = freezed,Object? status = freezed,}) {
  return _then(_AccountUpdate(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,accountType: freezed == accountType ? _self.accountType : accountType // ignore: cast_nullable_to_non_nullable
as String?,parentAccountId: freezed == parentAccountId ? _self.parentAccountId : parentAccountId // ignore: cast_nullable_to_non_nullable
as String?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,comment: freezed == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String?,hidden: freezed == hidden ? _self.hidden : hidden // ignore: cast_nullable_to_non_nullable
as bool?,displayOrder: freezed == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AccountStatus?,
  ));
}


}


/// @nodoc
mixin _$AccountOut {

 String get id; String get name;@JsonKey(name: 'category') String get category;@JsonKey(name: 'accountType') String get accountType;@JsonKey(name: 'parentAccountId') String? get parentAccountId; String get currency;@JsonKey(name: 'balance') String get balance;@JsonKey(name: 'icon') String get icon;@JsonKey(name: 'color') String get color;@JsonKey(name: 'comment') String get comment;@JsonKey(name: 'displayOrder') int get displayOrder;@JsonKey(name: 'hidden') bool get hidden;@JsonKey(name: 'deleted') bool get deleted;@JsonKey(name: 'status') AccountStatus get status;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt;
/// Create a copy of AccountOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountOutCopyWith<AccountOut> get copyWith => _$AccountOutCopyWithImpl<AccountOut>(this as AccountOut, _$identity);

  /// Serializes this AccountOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AccountOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.accountType, _this.accountType) || other.accountType == _this.accountType)&&(identical(other.parentAccountId, _this.parentAccountId) || other.parentAccountId == _this.parentAccountId)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.balance, _this.balance) || other.balance == _this.balance)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.comment, _this.comment) || other.comment == _this.comment)&&(identical(other.displayOrder, _this.displayOrder) || other.displayOrder == _this.displayOrder)&&(identical(other.hidden, _this.hidden) || other.hidden == _this.hidden)&&(identical(other.deleted, _this.deleted) || other.deleted == _this.deleted)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AccountOut;
  return Object.hash(runtimeType,_this.id,_this.name,_this.category,_this.accountType,_this.parentAccountId,_this.currency,_this.balance,_this.icon,_this.color,_this.comment,_this.displayOrder,_this.hidden,_this.deleted,_this.status,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as AccountOut;
  return 'AccountOut(id: ${_this.id}, name: ${_this.name}, category: ${_this.category}, accountType: ${_this.accountType}, parentAccountId: ${_this.parentAccountId}, currency: ${_this.currency}, balance: ${_this.balance}, icon: ${_this.icon}, color: ${_this.color}, comment: ${_this.comment}, displayOrder: ${_this.displayOrder}, hidden: ${_this.hidden}, deleted: ${_this.deleted}, status: ${_this.status}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $AccountOutCopyWith<$Res>  {
  factory $AccountOutCopyWith(AccountOut value, $Res Function(AccountOut) _then) = _$AccountOutCopyWithImpl;
@useResult
$Res call({
 String id, String name,@JsonKey(name: 'category') String category,@JsonKey(name: 'accountType') String accountType,@JsonKey(name: 'parentAccountId') String? parentAccountId, String currency,@JsonKey(name: 'balance') String balance,@JsonKey(name: 'icon') String icon,@JsonKey(name: 'color') String color,@JsonKey(name: 'comment') String comment,@JsonKey(name: 'displayOrder') int displayOrder,@JsonKey(name: 'hidden') bool hidden,@JsonKey(name: 'deleted') bool deleted,@JsonKey(name: 'status') AccountStatus status,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class _$AccountOutCopyWithImpl<$Res>
    implements $AccountOutCopyWith<$Res> {
  _$AccountOutCopyWithImpl(this._self, this._then);

  final AccountOut _self;
  final $Res Function(AccountOut) _then;

/// Create a copy of AccountOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? category = null,Object? accountType = null,Object? parentAccountId = freezed,Object? currency = null,Object? balance = null,Object? icon = null,Object? color = null,Object? comment = null,Object? displayOrder = null,Object? hidden = null,Object? deleted = null,Object? status = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(AccountOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,accountType: null == accountType ? _self.accountType : accountType // ignore: cast_nullable_to_non_nullable
as String,parentAccountId: freezed == parentAccountId ? _self.parentAccountId : parentAccountId // ignore: cast_nullable_to_non_nullable
as String?,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,displayOrder: null == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int,hidden: null == hidden ? _self.hidden : hidden // ignore: cast_nullable_to_non_nullable
as bool,deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AccountStatus,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [AccountOut].
extension AccountOutPatterns on AccountOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AccountOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AccountOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AccountOut value)  $default,){
final _that = this;
switch (_that) {
case _AccountOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AccountOut value)?  $default,){
final _that = this;
switch (_that) {
case _AccountOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(name: 'category')  String category, @JsonKey(name: 'accountType')  String accountType, @JsonKey(name: 'parentAccountId')  String? parentAccountId,  String currency, @JsonKey(name: 'balance')  String balance, @JsonKey(name: 'icon')  String icon, @JsonKey(name: 'color')  String color, @JsonKey(name: 'comment')  String comment, @JsonKey(name: 'displayOrder')  int displayOrder, @JsonKey(name: 'hidden')  bool hidden, @JsonKey(name: 'deleted')  bool deleted, @JsonKey(name: 'status')  AccountStatus status, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AccountOut() when $default != null:
return $default(_that.id,_that.name,_that.category,_that.accountType,_that.parentAccountId,_that.currency,_that.balance,_that.icon,_that.color,_that.comment,_that.displayOrder,_that.hidden,_that.deleted,_that.status,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(name: 'category')  String category, @JsonKey(name: 'accountType')  String accountType, @JsonKey(name: 'parentAccountId')  String? parentAccountId,  String currency, @JsonKey(name: 'balance')  String balance, @JsonKey(name: 'icon')  String icon, @JsonKey(name: 'color')  String color, @JsonKey(name: 'comment')  String comment, @JsonKey(name: 'displayOrder')  int displayOrder, @JsonKey(name: 'hidden')  bool hidden, @JsonKey(name: 'deleted')  bool deleted, @JsonKey(name: 'status')  AccountStatus status, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _AccountOut():
return $default(_that.id,_that.name,_that.category,_that.accountType,_that.parentAccountId,_that.currency,_that.balance,_that.icon,_that.color,_that.comment,_that.displayOrder,_that.hidden,_that.deleted,_that.status,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @JsonKey(name: 'category')  String category, @JsonKey(name: 'accountType')  String accountType, @JsonKey(name: 'parentAccountId')  String? parentAccountId,  String currency, @JsonKey(name: 'balance')  String balance, @JsonKey(name: 'icon')  String icon, @JsonKey(name: 'color')  String color, @JsonKey(name: 'comment')  String comment, @JsonKey(name: 'displayOrder')  int displayOrder, @JsonKey(name: 'hidden')  bool hidden, @JsonKey(name: 'deleted')  bool deleted, @JsonKey(name: 'status')  AccountStatus status, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _AccountOut() when $default != null:
return $default(_that.id,_that.name,_that.category,_that.accountType,_that.parentAccountId,_that.currency,_that.balance,_that.icon,_that.color,_that.comment,_that.displayOrder,_that.hidden,_that.deleted,_that.status,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AccountOut implements AccountOut {
  const _AccountOut({required this.id, required this.name, @JsonKey(name: 'category') this.category = '', @JsonKey(name: 'accountType') this.accountType = '', @JsonKey(name: 'parentAccountId') this.parentAccountId, this.currency = 'eur', @JsonKey(name: 'balance') this.balance = '0', @JsonKey(name: 'icon') this.icon = '0', @JsonKey(name: 'color') this.color = '#9E9E9E', @JsonKey(name: 'comment') this.comment = '', @JsonKey(name: 'displayOrder') this.displayOrder = 0, @JsonKey(name: 'hidden') this.hidden = false, @JsonKey(name: 'deleted') this.deleted = false, @JsonKey(name: 'status') this.status = AccountStatus.active, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt});
  factory _AccountOut.fromJson(Map<String, dynamic> json) => _$AccountOutFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey(name: 'category') final  String category;
@override@JsonKey(name: 'accountType') final  String accountType;
@override@JsonKey(name: 'parentAccountId') final  String? parentAccountId;
@override@JsonKey() final  String currency;
@override@JsonKey(name: 'balance') final  String balance;
@override@JsonKey(name: 'icon') final  String icon;
@override@JsonKey(name: 'color') final  String color;
@override@JsonKey(name: 'comment') final  String comment;
@override@JsonKey(name: 'displayOrder') final  int displayOrder;
@override@JsonKey(name: 'hidden') final  bool hidden;
@override@JsonKey(name: 'deleted') final  bool deleted;
@override@JsonKey(name: 'status') final  AccountStatus status;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;

/// Create a copy of AccountOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccountOutCopyWith<_AccountOut> get copyWith => __$AccountOutCopyWithImpl<_AccountOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AccountOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccountOut&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.accountType, accountType) || other.accountType == accountType)&&(identical(other.parentAccountId, parentAccountId) || other.parentAccountId == parentAccountId)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.balance, balance) || other.balance == balance)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.color, color) || other.color == color)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.displayOrder, displayOrder) || other.displayOrder == displayOrder)&&(identical(other.hidden, hidden) || other.hidden == hidden)&&(identical(other.deleted, deleted) || other.deleted == deleted)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,category,accountType,parentAccountId,currency,balance,icon,color,comment,displayOrder,hidden,deleted,status,createdAt,updatedAt);
}

@override
String toString() {
    return 'AccountOut(id: $id, name: $name, category: $category, accountType: $accountType, parentAccountId: $parentAccountId, currency: $currency, balance: $balance, icon: $icon, color: $color, comment: $comment, displayOrder: $displayOrder, hidden: $hidden, deleted: $deleted, status: $status, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$AccountOutCopyWith<$Res> implements $AccountOutCopyWith<$Res> {
  factory _$AccountOutCopyWith(_AccountOut value, $Res Function(_AccountOut) _then) = __$AccountOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@JsonKey(name: 'category') String category,@JsonKey(name: 'accountType') String accountType,@JsonKey(name: 'parentAccountId') String? parentAccountId, String currency,@JsonKey(name: 'balance') String balance,@JsonKey(name: 'icon') String icon,@JsonKey(name: 'color') String color,@JsonKey(name: 'comment') String comment,@JsonKey(name: 'displayOrder') int displayOrder,@JsonKey(name: 'hidden') bool hidden,@JsonKey(name: 'deleted') bool deleted,@JsonKey(name: 'status') AccountStatus status,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class __$AccountOutCopyWithImpl<$Res>
    implements _$AccountOutCopyWith<$Res> {
  __$AccountOutCopyWithImpl(this._self, this._then);

  final _AccountOut _self;
  final $Res Function(_AccountOut) _then;

/// Create a copy of AccountOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? category = null,Object? accountType = null,Object? parentAccountId = freezed,Object? currency = null,Object? balance = null,Object? icon = null,Object? color = null,Object? comment = null,Object? displayOrder = null,Object? hidden = null,Object? deleted = null,Object? status = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_AccountOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,accountType: null == accountType ? _self.accountType : accountType // ignore: cast_nullable_to_non_nullable
as String,parentAccountId: freezed == parentAccountId ? _self.parentAccountId : parentAccountId // ignore: cast_nullable_to_non_nullable
as String?,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,displayOrder: null == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int,hidden: null == hidden ? _self.hidden : hidden // ignore: cast_nullable_to_non_nullable
as bool,deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AccountStatus,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$AccountBalanceOut {

@JsonKey(name: 'accountId') String get accountId;@JsonKey(name: 'balance') String get balance;
/// Create a copy of AccountBalanceOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountBalanceOutCopyWith<AccountBalanceOut> get copyWith => _$AccountBalanceOutCopyWithImpl<AccountBalanceOut>(this as AccountBalanceOut, _$identity);

  /// Serializes this AccountBalanceOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AccountBalanceOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountBalanceOut&&(identical(other.accountId, _this.accountId) || other.accountId == _this.accountId)&&(identical(other.balance, _this.balance) || other.balance == _this.balance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AccountBalanceOut;
  return Object.hash(runtimeType,_this.accountId,_this.balance);
}

@override
String toString() {
  final _this = this as AccountBalanceOut;
  return 'AccountBalanceOut(accountId: ${_this.accountId}, balance: ${_this.balance})';
}


}

/// @nodoc
abstract mixin class $AccountBalanceOutCopyWith<$Res>  {
  factory $AccountBalanceOutCopyWith(AccountBalanceOut value, $Res Function(AccountBalanceOut) _then) = _$AccountBalanceOutCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'accountId') String accountId,@JsonKey(name: 'balance') String balance
});




}
/// @nodoc
class _$AccountBalanceOutCopyWithImpl<$Res>
    implements $AccountBalanceOutCopyWith<$Res> {
  _$AccountBalanceOutCopyWithImpl(this._self, this._then);

  final AccountBalanceOut _self;
  final $Res Function(AccountBalanceOut) _then;

/// Create a copy of AccountBalanceOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accountId = null,Object? balance = null,}) {
  return _then(AccountBalanceOut(
accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AccountBalanceOut].
extension AccountBalanceOutPatterns on AccountBalanceOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AccountBalanceOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AccountBalanceOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AccountBalanceOut value)  $default,){
final _that = this;
switch (_that) {
case _AccountBalanceOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AccountBalanceOut value)?  $default,){
final _that = this;
switch (_that) {
case _AccountBalanceOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'accountId')  String accountId, @JsonKey(name: 'balance')  String balance)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AccountBalanceOut() when $default != null:
return $default(_that.accountId,_that.balance);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'accountId')  String accountId, @JsonKey(name: 'balance')  String balance)  $default,) {final _that = this;
switch (_that) {
case _AccountBalanceOut():
return $default(_that.accountId,_that.balance);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'accountId')  String accountId, @JsonKey(name: 'balance')  String balance)?  $default,) {final _that = this;
switch (_that) {
case _AccountBalanceOut() when $default != null:
return $default(_that.accountId,_that.balance);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AccountBalanceOut implements AccountBalanceOut {
  const _AccountBalanceOut({@JsonKey(name: 'accountId') this.accountId = '', @JsonKey(name: 'balance') this.balance = '0'});
  factory _AccountBalanceOut.fromJson(Map<String, dynamic> json) => _$AccountBalanceOutFromJson(json);

@override@JsonKey(name: 'accountId') final  String accountId;
@override@JsonKey(name: 'balance') final  String balance;

/// Create a copy of AccountBalanceOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccountBalanceOutCopyWith<_AccountBalanceOut> get copyWith => __$AccountBalanceOutCopyWithImpl<_AccountBalanceOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AccountBalanceOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccountBalanceOut&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.balance, balance) || other.balance == balance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,accountId,balance);
}

@override
String toString() {
    return 'AccountBalanceOut(accountId: $accountId, balance: $balance)';
}


}

/// @nodoc
abstract mixin class _$AccountBalanceOutCopyWith<$Res> implements $AccountBalanceOutCopyWith<$Res> {
  factory _$AccountBalanceOutCopyWith(_AccountBalanceOut value, $Res Function(_AccountBalanceOut) _then) = __$AccountBalanceOutCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'accountId') String accountId,@JsonKey(name: 'balance') String balance
});




}
/// @nodoc
class __$AccountBalanceOutCopyWithImpl<$Res>
    implements _$AccountBalanceOutCopyWith<$Res> {
  __$AccountBalanceOutCopyWithImpl(this._self, this._then);

  final _AccountBalanceOut _self;
  final $Res Function(_AccountBalanceOut) _then;

/// Create a copy of AccountBalanceOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accountId = null,Object? balance = null,}) {
  return _then(_AccountBalanceOut(
accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$MoveTransactionsRequest {

@JsonKey(name: 'targetAccountId') String get targetAccountId;
/// Create a copy of MoveTransactionsRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MoveTransactionsRequestCopyWith<MoveTransactionsRequest> get copyWith => _$MoveTransactionsRequestCopyWithImpl<MoveTransactionsRequest>(this as MoveTransactionsRequest, _$identity);

  /// Serializes this MoveTransactionsRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MoveTransactionsRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MoveTransactionsRequest&&(identical(other.targetAccountId, _this.targetAccountId) || other.targetAccountId == _this.targetAccountId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MoveTransactionsRequest;
  return Object.hash(runtimeType,_this.targetAccountId);
}

@override
String toString() {
  final _this = this as MoveTransactionsRequest;
  return 'MoveTransactionsRequest(targetAccountId: ${_this.targetAccountId})';
}


}

/// @nodoc
abstract mixin class $MoveTransactionsRequestCopyWith<$Res>  {
  factory $MoveTransactionsRequestCopyWith(MoveTransactionsRequest value, $Res Function(MoveTransactionsRequest) _then) = _$MoveTransactionsRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'targetAccountId') String targetAccountId
});




}
/// @nodoc
class _$MoveTransactionsRequestCopyWithImpl<$Res>
    implements $MoveTransactionsRequestCopyWith<$Res> {
  _$MoveTransactionsRequestCopyWithImpl(this._self, this._then);

  final MoveTransactionsRequest _self;
  final $Res Function(MoveTransactionsRequest) _then;

/// Create a copy of MoveTransactionsRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? targetAccountId = null,}) {
  return _then(MoveTransactionsRequest(
targetAccountId: null == targetAccountId ? _self.targetAccountId : targetAccountId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MoveTransactionsRequest].
extension MoveTransactionsRequestPatterns on MoveTransactionsRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MoveTransactionsRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MoveTransactionsRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MoveTransactionsRequest value)  $default,){
final _that = this;
switch (_that) {
case _MoveTransactionsRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MoveTransactionsRequest value)?  $default,){
final _that = this;
switch (_that) {
case _MoveTransactionsRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'targetAccountId')  String targetAccountId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MoveTransactionsRequest() when $default != null:
return $default(_that.targetAccountId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'targetAccountId')  String targetAccountId)  $default,) {final _that = this;
switch (_that) {
case _MoveTransactionsRequest():
return $default(_that.targetAccountId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'targetAccountId')  String targetAccountId)?  $default,) {final _that = this;
switch (_that) {
case _MoveTransactionsRequest() when $default != null:
return $default(_that.targetAccountId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MoveTransactionsRequest implements MoveTransactionsRequest {
  const _MoveTransactionsRequest({@JsonKey(name: 'targetAccountId') required this.targetAccountId});
  factory _MoveTransactionsRequest.fromJson(Map<String, dynamic> json) => _$MoveTransactionsRequestFromJson(json);

@override@JsonKey(name: 'targetAccountId') final  String targetAccountId;

/// Create a copy of MoveTransactionsRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MoveTransactionsRequestCopyWith<_MoveTransactionsRequest> get copyWith => __$MoveTransactionsRequestCopyWithImpl<_MoveTransactionsRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MoveTransactionsRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MoveTransactionsRequest&&(identical(other.targetAccountId, targetAccountId) || other.targetAccountId == targetAccountId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,targetAccountId);
}

@override
String toString() {
    return 'MoveTransactionsRequest(targetAccountId: $targetAccountId)';
}


}

/// @nodoc
abstract mixin class _$MoveTransactionsRequestCopyWith<$Res> implements $MoveTransactionsRequestCopyWith<$Res> {
  factory _$MoveTransactionsRequestCopyWith(_MoveTransactionsRequest value, $Res Function(_MoveTransactionsRequest) _then) = __$MoveTransactionsRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'targetAccountId') String targetAccountId
});




}
/// @nodoc
class __$MoveTransactionsRequestCopyWithImpl<$Res>
    implements _$MoveTransactionsRequestCopyWith<$Res> {
  __$MoveTransactionsRequestCopyWithImpl(this._self, this._then);

  final _MoveTransactionsRequest _self;
  final $Res Function(_MoveTransactionsRequest) _then;

/// Create a copy of MoveTransactionsRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? targetAccountId = null,}) {
  return _then(_MoveTransactionsRequest(
targetAccountId: null == targetAccountId ? _self.targetAccountId : targetAccountId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ReconciliationRow {

 String get id;@JsonKey(name: 'transactionTime') String get transactionTime;@JsonKey(name: 'amount') String get amount;@JsonKey(name: 'runningBalance') String get runningBalance; String get comment;
/// Create a copy of ReconciliationRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReconciliationRowCopyWith<ReconciliationRow> get copyWith => _$ReconciliationRowCopyWithImpl<ReconciliationRow>(this as ReconciliationRow, _$identity);

  /// Serializes this ReconciliationRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReconciliationRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReconciliationRow&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.transactionTime, _this.transactionTime) || other.transactionTime == _this.transactionTime)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.runningBalance, _this.runningBalance) || other.runningBalance == _this.runningBalance)&&(identical(other.comment, _this.comment) || other.comment == _this.comment));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReconciliationRow;
  return Object.hash(runtimeType,_this.id,_this.transactionTime,_this.amount,_this.runningBalance,_this.comment);
}

@override
String toString() {
  final _this = this as ReconciliationRow;
  return 'ReconciliationRow(id: ${_this.id}, transactionTime: ${_this.transactionTime}, amount: ${_this.amount}, runningBalance: ${_this.runningBalance}, comment: ${_this.comment})';
}


}

/// @nodoc
abstract mixin class $ReconciliationRowCopyWith<$Res>  {
  factory $ReconciliationRowCopyWith(ReconciliationRow value, $Res Function(ReconciliationRow) _then) = _$ReconciliationRowCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'transactionTime') String transactionTime,@JsonKey(name: 'amount') String amount,@JsonKey(name: 'runningBalance') String runningBalance, String comment
});




}
/// @nodoc
class _$ReconciliationRowCopyWithImpl<$Res>
    implements $ReconciliationRowCopyWith<$Res> {
  _$ReconciliationRowCopyWithImpl(this._self, this._then);

  final ReconciliationRow _self;
  final $Res Function(ReconciliationRow) _then;

/// Create a copy of ReconciliationRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? transactionTime = null,Object? amount = null,Object? runningBalance = null,Object? comment = null,}) {
  return _then(ReconciliationRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,transactionTime: null == transactionTime ? _self.transactionTime : transactionTime // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,runningBalance: null == runningBalance ? _self.runningBalance : runningBalance // ignore: cast_nullable_to_non_nullable
as String,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ReconciliationRow].
extension ReconciliationRowPatterns on ReconciliationRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReconciliationRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReconciliationRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReconciliationRow value)  $default,){
final _that = this;
switch (_that) {
case _ReconciliationRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReconciliationRow value)?  $default,){
final _that = this;
switch (_that) {
case _ReconciliationRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'transactionTime')  String transactionTime, @JsonKey(name: 'amount')  String amount, @JsonKey(name: 'runningBalance')  String runningBalance,  String comment)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReconciliationRow() when $default != null:
return $default(_that.id,_that.transactionTime,_that.amount,_that.runningBalance,_that.comment);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'transactionTime')  String transactionTime, @JsonKey(name: 'amount')  String amount, @JsonKey(name: 'runningBalance')  String runningBalance,  String comment)  $default,) {final _that = this;
switch (_that) {
case _ReconciliationRow():
return $default(_that.id,_that.transactionTime,_that.amount,_that.runningBalance,_that.comment);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'transactionTime')  String transactionTime, @JsonKey(name: 'amount')  String amount, @JsonKey(name: 'runningBalance')  String runningBalance,  String comment)?  $default,) {final _that = this;
switch (_that) {
case _ReconciliationRow() when $default != null:
return $default(_that.id,_that.transactionTime,_that.amount,_that.runningBalance,_that.comment);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReconciliationRow implements ReconciliationRow {
  const _ReconciliationRow({required this.id, @JsonKey(name: 'transactionTime') this.transactionTime = '0', @JsonKey(name: 'amount') this.amount = '0', @JsonKey(name: 'runningBalance') this.runningBalance = '0', this.comment = ''});
  factory _ReconciliationRow.fromJson(Map<String, dynamic> json) => _$ReconciliationRowFromJson(json);

@override final  String id;
@override@JsonKey(name: 'transactionTime') final  String transactionTime;
@override@JsonKey(name: 'amount') final  String amount;
@override@JsonKey(name: 'runningBalance') final  String runningBalance;
@override@JsonKey() final  String comment;

/// Create a copy of ReconciliationRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReconciliationRowCopyWith<_ReconciliationRow> get copyWith => __$ReconciliationRowCopyWithImpl<_ReconciliationRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReconciliationRowToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReconciliationRow&&(identical(other.id, id) || other.id == id)&&(identical(other.transactionTime, transactionTime) || other.transactionTime == transactionTime)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.runningBalance, runningBalance) || other.runningBalance == runningBalance)&&(identical(other.comment, comment) || other.comment == comment));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,transactionTime,amount,runningBalance,comment);
}

@override
String toString() {
    return 'ReconciliationRow(id: $id, transactionTime: $transactionTime, amount: $amount, runningBalance: $runningBalance, comment: $comment)';
}


}

/// @nodoc
abstract mixin class _$ReconciliationRowCopyWith<$Res> implements $ReconciliationRowCopyWith<$Res> {
  factory _$ReconciliationRowCopyWith(_ReconciliationRow value, $Res Function(_ReconciliationRow) _then) = __$ReconciliationRowCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'transactionTime') String transactionTime,@JsonKey(name: 'amount') String amount,@JsonKey(name: 'runningBalance') String runningBalance, String comment
});




}
/// @nodoc
class __$ReconciliationRowCopyWithImpl<$Res>
    implements _$ReconciliationRowCopyWith<$Res> {
  __$ReconciliationRowCopyWithImpl(this._self, this._then);

  final _ReconciliationRow _self;
  final $Res Function(_ReconciliationRow) _then;

/// Create a copy of ReconciliationRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? transactionTime = null,Object? amount = null,Object? runningBalance = null,Object? comment = null,}) {
  return _then(_ReconciliationRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,transactionTime: null == transactionTime ? _self.transactionTime : transactionTime // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,runningBalance: null == runningBalance ? _self.runningBalance : runningBalance // ignore: cast_nullable_to_non_nullable
as String,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ReconciliationStatement {

@JsonKey(name: 'accountId') String get accountId; List<ReconciliationRow> get rows;
/// Create a copy of ReconciliationStatement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReconciliationStatementCopyWith<ReconciliationStatement> get copyWith => _$ReconciliationStatementCopyWithImpl<ReconciliationStatement>(this as ReconciliationStatement, _$identity);

  /// Serializes this ReconciliationStatement to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReconciliationStatement;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReconciliationStatement&&(identical(other.accountId, _this.accountId) || other.accountId == _this.accountId)&&const DeepCollectionEquality().equals(other.rows, _this.rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReconciliationStatement;
  return Object.hash(runtimeType,_this.accountId,const DeepCollectionEquality().hash(_this.rows));
}

@override
String toString() {
  final _this = this as ReconciliationStatement;
  return 'ReconciliationStatement(accountId: ${_this.accountId}, rows: ${_this.rows})';
}


}

/// @nodoc
abstract mixin class $ReconciliationStatementCopyWith<$Res>  {
  factory $ReconciliationStatementCopyWith(ReconciliationStatement value, $Res Function(ReconciliationStatement) _then) = _$ReconciliationStatementCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'accountId') String accountId, List<ReconciliationRow> rows
});




}
/// @nodoc
class _$ReconciliationStatementCopyWithImpl<$Res>
    implements $ReconciliationStatementCopyWith<$Res> {
  _$ReconciliationStatementCopyWithImpl(this._self, this._then);

  final ReconciliationStatement _self;
  final $Res Function(ReconciliationStatement) _then;

/// Create a copy of ReconciliationStatement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accountId = null,Object? rows = null,}) {
  return _then(ReconciliationStatement(
accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<ReconciliationRow>,
  ));
}

}


/// Adds pattern-matching-related methods to [ReconciliationStatement].
extension ReconciliationStatementPatterns on ReconciliationStatement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReconciliationStatement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReconciliationStatement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReconciliationStatement value)  $default,){
final _that = this;
switch (_that) {
case _ReconciliationStatement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReconciliationStatement value)?  $default,){
final _that = this;
switch (_that) {
case _ReconciliationStatement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'accountId')  String accountId,  List<ReconciliationRow> rows)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReconciliationStatement() when $default != null:
return $default(_that.accountId,_that.rows);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'accountId')  String accountId,  List<ReconciliationRow> rows)  $default,) {final _that = this;
switch (_that) {
case _ReconciliationStatement():
return $default(_that.accountId,_that.rows);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'accountId')  String accountId,  List<ReconciliationRow> rows)?  $default,) {final _that = this;
switch (_that) {
case _ReconciliationStatement() when $default != null:
return $default(_that.accountId,_that.rows);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReconciliationStatement implements ReconciliationStatement {
  const _ReconciliationStatement({@JsonKey(name: 'accountId') required this.accountId,  List<ReconciliationRow> rows = const <ReconciliationRow>[]}): _rows = rows;
  factory _ReconciliationStatement.fromJson(Map<String, dynamic> json) => _$ReconciliationStatementFromJson(json);

@override@JsonKey(name: 'accountId') final  String accountId;
 final  List<ReconciliationRow> _rows;
@override@JsonKey() List<ReconciliationRow> get rows {
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rows);
}


/// Create a copy of ReconciliationStatement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReconciliationStatementCopyWith<_ReconciliationStatement> get copyWith => __$ReconciliationStatementCopyWithImpl<_ReconciliationStatement>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReconciliationStatementToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReconciliationStatement&&(identical(other.accountId, accountId) || other.accountId == accountId)&&const DeepCollectionEquality().equals(other.rows, _rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,accountId,const DeepCollectionEquality().hash(_rows));
}

@override
String toString() {
    return 'ReconciliationStatement(accountId: $accountId, rows: $rows)';
}


}

/// @nodoc
abstract mixin class _$ReconciliationStatementCopyWith<$Res> implements $ReconciliationStatementCopyWith<$Res> {
  factory _$ReconciliationStatementCopyWith(_ReconciliationStatement value, $Res Function(_ReconciliationStatement) _then) = __$ReconciliationStatementCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'accountId') String accountId, List<ReconciliationRow> rows
});




}
/// @nodoc
class __$ReconciliationStatementCopyWithImpl<$Res>
    implements _$ReconciliationStatementCopyWith<$Res> {
  __$ReconciliationStatementCopyWithImpl(this._self, this._then);

  final _ReconciliationStatement _self;
  final $Res Function(_ReconciliationStatement) _then;

/// Create a copy of ReconciliationStatement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accountId = null,Object? rows = null,}) {
  return _then(_ReconciliationStatement(
accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,rows: null == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<ReconciliationRow>,
  ));
}


}


/// @nodoc
mixin _$CategoryCreate {

 String get name;@JsonKey(name: 'parentCategoryId') String? get parentId; String get color; String get icon;@JsonKey(name: 'categoryType') String? get categoryType;
/// Create a copy of CategoryCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryCreateCopyWith<CategoryCreate> get copyWith => _$CategoryCreateCopyWithImpl<CategoryCreate>(this as CategoryCreate, _$identity);

  /// Serializes this CategoryCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CategoryCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryCreate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.parentId, _this.parentId) || other.parentId == _this.parentId)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.categoryType, _this.categoryType) || other.categoryType == _this.categoryType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CategoryCreate;
  return Object.hash(runtimeType,_this.name,_this.parentId,_this.color,_this.icon,_this.categoryType);
}

@override
String toString() {
  final _this = this as CategoryCreate;
  return 'CategoryCreate(name: ${_this.name}, parentId: ${_this.parentId}, color: ${_this.color}, icon: ${_this.icon}, categoryType: ${_this.categoryType})';
}


}

/// @nodoc
abstract mixin class $CategoryCreateCopyWith<$Res>  {
  factory $CategoryCreateCopyWith(CategoryCreate value, $Res Function(CategoryCreate) _then) = _$CategoryCreateCopyWithImpl;
@useResult
$Res call({
 String name,@JsonKey(name: 'parentCategoryId') String? parentId, String color, String icon,@JsonKey(name: 'categoryType') String? categoryType
});




}
/// @nodoc
class _$CategoryCreateCopyWithImpl<$Res>
    implements $CategoryCreateCopyWith<$Res> {
  _$CategoryCreateCopyWithImpl(this._self, this._then);

  final CategoryCreate _self;
  final $Res Function(CategoryCreate) _then;

/// Create a copy of CategoryCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? parentId = freezed,Object? color = null,Object? icon = null,Object? categoryType = freezed,}) {
  return _then(CategoryCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String?,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,categoryType: freezed == categoryType ? _self.categoryType : categoryType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CategoryCreate].
extension CategoryCreatePatterns on CategoryCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryCreate value)  $default,){
final _that = this;
switch (_that) {
case _CategoryCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryCreate value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name, @JsonKey(name: 'parentCategoryId')  String? parentId,  String color,  String icon, @JsonKey(name: 'categoryType')  String? categoryType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryCreate() when $default != null:
return $default(_that.name,_that.parentId,_that.color,_that.icon,_that.categoryType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name, @JsonKey(name: 'parentCategoryId')  String? parentId,  String color,  String icon, @JsonKey(name: 'categoryType')  String? categoryType)  $default,) {final _that = this;
switch (_that) {
case _CategoryCreate():
return $default(_that.name,_that.parentId,_that.color,_that.icon,_that.categoryType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name, @JsonKey(name: 'parentCategoryId')  String? parentId,  String color,  String icon, @JsonKey(name: 'categoryType')  String? categoryType)?  $default,) {final _that = this;
switch (_that) {
case _CategoryCreate() when $default != null:
return $default(_that.name,_that.parentId,_that.color,_that.icon,_that.categoryType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CategoryCreate implements CategoryCreate {
  const _CategoryCreate({required this.name, @JsonKey(name: 'parentCategoryId') this.parentId, this.color = '#F44336', this.icon = 'category_outlined', @JsonKey(name: 'categoryType') this.categoryType});
  factory _CategoryCreate.fromJson(Map<String, dynamic> json) => _$CategoryCreateFromJson(json);

@override final  String name;
@override@JsonKey(name: 'parentCategoryId') final  String? parentId;
@override@JsonKey() final  String color;
@override@JsonKey() final  String icon;
@override@JsonKey(name: 'categoryType') final  String? categoryType;

/// Create a copy of CategoryCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryCreateCopyWith<_CategoryCreate> get copyWith => __$CategoryCreateCopyWithImpl<_CategoryCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CategoryCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryCreate&&(identical(other.name, name) || other.name == name)&&(identical(other.parentId, parentId) || other.parentId == parentId)&&(identical(other.color, color) || other.color == color)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.categoryType, categoryType) || other.categoryType == categoryType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,parentId,color,icon,categoryType);
}

@override
String toString() {
    return 'CategoryCreate(name: $name, parentId: $parentId, color: $color, icon: $icon, categoryType: $categoryType)';
}


}

/// @nodoc
abstract mixin class _$CategoryCreateCopyWith<$Res> implements $CategoryCreateCopyWith<$Res> {
  factory _$CategoryCreateCopyWith(_CategoryCreate value, $Res Function(_CategoryCreate) _then) = __$CategoryCreateCopyWithImpl;
@override @useResult
$Res call({
 String name,@JsonKey(name: 'parentCategoryId') String? parentId, String color, String icon,@JsonKey(name: 'categoryType') String? categoryType
});




}
/// @nodoc
class __$CategoryCreateCopyWithImpl<$Res>
    implements _$CategoryCreateCopyWith<$Res> {
  __$CategoryCreateCopyWithImpl(this._self, this._then);

  final _CategoryCreate _self;
  final $Res Function(_CategoryCreate) _then;

/// Create a copy of CategoryCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? parentId = freezed,Object? color = null,Object? icon = null,Object? categoryType = freezed,}) {
  return _then(_CategoryCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String?,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,categoryType: freezed == categoryType ? _self.categoryType : categoryType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CategoryUpdate {

 String? get name;@JsonKey(name: 'parentCategoryId') String? get parentId; String? get color; String? get icon;@JsonKey(name: 'categoryType') String? get categoryType;
/// Create a copy of CategoryUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryUpdateCopyWith<CategoryUpdate> get copyWith => _$CategoryUpdateCopyWithImpl<CategoryUpdate>(this as CategoryUpdate, _$identity);

  /// Serializes this CategoryUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CategoryUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryUpdate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.parentId, _this.parentId) || other.parentId == _this.parentId)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.categoryType, _this.categoryType) || other.categoryType == _this.categoryType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CategoryUpdate;
  return Object.hash(runtimeType,_this.name,_this.parentId,_this.color,_this.icon,_this.categoryType);
}

@override
String toString() {
  final _this = this as CategoryUpdate;
  return 'CategoryUpdate(name: ${_this.name}, parentId: ${_this.parentId}, color: ${_this.color}, icon: ${_this.icon}, categoryType: ${_this.categoryType})';
}


}

/// @nodoc
abstract mixin class $CategoryUpdateCopyWith<$Res>  {
  factory $CategoryUpdateCopyWith(CategoryUpdate value, $Res Function(CategoryUpdate) _then) = _$CategoryUpdateCopyWithImpl;
@useResult
$Res call({
 String? name,@JsonKey(name: 'parentCategoryId') String? parentId, String? color, String? icon,@JsonKey(name: 'categoryType') String? categoryType
});




}
/// @nodoc
class _$CategoryUpdateCopyWithImpl<$Res>
    implements $CategoryUpdateCopyWith<$Res> {
  _$CategoryUpdateCopyWithImpl(this._self, this._then);

  final CategoryUpdate _self;
  final $Res Function(CategoryUpdate) _then;

/// Create a copy of CategoryUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? parentId = freezed,Object? color = freezed,Object? icon = freezed,Object? categoryType = freezed,}) {
  return _then(CategoryUpdate(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,categoryType: freezed == categoryType ? _self.categoryType : categoryType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CategoryUpdate].
extension CategoryUpdatePatterns on CategoryUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryUpdate value)  $default,){
final _that = this;
switch (_that) {
case _CategoryUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name, @JsonKey(name: 'parentCategoryId')  String? parentId,  String? color,  String? icon, @JsonKey(name: 'categoryType')  String? categoryType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryUpdate() when $default != null:
return $default(_that.name,_that.parentId,_that.color,_that.icon,_that.categoryType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name, @JsonKey(name: 'parentCategoryId')  String? parentId,  String? color,  String? icon, @JsonKey(name: 'categoryType')  String? categoryType)  $default,) {final _that = this;
switch (_that) {
case _CategoryUpdate():
return $default(_that.name,_that.parentId,_that.color,_that.icon,_that.categoryType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name, @JsonKey(name: 'parentCategoryId')  String? parentId,  String? color,  String? icon, @JsonKey(name: 'categoryType')  String? categoryType)?  $default,) {final _that = this;
switch (_that) {
case _CategoryUpdate() when $default != null:
return $default(_that.name,_that.parentId,_that.color,_that.icon,_that.categoryType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CategoryUpdate implements CategoryUpdate {
  const _CategoryUpdate({this.name, @JsonKey(name: 'parentCategoryId') this.parentId, this.color, this.icon, @JsonKey(name: 'categoryType') this.categoryType});
  factory _CategoryUpdate.fromJson(Map<String, dynamic> json) => _$CategoryUpdateFromJson(json);

@override final  String? name;
@override@JsonKey(name: 'parentCategoryId') final  String? parentId;
@override final  String? color;
@override final  String? icon;
@override@JsonKey(name: 'categoryType') final  String? categoryType;

/// Create a copy of CategoryUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryUpdateCopyWith<_CategoryUpdate> get copyWith => __$CategoryUpdateCopyWithImpl<_CategoryUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CategoryUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryUpdate&&(identical(other.name, name) || other.name == name)&&(identical(other.parentId, parentId) || other.parentId == parentId)&&(identical(other.color, color) || other.color == color)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.categoryType, categoryType) || other.categoryType == categoryType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,parentId,color,icon,categoryType);
}

@override
String toString() {
    return 'CategoryUpdate(name: $name, parentId: $parentId, color: $color, icon: $icon, categoryType: $categoryType)';
}


}

/// @nodoc
abstract mixin class _$CategoryUpdateCopyWith<$Res> implements $CategoryUpdateCopyWith<$Res> {
  factory _$CategoryUpdateCopyWith(_CategoryUpdate value, $Res Function(_CategoryUpdate) _then) = __$CategoryUpdateCopyWithImpl;
@override @useResult
$Res call({
 String? name,@JsonKey(name: 'parentCategoryId') String? parentId, String? color, String? icon,@JsonKey(name: 'categoryType') String? categoryType
});




}
/// @nodoc
class __$CategoryUpdateCopyWithImpl<$Res>
    implements _$CategoryUpdateCopyWith<$Res> {
  __$CategoryUpdateCopyWithImpl(this._self, this._then);

  final _CategoryUpdate _self;
  final $Res Function(_CategoryUpdate) _then;

/// Create a copy of CategoryUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? parentId = freezed,Object? color = freezed,Object? icon = freezed,Object? categoryType = freezed,}) {
  return _then(_CategoryUpdate(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,categoryType: freezed == categoryType ? _self.categoryType : categoryType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CategoryOut {

 String get id; String get name;@JsonKey(name: 'parentCategoryId') String? get parentId; String get color; String get icon;@JsonKey(name: 'transactionCount') int get transactionCount;@JsonKey(name: 'categoryType') String? get categoryType;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt;
/// Create a copy of CategoryOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryOutCopyWith<CategoryOut> get copyWith => _$CategoryOutCopyWithImpl<CategoryOut>(this as CategoryOut, _$identity);

  /// Serializes this CategoryOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CategoryOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.parentId, _this.parentId) || other.parentId == _this.parentId)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.transactionCount, _this.transactionCount) || other.transactionCount == _this.transactionCount)&&(identical(other.categoryType, _this.categoryType) || other.categoryType == _this.categoryType)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CategoryOut;
  return Object.hash(runtimeType,_this.id,_this.name,_this.parentId,_this.color,_this.icon,_this.transactionCount,_this.categoryType,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as CategoryOut;
  return 'CategoryOut(id: ${_this.id}, name: ${_this.name}, parentId: ${_this.parentId}, color: ${_this.color}, icon: ${_this.icon}, transactionCount: ${_this.transactionCount}, categoryType: ${_this.categoryType}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $CategoryOutCopyWith<$Res>  {
  factory $CategoryOutCopyWith(CategoryOut value, $Res Function(CategoryOut) _then) = _$CategoryOutCopyWithImpl;
@useResult
$Res call({
 String id, String name,@JsonKey(name: 'parentCategoryId') String? parentId, String color, String icon,@JsonKey(name: 'transactionCount') int transactionCount,@JsonKey(name: 'categoryType') String? categoryType,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class _$CategoryOutCopyWithImpl<$Res>
    implements $CategoryOutCopyWith<$Res> {
  _$CategoryOutCopyWithImpl(this._self, this._then);

  final CategoryOut _self;
  final $Res Function(CategoryOut) _then;

/// Create a copy of CategoryOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? parentId = freezed,Object? color = null,Object? icon = null,Object? transactionCount = null,Object? categoryType = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(CategoryOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String?,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,transactionCount: null == transactionCount ? _self.transactionCount : transactionCount // ignore: cast_nullable_to_non_nullable
as int,categoryType: freezed == categoryType ? _self.categoryType : categoryType // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [CategoryOut].
extension CategoryOutPatterns on CategoryOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryOut value)  $default,){
final _that = this;
switch (_that) {
case _CategoryOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryOut value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(name: 'parentCategoryId')  String? parentId,  String color,  String icon, @JsonKey(name: 'transactionCount')  int transactionCount, @JsonKey(name: 'categoryType')  String? categoryType, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryOut() when $default != null:
return $default(_that.id,_that.name,_that.parentId,_that.color,_that.icon,_that.transactionCount,_that.categoryType,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(name: 'parentCategoryId')  String? parentId,  String color,  String icon, @JsonKey(name: 'transactionCount')  int transactionCount, @JsonKey(name: 'categoryType')  String? categoryType, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _CategoryOut():
return $default(_that.id,_that.name,_that.parentId,_that.color,_that.icon,_that.transactionCount,_that.categoryType,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @JsonKey(name: 'parentCategoryId')  String? parentId,  String color,  String icon, @JsonKey(name: 'transactionCount')  int transactionCount, @JsonKey(name: 'categoryType')  String? categoryType, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _CategoryOut() when $default != null:
return $default(_that.id,_that.name,_that.parentId,_that.color,_that.icon,_that.transactionCount,_that.categoryType,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CategoryOut implements CategoryOut {
  const _CategoryOut({required this.id, required this.name, @JsonKey(name: 'parentCategoryId') this.parentId, this.color = '#F44336', this.icon = 'category_outlined', @JsonKey(name: 'transactionCount') this.transactionCount = 0, @JsonKey(name: 'categoryType') this.categoryType, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt});
  factory _CategoryOut.fromJson(Map<String, dynamic> json) => _$CategoryOutFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey(name: 'parentCategoryId') final  String? parentId;
@override@JsonKey() final  String color;
@override@JsonKey() final  String icon;
@override@JsonKey(name: 'transactionCount') final  int transactionCount;
@override@JsonKey(name: 'categoryType') final  String? categoryType;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;

/// Create a copy of CategoryOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryOutCopyWith<_CategoryOut> get copyWith => __$CategoryOutCopyWithImpl<_CategoryOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CategoryOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryOut&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.parentId, parentId) || other.parentId == parentId)&&(identical(other.color, color) || other.color == color)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.transactionCount, transactionCount) || other.transactionCount == transactionCount)&&(identical(other.categoryType, categoryType) || other.categoryType == categoryType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,parentId,color,icon,transactionCount,categoryType,createdAt,updatedAt);
}

@override
String toString() {
    return 'CategoryOut(id: $id, name: $name, parentId: $parentId, color: $color, icon: $icon, transactionCount: $transactionCount, categoryType: $categoryType, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$CategoryOutCopyWith<$Res> implements $CategoryOutCopyWith<$Res> {
  factory _$CategoryOutCopyWith(_CategoryOut value, $Res Function(_CategoryOut) _then) = __$CategoryOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@JsonKey(name: 'parentCategoryId') String? parentId, String color, String icon,@JsonKey(name: 'transactionCount') int transactionCount,@JsonKey(name: 'categoryType') String? categoryType,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class __$CategoryOutCopyWithImpl<$Res>
    implements _$CategoryOutCopyWith<$Res> {
  __$CategoryOutCopyWithImpl(this._self, this._then);

  final _CategoryOut _self;
  final $Res Function(_CategoryOut) _then;

/// Create a copy of CategoryOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? parentId = freezed,Object? color = null,Object? icon = null,Object? transactionCount = null,Object? categoryType = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_CategoryOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String?,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,transactionCount: null == transactionCount ? _self.transactionCount : transactionCount // ignore: cast_nullable_to_non_nullable
as int,categoryType: freezed == categoryType ? _self.categoryType : categoryType // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$TagOut {

 String get id; String get name; String get color; int get displayOrder; bool get hidden; bool get deleted;@JsonKey(name: 'tagGroupId') String? get tagGroupId;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt;
/// Create a copy of TagOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TagOutCopyWith<TagOut> get copyWith => _$TagOutCopyWithImpl<TagOut>(this as TagOut, _$identity);

  /// Serializes this TagOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TagOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TagOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.displayOrder, _this.displayOrder) || other.displayOrder == _this.displayOrder)&&(identical(other.hidden, _this.hidden) || other.hidden == _this.hidden)&&(identical(other.deleted, _this.deleted) || other.deleted == _this.deleted)&&(identical(other.tagGroupId, _this.tagGroupId) || other.tagGroupId == _this.tagGroupId)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TagOut;
  return Object.hash(runtimeType,_this.id,_this.name,_this.color,_this.displayOrder,_this.hidden,_this.deleted,_this.tagGroupId,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as TagOut;
  return 'TagOut(id: ${_this.id}, name: ${_this.name}, color: ${_this.color}, displayOrder: ${_this.displayOrder}, hidden: ${_this.hidden}, deleted: ${_this.deleted}, tagGroupId: ${_this.tagGroupId}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $TagOutCopyWith<$Res>  {
  factory $TagOutCopyWith(TagOut value, $Res Function(TagOut) _then) = _$TagOutCopyWithImpl;
@useResult
$Res call({
 String id, String name, String color, int displayOrder, bool hidden, bool deleted,@JsonKey(name: 'tagGroupId') String? tagGroupId,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class _$TagOutCopyWithImpl<$Res>
    implements $TagOutCopyWith<$Res> {
  _$TagOutCopyWithImpl(this._self, this._then);

  final TagOut _self;
  final $Res Function(TagOut) _then;

/// Create a copy of TagOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? color = null,Object? displayOrder = null,Object? hidden = null,Object? deleted = null,Object? tagGroupId = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(TagOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,displayOrder: null == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int,hidden: null == hidden ? _self.hidden : hidden // ignore: cast_nullable_to_non_nullable
as bool,deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as bool,tagGroupId: freezed == tagGroupId ? _self.tagGroupId : tagGroupId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [TagOut].
extension TagOutPatterns on TagOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TagOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TagOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TagOut value)  $default,){
final _that = this;
switch (_that) {
case _TagOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TagOut value)?  $default,){
final _that = this;
switch (_that) {
case _TagOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String color,  int displayOrder,  bool hidden,  bool deleted, @JsonKey(name: 'tagGroupId')  String? tagGroupId, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TagOut() when $default != null:
return $default(_that.id,_that.name,_that.color,_that.displayOrder,_that.hidden,_that.deleted,_that.tagGroupId,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String color,  int displayOrder,  bool hidden,  bool deleted, @JsonKey(name: 'tagGroupId')  String? tagGroupId, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _TagOut():
return $default(_that.id,_that.name,_that.color,_that.displayOrder,_that.hidden,_that.deleted,_that.tagGroupId,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String color,  int displayOrder,  bool hidden,  bool deleted, @JsonKey(name: 'tagGroupId')  String? tagGroupId, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _TagOut() when $default != null:
return $default(_that.id,_that.name,_that.color,_that.displayOrder,_that.hidden,_that.deleted,_that.tagGroupId,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TagOut implements TagOut {
  const _TagOut({required this.id, required this.name, this.color = '#9E9E9E', this.displayOrder = 0, this.hidden = false, this.deleted = false, @JsonKey(name: 'tagGroupId') this.tagGroupId, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt});
  factory _TagOut.fromJson(Map<String, dynamic> json) => _$TagOutFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey() final  String color;
@override@JsonKey() final  int displayOrder;
@override@JsonKey() final  bool hidden;
@override@JsonKey() final  bool deleted;
@override@JsonKey(name: 'tagGroupId') final  String? tagGroupId;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;

/// Create a copy of TagOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TagOutCopyWith<_TagOut> get copyWith => __$TagOutCopyWithImpl<_TagOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TagOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TagOut&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.color, color) || other.color == color)&&(identical(other.displayOrder, displayOrder) || other.displayOrder == displayOrder)&&(identical(other.hidden, hidden) || other.hidden == hidden)&&(identical(other.deleted, deleted) || other.deleted == deleted)&&(identical(other.tagGroupId, tagGroupId) || other.tagGroupId == tagGroupId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,color,displayOrder,hidden,deleted,tagGroupId,createdAt,updatedAt);
}

@override
String toString() {
    return 'TagOut(id: $id, name: $name, color: $color, displayOrder: $displayOrder, hidden: $hidden, deleted: $deleted, tagGroupId: $tagGroupId, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$TagOutCopyWith<$Res> implements $TagOutCopyWith<$Res> {
  factory _$TagOutCopyWith(_TagOut value, $Res Function(_TagOut) _then) = __$TagOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String color, int displayOrder, bool hidden, bool deleted,@JsonKey(name: 'tagGroupId') String? tagGroupId,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class __$TagOutCopyWithImpl<$Res>
    implements _$TagOutCopyWith<$Res> {
  __$TagOutCopyWithImpl(this._self, this._then);

  final _TagOut _self;
  final $Res Function(_TagOut) _then;

/// Create a copy of TagOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? color = null,Object? displayOrder = null,Object? hidden = null,Object? deleted = null,Object? tagGroupId = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_TagOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,displayOrder: null == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int,hidden: null == hidden ? _self.hidden : hidden // ignore: cast_nullable_to_non_nullable
as bool,deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as bool,tagGroupId: freezed == tagGroupId ? _self.tagGroupId : tagGroupId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$AssignTagsRequest {

 List<String> get tagIds;
/// Create a copy of AssignTagsRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AssignTagsRequestCopyWith<AssignTagsRequest> get copyWith => _$AssignTagsRequestCopyWithImpl<AssignTagsRequest>(this as AssignTagsRequest, _$identity);

  /// Serializes this AssignTagsRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AssignTagsRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AssignTagsRequest&&const DeepCollectionEquality().equals(other.tagIds, _this.tagIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AssignTagsRequest;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.tagIds));
}

@override
String toString() {
  final _this = this as AssignTagsRequest;
  return 'AssignTagsRequest(tagIds: ${_this.tagIds})';
}


}

/// @nodoc
abstract mixin class $AssignTagsRequestCopyWith<$Res>  {
  factory $AssignTagsRequestCopyWith(AssignTagsRequest value, $Res Function(AssignTagsRequest) _then) = _$AssignTagsRequestCopyWithImpl;
@useResult
$Res call({
 List<String> tagIds
});




}
/// @nodoc
class _$AssignTagsRequestCopyWithImpl<$Res>
    implements $AssignTagsRequestCopyWith<$Res> {
  _$AssignTagsRequestCopyWithImpl(this._self, this._then);

  final AssignTagsRequest _self;
  final $Res Function(AssignTagsRequest) _then;

/// Create a copy of AssignTagsRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tagIds = null,}) {
  return _then(AssignTagsRequest(
tagIds: null == tagIds ? _self.tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [AssignTagsRequest].
extension AssignTagsRequestPatterns on AssignTagsRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AssignTagsRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AssignTagsRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AssignTagsRequest value)  $default,){
final _that = this;
switch (_that) {
case _AssignTagsRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AssignTagsRequest value)?  $default,){
final _that = this;
switch (_that) {
case _AssignTagsRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> tagIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AssignTagsRequest() when $default != null:
return $default(_that.tagIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> tagIds)  $default,) {final _that = this;
switch (_that) {
case _AssignTagsRequest():
return $default(_that.tagIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> tagIds)?  $default,) {final _that = this;
switch (_that) {
case _AssignTagsRequest() when $default != null:
return $default(_that.tagIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AssignTagsRequest implements AssignTagsRequest {
  const _AssignTagsRequest({ List<String> tagIds = const <String>[]}): _tagIds = tagIds;
  factory _AssignTagsRequest.fromJson(Map<String, dynamic> json) => _$AssignTagsRequestFromJson(json);

 final  List<String> _tagIds;
@override@JsonKey() List<String> get tagIds {
  if (_tagIds is EqualUnmodifiableListView) return _tagIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tagIds);
}


/// Create a copy of AssignTagsRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AssignTagsRequestCopyWith<_AssignTagsRequest> get copyWith => __$AssignTagsRequestCopyWithImpl<_AssignTagsRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AssignTagsRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AssignTagsRequest&&const DeepCollectionEquality().equals(other.tagIds, _tagIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_tagIds));
}

@override
String toString() {
    return 'AssignTagsRequest(tagIds: $tagIds)';
}


}

/// @nodoc
abstract mixin class _$AssignTagsRequestCopyWith<$Res> implements $AssignTagsRequestCopyWith<$Res> {
  factory _$AssignTagsRequestCopyWith(_AssignTagsRequest value, $Res Function(_AssignTagsRequest) _then) = __$AssignTagsRequestCopyWithImpl;
@override @useResult
$Res call({
 List<String> tagIds
});




}
/// @nodoc
class __$AssignTagsRequestCopyWithImpl<$Res>
    implements _$AssignTagsRequestCopyWith<$Res> {
  __$AssignTagsRequestCopyWithImpl(this._self, this._then);

  final _AssignTagsRequest _self;
  final $Res Function(_AssignTagsRequest) _then;

/// Create a copy of AssignTagsRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tagIds = null,}) {
  return _then(_AssignTagsRequest(
tagIds: null == tagIds ? _self._tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$TagGroupCreate {

 String get name;@JsonKey(name: 'displayOrder') int get displayOrder;
/// Create a copy of TagGroupCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TagGroupCreateCopyWith<TagGroupCreate> get copyWith => _$TagGroupCreateCopyWithImpl<TagGroupCreate>(this as TagGroupCreate, _$identity);

  /// Serializes this TagGroupCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TagGroupCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TagGroupCreate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.displayOrder, _this.displayOrder) || other.displayOrder == _this.displayOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TagGroupCreate;
  return Object.hash(runtimeType,_this.name,_this.displayOrder);
}

@override
String toString() {
  final _this = this as TagGroupCreate;
  return 'TagGroupCreate(name: ${_this.name}, displayOrder: ${_this.displayOrder})';
}


}

/// @nodoc
abstract mixin class $TagGroupCreateCopyWith<$Res>  {
  factory $TagGroupCreateCopyWith(TagGroupCreate value, $Res Function(TagGroupCreate) _then) = _$TagGroupCreateCopyWithImpl;
@useResult
$Res call({
 String name,@JsonKey(name: 'displayOrder') int displayOrder
});




}
/// @nodoc
class _$TagGroupCreateCopyWithImpl<$Res>
    implements $TagGroupCreateCopyWith<$Res> {
  _$TagGroupCreateCopyWithImpl(this._self, this._then);

  final TagGroupCreate _self;
  final $Res Function(TagGroupCreate) _then;

/// Create a copy of TagGroupCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? displayOrder = null,}) {
  return _then(TagGroupCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,displayOrder: null == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TagGroupCreate].
extension TagGroupCreatePatterns on TagGroupCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TagGroupCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TagGroupCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TagGroupCreate value)  $default,){
final _that = this;
switch (_that) {
case _TagGroupCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TagGroupCreate value)?  $default,){
final _that = this;
switch (_that) {
case _TagGroupCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name, @JsonKey(name: 'displayOrder')  int displayOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TagGroupCreate() when $default != null:
return $default(_that.name,_that.displayOrder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name, @JsonKey(name: 'displayOrder')  int displayOrder)  $default,) {final _that = this;
switch (_that) {
case _TagGroupCreate():
return $default(_that.name,_that.displayOrder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name, @JsonKey(name: 'displayOrder')  int displayOrder)?  $default,) {final _that = this;
switch (_that) {
case _TagGroupCreate() when $default != null:
return $default(_that.name,_that.displayOrder);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TagGroupCreate implements TagGroupCreate {
  const _TagGroupCreate({required this.name, @JsonKey(name: 'displayOrder') this.displayOrder = 0});
  factory _TagGroupCreate.fromJson(Map<String, dynamic> json) => _$TagGroupCreateFromJson(json);

@override final  String name;
@override@JsonKey(name: 'displayOrder') final  int displayOrder;

/// Create a copy of TagGroupCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TagGroupCreateCopyWith<_TagGroupCreate> get copyWith => __$TagGroupCreateCopyWithImpl<_TagGroupCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TagGroupCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TagGroupCreate&&(identical(other.name, name) || other.name == name)&&(identical(other.displayOrder, displayOrder) || other.displayOrder == displayOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,displayOrder);
}

@override
String toString() {
    return 'TagGroupCreate(name: $name, displayOrder: $displayOrder)';
}


}

/// @nodoc
abstract mixin class _$TagGroupCreateCopyWith<$Res> implements $TagGroupCreateCopyWith<$Res> {
  factory _$TagGroupCreateCopyWith(_TagGroupCreate value, $Res Function(_TagGroupCreate) _then) = __$TagGroupCreateCopyWithImpl;
@override @useResult
$Res call({
 String name,@JsonKey(name: 'displayOrder') int displayOrder
});




}
/// @nodoc
class __$TagGroupCreateCopyWithImpl<$Res>
    implements _$TagGroupCreateCopyWith<$Res> {
  __$TagGroupCreateCopyWithImpl(this._self, this._then);

  final _TagGroupCreate _self;
  final $Res Function(_TagGroupCreate) _then;

/// Create a copy of TagGroupCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? displayOrder = null,}) {
  return _then(_TagGroupCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,displayOrder: null == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$TagGroupUpdate {

 String? get name;@JsonKey(name: 'displayOrder') int? get displayOrder; bool? get hidden;
/// Create a copy of TagGroupUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TagGroupUpdateCopyWith<TagGroupUpdate> get copyWith => _$TagGroupUpdateCopyWithImpl<TagGroupUpdate>(this as TagGroupUpdate, _$identity);

  /// Serializes this TagGroupUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TagGroupUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TagGroupUpdate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.displayOrder, _this.displayOrder) || other.displayOrder == _this.displayOrder)&&(identical(other.hidden, _this.hidden) || other.hidden == _this.hidden));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TagGroupUpdate;
  return Object.hash(runtimeType,_this.name,_this.displayOrder,_this.hidden);
}

@override
String toString() {
  final _this = this as TagGroupUpdate;
  return 'TagGroupUpdate(name: ${_this.name}, displayOrder: ${_this.displayOrder}, hidden: ${_this.hidden})';
}


}

/// @nodoc
abstract mixin class $TagGroupUpdateCopyWith<$Res>  {
  factory $TagGroupUpdateCopyWith(TagGroupUpdate value, $Res Function(TagGroupUpdate) _then) = _$TagGroupUpdateCopyWithImpl;
@useResult
$Res call({
 String? name,@JsonKey(name: 'displayOrder') int? displayOrder, bool? hidden
});




}
/// @nodoc
class _$TagGroupUpdateCopyWithImpl<$Res>
    implements $TagGroupUpdateCopyWith<$Res> {
  _$TagGroupUpdateCopyWithImpl(this._self, this._then);

  final TagGroupUpdate _self;
  final $Res Function(TagGroupUpdate) _then;

/// Create a copy of TagGroupUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? displayOrder = freezed,Object? hidden = freezed,}) {
  return _then(TagGroupUpdate(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,displayOrder: freezed == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int?,hidden: freezed == hidden ? _self.hidden : hidden // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [TagGroupUpdate].
extension TagGroupUpdatePatterns on TagGroupUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TagGroupUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TagGroupUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TagGroupUpdate value)  $default,){
final _that = this;
switch (_that) {
case _TagGroupUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TagGroupUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _TagGroupUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name, @JsonKey(name: 'displayOrder')  int? displayOrder,  bool? hidden)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TagGroupUpdate() when $default != null:
return $default(_that.name,_that.displayOrder,_that.hidden);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name, @JsonKey(name: 'displayOrder')  int? displayOrder,  bool? hidden)  $default,) {final _that = this;
switch (_that) {
case _TagGroupUpdate():
return $default(_that.name,_that.displayOrder,_that.hidden);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name, @JsonKey(name: 'displayOrder')  int? displayOrder,  bool? hidden)?  $default,) {final _that = this;
switch (_that) {
case _TagGroupUpdate() when $default != null:
return $default(_that.name,_that.displayOrder,_that.hidden);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TagGroupUpdate implements TagGroupUpdate {
  const _TagGroupUpdate({this.name, @JsonKey(name: 'displayOrder') this.displayOrder, this.hidden});
  factory _TagGroupUpdate.fromJson(Map<String, dynamic> json) => _$TagGroupUpdateFromJson(json);

@override final  String? name;
@override@JsonKey(name: 'displayOrder') final  int? displayOrder;
@override final  bool? hidden;

/// Create a copy of TagGroupUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TagGroupUpdateCopyWith<_TagGroupUpdate> get copyWith => __$TagGroupUpdateCopyWithImpl<_TagGroupUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TagGroupUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TagGroupUpdate&&(identical(other.name, name) || other.name == name)&&(identical(other.displayOrder, displayOrder) || other.displayOrder == displayOrder)&&(identical(other.hidden, hidden) || other.hidden == hidden));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,displayOrder,hidden);
}

@override
String toString() {
    return 'TagGroupUpdate(name: $name, displayOrder: $displayOrder, hidden: $hidden)';
}


}

/// @nodoc
abstract mixin class _$TagGroupUpdateCopyWith<$Res> implements $TagGroupUpdateCopyWith<$Res> {
  factory _$TagGroupUpdateCopyWith(_TagGroupUpdate value, $Res Function(_TagGroupUpdate) _then) = __$TagGroupUpdateCopyWithImpl;
@override @useResult
$Res call({
 String? name,@JsonKey(name: 'displayOrder') int? displayOrder, bool? hidden
});




}
/// @nodoc
class __$TagGroupUpdateCopyWithImpl<$Res>
    implements _$TagGroupUpdateCopyWith<$Res> {
  __$TagGroupUpdateCopyWithImpl(this._self, this._then);

  final _TagGroupUpdate _self;
  final $Res Function(_TagGroupUpdate) _then;

/// Create a copy of TagGroupUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? displayOrder = freezed,Object? hidden = freezed,}) {
  return _then(_TagGroupUpdate(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,displayOrder: freezed == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int?,hidden: freezed == hidden ? _self.hidden : hidden // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$TagGroupOut {

 String get id; String get name;@JsonKey(name: 'displayOrder') int get displayOrder;@JsonKey(name: 'hidden') bool get hidden;@JsonKey(name: 'deleted') bool get deleted;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt;
/// Create a copy of TagGroupOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TagGroupOutCopyWith<TagGroupOut> get copyWith => _$TagGroupOutCopyWithImpl<TagGroupOut>(this as TagGroupOut, _$identity);

  /// Serializes this TagGroupOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TagGroupOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TagGroupOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.displayOrder, _this.displayOrder) || other.displayOrder == _this.displayOrder)&&(identical(other.hidden, _this.hidden) || other.hidden == _this.hidden)&&(identical(other.deleted, _this.deleted) || other.deleted == _this.deleted)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TagGroupOut;
  return Object.hash(runtimeType,_this.id,_this.name,_this.displayOrder,_this.hidden,_this.deleted,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as TagGroupOut;
  return 'TagGroupOut(id: ${_this.id}, name: ${_this.name}, displayOrder: ${_this.displayOrder}, hidden: ${_this.hidden}, deleted: ${_this.deleted}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $TagGroupOutCopyWith<$Res>  {
  factory $TagGroupOutCopyWith(TagGroupOut value, $Res Function(TagGroupOut) _then) = _$TagGroupOutCopyWithImpl;
@useResult
$Res call({
 String id, String name,@JsonKey(name: 'displayOrder') int displayOrder,@JsonKey(name: 'hidden') bool hidden,@JsonKey(name: 'deleted') bool deleted,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class _$TagGroupOutCopyWithImpl<$Res>
    implements $TagGroupOutCopyWith<$Res> {
  _$TagGroupOutCopyWithImpl(this._self, this._then);

  final TagGroupOut _self;
  final $Res Function(TagGroupOut) _then;

/// Create a copy of TagGroupOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? displayOrder = null,Object? hidden = null,Object? deleted = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(TagGroupOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,displayOrder: null == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int,hidden: null == hidden ? _self.hidden : hidden // ignore: cast_nullable_to_non_nullable
as bool,deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [TagGroupOut].
extension TagGroupOutPatterns on TagGroupOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TagGroupOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TagGroupOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TagGroupOut value)  $default,){
final _that = this;
switch (_that) {
case _TagGroupOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TagGroupOut value)?  $default,){
final _that = this;
switch (_that) {
case _TagGroupOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(name: 'displayOrder')  int displayOrder, @JsonKey(name: 'hidden')  bool hidden, @JsonKey(name: 'deleted')  bool deleted, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TagGroupOut() when $default != null:
return $default(_that.id,_that.name,_that.displayOrder,_that.hidden,_that.deleted,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(name: 'displayOrder')  int displayOrder, @JsonKey(name: 'hidden')  bool hidden, @JsonKey(name: 'deleted')  bool deleted, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _TagGroupOut():
return $default(_that.id,_that.name,_that.displayOrder,_that.hidden,_that.deleted,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @JsonKey(name: 'displayOrder')  int displayOrder, @JsonKey(name: 'hidden')  bool hidden, @JsonKey(name: 'deleted')  bool deleted, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _TagGroupOut() when $default != null:
return $default(_that.id,_that.name,_that.displayOrder,_that.hidden,_that.deleted,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TagGroupOut implements TagGroupOut {
  const _TagGroupOut({required this.id, required this.name, @JsonKey(name: 'displayOrder') this.displayOrder = 0, @JsonKey(name: 'hidden') this.hidden = false, @JsonKey(name: 'deleted') this.deleted = false, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt});
  factory _TagGroupOut.fromJson(Map<String, dynamic> json) => _$TagGroupOutFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey(name: 'displayOrder') final  int displayOrder;
@override@JsonKey(name: 'hidden') final  bool hidden;
@override@JsonKey(name: 'deleted') final  bool deleted;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;

/// Create a copy of TagGroupOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TagGroupOutCopyWith<_TagGroupOut> get copyWith => __$TagGroupOutCopyWithImpl<_TagGroupOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TagGroupOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TagGroupOut&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.displayOrder, displayOrder) || other.displayOrder == displayOrder)&&(identical(other.hidden, hidden) || other.hidden == hidden)&&(identical(other.deleted, deleted) || other.deleted == deleted)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,displayOrder,hidden,deleted,createdAt,updatedAt);
}

@override
String toString() {
    return 'TagGroupOut(id: $id, name: $name, displayOrder: $displayOrder, hidden: $hidden, deleted: $deleted, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$TagGroupOutCopyWith<$Res> implements $TagGroupOutCopyWith<$Res> {
  factory _$TagGroupOutCopyWith(_TagGroupOut value, $Res Function(_TagGroupOut) _then) = __$TagGroupOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@JsonKey(name: 'displayOrder') int displayOrder,@JsonKey(name: 'hidden') bool hidden,@JsonKey(name: 'deleted') bool deleted,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class __$TagGroupOutCopyWithImpl<$Res>
    implements _$TagGroupOutCopyWith<$Res> {
  __$TagGroupOutCopyWithImpl(this._self, this._then);

  final _TagGroupOut _self;
  final $Res Function(_TagGroupOut) _then;

/// Create a copy of TagGroupOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? displayOrder = null,Object? hidden = null,Object? deleted = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_TagGroupOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,displayOrder: null == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int,hidden: null == hidden ? _self.hidden : hidden // ignore: cast_nullable_to_non_nullable
as bool,deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$TagCreate {

 String get name; String get color;@JsonKey(name: 'displayOrder') int get displayOrder;@JsonKey(name: 'tagGroupId') String? get tagGroupId;
/// Create a copy of TagCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TagCreateCopyWith<TagCreate> get copyWith => _$TagCreateCopyWithImpl<TagCreate>(this as TagCreate, _$identity);

  /// Serializes this TagCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TagCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TagCreate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.displayOrder, _this.displayOrder) || other.displayOrder == _this.displayOrder)&&(identical(other.tagGroupId, _this.tagGroupId) || other.tagGroupId == _this.tagGroupId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TagCreate;
  return Object.hash(runtimeType,_this.name,_this.color,_this.displayOrder,_this.tagGroupId);
}

@override
String toString() {
  final _this = this as TagCreate;
  return 'TagCreate(name: ${_this.name}, color: ${_this.color}, displayOrder: ${_this.displayOrder}, tagGroupId: ${_this.tagGroupId})';
}


}

/// @nodoc
abstract mixin class $TagCreateCopyWith<$Res>  {
  factory $TagCreateCopyWith(TagCreate value, $Res Function(TagCreate) _then) = _$TagCreateCopyWithImpl;
@useResult
$Res call({
 String name, String color,@JsonKey(name: 'displayOrder') int displayOrder,@JsonKey(name: 'tagGroupId') String? tagGroupId
});




}
/// @nodoc
class _$TagCreateCopyWithImpl<$Res>
    implements $TagCreateCopyWith<$Res> {
  _$TagCreateCopyWithImpl(this._self, this._then);

  final TagCreate _self;
  final $Res Function(TagCreate) _then;

/// Create a copy of TagCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? color = null,Object? displayOrder = null,Object? tagGroupId = freezed,}) {
  return _then(TagCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,displayOrder: null == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int,tagGroupId: freezed == tagGroupId ? _self.tagGroupId : tagGroupId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TagCreate].
extension TagCreatePatterns on TagCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TagCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TagCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TagCreate value)  $default,){
final _that = this;
switch (_that) {
case _TagCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TagCreate value)?  $default,){
final _that = this;
switch (_that) {
case _TagCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String color, @JsonKey(name: 'displayOrder')  int displayOrder, @JsonKey(name: 'tagGroupId')  String? tagGroupId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TagCreate() when $default != null:
return $default(_that.name,_that.color,_that.displayOrder,_that.tagGroupId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String color, @JsonKey(name: 'displayOrder')  int displayOrder, @JsonKey(name: 'tagGroupId')  String? tagGroupId)  $default,) {final _that = this;
switch (_that) {
case _TagCreate():
return $default(_that.name,_that.color,_that.displayOrder,_that.tagGroupId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String color, @JsonKey(name: 'displayOrder')  int displayOrder, @JsonKey(name: 'tagGroupId')  String? tagGroupId)?  $default,) {final _that = this;
switch (_that) {
case _TagCreate() when $default != null:
return $default(_that.name,_that.color,_that.displayOrder,_that.tagGroupId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TagCreate implements TagCreate {
  const _TagCreate({required this.name, this.color = '#9E9E9E', @JsonKey(name: 'displayOrder') this.displayOrder = 0, @JsonKey(name: 'tagGroupId') this.tagGroupId});
  factory _TagCreate.fromJson(Map<String, dynamic> json) => _$TagCreateFromJson(json);

@override final  String name;
@override@JsonKey() final  String color;
@override@JsonKey(name: 'displayOrder') final  int displayOrder;
@override@JsonKey(name: 'tagGroupId') final  String? tagGroupId;

/// Create a copy of TagCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TagCreateCopyWith<_TagCreate> get copyWith => __$TagCreateCopyWithImpl<_TagCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TagCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TagCreate&&(identical(other.name, name) || other.name == name)&&(identical(other.color, color) || other.color == color)&&(identical(other.displayOrder, displayOrder) || other.displayOrder == displayOrder)&&(identical(other.tagGroupId, tagGroupId) || other.tagGroupId == tagGroupId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,color,displayOrder,tagGroupId);
}

@override
String toString() {
    return 'TagCreate(name: $name, color: $color, displayOrder: $displayOrder, tagGroupId: $tagGroupId)';
}


}

/// @nodoc
abstract mixin class _$TagCreateCopyWith<$Res> implements $TagCreateCopyWith<$Res> {
  factory _$TagCreateCopyWith(_TagCreate value, $Res Function(_TagCreate) _then) = __$TagCreateCopyWithImpl;
@override @useResult
$Res call({
 String name, String color,@JsonKey(name: 'displayOrder') int displayOrder,@JsonKey(name: 'tagGroupId') String? tagGroupId
});




}
/// @nodoc
class __$TagCreateCopyWithImpl<$Res>
    implements _$TagCreateCopyWith<$Res> {
  __$TagCreateCopyWithImpl(this._self, this._then);

  final _TagCreate _self;
  final $Res Function(_TagCreate) _then;

/// Create a copy of TagCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? color = null,Object? displayOrder = null,Object? tagGroupId = freezed,}) {
  return _then(_TagCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,displayOrder: null == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int,tagGroupId: freezed == tagGroupId ? _self.tagGroupId : tagGroupId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$TagUpdate {

 String? get name; String? get color;@JsonKey(name: 'displayOrder') int? get displayOrder; bool? get hidden;@JsonKey(name: 'tagGroupId') String? get tagGroupId;
/// Create a copy of TagUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TagUpdateCopyWith<TagUpdate> get copyWith => _$TagUpdateCopyWithImpl<TagUpdate>(this as TagUpdate, _$identity);

  /// Serializes this TagUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TagUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TagUpdate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.displayOrder, _this.displayOrder) || other.displayOrder == _this.displayOrder)&&(identical(other.hidden, _this.hidden) || other.hidden == _this.hidden)&&(identical(other.tagGroupId, _this.tagGroupId) || other.tagGroupId == _this.tagGroupId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TagUpdate;
  return Object.hash(runtimeType,_this.name,_this.color,_this.displayOrder,_this.hidden,_this.tagGroupId);
}

@override
String toString() {
  final _this = this as TagUpdate;
  return 'TagUpdate(name: ${_this.name}, color: ${_this.color}, displayOrder: ${_this.displayOrder}, hidden: ${_this.hidden}, tagGroupId: ${_this.tagGroupId})';
}


}

/// @nodoc
abstract mixin class $TagUpdateCopyWith<$Res>  {
  factory $TagUpdateCopyWith(TagUpdate value, $Res Function(TagUpdate) _then) = _$TagUpdateCopyWithImpl;
@useResult
$Res call({
 String? name, String? color,@JsonKey(name: 'displayOrder') int? displayOrder, bool? hidden,@JsonKey(name: 'tagGroupId') String? tagGroupId
});




}
/// @nodoc
class _$TagUpdateCopyWithImpl<$Res>
    implements $TagUpdateCopyWith<$Res> {
  _$TagUpdateCopyWithImpl(this._self, this._then);

  final TagUpdate _self;
  final $Res Function(TagUpdate) _then;

/// Create a copy of TagUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? color = freezed,Object? displayOrder = freezed,Object? hidden = freezed,Object? tagGroupId = freezed,}) {
  return _then(TagUpdate(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,displayOrder: freezed == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int?,hidden: freezed == hidden ? _self.hidden : hidden // ignore: cast_nullable_to_non_nullable
as bool?,tagGroupId: freezed == tagGroupId ? _self.tagGroupId : tagGroupId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TagUpdate].
extension TagUpdatePatterns on TagUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TagUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TagUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TagUpdate value)  $default,){
final _that = this;
switch (_that) {
case _TagUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TagUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _TagUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  String? color, @JsonKey(name: 'displayOrder')  int? displayOrder,  bool? hidden, @JsonKey(name: 'tagGroupId')  String? tagGroupId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TagUpdate() when $default != null:
return $default(_that.name,_that.color,_that.displayOrder,_that.hidden,_that.tagGroupId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  String? color, @JsonKey(name: 'displayOrder')  int? displayOrder,  bool? hidden, @JsonKey(name: 'tagGroupId')  String? tagGroupId)  $default,) {final _that = this;
switch (_that) {
case _TagUpdate():
return $default(_that.name,_that.color,_that.displayOrder,_that.hidden,_that.tagGroupId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  String? color, @JsonKey(name: 'displayOrder')  int? displayOrder,  bool? hidden, @JsonKey(name: 'tagGroupId')  String? tagGroupId)?  $default,) {final _that = this;
switch (_that) {
case _TagUpdate() when $default != null:
return $default(_that.name,_that.color,_that.displayOrder,_that.hidden,_that.tagGroupId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TagUpdate implements TagUpdate {
  const _TagUpdate({this.name, this.color, @JsonKey(name: 'displayOrder') this.displayOrder, this.hidden, @JsonKey(name: 'tagGroupId') this.tagGroupId});
  factory _TagUpdate.fromJson(Map<String, dynamic> json) => _$TagUpdateFromJson(json);

@override final  String? name;
@override final  String? color;
@override@JsonKey(name: 'displayOrder') final  int? displayOrder;
@override final  bool? hidden;
@override@JsonKey(name: 'tagGroupId') final  String? tagGroupId;

/// Create a copy of TagUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TagUpdateCopyWith<_TagUpdate> get copyWith => __$TagUpdateCopyWithImpl<_TagUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TagUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TagUpdate&&(identical(other.name, name) || other.name == name)&&(identical(other.color, color) || other.color == color)&&(identical(other.displayOrder, displayOrder) || other.displayOrder == displayOrder)&&(identical(other.hidden, hidden) || other.hidden == hidden)&&(identical(other.tagGroupId, tagGroupId) || other.tagGroupId == tagGroupId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,color,displayOrder,hidden,tagGroupId);
}

@override
String toString() {
    return 'TagUpdate(name: $name, color: $color, displayOrder: $displayOrder, hidden: $hidden, tagGroupId: $tagGroupId)';
}


}

/// @nodoc
abstract mixin class _$TagUpdateCopyWith<$Res> implements $TagUpdateCopyWith<$Res> {
  factory _$TagUpdateCopyWith(_TagUpdate value, $Res Function(_TagUpdate) _then) = __$TagUpdateCopyWithImpl;
@override @useResult
$Res call({
 String? name, String? color,@JsonKey(name: 'displayOrder') int? displayOrder, bool? hidden,@JsonKey(name: 'tagGroupId') String? tagGroupId
});




}
/// @nodoc
class __$TagUpdateCopyWithImpl<$Res>
    implements _$TagUpdateCopyWith<$Res> {
  __$TagUpdateCopyWithImpl(this._self, this._then);

  final _TagUpdate _self;
  final $Res Function(_TagUpdate) _then;

/// Create a copy of TagUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? color = freezed,Object? displayOrder = freezed,Object? hidden = freezed,Object? tagGroupId = freezed,}) {
  return _then(_TagUpdate(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,displayOrder: freezed == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int?,hidden: freezed == hidden ? _self.hidden : hidden // ignore: cast_nullable_to_non_nullable
as bool?,tagGroupId: freezed == tagGroupId ? _self.tagGroupId : tagGroupId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ReorderItem {

 String get id;@JsonKey(name: 'displayOrder') int get displayOrder;
/// Create a copy of ReorderItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReorderItemCopyWith<ReorderItem> get copyWith => _$ReorderItemCopyWithImpl<ReorderItem>(this as ReorderItem, _$identity);

  /// Serializes this ReorderItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReorderItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReorderItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.displayOrder, _this.displayOrder) || other.displayOrder == _this.displayOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReorderItem;
  return Object.hash(runtimeType,_this.id,_this.displayOrder);
}

@override
String toString() {
  final _this = this as ReorderItem;
  return 'ReorderItem(id: ${_this.id}, displayOrder: ${_this.displayOrder})';
}


}

/// @nodoc
abstract mixin class $ReorderItemCopyWith<$Res>  {
  factory $ReorderItemCopyWith(ReorderItem value, $Res Function(ReorderItem) _then) = _$ReorderItemCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'displayOrder') int displayOrder
});




}
/// @nodoc
class _$ReorderItemCopyWithImpl<$Res>
    implements $ReorderItemCopyWith<$Res> {
  _$ReorderItemCopyWithImpl(this._self, this._then);

  final ReorderItem _self;
  final $Res Function(ReorderItem) _then;

/// Create a copy of ReorderItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? displayOrder = null,}) {
  return _then(ReorderItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,displayOrder: null == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ReorderItem].
extension ReorderItemPatterns on ReorderItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReorderItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReorderItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReorderItem value)  $default,){
final _that = this;
switch (_that) {
case _ReorderItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReorderItem value)?  $default,){
final _that = this;
switch (_that) {
case _ReorderItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'displayOrder')  int displayOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReorderItem() when $default != null:
return $default(_that.id,_that.displayOrder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'displayOrder')  int displayOrder)  $default,) {final _that = this;
switch (_that) {
case _ReorderItem():
return $default(_that.id,_that.displayOrder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'displayOrder')  int displayOrder)?  $default,) {final _that = this;
switch (_that) {
case _ReorderItem() when $default != null:
return $default(_that.id,_that.displayOrder);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReorderItem implements ReorderItem {
  const _ReorderItem({required this.id, @JsonKey(name: 'displayOrder') required this.displayOrder});
  factory _ReorderItem.fromJson(Map<String, dynamic> json) => _$ReorderItemFromJson(json);

@override final  String id;
@override@JsonKey(name: 'displayOrder') final  int displayOrder;

/// Create a copy of ReorderItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReorderItemCopyWith<_ReorderItem> get copyWith => __$ReorderItemCopyWithImpl<_ReorderItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReorderItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReorderItem&&(identical(other.id, id) || other.id == id)&&(identical(other.displayOrder, displayOrder) || other.displayOrder == displayOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,displayOrder);
}

@override
String toString() {
    return 'ReorderItem(id: $id, displayOrder: $displayOrder)';
}


}

/// @nodoc
abstract mixin class _$ReorderItemCopyWith<$Res> implements $ReorderItemCopyWith<$Res> {
  factory _$ReorderItemCopyWith(_ReorderItem value, $Res Function(_ReorderItem) _then) = __$ReorderItemCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'displayOrder') int displayOrder
});




}
/// @nodoc
class __$ReorderItemCopyWithImpl<$Res>
    implements _$ReorderItemCopyWith<$Res> {
  __$ReorderItemCopyWithImpl(this._self, this._then);

  final _ReorderItem _self;
  final $Res Function(_ReorderItem) _then;

/// Create a copy of ReorderItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? displayOrder = null,}) {
  return _then(_ReorderItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,displayOrder: null == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ReorderRequest {

 List<ReorderItem> get items;
/// Create a copy of ReorderRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReorderRequestCopyWith<ReorderRequest> get copyWith => _$ReorderRequestCopyWithImpl<ReorderRequest>(this as ReorderRequest, _$identity);

  /// Serializes this ReorderRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReorderRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReorderRequest&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReorderRequest;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as ReorderRequest;
  return 'ReorderRequest(items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $ReorderRequestCopyWith<$Res>  {
  factory $ReorderRequestCopyWith(ReorderRequest value, $Res Function(ReorderRequest) _then) = _$ReorderRequestCopyWithImpl;
@useResult
$Res call({
 List<ReorderItem> items
});




}
/// @nodoc
class _$ReorderRequestCopyWithImpl<$Res>
    implements $ReorderRequestCopyWith<$Res> {
  _$ReorderRequestCopyWithImpl(this._self, this._then);

  final ReorderRequest _self;
  final $Res Function(ReorderRequest) _then;

/// Create a copy of ReorderRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,}) {
  return _then(ReorderRequest(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ReorderItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [ReorderRequest].
extension ReorderRequestPatterns on ReorderRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReorderRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReorderRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReorderRequest value)  $default,){
final _that = this;
switch (_that) {
case _ReorderRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReorderRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ReorderRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ReorderItem> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReorderRequest() when $default != null:
return $default(_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ReorderItem> items)  $default,) {final _that = this;
switch (_that) {
case _ReorderRequest():
return $default(_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ReorderItem> items)?  $default,) {final _that = this;
switch (_that) {
case _ReorderRequest() when $default != null:
return $default(_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReorderRequest implements ReorderRequest {
  const _ReorderRequest({ List<ReorderItem> items = const <ReorderItem>[]}): _items = items;
  factory _ReorderRequest.fromJson(Map<String, dynamic> json) => _$ReorderRequestFromJson(json);

 final  List<ReorderItem> _items;
@override@JsonKey() List<ReorderItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of ReorderRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReorderRequestCopyWith<_ReorderRequest> get copyWith => __$ReorderRequestCopyWithImpl<_ReorderRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReorderRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReorderRequest&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'ReorderRequest(items: $items)';
}


}

/// @nodoc
abstract mixin class _$ReorderRequestCopyWith<$Res> implements $ReorderRequestCopyWith<$Res> {
  factory _$ReorderRequestCopyWith(_ReorderRequest value, $Res Function(_ReorderRequest) _then) = __$ReorderRequestCopyWithImpl;
@override @useResult
$Res call({
 List<ReorderItem> items
});




}
/// @nodoc
class __$ReorderRequestCopyWithImpl<$Res>
    implements _$ReorderRequestCopyWith<$Res> {
  __$ReorderRequestCopyWithImpl(this._self, this._then);

  final _ReorderRequest _self;
  final $Res Function(_ReorderRequest) _then;

/// Create a copy of ReorderRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,}) {
  return _then(_ReorderRequest(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ReorderItem>,
  ));
}


}


/// @nodoc
mixin _$TemplateCreate {

 String get name; String get templateType; TransactionType get transactionType;@JsonKey(name: 'accountId') String? get accountId;@JsonKey(name: 'categoryId') String? get categoryId; String get amount;@JsonKey(name: 'relatedAccountId') String? get relatedAccountId;@JsonKey(name: 'relatedAccountAmount') String get relatedAccountAmount; String get comment; ScheduleType get scheduleType; int get scheduleInterval;@JsonKey(name: 'scheduleNextTime') String get scheduleNextTime;@JsonKey(name: 'autoExecute') bool get autoExecute;@JsonKey(name: 'isActive') bool get isActive;@JsonKey(name: 'scheduleDaysOfWeek') String get scheduleDaysOfWeek;@JsonKey(name: 'scheduleDayOfMonth') int? get scheduleDayOfMonth;@JsonKey(name: 'scheduleMonthAnchor') int? get scheduleMonthAnchor;@JsonKey(name: 'scheduleDayAnchor') int? get scheduleDayAnchor;@JsonKey(name: 'scheduleTimezone') String get scheduleTimezone;@JsonKey(name: 'scheduleStartDate') int get scheduleStartDate;@JsonKey(name: 'scheduleEndDate') int get scheduleEndDate;@JsonKey(name: 'scheduleOccurrenceCount') int? get scheduleOccurrenceCount;
/// Create a copy of TemplateCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TemplateCreateCopyWith<TemplateCreate> get copyWith => _$TemplateCreateCopyWithImpl<TemplateCreate>(this as TemplateCreate, _$identity);

  /// Serializes this TemplateCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TemplateCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TemplateCreate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.templateType, _this.templateType) || other.templateType == _this.templateType)&&(identical(other.transactionType, _this.transactionType) || other.transactionType == _this.transactionType)&&(identical(other.accountId, _this.accountId) || other.accountId == _this.accountId)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.relatedAccountId, _this.relatedAccountId) || other.relatedAccountId == _this.relatedAccountId)&&(identical(other.relatedAccountAmount, _this.relatedAccountAmount) || other.relatedAccountAmount == _this.relatedAccountAmount)&&(identical(other.comment, _this.comment) || other.comment == _this.comment)&&(identical(other.scheduleType, _this.scheduleType) || other.scheduleType == _this.scheduleType)&&(identical(other.scheduleInterval, _this.scheduleInterval) || other.scheduleInterval == _this.scheduleInterval)&&(identical(other.scheduleNextTime, _this.scheduleNextTime) || other.scheduleNextTime == _this.scheduleNextTime)&&(identical(other.autoExecute, _this.autoExecute) || other.autoExecute == _this.autoExecute)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive)&&(identical(other.scheduleDaysOfWeek, _this.scheduleDaysOfWeek) || other.scheduleDaysOfWeek == _this.scheduleDaysOfWeek)&&(identical(other.scheduleDayOfMonth, _this.scheduleDayOfMonth) || other.scheduleDayOfMonth == _this.scheduleDayOfMonth)&&(identical(other.scheduleMonthAnchor, _this.scheduleMonthAnchor) || other.scheduleMonthAnchor == _this.scheduleMonthAnchor)&&(identical(other.scheduleDayAnchor, _this.scheduleDayAnchor) || other.scheduleDayAnchor == _this.scheduleDayAnchor)&&(identical(other.scheduleTimezone, _this.scheduleTimezone) || other.scheduleTimezone == _this.scheduleTimezone)&&(identical(other.scheduleStartDate, _this.scheduleStartDate) || other.scheduleStartDate == _this.scheduleStartDate)&&(identical(other.scheduleEndDate, _this.scheduleEndDate) || other.scheduleEndDate == _this.scheduleEndDate)&&(identical(other.scheduleOccurrenceCount, _this.scheduleOccurrenceCount) || other.scheduleOccurrenceCount == _this.scheduleOccurrenceCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TemplateCreate;
  return Object.hashAll([runtimeType,_this.name,_this.templateType,_this.transactionType,_this.accountId,_this.categoryId,_this.amount,_this.relatedAccountId,_this.relatedAccountAmount,_this.comment,_this.scheduleType,_this.scheduleInterval,_this.scheduleNextTime,_this.autoExecute,_this.isActive,_this.scheduleDaysOfWeek,_this.scheduleDayOfMonth,_this.scheduleMonthAnchor,_this.scheduleDayAnchor,_this.scheduleTimezone,_this.scheduleStartDate,_this.scheduleEndDate,_this.scheduleOccurrenceCount]);
}

@override
String toString() {
  final _this = this as TemplateCreate;
  return 'TemplateCreate(name: ${_this.name}, templateType: ${_this.templateType}, transactionType: ${_this.transactionType}, accountId: ${_this.accountId}, categoryId: ${_this.categoryId}, amount: ${_this.amount}, relatedAccountId: ${_this.relatedAccountId}, relatedAccountAmount: ${_this.relatedAccountAmount}, comment: ${_this.comment}, scheduleType: ${_this.scheduleType}, scheduleInterval: ${_this.scheduleInterval}, scheduleNextTime: ${_this.scheduleNextTime}, autoExecute: ${_this.autoExecute}, isActive: ${_this.isActive}, scheduleDaysOfWeek: ${_this.scheduleDaysOfWeek}, scheduleDayOfMonth: ${_this.scheduleDayOfMonth}, scheduleMonthAnchor: ${_this.scheduleMonthAnchor}, scheduleDayAnchor: ${_this.scheduleDayAnchor}, scheduleTimezone: ${_this.scheduleTimezone}, scheduleStartDate: ${_this.scheduleStartDate}, scheduleEndDate: ${_this.scheduleEndDate}, scheduleOccurrenceCount: ${_this.scheduleOccurrenceCount})';
}


}

/// @nodoc
abstract mixin class $TemplateCreateCopyWith<$Res>  {
  factory $TemplateCreateCopyWith(TemplateCreate value, $Res Function(TemplateCreate) _then) = _$TemplateCreateCopyWithImpl;
@useResult
$Res call({
 String name, String templateType, TransactionType transactionType,@JsonKey(name: 'accountId') String? accountId,@JsonKey(name: 'categoryId') String? categoryId, String amount,@JsonKey(name: 'relatedAccountId') String? relatedAccountId,@JsonKey(name: 'relatedAccountAmount') String relatedAccountAmount, String comment, ScheduleType scheduleType, int scheduleInterval,@JsonKey(name: 'scheduleNextTime') String scheduleNextTime,@JsonKey(name: 'autoExecute') bool autoExecute,@JsonKey(name: 'isActive') bool isActive,@JsonKey(name: 'scheduleDaysOfWeek') String scheduleDaysOfWeek,@JsonKey(name: 'scheduleDayOfMonth') int? scheduleDayOfMonth,@JsonKey(name: 'scheduleMonthAnchor') int? scheduleMonthAnchor,@JsonKey(name: 'scheduleDayAnchor') int? scheduleDayAnchor,@JsonKey(name: 'scheduleTimezone') String scheduleTimezone,@JsonKey(name: 'scheduleStartDate') int scheduleStartDate,@JsonKey(name: 'scheduleEndDate') int scheduleEndDate,@JsonKey(name: 'scheduleOccurrenceCount') int? scheduleOccurrenceCount
});




}
/// @nodoc
class _$TemplateCreateCopyWithImpl<$Res>
    implements $TemplateCreateCopyWith<$Res> {
  _$TemplateCreateCopyWithImpl(this._self, this._then);

  final TemplateCreate _self;
  final $Res Function(TemplateCreate) _then;

/// Create a copy of TemplateCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? templateType = null,Object? transactionType = null,Object? accountId = freezed,Object? categoryId = freezed,Object? amount = null,Object? relatedAccountId = freezed,Object? relatedAccountAmount = null,Object? comment = null,Object? scheduleType = null,Object? scheduleInterval = null,Object? scheduleNextTime = null,Object? autoExecute = null,Object? isActive = null,Object? scheduleDaysOfWeek = null,Object? scheduleDayOfMonth = freezed,Object? scheduleMonthAnchor = freezed,Object? scheduleDayAnchor = freezed,Object? scheduleTimezone = null,Object? scheduleStartDate = null,Object? scheduleEndDate = null,Object? scheduleOccurrenceCount = freezed,}) {
  return _then(TemplateCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,templateType: null == templateType ? _self.templateType : templateType // ignore: cast_nullable_to_non_nullable
as String,transactionType: null == transactionType ? _self.transactionType : transactionType // ignore: cast_nullable_to_non_nullable
as TransactionType,accountId: freezed == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,relatedAccountId: freezed == relatedAccountId ? _self.relatedAccountId : relatedAccountId // ignore: cast_nullable_to_non_nullable
as String?,relatedAccountAmount: null == relatedAccountAmount ? _self.relatedAccountAmount : relatedAccountAmount // ignore: cast_nullable_to_non_nullable
as String,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,scheduleType: null == scheduleType ? _self.scheduleType : scheduleType // ignore: cast_nullable_to_non_nullable
as ScheduleType,scheduleInterval: null == scheduleInterval ? _self.scheduleInterval : scheduleInterval // ignore: cast_nullable_to_non_nullable
as int,scheduleNextTime: null == scheduleNextTime ? _self.scheduleNextTime : scheduleNextTime // ignore: cast_nullable_to_non_nullable
as String,autoExecute: null == autoExecute ? _self.autoExecute : autoExecute // ignore: cast_nullable_to_non_nullable
as bool,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,scheduleDaysOfWeek: null == scheduleDaysOfWeek ? _self.scheduleDaysOfWeek : scheduleDaysOfWeek // ignore: cast_nullable_to_non_nullable
as String,scheduleDayOfMonth: freezed == scheduleDayOfMonth ? _self.scheduleDayOfMonth : scheduleDayOfMonth // ignore: cast_nullable_to_non_nullable
as int?,scheduleMonthAnchor: freezed == scheduleMonthAnchor ? _self.scheduleMonthAnchor : scheduleMonthAnchor // ignore: cast_nullable_to_non_nullable
as int?,scheduleDayAnchor: freezed == scheduleDayAnchor ? _self.scheduleDayAnchor : scheduleDayAnchor // ignore: cast_nullable_to_non_nullable
as int?,scheduleTimezone: null == scheduleTimezone ? _self.scheduleTimezone : scheduleTimezone // ignore: cast_nullable_to_non_nullable
as String,scheduleStartDate: null == scheduleStartDate ? _self.scheduleStartDate : scheduleStartDate // ignore: cast_nullable_to_non_nullable
as int,scheduleEndDate: null == scheduleEndDate ? _self.scheduleEndDate : scheduleEndDate // ignore: cast_nullable_to_non_nullable
as int,scheduleOccurrenceCount: freezed == scheduleOccurrenceCount ? _self.scheduleOccurrenceCount : scheduleOccurrenceCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [TemplateCreate].
extension TemplateCreatePatterns on TemplateCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TemplateCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TemplateCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TemplateCreate value)  $default,){
final _that = this;
switch (_that) {
case _TemplateCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TemplateCreate value)?  $default,){
final _that = this;
switch (_that) {
case _TemplateCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String templateType,  TransactionType transactionType, @JsonKey(name: 'accountId')  String? accountId, @JsonKey(name: 'categoryId')  String? categoryId,  String amount, @JsonKey(name: 'relatedAccountId')  String? relatedAccountId, @JsonKey(name: 'relatedAccountAmount')  String relatedAccountAmount,  String comment,  ScheduleType scheduleType,  int scheduleInterval, @JsonKey(name: 'scheduleNextTime')  String scheduleNextTime, @JsonKey(name: 'autoExecute')  bool autoExecute, @JsonKey(name: 'isActive')  bool isActive, @JsonKey(name: 'scheduleDaysOfWeek')  String scheduleDaysOfWeek, @JsonKey(name: 'scheduleDayOfMonth')  int? scheduleDayOfMonth, @JsonKey(name: 'scheduleMonthAnchor')  int? scheduleMonthAnchor, @JsonKey(name: 'scheduleDayAnchor')  int? scheduleDayAnchor, @JsonKey(name: 'scheduleTimezone')  String scheduleTimezone, @JsonKey(name: 'scheduleStartDate')  int scheduleStartDate, @JsonKey(name: 'scheduleEndDate')  int scheduleEndDate, @JsonKey(name: 'scheduleOccurrenceCount')  int? scheduleOccurrenceCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TemplateCreate() when $default != null:
return $default(_that.name,_that.templateType,_that.transactionType,_that.accountId,_that.categoryId,_that.amount,_that.relatedAccountId,_that.relatedAccountAmount,_that.comment,_that.scheduleType,_that.scheduleInterval,_that.scheduleNextTime,_that.autoExecute,_that.isActive,_that.scheduleDaysOfWeek,_that.scheduleDayOfMonth,_that.scheduleMonthAnchor,_that.scheduleDayAnchor,_that.scheduleTimezone,_that.scheduleStartDate,_that.scheduleEndDate,_that.scheduleOccurrenceCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String templateType,  TransactionType transactionType, @JsonKey(name: 'accountId')  String? accountId, @JsonKey(name: 'categoryId')  String? categoryId,  String amount, @JsonKey(name: 'relatedAccountId')  String? relatedAccountId, @JsonKey(name: 'relatedAccountAmount')  String relatedAccountAmount,  String comment,  ScheduleType scheduleType,  int scheduleInterval, @JsonKey(name: 'scheduleNextTime')  String scheduleNextTime, @JsonKey(name: 'autoExecute')  bool autoExecute, @JsonKey(name: 'isActive')  bool isActive, @JsonKey(name: 'scheduleDaysOfWeek')  String scheduleDaysOfWeek, @JsonKey(name: 'scheduleDayOfMonth')  int? scheduleDayOfMonth, @JsonKey(name: 'scheduleMonthAnchor')  int? scheduleMonthAnchor, @JsonKey(name: 'scheduleDayAnchor')  int? scheduleDayAnchor, @JsonKey(name: 'scheduleTimezone')  String scheduleTimezone, @JsonKey(name: 'scheduleStartDate')  int scheduleStartDate, @JsonKey(name: 'scheduleEndDate')  int scheduleEndDate, @JsonKey(name: 'scheduleOccurrenceCount')  int? scheduleOccurrenceCount)  $default,) {final _that = this;
switch (_that) {
case _TemplateCreate():
return $default(_that.name,_that.templateType,_that.transactionType,_that.accountId,_that.categoryId,_that.amount,_that.relatedAccountId,_that.relatedAccountAmount,_that.comment,_that.scheduleType,_that.scheduleInterval,_that.scheduleNextTime,_that.autoExecute,_that.isActive,_that.scheduleDaysOfWeek,_that.scheduleDayOfMonth,_that.scheduleMonthAnchor,_that.scheduleDayAnchor,_that.scheduleTimezone,_that.scheduleStartDate,_that.scheduleEndDate,_that.scheduleOccurrenceCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String templateType,  TransactionType transactionType, @JsonKey(name: 'accountId')  String? accountId, @JsonKey(name: 'categoryId')  String? categoryId,  String amount, @JsonKey(name: 'relatedAccountId')  String? relatedAccountId, @JsonKey(name: 'relatedAccountAmount')  String relatedAccountAmount,  String comment,  ScheduleType scheduleType,  int scheduleInterval, @JsonKey(name: 'scheduleNextTime')  String scheduleNextTime, @JsonKey(name: 'autoExecute')  bool autoExecute, @JsonKey(name: 'isActive')  bool isActive, @JsonKey(name: 'scheduleDaysOfWeek')  String scheduleDaysOfWeek, @JsonKey(name: 'scheduleDayOfMonth')  int? scheduleDayOfMonth, @JsonKey(name: 'scheduleMonthAnchor')  int? scheduleMonthAnchor, @JsonKey(name: 'scheduleDayAnchor')  int? scheduleDayAnchor, @JsonKey(name: 'scheduleTimezone')  String scheduleTimezone, @JsonKey(name: 'scheduleStartDate')  int scheduleStartDate, @JsonKey(name: 'scheduleEndDate')  int scheduleEndDate, @JsonKey(name: 'scheduleOccurrenceCount')  int? scheduleOccurrenceCount)?  $default,) {final _that = this;
switch (_that) {
case _TemplateCreate() when $default != null:
return $default(_that.name,_that.templateType,_that.transactionType,_that.accountId,_that.categoryId,_that.amount,_that.relatedAccountId,_that.relatedAccountAmount,_that.comment,_that.scheduleType,_that.scheduleInterval,_that.scheduleNextTime,_that.autoExecute,_that.isActive,_that.scheduleDaysOfWeek,_that.scheduleDayOfMonth,_that.scheduleMonthAnchor,_that.scheduleDayAnchor,_that.scheduleTimezone,_that.scheduleStartDate,_that.scheduleEndDate,_that.scheduleOccurrenceCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TemplateCreate implements TemplateCreate {
  const _TemplateCreate({required this.name, this.templateType = 'scheduled', this.transactionType = TransactionType.expense, @JsonKey(name: 'accountId') this.accountId, @JsonKey(name: 'categoryId') this.categoryId, this.amount = '0', @JsonKey(name: 'relatedAccountId') this.relatedAccountId, @JsonKey(name: 'relatedAccountAmount') this.relatedAccountAmount = '0', this.comment = '', required this.scheduleType, required this.scheduleInterval, @JsonKey(name: 'scheduleNextTime') required this.scheduleNextTime, @JsonKey(name: 'autoExecute') this.autoExecute = false, @JsonKey(name: 'isActive') this.isActive = true, @JsonKey(name: 'scheduleDaysOfWeek') this.scheduleDaysOfWeek = '', @JsonKey(name: 'scheduleDayOfMonth') this.scheduleDayOfMonth, @JsonKey(name: 'scheduleMonthAnchor') this.scheduleMonthAnchor, @JsonKey(name: 'scheduleDayAnchor') this.scheduleDayAnchor, @JsonKey(name: 'scheduleTimezone') this.scheduleTimezone = '', @JsonKey(name: 'scheduleStartDate') this.scheduleStartDate = 0, @JsonKey(name: 'scheduleEndDate') this.scheduleEndDate = 0, @JsonKey(name: 'scheduleOccurrenceCount') this.scheduleOccurrenceCount});
  factory _TemplateCreate.fromJson(Map<String, dynamic> json) => _$TemplateCreateFromJson(json);

@override final  String name;
@override@JsonKey() final  String templateType;
@override@JsonKey() final  TransactionType transactionType;
@override@JsonKey(name: 'accountId') final  String? accountId;
@override@JsonKey(name: 'categoryId') final  String? categoryId;
@override@JsonKey() final  String amount;
@override@JsonKey(name: 'relatedAccountId') final  String? relatedAccountId;
@override@JsonKey(name: 'relatedAccountAmount') final  String relatedAccountAmount;
@override@JsonKey() final  String comment;
@override final  ScheduleType scheduleType;
@override final  int scheduleInterval;
@override@JsonKey(name: 'scheduleNextTime') final  String scheduleNextTime;
@override@JsonKey(name: 'autoExecute') final  bool autoExecute;
@override@JsonKey(name: 'isActive') final  bool isActive;
@override@JsonKey(name: 'scheduleDaysOfWeek') final  String scheduleDaysOfWeek;
@override@JsonKey(name: 'scheduleDayOfMonth') final  int? scheduleDayOfMonth;
@override@JsonKey(name: 'scheduleMonthAnchor') final  int? scheduleMonthAnchor;
@override@JsonKey(name: 'scheduleDayAnchor') final  int? scheduleDayAnchor;
@override@JsonKey(name: 'scheduleTimezone') final  String scheduleTimezone;
@override@JsonKey(name: 'scheduleStartDate') final  int scheduleStartDate;
@override@JsonKey(name: 'scheduleEndDate') final  int scheduleEndDate;
@override@JsonKey(name: 'scheduleOccurrenceCount') final  int? scheduleOccurrenceCount;

/// Create a copy of TemplateCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TemplateCreateCopyWith<_TemplateCreate> get copyWith => __$TemplateCreateCopyWithImpl<_TemplateCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TemplateCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TemplateCreate&&(identical(other.name, name) || other.name == name)&&(identical(other.templateType, templateType) || other.templateType == templateType)&&(identical(other.transactionType, transactionType) || other.transactionType == transactionType)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.relatedAccountId, relatedAccountId) || other.relatedAccountId == relatedAccountId)&&(identical(other.relatedAccountAmount, relatedAccountAmount) || other.relatedAccountAmount == relatedAccountAmount)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.scheduleType, scheduleType) || other.scheduleType == scheduleType)&&(identical(other.scheduleInterval, scheduleInterval) || other.scheduleInterval == scheduleInterval)&&(identical(other.scheduleNextTime, scheduleNextTime) || other.scheduleNextTime == scheduleNextTime)&&(identical(other.autoExecute, autoExecute) || other.autoExecute == autoExecute)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.scheduleDaysOfWeek, scheduleDaysOfWeek) || other.scheduleDaysOfWeek == scheduleDaysOfWeek)&&(identical(other.scheduleDayOfMonth, scheduleDayOfMonth) || other.scheduleDayOfMonth == scheduleDayOfMonth)&&(identical(other.scheduleMonthAnchor, scheduleMonthAnchor) || other.scheduleMonthAnchor == scheduleMonthAnchor)&&(identical(other.scheduleDayAnchor, scheduleDayAnchor) || other.scheduleDayAnchor == scheduleDayAnchor)&&(identical(other.scheduleTimezone, scheduleTimezone) || other.scheduleTimezone == scheduleTimezone)&&(identical(other.scheduleStartDate, scheduleStartDate) || other.scheduleStartDate == scheduleStartDate)&&(identical(other.scheduleEndDate, scheduleEndDate) || other.scheduleEndDate == scheduleEndDate)&&(identical(other.scheduleOccurrenceCount, scheduleOccurrenceCount) || other.scheduleOccurrenceCount == scheduleOccurrenceCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,name,templateType,transactionType,accountId,categoryId,amount,relatedAccountId,relatedAccountAmount,comment,scheduleType,scheduleInterval,scheduleNextTime,autoExecute,isActive,scheduleDaysOfWeek,scheduleDayOfMonth,scheduleMonthAnchor,scheduleDayAnchor,scheduleTimezone,scheduleStartDate,scheduleEndDate,scheduleOccurrenceCount]);
}

@override
String toString() {
    return 'TemplateCreate(name: $name, templateType: $templateType, transactionType: $transactionType, accountId: $accountId, categoryId: $categoryId, amount: $amount, relatedAccountId: $relatedAccountId, relatedAccountAmount: $relatedAccountAmount, comment: $comment, scheduleType: $scheduleType, scheduleInterval: $scheduleInterval, scheduleNextTime: $scheduleNextTime, autoExecute: $autoExecute, isActive: $isActive, scheduleDaysOfWeek: $scheduleDaysOfWeek, scheduleDayOfMonth: $scheduleDayOfMonth, scheduleMonthAnchor: $scheduleMonthAnchor, scheduleDayAnchor: $scheduleDayAnchor, scheduleTimezone: $scheduleTimezone, scheduleStartDate: $scheduleStartDate, scheduleEndDate: $scheduleEndDate, scheduleOccurrenceCount: $scheduleOccurrenceCount)';
}


}

/// @nodoc
abstract mixin class _$TemplateCreateCopyWith<$Res> implements $TemplateCreateCopyWith<$Res> {
  factory _$TemplateCreateCopyWith(_TemplateCreate value, $Res Function(_TemplateCreate) _then) = __$TemplateCreateCopyWithImpl;
@override @useResult
$Res call({
 String name, String templateType, TransactionType transactionType,@JsonKey(name: 'accountId') String? accountId,@JsonKey(name: 'categoryId') String? categoryId, String amount,@JsonKey(name: 'relatedAccountId') String? relatedAccountId,@JsonKey(name: 'relatedAccountAmount') String relatedAccountAmount, String comment, ScheduleType scheduleType, int scheduleInterval,@JsonKey(name: 'scheduleNextTime') String scheduleNextTime,@JsonKey(name: 'autoExecute') bool autoExecute,@JsonKey(name: 'isActive') bool isActive,@JsonKey(name: 'scheduleDaysOfWeek') String scheduleDaysOfWeek,@JsonKey(name: 'scheduleDayOfMonth') int? scheduleDayOfMonth,@JsonKey(name: 'scheduleMonthAnchor') int? scheduleMonthAnchor,@JsonKey(name: 'scheduleDayAnchor') int? scheduleDayAnchor,@JsonKey(name: 'scheduleTimezone') String scheduleTimezone,@JsonKey(name: 'scheduleStartDate') int scheduleStartDate,@JsonKey(name: 'scheduleEndDate') int scheduleEndDate,@JsonKey(name: 'scheduleOccurrenceCount') int? scheduleOccurrenceCount
});




}
/// @nodoc
class __$TemplateCreateCopyWithImpl<$Res>
    implements _$TemplateCreateCopyWith<$Res> {
  __$TemplateCreateCopyWithImpl(this._self, this._then);

  final _TemplateCreate _self;
  final $Res Function(_TemplateCreate) _then;

/// Create a copy of TemplateCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? templateType = null,Object? transactionType = null,Object? accountId = freezed,Object? categoryId = freezed,Object? amount = null,Object? relatedAccountId = freezed,Object? relatedAccountAmount = null,Object? comment = null,Object? scheduleType = null,Object? scheduleInterval = null,Object? scheduleNextTime = null,Object? autoExecute = null,Object? isActive = null,Object? scheduleDaysOfWeek = null,Object? scheduleDayOfMonth = freezed,Object? scheduleMonthAnchor = freezed,Object? scheduleDayAnchor = freezed,Object? scheduleTimezone = null,Object? scheduleStartDate = null,Object? scheduleEndDate = null,Object? scheduleOccurrenceCount = freezed,}) {
  return _then(_TemplateCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,templateType: null == templateType ? _self.templateType : templateType // ignore: cast_nullable_to_non_nullable
as String,transactionType: null == transactionType ? _self.transactionType : transactionType // ignore: cast_nullable_to_non_nullable
as TransactionType,accountId: freezed == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,relatedAccountId: freezed == relatedAccountId ? _self.relatedAccountId : relatedAccountId // ignore: cast_nullable_to_non_nullable
as String?,relatedAccountAmount: null == relatedAccountAmount ? _self.relatedAccountAmount : relatedAccountAmount // ignore: cast_nullable_to_non_nullable
as String,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,scheduleType: null == scheduleType ? _self.scheduleType : scheduleType // ignore: cast_nullable_to_non_nullable
as ScheduleType,scheduleInterval: null == scheduleInterval ? _self.scheduleInterval : scheduleInterval // ignore: cast_nullable_to_non_nullable
as int,scheduleNextTime: null == scheduleNextTime ? _self.scheduleNextTime : scheduleNextTime // ignore: cast_nullable_to_non_nullable
as String,autoExecute: null == autoExecute ? _self.autoExecute : autoExecute // ignore: cast_nullable_to_non_nullable
as bool,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,scheduleDaysOfWeek: null == scheduleDaysOfWeek ? _self.scheduleDaysOfWeek : scheduleDaysOfWeek // ignore: cast_nullable_to_non_nullable
as String,scheduleDayOfMonth: freezed == scheduleDayOfMonth ? _self.scheduleDayOfMonth : scheduleDayOfMonth // ignore: cast_nullable_to_non_nullable
as int?,scheduleMonthAnchor: freezed == scheduleMonthAnchor ? _self.scheduleMonthAnchor : scheduleMonthAnchor // ignore: cast_nullable_to_non_nullable
as int?,scheduleDayAnchor: freezed == scheduleDayAnchor ? _self.scheduleDayAnchor : scheduleDayAnchor // ignore: cast_nullable_to_non_nullable
as int?,scheduleTimezone: null == scheduleTimezone ? _self.scheduleTimezone : scheduleTimezone // ignore: cast_nullable_to_non_nullable
as String,scheduleStartDate: null == scheduleStartDate ? _self.scheduleStartDate : scheduleStartDate // ignore: cast_nullable_to_non_nullable
as int,scheduleEndDate: null == scheduleEndDate ? _self.scheduleEndDate : scheduleEndDate // ignore: cast_nullable_to_non_nullable
as int,scheduleOccurrenceCount: freezed == scheduleOccurrenceCount ? _self.scheduleOccurrenceCount : scheduleOccurrenceCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$TemplateUpdate {

 String? get name; TransactionType? get transactionType;@JsonKey(name: 'accountId') String? get accountId;@JsonKey(name: 'categoryId') String? get categoryId; String? get amount;@JsonKey(name: 'relatedAccountId') String? get relatedAccountId;@JsonKey(name: 'relatedAccountAmount') String? get relatedAccountAmount; String? get comment; ScheduleType? get scheduleType; int? get scheduleInterval;@JsonKey(name: 'scheduleNextTime') String? get scheduleNextTime;@JsonKey(name: 'autoExecute') bool? get autoExecute;@JsonKey(name: 'isActive') bool? get isActive;@JsonKey(name: 'scheduleDaysOfWeek') String? get scheduleDaysOfWeek;@JsonKey(name: 'scheduleDayOfMonth') int? get scheduleDayOfMonth;@JsonKey(name: 'scheduleMonthAnchor') int? get scheduleMonthAnchor;@JsonKey(name: 'scheduleDayAnchor') int? get scheduleDayAnchor;@JsonKey(name: 'scheduleTimezone') String? get scheduleTimezone;@JsonKey(name: 'scheduleStartDate') int? get scheduleStartDate;@JsonKey(name: 'scheduleEndDate') int? get scheduleEndDate;@JsonKey(name: 'scheduleOccurrenceCount') int? get scheduleOccurrenceCount;
/// Create a copy of TemplateUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TemplateUpdateCopyWith<TemplateUpdate> get copyWith => _$TemplateUpdateCopyWithImpl<TemplateUpdate>(this as TemplateUpdate, _$identity);

  /// Serializes this TemplateUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TemplateUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TemplateUpdate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.transactionType, _this.transactionType) || other.transactionType == _this.transactionType)&&(identical(other.accountId, _this.accountId) || other.accountId == _this.accountId)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.relatedAccountId, _this.relatedAccountId) || other.relatedAccountId == _this.relatedAccountId)&&(identical(other.relatedAccountAmount, _this.relatedAccountAmount) || other.relatedAccountAmount == _this.relatedAccountAmount)&&(identical(other.comment, _this.comment) || other.comment == _this.comment)&&(identical(other.scheduleType, _this.scheduleType) || other.scheduleType == _this.scheduleType)&&(identical(other.scheduleInterval, _this.scheduleInterval) || other.scheduleInterval == _this.scheduleInterval)&&(identical(other.scheduleNextTime, _this.scheduleNextTime) || other.scheduleNextTime == _this.scheduleNextTime)&&(identical(other.autoExecute, _this.autoExecute) || other.autoExecute == _this.autoExecute)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive)&&(identical(other.scheduleDaysOfWeek, _this.scheduleDaysOfWeek) || other.scheduleDaysOfWeek == _this.scheduleDaysOfWeek)&&(identical(other.scheduleDayOfMonth, _this.scheduleDayOfMonth) || other.scheduleDayOfMonth == _this.scheduleDayOfMonth)&&(identical(other.scheduleMonthAnchor, _this.scheduleMonthAnchor) || other.scheduleMonthAnchor == _this.scheduleMonthAnchor)&&(identical(other.scheduleDayAnchor, _this.scheduleDayAnchor) || other.scheduleDayAnchor == _this.scheduleDayAnchor)&&(identical(other.scheduleTimezone, _this.scheduleTimezone) || other.scheduleTimezone == _this.scheduleTimezone)&&(identical(other.scheduleStartDate, _this.scheduleStartDate) || other.scheduleStartDate == _this.scheduleStartDate)&&(identical(other.scheduleEndDate, _this.scheduleEndDate) || other.scheduleEndDate == _this.scheduleEndDate)&&(identical(other.scheduleOccurrenceCount, _this.scheduleOccurrenceCount) || other.scheduleOccurrenceCount == _this.scheduleOccurrenceCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TemplateUpdate;
  return Object.hashAll([runtimeType,_this.name,_this.transactionType,_this.accountId,_this.categoryId,_this.amount,_this.relatedAccountId,_this.relatedAccountAmount,_this.comment,_this.scheduleType,_this.scheduleInterval,_this.scheduleNextTime,_this.autoExecute,_this.isActive,_this.scheduleDaysOfWeek,_this.scheduleDayOfMonth,_this.scheduleMonthAnchor,_this.scheduleDayAnchor,_this.scheduleTimezone,_this.scheduleStartDate,_this.scheduleEndDate,_this.scheduleOccurrenceCount]);
}

@override
String toString() {
  final _this = this as TemplateUpdate;
  return 'TemplateUpdate(name: ${_this.name}, transactionType: ${_this.transactionType}, accountId: ${_this.accountId}, categoryId: ${_this.categoryId}, amount: ${_this.amount}, relatedAccountId: ${_this.relatedAccountId}, relatedAccountAmount: ${_this.relatedAccountAmount}, comment: ${_this.comment}, scheduleType: ${_this.scheduleType}, scheduleInterval: ${_this.scheduleInterval}, scheduleNextTime: ${_this.scheduleNextTime}, autoExecute: ${_this.autoExecute}, isActive: ${_this.isActive}, scheduleDaysOfWeek: ${_this.scheduleDaysOfWeek}, scheduleDayOfMonth: ${_this.scheduleDayOfMonth}, scheduleMonthAnchor: ${_this.scheduleMonthAnchor}, scheduleDayAnchor: ${_this.scheduleDayAnchor}, scheduleTimezone: ${_this.scheduleTimezone}, scheduleStartDate: ${_this.scheduleStartDate}, scheduleEndDate: ${_this.scheduleEndDate}, scheduleOccurrenceCount: ${_this.scheduleOccurrenceCount})';
}


}

/// @nodoc
abstract mixin class $TemplateUpdateCopyWith<$Res>  {
  factory $TemplateUpdateCopyWith(TemplateUpdate value, $Res Function(TemplateUpdate) _then) = _$TemplateUpdateCopyWithImpl;
@useResult
$Res call({
 String? name, TransactionType? transactionType,@JsonKey(name: 'accountId') String? accountId,@JsonKey(name: 'categoryId') String? categoryId, String? amount,@JsonKey(name: 'relatedAccountId') String? relatedAccountId,@JsonKey(name: 'relatedAccountAmount') String? relatedAccountAmount, String? comment, ScheduleType? scheduleType, int? scheduleInterval,@JsonKey(name: 'scheduleNextTime') String? scheduleNextTime,@JsonKey(name: 'autoExecute') bool? autoExecute,@JsonKey(name: 'isActive') bool? isActive,@JsonKey(name: 'scheduleDaysOfWeek') String? scheduleDaysOfWeek,@JsonKey(name: 'scheduleDayOfMonth') int? scheduleDayOfMonth,@JsonKey(name: 'scheduleMonthAnchor') int? scheduleMonthAnchor,@JsonKey(name: 'scheduleDayAnchor') int? scheduleDayAnchor,@JsonKey(name: 'scheduleTimezone') String? scheduleTimezone,@JsonKey(name: 'scheduleStartDate') int? scheduleStartDate,@JsonKey(name: 'scheduleEndDate') int? scheduleEndDate,@JsonKey(name: 'scheduleOccurrenceCount') int? scheduleOccurrenceCount
});




}
/// @nodoc
class _$TemplateUpdateCopyWithImpl<$Res>
    implements $TemplateUpdateCopyWith<$Res> {
  _$TemplateUpdateCopyWithImpl(this._self, this._then);

  final TemplateUpdate _self;
  final $Res Function(TemplateUpdate) _then;

/// Create a copy of TemplateUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? transactionType = freezed,Object? accountId = freezed,Object? categoryId = freezed,Object? amount = freezed,Object? relatedAccountId = freezed,Object? relatedAccountAmount = freezed,Object? comment = freezed,Object? scheduleType = freezed,Object? scheduleInterval = freezed,Object? scheduleNextTime = freezed,Object? autoExecute = freezed,Object? isActive = freezed,Object? scheduleDaysOfWeek = freezed,Object? scheduleDayOfMonth = freezed,Object? scheduleMonthAnchor = freezed,Object? scheduleDayAnchor = freezed,Object? scheduleTimezone = freezed,Object? scheduleStartDate = freezed,Object? scheduleEndDate = freezed,Object? scheduleOccurrenceCount = freezed,}) {
  return _then(TemplateUpdate(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,transactionType: freezed == transactionType ? _self.transactionType : transactionType // ignore: cast_nullable_to_non_nullable
as TransactionType?,accountId: freezed == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,relatedAccountId: freezed == relatedAccountId ? _self.relatedAccountId : relatedAccountId // ignore: cast_nullable_to_non_nullable
as String?,relatedAccountAmount: freezed == relatedAccountAmount ? _self.relatedAccountAmount : relatedAccountAmount // ignore: cast_nullable_to_non_nullable
as String?,comment: freezed == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String?,scheduleType: freezed == scheduleType ? _self.scheduleType : scheduleType // ignore: cast_nullable_to_non_nullable
as ScheduleType?,scheduleInterval: freezed == scheduleInterval ? _self.scheduleInterval : scheduleInterval // ignore: cast_nullable_to_non_nullable
as int?,scheduleNextTime: freezed == scheduleNextTime ? _self.scheduleNextTime : scheduleNextTime // ignore: cast_nullable_to_non_nullable
as String?,autoExecute: freezed == autoExecute ? _self.autoExecute : autoExecute // ignore: cast_nullable_to_non_nullable
as bool?,isActive: freezed == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool?,scheduleDaysOfWeek: freezed == scheduleDaysOfWeek ? _self.scheduleDaysOfWeek : scheduleDaysOfWeek // ignore: cast_nullable_to_non_nullable
as String?,scheduleDayOfMonth: freezed == scheduleDayOfMonth ? _self.scheduleDayOfMonth : scheduleDayOfMonth // ignore: cast_nullable_to_non_nullable
as int?,scheduleMonthAnchor: freezed == scheduleMonthAnchor ? _self.scheduleMonthAnchor : scheduleMonthAnchor // ignore: cast_nullable_to_non_nullable
as int?,scheduleDayAnchor: freezed == scheduleDayAnchor ? _self.scheduleDayAnchor : scheduleDayAnchor // ignore: cast_nullable_to_non_nullable
as int?,scheduleTimezone: freezed == scheduleTimezone ? _self.scheduleTimezone : scheduleTimezone // ignore: cast_nullable_to_non_nullable
as String?,scheduleStartDate: freezed == scheduleStartDate ? _self.scheduleStartDate : scheduleStartDate // ignore: cast_nullable_to_non_nullable
as int?,scheduleEndDate: freezed == scheduleEndDate ? _self.scheduleEndDate : scheduleEndDate // ignore: cast_nullable_to_non_nullable
as int?,scheduleOccurrenceCount: freezed == scheduleOccurrenceCount ? _self.scheduleOccurrenceCount : scheduleOccurrenceCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [TemplateUpdate].
extension TemplateUpdatePatterns on TemplateUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TemplateUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TemplateUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TemplateUpdate value)  $default,){
final _that = this;
switch (_that) {
case _TemplateUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TemplateUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _TemplateUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  TransactionType? transactionType, @JsonKey(name: 'accountId')  String? accountId, @JsonKey(name: 'categoryId')  String? categoryId,  String? amount, @JsonKey(name: 'relatedAccountId')  String? relatedAccountId, @JsonKey(name: 'relatedAccountAmount')  String? relatedAccountAmount,  String? comment,  ScheduleType? scheduleType,  int? scheduleInterval, @JsonKey(name: 'scheduleNextTime')  String? scheduleNextTime, @JsonKey(name: 'autoExecute')  bool? autoExecute, @JsonKey(name: 'isActive')  bool? isActive, @JsonKey(name: 'scheduleDaysOfWeek')  String? scheduleDaysOfWeek, @JsonKey(name: 'scheduleDayOfMonth')  int? scheduleDayOfMonth, @JsonKey(name: 'scheduleMonthAnchor')  int? scheduleMonthAnchor, @JsonKey(name: 'scheduleDayAnchor')  int? scheduleDayAnchor, @JsonKey(name: 'scheduleTimezone')  String? scheduleTimezone, @JsonKey(name: 'scheduleStartDate')  int? scheduleStartDate, @JsonKey(name: 'scheduleEndDate')  int? scheduleEndDate, @JsonKey(name: 'scheduleOccurrenceCount')  int? scheduleOccurrenceCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TemplateUpdate() when $default != null:
return $default(_that.name,_that.transactionType,_that.accountId,_that.categoryId,_that.amount,_that.relatedAccountId,_that.relatedAccountAmount,_that.comment,_that.scheduleType,_that.scheduleInterval,_that.scheduleNextTime,_that.autoExecute,_that.isActive,_that.scheduleDaysOfWeek,_that.scheduleDayOfMonth,_that.scheduleMonthAnchor,_that.scheduleDayAnchor,_that.scheduleTimezone,_that.scheduleStartDate,_that.scheduleEndDate,_that.scheduleOccurrenceCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  TransactionType? transactionType, @JsonKey(name: 'accountId')  String? accountId, @JsonKey(name: 'categoryId')  String? categoryId,  String? amount, @JsonKey(name: 'relatedAccountId')  String? relatedAccountId, @JsonKey(name: 'relatedAccountAmount')  String? relatedAccountAmount,  String? comment,  ScheduleType? scheduleType,  int? scheduleInterval, @JsonKey(name: 'scheduleNextTime')  String? scheduleNextTime, @JsonKey(name: 'autoExecute')  bool? autoExecute, @JsonKey(name: 'isActive')  bool? isActive, @JsonKey(name: 'scheduleDaysOfWeek')  String? scheduleDaysOfWeek, @JsonKey(name: 'scheduleDayOfMonth')  int? scheduleDayOfMonth, @JsonKey(name: 'scheduleMonthAnchor')  int? scheduleMonthAnchor, @JsonKey(name: 'scheduleDayAnchor')  int? scheduleDayAnchor, @JsonKey(name: 'scheduleTimezone')  String? scheduleTimezone, @JsonKey(name: 'scheduleStartDate')  int? scheduleStartDate, @JsonKey(name: 'scheduleEndDate')  int? scheduleEndDate, @JsonKey(name: 'scheduleOccurrenceCount')  int? scheduleOccurrenceCount)  $default,) {final _that = this;
switch (_that) {
case _TemplateUpdate():
return $default(_that.name,_that.transactionType,_that.accountId,_that.categoryId,_that.amount,_that.relatedAccountId,_that.relatedAccountAmount,_that.comment,_that.scheduleType,_that.scheduleInterval,_that.scheduleNextTime,_that.autoExecute,_that.isActive,_that.scheduleDaysOfWeek,_that.scheduleDayOfMonth,_that.scheduleMonthAnchor,_that.scheduleDayAnchor,_that.scheduleTimezone,_that.scheduleStartDate,_that.scheduleEndDate,_that.scheduleOccurrenceCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  TransactionType? transactionType, @JsonKey(name: 'accountId')  String? accountId, @JsonKey(name: 'categoryId')  String? categoryId,  String? amount, @JsonKey(name: 'relatedAccountId')  String? relatedAccountId, @JsonKey(name: 'relatedAccountAmount')  String? relatedAccountAmount,  String? comment,  ScheduleType? scheduleType,  int? scheduleInterval, @JsonKey(name: 'scheduleNextTime')  String? scheduleNextTime, @JsonKey(name: 'autoExecute')  bool? autoExecute, @JsonKey(name: 'isActive')  bool? isActive, @JsonKey(name: 'scheduleDaysOfWeek')  String? scheduleDaysOfWeek, @JsonKey(name: 'scheduleDayOfMonth')  int? scheduleDayOfMonth, @JsonKey(name: 'scheduleMonthAnchor')  int? scheduleMonthAnchor, @JsonKey(name: 'scheduleDayAnchor')  int? scheduleDayAnchor, @JsonKey(name: 'scheduleTimezone')  String? scheduleTimezone, @JsonKey(name: 'scheduleStartDate')  int? scheduleStartDate, @JsonKey(name: 'scheduleEndDate')  int? scheduleEndDate, @JsonKey(name: 'scheduleOccurrenceCount')  int? scheduleOccurrenceCount)?  $default,) {final _that = this;
switch (_that) {
case _TemplateUpdate() when $default != null:
return $default(_that.name,_that.transactionType,_that.accountId,_that.categoryId,_that.amount,_that.relatedAccountId,_that.relatedAccountAmount,_that.comment,_that.scheduleType,_that.scheduleInterval,_that.scheduleNextTime,_that.autoExecute,_that.isActive,_that.scheduleDaysOfWeek,_that.scheduleDayOfMonth,_that.scheduleMonthAnchor,_that.scheduleDayAnchor,_that.scheduleTimezone,_that.scheduleStartDate,_that.scheduleEndDate,_that.scheduleOccurrenceCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TemplateUpdate implements TemplateUpdate {
  const _TemplateUpdate({this.name, this.transactionType, @JsonKey(name: 'accountId') this.accountId, @JsonKey(name: 'categoryId') this.categoryId, this.amount, @JsonKey(name: 'relatedAccountId') this.relatedAccountId, @JsonKey(name: 'relatedAccountAmount') this.relatedAccountAmount, this.comment, this.scheduleType, this.scheduleInterval, @JsonKey(name: 'scheduleNextTime') this.scheduleNextTime, @JsonKey(name: 'autoExecute') this.autoExecute, @JsonKey(name: 'isActive') this.isActive, @JsonKey(name: 'scheduleDaysOfWeek') this.scheduleDaysOfWeek, @JsonKey(name: 'scheduleDayOfMonth') this.scheduleDayOfMonth, @JsonKey(name: 'scheduleMonthAnchor') this.scheduleMonthAnchor, @JsonKey(name: 'scheduleDayAnchor') this.scheduleDayAnchor, @JsonKey(name: 'scheduleTimezone') this.scheduleTimezone, @JsonKey(name: 'scheduleStartDate') this.scheduleStartDate, @JsonKey(name: 'scheduleEndDate') this.scheduleEndDate, @JsonKey(name: 'scheduleOccurrenceCount') this.scheduleOccurrenceCount});
  factory _TemplateUpdate.fromJson(Map<String, dynamic> json) => _$TemplateUpdateFromJson(json);

@override final  String? name;
@override final  TransactionType? transactionType;
@override@JsonKey(name: 'accountId') final  String? accountId;
@override@JsonKey(name: 'categoryId') final  String? categoryId;
@override final  String? amount;
@override@JsonKey(name: 'relatedAccountId') final  String? relatedAccountId;
@override@JsonKey(name: 'relatedAccountAmount') final  String? relatedAccountAmount;
@override final  String? comment;
@override final  ScheduleType? scheduleType;
@override final  int? scheduleInterval;
@override@JsonKey(name: 'scheduleNextTime') final  String? scheduleNextTime;
@override@JsonKey(name: 'autoExecute') final  bool? autoExecute;
@override@JsonKey(name: 'isActive') final  bool? isActive;
@override@JsonKey(name: 'scheduleDaysOfWeek') final  String? scheduleDaysOfWeek;
@override@JsonKey(name: 'scheduleDayOfMonth') final  int? scheduleDayOfMonth;
@override@JsonKey(name: 'scheduleMonthAnchor') final  int? scheduleMonthAnchor;
@override@JsonKey(name: 'scheduleDayAnchor') final  int? scheduleDayAnchor;
@override@JsonKey(name: 'scheduleTimezone') final  String? scheduleTimezone;
@override@JsonKey(name: 'scheduleStartDate') final  int? scheduleStartDate;
@override@JsonKey(name: 'scheduleEndDate') final  int? scheduleEndDate;
@override@JsonKey(name: 'scheduleOccurrenceCount') final  int? scheduleOccurrenceCount;

/// Create a copy of TemplateUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TemplateUpdateCopyWith<_TemplateUpdate> get copyWith => __$TemplateUpdateCopyWithImpl<_TemplateUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TemplateUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TemplateUpdate&&(identical(other.name, name) || other.name == name)&&(identical(other.transactionType, transactionType) || other.transactionType == transactionType)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.relatedAccountId, relatedAccountId) || other.relatedAccountId == relatedAccountId)&&(identical(other.relatedAccountAmount, relatedAccountAmount) || other.relatedAccountAmount == relatedAccountAmount)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.scheduleType, scheduleType) || other.scheduleType == scheduleType)&&(identical(other.scheduleInterval, scheduleInterval) || other.scheduleInterval == scheduleInterval)&&(identical(other.scheduleNextTime, scheduleNextTime) || other.scheduleNextTime == scheduleNextTime)&&(identical(other.autoExecute, autoExecute) || other.autoExecute == autoExecute)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.scheduleDaysOfWeek, scheduleDaysOfWeek) || other.scheduleDaysOfWeek == scheduleDaysOfWeek)&&(identical(other.scheduleDayOfMonth, scheduleDayOfMonth) || other.scheduleDayOfMonth == scheduleDayOfMonth)&&(identical(other.scheduleMonthAnchor, scheduleMonthAnchor) || other.scheduleMonthAnchor == scheduleMonthAnchor)&&(identical(other.scheduleDayAnchor, scheduleDayAnchor) || other.scheduleDayAnchor == scheduleDayAnchor)&&(identical(other.scheduleTimezone, scheduleTimezone) || other.scheduleTimezone == scheduleTimezone)&&(identical(other.scheduleStartDate, scheduleStartDate) || other.scheduleStartDate == scheduleStartDate)&&(identical(other.scheduleEndDate, scheduleEndDate) || other.scheduleEndDate == scheduleEndDate)&&(identical(other.scheduleOccurrenceCount, scheduleOccurrenceCount) || other.scheduleOccurrenceCount == scheduleOccurrenceCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,name,transactionType,accountId,categoryId,amount,relatedAccountId,relatedAccountAmount,comment,scheduleType,scheduleInterval,scheduleNextTime,autoExecute,isActive,scheduleDaysOfWeek,scheduleDayOfMonth,scheduleMonthAnchor,scheduleDayAnchor,scheduleTimezone,scheduleStartDate,scheduleEndDate,scheduleOccurrenceCount]);
}

@override
String toString() {
    return 'TemplateUpdate(name: $name, transactionType: $transactionType, accountId: $accountId, categoryId: $categoryId, amount: $amount, relatedAccountId: $relatedAccountId, relatedAccountAmount: $relatedAccountAmount, comment: $comment, scheduleType: $scheduleType, scheduleInterval: $scheduleInterval, scheduleNextTime: $scheduleNextTime, autoExecute: $autoExecute, isActive: $isActive, scheduleDaysOfWeek: $scheduleDaysOfWeek, scheduleDayOfMonth: $scheduleDayOfMonth, scheduleMonthAnchor: $scheduleMonthAnchor, scheduleDayAnchor: $scheduleDayAnchor, scheduleTimezone: $scheduleTimezone, scheduleStartDate: $scheduleStartDate, scheduleEndDate: $scheduleEndDate, scheduleOccurrenceCount: $scheduleOccurrenceCount)';
}


}

/// @nodoc
abstract mixin class _$TemplateUpdateCopyWith<$Res> implements $TemplateUpdateCopyWith<$Res> {
  factory _$TemplateUpdateCopyWith(_TemplateUpdate value, $Res Function(_TemplateUpdate) _then) = __$TemplateUpdateCopyWithImpl;
@override @useResult
$Res call({
 String? name, TransactionType? transactionType,@JsonKey(name: 'accountId') String? accountId,@JsonKey(name: 'categoryId') String? categoryId, String? amount,@JsonKey(name: 'relatedAccountId') String? relatedAccountId,@JsonKey(name: 'relatedAccountAmount') String? relatedAccountAmount, String? comment, ScheduleType? scheduleType, int? scheduleInterval,@JsonKey(name: 'scheduleNextTime') String? scheduleNextTime,@JsonKey(name: 'autoExecute') bool? autoExecute,@JsonKey(name: 'isActive') bool? isActive,@JsonKey(name: 'scheduleDaysOfWeek') String? scheduleDaysOfWeek,@JsonKey(name: 'scheduleDayOfMonth') int? scheduleDayOfMonth,@JsonKey(name: 'scheduleMonthAnchor') int? scheduleMonthAnchor,@JsonKey(name: 'scheduleDayAnchor') int? scheduleDayAnchor,@JsonKey(name: 'scheduleTimezone') String? scheduleTimezone,@JsonKey(name: 'scheduleStartDate') int? scheduleStartDate,@JsonKey(name: 'scheduleEndDate') int? scheduleEndDate,@JsonKey(name: 'scheduleOccurrenceCount') int? scheduleOccurrenceCount
});




}
/// @nodoc
class __$TemplateUpdateCopyWithImpl<$Res>
    implements _$TemplateUpdateCopyWith<$Res> {
  __$TemplateUpdateCopyWithImpl(this._self, this._then);

  final _TemplateUpdate _self;
  final $Res Function(_TemplateUpdate) _then;

/// Create a copy of TemplateUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? transactionType = freezed,Object? accountId = freezed,Object? categoryId = freezed,Object? amount = freezed,Object? relatedAccountId = freezed,Object? relatedAccountAmount = freezed,Object? comment = freezed,Object? scheduleType = freezed,Object? scheduleInterval = freezed,Object? scheduleNextTime = freezed,Object? autoExecute = freezed,Object? isActive = freezed,Object? scheduleDaysOfWeek = freezed,Object? scheduleDayOfMonth = freezed,Object? scheduleMonthAnchor = freezed,Object? scheduleDayAnchor = freezed,Object? scheduleTimezone = freezed,Object? scheduleStartDate = freezed,Object? scheduleEndDate = freezed,Object? scheduleOccurrenceCount = freezed,}) {
  return _then(_TemplateUpdate(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,transactionType: freezed == transactionType ? _self.transactionType : transactionType // ignore: cast_nullable_to_non_nullable
as TransactionType?,accountId: freezed == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,relatedAccountId: freezed == relatedAccountId ? _self.relatedAccountId : relatedAccountId // ignore: cast_nullable_to_non_nullable
as String?,relatedAccountAmount: freezed == relatedAccountAmount ? _self.relatedAccountAmount : relatedAccountAmount // ignore: cast_nullable_to_non_nullable
as String?,comment: freezed == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String?,scheduleType: freezed == scheduleType ? _self.scheduleType : scheduleType // ignore: cast_nullable_to_non_nullable
as ScheduleType?,scheduleInterval: freezed == scheduleInterval ? _self.scheduleInterval : scheduleInterval // ignore: cast_nullable_to_non_nullable
as int?,scheduleNextTime: freezed == scheduleNextTime ? _self.scheduleNextTime : scheduleNextTime // ignore: cast_nullable_to_non_nullable
as String?,autoExecute: freezed == autoExecute ? _self.autoExecute : autoExecute // ignore: cast_nullable_to_non_nullable
as bool?,isActive: freezed == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool?,scheduleDaysOfWeek: freezed == scheduleDaysOfWeek ? _self.scheduleDaysOfWeek : scheduleDaysOfWeek // ignore: cast_nullable_to_non_nullable
as String?,scheduleDayOfMonth: freezed == scheduleDayOfMonth ? _self.scheduleDayOfMonth : scheduleDayOfMonth // ignore: cast_nullable_to_non_nullable
as int?,scheduleMonthAnchor: freezed == scheduleMonthAnchor ? _self.scheduleMonthAnchor : scheduleMonthAnchor // ignore: cast_nullable_to_non_nullable
as int?,scheduleDayAnchor: freezed == scheduleDayAnchor ? _self.scheduleDayAnchor : scheduleDayAnchor // ignore: cast_nullable_to_non_nullable
as int?,scheduleTimezone: freezed == scheduleTimezone ? _self.scheduleTimezone : scheduleTimezone // ignore: cast_nullable_to_non_nullable
as String?,scheduleStartDate: freezed == scheduleStartDate ? _self.scheduleStartDate : scheduleStartDate // ignore: cast_nullable_to_non_nullable
as int?,scheduleEndDate: freezed == scheduleEndDate ? _self.scheduleEndDate : scheduleEndDate // ignore: cast_nullable_to_non_nullable
as int?,scheduleOccurrenceCount: freezed == scheduleOccurrenceCount ? _self.scheduleOccurrenceCount : scheduleOccurrenceCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$TemplateOut {

 String get id;@JsonKey(name: 'groupId') String get groupId; String get templateType; String get name; TransactionType get transactionType;@JsonKey(name: 'accountId') String? get accountId;@JsonKey(name: 'categoryId') String? get categoryId; String get amount;@JsonKey(name: 'relatedAccountId') String? get relatedAccountId;@JsonKey(name: 'relatedAccountAmount') String get relatedAccountAmount; String get comment; ScheduleType get scheduleType; int get scheduleInterval;@JsonKey(name: 'scheduleNextTime') String get scheduleNextTime;@JsonKey(name: 'lastPostedAt') String get lastPostedAt;@JsonKey(name: 'autoExecute') bool get autoExecute;@JsonKey(name: 'isActive') bool get isActive;@JsonKey(name: 'scheduleDaysOfWeek') String get scheduleDaysOfWeek;@JsonKey(name: 'scheduleDayOfMonth') int get scheduleDayOfMonth;@JsonKey(name: 'scheduleMonthAnchor') int get scheduleMonthAnchor;@JsonKey(name: 'scheduleDayAnchor') int get scheduleDayAnchor;@JsonKey(name: 'scheduleTimezone') String get scheduleTimezone;@JsonKey(name: 'scheduleStartDate') int get scheduleStartDate;@JsonKey(name: 'scheduleEndDate') int get scheduleEndDate;@JsonKey(name: 'scheduleOccurrenceCount') int get scheduleOccurrenceCount;@JsonKey(name: 'tagIds') List<String> get tagIds;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt;
/// Create a copy of TemplateOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TemplateOutCopyWith<TemplateOut> get copyWith => _$TemplateOutCopyWithImpl<TemplateOut>(this as TemplateOut, _$identity);

  /// Serializes this TemplateOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TemplateOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TemplateOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&(identical(other.templateType, _this.templateType) || other.templateType == _this.templateType)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.transactionType, _this.transactionType) || other.transactionType == _this.transactionType)&&(identical(other.accountId, _this.accountId) || other.accountId == _this.accountId)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.relatedAccountId, _this.relatedAccountId) || other.relatedAccountId == _this.relatedAccountId)&&(identical(other.relatedAccountAmount, _this.relatedAccountAmount) || other.relatedAccountAmount == _this.relatedAccountAmount)&&(identical(other.comment, _this.comment) || other.comment == _this.comment)&&(identical(other.scheduleType, _this.scheduleType) || other.scheduleType == _this.scheduleType)&&(identical(other.scheduleInterval, _this.scheduleInterval) || other.scheduleInterval == _this.scheduleInterval)&&(identical(other.scheduleNextTime, _this.scheduleNextTime) || other.scheduleNextTime == _this.scheduleNextTime)&&(identical(other.lastPostedAt, _this.lastPostedAt) || other.lastPostedAt == _this.lastPostedAt)&&(identical(other.autoExecute, _this.autoExecute) || other.autoExecute == _this.autoExecute)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive)&&(identical(other.scheduleDaysOfWeek, _this.scheduleDaysOfWeek) || other.scheduleDaysOfWeek == _this.scheduleDaysOfWeek)&&(identical(other.scheduleDayOfMonth, _this.scheduleDayOfMonth) || other.scheduleDayOfMonth == _this.scheduleDayOfMonth)&&(identical(other.scheduleMonthAnchor, _this.scheduleMonthAnchor) || other.scheduleMonthAnchor == _this.scheduleMonthAnchor)&&(identical(other.scheduleDayAnchor, _this.scheduleDayAnchor) || other.scheduleDayAnchor == _this.scheduleDayAnchor)&&(identical(other.scheduleTimezone, _this.scheduleTimezone) || other.scheduleTimezone == _this.scheduleTimezone)&&(identical(other.scheduleStartDate, _this.scheduleStartDate) || other.scheduleStartDate == _this.scheduleStartDate)&&(identical(other.scheduleEndDate, _this.scheduleEndDate) || other.scheduleEndDate == _this.scheduleEndDate)&&(identical(other.scheduleOccurrenceCount, _this.scheduleOccurrenceCount) || other.scheduleOccurrenceCount == _this.scheduleOccurrenceCount)&&const DeepCollectionEquality().equals(other.tagIds, _this.tagIds)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TemplateOut;
  return Object.hashAll([runtimeType,_this.id,_this.groupId,_this.templateType,_this.name,_this.transactionType,_this.accountId,_this.categoryId,_this.amount,_this.relatedAccountId,_this.relatedAccountAmount,_this.comment,_this.scheduleType,_this.scheduleInterval,_this.scheduleNextTime,_this.lastPostedAt,_this.autoExecute,_this.isActive,_this.scheduleDaysOfWeek,_this.scheduleDayOfMonth,_this.scheduleMonthAnchor,_this.scheduleDayAnchor,_this.scheduleTimezone,_this.scheduleStartDate,_this.scheduleEndDate,_this.scheduleOccurrenceCount,const DeepCollectionEquality().hash(_this.tagIds),_this.createdAt,_this.updatedAt]);
}

@override
String toString() {
  final _this = this as TemplateOut;
  return 'TemplateOut(id: ${_this.id}, groupId: ${_this.groupId}, templateType: ${_this.templateType}, name: ${_this.name}, transactionType: ${_this.transactionType}, accountId: ${_this.accountId}, categoryId: ${_this.categoryId}, amount: ${_this.amount}, relatedAccountId: ${_this.relatedAccountId}, relatedAccountAmount: ${_this.relatedAccountAmount}, comment: ${_this.comment}, scheduleType: ${_this.scheduleType}, scheduleInterval: ${_this.scheduleInterval}, scheduleNextTime: ${_this.scheduleNextTime}, lastPostedAt: ${_this.lastPostedAt}, autoExecute: ${_this.autoExecute}, isActive: ${_this.isActive}, scheduleDaysOfWeek: ${_this.scheduleDaysOfWeek}, scheduleDayOfMonth: ${_this.scheduleDayOfMonth}, scheduleMonthAnchor: ${_this.scheduleMonthAnchor}, scheduleDayAnchor: ${_this.scheduleDayAnchor}, scheduleTimezone: ${_this.scheduleTimezone}, scheduleStartDate: ${_this.scheduleStartDate}, scheduleEndDate: ${_this.scheduleEndDate}, scheduleOccurrenceCount: ${_this.scheduleOccurrenceCount}, tagIds: ${_this.tagIds}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $TemplateOutCopyWith<$Res>  {
  factory $TemplateOutCopyWith(TemplateOut value, $Res Function(TemplateOut) _then) = _$TemplateOutCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'groupId') String groupId, String templateType, String name, TransactionType transactionType,@JsonKey(name: 'accountId') String? accountId,@JsonKey(name: 'categoryId') String? categoryId, String amount,@JsonKey(name: 'relatedAccountId') String? relatedAccountId,@JsonKey(name: 'relatedAccountAmount') String relatedAccountAmount, String comment, ScheduleType scheduleType, int scheduleInterval,@JsonKey(name: 'scheduleNextTime') String scheduleNextTime,@JsonKey(name: 'lastPostedAt') String lastPostedAt,@JsonKey(name: 'autoExecute') bool autoExecute,@JsonKey(name: 'isActive') bool isActive,@JsonKey(name: 'scheduleDaysOfWeek') String scheduleDaysOfWeek,@JsonKey(name: 'scheduleDayOfMonth') int scheduleDayOfMonth,@JsonKey(name: 'scheduleMonthAnchor') int scheduleMonthAnchor,@JsonKey(name: 'scheduleDayAnchor') int scheduleDayAnchor,@JsonKey(name: 'scheduleTimezone') String scheduleTimezone,@JsonKey(name: 'scheduleStartDate') int scheduleStartDate,@JsonKey(name: 'scheduleEndDate') int scheduleEndDate,@JsonKey(name: 'scheduleOccurrenceCount') int scheduleOccurrenceCount,@JsonKey(name: 'tagIds') List<String> tagIds,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class _$TemplateOutCopyWithImpl<$Res>
    implements $TemplateOutCopyWith<$Res> {
  _$TemplateOutCopyWithImpl(this._self, this._then);

  final TemplateOut _self;
  final $Res Function(TemplateOut) _then;

/// Create a copy of TemplateOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? groupId = null,Object? templateType = null,Object? name = null,Object? transactionType = null,Object? accountId = freezed,Object? categoryId = freezed,Object? amount = null,Object? relatedAccountId = freezed,Object? relatedAccountAmount = null,Object? comment = null,Object? scheduleType = null,Object? scheduleInterval = null,Object? scheduleNextTime = null,Object? lastPostedAt = null,Object? autoExecute = null,Object? isActive = null,Object? scheduleDaysOfWeek = null,Object? scheduleDayOfMonth = null,Object? scheduleMonthAnchor = null,Object? scheduleDayAnchor = null,Object? scheduleTimezone = null,Object? scheduleStartDate = null,Object? scheduleEndDate = null,Object? scheduleOccurrenceCount = null,Object? tagIds = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(TemplateOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,templateType: null == templateType ? _self.templateType : templateType // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,transactionType: null == transactionType ? _self.transactionType : transactionType // ignore: cast_nullable_to_non_nullable
as TransactionType,accountId: freezed == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,relatedAccountId: freezed == relatedAccountId ? _self.relatedAccountId : relatedAccountId // ignore: cast_nullable_to_non_nullable
as String?,relatedAccountAmount: null == relatedAccountAmount ? _self.relatedAccountAmount : relatedAccountAmount // ignore: cast_nullable_to_non_nullable
as String,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,scheduleType: null == scheduleType ? _self.scheduleType : scheduleType // ignore: cast_nullable_to_non_nullable
as ScheduleType,scheduleInterval: null == scheduleInterval ? _self.scheduleInterval : scheduleInterval // ignore: cast_nullable_to_non_nullable
as int,scheduleNextTime: null == scheduleNextTime ? _self.scheduleNextTime : scheduleNextTime // ignore: cast_nullable_to_non_nullable
as String,lastPostedAt: null == lastPostedAt ? _self.lastPostedAt : lastPostedAt // ignore: cast_nullable_to_non_nullable
as String,autoExecute: null == autoExecute ? _self.autoExecute : autoExecute // ignore: cast_nullable_to_non_nullable
as bool,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,scheduleDaysOfWeek: null == scheduleDaysOfWeek ? _self.scheduleDaysOfWeek : scheduleDaysOfWeek // ignore: cast_nullable_to_non_nullable
as String,scheduleDayOfMonth: null == scheduleDayOfMonth ? _self.scheduleDayOfMonth : scheduleDayOfMonth // ignore: cast_nullable_to_non_nullable
as int,scheduleMonthAnchor: null == scheduleMonthAnchor ? _self.scheduleMonthAnchor : scheduleMonthAnchor // ignore: cast_nullable_to_non_nullable
as int,scheduleDayAnchor: null == scheduleDayAnchor ? _self.scheduleDayAnchor : scheduleDayAnchor // ignore: cast_nullable_to_non_nullable
as int,scheduleTimezone: null == scheduleTimezone ? _self.scheduleTimezone : scheduleTimezone // ignore: cast_nullable_to_non_nullable
as String,scheduleStartDate: null == scheduleStartDate ? _self.scheduleStartDate : scheduleStartDate // ignore: cast_nullable_to_non_nullable
as int,scheduleEndDate: null == scheduleEndDate ? _self.scheduleEndDate : scheduleEndDate // ignore: cast_nullable_to_non_nullable
as int,scheduleOccurrenceCount: null == scheduleOccurrenceCount ? _self.scheduleOccurrenceCount : scheduleOccurrenceCount // ignore: cast_nullable_to_non_nullable
as int,tagIds: null == tagIds ? _self.tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as List<String>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [TemplateOut].
extension TemplateOutPatterns on TemplateOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TemplateOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TemplateOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TemplateOut value)  $default,){
final _that = this;
switch (_that) {
case _TemplateOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TemplateOut value)?  $default,){
final _that = this;
switch (_that) {
case _TemplateOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'groupId')  String groupId,  String templateType,  String name,  TransactionType transactionType, @JsonKey(name: 'accountId')  String? accountId, @JsonKey(name: 'categoryId')  String? categoryId,  String amount, @JsonKey(name: 'relatedAccountId')  String? relatedAccountId, @JsonKey(name: 'relatedAccountAmount')  String relatedAccountAmount,  String comment,  ScheduleType scheduleType,  int scheduleInterval, @JsonKey(name: 'scheduleNextTime')  String scheduleNextTime, @JsonKey(name: 'lastPostedAt')  String lastPostedAt, @JsonKey(name: 'autoExecute')  bool autoExecute, @JsonKey(name: 'isActive')  bool isActive, @JsonKey(name: 'scheduleDaysOfWeek')  String scheduleDaysOfWeek, @JsonKey(name: 'scheduleDayOfMonth')  int scheduleDayOfMonth, @JsonKey(name: 'scheduleMonthAnchor')  int scheduleMonthAnchor, @JsonKey(name: 'scheduleDayAnchor')  int scheduleDayAnchor, @JsonKey(name: 'scheduleTimezone')  String scheduleTimezone, @JsonKey(name: 'scheduleStartDate')  int scheduleStartDate, @JsonKey(name: 'scheduleEndDate')  int scheduleEndDate, @JsonKey(name: 'scheduleOccurrenceCount')  int scheduleOccurrenceCount, @JsonKey(name: 'tagIds')  List<String> tagIds, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TemplateOut() when $default != null:
return $default(_that.id,_that.groupId,_that.templateType,_that.name,_that.transactionType,_that.accountId,_that.categoryId,_that.amount,_that.relatedAccountId,_that.relatedAccountAmount,_that.comment,_that.scheduleType,_that.scheduleInterval,_that.scheduleNextTime,_that.lastPostedAt,_that.autoExecute,_that.isActive,_that.scheduleDaysOfWeek,_that.scheduleDayOfMonth,_that.scheduleMonthAnchor,_that.scheduleDayAnchor,_that.scheduleTimezone,_that.scheduleStartDate,_that.scheduleEndDate,_that.scheduleOccurrenceCount,_that.tagIds,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'groupId')  String groupId,  String templateType,  String name,  TransactionType transactionType, @JsonKey(name: 'accountId')  String? accountId, @JsonKey(name: 'categoryId')  String? categoryId,  String amount, @JsonKey(name: 'relatedAccountId')  String? relatedAccountId, @JsonKey(name: 'relatedAccountAmount')  String relatedAccountAmount,  String comment,  ScheduleType scheduleType,  int scheduleInterval, @JsonKey(name: 'scheduleNextTime')  String scheduleNextTime, @JsonKey(name: 'lastPostedAt')  String lastPostedAt, @JsonKey(name: 'autoExecute')  bool autoExecute, @JsonKey(name: 'isActive')  bool isActive, @JsonKey(name: 'scheduleDaysOfWeek')  String scheduleDaysOfWeek, @JsonKey(name: 'scheduleDayOfMonth')  int scheduleDayOfMonth, @JsonKey(name: 'scheduleMonthAnchor')  int scheduleMonthAnchor, @JsonKey(name: 'scheduleDayAnchor')  int scheduleDayAnchor, @JsonKey(name: 'scheduleTimezone')  String scheduleTimezone, @JsonKey(name: 'scheduleStartDate')  int scheduleStartDate, @JsonKey(name: 'scheduleEndDate')  int scheduleEndDate, @JsonKey(name: 'scheduleOccurrenceCount')  int scheduleOccurrenceCount, @JsonKey(name: 'tagIds')  List<String> tagIds, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _TemplateOut():
return $default(_that.id,_that.groupId,_that.templateType,_that.name,_that.transactionType,_that.accountId,_that.categoryId,_that.amount,_that.relatedAccountId,_that.relatedAccountAmount,_that.comment,_that.scheduleType,_that.scheduleInterval,_that.scheduleNextTime,_that.lastPostedAt,_that.autoExecute,_that.isActive,_that.scheduleDaysOfWeek,_that.scheduleDayOfMonth,_that.scheduleMonthAnchor,_that.scheduleDayAnchor,_that.scheduleTimezone,_that.scheduleStartDate,_that.scheduleEndDate,_that.scheduleOccurrenceCount,_that.tagIds,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'groupId')  String groupId,  String templateType,  String name,  TransactionType transactionType, @JsonKey(name: 'accountId')  String? accountId, @JsonKey(name: 'categoryId')  String? categoryId,  String amount, @JsonKey(name: 'relatedAccountId')  String? relatedAccountId, @JsonKey(name: 'relatedAccountAmount')  String relatedAccountAmount,  String comment,  ScheduleType scheduleType,  int scheduleInterval, @JsonKey(name: 'scheduleNextTime')  String scheduleNextTime, @JsonKey(name: 'lastPostedAt')  String lastPostedAt, @JsonKey(name: 'autoExecute')  bool autoExecute, @JsonKey(name: 'isActive')  bool isActive, @JsonKey(name: 'scheduleDaysOfWeek')  String scheduleDaysOfWeek, @JsonKey(name: 'scheduleDayOfMonth')  int scheduleDayOfMonth, @JsonKey(name: 'scheduleMonthAnchor')  int scheduleMonthAnchor, @JsonKey(name: 'scheduleDayAnchor')  int scheduleDayAnchor, @JsonKey(name: 'scheduleTimezone')  String scheduleTimezone, @JsonKey(name: 'scheduleStartDate')  int scheduleStartDate, @JsonKey(name: 'scheduleEndDate')  int scheduleEndDate, @JsonKey(name: 'scheduleOccurrenceCount')  int scheduleOccurrenceCount, @JsonKey(name: 'tagIds')  List<String> tagIds, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _TemplateOut() when $default != null:
return $default(_that.id,_that.groupId,_that.templateType,_that.name,_that.transactionType,_that.accountId,_that.categoryId,_that.amount,_that.relatedAccountId,_that.relatedAccountAmount,_that.comment,_that.scheduleType,_that.scheduleInterval,_that.scheduleNextTime,_that.lastPostedAt,_that.autoExecute,_that.isActive,_that.scheduleDaysOfWeek,_that.scheduleDayOfMonth,_that.scheduleMonthAnchor,_that.scheduleDayAnchor,_that.scheduleTimezone,_that.scheduleStartDate,_that.scheduleEndDate,_that.scheduleOccurrenceCount,_that.tagIds,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TemplateOut implements TemplateOut {
  const _TemplateOut({required this.id, @JsonKey(name: 'groupId') required this.groupId, this.templateType = '', required this.name, this.transactionType = TransactionType.expense, @JsonKey(name: 'accountId') this.accountId, @JsonKey(name: 'categoryId') this.categoryId, this.amount = '0', @JsonKey(name: 'relatedAccountId') this.relatedAccountId, @JsonKey(name: 'relatedAccountAmount') this.relatedAccountAmount = '0', this.comment = '', required this.scheduleType, required this.scheduleInterval, @JsonKey(name: 'scheduleNextTime') required this.scheduleNextTime, @JsonKey(name: 'lastPostedAt') this.lastPostedAt = '', @JsonKey(name: 'autoExecute') this.autoExecute = false, @JsonKey(name: 'isActive') this.isActive = true, @JsonKey(name: 'scheduleDaysOfWeek') this.scheduleDaysOfWeek = '', @JsonKey(name: 'scheduleDayOfMonth') this.scheduleDayOfMonth = 0, @JsonKey(name: 'scheduleMonthAnchor') this.scheduleMonthAnchor = 0, @JsonKey(name: 'scheduleDayAnchor') this.scheduleDayAnchor = 0, @JsonKey(name: 'scheduleTimezone') this.scheduleTimezone = '', @JsonKey(name: 'scheduleStartDate') this.scheduleStartDate = 0, @JsonKey(name: 'scheduleEndDate') this.scheduleEndDate = 0, @JsonKey(name: 'scheduleOccurrenceCount') this.scheduleOccurrenceCount = 0, @JsonKey(name: 'tagIds')  List<String> tagIds = const <String>[], @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt}): _tagIds = tagIds;
  factory _TemplateOut.fromJson(Map<String, dynamic> json) => _$TemplateOutFromJson(json);

@override final  String id;
@override@JsonKey(name: 'groupId') final  String groupId;
@override@JsonKey() final  String templateType;
@override final  String name;
@override@JsonKey() final  TransactionType transactionType;
@override@JsonKey(name: 'accountId') final  String? accountId;
@override@JsonKey(name: 'categoryId') final  String? categoryId;
@override@JsonKey() final  String amount;
@override@JsonKey(name: 'relatedAccountId') final  String? relatedAccountId;
@override@JsonKey(name: 'relatedAccountAmount') final  String relatedAccountAmount;
@override@JsonKey() final  String comment;
@override final  ScheduleType scheduleType;
@override final  int scheduleInterval;
@override@JsonKey(name: 'scheduleNextTime') final  String scheduleNextTime;
@override@JsonKey(name: 'lastPostedAt') final  String lastPostedAt;
@override@JsonKey(name: 'autoExecute') final  bool autoExecute;
@override@JsonKey(name: 'isActive') final  bool isActive;
@override@JsonKey(name: 'scheduleDaysOfWeek') final  String scheduleDaysOfWeek;
@override@JsonKey(name: 'scheduleDayOfMonth') final  int scheduleDayOfMonth;
@override@JsonKey(name: 'scheduleMonthAnchor') final  int scheduleMonthAnchor;
@override@JsonKey(name: 'scheduleDayAnchor') final  int scheduleDayAnchor;
@override@JsonKey(name: 'scheduleTimezone') final  String scheduleTimezone;
@override@JsonKey(name: 'scheduleStartDate') final  int scheduleStartDate;
@override@JsonKey(name: 'scheduleEndDate') final  int scheduleEndDate;
@override@JsonKey(name: 'scheduleOccurrenceCount') final  int scheduleOccurrenceCount;
 final  List<String> _tagIds;
@override@JsonKey(name: 'tagIds') List<String> get tagIds {
  if (_tagIds is EqualUnmodifiableListView) return _tagIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tagIds);
}

@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;

/// Create a copy of TemplateOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TemplateOutCopyWith<_TemplateOut> get copyWith => __$TemplateOutCopyWithImpl<_TemplateOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TemplateOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TemplateOut&&(identical(other.id, id) || other.id == id)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.templateType, templateType) || other.templateType == templateType)&&(identical(other.name, name) || other.name == name)&&(identical(other.transactionType, transactionType) || other.transactionType == transactionType)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.relatedAccountId, relatedAccountId) || other.relatedAccountId == relatedAccountId)&&(identical(other.relatedAccountAmount, relatedAccountAmount) || other.relatedAccountAmount == relatedAccountAmount)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.scheduleType, scheduleType) || other.scheduleType == scheduleType)&&(identical(other.scheduleInterval, scheduleInterval) || other.scheduleInterval == scheduleInterval)&&(identical(other.scheduleNextTime, scheduleNextTime) || other.scheduleNextTime == scheduleNextTime)&&(identical(other.lastPostedAt, lastPostedAt) || other.lastPostedAt == lastPostedAt)&&(identical(other.autoExecute, autoExecute) || other.autoExecute == autoExecute)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.scheduleDaysOfWeek, scheduleDaysOfWeek) || other.scheduleDaysOfWeek == scheduleDaysOfWeek)&&(identical(other.scheduleDayOfMonth, scheduleDayOfMonth) || other.scheduleDayOfMonth == scheduleDayOfMonth)&&(identical(other.scheduleMonthAnchor, scheduleMonthAnchor) || other.scheduleMonthAnchor == scheduleMonthAnchor)&&(identical(other.scheduleDayAnchor, scheduleDayAnchor) || other.scheduleDayAnchor == scheduleDayAnchor)&&(identical(other.scheduleTimezone, scheduleTimezone) || other.scheduleTimezone == scheduleTimezone)&&(identical(other.scheduleStartDate, scheduleStartDate) || other.scheduleStartDate == scheduleStartDate)&&(identical(other.scheduleEndDate, scheduleEndDate) || other.scheduleEndDate == scheduleEndDate)&&(identical(other.scheduleOccurrenceCount, scheduleOccurrenceCount) || other.scheduleOccurrenceCount == scheduleOccurrenceCount)&&const DeepCollectionEquality().equals(other.tagIds, _tagIds)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,groupId,templateType,name,transactionType,accountId,categoryId,amount,relatedAccountId,relatedAccountAmount,comment,scheduleType,scheduleInterval,scheduleNextTime,lastPostedAt,autoExecute,isActive,scheduleDaysOfWeek,scheduleDayOfMonth,scheduleMonthAnchor,scheduleDayAnchor,scheduleTimezone,scheduleStartDate,scheduleEndDate,scheduleOccurrenceCount,const DeepCollectionEquality().hash(_tagIds),createdAt,updatedAt]);
}

@override
String toString() {
    return 'TemplateOut(id: $id, groupId: $groupId, templateType: $templateType, name: $name, transactionType: $transactionType, accountId: $accountId, categoryId: $categoryId, amount: $amount, relatedAccountId: $relatedAccountId, relatedAccountAmount: $relatedAccountAmount, comment: $comment, scheduleType: $scheduleType, scheduleInterval: $scheduleInterval, scheduleNextTime: $scheduleNextTime, lastPostedAt: $lastPostedAt, autoExecute: $autoExecute, isActive: $isActive, scheduleDaysOfWeek: $scheduleDaysOfWeek, scheduleDayOfMonth: $scheduleDayOfMonth, scheduleMonthAnchor: $scheduleMonthAnchor, scheduleDayAnchor: $scheduleDayAnchor, scheduleTimezone: $scheduleTimezone, scheduleStartDate: $scheduleStartDate, scheduleEndDate: $scheduleEndDate, scheduleOccurrenceCount: $scheduleOccurrenceCount, tagIds: $tagIds, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$TemplateOutCopyWith<$Res> implements $TemplateOutCopyWith<$Res> {
  factory _$TemplateOutCopyWith(_TemplateOut value, $Res Function(_TemplateOut) _then) = __$TemplateOutCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'groupId') String groupId, String templateType, String name, TransactionType transactionType,@JsonKey(name: 'accountId') String? accountId,@JsonKey(name: 'categoryId') String? categoryId, String amount,@JsonKey(name: 'relatedAccountId') String? relatedAccountId,@JsonKey(name: 'relatedAccountAmount') String relatedAccountAmount, String comment, ScheduleType scheduleType, int scheduleInterval,@JsonKey(name: 'scheduleNextTime') String scheduleNextTime,@JsonKey(name: 'lastPostedAt') String lastPostedAt,@JsonKey(name: 'autoExecute') bool autoExecute,@JsonKey(name: 'isActive') bool isActive,@JsonKey(name: 'scheduleDaysOfWeek') String scheduleDaysOfWeek,@JsonKey(name: 'scheduleDayOfMonth') int scheduleDayOfMonth,@JsonKey(name: 'scheduleMonthAnchor') int scheduleMonthAnchor,@JsonKey(name: 'scheduleDayAnchor') int scheduleDayAnchor,@JsonKey(name: 'scheduleTimezone') String scheduleTimezone,@JsonKey(name: 'scheduleStartDate') int scheduleStartDate,@JsonKey(name: 'scheduleEndDate') int scheduleEndDate,@JsonKey(name: 'scheduleOccurrenceCount') int scheduleOccurrenceCount,@JsonKey(name: 'tagIds') List<String> tagIds,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class __$TemplateOutCopyWithImpl<$Res>
    implements _$TemplateOutCopyWith<$Res> {
  __$TemplateOutCopyWithImpl(this._self, this._then);

  final _TemplateOut _self;
  final $Res Function(_TemplateOut) _then;

/// Create a copy of TemplateOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? groupId = null,Object? templateType = null,Object? name = null,Object? transactionType = null,Object? accountId = freezed,Object? categoryId = freezed,Object? amount = null,Object? relatedAccountId = freezed,Object? relatedAccountAmount = null,Object? comment = null,Object? scheduleType = null,Object? scheduleInterval = null,Object? scheduleNextTime = null,Object? lastPostedAt = null,Object? autoExecute = null,Object? isActive = null,Object? scheduleDaysOfWeek = null,Object? scheduleDayOfMonth = null,Object? scheduleMonthAnchor = null,Object? scheduleDayAnchor = null,Object? scheduleTimezone = null,Object? scheduleStartDate = null,Object? scheduleEndDate = null,Object? scheduleOccurrenceCount = null,Object? tagIds = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_TemplateOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,templateType: null == templateType ? _self.templateType : templateType // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,transactionType: null == transactionType ? _self.transactionType : transactionType // ignore: cast_nullable_to_non_nullable
as TransactionType,accountId: freezed == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,relatedAccountId: freezed == relatedAccountId ? _self.relatedAccountId : relatedAccountId // ignore: cast_nullable_to_non_nullable
as String?,relatedAccountAmount: null == relatedAccountAmount ? _self.relatedAccountAmount : relatedAccountAmount // ignore: cast_nullable_to_non_nullable
as String,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,scheduleType: null == scheduleType ? _self.scheduleType : scheduleType // ignore: cast_nullable_to_non_nullable
as ScheduleType,scheduleInterval: null == scheduleInterval ? _self.scheduleInterval : scheduleInterval // ignore: cast_nullable_to_non_nullable
as int,scheduleNextTime: null == scheduleNextTime ? _self.scheduleNextTime : scheduleNextTime // ignore: cast_nullable_to_non_nullable
as String,lastPostedAt: null == lastPostedAt ? _self.lastPostedAt : lastPostedAt // ignore: cast_nullable_to_non_nullable
as String,autoExecute: null == autoExecute ? _self.autoExecute : autoExecute // ignore: cast_nullable_to_non_nullable
as bool,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,scheduleDaysOfWeek: null == scheduleDaysOfWeek ? _self.scheduleDaysOfWeek : scheduleDaysOfWeek // ignore: cast_nullable_to_non_nullable
as String,scheduleDayOfMonth: null == scheduleDayOfMonth ? _self.scheduleDayOfMonth : scheduleDayOfMonth // ignore: cast_nullable_to_non_nullable
as int,scheduleMonthAnchor: null == scheduleMonthAnchor ? _self.scheduleMonthAnchor : scheduleMonthAnchor // ignore: cast_nullable_to_non_nullable
as int,scheduleDayAnchor: null == scheduleDayAnchor ? _self.scheduleDayAnchor : scheduleDayAnchor // ignore: cast_nullable_to_non_nullable
as int,scheduleTimezone: null == scheduleTimezone ? _self.scheduleTimezone : scheduleTimezone // ignore: cast_nullable_to_non_nullable
as String,scheduleStartDate: null == scheduleStartDate ? _self.scheduleStartDate : scheduleStartDate // ignore: cast_nullable_to_non_nullable
as int,scheduleEndDate: null == scheduleEndDate ? _self.scheduleEndDate : scheduleEndDate // ignore: cast_nullable_to_non_nullable
as int,scheduleOccurrenceCount: null == scheduleOccurrenceCount ? _self.scheduleOccurrenceCount : scheduleOccurrenceCount // ignore: cast_nullable_to_non_nullable
as int,tagIds: null == tagIds ? _self._tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as List<String>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$TransactionSplitLine {

@JsonKey(name: 'categoryId') String? get categoryId; String get amount;
/// Create a copy of TransactionSplitLine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionSplitLineCopyWith<TransactionSplitLine> get copyWith => _$TransactionSplitLineCopyWithImpl<TransactionSplitLine>(this as TransactionSplitLine, _$identity);

  /// Serializes this TransactionSplitLine to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TransactionSplitLine;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionSplitLine&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.amount, _this.amount) || other.amount == _this.amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TransactionSplitLine;
  return Object.hash(runtimeType,_this.categoryId,_this.amount);
}

@override
String toString() {
  final _this = this as TransactionSplitLine;
  return 'TransactionSplitLine(categoryId: ${_this.categoryId}, amount: ${_this.amount})';
}


}

/// @nodoc
abstract mixin class $TransactionSplitLineCopyWith<$Res>  {
  factory $TransactionSplitLineCopyWith(TransactionSplitLine value, $Res Function(TransactionSplitLine) _then) = _$TransactionSplitLineCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'categoryId') String? categoryId, String amount
});




}
/// @nodoc
class _$TransactionSplitLineCopyWithImpl<$Res>
    implements $TransactionSplitLineCopyWith<$Res> {
  _$TransactionSplitLineCopyWithImpl(this._self, this._then);

  final TransactionSplitLine _self;
  final $Res Function(TransactionSplitLine) _then;

/// Create a copy of TransactionSplitLine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? categoryId = freezed,Object? amount = null,}) {
  return _then(TransactionSplitLine(
categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionSplitLine].
extension TransactionSplitLinePatterns on TransactionSplitLine {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionSplitLine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionSplitLine() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionSplitLine value)  $default,){
final _that = this;
switch (_that) {
case _TransactionSplitLine():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionSplitLine value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionSplitLine() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'categoryId')  String? categoryId,  String amount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionSplitLine() when $default != null:
return $default(_that.categoryId,_that.amount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'categoryId')  String? categoryId,  String amount)  $default,) {final _that = this;
switch (_that) {
case _TransactionSplitLine():
return $default(_that.categoryId,_that.amount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'categoryId')  String? categoryId,  String amount)?  $default,) {final _that = this;
switch (_that) {
case _TransactionSplitLine() when $default != null:
return $default(_that.categoryId,_that.amount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TransactionSplitLine implements TransactionSplitLine {
  const _TransactionSplitLine({@JsonKey(name: 'categoryId') this.categoryId, this.amount = '0'});
  factory _TransactionSplitLine.fromJson(Map<String, dynamic> json) => _$TransactionSplitLineFromJson(json);

@override@JsonKey(name: 'categoryId') final  String? categoryId;
@override@JsonKey() final  String amount;

/// Create a copy of TransactionSplitLine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionSplitLineCopyWith<_TransactionSplitLine> get copyWith => __$TransactionSplitLineCopyWithImpl<_TransactionSplitLine>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TransactionSplitLineToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionSplitLine&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.amount, amount) || other.amount == amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,categoryId,amount);
}

@override
String toString() {
    return 'TransactionSplitLine(categoryId: $categoryId, amount: $amount)';
}


}

/// @nodoc
abstract mixin class _$TransactionSplitLineCopyWith<$Res> implements $TransactionSplitLineCopyWith<$Res> {
  factory _$TransactionSplitLineCopyWith(_TransactionSplitLine value, $Res Function(_TransactionSplitLine) _then) = __$TransactionSplitLineCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'categoryId') String? categoryId, String amount
});




}
/// @nodoc
class __$TransactionSplitLineCopyWithImpl<$Res>
    implements _$TransactionSplitLineCopyWith<$Res> {
  __$TransactionSplitLineCopyWithImpl(this._self, this._then);

  final _TransactionSplitLine _self;
  final $Res Function(_TransactionSplitLine) _then;

/// Create a copy of TransactionSplitLine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? categoryId = freezed,Object? amount = null,}) {
  return _then(_TransactionSplitLine(
categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$TransactionCreate {

 TransactionType get type;@JsonKey(name: 'accountId') String get accountId;@JsonKey(name: 'destAccountId') String? get destAccountId;@JsonKey(name: 'categoryId') String? get categoryId; String get amount;@JsonKey(name: 'destAmount') String get destAmount;@JsonKey(name: 'transactionTime') String get transactionTime;@JsonKey(name: 'timezoneUtcOffset') int get timezoneUtcOffset; String get comment;@JsonKey(name: 'hideAmount') bool get hideAmount;@JsonKey(name: 'scheduledCreated') bool get scheduledCreated;@JsonKey(name: 'geoLongitude') double? get geoLongitude;@JsonKey(name: 'geoLatitude') double? get geoLatitude;@JsonKey(name: 'locationName') String? get locationName; String get merchant; TransactionStatus? get status;@JsonKey(name: 'referenceId') String? get referenceId;@JsonKey(name: 'batchId') String? get batchId;
/// Create a copy of TransactionCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionCreateCopyWith<TransactionCreate> get copyWith => _$TransactionCreateCopyWithImpl<TransactionCreate>(this as TransactionCreate, _$identity);

  /// Serializes this TransactionCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TransactionCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionCreate&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.accountId, _this.accountId) || other.accountId == _this.accountId)&&(identical(other.destAccountId, _this.destAccountId) || other.destAccountId == _this.destAccountId)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.destAmount, _this.destAmount) || other.destAmount == _this.destAmount)&&(identical(other.transactionTime, _this.transactionTime) || other.transactionTime == _this.transactionTime)&&(identical(other.timezoneUtcOffset, _this.timezoneUtcOffset) || other.timezoneUtcOffset == _this.timezoneUtcOffset)&&(identical(other.comment, _this.comment) || other.comment == _this.comment)&&(identical(other.hideAmount, _this.hideAmount) || other.hideAmount == _this.hideAmount)&&(identical(other.scheduledCreated, _this.scheduledCreated) || other.scheduledCreated == _this.scheduledCreated)&&(identical(other.geoLongitude, _this.geoLongitude) || other.geoLongitude == _this.geoLongitude)&&(identical(other.geoLatitude, _this.geoLatitude) || other.geoLatitude == _this.geoLatitude)&&(identical(other.locationName, _this.locationName) || other.locationName == _this.locationName)&&(identical(other.merchant, _this.merchant) || other.merchant == _this.merchant)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.referenceId, _this.referenceId) || other.referenceId == _this.referenceId)&&(identical(other.batchId, _this.batchId) || other.batchId == _this.batchId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TransactionCreate;
  return Object.hash(runtimeType,_this.type,_this.accountId,_this.destAccountId,_this.categoryId,_this.amount,_this.destAmount,_this.transactionTime,_this.timezoneUtcOffset,_this.comment,_this.hideAmount,_this.scheduledCreated,_this.geoLongitude,_this.geoLatitude,_this.locationName,_this.merchant,_this.status,_this.referenceId,_this.batchId);
}

@override
String toString() {
  final _this = this as TransactionCreate;
  return 'TransactionCreate(type: ${_this.type}, accountId: ${_this.accountId}, destAccountId: ${_this.destAccountId}, categoryId: ${_this.categoryId}, amount: ${_this.amount}, destAmount: ${_this.destAmount}, transactionTime: ${_this.transactionTime}, timezoneUtcOffset: ${_this.timezoneUtcOffset}, comment: ${_this.comment}, hideAmount: ${_this.hideAmount}, scheduledCreated: ${_this.scheduledCreated}, geoLongitude: ${_this.geoLongitude}, geoLatitude: ${_this.geoLatitude}, locationName: ${_this.locationName}, merchant: ${_this.merchant}, status: ${_this.status}, referenceId: ${_this.referenceId}, batchId: ${_this.batchId})';
}


}

/// @nodoc
abstract mixin class $TransactionCreateCopyWith<$Res>  {
  factory $TransactionCreateCopyWith(TransactionCreate value, $Res Function(TransactionCreate) _then) = _$TransactionCreateCopyWithImpl;
@useResult
$Res call({
 TransactionType type,@JsonKey(name: 'accountId') String accountId,@JsonKey(name: 'destAccountId') String? destAccountId,@JsonKey(name: 'categoryId') String? categoryId, String amount,@JsonKey(name: 'destAmount') String destAmount,@JsonKey(name: 'transactionTime') String transactionTime,@JsonKey(name: 'timezoneUtcOffset') int timezoneUtcOffset, String comment,@JsonKey(name: 'hideAmount') bool hideAmount,@JsonKey(name: 'scheduledCreated') bool scheduledCreated,@JsonKey(name: 'geoLongitude') double? geoLongitude,@JsonKey(name: 'geoLatitude') double? geoLatitude,@JsonKey(name: 'locationName') String? locationName, String merchant, TransactionStatus? status,@JsonKey(name: 'referenceId') String? referenceId,@JsonKey(name: 'batchId') String? batchId
});




}
/// @nodoc
class _$TransactionCreateCopyWithImpl<$Res>
    implements $TransactionCreateCopyWith<$Res> {
  _$TransactionCreateCopyWithImpl(this._self, this._then);

  final TransactionCreate _self;
  final $Res Function(TransactionCreate) _then;

/// Create a copy of TransactionCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? accountId = null,Object? destAccountId = freezed,Object? categoryId = freezed,Object? amount = null,Object? destAmount = null,Object? transactionTime = null,Object? timezoneUtcOffset = null,Object? comment = null,Object? hideAmount = null,Object? scheduledCreated = null,Object? geoLongitude = freezed,Object? geoLatitude = freezed,Object? locationName = freezed,Object? merchant = null,Object? status = freezed,Object? referenceId = freezed,Object? batchId = freezed,}) {
  return _then(TransactionCreate(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,destAccountId: freezed == destAccountId ? _self.destAccountId : destAccountId // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,destAmount: null == destAmount ? _self.destAmount : destAmount // ignore: cast_nullable_to_non_nullable
as String,transactionTime: null == transactionTime ? _self.transactionTime : transactionTime // ignore: cast_nullable_to_non_nullable
as String,timezoneUtcOffset: null == timezoneUtcOffset ? _self.timezoneUtcOffset : timezoneUtcOffset // ignore: cast_nullable_to_non_nullable
as int,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,hideAmount: null == hideAmount ? _self.hideAmount : hideAmount // ignore: cast_nullable_to_non_nullable
as bool,scheduledCreated: null == scheduledCreated ? _self.scheduledCreated : scheduledCreated // ignore: cast_nullable_to_non_nullable
as bool,geoLongitude: freezed == geoLongitude ? _self.geoLongitude : geoLongitude // ignore: cast_nullable_to_non_nullable
as double?,geoLatitude: freezed == geoLatitude ? _self.geoLatitude : geoLatitude // ignore: cast_nullable_to_non_nullable
as double?,locationName: freezed == locationName ? _self.locationName : locationName // ignore: cast_nullable_to_non_nullable
as String?,merchant: null == merchant ? _self.merchant : merchant // ignore: cast_nullable_to_non_nullable
as String,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TransactionStatus?,referenceId: freezed == referenceId ? _self.referenceId : referenceId // ignore: cast_nullable_to_non_nullable
as String?,batchId: freezed == batchId ? _self.batchId : batchId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionCreate].
extension TransactionCreatePatterns on TransactionCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionCreate value)  $default,){
final _that = this;
switch (_that) {
case _TransactionCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionCreate value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TransactionType type, @JsonKey(name: 'accountId')  String accountId, @JsonKey(name: 'destAccountId')  String? destAccountId, @JsonKey(name: 'categoryId')  String? categoryId,  String amount, @JsonKey(name: 'destAmount')  String destAmount, @JsonKey(name: 'transactionTime')  String transactionTime, @JsonKey(name: 'timezoneUtcOffset')  int timezoneUtcOffset,  String comment, @JsonKey(name: 'hideAmount')  bool hideAmount, @JsonKey(name: 'scheduledCreated')  bool scheduledCreated, @JsonKey(name: 'geoLongitude')  double? geoLongitude, @JsonKey(name: 'geoLatitude')  double? geoLatitude, @JsonKey(name: 'locationName')  String? locationName,  String merchant,  TransactionStatus? status, @JsonKey(name: 'referenceId')  String? referenceId, @JsonKey(name: 'batchId')  String? batchId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionCreate() when $default != null:
return $default(_that.type,_that.accountId,_that.destAccountId,_that.categoryId,_that.amount,_that.destAmount,_that.transactionTime,_that.timezoneUtcOffset,_that.comment,_that.hideAmount,_that.scheduledCreated,_that.geoLongitude,_that.geoLatitude,_that.locationName,_that.merchant,_that.status,_that.referenceId,_that.batchId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TransactionType type, @JsonKey(name: 'accountId')  String accountId, @JsonKey(name: 'destAccountId')  String? destAccountId, @JsonKey(name: 'categoryId')  String? categoryId,  String amount, @JsonKey(name: 'destAmount')  String destAmount, @JsonKey(name: 'transactionTime')  String transactionTime, @JsonKey(name: 'timezoneUtcOffset')  int timezoneUtcOffset,  String comment, @JsonKey(name: 'hideAmount')  bool hideAmount, @JsonKey(name: 'scheduledCreated')  bool scheduledCreated, @JsonKey(name: 'geoLongitude')  double? geoLongitude, @JsonKey(name: 'geoLatitude')  double? geoLatitude, @JsonKey(name: 'locationName')  String? locationName,  String merchant,  TransactionStatus? status, @JsonKey(name: 'referenceId')  String? referenceId, @JsonKey(name: 'batchId')  String? batchId)  $default,) {final _that = this;
switch (_that) {
case _TransactionCreate():
return $default(_that.type,_that.accountId,_that.destAccountId,_that.categoryId,_that.amount,_that.destAmount,_that.transactionTime,_that.timezoneUtcOffset,_that.comment,_that.hideAmount,_that.scheduledCreated,_that.geoLongitude,_that.geoLatitude,_that.locationName,_that.merchant,_that.status,_that.referenceId,_that.batchId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TransactionType type, @JsonKey(name: 'accountId')  String accountId, @JsonKey(name: 'destAccountId')  String? destAccountId, @JsonKey(name: 'categoryId')  String? categoryId,  String amount, @JsonKey(name: 'destAmount')  String destAmount, @JsonKey(name: 'transactionTime')  String transactionTime, @JsonKey(name: 'timezoneUtcOffset')  int timezoneUtcOffset,  String comment, @JsonKey(name: 'hideAmount')  bool hideAmount, @JsonKey(name: 'scheduledCreated')  bool scheduledCreated, @JsonKey(name: 'geoLongitude')  double? geoLongitude, @JsonKey(name: 'geoLatitude')  double? geoLatitude, @JsonKey(name: 'locationName')  String? locationName,  String merchant,  TransactionStatus? status, @JsonKey(name: 'referenceId')  String? referenceId, @JsonKey(name: 'batchId')  String? batchId)?  $default,) {final _that = this;
switch (_that) {
case _TransactionCreate() when $default != null:
return $default(_that.type,_that.accountId,_that.destAccountId,_that.categoryId,_that.amount,_that.destAmount,_that.transactionTime,_that.timezoneUtcOffset,_that.comment,_that.hideAmount,_that.scheduledCreated,_that.geoLongitude,_that.geoLatitude,_that.locationName,_that.merchant,_that.status,_that.referenceId,_that.batchId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TransactionCreate implements TransactionCreate {
  const _TransactionCreate({required this.type, @JsonKey(name: 'accountId') required this.accountId, @JsonKey(name: 'destAccountId') this.destAccountId, @JsonKey(name: 'categoryId') this.categoryId, required this.amount, @JsonKey(name: 'destAmount') this.destAmount = '0', @JsonKey(name: 'transactionTime') this.transactionTime = '0', @JsonKey(name: 'timezoneUtcOffset') this.timezoneUtcOffset = 0, this.comment = '', @JsonKey(name: 'hideAmount') this.hideAmount = false, @JsonKey(name: 'scheduledCreated') this.scheduledCreated = false, @JsonKey(name: 'geoLongitude') this.geoLongitude, @JsonKey(name: 'geoLatitude') this.geoLatitude, @JsonKey(name: 'locationName') this.locationName, this.merchant = '', this.status, @JsonKey(name: 'referenceId') this.referenceId, @JsonKey(name: 'batchId') this.batchId});
  factory _TransactionCreate.fromJson(Map<String, dynamic> json) => _$TransactionCreateFromJson(json);

@override final  TransactionType type;
@override@JsonKey(name: 'accountId') final  String accountId;
@override@JsonKey(name: 'destAccountId') final  String? destAccountId;
@override@JsonKey(name: 'categoryId') final  String? categoryId;
@override final  String amount;
@override@JsonKey(name: 'destAmount') final  String destAmount;
@override@JsonKey(name: 'transactionTime') final  String transactionTime;
@override@JsonKey(name: 'timezoneUtcOffset') final  int timezoneUtcOffset;
@override@JsonKey() final  String comment;
@override@JsonKey(name: 'hideAmount') final  bool hideAmount;
@override@JsonKey(name: 'scheduledCreated') final  bool scheduledCreated;
@override@JsonKey(name: 'geoLongitude') final  double? geoLongitude;
@override@JsonKey(name: 'geoLatitude') final  double? geoLatitude;
@override@JsonKey(name: 'locationName') final  String? locationName;
@override@JsonKey() final  String merchant;
@override final  TransactionStatus? status;
@override@JsonKey(name: 'referenceId') final  String? referenceId;
@override@JsonKey(name: 'batchId') final  String? batchId;

/// Create a copy of TransactionCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionCreateCopyWith<_TransactionCreate> get copyWith => __$TransactionCreateCopyWithImpl<_TransactionCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TransactionCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionCreate&&(identical(other.type, type) || other.type == type)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.destAccountId, destAccountId) || other.destAccountId == destAccountId)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.destAmount, destAmount) || other.destAmount == destAmount)&&(identical(other.transactionTime, transactionTime) || other.transactionTime == transactionTime)&&(identical(other.timezoneUtcOffset, timezoneUtcOffset) || other.timezoneUtcOffset == timezoneUtcOffset)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.hideAmount, hideAmount) || other.hideAmount == hideAmount)&&(identical(other.scheduledCreated, scheduledCreated) || other.scheduledCreated == scheduledCreated)&&(identical(other.geoLongitude, geoLongitude) || other.geoLongitude == geoLongitude)&&(identical(other.geoLatitude, geoLatitude) || other.geoLatitude == geoLatitude)&&(identical(other.locationName, locationName) || other.locationName == locationName)&&(identical(other.merchant, merchant) || other.merchant == merchant)&&(identical(other.status, status) || other.status == status)&&(identical(other.referenceId, referenceId) || other.referenceId == referenceId)&&(identical(other.batchId, batchId) || other.batchId == batchId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,accountId,destAccountId,categoryId,amount,destAmount,transactionTime,timezoneUtcOffset,comment,hideAmount,scheduledCreated,geoLongitude,geoLatitude,locationName,merchant,status,referenceId,batchId);
}

@override
String toString() {
    return 'TransactionCreate(type: $type, accountId: $accountId, destAccountId: $destAccountId, categoryId: $categoryId, amount: $amount, destAmount: $destAmount, transactionTime: $transactionTime, timezoneUtcOffset: $timezoneUtcOffset, comment: $comment, hideAmount: $hideAmount, scheduledCreated: $scheduledCreated, geoLongitude: $geoLongitude, geoLatitude: $geoLatitude, locationName: $locationName, merchant: $merchant, status: $status, referenceId: $referenceId, batchId: $batchId)';
}


}

/// @nodoc
abstract mixin class _$TransactionCreateCopyWith<$Res> implements $TransactionCreateCopyWith<$Res> {
  factory _$TransactionCreateCopyWith(_TransactionCreate value, $Res Function(_TransactionCreate) _then) = __$TransactionCreateCopyWithImpl;
@override @useResult
$Res call({
 TransactionType type,@JsonKey(name: 'accountId') String accountId,@JsonKey(name: 'destAccountId') String? destAccountId,@JsonKey(name: 'categoryId') String? categoryId, String amount,@JsonKey(name: 'destAmount') String destAmount,@JsonKey(name: 'transactionTime') String transactionTime,@JsonKey(name: 'timezoneUtcOffset') int timezoneUtcOffset, String comment,@JsonKey(name: 'hideAmount') bool hideAmount,@JsonKey(name: 'scheduledCreated') bool scheduledCreated,@JsonKey(name: 'geoLongitude') double? geoLongitude,@JsonKey(name: 'geoLatitude') double? geoLatitude,@JsonKey(name: 'locationName') String? locationName, String merchant, TransactionStatus? status,@JsonKey(name: 'referenceId') String? referenceId,@JsonKey(name: 'batchId') String? batchId
});




}
/// @nodoc
class __$TransactionCreateCopyWithImpl<$Res>
    implements _$TransactionCreateCopyWith<$Res> {
  __$TransactionCreateCopyWithImpl(this._self, this._then);

  final _TransactionCreate _self;
  final $Res Function(_TransactionCreate) _then;

/// Create a copy of TransactionCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? accountId = null,Object? destAccountId = freezed,Object? categoryId = freezed,Object? amount = null,Object? destAmount = null,Object? transactionTime = null,Object? timezoneUtcOffset = null,Object? comment = null,Object? hideAmount = null,Object? scheduledCreated = null,Object? geoLongitude = freezed,Object? geoLatitude = freezed,Object? locationName = freezed,Object? merchant = null,Object? status = freezed,Object? referenceId = freezed,Object? batchId = freezed,}) {
  return _then(_TransactionCreate(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,destAccountId: freezed == destAccountId ? _self.destAccountId : destAccountId // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,destAmount: null == destAmount ? _self.destAmount : destAmount // ignore: cast_nullable_to_non_nullable
as String,transactionTime: null == transactionTime ? _self.transactionTime : transactionTime // ignore: cast_nullable_to_non_nullable
as String,timezoneUtcOffset: null == timezoneUtcOffset ? _self.timezoneUtcOffset : timezoneUtcOffset // ignore: cast_nullable_to_non_nullable
as int,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,hideAmount: null == hideAmount ? _self.hideAmount : hideAmount // ignore: cast_nullable_to_non_nullable
as bool,scheduledCreated: null == scheduledCreated ? _self.scheduledCreated : scheduledCreated // ignore: cast_nullable_to_non_nullable
as bool,geoLongitude: freezed == geoLongitude ? _self.geoLongitude : geoLongitude // ignore: cast_nullable_to_non_nullable
as double?,geoLatitude: freezed == geoLatitude ? _self.geoLatitude : geoLatitude // ignore: cast_nullable_to_non_nullable
as double?,locationName: freezed == locationName ? _self.locationName : locationName // ignore: cast_nullable_to_non_nullable
as String?,merchant: null == merchant ? _self.merchant : merchant // ignore: cast_nullable_to_non_nullable
as String,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TransactionStatus?,referenceId: freezed == referenceId ? _self.referenceId : referenceId // ignore: cast_nullable_to_non_nullable
as String?,batchId: freezed == batchId ? _self.batchId : batchId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$TransactionCreateWithSplits {

 TransactionType get type;@JsonKey(name: 'accountId') String get accountId;@JsonKey(name: 'destAccountId') String? get destAccountId;@JsonKey(name: 'categoryId') String? get categoryId; String get amount;@JsonKey(name: 'destAmount') String get destAmount;@JsonKey(name: 'transactionTime') String get transactionTime;@JsonKey(name: 'timezoneUtcOffset') int get timezoneUtcOffset; String get comment;@JsonKey(name: 'hideAmount') bool get hideAmount;@JsonKey(name: 'scheduledCreated') bool get scheduledCreated;@JsonKey(name: 'geoLongitude') double? get geoLongitude;@JsonKey(name: 'geoLatitude') double? get geoLatitude;@JsonKey(name: 'locationName') String? get locationName; String get merchant; TransactionStatus? get status;@JsonKey(name: 'referenceId') String? get referenceId;@JsonKey(name: 'batchId') String? get batchId; List<TransactionSplitLine> get splits;
/// Create a copy of TransactionCreateWithSplits
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionCreateWithSplitsCopyWith<TransactionCreateWithSplits> get copyWith => _$TransactionCreateWithSplitsCopyWithImpl<TransactionCreateWithSplits>(this as TransactionCreateWithSplits, _$identity);

  /// Serializes this TransactionCreateWithSplits to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TransactionCreateWithSplits;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionCreateWithSplits&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.accountId, _this.accountId) || other.accountId == _this.accountId)&&(identical(other.destAccountId, _this.destAccountId) || other.destAccountId == _this.destAccountId)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.destAmount, _this.destAmount) || other.destAmount == _this.destAmount)&&(identical(other.transactionTime, _this.transactionTime) || other.transactionTime == _this.transactionTime)&&(identical(other.timezoneUtcOffset, _this.timezoneUtcOffset) || other.timezoneUtcOffset == _this.timezoneUtcOffset)&&(identical(other.comment, _this.comment) || other.comment == _this.comment)&&(identical(other.hideAmount, _this.hideAmount) || other.hideAmount == _this.hideAmount)&&(identical(other.scheduledCreated, _this.scheduledCreated) || other.scheduledCreated == _this.scheduledCreated)&&(identical(other.geoLongitude, _this.geoLongitude) || other.geoLongitude == _this.geoLongitude)&&(identical(other.geoLatitude, _this.geoLatitude) || other.geoLatitude == _this.geoLatitude)&&(identical(other.locationName, _this.locationName) || other.locationName == _this.locationName)&&(identical(other.merchant, _this.merchant) || other.merchant == _this.merchant)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.referenceId, _this.referenceId) || other.referenceId == _this.referenceId)&&(identical(other.batchId, _this.batchId) || other.batchId == _this.batchId)&&const DeepCollectionEquality().equals(other.splits, _this.splits));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TransactionCreateWithSplits;
  return Object.hashAll([runtimeType,_this.type,_this.accountId,_this.destAccountId,_this.categoryId,_this.amount,_this.destAmount,_this.transactionTime,_this.timezoneUtcOffset,_this.comment,_this.hideAmount,_this.scheduledCreated,_this.geoLongitude,_this.geoLatitude,_this.locationName,_this.merchant,_this.status,_this.referenceId,_this.batchId,const DeepCollectionEquality().hash(_this.splits)]);
}

@override
String toString() {
  final _this = this as TransactionCreateWithSplits;
  return 'TransactionCreateWithSplits(type: ${_this.type}, accountId: ${_this.accountId}, destAccountId: ${_this.destAccountId}, categoryId: ${_this.categoryId}, amount: ${_this.amount}, destAmount: ${_this.destAmount}, transactionTime: ${_this.transactionTime}, timezoneUtcOffset: ${_this.timezoneUtcOffset}, comment: ${_this.comment}, hideAmount: ${_this.hideAmount}, scheduledCreated: ${_this.scheduledCreated}, geoLongitude: ${_this.geoLongitude}, geoLatitude: ${_this.geoLatitude}, locationName: ${_this.locationName}, merchant: ${_this.merchant}, status: ${_this.status}, referenceId: ${_this.referenceId}, batchId: ${_this.batchId}, splits: ${_this.splits})';
}


}

/// @nodoc
abstract mixin class $TransactionCreateWithSplitsCopyWith<$Res>  {
  factory $TransactionCreateWithSplitsCopyWith(TransactionCreateWithSplits value, $Res Function(TransactionCreateWithSplits) _then) = _$TransactionCreateWithSplitsCopyWithImpl;
@useResult
$Res call({
 TransactionType type,@JsonKey(name: 'accountId') String accountId,@JsonKey(name: 'destAccountId') String? destAccountId,@JsonKey(name: 'categoryId') String? categoryId, String amount,@JsonKey(name: 'destAmount') String destAmount,@JsonKey(name: 'transactionTime') String transactionTime,@JsonKey(name: 'timezoneUtcOffset') int timezoneUtcOffset, String comment,@JsonKey(name: 'hideAmount') bool hideAmount,@JsonKey(name: 'scheduledCreated') bool scheduledCreated,@JsonKey(name: 'geoLongitude') double? geoLongitude,@JsonKey(name: 'geoLatitude') double? geoLatitude,@JsonKey(name: 'locationName') String? locationName, String merchant, TransactionStatus? status,@JsonKey(name: 'referenceId') String? referenceId,@JsonKey(name: 'batchId') String? batchId, List<TransactionSplitLine> splits
});




}
/// @nodoc
class _$TransactionCreateWithSplitsCopyWithImpl<$Res>
    implements $TransactionCreateWithSplitsCopyWith<$Res> {
  _$TransactionCreateWithSplitsCopyWithImpl(this._self, this._then);

  final TransactionCreateWithSplits _self;
  final $Res Function(TransactionCreateWithSplits) _then;

/// Create a copy of TransactionCreateWithSplits
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? accountId = null,Object? destAccountId = freezed,Object? categoryId = freezed,Object? amount = null,Object? destAmount = null,Object? transactionTime = null,Object? timezoneUtcOffset = null,Object? comment = null,Object? hideAmount = null,Object? scheduledCreated = null,Object? geoLongitude = freezed,Object? geoLatitude = freezed,Object? locationName = freezed,Object? merchant = null,Object? status = freezed,Object? referenceId = freezed,Object? batchId = freezed,Object? splits = null,}) {
  return _then(TransactionCreateWithSplits(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,destAccountId: freezed == destAccountId ? _self.destAccountId : destAccountId // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,destAmount: null == destAmount ? _self.destAmount : destAmount // ignore: cast_nullable_to_non_nullable
as String,transactionTime: null == transactionTime ? _self.transactionTime : transactionTime // ignore: cast_nullable_to_non_nullable
as String,timezoneUtcOffset: null == timezoneUtcOffset ? _self.timezoneUtcOffset : timezoneUtcOffset // ignore: cast_nullable_to_non_nullable
as int,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,hideAmount: null == hideAmount ? _self.hideAmount : hideAmount // ignore: cast_nullable_to_non_nullable
as bool,scheduledCreated: null == scheduledCreated ? _self.scheduledCreated : scheduledCreated // ignore: cast_nullable_to_non_nullable
as bool,geoLongitude: freezed == geoLongitude ? _self.geoLongitude : geoLongitude // ignore: cast_nullable_to_non_nullable
as double?,geoLatitude: freezed == geoLatitude ? _self.geoLatitude : geoLatitude // ignore: cast_nullable_to_non_nullable
as double?,locationName: freezed == locationName ? _self.locationName : locationName // ignore: cast_nullable_to_non_nullable
as String?,merchant: null == merchant ? _self.merchant : merchant // ignore: cast_nullable_to_non_nullable
as String,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TransactionStatus?,referenceId: freezed == referenceId ? _self.referenceId : referenceId // ignore: cast_nullable_to_non_nullable
as String?,batchId: freezed == batchId ? _self.batchId : batchId // ignore: cast_nullable_to_non_nullable
as String?,splits: null == splits ? _self.splits : splits // ignore: cast_nullable_to_non_nullable
as List<TransactionSplitLine>,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionCreateWithSplits].
extension TransactionCreateWithSplitsPatterns on TransactionCreateWithSplits {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionCreateWithSplits value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionCreateWithSplits() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionCreateWithSplits value)  $default,){
final _that = this;
switch (_that) {
case _TransactionCreateWithSplits():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionCreateWithSplits value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionCreateWithSplits() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TransactionType type, @JsonKey(name: 'accountId')  String accountId, @JsonKey(name: 'destAccountId')  String? destAccountId, @JsonKey(name: 'categoryId')  String? categoryId,  String amount, @JsonKey(name: 'destAmount')  String destAmount, @JsonKey(name: 'transactionTime')  String transactionTime, @JsonKey(name: 'timezoneUtcOffset')  int timezoneUtcOffset,  String comment, @JsonKey(name: 'hideAmount')  bool hideAmount, @JsonKey(name: 'scheduledCreated')  bool scheduledCreated, @JsonKey(name: 'geoLongitude')  double? geoLongitude, @JsonKey(name: 'geoLatitude')  double? geoLatitude, @JsonKey(name: 'locationName')  String? locationName,  String merchant,  TransactionStatus? status, @JsonKey(name: 'referenceId')  String? referenceId, @JsonKey(name: 'batchId')  String? batchId,  List<TransactionSplitLine> splits)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionCreateWithSplits() when $default != null:
return $default(_that.type,_that.accountId,_that.destAccountId,_that.categoryId,_that.amount,_that.destAmount,_that.transactionTime,_that.timezoneUtcOffset,_that.comment,_that.hideAmount,_that.scheduledCreated,_that.geoLongitude,_that.geoLatitude,_that.locationName,_that.merchant,_that.status,_that.referenceId,_that.batchId,_that.splits);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TransactionType type, @JsonKey(name: 'accountId')  String accountId, @JsonKey(name: 'destAccountId')  String? destAccountId, @JsonKey(name: 'categoryId')  String? categoryId,  String amount, @JsonKey(name: 'destAmount')  String destAmount, @JsonKey(name: 'transactionTime')  String transactionTime, @JsonKey(name: 'timezoneUtcOffset')  int timezoneUtcOffset,  String comment, @JsonKey(name: 'hideAmount')  bool hideAmount, @JsonKey(name: 'scheduledCreated')  bool scheduledCreated, @JsonKey(name: 'geoLongitude')  double? geoLongitude, @JsonKey(name: 'geoLatitude')  double? geoLatitude, @JsonKey(name: 'locationName')  String? locationName,  String merchant,  TransactionStatus? status, @JsonKey(name: 'referenceId')  String? referenceId, @JsonKey(name: 'batchId')  String? batchId,  List<TransactionSplitLine> splits)  $default,) {final _that = this;
switch (_that) {
case _TransactionCreateWithSplits():
return $default(_that.type,_that.accountId,_that.destAccountId,_that.categoryId,_that.amount,_that.destAmount,_that.transactionTime,_that.timezoneUtcOffset,_that.comment,_that.hideAmount,_that.scheduledCreated,_that.geoLongitude,_that.geoLatitude,_that.locationName,_that.merchant,_that.status,_that.referenceId,_that.batchId,_that.splits);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TransactionType type, @JsonKey(name: 'accountId')  String accountId, @JsonKey(name: 'destAccountId')  String? destAccountId, @JsonKey(name: 'categoryId')  String? categoryId,  String amount, @JsonKey(name: 'destAmount')  String destAmount, @JsonKey(name: 'transactionTime')  String transactionTime, @JsonKey(name: 'timezoneUtcOffset')  int timezoneUtcOffset,  String comment, @JsonKey(name: 'hideAmount')  bool hideAmount, @JsonKey(name: 'scheduledCreated')  bool scheduledCreated, @JsonKey(name: 'geoLongitude')  double? geoLongitude, @JsonKey(name: 'geoLatitude')  double? geoLatitude, @JsonKey(name: 'locationName')  String? locationName,  String merchant,  TransactionStatus? status, @JsonKey(name: 'referenceId')  String? referenceId, @JsonKey(name: 'batchId')  String? batchId,  List<TransactionSplitLine> splits)?  $default,) {final _that = this;
switch (_that) {
case _TransactionCreateWithSplits() when $default != null:
return $default(_that.type,_that.accountId,_that.destAccountId,_that.categoryId,_that.amount,_that.destAmount,_that.transactionTime,_that.timezoneUtcOffset,_that.comment,_that.hideAmount,_that.scheduledCreated,_that.geoLongitude,_that.geoLatitude,_that.locationName,_that.merchant,_that.status,_that.referenceId,_that.batchId,_that.splits);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TransactionCreateWithSplits implements TransactionCreateWithSplits {
  const _TransactionCreateWithSplits({required this.type, @JsonKey(name: 'accountId') required this.accountId, @JsonKey(name: 'destAccountId') this.destAccountId, @JsonKey(name: 'categoryId') this.categoryId, required this.amount, @JsonKey(name: 'destAmount') this.destAmount = '0', @JsonKey(name: 'transactionTime') this.transactionTime = '0', @JsonKey(name: 'timezoneUtcOffset') this.timezoneUtcOffset = 0, this.comment = '', @JsonKey(name: 'hideAmount') this.hideAmount = false, @JsonKey(name: 'scheduledCreated') this.scheduledCreated = false, @JsonKey(name: 'geoLongitude') this.geoLongitude, @JsonKey(name: 'geoLatitude') this.geoLatitude, @JsonKey(name: 'locationName') this.locationName, this.merchant = '', this.status, @JsonKey(name: 'referenceId') this.referenceId, @JsonKey(name: 'batchId') this.batchId,  List<TransactionSplitLine> splits = const <TransactionSplitLine>[]}): _splits = splits;
  factory _TransactionCreateWithSplits.fromJson(Map<String, dynamic> json) => _$TransactionCreateWithSplitsFromJson(json);

@override final  TransactionType type;
@override@JsonKey(name: 'accountId') final  String accountId;
@override@JsonKey(name: 'destAccountId') final  String? destAccountId;
@override@JsonKey(name: 'categoryId') final  String? categoryId;
@override final  String amount;
@override@JsonKey(name: 'destAmount') final  String destAmount;
@override@JsonKey(name: 'transactionTime') final  String transactionTime;
@override@JsonKey(name: 'timezoneUtcOffset') final  int timezoneUtcOffset;
@override@JsonKey() final  String comment;
@override@JsonKey(name: 'hideAmount') final  bool hideAmount;
@override@JsonKey(name: 'scheduledCreated') final  bool scheduledCreated;
@override@JsonKey(name: 'geoLongitude') final  double? geoLongitude;
@override@JsonKey(name: 'geoLatitude') final  double? geoLatitude;
@override@JsonKey(name: 'locationName') final  String? locationName;
@override@JsonKey() final  String merchant;
@override final  TransactionStatus? status;
@override@JsonKey(name: 'referenceId') final  String? referenceId;
@override@JsonKey(name: 'batchId') final  String? batchId;
 final  List<TransactionSplitLine> _splits;
@override@JsonKey() List<TransactionSplitLine> get splits {
  if (_splits is EqualUnmodifiableListView) return _splits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_splits);
}


/// Create a copy of TransactionCreateWithSplits
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionCreateWithSplitsCopyWith<_TransactionCreateWithSplits> get copyWith => __$TransactionCreateWithSplitsCopyWithImpl<_TransactionCreateWithSplits>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TransactionCreateWithSplitsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionCreateWithSplits&&(identical(other.type, type) || other.type == type)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.destAccountId, destAccountId) || other.destAccountId == destAccountId)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.destAmount, destAmount) || other.destAmount == destAmount)&&(identical(other.transactionTime, transactionTime) || other.transactionTime == transactionTime)&&(identical(other.timezoneUtcOffset, timezoneUtcOffset) || other.timezoneUtcOffset == timezoneUtcOffset)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.hideAmount, hideAmount) || other.hideAmount == hideAmount)&&(identical(other.scheduledCreated, scheduledCreated) || other.scheduledCreated == scheduledCreated)&&(identical(other.geoLongitude, geoLongitude) || other.geoLongitude == geoLongitude)&&(identical(other.geoLatitude, geoLatitude) || other.geoLatitude == geoLatitude)&&(identical(other.locationName, locationName) || other.locationName == locationName)&&(identical(other.merchant, merchant) || other.merchant == merchant)&&(identical(other.status, status) || other.status == status)&&(identical(other.referenceId, referenceId) || other.referenceId == referenceId)&&(identical(other.batchId, batchId) || other.batchId == batchId)&&const DeepCollectionEquality().equals(other.splits, _splits));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,type,accountId,destAccountId,categoryId,amount,destAmount,transactionTime,timezoneUtcOffset,comment,hideAmount,scheduledCreated,geoLongitude,geoLatitude,locationName,merchant,status,referenceId,batchId,const DeepCollectionEquality().hash(_splits)]);
}

@override
String toString() {
    return 'TransactionCreateWithSplits(type: $type, accountId: $accountId, destAccountId: $destAccountId, categoryId: $categoryId, amount: $amount, destAmount: $destAmount, transactionTime: $transactionTime, timezoneUtcOffset: $timezoneUtcOffset, comment: $comment, hideAmount: $hideAmount, scheduledCreated: $scheduledCreated, geoLongitude: $geoLongitude, geoLatitude: $geoLatitude, locationName: $locationName, merchant: $merchant, status: $status, referenceId: $referenceId, batchId: $batchId, splits: $splits)';
}


}

/// @nodoc
abstract mixin class _$TransactionCreateWithSplitsCopyWith<$Res> implements $TransactionCreateWithSplitsCopyWith<$Res> {
  factory _$TransactionCreateWithSplitsCopyWith(_TransactionCreateWithSplits value, $Res Function(_TransactionCreateWithSplits) _then) = __$TransactionCreateWithSplitsCopyWithImpl;
@override @useResult
$Res call({
 TransactionType type,@JsonKey(name: 'accountId') String accountId,@JsonKey(name: 'destAccountId') String? destAccountId,@JsonKey(name: 'categoryId') String? categoryId, String amount,@JsonKey(name: 'destAmount') String destAmount,@JsonKey(name: 'transactionTime') String transactionTime,@JsonKey(name: 'timezoneUtcOffset') int timezoneUtcOffset, String comment,@JsonKey(name: 'hideAmount') bool hideAmount,@JsonKey(name: 'scheduledCreated') bool scheduledCreated,@JsonKey(name: 'geoLongitude') double? geoLongitude,@JsonKey(name: 'geoLatitude') double? geoLatitude,@JsonKey(name: 'locationName') String? locationName, String merchant, TransactionStatus? status,@JsonKey(name: 'referenceId') String? referenceId,@JsonKey(name: 'batchId') String? batchId, List<TransactionSplitLine> splits
});




}
/// @nodoc
class __$TransactionCreateWithSplitsCopyWithImpl<$Res>
    implements _$TransactionCreateWithSplitsCopyWith<$Res> {
  __$TransactionCreateWithSplitsCopyWithImpl(this._self, this._then);

  final _TransactionCreateWithSplits _self;
  final $Res Function(_TransactionCreateWithSplits) _then;

/// Create a copy of TransactionCreateWithSplits
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? accountId = null,Object? destAccountId = freezed,Object? categoryId = freezed,Object? amount = null,Object? destAmount = null,Object? transactionTime = null,Object? timezoneUtcOffset = null,Object? comment = null,Object? hideAmount = null,Object? scheduledCreated = null,Object? geoLongitude = freezed,Object? geoLatitude = freezed,Object? locationName = freezed,Object? merchant = null,Object? status = freezed,Object? referenceId = freezed,Object? batchId = freezed,Object? splits = null,}) {
  return _then(_TransactionCreateWithSplits(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,destAccountId: freezed == destAccountId ? _self.destAccountId : destAccountId // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,destAmount: null == destAmount ? _self.destAmount : destAmount // ignore: cast_nullable_to_non_nullable
as String,transactionTime: null == transactionTime ? _self.transactionTime : transactionTime // ignore: cast_nullable_to_non_nullable
as String,timezoneUtcOffset: null == timezoneUtcOffset ? _self.timezoneUtcOffset : timezoneUtcOffset // ignore: cast_nullable_to_non_nullable
as int,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,hideAmount: null == hideAmount ? _self.hideAmount : hideAmount // ignore: cast_nullable_to_non_nullable
as bool,scheduledCreated: null == scheduledCreated ? _self.scheduledCreated : scheduledCreated // ignore: cast_nullable_to_non_nullable
as bool,geoLongitude: freezed == geoLongitude ? _self.geoLongitude : geoLongitude // ignore: cast_nullable_to_non_nullable
as double?,geoLatitude: freezed == geoLatitude ? _self.geoLatitude : geoLatitude // ignore: cast_nullable_to_non_nullable
as double?,locationName: freezed == locationName ? _self.locationName : locationName // ignore: cast_nullable_to_non_nullable
as String?,merchant: null == merchant ? _self.merchant : merchant // ignore: cast_nullable_to_non_nullable
as String,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TransactionStatus?,referenceId: freezed == referenceId ? _self.referenceId : referenceId // ignore: cast_nullable_to_non_nullable
as String?,batchId: freezed == batchId ? _self.batchId : batchId // ignore: cast_nullable_to_non_nullable
as String?,splits: null == splits ? _self._splits : splits // ignore: cast_nullable_to_non_nullable
as List<TransactionSplitLine>,
  ));
}


}


/// @nodoc
mixin _$TransactionUpdate {

@JsonKey(name: 'accountId') String? get accountId;@JsonKey(name: 'destAccountId') String? get destAccountId;@JsonKey(name: 'categoryId') String? get categoryId; String? get amount;@JsonKey(name: 'destAmount') String? get destAmount;@JsonKey(name: 'transactionTime') String? get transactionTime;@JsonKey(name: 'timezoneUtcOffset') int? get timezoneUtcOffset; String? get comment;@JsonKey(name: 'hideAmount') bool? get hideAmount;@JsonKey(name: 'geoLongitude') double? get geoLongitude;@JsonKey(name: 'geoLatitude') double? get geoLatitude;@JsonKey(name: 'locationName') String? get locationName; String? get merchant; TransactionStatus? get status;@JsonKey(name: 'referenceId') String? get referenceId;
/// Create a copy of TransactionUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionUpdateCopyWith<TransactionUpdate> get copyWith => _$TransactionUpdateCopyWithImpl<TransactionUpdate>(this as TransactionUpdate, _$identity);

  /// Serializes this TransactionUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TransactionUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionUpdate&&(identical(other.accountId, _this.accountId) || other.accountId == _this.accountId)&&(identical(other.destAccountId, _this.destAccountId) || other.destAccountId == _this.destAccountId)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.destAmount, _this.destAmount) || other.destAmount == _this.destAmount)&&(identical(other.transactionTime, _this.transactionTime) || other.transactionTime == _this.transactionTime)&&(identical(other.timezoneUtcOffset, _this.timezoneUtcOffset) || other.timezoneUtcOffset == _this.timezoneUtcOffset)&&(identical(other.comment, _this.comment) || other.comment == _this.comment)&&(identical(other.hideAmount, _this.hideAmount) || other.hideAmount == _this.hideAmount)&&(identical(other.geoLongitude, _this.geoLongitude) || other.geoLongitude == _this.geoLongitude)&&(identical(other.geoLatitude, _this.geoLatitude) || other.geoLatitude == _this.geoLatitude)&&(identical(other.locationName, _this.locationName) || other.locationName == _this.locationName)&&(identical(other.merchant, _this.merchant) || other.merchant == _this.merchant)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.referenceId, _this.referenceId) || other.referenceId == _this.referenceId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TransactionUpdate;
  return Object.hash(runtimeType,_this.accountId,_this.destAccountId,_this.categoryId,_this.amount,_this.destAmount,_this.transactionTime,_this.timezoneUtcOffset,_this.comment,_this.hideAmount,_this.geoLongitude,_this.geoLatitude,_this.locationName,_this.merchant,_this.status,_this.referenceId);
}

@override
String toString() {
  final _this = this as TransactionUpdate;
  return 'TransactionUpdate(accountId: ${_this.accountId}, destAccountId: ${_this.destAccountId}, categoryId: ${_this.categoryId}, amount: ${_this.amount}, destAmount: ${_this.destAmount}, transactionTime: ${_this.transactionTime}, timezoneUtcOffset: ${_this.timezoneUtcOffset}, comment: ${_this.comment}, hideAmount: ${_this.hideAmount}, geoLongitude: ${_this.geoLongitude}, geoLatitude: ${_this.geoLatitude}, locationName: ${_this.locationName}, merchant: ${_this.merchant}, status: ${_this.status}, referenceId: ${_this.referenceId})';
}


}

/// @nodoc
abstract mixin class $TransactionUpdateCopyWith<$Res>  {
  factory $TransactionUpdateCopyWith(TransactionUpdate value, $Res Function(TransactionUpdate) _then) = _$TransactionUpdateCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'accountId') String? accountId,@JsonKey(name: 'destAccountId') String? destAccountId,@JsonKey(name: 'categoryId') String? categoryId, String? amount,@JsonKey(name: 'destAmount') String? destAmount,@JsonKey(name: 'transactionTime') String? transactionTime,@JsonKey(name: 'timezoneUtcOffset') int? timezoneUtcOffset, String? comment,@JsonKey(name: 'hideAmount') bool? hideAmount,@JsonKey(name: 'geoLongitude') double? geoLongitude,@JsonKey(name: 'geoLatitude') double? geoLatitude,@JsonKey(name: 'locationName') String? locationName, String? merchant, TransactionStatus? status,@JsonKey(name: 'referenceId') String? referenceId
});




}
/// @nodoc
class _$TransactionUpdateCopyWithImpl<$Res>
    implements $TransactionUpdateCopyWith<$Res> {
  _$TransactionUpdateCopyWithImpl(this._self, this._then);

  final TransactionUpdate _self;
  final $Res Function(TransactionUpdate) _then;

/// Create a copy of TransactionUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accountId = freezed,Object? destAccountId = freezed,Object? categoryId = freezed,Object? amount = freezed,Object? destAmount = freezed,Object? transactionTime = freezed,Object? timezoneUtcOffset = freezed,Object? comment = freezed,Object? hideAmount = freezed,Object? geoLongitude = freezed,Object? geoLatitude = freezed,Object? locationName = freezed,Object? merchant = freezed,Object? status = freezed,Object? referenceId = freezed,}) {
  return _then(TransactionUpdate(
accountId: freezed == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String?,destAccountId: freezed == destAccountId ? _self.destAccountId : destAccountId // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,destAmount: freezed == destAmount ? _self.destAmount : destAmount // ignore: cast_nullable_to_non_nullable
as String?,transactionTime: freezed == transactionTime ? _self.transactionTime : transactionTime // ignore: cast_nullable_to_non_nullable
as String?,timezoneUtcOffset: freezed == timezoneUtcOffset ? _self.timezoneUtcOffset : timezoneUtcOffset // ignore: cast_nullable_to_non_nullable
as int?,comment: freezed == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String?,hideAmount: freezed == hideAmount ? _self.hideAmount : hideAmount // ignore: cast_nullable_to_non_nullable
as bool?,geoLongitude: freezed == geoLongitude ? _self.geoLongitude : geoLongitude // ignore: cast_nullable_to_non_nullable
as double?,geoLatitude: freezed == geoLatitude ? _self.geoLatitude : geoLatitude // ignore: cast_nullable_to_non_nullable
as double?,locationName: freezed == locationName ? _self.locationName : locationName // ignore: cast_nullable_to_non_nullable
as String?,merchant: freezed == merchant ? _self.merchant : merchant // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TransactionStatus?,referenceId: freezed == referenceId ? _self.referenceId : referenceId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionUpdate].
extension TransactionUpdatePatterns on TransactionUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionUpdate value)  $default,){
final _that = this;
switch (_that) {
case _TransactionUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'accountId')  String? accountId, @JsonKey(name: 'destAccountId')  String? destAccountId, @JsonKey(name: 'categoryId')  String? categoryId,  String? amount, @JsonKey(name: 'destAmount')  String? destAmount, @JsonKey(name: 'transactionTime')  String? transactionTime, @JsonKey(name: 'timezoneUtcOffset')  int? timezoneUtcOffset,  String? comment, @JsonKey(name: 'hideAmount')  bool? hideAmount, @JsonKey(name: 'geoLongitude')  double? geoLongitude, @JsonKey(name: 'geoLatitude')  double? geoLatitude, @JsonKey(name: 'locationName')  String? locationName,  String? merchant,  TransactionStatus? status, @JsonKey(name: 'referenceId')  String? referenceId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionUpdate() when $default != null:
return $default(_that.accountId,_that.destAccountId,_that.categoryId,_that.amount,_that.destAmount,_that.transactionTime,_that.timezoneUtcOffset,_that.comment,_that.hideAmount,_that.geoLongitude,_that.geoLatitude,_that.locationName,_that.merchant,_that.status,_that.referenceId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'accountId')  String? accountId, @JsonKey(name: 'destAccountId')  String? destAccountId, @JsonKey(name: 'categoryId')  String? categoryId,  String? amount, @JsonKey(name: 'destAmount')  String? destAmount, @JsonKey(name: 'transactionTime')  String? transactionTime, @JsonKey(name: 'timezoneUtcOffset')  int? timezoneUtcOffset,  String? comment, @JsonKey(name: 'hideAmount')  bool? hideAmount, @JsonKey(name: 'geoLongitude')  double? geoLongitude, @JsonKey(name: 'geoLatitude')  double? geoLatitude, @JsonKey(name: 'locationName')  String? locationName,  String? merchant,  TransactionStatus? status, @JsonKey(name: 'referenceId')  String? referenceId)  $default,) {final _that = this;
switch (_that) {
case _TransactionUpdate():
return $default(_that.accountId,_that.destAccountId,_that.categoryId,_that.amount,_that.destAmount,_that.transactionTime,_that.timezoneUtcOffset,_that.comment,_that.hideAmount,_that.geoLongitude,_that.geoLatitude,_that.locationName,_that.merchant,_that.status,_that.referenceId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'accountId')  String? accountId, @JsonKey(name: 'destAccountId')  String? destAccountId, @JsonKey(name: 'categoryId')  String? categoryId,  String? amount, @JsonKey(name: 'destAmount')  String? destAmount, @JsonKey(name: 'transactionTime')  String? transactionTime, @JsonKey(name: 'timezoneUtcOffset')  int? timezoneUtcOffset,  String? comment, @JsonKey(name: 'hideAmount')  bool? hideAmount, @JsonKey(name: 'geoLongitude')  double? geoLongitude, @JsonKey(name: 'geoLatitude')  double? geoLatitude, @JsonKey(name: 'locationName')  String? locationName,  String? merchant,  TransactionStatus? status, @JsonKey(name: 'referenceId')  String? referenceId)?  $default,) {final _that = this;
switch (_that) {
case _TransactionUpdate() when $default != null:
return $default(_that.accountId,_that.destAccountId,_that.categoryId,_that.amount,_that.destAmount,_that.transactionTime,_that.timezoneUtcOffset,_that.comment,_that.hideAmount,_that.geoLongitude,_that.geoLatitude,_that.locationName,_that.merchant,_that.status,_that.referenceId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TransactionUpdate implements TransactionUpdate {
  const _TransactionUpdate({@JsonKey(name: 'accountId') this.accountId, @JsonKey(name: 'destAccountId') this.destAccountId, @JsonKey(name: 'categoryId') this.categoryId, this.amount, @JsonKey(name: 'destAmount') this.destAmount, @JsonKey(name: 'transactionTime') this.transactionTime, @JsonKey(name: 'timezoneUtcOffset') this.timezoneUtcOffset, this.comment, @JsonKey(name: 'hideAmount') this.hideAmount, @JsonKey(name: 'geoLongitude') this.geoLongitude, @JsonKey(name: 'geoLatitude') this.geoLatitude, @JsonKey(name: 'locationName') this.locationName, this.merchant, this.status, @JsonKey(name: 'referenceId') this.referenceId});
  factory _TransactionUpdate.fromJson(Map<String, dynamic> json) => _$TransactionUpdateFromJson(json);

@override@JsonKey(name: 'accountId') final  String? accountId;
@override@JsonKey(name: 'destAccountId') final  String? destAccountId;
@override@JsonKey(name: 'categoryId') final  String? categoryId;
@override final  String? amount;
@override@JsonKey(name: 'destAmount') final  String? destAmount;
@override@JsonKey(name: 'transactionTime') final  String? transactionTime;
@override@JsonKey(name: 'timezoneUtcOffset') final  int? timezoneUtcOffset;
@override final  String? comment;
@override@JsonKey(name: 'hideAmount') final  bool? hideAmount;
@override@JsonKey(name: 'geoLongitude') final  double? geoLongitude;
@override@JsonKey(name: 'geoLatitude') final  double? geoLatitude;
@override@JsonKey(name: 'locationName') final  String? locationName;
@override final  String? merchant;
@override final  TransactionStatus? status;
@override@JsonKey(name: 'referenceId') final  String? referenceId;

/// Create a copy of TransactionUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionUpdateCopyWith<_TransactionUpdate> get copyWith => __$TransactionUpdateCopyWithImpl<_TransactionUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TransactionUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionUpdate&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.destAccountId, destAccountId) || other.destAccountId == destAccountId)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.destAmount, destAmount) || other.destAmount == destAmount)&&(identical(other.transactionTime, transactionTime) || other.transactionTime == transactionTime)&&(identical(other.timezoneUtcOffset, timezoneUtcOffset) || other.timezoneUtcOffset == timezoneUtcOffset)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.hideAmount, hideAmount) || other.hideAmount == hideAmount)&&(identical(other.geoLongitude, geoLongitude) || other.geoLongitude == geoLongitude)&&(identical(other.geoLatitude, geoLatitude) || other.geoLatitude == geoLatitude)&&(identical(other.locationName, locationName) || other.locationName == locationName)&&(identical(other.merchant, merchant) || other.merchant == merchant)&&(identical(other.status, status) || other.status == status)&&(identical(other.referenceId, referenceId) || other.referenceId == referenceId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,accountId,destAccountId,categoryId,amount,destAmount,transactionTime,timezoneUtcOffset,comment,hideAmount,geoLongitude,geoLatitude,locationName,merchant,status,referenceId);
}

@override
String toString() {
    return 'TransactionUpdate(accountId: $accountId, destAccountId: $destAccountId, categoryId: $categoryId, amount: $amount, destAmount: $destAmount, transactionTime: $transactionTime, timezoneUtcOffset: $timezoneUtcOffset, comment: $comment, hideAmount: $hideAmount, geoLongitude: $geoLongitude, geoLatitude: $geoLatitude, locationName: $locationName, merchant: $merchant, status: $status, referenceId: $referenceId)';
}


}

/// @nodoc
abstract mixin class _$TransactionUpdateCopyWith<$Res> implements $TransactionUpdateCopyWith<$Res> {
  factory _$TransactionUpdateCopyWith(_TransactionUpdate value, $Res Function(_TransactionUpdate) _then) = __$TransactionUpdateCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'accountId') String? accountId,@JsonKey(name: 'destAccountId') String? destAccountId,@JsonKey(name: 'categoryId') String? categoryId, String? amount,@JsonKey(name: 'destAmount') String? destAmount,@JsonKey(name: 'transactionTime') String? transactionTime,@JsonKey(name: 'timezoneUtcOffset') int? timezoneUtcOffset, String? comment,@JsonKey(name: 'hideAmount') bool? hideAmount,@JsonKey(name: 'geoLongitude') double? geoLongitude,@JsonKey(name: 'geoLatitude') double? geoLatitude,@JsonKey(name: 'locationName') String? locationName, String? merchant, TransactionStatus? status,@JsonKey(name: 'referenceId') String? referenceId
});




}
/// @nodoc
class __$TransactionUpdateCopyWithImpl<$Res>
    implements _$TransactionUpdateCopyWith<$Res> {
  __$TransactionUpdateCopyWithImpl(this._self, this._then);

  final _TransactionUpdate _self;
  final $Res Function(_TransactionUpdate) _then;

/// Create a copy of TransactionUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accountId = freezed,Object? destAccountId = freezed,Object? categoryId = freezed,Object? amount = freezed,Object? destAmount = freezed,Object? transactionTime = freezed,Object? timezoneUtcOffset = freezed,Object? comment = freezed,Object? hideAmount = freezed,Object? geoLongitude = freezed,Object? geoLatitude = freezed,Object? locationName = freezed,Object? merchant = freezed,Object? status = freezed,Object? referenceId = freezed,}) {
  return _then(_TransactionUpdate(
accountId: freezed == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String?,destAccountId: freezed == destAccountId ? _self.destAccountId : destAccountId // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,destAmount: freezed == destAmount ? _self.destAmount : destAmount // ignore: cast_nullable_to_non_nullable
as String?,transactionTime: freezed == transactionTime ? _self.transactionTime : transactionTime // ignore: cast_nullable_to_non_nullable
as String?,timezoneUtcOffset: freezed == timezoneUtcOffset ? _self.timezoneUtcOffset : timezoneUtcOffset // ignore: cast_nullable_to_non_nullable
as int?,comment: freezed == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String?,hideAmount: freezed == hideAmount ? _self.hideAmount : hideAmount // ignore: cast_nullable_to_non_nullable
as bool?,geoLongitude: freezed == geoLongitude ? _self.geoLongitude : geoLongitude // ignore: cast_nullable_to_non_nullable
as double?,geoLatitude: freezed == geoLatitude ? _self.geoLatitude : geoLatitude // ignore: cast_nullable_to_non_nullable
as double?,locationName: freezed == locationName ? _self.locationName : locationName // ignore: cast_nullable_to_non_nullable
as String?,merchant: freezed == merchant ? _self.merchant : merchant // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TransactionStatus?,referenceId: freezed == referenceId ? _self.referenceId : referenceId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$TransactionOut {

 String get id; TransactionType get type;@JsonKey(name: 'accountId') String get accountId;@JsonKey(name: 'destAccountId') String? get destAccountId;@JsonKey(name: 'categoryId') String? get categoryId; String get amount;@JsonKey(name: 'destAmount') String get destAmount;@JsonKey(name: 'transactionTime') String get transactionTime;@JsonKey(name: 'timezoneUtcOffset') int get timezoneUtcOffset; String get comment;@JsonKey(name: 'hideAmount') bool get hideAmount;@JsonKey(name: 'scheduledCreated') bool get scheduledCreated;@JsonKey(name: 'relatedId') String? get relatedId;@JsonKey(name: 'geoLongitude') double? get geoLongitude;@JsonKey(name: 'geoLatitude') double? get geoLatitude;@JsonKey(name: 'locationName') String? get locationName; String get merchant; TransactionStatus get status;@JsonKey(name: 'exchangeRate') String get exchangeRate;@JsonKey(name: 'referenceId') String? get referenceId; List<TagOut> get tags;@JsonKey(name: 'splitLines') List<TransactionSplitLine> get splitLines;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt;
/// Create a copy of TransactionOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionOutCopyWith<TransactionOut> get copyWith => _$TransactionOutCopyWithImpl<TransactionOut>(this as TransactionOut, _$identity);

  /// Serializes this TransactionOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TransactionOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.accountId, _this.accountId) || other.accountId == _this.accountId)&&(identical(other.destAccountId, _this.destAccountId) || other.destAccountId == _this.destAccountId)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.destAmount, _this.destAmount) || other.destAmount == _this.destAmount)&&(identical(other.transactionTime, _this.transactionTime) || other.transactionTime == _this.transactionTime)&&(identical(other.timezoneUtcOffset, _this.timezoneUtcOffset) || other.timezoneUtcOffset == _this.timezoneUtcOffset)&&(identical(other.comment, _this.comment) || other.comment == _this.comment)&&(identical(other.hideAmount, _this.hideAmount) || other.hideAmount == _this.hideAmount)&&(identical(other.scheduledCreated, _this.scheduledCreated) || other.scheduledCreated == _this.scheduledCreated)&&(identical(other.relatedId, _this.relatedId) || other.relatedId == _this.relatedId)&&(identical(other.geoLongitude, _this.geoLongitude) || other.geoLongitude == _this.geoLongitude)&&(identical(other.geoLatitude, _this.geoLatitude) || other.geoLatitude == _this.geoLatitude)&&(identical(other.locationName, _this.locationName) || other.locationName == _this.locationName)&&(identical(other.merchant, _this.merchant) || other.merchant == _this.merchant)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.exchangeRate, _this.exchangeRate) || other.exchangeRate == _this.exchangeRate)&&(identical(other.referenceId, _this.referenceId) || other.referenceId == _this.referenceId)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&const DeepCollectionEquality().equals(other.splitLines, _this.splitLines)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TransactionOut;
  return Object.hashAll([runtimeType,_this.id,_this.type,_this.accountId,_this.destAccountId,_this.categoryId,_this.amount,_this.destAmount,_this.transactionTime,_this.timezoneUtcOffset,_this.comment,_this.hideAmount,_this.scheduledCreated,_this.relatedId,_this.geoLongitude,_this.geoLatitude,_this.locationName,_this.merchant,_this.status,_this.exchangeRate,_this.referenceId,const DeepCollectionEquality().hash(_this.tags),const DeepCollectionEquality().hash(_this.splitLines),_this.createdAt,_this.updatedAt]);
}

@override
String toString() {
  final _this = this as TransactionOut;
  return 'TransactionOut(id: ${_this.id}, type: ${_this.type}, accountId: ${_this.accountId}, destAccountId: ${_this.destAccountId}, categoryId: ${_this.categoryId}, amount: ${_this.amount}, destAmount: ${_this.destAmount}, transactionTime: ${_this.transactionTime}, timezoneUtcOffset: ${_this.timezoneUtcOffset}, comment: ${_this.comment}, hideAmount: ${_this.hideAmount}, scheduledCreated: ${_this.scheduledCreated}, relatedId: ${_this.relatedId}, geoLongitude: ${_this.geoLongitude}, geoLatitude: ${_this.geoLatitude}, locationName: ${_this.locationName}, merchant: ${_this.merchant}, status: ${_this.status}, exchangeRate: ${_this.exchangeRate}, referenceId: ${_this.referenceId}, tags: ${_this.tags}, splitLines: ${_this.splitLines}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $TransactionOutCopyWith<$Res>  {
  factory $TransactionOutCopyWith(TransactionOut value, $Res Function(TransactionOut) _then) = _$TransactionOutCopyWithImpl;
@useResult
$Res call({
 String id, TransactionType type,@JsonKey(name: 'accountId') String accountId,@JsonKey(name: 'destAccountId') String? destAccountId,@JsonKey(name: 'categoryId') String? categoryId, String amount,@JsonKey(name: 'destAmount') String destAmount,@JsonKey(name: 'transactionTime') String transactionTime,@JsonKey(name: 'timezoneUtcOffset') int timezoneUtcOffset, String comment,@JsonKey(name: 'hideAmount') bool hideAmount,@JsonKey(name: 'scheduledCreated') bool scheduledCreated,@JsonKey(name: 'relatedId') String? relatedId,@JsonKey(name: 'geoLongitude') double? geoLongitude,@JsonKey(name: 'geoLatitude') double? geoLatitude,@JsonKey(name: 'locationName') String? locationName, String merchant, TransactionStatus status,@JsonKey(name: 'exchangeRate') String exchangeRate,@JsonKey(name: 'referenceId') String? referenceId, List<TagOut> tags,@JsonKey(name: 'splitLines') List<TransactionSplitLine> splitLines,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class _$TransactionOutCopyWithImpl<$Res>
    implements $TransactionOutCopyWith<$Res> {
  _$TransactionOutCopyWithImpl(this._self, this._then);

  final TransactionOut _self;
  final $Res Function(TransactionOut) _then;

/// Create a copy of TransactionOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? accountId = null,Object? destAccountId = freezed,Object? categoryId = freezed,Object? amount = null,Object? destAmount = null,Object? transactionTime = null,Object? timezoneUtcOffset = null,Object? comment = null,Object? hideAmount = null,Object? scheduledCreated = null,Object? relatedId = freezed,Object? geoLongitude = freezed,Object? geoLatitude = freezed,Object? locationName = freezed,Object? merchant = null,Object? status = null,Object? exchangeRate = null,Object? referenceId = freezed,Object? tags = null,Object? splitLines = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(TransactionOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,destAccountId: freezed == destAccountId ? _self.destAccountId : destAccountId // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,destAmount: null == destAmount ? _self.destAmount : destAmount // ignore: cast_nullable_to_non_nullable
as String,transactionTime: null == transactionTime ? _self.transactionTime : transactionTime // ignore: cast_nullable_to_non_nullable
as String,timezoneUtcOffset: null == timezoneUtcOffset ? _self.timezoneUtcOffset : timezoneUtcOffset // ignore: cast_nullable_to_non_nullable
as int,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,hideAmount: null == hideAmount ? _self.hideAmount : hideAmount // ignore: cast_nullable_to_non_nullable
as bool,scheduledCreated: null == scheduledCreated ? _self.scheduledCreated : scheduledCreated // ignore: cast_nullable_to_non_nullable
as bool,relatedId: freezed == relatedId ? _self.relatedId : relatedId // ignore: cast_nullable_to_non_nullable
as String?,geoLongitude: freezed == geoLongitude ? _self.geoLongitude : geoLongitude // ignore: cast_nullable_to_non_nullable
as double?,geoLatitude: freezed == geoLatitude ? _self.geoLatitude : geoLatitude // ignore: cast_nullable_to_non_nullable
as double?,locationName: freezed == locationName ? _self.locationName : locationName // ignore: cast_nullable_to_non_nullable
as String?,merchant: null == merchant ? _self.merchant : merchant // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TransactionStatus,exchangeRate: null == exchangeRate ? _self.exchangeRate : exchangeRate // ignore: cast_nullable_to_non_nullable
as String,referenceId: freezed == referenceId ? _self.referenceId : referenceId // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagOut>,splitLines: null == splitLines ? _self.splitLines : splitLines // ignore: cast_nullable_to_non_nullable
as List<TransactionSplitLine>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionOut].
extension TransactionOutPatterns on TransactionOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionOut value)  $default,){
final _that = this;
switch (_that) {
case _TransactionOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionOut value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  TransactionType type, @JsonKey(name: 'accountId')  String accountId, @JsonKey(name: 'destAccountId')  String? destAccountId, @JsonKey(name: 'categoryId')  String? categoryId,  String amount, @JsonKey(name: 'destAmount')  String destAmount, @JsonKey(name: 'transactionTime')  String transactionTime, @JsonKey(name: 'timezoneUtcOffset')  int timezoneUtcOffset,  String comment, @JsonKey(name: 'hideAmount')  bool hideAmount, @JsonKey(name: 'scheduledCreated')  bool scheduledCreated, @JsonKey(name: 'relatedId')  String? relatedId, @JsonKey(name: 'geoLongitude')  double? geoLongitude, @JsonKey(name: 'geoLatitude')  double? geoLatitude, @JsonKey(name: 'locationName')  String? locationName,  String merchant,  TransactionStatus status, @JsonKey(name: 'exchangeRate')  String exchangeRate, @JsonKey(name: 'referenceId')  String? referenceId,  List<TagOut> tags, @JsonKey(name: 'splitLines')  List<TransactionSplitLine> splitLines, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionOut() when $default != null:
return $default(_that.id,_that.type,_that.accountId,_that.destAccountId,_that.categoryId,_that.amount,_that.destAmount,_that.transactionTime,_that.timezoneUtcOffset,_that.comment,_that.hideAmount,_that.scheduledCreated,_that.relatedId,_that.geoLongitude,_that.geoLatitude,_that.locationName,_that.merchant,_that.status,_that.exchangeRate,_that.referenceId,_that.tags,_that.splitLines,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  TransactionType type, @JsonKey(name: 'accountId')  String accountId, @JsonKey(name: 'destAccountId')  String? destAccountId, @JsonKey(name: 'categoryId')  String? categoryId,  String amount, @JsonKey(name: 'destAmount')  String destAmount, @JsonKey(name: 'transactionTime')  String transactionTime, @JsonKey(name: 'timezoneUtcOffset')  int timezoneUtcOffset,  String comment, @JsonKey(name: 'hideAmount')  bool hideAmount, @JsonKey(name: 'scheduledCreated')  bool scheduledCreated, @JsonKey(name: 'relatedId')  String? relatedId, @JsonKey(name: 'geoLongitude')  double? geoLongitude, @JsonKey(name: 'geoLatitude')  double? geoLatitude, @JsonKey(name: 'locationName')  String? locationName,  String merchant,  TransactionStatus status, @JsonKey(name: 'exchangeRate')  String exchangeRate, @JsonKey(name: 'referenceId')  String? referenceId,  List<TagOut> tags, @JsonKey(name: 'splitLines')  List<TransactionSplitLine> splitLines, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _TransactionOut():
return $default(_that.id,_that.type,_that.accountId,_that.destAccountId,_that.categoryId,_that.amount,_that.destAmount,_that.transactionTime,_that.timezoneUtcOffset,_that.comment,_that.hideAmount,_that.scheduledCreated,_that.relatedId,_that.geoLongitude,_that.geoLatitude,_that.locationName,_that.merchant,_that.status,_that.exchangeRate,_that.referenceId,_that.tags,_that.splitLines,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  TransactionType type, @JsonKey(name: 'accountId')  String accountId, @JsonKey(name: 'destAccountId')  String? destAccountId, @JsonKey(name: 'categoryId')  String? categoryId,  String amount, @JsonKey(name: 'destAmount')  String destAmount, @JsonKey(name: 'transactionTime')  String transactionTime, @JsonKey(name: 'timezoneUtcOffset')  int timezoneUtcOffset,  String comment, @JsonKey(name: 'hideAmount')  bool hideAmount, @JsonKey(name: 'scheduledCreated')  bool scheduledCreated, @JsonKey(name: 'relatedId')  String? relatedId, @JsonKey(name: 'geoLongitude')  double? geoLongitude, @JsonKey(name: 'geoLatitude')  double? geoLatitude, @JsonKey(name: 'locationName')  String? locationName,  String merchant,  TransactionStatus status, @JsonKey(name: 'exchangeRate')  String exchangeRate, @JsonKey(name: 'referenceId')  String? referenceId,  List<TagOut> tags, @JsonKey(name: 'splitLines')  List<TransactionSplitLine> splitLines, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _TransactionOut() when $default != null:
return $default(_that.id,_that.type,_that.accountId,_that.destAccountId,_that.categoryId,_that.amount,_that.destAmount,_that.transactionTime,_that.timezoneUtcOffset,_that.comment,_that.hideAmount,_that.scheduledCreated,_that.relatedId,_that.geoLongitude,_that.geoLatitude,_that.locationName,_that.merchant,_that.status,_that.exchangeRate,_that.referenceId,_that.tags,_that.splitLines,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TransactionOut implements TransactionOut {
  const _TransactionOut({required this.id, required this.type, @JsonKey(name: 'accountId') required this.accountId, @JsonKey(name: 'destAccountId') this.destAccountId, @JsonKey(name: 'categoryId') this.categoryId, required this.amount, @JsonKey(name: 'destAmount') this.destAmount = '0', @JsonKey(name: 'transactionTime') this.transactionTime = '0', @JsonKey(name: 'timezoneUtcOffset') this.timezoneUtcOffset = 0, this.comment = '', @JsonKey(name: 'hideAmount') this.hideAmount = false, @JsonKey(name: 'scheduledCreated') this.scheduledCreated = false, @JsonKey(name: 'relatedId') this.relatedId, @JsonKey(name: 'geoLongitude') this.geoLongitude, @JsonKey(name: 'geoLatitude') this.geoLatitude, @JsonKey(name: 'locationName') this.locationName, this.merchant = '', this.status = TransactionStatus.cleared, @JsonKey(name: 'exchangeRate') this.exchangeRate = '1', @JsonKey(name: 'referenceId') this.referenceId,  List<TagOut> tags = const <TagOut>[], @JsonKey(name: 'splitLines')  List<TransactionSplitLine> splitLines = const <TransactionSplitLine>[], @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt}): _tags = tags,_splitLines = splitLines;
  factory _TransactionOut.fromJson(Map<String, dynamic> json) => _$TransactionOutFromJson(json);

@override final  String id;
@override final  TransactionType type;
@override@JsonKey(name: 'accountId') final  String accountId;
@override@JsonKey(name: 'destAccountId') final  String? destAccountId;
@override@JsonKey(name: 'categoryId') final  String? categoryId;
@override final  String amount;
@override@JsonKey(name: 'destAmount') final  String destAmount;
@override@JsonKey(name: 'transactionTime') final  String transactionTime;
@override@JsonKey(name: 'timezoneUtcOffset') final  int timezoneUtcOffset;
@override@JsonKey() final  String comment;
@override@JsonKey(name: 'hideAmount') final  bool hideAmount;
@override@JsonKey(name: 'scheduledCreated') final  bool scheduledCreated;
@override@JsonKey(name: 'relatedId') final  String? relatedId;
@override@JsonKey(name: 'geoLongitude') final  double? geoLongitude;
@override@JsonKey(name: 'geoLatitude') final  double? geoLatitude;
@override@JsonKey(name: 'locationName') final  String? locationName;
@override@JsonKey() final  String merchant;
@override@JsonKey() final  TransactionStatus status;
@override@JsonKey(name: 'exchangeRate') final  String exchangeRate;
@override@JsonKey(name: 'referenceId') final  String? referenceId;
 final  List<TagOut> _tags;
@override@JsonKey() List<TagOut> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

 final  List<TransactionSplitLine> _splitLines;
@override@JsonKey(name: 'splitLines') List<TransactionSplitLine> get splitLines {
  if (_splitLines is EqualUnmodifiableListView) return _splitLines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_splitLines);
}

@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;

/// Create a copy of TransactionOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionOutCopyWith<_TransactionOut> get copyWith => __$TransactionOutCopyWithImpl<_TransactionOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TransactionOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionOut&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.destAccountId, destAccountId) || other.destAccountId == destAccountId)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.destAmount, destAmount) || other.destAmount == destAmount)&&(identical(other.transactionTime, transactionTime) || other.transactionTime == transactionTime)&&(identical(other.timezoneUtcOffset, timezoneUtcOffset) || other.timezoneUtcOffset == timezoneUtcOffset)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.hideAmount, hideAmount) || other.hideAmount == hideAmount)&&(identical(other.scheduledCreated, scheduledCreated) || other.scheduledCreated == scheduledCreated)&&(identical(other.relatedId, relatedId) || other.relatedId == relatedId)&&(identical(other.geoLongitude, geoLongitude) || other.geoLongitude == geoLongitude)&&(identical(other.geoLatitude, geoLatitude) || other.geoLatitude == geoLatitude)&&(identical(other.locationName, locationName) || other.locationName == locationName)&&(identical(other.merchant, merchant) || other.merchant == merchant)&&(identical(other.status, status) || other.status == status)&&(identical(other.exchangeRate, exchangeRate) || other.exchangeRate == exchangeRate)&&(identical(other.referenceId, referenceId) || other.referenceId == referenceId)&&const DeepCollectionEquality().equals(other.tags, _tags)&&const DeepCollectionEquality().equals(other.splitLines, _splitLines)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,type,accountId,destAccountId,categoryId,amount,destAmount,transactionTime,timezoneUtcOffset,comment,hideAmount,scheduledCreated,relatedId,geoLongitude,geoLatitude,locationName,merchant,status,exchangeRate,referenceId,const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_splitLines),createdAt,updatedAt]);
}

@override
String toString() {
    return 'TransactionOut(id: $id, type: $type, accountId: $accountId, destAccountId: $destAccountId, categoryId: $categoryId, amount: $amount, destAmount: $destAmount, transactionTime: $transactionTime, timezoneUtcOffset: $timezoneUtcOffset, comment: $comment, hideAmount: $hideAmount, scheduledCreated: $scheduledCreated, relatedId: $relatedId, geoLongitude: $geoLongitude, geoLatitude: $geoLatitude, locationName: $locationName, merchant: $merchant, status: $status, exchangeRate: $exchangeRate, referenceId: $referenceId, tags: $tags, splitLines: $splitLines, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$TransactionOutCopyWith<$Res> implements $TransactionOutCopyWith<$Res> {
  factory _$TransactionOutCopyWith(_TransactionOut value, $Res Function(_TransactionOut) _then) = __$TransactionOutCopyWithImpl;
@override @useResult
$Res call({
 String id, TransactionType type,@JsonKey(name: 'accountId') String accountId,@JsonKey(name: 'destAccountId') String? destAccountId,@JsonKey(name: 'categoryId') String? categoryId, String amount,@JsonKey(name: 'destAmount') String destAmount,@JsonKey(name: 'transactionTime') String transactionTime,@JsonKey(name: 'timezoneUtcOffset') int timezoneUtcOffset, String comment,@JsonKey(name: 'hideAmount') bool hideAmount,@JsonKey(name: 'scheduledCreated') bool scheduledCreated,@JsonKey(name: 'relatedId') String? relatedId,@JsonKey(name: 'geoLongitude') double? geoLongitude,@JsonKey(name: 'geoLatitude') double? geoLatitude,@JsonKey(name: 'locationName') String? locationName, String merchant, TransactionStatus status,@JsonKey(name: 'exchangeRate') String exchangeRate,@JsonKey(name: 'referenceId') String? referenceId, List<TagOut> tags,@JsonKey(name: 'splitLines') List<TransactionSplitLine> splitLines,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class __$TransactionOutCopyWithImpl<$Res>
    implements _$TransactionOutCopyWith<$Res> {
  __$TransactionOutCopyWithImpl(this._self, this._then);

  final _TransactionOut _self;
  final $Res Function(_TransactionOut) _then;

/// Create a copy of TransactionOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? accountId = null,Object? destAccountId = freezed,Object? categoryId = freezed,Object? amount = null,Object? destAmount = null,Object? transactionTime = null,Object? timezoneUtcOffset = null,Object? comment = null,Object? hideAmount = null,Object? scheduledCreated = null,Object? relatedId = freezed,Object? geoLongitude = freezed,Object? geoLatitude = freezed,Object? locationName = freezed,Object? merchant = null,Object? status = null,Object? exchangeRate = null,Object? referenceId = freezed,Object? tags = null,Object? splitLines = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_TransactionOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,destAccountId: freezed == destAccountId ? _self.destAccountId : destAccountId // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,destAmount: null == destAmount ? _self.destAmount : destAmount // ignore: cast_nullable_to_non_nullable
as String,transactionTime: null == transactionTime ? _self.transactionTime : transactionTime // ignore: cast_nullable_to_non_nullable
as String,timezoneUtcOffset: null == timezoneUtcOffset ? _self.timezoneUtcOffset : timezoneUtcOffset // ignore: cast_nullable_to_non_nullable
as int,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,hideAmount: null == hideAmount ? _self.hideAmount : hideAmount // ignore: cast_nullable_to_non_nullable
as bool,scheduledCreated: null == scheduledCreated ? _self.scheduledCreated : scheduledCreated // ignore: cast_nullable_to_non_nullable
as bool,relatedId: freezed == relatedId ? _self.relatedId : relatedId // ignore: cast_nullable_to_non_nullable
as String?,geoLongitude: freezed == geoLongitude ? _self.geoLongitude : geoLongitude // ignore: cast_nullable_to_non_nullable
as double?,geoLatitude: freezed == geoLatitude ? _self.geoLatitude : geoLatitude // ignore: cast_nullable_to_non_nullable
as double?,locationName: freezed == locationName ? _self.locationName : locationName // ignore: cast_nullable_to_non_nullable
as String?,merchant: null == merchant ? _self.merchant : merchant // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TransactionStatus,exchangeRate: null == exchangeRate ? _self.exchangeRate : exchangeRate // ignore: cast_nullable_to_non_nullable
as String,referenceId: freezed == referenceId ? _self.referenceId : referenceId // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagOut>,splitLines: null == splitLines ? _self._splitLines : splitLines // ignore: cast_nullable_to_non_nullable
as List<TransactionSplitLine>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$CalendarOut {

 Map<String, List<TransactionOut>> get days;
/// Create a copy of CalendarOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarOutCopyWith<CalendarOut> get copyWith => _$CalendarOutCopyWithImpl<CalendarOut>(this as CalendarOut, _$identity);

  /// Serializes this CalendarOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CalendarOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarOut&&const DeepCollectionEquality().equals(other.days, _this.days));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CalendarOut;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.days));
}

@override
String toString() {
  final _this = this as CalendarOut;
  return 'CalendarOut(days: ${_this.days})';
}


}

/// @nodoc
abstract mixin class $CalendarOutCopyWith<$Res>  {
  factory $CalendarOutCopyWith(CalendarOut value, $Res Function(CalendarOut) _then) = _$CalendarOutCopyWithImpl;
@useResult
$Res call({
 Map<String, List<TransactionOut>> days
});




}
/// @nodoc
class _$CalendarOutCopyWithImpl<$Res>
    implements $CalendarOutCopyWith<$Res> {
  _$CalendarOutCopyWithImpl(this._self, this._then);

  final CalendarOut _self;
  final $Res Function(CalendarOut) _then;

/// Create a copy of CalendarOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? days = null,}) {
  return _then(CalendarOut(
days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as Map<String, List<TransactionOut>>,
  ));
}

}


/// Adds pattern-matching-related methods to [CalendarOut].
extension CalendarOutPatterns on CalendarOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalendarOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalendarOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalendarOut value)  $default,){
final _that = this;
switch (_that) {
case _CalendarOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalendarOut value)?  $default,){
final _that = this;
switch (_that) {
case _CalendarOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, List<TransactionOut>> days)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalendarOut() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, List<TransactionOut>> days)  $default,) {final _that = this;
switch (_that) {
case _CalendarOut():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, List<TransactionOut>> days)?  $default,) {final _that = this;
switch (_that) {
case _CalendarOut() when $default != null:
return $default(_that.days);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CalendarOut implements CalendarOut {
  const _CalendarOut({ Map<String, List<TransactionOut>> days = const <String, List<TransactionOut>>{}}): _days = days;
  factory _CalendarOut.fromJson(Map<String, dynamic> json) => _$CalendarOutFromJson(json);

 final  Map<String, List<TransactionOut>> _days;
@override@JsonKey() Map<String, List<TransactionOut>> get days {
  if (_days is EqualUnmodifiableMapView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_days);
}


/// Create a copy of CalendarOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalendarOutCopyWith<_CalendarOut> get copyWith => __$CalendarOutCopyWithImpl<_CalendarOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CalendarOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalendarOut&&const DeepCollectionEquality().equals(other.days, _days));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_days));
}

@override
String toString() {
    return 'CalendarOut(days: $days)';
}


}

/// @nodoc
abstract mixin class _$CalendarOutCopyWith<$Res> implements $CalendarOutCopyWith<$Res> {
  factory _$CalendarOutCopyWith(_CalendarOut value, $Res Function(_CalendarOut) _then) = __$CalendarOutCopyWithImpl;
@override @useResult
$Res call({
 Map<String, List<TransactionOut>> days
});




}
/// @nodoc
class __$CalendarOutCopyWithImpl<$Res>
    implements _$CalendarOutCopyWith<$Res> {
  __$CalendarOutCopyWithImpl(this._self, this._then);

  final _CalendarOut _self;
  final $Res Function(_CalendarOut) _then;

/// Create a copy of CalendarOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? days = null,}) {
  return _then(_CalendarOut(
days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as Map<String, List<TransactionOut>>,
  ));
}


}


/// @nodoc
mixin _$TransactionMapPoint {

 String get id;@JsonKey(name: 'transactionTime') String get transactionTime; String get amount; String get comment;@JsonKey(name: 'geoLongitude') double get geoLongitude;@JsonKey(name: 'geoLatitude') double get geoLatitude;@JsonKey(name: 'locationName') String get locationName; TransactionType get type;@JsonKey(name: 'category_name') String get categoryName;
/// Create a copy of TransactionMapPoint
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionMapPointCopyWith<TransactionMapPoint> get copyWith => _$TransactionMapPointCopyWithImpl<TransactionMapPoint>(this as TransactionMapPoint, _$identity);

  /// Serializes this TransactionMapPoint to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TransactionMapPoint;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionMapPoint&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.transactionTime, _this.transactionTime) || other.transactionTime == _this.transactionTime)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.comment, _this.comment) || other.comment == _this.comment)&&(identical(other.geoLongitude, _this.geoLongitude) || other.geoLongitude == _this.geoLongitude)&&(identical(other.geoLatitude, _this.geoLatitude) || other.geoLatitude == _this.geoLatitude)&&(identical(other.locationName, _this.locationName) || other.locationName == _this.locationName)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.categoryName, _this.categoryName) || other.categoryName == _this.categoryName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TransactionMapPoint;
  return Object.hash(runtimeType,_this.id,_this.transactionTime,_this.amount,_this.comment,_this.geoLongitude,_this.geoLatitude,_this.locationName,_this.type,_this.categoryName);
}

@override
String toString() {
  final _this = this as TransactionMapPoint;
  return 'TransactionMapPoint(id: ${_this.id}, transactionTime: ${_this.transactionTime}, amount: ${_this.amount}, comment: ${_this.comment}, geoLongitude: ${_this.geoLongitude}, geoLatitude: ${_this.geoLatitude}, locationName: ${_this.locationName}, type: ${_this.type}, categoryName: ${_this.categoryName})';
}


}

/// @nodoc
abstract mixin class $TransactionMapPointCopyWith<$Res>  {
  factory $TransactionMapPointCopyWith(TransactionMapPoint value, $Res Function(TransactionMapPoint) _then) = _$TransactionMapPointCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'transactionTime') String transactionTime, String amount, String comment,@JsonKey(name: 'geoLongitude') double geoLongitude,@JsonKey(name: 'geoLatitude') double geoLatitude,@JsonKey(name: 'locationName') String locationName, TransactionType type,@JsonKey(name: 'category_name') String categoryName
});




}
/// @nodoc
class _$TransactionMapPointCopyWithImpl<$Res>
    implements $TransactionMapPointCopyWith<$Res> {
  _$TransactionMapPointCopyWithImpl(this._self, this._then);

  final TransactionMapPoint _self;
  final $Res Function(TransactionMapPoint) _then;

/// Create a copy of TransactionMapPoint
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? transactionTime = null,Object? amount = null,Object? comment = null,Object? geoLongitude = null,Object? geoLatitude = null,Object? locationName = null,Object? type = null,Object? categoryName = null,}) {
  return _then(TransactionMapPoint(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,transactionTime: null == transactionTime ? _self.transactionTime : transactionTime // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,geoLongitude: null == geoLongitude ? _self.geoLongitude : geoLongitude // ignore: cast_nullable_to_non_nullable
as double,geoLatitude: null == geoLatitude ? _self.geoLatitude : geoLatitude // ignore: cast_nullable_to_non_nullable
as double,locationName: null == locationName ? _self.locationName : locationName // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,categoryName: null == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionMapPoint].
extension TransactionMapPointPatterns on TransactionMapPoint {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionMapPoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionMapPoint() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionMapPoint value)  $default,){
final _that = this;
switch (_that) {
case _TransactionMapPoint():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionMapPoint value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionMapPoint() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'transactionTime')  String transactionTime,  String amount,  String comment, @JsonKey(name: 'geoLongitude')  double geoLongitude, @JsonKey(name: 'geoLatitude')  double geoLatitude, @JsonKey(name: 'locationName')  String locationName,  TransactionType type, @JsonKey(name: 'category_name')  String categoryName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionMapPoint() when $default != null:
return $default(_that.id,_that.transactionTime,_that.amount,_that.comment,_that.geoLongitude,_that.geoLatitude,_that.locationName,_that.type,_that.categoryName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'transactionTime')  String transactionTime,  String amount,  String comment, @JsonKey(name: 'geoLongitude')  double geoLongitude, @JsonKey(name: 'geoLatitude')  double geoLatitude, @JsonKey(name: 'locationName')  String locationName,  TransactionType type, @JsonKey(name: 'category_name')  String categoryName)  $default,) {final _that = this;
switch (_that) {
case _TransactionMapPoint():
return $default(_that.id,_that.transactionTime,_that.amount,_that.comment,_that.geoLongitude,_that.geoLatitude,_that.locationName,_that.type,_that.categoryName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'transactionTime')  String transactionTime,  String amount,  String comment, @JsonKey(name: 'geoLongitude')  double geoLongitude, @JsonKey(name: 'geoLatitude')  double geoLatitude, @JsonKey(name: 'locationName')  String locationName,  TransactionType type, @JsonKey(name: 'category_name')  String categoryName)?  $default,) {final _that = this;
switch (_that) {
case _TransactionMapPoint() when $default != null:
return $default(_that.id,_that.transactionTime,_that.amount,_that.comment,_that.geoLongitude,_that.geoLatitude,_that.locationName,_that.type,_that.categoryName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TransactionMapPoint implements TransactionMapPoint {
  const _TransactionMapPoint({required this.id, @JsonKey(name: 'transactionTime') this.transactionTime = '0', this.amount = '0', this.comment = '', @JsonKey(name: 'geoLongitude') this.geoLongitude = 0.0, @JsonKey(name: 'geoLatitude') this.geoLatitude = 0.0, @JsonKey(name: 'locationName') this.locationName = '', this.type = TransactionType.expense, @JsonKey(name: 'category_name') this.categoryName = ''});
  factory _TransactionMapPoint.fromJson(Map<String, dynamic> json) => _$TransactionMapPointFromJson(json);

@override final  String id;
@override@JsonKey(name: 'transactionTime') final  String transactionTime;
@override@JsonKey() final  String amount;
@override@JsonKey() final  String comment;
@override@JsonKey(name: 'geoLongitude') final  double geoLongitude;
@override@JsonKey(name: 'geoLatitude') final  double geoLatitude;
@override@JsonKey(name: 'locationName') final  String locationName;
@override@JsonKey() final  TransactionType type;
@override@JsonKey(name: 'category_name') final  String categoryName;

/// Create a copy of TransactionMapPoint
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionMapPointCopyWith<_TransactionMapPoint> get copyWith => __$TransactionMapPointCopyWithImpl<_TransactionMapPoint>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TransactionMapPointToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionMapPoint&&(identical(other.id, id) || other.id == id)&&(identical(other.transactionTime, transactionTime) || other.transactionTime == transactionTime)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.geoLongitude, geoLongitude) || other.geoLongitude == geoLongitude)&&(identical(other.geoLatitude, geoLatitude) || other.geoLatitude == geoLatitude)&&(identical(other.locationName, locationName) || other.locationName == locationName)&&(identical(other.type, type) || other.type == type)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,transactionTime,amount,comment,geoLongitude,geoLatitude,locationName,type,categoryName);
}

@override
String toString() {
    return 'TransactionMapPoint(id: $id, transactionTime: $transactionTime, amount: $amount, comment: $comment, geoLongitude: $geoLongitude, geoLatitude: $geoLatitude, locationName: $locationName, type: $type, categoryName: $categoryName)';
}


}

/// @nodoc
abstract mixin class _$TransactionMapPointCopyWith<$Res> implements $TransactionMapPointCopyWith<$Res> {
  factory _$TransactionMapPointCopyWith(_TransactionMapPoint value, $Res Function(_TransactionMapPoint) _then) = __$TransactionMapPointCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'transactionTime') String transactionTime, String amount, String comment,@JsonKey(name: 'geoLongitude') double geoLongitude,@JsonKey(name: 'geoLatitude') double geoLatitude,@JsonKey(name: 'locationName') String locationName, TransactionType type,@JsonKey(name: 'category_name') String categoryName
});




}
/// @nodoc
class __$TransactionMapPointCopyWithImpl<$Res>
    implements _$TransactionMapPointCopyWith<$Res> {
  __$TransactionMapPointCopyWithImpl(this._self, this._then);

  final _TransactionMapPoint _self;
  final $Res Function(_TransactionMapPoint) _then;

/// Create a copy of TransactionMapPoint
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? transactionTime = null,Object? amount = null,Object? comment = null,Object? geoLongitude = null,Object? geoLatitude = null,Object? locationName = null,Object? type = null,Object? categoryName = null,}) {
  return _then(_TransactionMapPoint(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,transactionTime: null == transactionTime ? _self.transactionTime : transactionTime // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,geoLongitude: null == geoLongitude ? _self.geoLongitude : geoLongitude // ignore: cast_nullable_to_non_nullable
as double,geoLatitude: null == geoLatitude ? _self.geoLatitude : geoLatitude // ignore: cast_nullable_to_non_nullable
as double,locationName: null == locationName ? _self.locationName : locationName // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,categoryName: null == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$DuplicateCheckOut {

@JsonKey(name: 'isDuplicate') bool get isDuplicate;@JsonKey(name: 'existingTransactionId') String? get existingTransactionId;
/// Create a copy of DuplicateCheckOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DuplicateCheckOutCopyWith<DuplicateCheckOut> get copyWith => _$DuplicateCheckOutCopyWithImpl<DuplicateCheckOut>(this as DuplicateCheckOut, _$identity);

  /// Serializes this DuplicateCheckOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DuplicateCheckOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DuplicateCheckOut&&(identical(other.isDuplicate, _this.isDuplicate) || other.isDuplicate == _this.isDuplicate)&&(identical(other.existingTransactionId, _this.existingTransactionId) || other.existingTransactionId == _this.existingTransactionId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DuplicateCheckOut;
  return Object.hash(runtimeType,_this.isDuplicate,_this.existingTransactionId);
}

@override
String toString() {
  final _this = this as DuplicateCheckOut;
  return 'DuplicateCheckOut(isDuplicate: ${_this.isDuplicate}, existingTransactionId: ${_this.existingTransactionId})';
}


}

/// @nodoc
abstract mixin class $DuplicateCheckOutCopyWith<$Res>  {
  factory $DuplicateCheckOutCopyWith(DuplicateCheckOut value, $Res Function(DuplicateCheckOut) _then) = _$DuplicateCheckOutCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'isDuplicate') bool isDuplicate,@JsonKey(name: 'existingTransactionId') String? existingTransactionId
});




}
/// @nodoc
class _$DuplicateCheckOutCopyWithImpl<$Res>
    implements $DuplicateCheckOutCopyWith<$Res> {
  _$DuplicateCheckOutCopyWithImpl(this._self, this._then);

  final DuplicateCheckOut _self;
  final $Res Function(DuplicateCheckOut) _then;

/// Create a copy of DuplicateCheckOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isDuplicate = null,Object? existingTransactionId = freezed,}) {
  return _then(DuplicateCheckOut(
isDuplicate: null == isDuplicate ? _self.isDuplicate : isDuplicate // ignore: cast_nullable_to_non_nullable
as bool,existingTransactionId: freezed == existingTransactionId ? _self.existingTransactionId : existingTransactionId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DuplicateCheckOut].
extension DuplicateCheckOutPatterns on DuplicateCheckOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DuplicateCheckOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DuplicateCheckOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DuplicateCheckOut value)  $default,){
final _that = this;
switch (_that) {
case _DuplicateCheckOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DuplicateCheckOut value)?  $default,){
final _that = this;
switch (_that) {
case _DuplicateCheckOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'isDuplicate')  bool isDuplicate, @JsonKey(name: 'existingTransactionId')  String? existingTransactionId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DuplicateCheckOut() when $default != null:
return $default(_that.isDuplicate,_that.existingTransactionId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'isDuplicate')  bool isDuplicate, @JsonKey(name: 'existingTransactionId')  String? existingTransactionId)  $default,) {final _that = this;
switch (_that) {
case _DuplicateCheckOut():
return $default(_that.isDuplicate,_that.existingTransactionId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'isDuplicate')  bool isDuplicate, @JsonKey(name: 'existingTransactionId')  String? existingTransactionId)?  $default,) {final _that = this;
switch (_that) {
case _DuplicateCheckOut() when $default != null:
return $default(_that.isDuplicate,_that.existingTransactionId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DuplicateCheckOut implements DuplicateCheckOut {
  const _DuplicateCheckOut({@JsonKey(name: 'isDuplicate') this.isDuplicate = false, @JsonKey(name: 'existingTransactionId') this.existingTransactionId});
  factory _DuplicateCheckOut.fromJson(Map<String, dynamic> json) => _$DuplicateCheckOutFromJson(json);

@override@JsonKey(name: 'isDuplicate') final  bool isDuplicate;
@override@JsonKey(name: 'existingTransactionId') final  String? existingTransactionId;

/// Create a copy of DuplicateCheckOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DuplicateCheckOutCopyWith<_DuplicateCheckOut> get copyWith => __$DuplicateCheckOutCopyWithImpl<_DuplicateCheckOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DuplicateCheckOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DuplicateCheckOut&&(identical(other.isDuplicate, isDuplicate) || other.isDuplicate == isDuplicate)&&(identical(other.existingTransactionId, existingTransactionId) || other.existingTransactionId == existingTransactionId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,isDuplicate,existingTransactionId);
}

@override
String toString() {
    return 'DuplicateCheckOut(isDuplicate: $isDuplicate, existingTransactionId: $existingTransactionId)';
}


}

/// @nodoc
abstract mixin class _$DuplicateCheckOutCopyWith<$Res> implements $DuplicateCheckOutCopyWith<$Res> {
  factory _$DuplicateCheckOutCopyWith(_DuplicateCheckOut value, $Res Function(_DuplicateCheckOut) _then) = __$DuplicateCheckOutCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'isDuplicate') bool isDuplicate,@JsonKey(name: 'existingTransactionId') String? existingTransactionId
});




}
/// @nodoc
class __$DuplicateCheckOutCopyWithImpl<$Res>
    implements _$DuplicateCheckOutCopyWith<$Res> {
  __$DuplicateCheckOutCopyWithImpl(this._self, this._then);

  final _DuplicateCheckOut _self;
  final $Res Function(_DuplicateCheckOut) _then;

/// Create a copy of DuplicateCheckOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isDuplicate = null,Object? existingTransactionId = freezed,}) {
  return _then(_DuplicateCheckOut(
isDuplicate: null == isDuplicate ? _self.isDuplicate : isDuplicate // ignore: cast_nullable_to_non_nullable
as bool,existingTransactionId: freezed == existingTransactionId ? _self.existingTransactionId : existingTransactionId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SetLocationRequest {

@JsonKey(name: 'geoLongitude') double get geoLongitude;@JsonKey(name: 'geoLatitude') double get geoLatitude;@JsonKey(name: 'locationName') String get locationName;
/// Create a copy of SetLocationRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SetLocationRequestCopyWith<SetLocationRequest> get copyWith => _$SetLocationRequestCopyWithImpl<SetLocationRequest>(this as SetLocationRequest, _$identity);

  /// Serializes this SetLocationRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SetLocationRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SetLocationRequest&&(identical(other.geoLongitude, _this.geoLongitude) || other.geoLongitude == _this.geoLongitude)&&(identical(other.geoLatitude, _this.geoLatitude) || other.geoLatitude == _this.geoLatitude)&&(identical(other.locationName, _this.locationName) || other.locationName == _this.locationName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SetLocationRequest;
  return Object.hash(runtimeType,_this.geoLongitude,_this.geoLatitude,_this.locationName);
}

@override
String toString() {
  final _this = this as SetLocationRequest;
  return 'SetLocationRequest(geoLongitude: ${_this.geoLongitude}, geoLatitude: ${_this.geoLatitude}, locationName: ${_this.locationName})';
}


}

/// @nodoc
abstract mixin class $SetLocationRequestCopyWith<$Res>  {
  factory $SetLocationRequestCopyWith(SetLocationRequest value, $Res Function(SetLocationRequest) _then) = _$SetLocationRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'geoLongitude') double geoLongitude,@JsonKey(name: 'geoLatitude') double geoLatitude,@JsonKey(name: 'locationName') String locationName
});




}
/// @nodoc
class _$SetLocationRequestCopyWithImpl<$Res>
    implements $SetLocationRequestCopyWith<$Res> {
  _$SetLocationRequestCopyWithImpl(this._self, this._then);

  final SetLocationRequest _self;
  final $Res Function(SetLocationRequest) _then;

/// Create a copy of SetLocationRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? geoLongitude = null,Object? geoLatitude = null,Object? locationName = null,}) {
  return _then(SetLocationRequest(
geoLongitude: null == geoLongitude ? _self.geoLongitude : geoLongitude // ignore: cast_nullable_to_non_nullable
as double,geoLatitude: null == geoLatitude ? _self.geoLatitude : geoLatitude // ignore: cast_nullable_to_non_nullable
as double,locationName: null == locationName ? _self.locationName : locationName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SetLocationRequest].
extension SetLocationRequestPatterns on SetLocationRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SetLocationRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SetLocationRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SetLocationRequest value)  $default,){
final _that = this;
switch (_that) {
case _SetLocationRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SetLocationRequest value)?  $default,){
final _that = this;
switch (_that) {
case _SetLocationRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'geoLongitude')  double geoLongitude, @JsonKey(name: 'geoLatitude')  double geoLatitude, @JsonKey(name: 'locationName')  String locationName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SetLocationRequest() when $default != null:
return $default(_that.geoLongitude,_that.geoLatitude,_that.locationName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'geoLongitude')  double geoLongitude, @JsonKey(name: 'geoLatitude')  double geoLatitude, @JsonKey(name: 'locationName')  String locationName)  $default,) {final _that = this;
switch (_that) {
case _SetLocationRequest():
return $default(_that.geoLongitude,_that.geoLatitude,_that.locationName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'geoLongitude')  double geoLongitude, @JsonKey(name: 'geoLatitude')  double geoLatitude, @JsonKey(name: 'locationName')  String locationName)?  $default,) {final _that = this;
switch (_that) {
case _SetLocationRequest() when $default != null:
return $default(_that.geoLongitude,_that.geoLatitude,_that.locationName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SetLocationRequest implements SetLocationRequest {
  const _SetLocationRequest({@JsonKey(name: 'geoLongitude') required this.geoLongitude, @JsonKey(name: 'geoLatitude') required this.geoLatitude, @JsonKey(name: 'locationName') required this.locationName});
  factory _SetLocationRequest.fromJson(Map<String, dynamic> json) => _$SetLocationRequestFromJson(json);

@override@JsonKey(name: 'geoLongitude') final  double geoLongitude;
@override@JsonKey(name: 'geoLatitude') final  double geoLatitude;
@override@JsonKey(name: 'locationName') final  String locationName;

/// Create a copy of SetLocationRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetLocationRequestCopyWith<_SetLocationRequest> get copyWith => __$SetLocationRequestCopyWithImpl<_SetLocationRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SetLocationRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetLocationRequest&&(identical(other.geoLongitude, geoLongitude) || other.geoLongitude == geoLongitude)&&(identical(other.geoLatitude, geoLatitude) || other.geoLatitude == geoLatitude)&&(identical(other.locationName, locationName) || other.locationName == locationName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,geoLongitude,geoLatitude,locationName);
}

@override
String toString() {
    return 'SetLocationRequest(geoLongitude: $geoLongitude, geoLatitude: $geoLatitude, locationName: $locationName)';
}


}

/// @nodoc
abstract mixin class _$SetLocationRequestCopyWith<$Res> implements $SetLocationRequestCopyWith<$Res> {
  factory _$SetLocationRequestCopyWith(_SetLocationRequest value, $Res Function(_SetLocationRequest) _then) = __$SetLocationRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'geoLongitude') double geoLongitude,@JsonKey(name: 'geoLatitude') double geoLatitude,@JsonKey(name: 'locationName') String locationName
});




}
/// @nodoc
class __$SetLocationRequestCopyWithImpl<$Res>
    implements _$SetLocationRequestCopyWith<$Res> {
  __$SetLocationRequestCopyWithImpl(this._self, this._then);

  final _SetLocationRequest _self;
  final $Res Function(_SetLocationRequest) _then;

/// Create a copy of SetLocationRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? geoLongitude = null,Object? geoLatitude = null,Object? locationName = null,}) {
  return _then(_SetLocationRequest(
geoLongitude: null == geoLongitude ? _self.geoLongitude : geoLongitude // ignore: cast_nullable_to_non_nullable
as double,geoLatitude: null == geoLatitude ? _self.geoLatitude : geoLatitude // ignore: cast_nullable_to_non_nullable
as double,locationName: null == locationName ? _self.locationName : locationName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$BatchDeleteRequest {

 List<String> get ids;
/// Create a copy of BatchDeleteRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BatchDeleteRequestCopyWith<BatchDeleteRequest> get copyWith => _$BatchDeleteRequestCopyWithImpl<BatchDeleteRequest>(this as BatchDeleteRequest, _$identity);

  /// Serializes this BatchDeleteRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BatchDeleteRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BatchDeleteRequest&&const DeepCollectionEquality().equals(other.ids, _this.ids));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BatchDeleteRequest;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.ids));
}

@override
String toString() {
  final _this = this as BatchDeleteRequest;
  return 'BatchDeleteRequest(ids: ${_this.ids})';
}


}

/// @nodoc
abstract mixin class $BatchDeleteRequestCopyWith<$Res>  {
  factory $BatchDeleteRequestCopyWith(BatchDeleteRequest value, $Res Function(BatchDeleteRequest) _then) = _$BatchDeleteRequestCopyWithImpl;
@useResult
$Res call({
 List<String> ids
});




}
/// @nodoc
class _$BatchDeleteRequestCopyWithImpl<$Res>
    implements $BatchDeleteRequestCopyWith<$Res> {
  _$BatchDeleteRequestCopyWithImpl(this._self, this._then);

  final BatchDeleteRequest _self;
  final $Res Function(BatchDeleteRequest) _then;

/// Create a copy of BatchDeleteRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ids = null,}) {
  return _then(BatchDeleteRequest(
ids: null == ids ? _self.ids : ids // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [BatchDeleteRequest].
extension BatchDeleteRequestPatterns on BatchDeleteRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BatchDeleteRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BatchDeleteRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BatchDeleteRequest value)  $default,){
final _that = this;
switch (_that) {
case _BatchDeleteRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BatchDeleteRequest value)?  $default,){
final _that = this;
switch (_that) {
case _BatchDeleteRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> ids)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BatchDeleteRequest() when $default != null:
return $default(_that.ids);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> ids)  $default,) {final _that = this;
switch (_that) {
case _BatchDeleteRequest():
return $default(_that.ids);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> ids)?  $default,) {final _that = this;
switch (_that) {
case _BatchDeleteRequest() when $default != null:
return $default(_that.ids);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BatchDeleteRequest implements BatchDeleteRequest {
  const _BatchDeleteRequest({ List<String> ids = const <String>[]}): _ids = ids;
  factory _BatchDeleteRequest.fromJson(Map<String, dynamic> json) => _$BatchDeleteRequestFromJson(json);

 final  List<String> _ids;
@override@JsonKey() List<String> get ids {
  if (_ids is EqualUnmodifiableListView) return _ids;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ids);
}


/// Create a copy of BatchDeleteRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BatchDeleteRequestCopyWith<_BatchDeleteRequest> get copyWith => __$BatchDeleteRequestCopyWithImpl<_BatchDeleteRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BatchDeleteRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BatchDeleteRequest&&const DeepCollectionEquality().equals(other.ids, _ids));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_ids));
}

@override
String toString() {
    return 'BatchDeleteRequest(ids: $ids)';
}


}

/// @nodoc
abstract mixin class _$BatchDeleteRequestCopyWith<$Res> implements $BatchDeleteRequestCopyWith<$Res> {
  factory _$BatchDeleteRequestCopyWith(_BatchDeleteRequest value, $Res Function(_BatchDeleteRequest) _then) = __$BatchDeleteRequestCopyWithImpl;
@override @useResult
$Res call({
 List<String> ids
});




}
/// @nodoc
class __$BatchDeleteRequestCopyWithImpl<$Res>
    implements _$BatchDeleteRequestCopyWith<$Res> {
  __$BatchDeleteRequestCopyWithImpl(this._self, this._then);

  final _BatchDeleteRequest _self;
  final $Res Function(_BatchDeleteRequest) _then;

/// Create a copy of BatchDeleteRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ids = null,}) {
  return _then(_BatchDeleteRequest(
ids: null == ids ? _self._ids : ids // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$PictureOut {

 String get id;@JsonKey(name: 'transactionId') String get transactionId;@JsonKey(name: 'groupId') String get groupId;@JsonKey(name: 'storageBackend') String get storageBackend;@JsonKey(name: 'storagePath') String get storagePath;@JsonKey(name: 'originalFilename') String get originalFilename;@JsonKey(name: 'fileSize') String get fileSize;@JsonKey(name: 'mimeType') String get mimeType; bool get deleted;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt;
/// Create a copy of PictureOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PictureOutCopyWith<PictureOut> get copyWith => _$PictureOutCopyWithImpl<PictureOut>(this as PictureOut, _$identity);

  /// Serializes this PictureOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PictureOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PictureOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.transactionId, _this.transactionId) || other.transactionId == _this.transactionId)&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&(identical(other.storageBackend, _this.storageBackend) || other.storageBackend == _this.storageBackend)&&(identical(other.storagePath, _this.storagePath) || other.storagePath == _this.storagePath)&&(identical(other.originalFilename, _this.originalFilename) || other.originalFilename == _this.originalFilename)&&(identical(other.fileSize, _this.fileSize) || other.fileSize == _this.fileSize)&&(identical(other.mimeType, _this.mimeType) || other.mimeType == _this.mimeType)&&(identical(other.deleted, _this.deleted) || other.deleted == _this.deleted)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PictureOut;
  return Object.hash(runtimeType,_this.id,_this.transactionId,_this.groupId,_this.storageBackend,_this.storagePath,_this.originalFilename,_this.fileSize,_this.mimeType,_this.deleted,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as PictureOut;
  return 'PictureOut(id: ${_this.id}, transactionId: ${_this.transactionId}, groupId: ${_this.groupId}, storageBackend: ${_this.storageBackend}, storagePath: ${_this.storagePath}, originalFilename: ${_this.originalFilename}, fileSize: ${_this.fileSize}, mimeType: ${_this.mimeType}, deleted: ${_this.deleted}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $PictureOutCopyWith<$Res>  {
  factory $PictureOutCopyWith(PictureOut value, $Res Function(PictureOut) _then) = _$PictureOutCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'transactionId') String transactionId,@JsonKey(name: 'groupId') String groupId,@JsonKey(name: 'storageBackend') String storageBackend,@JsonKey(name: 'storagePath') String storagePath,@JsonKey(name: 'originalFilename') String originalFilename,@JsonKey(name: 'fileSize') String fileSize,@JsonKey(name: 'mimeType') String mimeType, bool deleted,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class _$PictureOutCopyWithImpl<$Res>
    implements $PictureOutCopyWith<$Res> {
  _$PictureOutCopyWithImpl(this._self, this._then);

  final PictureOut _self;
  final $Res Function(PictureOut) _then;

/// Create a copy of PictureOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? transactionId = null,Object? groupId = null,Object? storageBackend = null,Object? storagePath = null,Object? originalFilename = null,Object? fileSize = null,Object? mimeType = null,Object? deleted = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(PictureOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,transactionId: null == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,storageBackend: null == storageBackend ? _self.storageBackend : storageBackend // ignore: cast_nullable_to_non_nullable
as String,storagePath: null == storagePath ? _self.storagePath : storagePath // ignore: cast_nullable_to_non_nullable
as String,originalFilename: null == originalFilename ? _self.originalFilename : originalFilename // ignore: cast_nullable_to_non_nullable
as String,fileSize: null == fileSize ? _self.fileSize : fileSize // ignore: cast_nullable_to_non_nullable
as String,mimeType: null == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String,deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [PictureOut].
extension PictureOutPatterns on PictureOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PictureOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PictureOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PictureOut value)  $default,){
final _that = this;
switch (_that) {
case _PictureOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PictureOut value)?  $default,){
final _that = this;
switch (_that) {
case _PictureOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'transactionId')  String transactionId, @JsonKey(name: 'groupId')  String groupId, @JsonKey(name: 'storageBackend')  String storageBackend, @JsonKey(name: 'storagePath')  String storagePath, @JsonKey(name: 'originalFilename')  String originalFilename, @JsonKey(name: 'fileSize')  String fileSize, @JsonKey(name: 'mimeType')  String mimeType,  bool deleted, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PictureOut() when $default != null:
return $default(_that.id,_that.transactionId,_that.groupId,_that.storageBackend,_that.storagePath,_that.originalFilename,_that.fileSize,_that.mimeType,_that.deleted,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'transactionId')  String transactionId, @JsonKey(name: 'groupId')  String groupId, @JsonKey(name: 'storageBackend')  String storageBackend, @JsonKey(name: 'storagePath')  String storagePath, @JsonKey(name: 'originalFilename')  String originalFilename, @JsonKey(name: 'fileSize')  String fileSize, @JsonKey(name: 'mimeType')  String mimeType,  bool deleted, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _PictureOut():
return $default(_that.id,_that.transactionId,_that.groupId,_that.storageBackend,_that.storagePath,_that.originalFilename,_that.fileSize,_that.mimeType,_that.deleted,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'transactionId')  String transactionId, @JsonKey(name: 'groupId')  String groupId, @JsonKey(name: 'storageBackend')  String storageBackend, @JsonKey(name: 'storagePath')  String storagePath, @JsonKey(name: 'originalFilename')  String originalFilename, @JsonKey(name: 'fileSize')  String fileSize, @JsonKey(name: 'mimeType')  String mimeType,  bool deleted, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _PictureOut() when $default != null:
return $default(_that.id,_that.transactionId,_that.groupId,_that.storageBackend,_that.storagePath,_that.originalFilename,_that.fileSize,_that.mimeType,_that.deleted,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PictureOut implements PictureOut {
  const _PictureOut({required this.id, @JsonKey(name: 'transactionId') required this.transactionId, @JsonKey(name: 'groupId') required this.groupId, @JsonKey(name: 'storageBackend') this.storageBackend = '', @JsonKey(name: 'storagePath') this.storagePath = '', @JsonKey(name: 'originalFilename') this.originalFilename = '', @JsonKey(name: 'fileSize') this.fileSize = '0', @JsonKey(name: 'mimeType') this.mimeType = '', this.deleted = false, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt});
  factory _PictureOut.fromJson(Map<String, dynamic> json) => _$PictureOutFromJson(json);

@override final  String id;
@override@JsonKey(name: 'transactionId') final  String transactionId;
@override@JsonKey(name: 'groupId') final  String groupId;
@override@JsonKey(name: 'storageBackend') final  String storageBackend;
@override@JsonKey(name: 'storagePath') final  String storagePath;
@override@JsonKey(name: 'originalFilename') final  String originalFilename;
@override@JsonKey(name: 'fileSize') final  String fileSize;
@override@JsonKey(name: 'mimeType') final  String mimeType;
@override@JsonKey() final  bool deleted;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;

/// Create a copy of PictureOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PictureOutCopyWith<_PictureOut> get copyWith => __$PictureOutCopyWithImpl<_PictureOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PictureOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PictureOut&&(identical(other.id, id) || other.id == id)&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.storageBackend, storageBackend) || other.storageBackend == storageBackend)&&(identical(other.storagePath, storagePath) || other.storagePath == storagePath)&&(identical(other.originalFilename, originalFilename) || other.originalFilename == originalFilename)&&(identical(other.fileSize, fileSize) || other.fileSize == fileSize)&&(identical(other.mimeType, mimeType) || other.mimeType == mimeType)&&(identical(other.deleted, deleted) || other.deleted == deleted)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,transactionId,groupId,storageBackend,storagePath,originalFilename,fileSize,mimeType,deleted,createdAt,updatedAt);
}

@override
String toString() {
    return 'PictureOut(id: $id, transactionId: $transactionId, groupId: $groupId, storageBackend: $storageBackend, storagePath: $storagePath, originalFilename: $originalFilename, fileSize: $fileSize, mimeType: $mimeType, deleted: $deleted, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$PictureOutCopyWith<$Res> implements $PictureOutCopyWith<$Res> {
  factory _$PictureOutCopyWith(_PictureOut value, $Res Function(_PictureOut) _then) = __$PictureOutCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'transactionId') String transactionId,@JsonKey(name: 'groupId') String groupId,@JsonKey(name: 'storageBackend') String storageBackend,@JsonKey(name: 'storagePath') String storagePath,@JsonKey(name: 'originalFilename') String originalFilename,@JsonKey(name: 'fileSize') String fileSize,@JsonKey(name: 'mimeType') String mimeType, bool deleted,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class __$PictureOutCopyWithImpl<$Res>
    implements _$PictureOutCopyWith<$Res> {
  __$PictureOutCopyWithImpl(this._self, this._then);

  final _PictureOut _self;
  final $Res Function(_PictureOut) _then;

/// Create a copy of PictureOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? transactionId = null,Object? groupId = null,Object? storageBackend = null,Object? storagePath = null,Object? originalFilename = null,Object? fileSize = null,Object? mimeType = null,Object? deleted = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_PictureOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,transactionId: null == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,storageBackend: null == storageBackend ? _self.storageBackend : storageBackend // ignore: cast_nullable_to_non_nullable
as String,storagePath: null == storagePath ? _self.storagePath : storagePath // ignore: cast_nullable_to_non_nullable
as String,originalFilename: null == originalFilename ? _self.originalFilename : originalFilename // ignore: cast_nullable_to_non_nullable
as String,fileSize: null == fileSize ? _self.fileSize : fileSize // ignore: cast_nullable_to_non_nullable
as String,mimeType: null == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String,deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$ReceiptResult {

@JsonKey(name: 'amount') String get amount;@JsonKey(name: 'currency') String get currency;@JsonKey(name: 'merchant') String get merchant;@JsonKey(name: 'date') String get date;@JsonKey(name: 'categoryHint') String get categoryHint;@JsonKey(name: 'confidence') double get confidence;@JsonKey(name: 'taxAmount') String? get taxAmount;
/// Create a copy of ReceiptResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReceiptResultCopyWith<ReceiptResult> get copyWith => _$ReceiptResultCopyWithImpl<ReceiptResult>(this as ReceiptResult, _$identity);

  /// Serializes this ReceiptResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReceiptResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReceiptResult&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.merchant, _this.merchant) || other.merchant == _this.merchant)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.categoryHint, _this.categoryHint) || other.categoryHint == _this.categoryHint)&&(identical(other.confidence, _this.confidence) || other.confidence == _this.confidence)&&(identical(other.taxAmount, _this.taxAmount) || other.taxAmount == _this.taxAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReceiptResult;
  return Object.hash(runtimeType,_this.amount,_this.currency,_this.merchant,_this.date,_this.categoryHint,_this.confidence,_this.taxAmount);
}

@override
String toString() {
  final _this = this as ReceiptResult;
  return 'ReceiptResult(amount: ${_this.amount}, currency: ${_this.currency}, merchant: ${_this.merchant}, date: ${_this.date}, categoryHint: ${_this.categoryHint}, confidence: ${_this.confidence}, taxAmount: ${_this.taxAmount})';
}


}

/// @nodoc
abstract mixin class $ReceiptResultCopyWith<$Res>  {
  factory $ReceiptResultCopyWith(ReceiptResult value, $Res Function(ReceiptResult) _then) = _$ReceiptResultCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'amount') String amount,@JsonKey(name: 'currency') String currency,@JsonKey(name: 'merchant') String merchant,@JsonKey(name: 'date') String date,@JsonKey(name: 'categoryHint') String categoryHint,@JsonKey(name: 'confidence') double confidence,@JsonKey(name: 'taxAmount') String? taxAmount
});




}
/// @nodoc
class _$ReceiptResultCopyWithImpl<$Res>
    implements $ReceiptResultCopyWith<$Res> {
  _$ReceiptResultCopyWithImpl(this._self, this._then);

  final ReceiptResult _self;
  final $Res Function(ReceiptResult) _then;

/// Create a copy of ReceiptResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = null,Object? currency = null,Object? merchant = null,Object? date = null,Object? categoryHint = null,Object? confidence = null,Object? taxAmount = freezed,}) {
  return _then(ReceiptResult(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,merchant: null == merchant ? _self.merchant : merchant // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,categoryHint: null == categoryHint ? _self.categoryHint : categoryHint // ignore: cast_nullable_to_non_nullable
as String,confidence: null == confidence ? _self.confidence : confidence // ignore: cast_nullable_to_non_nullable
as double,taxAmount: freezed == taxAmount ? _self.taxAmount : taxAmount // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReceiptResult].
extension ReceiptResultPatterns on ReceiptResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReceiptResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReceiptResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReceiptResult value)  $default,){
final _that = this;
switch (_that) {
case _ReceiptResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReceiptResult value)?  $default,){
final _that = this;
switch (_that) {
case _ReceiptResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'amount')  String amount, @JsonKey(name: 'currency')  String currency, @JsonKey(name: 'merchant')  String merchant, @JsonKey(name: 'date')  String date, @JsonKey(name: 'categoryHint')  String categoryHint, @JsonKey(name: 'confidence')  double confidence, @JsonKey(name: 'taxAmount')  String? taxAmount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReceiptResult() when $default != null:
return $default(_that.amount,_that.currency,_that.merchant,_that.date,_that.categoryHint,_that.confidence,_that.taxAmount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'amount')  String amount, @JsonKey(name: 'currency')  String currency, @JsonKey(name: 'merchant')  String merchant, @JsonKey(name: 'date')  String date, @JsonKey(name: 'categoryHint')  String categoryHint, @JsonKey(name: 'confidence')  double confidence, @JsonKey(name: 'taxAmount')  String? taxAmount)  $default,) {final _that = this;
switch (_that) {
case _ReceiptResult():
return $default(_that.amount,_that.currency,_that.merchant,_that.date,_that.categoryHint,_that.confidence,_that.taxAmount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'amount')  String amount, @JsonKey(name: 'currency')  String currency, @JsonKey(name: 'merchant')  String merchant, @JsonKey(name: 'date')  String date, @JsonKey(name: 'categoryHint')  String categoryHint, @JsonKey(name: 'confidence')  double confidence, @JsonKey(name: 'taxAmount')  String? taxAmount)?  $default,) {final _that = this;
switch (_that) {
case _ReceiptResult() when $default != null:
return $default(_that.amount,_that.currency,_that.merchant,_that.date,_that.categoryHint,_that.confidence,_that.taxAmount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReceiptResult implements ReceiptResult {
  const _ReceiptResult({@JsonKey(name: 'amount') this.amount = '0', @JsonKey(name: 'currency') this.currency = '', @JsonKey(name: 'merchant') this.merchant = '', @JsonKey(name: 'date') this.date = '', @JsonKey(name: 'categoryHint') this.categoryHint = '', @JsonKey(name: 'confidence') this.confidence = 0.0, @JsonKey(name: 'taxAmount') this.taxAmount});
  factory _ReceiptResult.fromJson(Map<String, dynamic> json) => _$ReceiptResultFromJson(json);

@override@JsonKey(name: 'amount') final  String amount;
@override@JsonKey(name: 'currency') final  String currency;
@override@JsonKey(name: 'merchant') final  String merchant;
@override@JsonKey(name: 'date') final  String date;
@override@JsonKey(name: 'categoryHint') final  String categoryHint;
@override@JsonKey(name: 'confidence') final  double confidence;
@override@JsonKey(name: 'taxAmount') final  String? taxAmount;

/// Create a copy of ReceiptResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReceiptResultCopyWith<_ReceiptResult> get copyWith => __$ReceiptResultCopyWithImpl<_ReceiptResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReceiptResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReceiptResult&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.merchant, merchant) || other.merchant == merchant)&&(identical(other.date, date) || other.date == date)&&(identical(other.categoryHint, categoryHint) || other.categoryHint == categoryHint)&&(identical(other.confidence, confidence) || other.confidence == confidence)&&(identical(other.taxAmount, taxAmount) || other.taxAmount == taxAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,amount,currency,merchant,date,categoryHint,confidence,taxAmount);
}

@override
String toString() {
    return 'ReceiptResult(amount: $amount, currency: $currency, merchant: $merchant, date: $date, categoryHint: $categoryHint, confidence: $confidence, taxAmount: $taxAmount)';
}


}

/// @nodoc
abstract mixin class _$ReceiptResultCopyWith<$Res> implements $ReceiptResultCopyWith<$Res> {
  factory _$ReceiptResultCopyWith(_ReceiptResult value, $Res Function(_ReceiptResult) _then) = __$ReceiptResultCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'amount') String amount,@JsonKey(name: 'currency') String currency,@JsonKey(name: 'merchant') String merchant,@JsonKey(name: 'date') String date,@JsonKey(name: 'categoryHint') String categoryHint,@JsonKey(name: 'confidence') double confidence,@JsonKey(name: 'taxAmount') String? taxAmount
});




}
/// @nodoc
class __$ReceiptResultCopyWithImpl<$Res>
    implements _$ReceiptResultCopyWith<$Res> {
  __$ReceiptResultCopyWithImpl(this._self, this._then);

  final _ReceiptResult _self;
  final $Res Function(_ReceiptResult) _then;

/// Create a copy of ReceiptResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = null,Object? currency = null,Object? merchant = null,Object? date = null,Object? categoryHint = null,Object? confidence = null,Object? taxAmount = freezed,}) {
  return _then(_ReceiptResult(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,merchant: null == merchant ? _self.merchant : merchant // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,categoryHint: null == categoryHint ? _self.categoryHint : categoryHint // ignore: cast_nullable_to_non_nullable
as String,confidence: null == confidence ? _self.confidence : confidence // ignore: cast_nullable_to_non_nullable
as double,taxAmount: freezed == taxAmount ? _self.taxAmount : taxAmount // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BudgetCreate {

 String get name;@JsonKey(name: 'categoryId') String? get categoryId;@JsonKey(name: 'walletId') String? get walletId; double get amount; String get currency;@JsonKey(name: 'periodStart') String get periodStart;@JsonKey(name: 'periodEnd') String get periodEnd;@JsonKey(name: 'repeatCycle') RepeatCycle get repeatCycle;@JsonKey(name: 'rollover') bool get rollover;
/// Create a copy of BudgetCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BudgetCreateCopyWith<BudgetCreate> get copyWith => _$BudgetCreateCopyWithImpl<BudgetCreate>(this as BudgetCreate, _$identity);

  /// Serializes this BudgetCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BudgetCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BudgetCreate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.walletId, _this.walletId) || other.walletId == _this.walletId)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.periodStart, _this.periodStart) || other.periodStart == _this.periodStart)&&(identical(other.periodEnd, _this.periodEnd) || other.periodEnd == _this.periodEnd)&&(identical(other.repeatCycle, _this.repeatCycle) || other.repeatCycle == _this.repeatCycle)&&(identical(other.rollover, _this.rollover) || other.rollover == _this.rollover));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BudgetCreate;
  return Object.hash(runtimeType,_this.name,_this.categoryId,_this.walletId,_this.amount,_this.currency,_this.periodStart,_this.periodEnd,_this.repeatCycle,_this.rollover);
}

@override
String toString() {
  final _this = this as BudgetCreate;
  return 'BudgetCreate(name: ${_this.name}, categoryId: ${_this.categoryId}, walletId: ${_this.walletId}, amount: ${_this.amount}, currency: ${_this.currency}, periodStart: ${_this.periodStart}, periodEnd: ${_this.periodEnd}, repeatCycle: ${_this.repeatCycle}, rollover: ${_this.rollover})';
}


}

/// @nodoc
abstract mixin class $BudgetCreateCopyWith<$Res>  {
  factory $BudgetCreateCopyWith(BudgetCreate value, $Res Function(BudgetCreate) _then) = _$BudgetCreateCopyWithImpl;
@useResult
$Res call({
 String name,@JsonKey(name: 'categoryId') String? categoryId,@JsonKey(name: 'walletId') String? walletId, double amount, String currency,@JsonKey(name: 'periodStart') String periodStart,@JsonKey(name: 'periodEnd') String periodEnd,@JsonKey(name: 'repeatCycle') RepeatCycle repeatCycle,@JsonKey(name: 'rollover') bool rollover
});




}
/// @nodoc
class _$BudgetCreateCopyWithImpl<$Res>
    implements $BudgetCreateCopyWith<$Res> {
  _$BudgetCreateCopyWithImpl(this._self, this._then);

  final BudgetCreate _self;
  final $Res Function(BudgetCreate) _then;

/// Create a copy of BudgetCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? categoryId = freezed,Object? walletId = freezed,Object? amount = null,Object? currency = null,Object? periodStart = null,Object? periodEnd = null,Object? repeatCycle = null,Object? rollover = null,}) {
  return _then(BudgetCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,walletId: freezed == walletId ? _self.walletId : walletId // ignore: cast_nullable_to_non_nullable
as String?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,periodStart: null == periodStart ? _self.periodStart : periodStart // ignore: cast_nullable_to_non_nullable
as String,periodEnd: null == periodEnd ? _self.periodEnd : periodEnd // ignore: cast_nullable_to_non_nullable
as String,repeatCycle: null == repeatCycle ? _self.repeatCycle : repeatCycle // ignore: cast_nullable_to_non_nullable
as RepeatCycle,rollover: null == rollover ? _self.rollover : rollover // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [BudgetCreate].
extension BudgetCreatePatterns on BudgetCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BudgetCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BudgetCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BudgetCreate value)  $default,){
final _that = this;
switch (_that) {
case _BudgetCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BudgetCreate value)?  $default,){
final _that = this;
switch (_that) {
case _BudgetCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name, @JsonKey(name: 'categoryId')  String? categoryId, @JsonKey(name: 'walletId')  String? walletId,  double amount,  String currency, @JsonKey(name: 'periodStart')  String periodStart, @JsonKey(name: 'periodEnd')  String periodEnd, @JsonKey(name: 'repeatCycle')  RepeatCycle repeatCycle, @JsonKey(name: 'rollover')  bool rollover)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BudgetCreate() when $default != null:
return $default(_that.name,_that.categoryId,_that.walletId,_that.amount,_that.currency,_that.periodStart,_that.periodEnd,_that.repeatCycle,_that.rollover);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name, @JsonKey(name: 'categoryId')  String? categoryId, @JsonKey(name: 'walletId')  String? walletId,  double amount,  String currency, @JsonKey(name: 'periodStart')  String periodStart, @JsonKey(name: 'periodEnd')  String periodEnd, @JsonKey(name: 'repeatCycle')  RepeatCycle repeatCycle, @JsonKey(name: 'rollover')  bool rollover)  $default,) {final _that = this;
switch (_that) {
case _BudgetCreate():
return $default(_that.name,_that.categoryId,_that.walletId,_that.amount,_that.currency,_that.periodStart,_that.periodEnd,_that.repeatCycle,_that.rollover);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name, @JsonKey(name: 'categoryId')  String? categoryId, @JsonKey(name: 'walletId')  String? walletId,  double amount,  String currency, @JsonKey(name: 'periodStart')  String periodStart, @JsonKey(name: 'periodEnd')  String periodEnd, @JsonKey(name: 'repeatCycle')  RepeatCycle repeatCycle, @JsonKey(name: 'rollover')  bool rollover)?  $default,) {final _that = this;
switch (_that) {
case _BudgetCreate() when $default != null:
return $default(_that.name,_that.categoryId,_that.walletId,_that.amount,_that.currency,_that.periodStart,_that.periodEnd,_that.repeatCycle,_that.rollover);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BudgetCreate implements BudgetCreate {
  const _BudgetCreate({required this.name, @JsonKey(name: 'categoryId') this.categoryId, @JsonKey(name: 'walletId') this.walletId, required this.amount, required this.currency, @JsonKey(name: 'periodStart') required this.periodStart, @JsonKey(name: 'periodEnd') required this.periodEnd, @JsonKey(name: 'repeatCycle') required this.repeatCycle, @JsonKey(name: 'rollover') required this.rollover});
  factory _BudgetCreate.fromJson(Map<String, dynamic> json) => _$BudgetCreateFromJson(json);

@override final  String name;
@override@JsonKey(name: 'categoryId') final  String? categoryId;
@override@JsonKey(name: 'walletId') final  String? walletId;
@override final  double amount;
@override final  String currency;
@override@JsonKey(name: 'periodStart') final  String periodStart;
@override@JsonKey(name: 'periodEnd') final  String periodEnd;
@override@JsonKey(name: 'repeatCycle') final  RepeatCycle repeatCycle;
@override@JsonKey(name: 'rollover') final  bool rollover;

/// Create a copy of BudgetCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BudgetCreateCopyWith<_BudgetCreate> get copyWith => __$BudgetCreateCopyWithImpl<_BudgetCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BudgetCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BudgetCreate&&(identical(other.name, name) || other.name == name)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.walletId, walletId) || other.walletId == walletId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.periodStart, periodStart) || other.periodStart == periodStart)&&(identical(other.periodEnd, periodEnd) || other.periodEnd == periodEnd)&&(identical(other.repeatCycle, repeatCycle) || other.repeatCycle == repeatCycle)&&(identical(other.rollover, rollover) || other.rollover == rollover));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,categoryId,walletId,amount,currency,periodStart,periodEnd,repeatCycle,rollover);
}

@override
String toString() {
    return 'BudgetCreate(name: $name, categoryId: $categoryId, walletId: $walletId, amount: $amount, currency: $currency, periodStart: $periodStart, periodEnd: $periodEnd, repeatCycle: $repeatCycle, rollover: $rollover)';
}


}

/// @nodoc
abstract mixin class _$BudgetCreateCopyWith<$Res> implements $BudgetCreateCopyWith<$Res> {
  factory _$BudgetCreateCopyWith(_BudgetCreate value, $Res Function(_BudgetCreate) _then) = __$BudgetCreateCopyWithImpl;
@override @useResult
$Res call({
 String name,@JsonKey(name: 'categoryId') String? categoryId,@JsonKey(name: 'walletId') String? walletId, double amount, String currency,@JsonKey(name: 'periodStart') String periodStart,@JsonKey(name: 'periodEnd') String periodEnd,@JsonKey(name: 'repeatCycle') RepeatCycle repeatCycle,@JsonKey(name: 'rollover') bool rollover
});




}
/// @nodoc
class __$BudgetCreateCopyWithImpl<$Res>
    implements _$BudgetCreateCopyWith<$Res> {
  __$BudgetCreateCopyWithImpl(this._self, this._then);

  final _BudgetCreate _self;
  final $Res Function(_BudgetCreate) _then;

/// Create a copy of BudgetCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? categoryId = freezed,Object? walletId = freezed,Object? amount = null,Object? currency = null,Object? periodStart = null,Object? periodEnd = null,Object? repeatCycle = null,Object? rollover = null,}) {
  return _then(_BudgetCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,walletId: freezed == walletId ? _self.walletId : walletId // ignore: cast_nullable_to_non_nullable
as String?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,periodStart: null == periodStart ? _self.periodStart : periodStart // ignore: cast_nullable_to_non_nullable
as String,periodEnd: null == periodEnd ? _self.periodEnd : periodEnd // ignore: cast_nullable_to_non_nullable
as String,repeatCycle: null == repeatCycle ? _self.repeatCycle : repeatCycle // ignore: cast_nullable_to_non_nullable
as RepeatCycle,rollover: null == rollover ? _self.rollover : rollover // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$BudgetUpdate {

 String? get name;@JsonKey(name: 'categoryId') String? get categoryId;@JsonKey(name: 'walletId') String? get walletId; double? get amount; String? get currency;@JsonKey(name: 'periodStart') String? get periodStart;@JsonKey(name: 'periodEnd') String? get periodEnd;@JsonKey(name: 'repeatCycle') RepeatCycle? get repeatCycle;@JsonKey(name: 'rollover') bool? get rollover;
/// Create a copy of BudgetUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BudgetUpdateCopyWith<BudgetUpdate> get copyWith => _$BudgetUpdateCopyWithImpl<BudgetUpdate>(this as BudgetUpdate, _$identity);

  /// Serializes this BudgetUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BudgetUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BudgetUpdate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.walletId, _this.walletId) || other.walletId == _this.walletId)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.periodStart, _this.periodStart) || other.periodStart == _this.periodStart)&&(identical(other.periodEnd, _this.periodEnd) || other.periodEnd == _this.periodEnd)&&(identical(other.repeatCycle, _this.repeatCycle) || other.repeatCycle == _this.repeatCycle)&&(identical(other.rollover, _this.rollover) || other.rollover == _this.rollover));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BudgetUpdate;
  return Object.hash(runtimeType,_this.name,_this.categoryId,_this.walletId,_this.amount,_this.currency,_this.periodStart,_this.periodEnd,_this.repeatCycle,_this.rollover);
}

@override
String toString() {
  final _this = this as BudgetUpdate;
  return 'BudgetUpdate(name: ${_this.name}, categoryId: ${_this.categoryId}, walletId: ${_this.walletId}, amount: ${_this.amount}, currency: ${_this.currency}, periodStart: ${_this.periodStart}, periodEnd: ${_this.periodEnd}, repeatCycle: ${_this.repeatCycle}, rollover: ${_this.rollover})';
}


}

/// @nodoc
abstract mixin class $BudgetUpdateCopyWith<$Res>  {
  factory $BudgetUpdateCopyWith(BudgetUpdate value, $Res Function(BudgetUpdate) _then) = _$BudgetUpdateCopyWithImpl;
@useResult
$Res call({
 String? name,@JsonKey(name: 'categoryId') String? categoryId,@JsonKey(name: 'walletId') String? walletId, double? amount, String? currency,@JsonKey(name: 'periodStart') String? periodStart,@JsonKey(name: 'periodEnd') String? periodEnd,@JsonKey(name: 'repeatCycle') RepeatCycle? repeatCycle,@JsonKey(name: 'rollover') bool? rollover
});




}
/// @nodoc
class _$BudgetUpdateCopyWithImpl<$Res>
    implements $BudgetUpdateCopyWith<$Res> {
  _$BudgetUpdateCopyWithImpl(this._self, this._then);

  final BudgetUpdate _self;
  final $Res Function(BudgetUpdate) _then;

/// Create a copy of BudgetUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? categoryId = freezed,Object? walletId = freezed,Object? amount = freezed,Object? currency = freezed,Object? periodStart = freezed,Object? periodEnd = freezed,Object? repeatCycle = freezed,Object? rollover = freezed,}) {
  return _then(BudgetUpdate(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,walletId: freezed == walletId ? _self.walletId : walletId // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,periodStart: freezed == periodStart ? _self.periodStart : periodStart // ignore: cast_nullable_to_non_nullable
as String?,periodEnd: freezed == periodEnd ? _self.periodEnd : periodEnd // ignore: cast_nullable_to_non_nullable
as String?,repeatCycle: freezed == repeatCycle ? _self.repeatCycle : repeatCycle // ignore: cast_nullable_to_non_nullable
as RepeatCycle?,rollover: freezed == rollover ? _self.rollover : rollover // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [BudgetUpdate].
extension BudgetUpdatePatterns on BudgetUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BudgetUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BudgetUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BudgetUpdate value)  $default,){
final _that = this;
switch (_that) {
case _BudgetUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BudgetUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _BudgetUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name, @JsonKey(name: 'categoryId')  String? categoryId, @JsonKey(name: 'walletId')  String? walletId,  double? amount,  String? currency, @JsonKey(name: 'periodStart')  String? periodStart, @JsonKey(name: 'periodEnd')  String? periodEnd, @JsonKey(name: 'repeatCycle')  RepeatCycle? repeatCycle, @JsonKey(name: 'rollover')  bool? rollover)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BudgetUpdate() when $default != null:
return $default(_that.name,_that.categoryId,_that.walletId,_that.amount,_that.currency,_that.periodStart,_that.periodEnd,_that.repeatCycle,_that.rollover);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name, @JsonKey(name: 'categoryId')  String? categoryId, @JsonKey(name: 'walletId')  String? walletId,  double? amount,  String? currency, @JsonKey(name: 'periodStart')  String? periodStart, @JsonKey(name: 'periodEnd')  String? periodEnd, @JsonKey(name: 'repeatCycle')  RepeatCycle? repeatCycle, @JsonKey(name: 'rollover')  bool? rollover)  $default,) {final _that = this;
switch (_that) {
case _BudgetUpdate():
return $default(_that.name,_that.categoryId,_that.walletId,_that.amount,_that.currency,_that.periodStart,_that.periodEnd,_that.repeatCycle,_that.rollover);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name, @JsonKey(name: 'categoryId')  String? categoryId, @JsonKey(name: 'walletId')  String? walletId,  double? amount,  String? currency, @JsonKey(name: 'periodStart')  String? periodStart, @JsonKey(name: 'periodEnd')  String? periodEnd, @JsonKey(name: 'repeatCycle')  RepeatCycle? repeatCycle, @JsonKey(name: 'rollover')  bool? rollover)?  $default,) {final _that = this;
switch (_that) {
case _BudgetUpdate() when $default != null:
return $default(_that.name,_that.categoryId,_that.walletId,_that.amount,_that.currency,_that.periodStart,_that.periodEnd,_that.repeatCycle,_that.rollover);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BudgetUpdate implements BudgetUpdate {
  const _BudgetUpdate({this.name, @JsonKey(name: 'categoryId') this.categoryId, @JsonKey(name: 'walletId') this.walletId, this.amount, this.currency, @JsonKey(name: 'periodStart') this.periodStart, @JsonKey(name: 'periodEnd') this.periodEnd, @JsonKey(name: 'repeatCycle') this.repeatCycle, @JsonKey(name: 'rollover') this.rollover});
  factory _BudgetUpdate.fromJson(Map<String, dynamic> json) => _$BudgetUpdateFromJson(json);

@override final  String? name;
@override@JsonKey(name: 'categoryId') final  String? categoryId;
@override@JsonKey(name: 'walletId') final  String? walletId;
@override final  double? amount;
@override final  String? currency;
@override@JsonKey(name: 'periodStart') final  String? periodStart;
@override@JsonKey(name: 'periodEnd') final  String? periodEnd;
@override@JsonKey(name: 'repeatCycle') final  RepeatCycle? repeatCycle;
@override@JsonKey(name: 'rollover') final  bool? rollover;

/// Create a copy of BudgetUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BudgetUpdateCopyWith<_BudgetUpdate> get copyWith => __$BudgetUpdateCopyWithImpl<_BudgetUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BudgetUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BudgetUpdate&&(identical(other.name, name) || other.name == name)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.walletId, walletId) || other.walletId == walletId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.periodStart, periodStart) || other.periodStart == periodStart)&&(identical(other.periodEnd, periodEnd) || other.periodEnd == periodEnd)&&(identical(other.repeatCycle, repeatCycle) || other.repeatCycle == repeatCycle)&&(identical(other.rollover, rollover) || other.rollover == rollover));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,categoryId,walletId,amount,currency,periodStart,periodEnd,repeatCycle,rollover);
}

@override
String toString() {
    return 'BudgetUpdate(name: $name, categoryId: $categoryId, walletId: $walletId, amount: $amount, currency: $currency, periodStart: $periodStart, periodEnd: $periodEnd, repeatCycle: $repeatCycle, rollover: $rollover)';
}


}

/// @nodoc
abstract mixin class _$BudgetUpdateCopyWith<$Res> implements $BudgetUpdateCopyWith<$Res> {
  factory _$BudgetUpdateCopyWith(_BudgetUpdate value, $Res Function(_BudgetUpdate) _then) = __$BudgetUpdateCopyWithImpl;
@override @useResult
$Res call({
 String? name,@JsonKey(name: 'categoryId') String? categoryId,@JsonKey(name: 'walletId') String? walletId, double? amount, String? currency,@JsonKey(name: 'periodStart') String? periodStart,@JsonKey(name: 'periodEnd') String? periodEnd,@JsonKey(name: 'repeatCycle') RepeatCycle? repeatCycle,@JsonKey(name: 'rollover') bool? rollover
});




}
/// @nodoc
class __$BudgetUpdateCopyWithImpl<$Res>
    implements _$BudgetUpdateCopyWith<$Res> {
  __$BudgetUpdateCopyWithImpl(this._self, this._then);

  final _BudgetUpdate _self;
  final $Res Function(_BudgetUpdate) _then;

/// Create a copy of BudgetUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? categoryId = freezed,Object? walletId = freezed,Object? amount = freezed,Object? currency = freezed,Object? periodStart = freezed,Object? periodEnd = freezed,Object? repeatCycle = freezed,Object? rollover = freezed,}) {
  return _then(_BudgetUpdate(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,walletId: freezed == walletId ? _self.walletId : walletId // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,periodStart: freezed == periodStart ? _self.periodStart : periodStart // ignore: cast_nullable_to_non_nullable
as String?,periodEnd: freezed == periodEnd ? _self.periodEnd : periodEnd // ignore: cast_nullable_to_non_nullable
as String?,repeatCycle: freezed == repeatCycle ? _self.repeatCycle : repeatCycle // ignore: cast_nullable_to_non_nullable
as RepeatCycle?,rollover: freezed == rollover ? _self.rollover : rollover // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$BudgetOut {

 String get id;@JsonKey(name: 'groupId') String get groupId; String get name;@JsonKey(name: 'categoryId') String? get categoryId;@JsonKey(name: 'walletId') String? get walletId; double get amount; String get currency;@JsonKey(name: 'periodStart') String get periodStart;@JsonKey(name: 'periodEnd') String get periodEnd;@JsonKey(name: 'repeatCycle') RepeatCycle get repeatCycle;@JsonKey(name: 'rollover') bool get rollover; DateTime? get createdAt; DateTime? get updatedAt;
/// Create a copy of BudgetOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BudgetOutCopyWith<BudgetOut> get copyWith => _$BudgetOutCopyWithImpl<BudgetOut>(this as BudgetOut, _$identity);

  /// Serializes this BudgetOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BudgetOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BudgetOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.walletId, _this.walletId) || other.walletId == _this.walletId)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.periodStart, _this.periodStart) || other.periodStart == _this.periodStart)&&(identical(other.periodEnd, _this.periodEnd) || other.periodEnd == _this.periodEnd)&&(identical(other.repeatCycle, _this.repeatCycle) || other.repeatCycle == _this.repeatCycle)&&(identical(other.rollover, _this.rollover) || other.rollover == _this.rollover)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BudgetOut;
  return Object.hash(runtimeType,_this.id,_this.groupId,_this.name,_this.categoryId,_this.walletId,_this.amount,_this.currency,_this.periodStart,_this.periodEnd,_this.repeatCycle,_this.rollover,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as BudgetOut;
  return 'BudgetOut(id: ${_this.id}, groupId: ${_this.groupId}, name: ${_this.name}, categoryId: ${_this.categoryId}, walletId: ${_this.walletId}, amount: ${_this.amount}, currency: ${_this.currency}, periodStart: ${_this.periodStart}, periodEnd: ${_this.periodEnd}, repeatCycle: ${_this.repeatCycle}, rollover: ${_this.rollover}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $BudgetOutCopyWith<$Res>  {
  factory $BudgetOutCopyWith(BudgetOut value, $Res Function(BudgetOut) _then) = _$BudgetOutCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'groupId') String groupId, String name,@JsonKey(name: 'categoryId') String? categoryId,@JsonKey(name: 'walletId') String? walletId, double amount, String currency,@JsonKey(name: 'periodStart') String periodStart,@JsonKey(name: 'periodEnd') String periodEnd,@JsonKey(name: 'repeatCycle') RepeatCycle repeatCycle,@JsonKey(name: 'rollover') bool rollover, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class _$BudgetOutCopyWithImpl<$Res>
    implements $BudgetOutCopyWith<$Res> {
  _$BudgetOutCopyWithImpl(this._self, this._then);

  final BudgetOut _self;
  final $Res Function(BudgetOut) _then;

/// Create a copy of BudgetOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? groupId = null,Object? name = null,Object? categoryId = freezed,Object? walletId = freezed,Object? amount = null,Object? currency = null,Object? periodStart = null,Object? periodEnd = null,Object? repeatCycle = null,Object? rollover = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(BudgetOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,walletId: freezed == walletId ? _self.walletId : walletId // ignore: cast_nullable_to_non_nullable
as String?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,periodStart: null == periodStart ? _self.periodStart : periodStart // ignore: cast_nullable_to_non_nullable
as String,periodEnd: null == periodEnd ? _self.periodEnd : periodEnd // ignore: cast_nullable_to_non_nullable
as String,repeatCycle: null == repeatCycle ? _self.repeatCycle : repeatCycle // ignore: cast_nullable_to_non_nullable
as RepeatCycle,rollover: null == rollover ? _self.rollover : rollover // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [BudgetOut].
extension BudgetOutPatterns on BudgetOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BudgetOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BudgetOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BudgetOut value)  $default,){
final _that = this;
switch (_that) {
case _BudgetOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BudgetOut value)?  $default,){
final _that = this;
switch (_that) {
case _BudgetOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'groupId')  String groupId,  String name, @JsonKey(name: 'categoryId')  String? categoryId, @JsonKey(name: 'walletId')  String? walletId,  double amount,  String currency, @JsonKey(name: 'periodStart')  String periodStart, @JsonKey(name: 'periodEnd')  String periodEnd, @JsonKey(name: 'repeatCycle')  RepeatCycle repeatCycle, @JsonKey(name: 'rollover')  bool rollover,  DateTime? createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BudgetOut() when $default != null:
return $default(_that.id,_that.groupId,_that.name,_that.categoryId,_that.walletId,_that.amount,_that.currency,_that.periodStart,_that.periodEnd,_that.repeatCycle,_that.rollover,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'groupId')  String groupId,  String name, @JsonKey(name: 'categoryId')  String? categoryId, @JsonKey(name: 'walletId')  String? walletId,  double amount,  String currency, @JsonKey(name: 'periodStart')  String periodStart, @JsonKey(name: 'periodEnd')  String periodEnd, @JsonKey(name: 'repeatCycle')  RepeatCycle repeatCycle, @JsonKey(name: 'rollover')  bool rollover,  DateTime? createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _BudgetOut():
return $default(_that.id,_that.groupId,_that.name,_that.categoryId,_that.walletId,_that.amount,_that.currency,_that.periodStart,_that.periodEnd,_that.repeatCycle,_that.rollover,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'groupId')  String groupId,  String name, @JsonKey(name: 'categoryId')  String? categoryId, @JsonKey(name: 'walletId')  String? walletId,  double amount,  String currency, @JsonKey(name: 'periodStart')  String periodStart, @JsonKey(name: 'periodEnd')  String periodEnd, @JsonKey(name: 'repeatCycle')  RepeatCycle repeatCycle, @JsonKey(name: 'rollover')  bool rollover,  DateTime? createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _BudgetOut() when $default != null:
return $default(_that.id,_that.groupId,_that.name,_that.categoryId,_that.walletId,_that.amount,_that.currency,_that.periodStart,_that.periodEnd,_that.repeatCycle,_that.rollover,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BudgetOut implements BudgetOut {
  const _BudgetOut({required this.id, @JsonKey(name: 'groupId') required this.groupId, required this.name, @JsonKey(name: 'categoryId') this.categoryId, @JsonKey(name: 'walletId') this.walletId, required this.amount, required this.currency, @JsonKey(name: 'periodStart') required this.periodStart, @JsonKey(name: 'periodEnd') required this.periodEnd, @JsonKey(name: 'repeatCycle') required this.repeatCycle, @JsonKey(name: 'rollover') required this.rollover, this.createdAt, this.updatedAt});
  factory _BudgetOut.fromJson(Map<String, dynamic> json) => _$BudgetOutFromJson(json);

@override final  String id;
@override@JsonKey(name: 'groupId') final  String groupId;
@override final  String name;
@override@JsonKey(name: 'categoryId') final  String? categoryId;
@override@JsonKey(name: 'walletId') final  String? walletId;
@override final  double amount;
@override final  String currency;
@override@JsonKey(name: 'periodStart') final  String periodStart;
@override@JsonKey(name: 'periodEnd') final  String periodEnd;
@override@JsonKey(name: 'repeatCycle') final  RepeatCycle repeatCycle;
@override@JsonKey(name: 'rollover') final  bool rollover;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;

/// Create a copy of BudgetOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BudgetOutCopyWith<_BudgetOut> get copyWith => __$BudgetOutCopyWithImpl<_BudgetOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BudgetOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BudgetOut&&(identical(other.id, id) || other.id == id)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.name, name) || other.name == name)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.walletId, walletId) || other.walletId == walletId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.periodStart, periodStart) || other.periodStart == periodStart)&&(identical(other.periodEnd, periodEnd) || other.periodEnd == periodEnd)&&(identical(other.repeatCycle, repeatCycle) || other.repeatCycle == repeatCycle)&&(identical(other.rollover, rollover) || other.rollover == rollover)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,groupId,name,categoryId,walletId,amount,currency,periodStart,periodEnd,repeatCycle,rollover,createdAt,updatedAt);
}

@override
String toString() {
    return 'BudgetOut(id: $id, groupId: $groupId, name: $name, categoryId: $categoryId, walletId: $walletId, amount: $amount, currency: $currency, periodStart: $periodStart, periodEnd: $periodEnd, repeatCycle: $repeatCycle, rollover: $rollover, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$BudgetOutCopyWith<$Res> implements $BudgetOutCopyWith<$Res> {
  factory _$BudgetOutCopyWith(_BudgetOut value, $Res Function(_BudgetOut) _then) = __$BudgetOutCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'groupId') String groupId, String name,@JsonKey(name: 'categoryId') String? categoryId,@JsonKey(name: 'walletId') String? walletId, double amount, String currency,@JsonKey(name: 'periodStart') String periodStart,@JsonKey(name: 'periodEnd') String periodEnd,@JsonKey(name: 'repeatCycle') RepeatCycle repeatCycle,@JsonKey(name: 'rollover') bool rollover, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class __$BudgetOutCopyWithImpl<$Res>
    implements _$BudgetOutCopyWith<$Res> {
  __$BudgetOutCopyWithImpl(this._self, this._then);

  final _BudgetOut _self;
  final $Res Function(_BudgetOut) _then;

/// Create a copy of BudgetOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? groupId = null,Object? name = null,Object? categoryId = freezed,Object? walletId = freezed,Object? amount = null,Object? currency = null,Object? periodStart = null,Object? periodEnd = null,Object? repeatCycle = null,Object? rollover = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_BudgetOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,walletId: freezed == walletId ? _self.walletId : walletId // ignore: cast_nullable_to_non_nullable
as String?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,periodStart: null == periodStart ? _self.periodStart : periodStart // ignore: cast_nullable_to_non_nullable
as String,periodEnd: null == periodEnd ? _self.periodEnd : periodEnd // ignore: cast_nullable_to_non_nullable
as String,repeatCycle: null == repeatCycle ? _self.repeatCycle : repeatCycle // ignore: cast_nullable_to_non_nullable
as RepeatCycle,rollover: null == rollover ? _self.rollover : rollover // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$BudgetProgressOut {

@JsonKey(name: 'spent') String get spent;@JsonKey(name: 'limit') String get limit;@JsonKey(name: 'percent') double get percent;@JsonKey(name: 'remaining') String get remaining;@JsonKey(name: 'currency') String get currency;@JsonKey(name: 'periodStart') String get periodStart;@JsonKey(name: 'periodEnd') String get periodEnd;
/// Create a copy of BudgetProgressOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BudgetProgressOutCopyWith<BudgetProgressOut> get copyWith => _$BudgetProgressOutCopyWithImpl<BudgetProgressOut>(this as BudgetProgressOut, _$identity);

  /// Serializes this BudgetProgressOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BudgetProgressOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BudgetProgressOut&&(identical(other.spent, _this.spent) || other.spent == _this.spent)&&(identical(other.limit, _this.limit) || other.limit == _this.limit)&&(identical(other.percent, _this.percent) || other.percent == _this.percent)&&(identical(other.remaining, _this.remaining) || other.remaining == _this.remaining)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.periodStart, _this.periodStart) || other.periodStart == _this.periodStart)&&(identical(other.periodEnd, _this.periodEnd) || other.periodEnd == _this.periodEnd));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BudgetProgressOut;
  return Object.hash(runtimeType,_this.spent,_this.limit,_this.percent,_this.remaining,_this.currency,_this.periodStart,_this.periodEnd);
}

@override
String toString() {
  final _this = this as BudgetProgressOut;
  return 'BudgetProgressOut(spent: ${_this.spent}, limit: ${_this.limit}, percent: ${_this.percent}, remaining: ${_this.remaining}, currency: ${_this.currency}, periodStart: ${_this.periodStart}, periodEnd: ${_this.periodEnd})';
}


}

/// @nodoc
abstract mixin class $BudgetProgressOutCopyWith<$Res>  {
  factory $BudgetProgressOutCopyWith(BudgetProgressOut value, $Res Function(BudgetProgressOut) _then) = _$BudgetProgressOutCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'spent') String spent,@JsonKey(name: 'limit') String limit,@JsonKey(name: 'percent') double percent,@JsonKey(name: 'remaining') String remaining,@JsonKey(name: 'currency') String currency,@JsonKey(name: 'periodStart') String periodStart,@JsonKey(name: 'periodEnd') String periodEnd
});




}
/// @nodoc
class _$BudgetProgressOutCopyWithImpl<$Res>
    implements $BudgetProgressOutCopyWith<$Res> {
  _$BudgetProgressOutCopyWithImpl(this._self, this._then);

  final BudgetProgressOut _self;
  final $Res Function(BudgetProgressOut) _then;

/// Create a copy of BudgetProgressOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? spent = null,Object? limit = null,Object? percent = null,Object? remaining = null,Object? currency = null,Object? periodStart = null,Object? periodEnd = null,}) {
  return _then(BudgetProgressOut(
spent: null == spent ? _self.spent : spent // ignore: cast_nullable_to_non_nullable
as String,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as String,percent: null == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as double,remaining: null == remaining ? _self.remaining : remaining // ignore: cast_nullable_to_non_nullable
as String,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,periodStart: null == periodStart ? _self.periodStart : periodStart // ignore: cast_nullable_to_non_nullable
as String,periodEnd: null == periodEnd ? _self.periodEnd : periodEnd // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BudgetProgressOut].
extension BudgetProgressOutPatterns on BudgetProgressOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BudgetProgressOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BudgetProgressOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BudgetProgressOut value)  $default,){
final _that = this;
switch (_that) {
case _BudgetProgressOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BudgetProgressOut value)?  $default,){
final _that = this;
switch (_that) {
case _BudgetProgressOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'spent')  String spent, @JsonKey(name: 'limit')  String limit, @JsonKey(name: 'percent')  double percent, @JsonKey(name: 'remaining')  String remaining, @JsonKey(name: 'currency')  String currency, @JsonKey(name: 'periodStart')  String periodStart, @JsonKey(name: 'periodEnd')  String periodEnd)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BudgetProgressOut() when $default != null:
return $default(_that.spent,_that.limit,_that.percent,_that.remaining,_that.currency,_that.periodStart,_that.periodEnd);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'spent')  String spent, @JsonKey(name: 'limit')  String limit, @JsonKey(name: 'percent')  double percent, @JsonKey(name: 'remaining')  String remaining, @JsonKey(name: 'currency')  String currency, @JsonKey(name: 'periodStart')  String periodStart, @JsonKey(name: 'periodEnd')  String periodEnd)  $default,) {final _that = this;
switch (_that) {
case _BudgetProgressOut():
return $default(_that.spent,_that.limit,_that.percent,_that.remaining,_that.currency,_that.periodStart,_that.periodEnd);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'spent')  String spent, @JsonKey(name: 'limit')  String limit, @JsonKey(name: 'percent')  double percent, @JsonKey(name: 'remaining')  String remaining, @JsonKey(name: 'currency')  String currency, @JsonKey(name: 'periodStart')  String periodStart, @JsonKey(name: 'periodEnd')  String periodEnd)?  $default,) {final _that = this;
switch (_that) {
case _BudgetProgressOut() when $default != null:
return $default(_that.spent,_that.limit,_that.percent,_that.remaining,_that.currency,_that.periodStart,_that.periodEnd);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BudgetProgressOut implements BudgetProgressOut {
  const _BudgetProgressOut({@JsonKey(name: 'spent') required this.spent, @JsonKey(name: 'limit') required this.limit, @JsonKey(name: 'percent') required this.percent, @JsonKey(name: 'remaining') required this.remaining, @JsonKey(name: 'currency') required this.currency, @JsonKey(name: 'periodStart') required this.periodStart, @JsonKey(name: 'periodEnd') required this.periodEnd});
  factory _BudgetProgressOut.fromJson(Map<String, dynamic> json) => _$BudgetProgressOutFromJson(json);

@override@JsonKey(name: 'spent') final  String spent;
@override@JsonKey(name: 'limit') final  String limit;
@override@JsonKey(name: 'percent') final  double percent;
@override@JsonKey(name: 'remaining') final  String remaining;
@override@JsonKey(name: 'currency') final  String currency;
@override@JsonKey(name: 'periodStart') final  String periodStart;
@override@JsonKey(name: 'periodEnd') final  String periodEnd;

/// Create a copy of BudgetProgressOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BudgetProgressOutCopyWith<_BudgetProgressOut> get copyWith => __$BudgetProgressOutCopyWithImpl<_BudgetProgressOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BudgetProgressOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BudgetProgressOut&&(identical(other.spent, spent) || other.spent == spent)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.percent, percent) || other.percent == percent)&&(identical(other.remaining, remaining) || other.remaining == remaining)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.periodStart, periodStart) || other.periodStart == periodStart)&&(identical(other.periodEnd, periodEnd) || other.periodEnd == periodEnd));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,spent,limit,percent,remaining,currency,periodStart,periodEnd);
}

@override
String toString() {
    return 'BudgetProgressOut(spent: $spent, limit: $limit, percent: $percent, remaining: $remaining, currency: $currency, periodStart: $periodStart, periodEnd: $periodEnd)';
}


}

/// @nodoc
abstract mixin class _$BudgetProgressOutCopyWith<$Res> implements $BudgetProgressOutCopyWith<$Res> {
  factory _$BudgetProgressOutCopyWith(_BudgetProgressOut value, $Res Function(_BudgetProgressOut) _then) = __$BudgetProgressOutCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'spent') String spent,@JsonKey(name: 'limit') String limit,@JsonKey(name: 'percent') double percent,@JsonKey(name: 'remaining') String remaining,@JsonKey(name: 'currency') String currency,@JsonKey(name: 'periodStart') String periodStart,@JsonKey(name: 'periodEnd') String periodEnd
});




}
/// @nodoc
class __$BudgetProgressOutCopyWithImpl<$Res>
    implements _$BudgetProgressOutCopyWith<$Res> {
  __$BudgetProgressOutCopyWithImpl(this._self, this._then);

  final _BudgetProgressOut _self;
  final $Res Function(_BudgetProgressOut) _then;

/// Create a copy of BudgetProgressOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? spent = null,Object? limit = null,Object? percent = null,Object? remaining = null,Object? currency = null,Object? periodStart = null,Object? periodEnd = null,}) {
  return _then(_BudgetProgressOut(
spent: null == spent ? _self.spent : spent // ignore: cast_nullable_to_non_nullable
as String,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as String,percent: null == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as double,remaining: null == remaining ? _self.remaining : remaining // ignore: cast_nullable_to_non_nullable
as String,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,periodStart: null == periodStart ? _self.periodStart : periodStart // ignore: cast_nullable_to_non_nullable
as String,periodEnd: null == periodEnd ? _self.periodEnd : periodEnd // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ExchangeRateOut {

@JsonKey(name: 'from_currency') String get fromCurrency;@JsonKey(name: 'to_currency') String get toCurrency; String get rate;@JsonKey(name: 'source_name') String get sourceName;@JsonKey(name: 'fetched_at_ms') int get fetchedAtMs;@JsonKey(name: 'is_custom') bool get isCustom;
/// Create a copy of ExchangeRateOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExchangeRateOutCopyWith<ExchangeRateOut> get copyWith => _$ExchangeRateOutCopyWithImpl<ExchangeRateOut>(this as ExchangeRateOut, _$identity);

  /// Serializes this ExchangeRateOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExchangeRateOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExchangeRateOut&&(identical(other.fromCurrency, _this.fromCurrency) || other.fromCurrency == _this.fromCurrency)&&(identical(other.toCurrency, _this.toCurrency) || other.toCurrency == _this.toCurrency)&&(identical(other.rate, _this.rate) || other.rate == _this.rate)&&(identical(other.sourceName, _this.sourceName) || other.sourceName == _this.sourceName)&&(identical(other.fetchedAtMs, _this.fetchedAtMs) || other.fetchedAtMs == _this.fetchedAtMs)&&(identical(other.isCustom, _this.isCustom) || other.isCustom == _this.isCustom));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExchangeRateOut;
  return Object.hash(runtimeType,_this.fromCurrency,_this.toCurrency,_this.rate,_this.sourceName,_this.fetchedAtMs,_this.isCustom);
}

@override
String toString() {
  final _this = this as ExchangeRateOut;
  return 'ExchangeRateOut(fromCurrency: ${_this.fromCurrency}, toCurrency: ${_this.toCurrency}, rate: ${_this.rate}, sourceName: ${_this.sourceName}, fetchedAtMs: ${_this.fetchedAtMs}, isCustom: ${_this.isCustom})';
}


}

/// @nodoc
abstract mixin class $ExchangeRateOutCopyWith<$Res>  {
  factory $ExchangeRateOutCopyWith(ExchangeRateOut value, $Res Function(ExchangeRateOut) _then) = _$ExchangeRateOutCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'from_currency') String fromCurrency,@JsonKey(name: 'to_currency') String toCurrency, String rate,@JsonKey(name: 'source_name') String sourceName,@JsonKey(name: 'fetched_at_ms') int fetchedAtMs,@JsonKey(name: 'is_custom') bool isCustom
});




}
/// @nodoc
class _$ExchangeRateOutCopyWithImpl<$Res>
    implements $ExchangeRateOutCopyWith<$Res> {
  _$ExchangeRateOutCopyWithImpl(this._self, this._then);

  final ExchangeRateOut _self;
  final $Res Function(ExchangeRateOut) _then;

/// Create a copy of ExchangeRateOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fromCurrency = null,Object? toCurrency = null,Object? rate = null,Object? sourceName = null,Object? fetchedAtMs = null,Object? isCustom = null,}) {
  return _then(ExchangeRateOut(
fromCurrency: null == fromCurrency ? _self.fromCurrency : fromCurrency // ignore: cast_nullable_to_non_nullable
as String,toCurrency: null == toCurrency ? _self.toCurrency : toCurrency // ignore: cast_nullable_to_non_nullable
as String,rate: null == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as String,sourceName: null == sourceName ? _self.sourceName : sourceName // ignore: cast_nullable_to_non_nullable
as String,fetchedAtMs: null == fetchedAtMs ? _self.fetchedAtMs : fetchedAtMs // ignore: cast_nullable_to_non_nullable
as int,isCustom: null == isCustom ? _self.isCustom : isCustom // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ExchangeRateOut].
extension ExchangeRateOutPatterns on ExchangeRateOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExchangeRateOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExchangeRateOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExchangeRateOut value)  $default,){
final _that = this;
switch (_that) {
case _ExchangeRateOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExchangeRateOut value)?  $default,){
final _that = this;
switch (_that) {
case _ExchangeRateOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'from_currency')  String fromCurrency, @JsonKey(name: 'to_currency')  String toCurrency,  String rate, @JsonKey(name: 'source_name')  String sourceName, @JsonKey(name: 'fetched_at_ms')  int fetchedAtMs, @JsonKey(name: 'is_custom')  bool isCustom)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExchangeRateOut() when $default != null:
return $default(_that.fromCurrency,_that.toCurrency,_that.rate,_that.sourceName,_that.fetchedAtMs,_that.isCustom);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'from_currency')  String fromCurrency, @JsonKey(name: 'to_currency')  String toCurrency,  String rate, @JsonKey(name: 'source_name')  String sourceName, @JsonKey(name: 'fetched_at_ms')  int fetchedAtMs, @JsonKey(name: 'is_custom')  bool isCustom)  $default,) {final _that = this;
switch (_that) {
case _ExchangeRateOut():
return $default(_that.fromCurrency,_that.toCurrency,_that.rate,_that.sourceName,_that.fetchedAtMs,_that.isCustom);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'from_currency')  String fromCurrency, @JsonKey(name: 'to_currency')  String toCurrency,  String rate, @JsonKey(name: 'source_name')  String sourceName, @JsonKey(name: 'fetched_at_ms')  int fetchedAtMs, @JsonKey(name: 'is_custom')  bool isCustom)?  $default,) {final _that = this;
switch (_that) {
case _ExchangeRateOut() when $default != null:
return $default(_that.fromCurrency,_that.toCurrency,_that.rate,_that.sourceName,_that.fetchedAtMs,_that.isCustom);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExchangeRateOut implements ExchangeRateOut {
  const _ExchangeRateOut({@JsonKey(name: 'from_currency') required this.fromCurrency, @JsonKey(name: 'to_currency') required this.toCurrency, required this.rate, @JsonKey(name: 'source_name') required this.sourceName, @JsonKey(name: 'fetched_at_ms') required this.fetchedAtMs, @JsonKey(name: 'is_custom') required this.isCustom});
  factory _ExchangeRateOut.fromJson(Map<String, dynamic> json) => _$ExchangeRateOutFromJson(json);

@override@JsonKey(name: 'from_currency') final  String fromCurrency;
@override@JsonKey(name: 'to_currency') final  String toCurrency;
@override final  String rate;
@override@JsonKey(name: 'source_name') final  String sourceName;
@override@JsonKey(name: 'fetched_at_ms') final  int fetchedAtMs;
@override@JsonKey(name: 'is_custom') final  bool isCustom;

/// Create a copy of ExchangeRateOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExchangeRateOutCopyWith<_ExchangeRateOut> get copyWith => __$ExchangeRateOutCopyWithImpl<_ExchangeRateOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExchangeRateOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExchangeRateOut&&(identical(other.fromCurrency, fromCurrency) || other.fromCurrency == fromCurrency)&&(identical(other.toCurrency, toCurrency) || other.toCurrency == toCurrency)&&(identical(other.rate, rate) || other.rate == rate)&&(identical(other.sourceName, sourceName) || other.sourceName == sourceName)&&(identical(other.fetchedAtMs, fetchedAtMs) || other.fetchedAtMs == fetchedAtMs)&&(identical(other.isCustom, isCustom) || other.isCustom == isCustom));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,fromCurrency,toCurrency,rate,sourceName,fetchedAtMs,isCustom);
}

@override
String toString() {
    return 'ExchangeRateOut(fromCurrency: $fromCurrency, toCurrency: $toCurrency, rate: $rate, sourceName: $sourceName, fetchedAtMs: $fetchedAtMs, isCustom: $isCustom)';
}


}

/// @nodoc
abstract mixin class _$ExchangeRateOutCopyWith<$Res> implements $ExchangeRateOutCopyWith<$Res> {
  factory _$ExchangeRateOutCopyWith(_ExchangeRateOut value, $Res Function(_ExchangeRateOut) _then) = __$ExchangeRateOutCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'from_currency') String fromCurrency,@JsonKey(name: 'to_currency') String toCurrency, String rate,@JsonKey(name: 'source_name') String sourceName,@JsonKey(name: 'fetched_at_ms') int fetchedAtMs,@JsonKey(name: 'is_custom') bool isCustom
});




}
/// @nodoc
class __$ExchangeRateOutCopyWithImpl<$Res>
    implements _$ExchangeRateOutCopyWith<$Res> {
  __$ExchangeRateOutCopyWithImpl(this._self, this._then);

  final _ExchangeRateOut _self;
  final $Res Function(_ExchangeRateOut) _then;

/// Create a copy of ExchangeRateOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fromCurrency = null,Object? toCurrency = null,Object? rate = null,Object? sourceName = null,Object? fetchedAtMs = null,Object? isCustom = null,}) {
  return _then(_ExchangeRateOut(
fromCurrency: null == fromCurrency ? _self.fromCurrency : fromCurrency // ignore: cast_nullable_to_non_nullable
as String,toCurrency: null == toCurrency ? _self.toCurrency : toCurrency // ignore: cast_nullable_to_non_nullable
as String,rate: null == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as String,sourceName: null == sourceName ? _self.sourceName : sourceName // ignore: cast_nullable_to_non_nullable
as String,fetchedAtMs: null == fetchedAtMs ? _self.fetchedAtMs : fetchedAtMs // ignore: cast_nullable_to_non_nullable
as int,isCustom: null == isCustom ? _self.isCustom : isCustom // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$RateFetchResult {

 String get source; int get count; String? get error;
/// Create a copy of RateFetchResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RateFetchResultCopyWith<RateFetchResult> get copyWith => _$RateFetchResultCopyWithImpl<RateFetchResult>(this as RateFetchResult, _$identity);

  /// Serializes this RateFetchResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RateFetchResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RateFetchResult&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.count, _this.count) || other.count == _this.count)&&(identical(other.error, _this.error) || other.error == _this.error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RateFetchResult;
  return Object.hash(runtimeType,_this.source,_this.count,_this.error);
}

@override
String toString() {
  final _this = this as RateFetchResult;
  return 'RateFetchResult(source: ${_this.source}, count: ${_this.count}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $RateFetchResultCopyWith<$Res>  {
  factory $RateFetchResultCopyWith(RateFetchResult value, $Res Function(RateFetchResult) _then) = _$RateFetchResultCopyWithImpl;
@useResult
$Res call({
 String source, int count, String? error
});




}
/// @nodoc
class _$RateFetchResultCopyWithImpl<$Res>
    implements $RateFetchResultCopyWith<$Res> {
  _$RateFetchResultCopyWithImpl(this._self, this._then);

  final RateFetchResult _self;
  final $Res Function(RateFetchResult) _then;

/// Create a copy of RateFetchResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? source = null,Object? count = null,Object? error = freezed,}) {
  return _then(RateFetchResult(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [RateFetchResult].
extension RateFetchResultPatterns on RateFetchResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RateFetchResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RateFetchResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RateFetchResult value)  $default,){
final _that = this;
switch (_that) {
case _RateFetchResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RateFetchResult value)?  $default,){
final _that = this;
switch (_that) {
case _RateFetchResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String source,  int count,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RateFetchResult() when $default != null:
return $default(_that.source,_that.count,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String source,  int count,  String? error)  $default,) {final _that = this;
switch (_that) {
case _RateFetchResult():
return $default(_that.source,_that.count,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String source,  int count,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _RateFetchResult() when $default != null:
return $default(_that.source,_that.count,_that.error);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RateFetchResult implements RateFetchResult {
  const _RateFetchResult({required this.source, required this.count, this.error});
  factory _RateFetchResult.fromJson(Map<String, dynamic> json) => _$RateFetchResultFromJson(json);

@override final  String source;
@override final  int count;
@override final  String? error;

/// Create a copy of RateFetchResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RateFetchResultCopyWith<_RateFetchResult> get copyWith => __$RateFetchResultCopyWithImpl<_RateFetchResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RateFetchResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RateFetchResult&&(identical(other.source, source) || other.source == source)&&(identical(other.count, count) || other.count == count)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,source,count,error);
}

@override
String toString() {
    return 'RateFetchResult(source: $source, count: $count, error: $error)';
}


}

/// @nodoc
abstract mixin class _$RateFetchResultCopyWith<$Res> implements $RateFetchResultCopyWith<$Res> {
  factory _$RateFetchResultCopyWith(_RateFetchResult value, $Res Function(_RateFetchResult) _then) = __$RateFetchResultCopyWithImpl;
@override @useResult
$Res call({
 String source, int count, String? error
});




}
/// @nodoc
class __$RateFetchResultCopyWithImpl<$Res>
    implements _$RateFetchResultCopyWith<$Res> {
  __$RateFetchResultCopyWithImpl(this._self, this._then);

  final _RateFetchResult _self;
  final $Res Function(_RateFetchResult) _then;

/// Create a copy of RateFetchResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? source = null,Object? count = null,Object? error = freezed,}) {
  return _then(_RateFetchResult(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SetExchangeRateRequest {

 String get rate;
/// Create a copy of SetExchangeRateRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SetExchangeRateRequestCopyWith<SetExchangeRateRequest> get copyWith => _$SetExchangeRateRequestCopyWithImpl<SetExchangeRateRequest>(this as SetExchangeRateRequest, _$identity);

  /// Serializes this SetExchangeRateRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SetExchangeRateRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SetExchangeRateRequest&&(identical(other.rate, _this.rate) || other.rate == _this.rate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SetExchangeRateRequest;
  return Object.hash(runtimeType,_this.rate);
}

@override
String toString() {
  final _this = this as SetExchangeRateRequest;
  return 'SetExchangeRateRequest(rate: ${_this.rate})';
}


}

/// @nodoc
abstract mixin class $SetExchangeRateRequestCopyWith<$Res>  {
  factory $SetExchangeRateRequestCopyWith(SetExchangeRateRequest value, $Res Function(SetExchangeRateRequest) _then) = _$SetExchangeRateRequestCopyWithImpl;
@useResult
$Res call({
 String rate
});




}
/// @nodoc
class _$SetExchangeRateRequestCopyWithImpl<$Res>
    implements $SetExchangeRateRequestCopyWith<$Res> {
  _$SetExchangeRateRequestCopyWithImpl(this._self, this._then);

  final SetExchangeRateRequest _self;
  final $Res Function(SetExchangeRateRequest) _then;

/// Create a copy of SetExchangeRateRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rate = null,}) {
  return _then(SetExchangeRateRequest(
rate: null == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SetExchangeRateRequest].
extension SetExchangeRateRequestPatterns on SetExchangeRateRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SetExchangeRateRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SetExchangeRateRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SetExchangeRateRequest value)  $default,){
final _that = this;
switch (_that) {
case _SetExchangeRateRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SetExchangeRateRequest value)?  $default,){
final _that = this;
switch (_that) {
case _SetExchangeRateRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String rate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SetExchangeRateRequest() when $default != null:
return $default(_that.rate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String rate)  $default,) {final _that = this;
switch (_that) {
case _SetExchangeRateRequest():
return $default(_that.rate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String rate)?  $default,) {final _that = this;
switch (_that) {
case _SetExchangeRateRequest() when $default != null:
return $default(_that.rate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SetExchangeRateRequest implements SetExchangeRateRequest {
  const _SetExchangeRateRequest({required this.rate});
  factory _SetExchangeRateRequest.fromJson(Map<String, dynamic> json) => _$SetExchangeRateRequestFromJson(json);

@override final  String rate;

/// Create a copy of SetExchangeRateRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetExchangeRateRequestCopyWith<_SetExchangeRateRequest> get copyWith => __$SetExchangeRateRequestCopyWithImpl<_SetExchangeRateRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SetExchangeRateRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetExchangeRateRequest&&(identical(other.rate, rate) || other.rate == rate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,rate);
}

@override
String toString() {
    return 'SetExchangeRateRequest(rate: $rate)';
}


}

/// @nodoc
abstract mixin class _$SetExchangeRateRequestCopyWith<$Res> implements $SetExchangeRateRequestCopyWith<$Res> {
  factory _$SetExchangeRateRequestCopyWith(_SetExchangeRateRequest value, $Res Function(_SetExchangeRateRequest) _then) = __$SetExchangeRateRequestCopyWithImpl;
@override @useResult
$Res call({
 String rate
});




}
/// @nodoc
class __$SetExchangeRateRequestCopyWithImpl<$Res>
    implements _$SetExchangeRateRequestCopyWith<$Res> {
  __$SetExchangeRateRequestCopyWithImpl(this._self, this._then);

  final _SetExchangeRateRequest _self;
  final $Res Function(_SetExchangeRateRequest) _then;

/// Create a copy of SetExchangeRateRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rate = null,}) {
  return _then(_SetExchangeRateRequest(
rate: null == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ExchangeRateHistoryQuery {

@JsonKey(name: 'fromCurrency') String get fromCurrency;@JsonKey(name: 'toCurrency') String get toCurrency; ExchangeRateHistoryRange get range;
/// Create a copy of ExchangeRateHistoryQuery
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExchangeRateHistoryQueryCopyWith<ExchangeRateHistoryQuery> get copyWith => _$ExchangeRateHistoryQueryCopyWithImpl<ExchangeRateHistoryQuery>(this as ExchangeRateHistoryQuery, _$identity);

  /// Serializes this ExchangeRateHistoryQuery to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExchangeRateHistoryQuery;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExchangeRateHistoryQuery&&(identical(other.fromCurrency, _this.fromCurrency) || other.fromCurrency == _this.fromCurrency)&&(identical(other.toCurrency, _this.toCurrency) || other.toCurrency == _this.toCurrency)&&(identical(other.range, _this.range) || other.range == _this.range));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExchangeRateHistoryQuery;
  return Object.hash(runtimeType,_this.fromCurrency,_this.toCurrency,_this.range);
}

@override
String toString() {
  final _this = this as ExchangeRateHistoryQuery;
  return 'ExchangeRateHistoryQuery(fromCurrency: ${_this.fromCurrency}, toCurrency: ${_this.toCurrency}, range: ${_this.range})';
}


}

/// @nodoc
abstract mixin class $ExchangeRateHistoryQueryCopyWith<$Res>  {
  factory $ExchangeRateHistoryQueryCopyWith(ExchangeRateHistoryQuery value, $Res Function(ExchangeRateHistoryQuery) _then) = _$ExchangeRateHistoryQueryCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'fromCurrency') String fromCurrency,@JsonKey(name: 'toCurrency') String toCurrency, ExchangeRateHistoryRange range
});




}
/// @nodoc
class _$ExchangeRateHistoryQueryCopyWithImpl<$Res>
    implements $ExchangeRateHistoryQueryCopyWith<$Res> {
  _$ExchangeRateHistoryQueryCopyWithImpl(this._self, this._then);

  final ExchangeRateHistoryQuery _self;
  final $Res Function(ExchangeRateHistoryQuery) _then;

/// Create a copy of ExchangeRateHistoryQuery
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fromCurrency = null,Object? toCurrency = null,Object? range = null,}) {
  return _then(ExchangeRateHistoryQuery(
fromCurrency: null == fromCurrency ? _self.fromCurrency : fromCurrency // ignore: cast_nullable_to_non_nullable
as String,toCurrency: null == toCurrency ? _self.toCurrency : toCurrency // ignore: cast_nullable_to_non_nullable
as String,range: null == range ? _self.range : range // ignore: cast_nullable_to_non_nullable
as ExchangeRateHistoryRange,
  ));
}

}


/// Adds pattern-matching-related methods to [ExchangeRateHistoryQuery].
extension ExchangeRateHistoryQueryPatterns on ExchangeRateHistoryQuery {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExchangeRateHistoryQuery value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExchangeRateHistoryQuery() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExchangeRateHistoryQuery value)  $default,){
final _that = this;
switch (_that) {
case _ExchangeRateHistoryQuery():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExchangeRateHistoryQuery value)?  $default,){
final _that = this;
switch (_that) {
case _ExchangeRateHistoryQuery() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'fromCurrency')  String fromCurrency, @JsonKey(name: 'toCurrency')  String toCurrency,  ExchangeRateHistoryRange range)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExchangeRateHistoryQuery() when $default != null:
return $default(_that.fromCurrency,_that.toCurrency,_that.range);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'fromCurrency')  String fromCurrency, @JsonKey(name: 'toCurrency')  String toCurrency,  ExchangeRateHistoryRange range)  $default,) {final _that = this;
switch (_that) {
case _ExchangeRateHistoryQuery():
return $default(_that.fromCurrency,_that.toCurrency,_that.range);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'fromCurrency')  String fromCurrency, @JsonKey(name: 'toCurrency')  String toCurrency,  ExchangeRateHistoryRange range)?  $default,) {final _that = this;
switch (_that) {
case _ExchangeRateHistoryQuery() when $default != null:
return $default(_that.fromCurrency,_that.toCurrency,_that.range);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExchangeRateHistoryQuery extends ExchangeRateHistoryQuery {
  const _ExchangeRateHistoryQuery({@JsonKey(name: 'fromCurrency') required this.fromCurrency, @JsonKey(name: 'toCurrency') required this.toCurrency, this.range = ExchangeRateHistoryRange.d7}): super._();
  factory _ExchangeRateHistoryQuery.fromJson(Map<String, dynamic> json) => _$ExchangeRateHistoryQueryFromJson(json);

@override@JsonKey(name: 'fromCurrency') final  String fromCurrency;
@override@JsonKey(name: 'toCurrency') final  String toCurrency;
@override@JsonKey() final  ExchangeRateHistoryRange range;

/// Create a copy of ExchangeRateHistoryQuery
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExchangeRateHistoryQueryCopyWith<_ExchangeRateHistoryQuery> get copyWith => __$ExchangeRateHistoryQueryCopyWithImpl<_ExchangeRateHistoryQuery>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExchangeRateHistoryQueryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExchangeRateHistoryQuery&&(identical(other.fromCurrency, fromCurrency) || other.fromCurrency == fromCurrency)&&(identical(other.toCurrency, toCurrency) || other.toCurrency == toCurrency)&&(identical(other.range, range) || other.range == range));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,fromCurrency,toCurrency,range);
}

@override
String toString() {
    return 'ExchangeRateHistoryQuery(fromCurrency: $fromCurrency, toCurrency: $toCurrency, range: $range)';
}


}

/// @nodoc
abstract mixin class _$ExchangeRateHistoryQueryCopyWith<$Res> implements $ExchangeRateHistoryQueryCopyWith<$Res> {
  factory _$ExchangeRateHistoryQueryCopyWith(_ExchangeRateHistoryQuery value, $Res Function(_ExchangeRateHistoryQuery) _then) = __$ExchangeRateHistoryQueryCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'fromCurrency') String fromCurrency,@JsonKey(name: 'toCurrency') String toCurrency, ExchangeRateHistoryRange range
});




}
/// @nodoc
class __$ExchangeRateHistoryQueryCopyWithImpl<$Res>
    implements _$ExchangeRateHistoryQueryCopyWith<$Res> {
  __$ExchangeRateHistoryQueryCopyWithImpl(this._self, this._then);

  final _ExchangeRateHistoryQuery _self;
  final $Res Function(_ExchangeRateHistoryQuery) _then;

/// Create a copy of ExchangeRateHistoryQuery
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fromCurrency = null,Object? toCurrency = null,Object? range = null,}) {
  return _then(_ExchangeRateHistoryQuery(
fromCurrency: null == fromCurrency ? _self.fromCurrency : fromCurrency // ignore: cast_nullable_to_non_nullable
as String,toCurrency: null == toCurrency ? _self.toCurrency : toCurrency // ignore: cast_nullable_to_non_nullable
as String,range: null == range ? _self.range : range // ignore: cast_nullable_to_non_nullable
as ExchangeRateHistoryRange,
  ));
}


}


/// @nodoc
mixin _$RateHistoryOut {

 String get id;@JsonKey(fromJson: _flexibleIntFromJson) int get rate;@JsonKey(name: 'sourceName') String get sourceName;@JsonKey(name: 'fetchedAtMs', fromJson: _flexibleIntFromJson) int get fetchedAtMs;@JsonKey(name: 'deltaPct') double get deltaPct;
/// Create a copy of RateHistoryOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RateHistoryOutCopyWith<RateHistoryOut> get copyWith => _$RateHistoryOutCopyWithImpl<RateHistoryOut>(this as RateHistoryOut, _$identity);

  /// Serializes this RateHistoryOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RateHistoryOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RateHistoryOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.rate, _this.rate) || other.rate == _this.rate)&&(identical(other.sourceName, _this.sourceName) || other.sourceName == _this.sourceName)&&(identical(other.fetchedAtMs, _this.fetchedAtMs) || other.fetchedAtMs == _this.fetchedAtMs)&&(identical(other.deltaPct, _this.deltaPct) || other.deltaPct == _this.deltaPct));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RateHistoryOut;
  return Object.hash(runtimeType,_this.id,_this.rate,_this.sourceName,_this.fetchedAtMs,_this.deltaPct);
}

@override
String toString() {
  final _this = this as RateHistoryOut;
  return 'RateHistoryOut(id: ${_this.id}, rate: ${_this.rate}, sourceName: ${_this.sourceName}, fetchedAtMs: ${_this.fetchedAtMs}, deltaPct: ${_this.deltaPct})';
}


}

/// @nodoc
abstract mixin class $RateHistoryOutCopyWith<$Res>  {
  factory $RateHistoryOutCopyWith(RateHistoryOut value, $Res Function(RateHistoryOut) _then) = _$RateHistoryOutCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(fromJson: _flexibleIntFromJson) int rate,@JsonKey(name: 'sourceName') String sourceName,@JsonKey(name: 'fetchedAtMs', fromJson: _flexibleIntFromJson) int fetchedAtMs,@JsonKey(name: 'deltaPct') double deltaPct
});




}
/// @nodoc
class _$RateHistoryOutCopyWithImpl<$Res>
    implements $RateHistoryOutCopyWith<$Res> {
  _$RateHistoryOutCopyWithImpl(this._self, this._then);

  final RateHistoryOut _self;
  final $Res Function(RateHistoryOut) _then;

/// Create a copy of RateHistoryOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? rate = null,Object? sourceName = null,Object? fetchedAtMs = null,Object? deltaPct = null,}) {
  return _then(RateHistoryOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,rate: null == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as int,sourceName: null == sourceName ? _self.sourceName : sourceName // ignore: cast_nullable_to_non_nullable
as String,fetchedAtMs: null == fetchedAtMs ? _self.fetchedAtMs : fetchedAtMs // ignore: cast_nullable_to_non_nullable
as int,deltaPct: null == deltaPct ? _self.deltaPct : deltaPct // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [RateHistoryOut].
extension RateHistoryOutPatterns on RateHistoryOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RateHistoryOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RateHistoryOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RateHistoryOut value)  $default,){
final _that = this;
switch (_that) {
case _RateHistoryOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RateHistoryOut value)?  $default,){
final _that = this;
switch (_that) {
case _RateHistoryOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: _flexibleIntFromJson)  int rate, @JsonKey(name: 'sourceName')  String sourceName, @JsonKey(name: 'fetchedAtMs', fromJson: _flexibleIntFromJson)  int fetchedAtMs, @JsonKey(name: 'deltaPct')  double deltaPct)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RateHistoryOut() when $default != null:
return $default(_that.id,_that.rate,_that.sourceName,_that.fetchedAtMs,_that.deltaPct);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(fromJson: _flexibleIntFromJson)  int rate, @JsonKey(name: 'sourceName')  String sourceName, @JsonKey(name: 'fetchedAtMs', fromJson: _flexibleIntFromJson)  int fetchedAtMs, @JsonKey(name: 'deltaPct')  double deltaPct)  $default,) {final _that = this;
switch (_that) {
case _RateHistoryOut():
return $default(_that.id,_that.rate,_that.sourceName,_that.fetchedAtMs,_that.deltaPct);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(fromJson: _flexibleIntFromJson)  int rate, @JsonKey(name: 'sourceName')  String sourceName, @JsonKey(name: 'fetchedAtMs', fromJson: _flexibleIntFromJson)  int fetchedAtMs, @JsonKey(name: 'deltaPct')  double deltaPct)?  $default,) {final _that = this;
switch (_that) {
case _RateHistoryOut() when $default != null:
return $default(_that.id,_that.rate,_that.sourceName,_that.fetchedAtMs,_that.deltaPct);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RateHistoryOut implements RateHistoryOut {
  const _RateHistoryOut({required this.id, @JsonKey(fromJson: _flexibleIntFromJson) required this.rate, @JsonKey(name: 'sourceName') required this.sourceName, @JsonKey(name: 'fetchedAtMs', fromJson: _flexibleIntFromJson) required this.fetchedAtMs, @JsonKey(name: 'deltaPct') required this.deltaPct});
  factory _RateHistoryOut.fromJson(Map<String, dynamic> json) => _$RateHistoryOutFromJson(json);

@override final  String id;
@override@JsonKey(fromJson: _flexibleIntFromJson) final  int rate;
@override@JsonKey(name: 'sourceName') final  String sourceName;
@override@JsonKey(name: 'fetchedAtMs', fromJson: _flexibleIntFromJson) final  int fetchedAtMs;
@override@JsonKey(name: 'deltaPct') final  double deltaPct;

/// Create a copy of RateHistoryOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RateHistoryOutCopyWith<_RateHistoryOut> get copyWith => __$RateHistoryOutCopyWithImpl<_RateHistoryOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RateHistoryOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RateHistoryOut&&(identical(other.id, id) || other.id == id)&&(identical(other.rate, rate) || other.rate == rate)&&(identical(other.sourceName, sourceName) || other.sourceName == sourceName)&&(identical(other.fetchedAtMs, fetchedAtMs) || other.fetchedAtMs == fetchedAtMs)&&(identical(other.deltaPct, deltaPct) || other.deltaPct == deltaPct));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,rate,sourceName,fetchedAtMs,deltaPct);
}

@override
String toString() {
    return 'RateHistoryOut(id: $id, rate: $rate, sourceName: $sourceName, fetchedAtMs: $fetchedAtMs, deltaPct: $deltaPct)';
}


}

/// @nodoc
abstract mixin class _$RateHistoryOutCopyWith<$Res> implements $RateHistoryOutCopyWith<$Res> {
  factory _$RateHistoryOutCopyWith(_RateHistoryOut value, $Res Function(_RateHistoryOut) _then) = __$RateHistoryOutCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(fromJson: _flexibleIntFromJson) int rate,@JsonKey(name: 'sourceName') String sourceName,@JsonKey(name: 'fetchedAtMs', fromJson: _flexibleIntFromJson) int fetchedAtMs,@JsonKey(name: 'deltaPct') double deltaPct
});




}
/// @nodoc
class __$RateHistoryOutCopyWithImpl<$Res>
    implements _$RateHistoryOutCopyWith<$Res> {
  __$RateHistoryOutCopyWithImpl(this._self, this._then);

  final _RateHistoryOut _self;
  final $Res Function(_RateHistoryOut) _then;

/// Create a copy of RateHistoryOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? rate = null,Object? sourceName = null,Object? fetchedAtMs = null,Object? deltaPct = null,}) {
  return _then(_RateHistoryOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,rate: null == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as int,sourceName: null == sourceName ? _self.sourceName : sourceName // ignore: cast_nullable_to_non_nullable
as String,fetchedAtMs: null == fetchedAtMs ? _self.fetchedAtMs : fetchedAtMs // ignore: cast_nullable_to_non_nullable
as int,deltaPct: null == deltaPct ? _self.deltaPct : deltaPct // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$ParsedRowOut {

@JsonKey(readValue: _parsedRowValue) int get date;@JsonKey(readValue: _parsedRowValue) double get amount;@JsonKey(readValue: _parsedRowValue) String get currency;@JsonKey(readValue: _parsedRowValue) String get description;@JsonKey(readValue: _parsedRowValue) String get type;@JsonKey(readValue: _parsedRowValue) String get hash;@JsonKey(readValue: _parsedRowValue) String get comment;@JsonKey(readValue: _parsedRowValue) String get categoryName;
/// Create a copy of ParsedRowOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParsedRowOutCopyWith<ParsedRowOut> get copyWith => _$ParsedRowOutCopyWithImpl<ParsedRowOut>(this as ParsedRowOut, _$identity);

  /// Serializes this ParsedRowOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ParsedRowOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParsedRowOut&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.hash, _this.hash) || other.hash == _this.hash)&&(identical(other.comment, _this.comment) || other.comment == _this.comment)&&(identical(other.categoryName, _this.categoryName) || other.categoryName == _this.categoryName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ParsedRowOut;
  return Object.hash(runtimeType,_this.date,_this.amount,_this.currency,_this.description,_this.type,_this.hash,_this.comment,_this.categoryName);
}

@override
String toString() {
  final _this = this as ParsedRowOut;
  return 'ParsedRowOut(date: ${_this.date}, amount: ${_this.amount}, currency: ${_this.currency}, description: ${_this.description}, type: ${_this.type}, hash: ${_this.hash}, comment: ${_this.comment}, categoryName: ${_this.categoryName})';
}


}

/// @nodoc
abstract mixin class $ParsedRowOutCopyWith<$Res>  {
  factory $ParsedRowOutCopyWith(ParsedRowOut value, $Res Function(ParsedRowOut) _then) = _$ParsedRowOutCopyWithImpl;
@useResult
$Res call({
@JsonKey(readValue: _parsedRowValue) int date,@JsonKey(readValue: _parsedRowValue) double amount,@JsonKey(readValue: _parsedRowValue) String currency,@JsonKey(readValue: _parsedRowValue) String description,@JsonKey(readValue: _parsedRowValue) String type,@JsonKey(readValue: _parsedRowValue) String hash,@JsonKey(readValue: _parsedRowValue) String comment,@JsonKey(readValue: _parsedRowValue) String categoryName
});




}
/// @nodoc
class _$ParsedRowOutCopyWithImpl<$Res>
    implements $ParsedRowOutCopyWith<$Res> {
  _$ParsedRowOutCopyWithImpl(this._self, this._then);

  final ParsedRowOut _self;
  final $Res Function(ParsedRowOut) _then;

/// Create a copy of ParsedRowOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? amount = null,Object? currency = null,Object? description = null,Object? type = null,Object? hash = null,Object? comment = null,Object? categoryName = null,}) {
  return _then(ParsedRowOut(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,hash: null == hash ? _self.hash : hash // ignore: cast_nullable_to_non_nullable
as String,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,categoryName: null == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ParsedRowOut].
extension ParsedRowOutPatterns on ParsedRowOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParsedRowOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParsedRowOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParsedRowOut value)  $default,){
final _that = this;
switch (_that) {
case _ParsedRowOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParsedRowOut value)?  $default,){
final _that = this;
switch (_that) {
case _ParsedRowOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(readValue: _parsedRowValue)  int date, @JsonKey(readValue: _parsedRowValue)  double amount, @JsonKey(readValue: _parsedRowValue)  String currency, @JsonKey(readValue: _parsedRowValue)  String description, @JsonKey(readValue: _parsedRowValue)  String type, @JsonKey(readValue: _parsedRowValue)  String hash, @JsonKey(readValue: _parsedRowValue)  String comment, @JsonKey(readValue: _parsedRowValue)  String categoryName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ParsedRowOut() when $default != null:
return $default(_that.date,_that.amount,_that.currency,_that.description,_that.type,_that.hash,_that.comment,_that.categoryName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(readValue: _parsedRowValue)  int date, @JsonKey(readValue: _parsedRowValue)  double amount, @JsonKey(readValue: _parsedRowValue)  String currency, @JsonKey(readValue: _parsedRowValue)  String description, @JsonKey(readValue: _parsedRowValue)  String type, @JsonKey(readValue: _parsedRowValue)  String hash, @JsonKey(readValue: _parsedRowValue)  String comment, @JsonKey(readValue: _parsedRowValue)  String categoryName)  $default,) {final _that = this;
switch (_that) {
case _ParsedRowOut():
return $default(_that.date,_that.amount,_that.currency,_that.description,_that.type,_that.hash,_that.comment,_that.categoryName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(readValue: _parsedRowValue)  int date, @JsonKey(readValue: _parsedRowValue)  double amount, @JsonKey(readValue: _parsedRowValue)  String currency, @JsonKey(readValue: _parsedRowValue)  String description, @JsonKey(readValue: _parsedRowValue)  String type, @JsonKey(readValue: _parsedRowValue)  String hash, @JsonKey(readValue: _parsedRowValue)  String comment, @JsonKey(readValue: _parsedRowValue)  String categoryName)?  $default,) {final _that = this;
switch (_that) {
case _ParsedRowOut() when $default != null:
return $default(_that.date,_that.amount,_that.currency,_that.description,_that.type,_that.hash,_that.comment,_that.categoryName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ParsedRowOut implements ParsedRowOut {
  const _ParsedRowOut({@JsonKey(readValue: _parsedRowValue) required this.date, @JsonKey(readValue: _parsedRowValue) required this.amount, @JsonKey(readValue: _parsedRowValue) this.currency = '', @JsonKey(readValue: _parsedRowValue) this.description = '', @JsonKey(readValue: _parsedRowValue) this.type = '', @JsonKey(readValue: _parsedRowValue) this.hash = '', @JsonKey(readValue: _parsedRowValue) this.comment = '', @JsonKey(readValue: _parsedRowValue) this.categoryName = ''});
  factory _ParsedRowOut.fromJson(Map<String, dynamic> json) => _$ParsedRowOutFromJson(json);

@override@JsonKey(readValue: _parsedRowValue) final  int date;
@override@JsonKey(readValue: _parsedRowValue) final  double amount;
@override@JsonKey(readValue: _parsedRowValue) final  String currency;
@override@JsonKey(readValue: _parsedRowValue) final  String description;
@override@JsonKey(readValue: _parsedRowValue) final  String type;
@override@JsonKey(readValue: _parsedRowValue) final  String hash;
@override@JsonKey(readValue: _parsedRowValue) final  String comment;
@override@JsonKey(readValue: _parsedRowValue) final  String categoryName;

/// Create a copy of ParsedRowOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParsedRowOutCopyWith<_ParsedRowOut> get copyWith => __$ParsedRowOutCopyWithImpl<_ParsedRowOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ParsedRowOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParsedRowOut&&(identical(other.date, date) || other.date == date)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.description, description) || other.description == description)&&(identical(other.type, type) || other.type == type)&&(identical(other.hash, hash) || other.hash == hash)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,amount,currency,description,type,hash,comment,categoryName);
}

@override
String toString() {
    return 'ParsedRowOut(date: $date, amount: $amount, currency: $currency, description: $description, type: $type, hash: $hash, comment: $comment, categoryName: $categoryName)';
}


}

/// @nodoc
abstract mixin class _$ParsedRowOutCopyWith<$Res> implements $ParsedRowOutCopyWith<$Res> {
  factory _$ParsedRowOutCopyWith(_ParsedRowOut value, $Res Function(_ParsedRowOut) _then) = __$ParsedRowOutCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(readValue: _parsedRowValue) int date,@JsonKey(readValue: _parsedRowValue) double amount,@JsonKey(readValue: _parsedRowValue) String currency,@JsonKey(readValue: _parsedRowValue) String description,@JsonKey(readValue: _parsedRowValue) String type,@JsonKey(readValue: _parsedRowValue) String hash,@JsonKey(readValue: _parsedRowValue) String comment,@JsonKey(readValue: _parsedRowValue) String categoryName
});




}
/// @nodoc
class __$ParsedRowOutCopyWithImpl<$Res>
    implements _$ParsedRowOutCopyWith<$Res> {
  __$ParsedRowOutCopyWithImpl(this._self, this._then);

  final _ParsedRowOut _self;
  final $Res Function(_ParsedRowOut) _then;

/// Create a copy of ParsedRowOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? amount = null,Object? currency = null,Object? description = null,Object? type = null,Object? hash = null,Object? comment = null,Object? categoryName = null,}) {
  return _then(_ParsedRowOut(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,hash: null == hash ? _self.hash : hash // ignore: cast_nullable_to_non_nullable
as String,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,categoryName: null == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ImportPreviewResponse {

@JsonKey(name: 'total_rows') int get totalRows; List<ParsedRowOut> get rows;
/// Create a copy of ImportPreviewResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportPreviewResponseCopyWith<ImportPreviewResponse> get copyWith => _$ImportPreviewResponseCopyWithImpl<ImportPreviewResponse>(this as ImportPreviewResponse, _$identity);

  /// Serializes this ImportPreviewResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ImportPreviewResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportPreviewResponse&&(identical(other.totalRows, _this.totalRows) || other.totalRows == _this.totalRows)&&const DeepCollectionEquality().equals(other.rows, _this.rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ImportPreviewResponse;
  return Object.hash(runtimeType,_this.totalRows,const DeepCollectionEquality().hash(_this.rows));
}

@override
String toString() {
  final _this = this as ImportPreviewResponse;
  return 'ImportPreviewResponse(totalRows: ${_this.totalRows}, rows: ${_this.rows})';
}


}

/// @nodoc
abstract mixin class $ImportPreviewResponseCopyWith<$Res>  {
  factory $ImportPreviewResponseCopyWith(ImportPreviewResponse value, $Res Function(ImportPreviewResponse) _then) = _$ImportPreviewResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'total_rows') int totalRows, List<ParsedRowOut> rows
});




}
/// @nodoc
class _$ImportPreviewResponseCopyWithImpl<$Res>
    implements $ImportPreviewResponseCopyWith<$Res> {
  _$ImportPreviewResponseCopyWithImpl(this._self, this._then);

  final ImportPreviewResponse _self;
  final $Res Function(ImportPreviewResponse) _then;

/// Create a copy of ImportPreviewResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalRows = null,Object? rows = null,}) {
  return _then(ImportPreviewResponse(
totalRows: null == totalRows ? _self.totalRows : totalRows // ignore: cast_nullable_to_non_nullable
as int,rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<ParsedRowOut>,
  ));
}

}


/// Adds pattern-matching-related methods to [ImportPreviewResponse].
extension ImportPreviewResponsePatterns on ImportPreviewResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportPreviewResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportPreviewResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportPreviewResponse value)  $default,){
final _that = this;
switch (_that) {
case _ImportPreviewResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportPreviewResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ImportPreviewResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'total_rows')  int totalRows,  List<ParsedRowOut> rows)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportPreviewResponse() when $default != null:
return $default(_that.totalRows,_that.rows);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'total_rows')  int totalRows,  List<ParsedRowOut> rows)  $default,) {final _that = this;
switch (_that) {
case _ImportPreviewResponse():
return $default(_that.totalRows,_that.rows);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'total_rows')  int totalRows,  List<ParsedRowOut> rows)?  $default,) {final _that = this;
switch (_that) {
case _ImportPreviewResponse() when $default != null:
return $default(_that.totalRows,_that.rows);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ImportPreviewResponse implements ImportPreviewResponse {
  const _ImportPreviewResponse({@JsonKey(name: 'total_rows') required this.totalRows,  List<ParsedRowOut> rows = const <ParsedRowOut>[]}): _rows = rows;
  factory _ImportPreviewResponse.fromJson(Map<String, dynamic> json) => _$ImportPreviewResponseFromJson(json);

@override@JsonKey(name: 'total_rows') final  int totalRows;
 final  List<ParsedRowOut> _rows;
@override@JsonKey() List<ParsedRowOut> get rows {
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rows);
}


/// Create a copy of ImportPreviewResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportPreviewResponseCopyWith<_ImportPreviewResponse> get copyWith => __$ImportPreviewResponseCopyWithImpl<_ImportPreviewResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImportPreviewResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportPreviewResponse&&(identical(other.totalRows, totalRows) || other.totalRows == totalRows)&&const DeepCollectionEquality().equals(other.rows, _rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,totalRows,const DeepCollectionEquality().hash(_rows));
}

@override
String toString() {
    return 'ImportPreviewResponse(totalRows: $totalRows, rows: $rows)';
}


}

/// @nodoc
abstract mixin class _$ImportPreviewResponseCopyWith<$Res> implements $ImportPreviewResponseCopyWith<$Res> {
  factory _$ImportPreviewResponseCopyWith(_ImportPreviewResponse value, $Res Function(_ImportPreviewResponse) _then) = __$ImportPreviewResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'total_rows') int totalRows, List<ParsedRowOut> rows
});




}
/// @nodoc
class __$ImportPreviewResponseCopyWithImpl<$Res>
    implements _$ImportPreviewResponseCopyWith<$Res> {
  __$ImportPreviewResponseCopyWithImpl(this._self, this._then);

  final _ImportPreviewResponse _self;
  final $Res Function(_ImportPreviewResponse) _then;

/// Create a copy of ImportPreviewResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalRows = null,Object? rows = null,}) {
  return _then(_ImportPreviewResponse(
totalRows: null == totalRows ? _self.totalRows : totalRows // ignore: cast_nullable_to_non_nullable
as int,rows: null == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<ParsedRowOut>,
  ));
}


}


/// @nodoc
mixin _$ImportResult {

 int get inserted; int get skipped; int get failed;
/// Create a copy of ImportResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportResultCopyWith<ImportResult> get copyWith => _$ImportResultCopyWithImpl<ImportResult>(this as ImportResult, _$identity);

  /// Serializes this ImportResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ImportResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportResult&&(identical(other.inserted, _this.inserted) || other.inserted == _this.inserted)&&(identical(other.skipped, _this.skipped) || other.skipped == _this.skipped)&&(identical(other.failed, _this.failed) || other.failed == _this.failed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ImportResult;
  return Object.hash(runtimeType,_this.inserted,_this.skipped,_this.failed);
}

@override
String toString() {
  final _this = this as ImportResult;
  return 'ImportResult(inserted: ${_this.inserted}, skipped: ${_this.skipped}, failed: ${_this.failed})';
}


}

/// @nodoc
abstract mixin class $ImportResultCopyWith<$Res>  {
  factory $ImportResultCopyWith(ImportResult value, $Res Function(ImportResult) _then) = _$ImportResultCopyWithImpl;
@useResult
$Res call({
 int inserted, int skipped, int failed
});




}
/// @nodoc
class _$ImportResultCopyWithImpl<$Res>
    implements $ImportResultCopyWith<$Res> {
  _$ImportResultCopyWithImpl(this._self, this._then);

  final ImportResult _self;
  final $Res Function(ImportResult) _then;

/// Create a copy of ImportResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? inserted = null,Object? skipped = null,Object? failed = null,}) {
  return _then(ImportResult(
inserted: null == inserted ? _self.inserted : inserted // ignore: cast_nullable_to_non_nullable
as int,skipped: null == skipped ? _self.skipped : skipped // ignore: cast_nullable_to_non_nullable
as int,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ImportResult].
extension ImportResultPatterns on ImportResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportResult value)  $default,){
final _that = this;
switch (_that) {
case _ImportResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportResult value)?  $default,){
final _that = this;
switch (_that) {
case _ImportResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int inserted,  int skipped,  int failed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportResult() when $default != null:
return $default(_that.inserted,_that.skipped,_that.failed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int inserted,  int skipped,  int failed)  $default,) {final _that = this;
switch (_that) {
case _ImportResult():
return $default(_that.inserted,_that.skipped,_that.failed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int inserted,  int skipped,  int failed)?  $default,) {final _that = this;
switch (_that) {
case _ImportResult() when $default != null:
return $default(_that.inserted,_that.skipped,_that.failed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ImportResult implements ImportResult {
  const _ImportResult({this.inserted = 0, this.skipped = 0, this.failed = 0});
  factory _ImportResult.fromJson(Map<String, dynamic> json) => _$ImportResultFromJson(json);

@override@JsonKey() final  int inserted;
@override@JsonKey() final  int skipped;
@override@JsonKey() final  int failed;

/// Create a copy of ImportResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportResultCopyWith<_ImportResult> get copyWith => __$ImportResultCopyWithImpl<_ImportResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImportResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportResult&&(identical(other.inserted, inserted) || other.inserted == inserted)&&(identical(other.skipped, skipped) || other.skipped == skipped)&&(identical(other.failed, failed) || other.failed == failed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,inserted,skipped,failed);
}

@override
String toString() {
    return 'ImportResult(inserted: $inserted, skipped: $skipped, failed: $failed)';
}


}

/// @nodoc
abstract mixin class _$ImportResultCopyWith<$Res> implements $ImportResultCopyWith<$Res> {
  factory _$ImportResultCopyWith(_ImportResult value, $Res Function(_ImportResult) _then) = __$ImportResultCopyWithImpl;
@override @useResult
$Res call({
 int inserted, int skipped, int failed
});




}
/// @nodoc
class __$ImportResultCopyWithImpl<$Res>
    implements _$ImportResultCopyWith<$Res> {
  __$ImportResultCopyWithImpl(this._self, this._then);

  final _ImportResult _self;
  final $Res Function(_ImportResult) _then;

/// Create a copy of ImportResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? inserted = null,Object? skipped = null,Object? failed = null,}) {
  return _then(_ImportResult(
inserted: null == inserted ? _self.inserted : inserted // ignore: cast_nullable_to_non_nullable
as int,skipped: null == skipped ? _self.skipped : skipped // ignore: cast_nullable_to_non_nullable
as int,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ImportBatchOut {

 String get id;@JsonKey(name: 'filename') String get filename;@JsonKey(name: 'format') String get format;@JsonKey(name: 'rowCount') int get rowCount;@JsonKey(name: 'importedAtMs', fromJson: _int64StringFromJson) String get importedAtMs;@JsonKey(name: 'notes') String get notes;
/// Create a copy of ImportBatchOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportBatchOutCopyWith<ImportBatchOut> get copyWith => _$ImportBatchOutCopyWithImpl<ImportBatchOut>(this as ImportBatchOut, _$identity);

  /// Serializes this ImportBatchOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ImportBatchOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportBatchOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.filename, _this.filename) || other.filename == _this.filename)&&(identical(other.format, _this.format) || other.format == _this.format)&&(identical(other.rowCount, _this.rowCount) || other.rowCount == _this.rowCount)&&(identical(other.importedAtMs, _this.importedAtMs) || other.importedAtMs == _this.importedAtMs)&&(identical(other.notes, _this.notes) || other.notes == _this.notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ImportBatchOut;
  return Object.hash(runtimeType,_this.id,_this.filename,_this.format,_this.rowCount,_this.importedAtMs,_this.notes);
}

@override
String toString() {
  final _this = this as ImportBatchOut;
  return 'ImportBatchOut(id: ${_this.id}, filename: ${_this.filename}, format: ${_this.format}, rowCount: ${_this.rowCount}, importedAtMs: ${_this.importedAtMs}, notes: ${_this.notes})';
}


}

/// @nodoc
abstract mixin class $ImportBatchOutCopyWith<$Res>  {
  factory $ImportBatchOutCopyWith(ImportBatchOut value, $Res Function(ImportBatchOut) _then) = _$ImportBatchOutCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'filename') String filename,@JsonKey(name: 'format') String format,@JsonKey(name: 'rowCount') int rowCount,@JsonKey(name: 'importedAtMs', fromJson: _int64StringFromJson) String importedAtMs,@JsonKey(name: 'notes') String notes
});




}
/// @nodoc
class _$ImportBatchOutCopyWithImpl<$Res>
    implements $ImportBatchOutCopyWith<$Res> {
  _$ImportBatchOutCopyWithImpl(this._self, this._then);

  final ImportBatchOut _self;
  final $Res Function(ImportBatchOut) _then;

/// Create a copy of ImportBatchOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? filename = null,Object? format = null,Object? rowCount = null,Object? importedAtMs = null,Object? notes = null,}) {
  return _then(ImportBatchOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,rowCount: null == rowCount ? _self.rowCount : rowCount // ignore: cast_nullable_to_non_nullable
as int,importedAtMs: null == importedAtMs ? _self.importedAtMs : importedAtMs // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ImportBatchOut].
extension ImportBatchOutPatterns on ImportBatchOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportBatchOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportBatchOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportBatchOut value)  $default,){
final _that = this;
switch (_that) {
case _ImportBatchOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportBatchOut value)?  $default,){
final _that = this;
switch (_that) {
case _ImportBatchOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'filename')  String filename, @JsonKey(name: 'format')  String format, @JsonKey(name: 'rowCount')  int rowCount, @JsonKey(name: 'importedAtMs', fromJson: _int64StringFromJson)  String importedAtMs, @JsonKey(name: 'notes')  String notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportBatchOut() when $default != null:
return $default(_that.id,_that.filename,_that.format,_that.rowCount,_that.importedAtMs,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'filename')  String filename, @JsonKey(name: 'format')  String format, @JsonKey(name: 'rowCount')  int rowCount, @JsonKey(name: 'importedAtMs', fromJson: _int64StringFromJson)  String importedAtMs, @JsonKey(name: 'notes')  String notes)  $default,) {final _that = this;
switch (_that) {
case _ImportBatchOut():
return $default(_that.id,_that.filename,_that.format,_that.rowCount,_that.importedAtMs,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'filename')  String filename, @JsonKey(name: 'format')  String format, @JsonKey(name: 'rowCount')  int rowCount, @JsonKey(name: 'importedAtMs', fromJson: _int64StringFromJson)  String importedAtMs, @JsonKey(name: 'notes')  String notes)?  $default,) {final _that = this;
switch (_that) {
case _ImportBatchOut() when $default != null:
return $default(_that.id,_that.filename,_that.format,_that.rowCount,_that.importedAtMs,_that.notes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ImportBatchOut implements ImportBatchOut {
  const _ImportBatchOut({required this.id, @JsonKey(name: 'filename') this.filename = '', @JsonKey(name: 'format') this.format = '', @JsonKey(name: 'rowCount') this.rowCount = 0, @JsonKey(name: 'importedAtMs', fromJson: _int64StringFromJson) this.importedAtMs = '0', @JsonKey(name: 'notes') this.notes = ''});
  factory _ImportBatchOut.fromJson(Map<String, dynamic> json) => _$ImportBatchOutFromJson(json);

@override final  String id;
@override@JsonKey(name: 'filename') final  String filename;
@override@JsonKey(name: 'format') final  String format;
@override@JsonKey(name: 'rowCount') final  int rowCount;
@override@JsonKey(name: 'importedAtMs', fromJson: _int64StringFromJson) final  String importedAtMs;
@override@JsonKey(name: 'notes') final  String notes;

/// Create a copy of ImportBatchOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportBatchOutCopyWith<_ImportBatchOut> get copyWith => __$ImportBatchOutCopyWithImpl<_ImportBatchOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImportBatchOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportBatchOut&&(identical(other.id, id) || other.id == id)&&(identical(other.filename, filename) || other.filename == filename)&&(identical(other.format, format) || other.format == format)&&(identical(other.rowCount, rowCount) || other.rowCount == rowCount)&&(identical(other.importedAtMs, importedAtMs) || other.importedAtMs == importedAtMs)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,filename,format,rowCount,importedAtMs,notes);
}

@override
String toString() {
    return 'ImportBatchOut(id: $id, filename: $filename, format: $format, rowCount: $rowCount, importedAtMs: $importedAtMs, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$ImportBatchOutCopyWith<$Res> implements $ImportBatchOutCopyWith<$Res> {
  factory _$ImportBatchOutCopyWith(_ImportBatchOut value, $Res Function(_ImportBatchOut) _then) = __$ImportBatchOutCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'filename') String filename,@JsonKey(name: 'format') String format,@JsonKey(name: 'rowCount') int rowCount,@JsonKey(name: 'importedAtMs', fromJson: _int64StringFromJson) String importedAtMs,@JsonKey(name: 'notes') String notes
});




}
/// @nodoc
class __$ImportBatchOutCopyWithImpl<$Res>
    implements _$ImportBatchOutCopyWith<$Res> {
  __$ImportBatchOutCopyWithImpl(this._self, this._then);

  final _ImportBatchOut _self;
  final $Res Function(_ImportBatchOut) _then;

/// Create a copy of ImportBatchOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? filename = null,Object? format = null,Object? rowCount = null,Object? importedAtMs = null,Object? notes = null,}) {
  return _then(_ImportBatchOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,rowCount: null == rowCount ? _self.rowCount : rowCount // ignore: cast_nullable_to_non_nullable
as int,importedAtMs: null == importedAtMs ? _self.importedAtMs : importedAtMs // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$DeletedCount {

 int get deleted;
/// Create a copy of DeletedCount
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeletedCountCopyWith<DeletedCount> get copyWith => _$DeletedCountCopyWithImpl<DeletedCount>(this as DeletedCount, _$identity);

  /// Serializes this DeletedCount to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DeletedCount;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeletedCount&&(identical(other.deleted, _this.deleted) || other.deleted == _this.deleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DeletedCount;
  return Object.hash(runtimeType,_this.deleted);
}

@override
String toString() {
  final _this = this as DeletedCount;
  return 'DeletedCount(deleted: ${_this.deleted})';
}


}

/// @nodoc
abstract mixin class $DeletedCountCopyWith<$Res>  {
  factory $DeletedCountCopyWith(DeletedCount value, $Res Function(DeletedCount) _then) = _$DeletedCountCopyWithImpl;
@useResult
$Res call({
 int deleted
});




}
/// @nodoc
class _$DeletedCountCopyWithImpl<$Res>
    implements $DeletedCountCopyWith<$Res> {
  _$DeletedCountCopyWithImpl(this._self, this._then);

  final DeletedCount _self;
  final $Res Function(DeletedCount) _then;

/// Create a copy of DeletedCount
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? deleted = null,}) {
  return _then(DeletedCount(
deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DeletedCount].
extension DeletedCountPatterns on DeletedCount {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeletedCount value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeletedCount() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeletedCount value)  $default,){
final _that = this;
switch (_that) {
case _DeletedCount():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeletedCount value)?  $default,){
final _that = this;
switch (_that) {
case _DeletedCount() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int deleted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeletedCount() when $default != null:
return $default(_that.deleted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int deleted)  $default,) {final _that = this;
switch (_that) {
case _DeletedCount():
return $default(_that.deleted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int deleted)?  $default,) {final _that = this;
switch (_that) {
case _DeletedCount() when $default != null:
return $default(_that.deleted);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DeletedCount implements DeletedCount {
  const _DeletedCount({this.deleted = 0});
  factory _DeletedCount.fromJson(Map<String, dynamic> json) => _$DeletedCountFromJson(json);

@override@JsonKey() final  int deleted;

/// Create a copy of DeletedCount
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeletedCountCopyWith<_DeletedCount> get copyWith => __$DeletedCountCopyWithImpl<_DeletedCount>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeletedCountToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeletedCount&&(identical(other.deleted, deleted) || other.deleted == deleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,deleted);
}

@override
String toString() {
    return 'DeletedCount(deleted: $deleted)';
}


}

/// @nodoc
abstract mixin class _$DeletedCountCopyWith<$Res> implements $DeletedCountCopyWith<$Res> {
  factory _$DeletedCountCopyWith(_DeletedCount value, $Res Function(_DeletedCount) _then) = __$DeletedCountCopyWithImpl;
@override @useResult
$Res call({
 int deleted
});




}
/// @nodoc
class __$DeletedCountCopyWithImpl<$Res>
    implements _$DeletedCountCopyWith<$Res> {
  __$DeletedCountCopyWithImpl(this._self, this._then);

  final _DeletedCount _self;
  final $Res Function(_DeletedCount) _then;

/// Create a copy of DeletedCount
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? deleted = null,}) {
  return _then(_DeletedCount(
deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ImportRuleOut {

 String get id;@JsonKey(name: 'payeePattern') String get payeePattern;@JsonKey(name: 'categoryId') String? get categoryId;@JsonKey(name: 'priority') int get priority;
/// Create a copy of ImportRuleOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportRuleOutCopyWith<ImportRuleOut> get copyWith => _$ImportRuleOutCopyWithImpl<ImportRuleOut>(this as ImportRuleOut, _$identity);

  /// Serializes this ImportRuleOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ImportRuleOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportRuleOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.payeePattern, _this.payeePattern) || other.payeePattern == _this.payeePattern)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.priority, _this.priority) || other.priority == _this.priority));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ImportRuleOut;
  return Object.hash(runtimeType,_this.id,_this.payeePattern,_this.categoryId,_this.priority);
}

@override
String toString() {
  final _this = this as ImportRuleOut;
  return 'ImportRuleOut(id: ${_this.id}, payeePattern: ${_this.payeePattern}, categoryId: ${_this.categoryId}, priority: ${_this.priority})';
}


}

/// @nodoc
abstract mixin class $ImportRuleOutCopyWith<$Res>  {
  factory $ImportRuleOutCopyWith(ImportRuleOut value, $Res Function(ImportRuleOut) _then) = _$ImportRuleOutCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'payeePattern') String payeePattern,@JsonKey(name: 'categoryId') String? categoryId,@JsonKey(name: 'priority') int priority
});




}
/// @nodoc
class _$ImportRuleOutCopyWithImpl<$Res>
    implements $ImportRuleOutCopyWith<$Res> {
  _$ImportRuleOutCopyWithImpl(this._self, this._then);

  final ImportRuleOut _self;
  final $Res Function(ImportRuleOut) _then;

/// Create a copy of ImportRuleOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? payeePattern = null,Object? categoryId = freezed,Object? priority = null,}) {
  return _then(ImportRuleOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,payeePattern: null == payeePattern ? _self.payeePattern : payeePattern // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ImportRuleOut].
extension ImportRuleOutPatterns on ImportRuleOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportRuleOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportRuleOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportRuleOut value)  $default,){
final _that = this;
switch (_that) {
case _ImportRuleOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportRuleOut value)?  $default,){
final _that = this;
switch (_that) {
case _ImportRuleOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'payeePattern')  String payeePattern, @JsonKey(name: 'categoryId')  String? categoryId, @JsonKey(name: 'priority')  int priority)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportRuleOut() when $default != null:
return $default(_that.id,_that.payeePattern,_that.categoryId,_that.priority);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'payeePattern')  String payeePattern, @JsonKey(name: 'categoryId')  String? categoryId, @JsonKey(name: 'priority')  int priority)  $default,) {final _that = this;
switch (_that) {
case _ImportRuleOut():
return $default(_that.id,_that.payeePattern,_that.categoryId,_that.priority);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'payeePattern')  String payeePattern, @JsonKey(name: 'categoryId')  String? categoryId, @JsonKey(name: 'priority')  int priority)?  $default,) {final _that = this;
switch (_that) {
case _ImportRuleOut() when $default != null:
return $default(_that.id,_that.payeePattern,_that.categoryId,_that.priority);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ImportRuleOut implements ImportRuleOut {
  const _ImportRuleOut({required this.id, @JsonKey(name: 'payeePattern') required this.payeePattern, @JsonKey(name: 'categoryId') this.categoryId, @JsonKey(name: 'priority') this.priority = 0});
  factory _ImportRuleOut.fromJson(Map<String, dynamic> json) => _$ImportRuleOutFromJson(json);

@override final  String id;
@override@JsonKey(name: 'payeePattern') final  String payeePattern;
@override@JsonKey(name: 'categoryId') final  String? categoryId;
@override@JsonKey(name: 'priority') final  int priority;

/// Create a copy of ImportRuleOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportRuleOutCopyWith<_ImportRuleOut> get copyWith => __$ImportRuleOutCopyWithImpl<_ImportRuleOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImportRuleOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportRuleOut&&(identical(other.id, id) || other.id == id)&&(identical(other.payeePattern, payeePattern) || other.payeePattern == payeePattern)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.priority, priority) || other.priority == priority));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,payeePattern,categoryId,priority);
}

@override
String toString() {
    return 'ImportRuleOut(id: $id, payeePattern: $payeePattern, categoryId: $categoryId, priority: $priority)';
}


}

/// @nodoc
abstract mixin class _$ImportRuleOutCopyWith<$Res> implements $ImportRuleOutCopyWith<$Res> {
  factory _$ImportRuleOutCopyWith(_ImportRuleOut value, $Res Function(_ImportRuleOut) _then) = __$ImportRuleOutCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'payeePattern') String payeePattern,@JsonKey(name: 'categoryId') String? categoryId,@JsonKey(name: 'priority') int priority
});




}
/// @nodoc
class __$ImportRuleOutCopyWithImpl<$Res>
    implements _$ImportRuleOutCopyWith<$Res> {
  __$ImportRuleOutCopyWithImpl(this._self, this._then);

  final _ImportRuleOut _self;
  final $Res Function(_ImportRuleOut) _then;

/// Create a copy of ImportRuleOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? payeePattern = null,Object? categoryId = freezed,Object? priority = null,}) {
  return _then(_ImportRuleOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,payeePattern: null == payeePattern ? _self.payeePattern : payeePattern // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ImportRuleCreate {

@JsonKey(name: 'payeePattern') String get payeePattern;@JsonKey(name: 'categoryId') String? get categoryId;@JsonKey(name: 'priority') int get priority;
/// Create a copy of ImportRuleCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportRuleCreateCopyWith<ImportRuleCreate> get copyWith => _$ImportRuleCreateCopyWithImpl<ImportRuleCreate>(this as ImportRuleCreate, _$identity);

  /// Serializes this ImportRuleCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ImportRuleCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportRuleCreate&&(identical(other.payeePattern, _this.payeePattern) || other.payeePattern == _this.payeePattern)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.priority, _this.priority) || other.priority == _this.priority));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ImportRuleCreate;
  return Object.hash(runtimeType,_this.payeePattern,_this.categoryId,_this.priority);
}

@override
String toString() {
  final _this = this as ImportRuleCreate;
  return 'ImportRuleCreate(payeePattern: ${_this.payeePattern}, categoryId: ${_this.categoryId}, priority: ${_this.priority})';
}


}

/// @nodoc
abstract mixin class $ImportRuleCreateCopyWith<$Res>  {
  factory $ImportRuleCreateCopyWith(ImportRuleCreate value, $Res Function(ImportRuleCreate) _then) = _$ImportRuleCreateCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'payeePattern') String payeePattern,@JsonKey(name: 'categoryId') String? categoryId,@JsonKey(name: 'priority') int priority
});




}
/// @nodoc
class _$ImportRuleCreateCopyWithImpl<$Res>
    implements $ImportRuleCreateCopyWith<$Res> {
  _$ImportRuleCreateCopyWithImpl(this._self, this._then);

  final ImportRuleCreate _self;
  final $Res Function(ImportRuleCreate) _then;

/// Create a copy of ImportRuleCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? payeePattern = null,Object? categoryId = freezed,Object? priority = null,}) {
  return _then(ImportRuleCreate(
payeePattern: null == payeePattern ? _self.payeePattern : payeePattern // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ImportRuleCreate].
extension ImportRuleCreatePatterns on ImportRuleCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportRuleCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportRuleCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportRuleCreate value)  $default,){
final _that = this;
switch (_that) {
case _ImportRuleCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportRuleCreate value)?  $default,){
final _that = this;
switch (_that) {
case _ImportRuleCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'payeePattern')  String payeePattern, @JsonKey(name: 'categoryId')  String? categoryId, @JsonKey(name: 'priority')  int priority)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportRuleCreate() when $default != null:
return $default(_that.payeePattern,_that.categoryId,_that.priority);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'payeePattern')  String payeePattern, @JsonKey(name: 'categoryId')  String? categoryId, @JsonKey(name: 'priority')  int priority)  $default,) {final _that = this;
switch (_that) {
case _ImportRuleCreate():
return $default(_that.payeePattern,_that.categoryId,_that.priority);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'payeePattern')  String payeePattern, @JsonKey(name: 'categoryId')  String? categoryId, @JsonKey(name: 'priority')  int priority)?  $default,) {final _that = this;
switch (_that) {
case _ImportRuleCreate() when $default != null:
return $default(_that.payeePattern,_that.categoryId,_that.priority);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ImportRuleCreate implements ImportRuleCreate {
  const _ImportRuleCreate({@JsonKey(name: 'payeePattern') required this.payeePattern, @JsonKey(name: 'categoryId') this.categoryId, @JsonKey(name: 'priority') required this.priority});
  factory _ImportRuleCreate.fromJson(Map<String, dynamic> json) => _$ImportRuleCreateFromJson(json);

@override@JsonKey(name: 'payeePattern') final  String payeePattern;
@override@JsonKey(name: 'categoryId') final  String? categoryId;
@override@JsonKey(name: 'priority') final  int priority;

/// Create a copy of ImportRuleCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportRuleCreateCopyWith<_ImportRuleCreate> get copyWith => __$ImportRuleCreateCopyWithImpl<_ImportRuleCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImportRuleCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportRuleCreate&&(identical(other.payeePattern, payeePattern) || other.payeePattern == payeePattern)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.priority, priority) || other.priority == priority));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,payeePattern,categoryId,priority);
}

@override
String toString() {
    return 'ImportRuleCreate(payeePattern: $payeePattern, categoryId: $categoryId, priority: $priority)';
}


}

/// @nodoc
abstract mixin class _$ImportRuleCreateCopyWith<$Res> implements $ImportRuleCreateCopyWith<$Res> {
  factory _$ImportRuleCreateCopyWith(_ImportRuleCreate value, $Res Function(_ImportRuleCreate) _then) = __$ImportRuleCreateCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'payeePattern') String payeePattern,@JsonKey(name: 'categoryId') String? categoryId,@JsonKey(name: 'priority') int priority
});




}
/// @nodoc
class __$ImportRuleCreateCopyWithImpl<$Res>
    implements _$ImportRuleCreateCopyWith<$Res> {
  __$ImportRuleCreateCopyWithImpl(this._self, this._then);

  final _ImportRuleCreate _self;
  final $Res Function(_ImportRuleCreate) _then;

/// Create a copy of ImportRuleCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? payeePattern = null,Object? categoryId = freezed,Object? priority = null,}) {
  return _then(_ImportRuleCreate(
payeePattern: null == payeePattern ? _self.payeePattern : payeePattern // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ImportRuleCreated {

 String get id;
/// Create a copy of ImportRuleCreated
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportRuleCreatedCopyWith<ImportRuleCreated> get copyWith => _$ImportRuleCreatedCopyWithImpl<ImportRuleCreated>(this as ImportRuleCreated, _$identity);

  /// Serializes this ImportRuleCreated to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ImportRuleCreated;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportRuleCreated&&(identical(other.id, _this.id) || other.id == _this.id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ImportRuleCreated;
  return Object.hash(runtimeType,_this.id);
}

@override
String toString() {
  final _this = this as ImportRuleCreated;
  return 'ImportRuleCreated(id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $ImportRuleCreatedCopyWith<$Res>  {
  factory $ImportRuleCreatedCopyWith(ImportRuleCreated value, $Res Function(ImportRuleCreated) _then) = _$ImportRuleCreatedCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$ImportRuleCreatedCopyWithImpl<$Res>
    implements $ImportRuleCreatedCopyWith<$Res> {
  _$ImportRuleCreatedCopyWithImpl(this._self, this._then);

  final ImportRuleCreated _self;
  final $Res Function(ImportRuleCreated) _then;

/// Create a copy of ImportRuleCreated
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,}) {
  return _then(ImportRuleCreated(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ImportRuleCreated].
extension ImportRuleCreatedPatterns on ImportRuleCreated {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportRuleCreated value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportRuleCreated() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportRuleCreated value)  $default,){
final _that = this;
switch (_that) {
case _ImportRuleCreated():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportRuleCreated value)?  $default,){
final _that = this;
switch (_that) {
case _ImportRuleCreated() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportRuleCreated() when $default != null:
return $default(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id)  $default,) {final _that = this;
switch (_that) {
case _ImportRuleCreated():
return $default(_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id)?  $default,) {final _that = this;
switch (_that) {
case _ImportRuleCreated() when $default != null:
return $default(_that.id);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ImportRuleCreated implements ImportRuleCreated {
  const _ImportRuleCreated({required this.id});
  factory _ImportRuleCreated.fromJson(Map<String, dynamic> json) => _$ImportRuleCreatedFromJson(json);

@override final  String id;

/// Create a copy of ImportRuleCreated
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportRuleCreatedCopyWith<_ImportRuleCreated> get copyWith => __$ImportRuleCreatedCopyWithImpl<_ImportRuleCreated>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImportRuleCreatedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportRuleCreated&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'ImportRuleCreated(id: $id)';
}


}

/// @nodoc
abstract mixin class _$ImportRuleCreatedCopyWith<$Res> implements $ImportRuleCreatedCopyWith<$Res> {
  factory _$ImportRuleCreatedCopyWith(_ImportRuleCreated value, $Res Function(_ImportRuleCreated) _then) = __$ImportRuleCreatedCopyWithImpl;
@override @useResult
$Res call({
 String id
});




}
/// @nodoc
class __$ImportRuleCreatedCopyWithImpl<$Res>
    implements _$ImportRuleCreatedCopyWith<$Res> {
  __$ImportRuleCreatedCopyWithImpl(this._self, this._then);

  final _ImportRuleCreated _self;
  final $Res Function(_ImportRuleCreated) _then;

/// Create a copy of ImportRuleCreated
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_ImportRuleCreated(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$StatsQuery {

 String get startTime; String get endTime; String? get accountId; String? get categoryId; List<String> get tagIds; TransactionType? get type; StatsGranularity? get granularity; int get fiscalYearStart;
/// Create a copy of StatsQuery
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatsQueryCopyWith<StatsQuery> get copyWith => _$StatsQueryCopyWithImpl<StatsQuery>(this as StatsQuery, _$identity);

  /// Serializes this StatsQuery to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StatsQuery;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatsQuery&&(identical(other.startTime, _this.startTime) || other.startTime == _this.startTime)&&(identical(other.endTime, _this.endTime) || other.endTime == _this.endTime)&&(identical(other.accountId, _this.accountId) || other.accountId == _this.accountId)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&const DeepCollectionEquality().equals(other.tagIds, _this.tagIds)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.granularity, _this.granularity) || other.granularity == _this.granularity)&&(identical(other.fiscalYearStart, _this.fiscalYearStart) || other.fiscalYearStart == _this.fiscalYearStart));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StatsQuery;
  return Object.hash(runtimeType,_this.startTime,_this.endTime,_this.accountId,_this.categoryId,const DeepCollectionEquality().hash(_this.tagIds),_this.type,_this.granularity,_this.fiscalYearStart);
}

@override
String toString() {
  final _this = this as StatsQuery;
  return 'StatsQuery(startTime: ${_this.startTime}, endTime: ${_this.endTime}, accountId: ${_this.accountId}, categoryId: ${_this.categoryId}, tagIds: ${_this.tagIds}, type: ${_this.type}, granularity: ${_this.granularity}, fiscalYearStart: ${_this.fiscalYearStart})';
}


}

/// @nodoc
abstract mixin class $StatsQueryCopyWith<$Res>  {
  factory $StatsQueryCopyWith(StatsQuery value, $Res Function(StatsQuery) _then) = _$StatsQueryCopyWithImpl;
@useResult
$Res call({
 String startTime, String endTime, String? accountId, String? categoryId, List<String> tagIds, TransactionType? type, StatsGranularity? granularity, int fiscalYearStart
});




}
/// @nodoc
class _$StatsQueryCopyWithImpl<$Res>
    implements $StatsQueryCopyWith<$Res> {
  _$StatsQueryCopyWithImpl(this._self, this._then);

  final StatsQuery _self;
  final $Res Function(StatsQuery) _then;

/// Create a copy of StatsQuery
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? startTime = null,Object? endTime = null,Object? accountId = freezed,Object? categoryId = freezed,Object? tagIds = null,Object? type = freezed,Object? granularity = freezed,Object? fiscalYearStart = null,}) {
  return _then(StatsQuery(
startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as String,accountId: freezed == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,tagIds: null == tagIds ? _self.tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as List<String>,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType?,granularity: freezed == granularity ? _self.granularity : granularity // ignore: cast_nullable_to_non_nullable
as StatsGranularity?,fiscalYearStart: null == fiscalYearStart ? _self.fiscalYearStart : fiscalYearStart // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StatsQuery].
extension StatsQueryPatterns on StatsQuery {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatsQuery value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatsQuery() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatsQuery value)  $default,){
final _that = this;
switch (_that) {
case _StatsQuery():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatsQuery value)?  $default,){
final _that = this;
switch (_that) {
case _StatsQuery() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String startTime,  String endTime,  String? accountId,  String? categoryId,  List<String> tagIds,  TransactionType? type,  StatsGranularity? granularity,  int fiscalYearStart)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatsQuery() when $default != null:
return $default(_that.startTime,_that.endTime,_that.accountId,_that.categoryId,_that.tagIds,_that.type,_that.granularity,_that.fiscalYearStart);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String startTime,  String endTime,  String? accountId,  String? categoryId,  List<String> tagIds,  TransactionType? type,  StatsGranularity? granularity,  int fiscalYearStart)  $default,) {final _that = this;
switch (_that) {
case _StatsQuery():
return $default(_that.startTime,_that.endTime,_that.accountId,_that.categoryId,_that.tagIds,_that.type,_that.granularity,_that.fiscalYearStart);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String startTime,  String endTime,  String? accountId,  String? categoryId,  List<String> tagIds,  TransactionType? type,  StatsGranularity? granularity,  int fiscalYearStart)?  $default,) {final _that = this;
switch (_that) {
case _StatsQuery() when $default != null:
return $default(_that.startTime,_that.endTime,_that.accountId,_that.categoryId,_that.tagIds,_that.type,_that.granularity,_that.fiscalYearStart);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StatsQuery extends StatsQuery {
  const _StatsQuery({this.startTime = '0', this.endTime = '0', this.accountId, this.categoryId,  List<String> tagIds = const <String>[], this.type, this.granularity, this.fiscalYearStart = 0}): _tagIds = tagIds,super._();
  factory _StatsQuery.fromJson(Map<String, dynamic> json) => _$StatsQueryFromJson(json);

@override@JsonKey() final  String startTime;
@override@JsonKey() final  String endTime;
@override final  String? accountId;
@override final  String? categoryId;
 final  List<String> _tagIds;
@override@JsonKey() List<String> get tagIds {
  if (_tagIds is EqualUnmodifiableListView) return _tagIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tagIds);
}

@override final  TransactionType? type;
@override final  StatsGranularity? granularity;
@override@JsonKey() final  int fiscalYearStart;

/// Create a copy of StatsQuery
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatsQueryCopyWith<_StatsQuery> get copyWith => __$StatsQueryCopyWithImpl<_StatsQuery>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StatsQueryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatsQuery&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&const DeepCollectionEquality().equals(other.tagIds, _tagIds)&&(identical(other.type, type) || other.type == type)&&(identical(other.granularity, granularity) || other.granularity == granularity)&&(identical(other.fiscalYearStart, fiscalYearStart) || other.fiscalYearStart == fiscalYearStart));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,startTime,endTime,accountId,categoryId,const DeepCollectionEquality().hash(_tagIds),type,granularity,fiscalYearStart);
}

@override
String toString() {
    return 'StatsQuery(startTime: $startTime, endTime: $endTime, accountId: $accountId, categoryId: $categoryId, tagIds: $tagIds, type: $type, granularity: $granularity, fiscalYearStart: $fiscalYearStart)';
}


}

/// @nodoc
abstract mixin class _$StatsQueryCopyWith<$Res> implements $StatsQueryCopyWith<$Res> {
  factory _$StatsQueryCopyWith(_StatsQuery value, $Res Function(_StatsQuery) _then) = __$StatsQueryCopyWithImpl;
@override @useResult
$Res call({
 String startTime, String endTime, String? accountId, String? categoryId, List<String> tagIds, TransactionType? type, StatsGranularity? granularity, int fiscalYearStart
});




}
/// @nodoc
class __$StatsQueryCopyWithImpl<$Res>
    implements _$StatsQueryCopyWith<$Res> {
  __$StatsQueryCopyWithImpl(this._self, this._then);

  final _StatsQuery _self;
  final $Res Function(_StatsQuery) _then;

/// Create a copy of StatsQuery
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? startTime = null,Object? endTime = null,Object? accountId = freezed,Object? categoryId = freezed,Object? tagIds = null,Object? type = freezed,Object? granularity = freezed,Object? fiscalYearStart = null,}) {
  return _then(_StatsQuery(
startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as String,accountId: freezed == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,tagIds: null == tagIds ? _self._tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as List<String>,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType?,granularity: freezed == granularity ? _self.granularity : granularity // ignore: cast_nullable_to_non_nullable
as StatsGranularity?,fiscalYearStart: null == fiscalYearStart ? _self.fiscalYearStart : fiscalYearStart // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$CategoryStatRow {

@JsonKey(name: 'categoryId') String get categoryId;@JsonKey(name: 'categoryName') String get categoryName;@JsonKey(name: 'color') String get color;@JsonKey(name: 'amount') String get amount;@JsonKey(name: 'currency') String get currency;
/// Create a copy of CategoryStatRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryStatRowCopyWith<CategoryStatRow> get copyWith => _$CategoryStatRowCopyWithImpl<CategoryStatRow>(this as CategoryStatRow, _$identity);

  /// Serializes this CategoryStatRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CategoryStatRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryStatRow&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.categoryName, _this.categoryName) || other.categoryName == _this.categoryName)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.currency, _this.currency) || other.currency == _this.currency));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CategoryStatRow;
  return Object.hash(runtimeType,_this.categoryId,_this.categoryName,_this.color,_this.amount,_this.currency);
}

@override
String toString() {
  final _this = this as CategoryStatRow;
  return 'CategoryStatRow(categoryId: ${_this.categoryId}, categoryName: ${_this.categoryName}, color: ${_this.color}, amount: ${_this.amount}, currency: ${_this.currency})';
}


}

/// @nodoc
abstract mixin class $CategoryStatRowCopyWith<$Res>  {
  factory $CategoryStatRowCopyWith(CategoryStatRow value, $Res Function(CategoryStatRow) _then) = _$CategoryStatRowCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'categoryId') String categoryId,@JsonKey(name: 'categoryName') String categoryName,@JsonKey(name: 'color') String color,@JsonKey(name: 'amount') String amount,@JsonKey(name: 'currency') String currency
});




}
/// @nodoc
class _$CategoryStatRowCopyWithImpl<$Res>
    implements $CategoryStatRowCopyWith<$Res> {
  _$CategoryStatRowCopyWithImpl(this._self, this._then);

  final CategoryStatRow _self;
  final $Res Function(CategoryStatRow) _then;

/// Create a copy of CategoryStatRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? categoryId = null,Object? categoryName = null,Object? color = null,Object? amount = null,Object? currency = null,}) {
  return _then(CategoryStatRow(
categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,categoryName: null == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CategoryStatRow].
extension CategoryStatRowPatterns on CategoryStatRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryStatRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryStatRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryStatRow value)  $default,){
final _that = this;
switch (_that) {
case _CategoryStatRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryStatRow value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryStatRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'categoryId')  String categoryId, @JsonKey(name: 'categoryName')  String categoryName, @JsonKey(name: 'color')  String color, @JsonKey(name: 'amount')  String amount, @JsonKey(name: 'currency')  String currency)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryStatRow() when $default != null:
return $default(_that.categoryId,_that.categoryName,_that.color,_that.amount,_that.currency);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'categoryId')  String categoryId, @JsonKey(name: 'categoryName')  String categoryName, @JsonKey(name: 'color')  String color, @JsonKey(name: 'amount')  String amount, @JsonKey(name: 'currency')  String currency)  $default,) {final _that = this;
switch (_that) {
case _CategoryStatRow():
return $default(_that.categoryId,_that.categoryName,_that.color,_that.amount,_that.currency);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'categoryId')  String categoryId, @JsonKey(name: 'categoryName')  String categoryName, @JsonKey(name: 'color')  String color, @JsonKey(name: 'amount')  String amount, @JsonKey(name: 'currency')  String currency)?  $default,) {final _that = this;
switch (_that) {
case _CategoryStatRow() when $default != null:
return $default(_that.categoryId,_that.categoryName,_that.color,_that.amount,_that.currency);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CategoryStatRow implements CategoryStatRow {
  const _CategoryStatRow({@JsonKey(name: 'categoryId') required this.categoryId, @JsonKey(name: 'categoryName') required this.categoryName, @JsonKey(name: 'color') this.color = '#9E9E9E', @JsonKey(name: 'amount') this.amount = '0', @JsonKey(name: 'currency') this.currency = ''});
  factory _CategoryStatRow.fromJson(Map<String, dynamic> json) => _$CategoryStatRowFromJson(json);

@override@JsonKey(name: 'categoryId') final  String categoryId;
@override@JsonKey(name: 'categoryName') final  String categoryName;
@override@JsonKey(name: 'color') final  String color;
@override@JsonKey(name: 'amount') final  String amount;
@override@JsonKey(name: 'currency') final  String currency;

/// Create a copy of CategoryStatRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryStatRowCopyWith<_CategoryStatRow> get copyWith => __$CategoryStatRowCopyWithImpl<_CategoryStatRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CategoryStatRowToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryStatRow&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.color, color) || other.color == color)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currency, currency) || other.currency == currency));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,categoryId,categoryName,color,amount,currency);
}

@override
String toString() {
    return 'CategoryStatRow(categoryId: $categoryId, categoryName: $categoryName, color: $color, amount: $amount, currency: $currency)';
}


}

/// @nodoc
abstract mixin class _$CategoryStatRowCopyWith<$Res> implements $CategoryStatRowCopyWith<$Res> {
  factory _$CategoryStatRowCopyWith(_CategoryStatRow value, $Res Function(_CategoryStatRow) _then) = __$CategoryStatRowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'categoryId') String categoryId,@JsonKey(name: 'categoryName') String categoryName,@JsonKey(name: 'color') String color,@JsonKey(name: 'amount') String amount,@JsonKey(name: 'currency') String currency
});




}
/// @nodoc
class __$CategoryStatRowCopyWithImpl<$Res>
    implements _$CategoryStatRowCopyWith<$Res> {
  __$CategoryStatRowCopyWithImpl(this._self, this._then);

  final _CategoryStatRow _self;
  final $Res Function(_CategoryStatRow) _then;

/// Create a copy of CategoryStatRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? categoryId = null,Object? categoryName = null,Object? color = null,Object? amount = null,Object? currency = null,}) {
  return _then(_CategoryStatRow(
categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,categoryName: null == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$MonthlyTrendRow {

@JsonKey(name: 'month') String get month;@JsonKey(name: 'income') String get income;@JsonKey(name: 'expense') String get expense;
/// Create a copy of MonthlyTrendRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthlyTrendRowCopyWith<MonthlyTrendRow> get copyWith => _$MonthlyTrendRowCopyWithImpl<MonthlyTrendRow>(this as MonthlyTrendRow, _$identity);

  /// Serializes this MonthlyTrendRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MonthlyTrendRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthlyTrendRow&&(identical(other.month, _this.month) || other.month == _this.month)&&(identical(other.income, _this.income) || other.income == _this.income)&&(identical(other.expense, _this.expense) || other.expense == _this.expense));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MonthlyTrendRow;
  return Object.hash(runtimeType,_this.month,_this.income,_this.expense);
}

@override
String toString() {
  final _this = this as MonthlyTrendRow;
  return 'MonthlyTrendRow(month: ${_this.month}, income: ${_this.income}, expense: ${_this.expense})';
}


}

/// @nodoc
abstract mixin class $MonthlyTrendRowCopyWith<$Res>  {
  factory $MonthlyTrendRowCopyWith(MonthlyTrendRow value, $Res Function(MonthlyTrendRow) _then) = _$MonthlyTrendRowCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'month') String month,@JsonKey(name: 'income') String income,@JsonKey(name: 'expense') String expense
});




}
/// @nodoc
class _$MonthlyTrendRowCopyWithImpl<$Res>
    implements $MonthlyTrendRowCopyWith<$Res> {
  _$MonthlyTrendRowCopyWithImpl(this._self, this._then);

  final MonthlyTrendRow _self;
  final $Res Function(MonthlyTrendRow) _then;

/// Create a copy of MonthlyTrendRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? month = null,Object? income = null,Object? expense = null,}) {
  return _then(MonthlyTrendRow(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,income: null == income ? _self.income : income // ignore: cast_nullable_to_non_nullable
as String,expense: null == expense ? _self.expense : expense // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MonthlyTrendRow].
extension MonthlyTrendRowPatterns on MonthlyTrendRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonthlyTrendRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonthlyTrendRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonthlyTrendRow value)  $default,){
final _that = this;
switch (_that) {
case _MonthlyTrendRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonthlyTrendRow value)?  $default,){
final _that = this;
switch (_that) {
case _MonthlyTrendRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'month')  String month, @JsonKey(name: 'income')  String income, @JsonKey(name: 'expense')  String expense)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonthlyTrendRow() when $default != null:
return $default(_that.month,_that.income,_that.expense);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'month')  String month, @JsonKey(name: 'income')  String income, @JsonKey(name: 'expense')  String expense)  $default,) {final _that = this;
switch (_that) {
case _MonthlyTrendRow():
return $default(_that.month,_that.income,_that.expense);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'month')  String month, @JsonKey(name: 'income')  String income, @JsonKey(name: 'expense')  String expense)?  $default,) {final _that = this;
switch (_that) {
case _MonthlyTrendRow() when $default != null:
return $default(_that.month,_that.income,_that.expense);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MonthlyTrendRow implements MonthlyTrendRow {
  const _MonthlyTrendRow({@JsonKey(name: 'month') required this.month, @JsonKey(name: 'income') this.income = '0', @JsonKey(name: 'expense') this.expense = '0'});
  factory _MonthlyTrendRow.fromJson(Map<String, dynamic> json) => _$MonthlyTrendRowFromJson(json);

@override@JsonKey(name: 'month') final  String month;
@override@JsonKey(name: 'income') final  String income;
@override@JsonKey(name: 'expense') final  String expense;

/// Create a copy of MonthlyTrendRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonthlyTrendRowCopyWith<_MonthlyTrendRow> get copyWith => __$MonthlyTrendRowCopyWithImpl<_MonthlyTrendRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MonthlyTrendRowToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonthlyTrendRow&&(identical(other.month, month) || other.month == month)&&(identical(other.income, income) || other.income == income)&&(identical(other.expense, expense) || other.expense == expense));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,month,income,expense);
}

@override
String toString() {
    return 'MonthlyTrendRow(month: $month, income: $income, expense: $expense)';
}


}

/// @nodoc
abstract mixin class _$MonthlyTrendRowCopyWith<$Res> implements $MonthlyTrendRowCopyWith<$Res> {
  factory _$MonthlyTrendRowCopyWith(_MonthlyTrendRow value, $Res Function(_MonthlyTrendRow) _then) = __$MonthlyTrendRowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'month') String month,@JsonKey(name: 'income') String income,@JsonKey(name: 'expense') String expense
});




}
/// @nodoc
class __$MonthlyTrendRowCopyWithImpl<$Res>
    implements _$MonthlyTrendRowCopyWith<$Res> {
  __$MonthlyTrendRowCopyWithImpl(this._self, this._then);

  final _MonthlyTrendRow _self;
  final $Res Function(_MonthlyTrendRow) _then;

/// Create a copy of MonthlyTrendRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? month = null,Object? income = null,Object? expense = null,}) {
  return _then(_MonthlyTrendRow(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,income: null == income ? _self.income : income // ignore: cast_nullable_to_non_nullable
as String,expense: null == expense ? _self.expense : expense // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AssetTrendPoint {

@JsonKey(name: 'date') String get date;@JsonKey(name: 'accountId') String get accountId;@JsonKey(name: 'balance') String get balance;
/// Create a copy of AssetTrendPoint
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AssetTrendPointCopyWith<AssetTrendPoint> get copyWith => _$AssetTrendPointCopyWithImpl<AssetTrendPoint>(this as AssetTrendPoint, _$identity);

  /// Serializes this AssetTrendPoint to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AssetTrendPoint;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AssetTrendPoint&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.accountId, _this.accountId) || other.accountId == _this.accountId)&&(identical(other.balance, _this.balance) || other.balance == _this.balance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AssetTrendPoint;
  return Object.hash(runtimeType,_this.date,_this.accountId,_this.balance);
}

@override
String toString() {
  final _this = this as AssetTrendPoint;
  return 'AssetTrendPoint(date: ${_this.date}, accountId: ${_this.accountId}, balance: ${_this.balance})';
}


}

/// @nodoc
abstract mixin class $AssetTrendPointCopyWith<$Res>  {
  factory $AssetTrendPointCopyWith(AssetTrendPoint value, $Res Function(AssetTrendPoint) _then) = _$AssetTrendPointCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'date') String date,@JsonKey(name: 'accountId') String accountId,@JsonKey(name: 'balance') String balance
});




}
/// @nodoc
class _$AssetTrendPointCopyWithImpl<$Res>
    implements $AssetTrendPointCopyWith<$Res> {
  _$AssetTrendPointCopyWithImpl(this._self, this._then);

  final AssetTrendPoint _self;
  final $Res Function(AssetTrendPoint) _then;

/// Create a copy of AssetTrendPoint
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? accountId = null,Object? balance = null,}) {
  return _then(AssetTrendPoint(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AssetTrendPoint].
extension AssetTrendPointPatterns on AssetTrendPoint {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AssetTrendPoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AssetTrendPoint() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AssetTrendPoint value)  $default,){
final _that = this;
switch (_that) {
case _AssetTrendPoint():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AssetTrendPoint value)?  $default,){
final _that = this;
switch (_that) {
case _AssetTrendPoint() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'date')  String date, @JsonKey(name: 'accountId')  String accountId, @JsonKey(name: 'balance')  String balance)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AssetTrendPoint() when $default != null:
return $default(_that.date,_that.accountId,_that.balance);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'date')  String date, @JsonKey(name: 'accountId')  String accountId, @JsonKey(name: 'balance')  String balance)  $default,) {final _that = this;
switch (_that) {
case _AssetTrendPoint():
return $default(_that.date,_that.accountId,_that.balance);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'date')  String date, @JsonKey(name: 'accountId')  String accountId, @JsonKey(name: 'balance')  String balance)?  $default,) {final _that = this;
switch (_that) {
case _AssetTrendPoint() when $default != null:
return $default(_that.date,_that.accountId,_that.balance);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AssetTrendPoint implements AssetTrendPoint {
  const _AssetTrendPoint({@JsonKey(name: 'date') required this.date, @JsonKey(name: 'accountId') required this.accountId, @JsonKey(name: 'balance') this.balance = '0'});
  factory _AssetTrendPoint.fromJson(Map<String, dynamic> json) => _$AssetTrendPointFromJson(json);

@override@JsonKey(name: 'date') final  String date;
@override@JsonKey(name: 'accountId') final  String accountId;
@override@JsonKey(name: 'balance') final  String balance;

/// Create a copy of AssetTrendPoint
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AssetTrendPointCopyWith<_AssetTrendPoint> get copyWith => __$AssetTrendPointCopyWithImpl<_AssetTrendPoint>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AssetTrendPointToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AssetTrendPoint&&(identical(other.date, date) || other.date == date)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.balance, balance) || other.balance == balance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,accountId,balance);
}

@override
String toString() {
    return 'AssetTrendPoint(date: $date, accountId: $accountId, balance: $balance)';
}


}

/// @nodoc
abstract mixin class _$AssetTrendPointCopyWith<$Res> implements $AssetTrendPointCopyWith<$Res> {
  factory _$AssetTrendPointCopyWith(_AssetTrendPoint value, $Res Function(_AssetTrendPoint) _then) = __$AssetTrendPointCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'date') String date,@JsonKey(name: 'accountId') String accountId,@JsonKey(name: 'balance') String balance
});




}
/// @nodoc
class __$AssetTrendPointCopyWithImpl<$Res>
    implements _$AssetTrendPointCopyWith<$Res> {
  __$AssetTrendPointCopyWithImpl(this._self, this._then);

  final _AssetTrendPoint _self;
  final $Res Function(_AssetTrendPoint) _then;

/// Create a copy of AssetTrendPoint
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? accountId = null,Object? balance = null,}) {
  return _then(_AssetTrendPoint(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SankeyFlowRow {

@JsonKey(name: 'source') String get source;@JsonKey(name: 'target') String get target;@JsonKey(name: 'value') String get value;
/// Create a copy of SankeyFlowRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SankeyFlowRowCopyWith<SankeyFlowRow> get copyWith => _$SankeyFlowRowCopyWithImpl<SankeyFlowRow>(this as SankeyFlowRow, _$identity);

  /// Serializes this SankeyFlowRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SankeyFlowRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SankeyFlowRow&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.target, _this.target) || other.target == _this.target)&&(identical(other.value, _this.value) || other.value == _this.value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SankeyFlowRow;
  return Object.hash(runtimeType,_this.source,_this.target,_this.value);
}

@override
String toString() {
  final _this = this as SankeyFlowRow;
  return 'SankeyFlowRow(source: ${_this.source}, target: ${_this.target}, value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $SankeyFlowRowCopyWith<$Res>  {
  factory $SankeyFlowRowCopyWith(SankeyFlowRow value, $Res Function(SankeyFlowRow) _then) = _$SankeyFlowRowCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'source') String source,@JsonKey(name: 'target') String target,@JsonKey(name: 'value') String value
});




}
/// @nodoc
class _$SankeyFlowRowCopyWithImpl<$Res>
    implements $SankeyFlowRowCopyWith<$Res> {
  _$SankeyFlowRowCopyWithImpl(this._self, this._then);

  final SankeyFlowRow _self;
  final $Res Function(SankeyFlowRow) _then;

/// Create a copy of SankeyFlowRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? source = null,Object? target = null,Object? value = null,}) {
  return _then(SankeyFlowRow(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SankeyFlowRow].
extension SankeyFlowRowPatterns on SankeyFlowRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SankeyFlowRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SankeyFlowRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SankeyFlowRow value)  $default,){
final _that = this;
switch (_that) {
case _SankeyFlowRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SankeyFlowRow value)?  $default,){
final _that = this;
switch (_that) {
case _SankeyFlowRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'source')  String source, @JsonKey(name: 'target')  String target, @JsonKey(name: 'value')  String value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SankeyFlowRow() when $default != null:
return $default(_that.source,_that.target,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'source')  String source, @JsonKey(name: 'target')  String target, @JsonKey(name: 'value')  String value)  $default,) {final _that = this;
switch (_that) {
case _SankeyFlowRow():
return $default(_that.source,_that.target,_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'source')  String source, @JsonKey(name: 'target')  String target, @JsonKey(name: 'value')  String value)?  $default,) {final _that = this;
switch (_that) {
case _SankeyFlowRow() when $default != null:
return $default(_that.source,_that.target,_that.value);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SankeyFlowRow implements SankeyFlowRow {
  const _SankeyFlowRow({@JsonKey(name: 'source') required this.source, @JsonKey(name: 'target') required this.target, @JsonKey(name: 'value') this.value = '0'});
  factory _SankeyFlowRow.fromJson(Map<String, dynamic> json) => _$SankeyFlowRowFromJson(json);

@override@JsonKey(name: 'source') final  String source;
@override@JsonKey(name: 'target') final  String target;
@override@JsonKey(name: 'value') final  String value;

/// Create a copy of SankeyFlowRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SankeyFlowRowCopyWith<_SankeyFlowRow> get copyWith => __$SankeyFlowRowCopyWithImpl<_SankeyFlowRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SankeyFlowRowToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SankeyFlowRow&&(identical(other.source, source) || other.source == source)&&(identical(other.target, target) || other.target == target)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,source,target,value);
}

@override
String toString() {
    return 'SankeyFlowRow(source: $source, target: $target, value: $value)';
}


}

/// @nodoc
abstract mixin class _$SankeyFlowRowCopyWith<$Res> implements $SankeyFlowRowCopyWith<$Res> {
  factory _$SankeyFlowRowCopyWith(_SankeyFlowRow value, $Res Function(_SankeyFlowRow) _then) = __$SankeyFlowRowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'source') String source,@JsonKey(name: 'target') String target,@JsonKey(name: 'value') String value
});




}
/// @nodoc
class __$SankeyFlowRowCopyWithImpl<$Res>
    implements _$SankeyFlowRowCopyWith<$Res> {
  __$SankeyFlowRowCopyWithImpl(this._self, this._then);

  final _SankeyFlowRow _self;
  final $Res Function(_SankeyFlowRow) _then;

/// Create a copy of SankeyFlowRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? source = null,Object? target = null,Object? value = null,}) {
  return _then(_SankeyFlowRow(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$HeatmapDayRow {

@JsonKey(name: 'date') String get date;@JsonKey(name: 'count') int get count;@JsonKey(name: 'amount') String get amount;
/// Create a copy of HeatmapDayRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HeatmapDayRowCopyWith<HeatmapDayRow> get copyWith => _$HeatmapDayRowCopyWithImpl<HeatmapDayRow>(this as HeatmapDayRow, _$identity);

  /// Serializes this HeatmapDayRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HeatmapDayRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HeatmapDayRow&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.count, _this.count) || other.count == _this.count)&&(identical(other.amount, _this.amount) || other.amount == _this.amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HeatmapDayRow;
  return Object.hash(runtimeType,_this.date,_this.count,_this.amount);
}

@override
String toString() {
  final _this = this as HeatmapDayRow;
  return 'HeatmapDayRow(date: ${_this.date}, count: ${_this.count}, amount: ${_this.amount})';
}


}

/// @nodoc
abstract mixin class $HeatmapDayRowCopyWith<$Res>  {
  factory $HeatmapDayRowCopyWith(HeatmapDayRow value, $Res Function(HeatmapDayRow) _then) = _$HeatmapDayRowCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'date') String date,@JsonKey(name: 'count') int count,@JsonKey(name: 'amount') String amount
});




}
/// @nodoc
class _$HeatmapDayRowCopyWithImpl<$Res>
    implements $HeatmapDayRowCopyWith<$Res> {
  _$HeatmapDayRowCopyWithImpl(this._self, this._then);

  final HeatmapDayRow _self;
  final $Res Function(HeatmapDayRow) _then;

/// Create a copy of HeatmapDayRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? count = null,Object? amount = null,}) {
  return _then(HeatmapDayRow(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [HeatmapDayRow].
extension HeatmapDayRowPatterns on HeatmapDayRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HeatmapDayRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HeatmapDayRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HeatmapDayRow value)  $default,){
final _that = this;
switch (_that) {
case _HeatmapDayRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HeatmapDayRow value)?  $default,){
final _that = this;
switch (_that) {
case _HeatmapDayRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'date')  String date, @JsonKey(name: 'count')  int count, @JsonKey(name: 'amount')  String amount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HeatmapDayRow() when $default != null:
return $default(_that.date,_that.count,_that.amount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'date')  String date, @JsonKey(name: 'count')  int count, @JsonKey(name: 'amount')  String amount)  $default,) {final _that = this;
switch (_that) {
case _HeatmapDayRow():
return $default(_that.date,_that.count,_that.amount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'date')  String date, @JsonKey(name: 'count')  int count, @JsonKey(name: 'amount')  String amount)?  $default,) {final _that = this;
switch (_that) {
case _HeatmapDayRow() when $default != null:
return $default(_that.date,_that.count,_that.amount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HeatmapDayRow implements HeatmapDayRow {
  const _HeatmapDayRow({@JsonKey(name: 'date') required this.date, @JsonKey(name: 'count') this.count = 0, @JsonKey(name: 'amount') this.amount = '0'});
  factory _HeatmapDayRow.fromJson(Map<String, dynamic> json) => _$HeatmapDayRowFromJson(json);

@override@JsonKey(name: 'date') final  String date;
@override@JsonKey(name: 'count') final  int count;
@override@JsonKey(name: 'amount') final  String amount;

/// Create a copy of HeatmapDayRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HeatmapDayRowCopyWith<_HeatmapDayRow> get copyWith => __$HeatmapDayRowCopyWithImpl<_HeatmapDayRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HeatmapDayRowToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HeatmapDayRow&&(identical(other.date, date) || other.date == date)&&(identical(other.count, count) || other.count == count)&&(identical(other.amount, amount) || other.amount == amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,count,amount);
}

@override
String toString() {
    return 'HeatmapDayRow(date: $date, count: $count, amount: $amount)';
}


}

/// @nodoc
abstract mixin class _$HeatmapDayRowCopyWith<$Res> implements $HeatmapDayRowCopyWith<$Res> {
  factory _$HeatmapDayRowCopyWith(_HeatmapDayRow value, $Res Function(_HeatmapDayRow) _then) = __$HeatmapDayRowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'date') String date,@JsonKey(name: 'count') int count,@JsonKey(name: 'amount') String amount
});




}
/// @nodoc
class __$HeatmapDayRowCopyWithImpl<$Res>
    implements _$HeatmapDayRowCopyWith<$Res> {
  __$HeatmapDayRowCopyWithImpl(this._self, this._then);

  final _HeatmapDayRow _self;
  final $Res Function(_HeatmapDayRow) _then;

/// Create a copy of HeatmapDayRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? count = null,Object? amount = null,}) {
  return _then(_HeatmapDayRow(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AmountsQueryRow {

@JsonKey(name: 'dimensionId') String get dimensionId;@JsonKey(name: 'dimensionName') String get dimensionName;@JsonKey(name: 'totalIncome') String get totalIncome;@JsonKey(name: 'totalExpense') String get totalExpense;@JsonKey(name: 'net') String get net;@JsonKey(name: 'transactionCount') int get transactionCount;
/// Create a copy of AmountsQueryRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AmountsQueryRowCopyWith<AmountsQueryRow> get copyWith => _$AmountsQueryRowCopyWithImpl<AmountsQueryRow>(this as AmountsQueryRow, _$identity);

  /// Serializes this AmountsQueryRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AmountsQueryRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AmountsQueryRow&&(identical(other.dimensionId, _this.dimensionId) || other.dimensionId == _this.dimensionId)&&(identical(other.dimensionName, _this.dimensionName) || other.dimensionName == _this.dimensionName)&&(identical(other.totalIncome, _this.totalIncome) || other.totalIncome == _this.totalIncome)&&(identical(other.totalExpense, _this.totalExpense) || other.totalExpense == _this.totalExpense)&&(identical(other.net, _this.net) || other.net == _this.net)&&(identical(other.transactionCount, _this.transactionCount) || other.transactionCount == _this.transactionCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AmountsQueryRow;
  return Object.hash(runtimeType,_this.dimensionId,_this.dimensionName,_this.totalIncome,_this.totalExpense,_this.net,_this.transactionCount);
}

@override
String toString() {
  final _this = this as AmountsQueryRow;
  return 'AmountsQueryRow(dimensionId: ${_this.dimensionId}, dimensionName: ${_this.dimensionName}, totalIncome: ${_this.totalIncome}, totalExpense: ${_this.totalExpense}, net: ${_this.net}, transactionCount: ${_this.transactionCount})';
}


}

/// @nodoc
abstract mixin class $AmountsQueryRowCopyWith<$Res>  {
  factory $AmountsQueryRowCopyWith(AmountsQueryRow value, $Res Function(AmountsQueryRow) _then) = _$AmountsQueryRowCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'dimensionId') String dimensionId,@JsonKey(name: 'dimensionName') String dimensionName,@JsonKey(name: 'totalIncome') String totalIncome,@JsonKey(name: 'totalExpense') String totalExpense,@JsonKey(name: 'net') String net,@JsonKey(name: 'transactionCount') int transactionCount
});




}
/// @nodoc
class _$AmountsQueryRowCopyWithImpl<$Res>
    implements $AmountsQueryRowCopyWith<$Res> {
  _$AmountsQueryRowCopyWithImpl(this._self, this._then);

  final AmountsQueryRow _self;
  final $Res Function(AmountsQueryRow) _then;

/// Create a copy of AmountsQueryRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dimensionId = null,Object? dimensionName = null,Object? totalIncome = null,Object? totalExpense = null,Object? net = null,Object? transactionCount = null,}) {
  return _then(AmountsQueryRow(
dimensionId: null == dimensionId ? _self.dimensionId : dimensionId // ignore: cast_nullable_to_non_nullable
as String,dimensionName: null == dimensionName ? _self.dimensionName : dimensionName // ignore: cast_nullable_to_non_nullable
as String,totalIncome: null == totalIncome ? _self.totalIncome : totalIncome // ignore: cast_nullable_to_non_nullable
as String,totalExpense: null == totalExpense ? _self.totalExpense : totalExpense // ignore: cast_nullable_to_non_nullable
as String,net: null == net ? _self.net : net // ignore: cast_nullable_to_non_nullable
as String,transactionCount: null == transactionCount ? _self.transactionCount : transactionCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AmountsQueryRow].
extension AmountsQueryRowPatterns on AmountsQueryRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AmountsQueryRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AmountsQueryRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AmountsQueryRow value)  $default,){
final _that = this;
switch (_that) {
case _AmountsQueryRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AmountsQueryRow value)?  $default,){
final _that = this;
switch (_that) {
case _AmountsQueryRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'dimensionId')  String dimensionId, @JsonKey(name: 'dimensionName')  String dimensionName, @JsonKey(name: 'totalIncome')  String totalIncome, @JsonKey(name: 'totalExpense')  String totalExpense, @JsonKey(name: 'net')  String net, @JsonKey(name: 'transactionCount')  int transactionCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AmountsQueryRow() when $default != null:
return $default(_that.dimensionId,_that.dimensionName,_that.totalIncome,_that.totalExpense,_that.net,_that.transactionCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'dimensionId')  String dimensionId, @JsonKey(name: 'dimensionName')  String dimensionName, @JsonKey(name: 'totalIncome')  String totalIncome, @JsonKey(name: 'totalExpense')  String totalExpense, @JsonKey(name: 'net')  String net, @JsonKey(name: 'transactionCount')  int transactionCount)  $default,) {final _that = this;
switch (_that) {
case _AmountsQueryRow():
return $default(_that.dimensionId,_that.dimensionName,_that.totalIncome,_that.totalExpense,_that.net,_that.transactionCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'dimensionId')  String dimensionId, @JsonKey(name: 'dimensionName')  String dimensionName, @JsonKey(name: 'totalIncome')  String totalIncome, @JsonKey(name: 'totalExpense')  String totalExpense, @JsonKey(name: 'net')  String net, @JsonKey(name: 'transactionCount')  int transactionCount)?  $default,) {final _that = this;
switch (_that) {
case _AmountsQueryRow() when $default != null:
return $default(_that.dimensionId,_that.dimensionName,_that.totalIncome,_that.totalExpense,_that.net,_that.transactionCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AmountsQueryRow implements AmountsQueryRow {
  const _AmountsQueryRow({@JsonKey(name: 'dimensionId') required this.dimensionId, @JsonKey(name: 'dimensionName') required this.dimensionName, @JsonKey(name: 'totalIncome') this.totalIncome = '0', @JsonKey(name: 'totalExpense') this.totalExpense = '0', @JsonKey(name: 'net') this.net = '0', @JsonKey(name: 'transactionCount') this.transactionCount = 0});
  factory _AmountsQueryRow.fromJson(Map<String, dynamic> json) => _$AmountsQueryRowFromJson(json);

@override@JsonKey(name: 'dimensionId') final  String dimensionId;
@override@JsonKey(name: 'dimensionName') final  String dimensionName;
@override@JsonKey(name: 'totalIncome') final  String totalIncome;
@override@JsonKey(name: 'totalExpense') final  String totalExpense;
@override@JsonKey(name: 'net') final  String net;
@override@JsonKey(name: 'transactionCount') final  int transactionCount;

/// Create a copy of AmountsQueryRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AmountsQueryRowCopyWith<_AmountsQueryRow> get copyWith => __$AmountsQueryRowCopyWithImpl<_AmountsQueryRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AmountsQueryRowToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AmountsQueryRow&&(identical(other.dimensionId, dimensionId) || other.dimensionId == dimensionId)&&(identical(other.dimensionName, dimensionName) || other.dimensionName == dimensionName)&&(identical(other.totalIncome, totalIncome) || other.totalIncome == totalIncome)&&(identical(other.totalExpense, totalExpense) || other.totalExpense == totalExpense)&&(identical(other.net, net) || other.net == net)&&(identical(other.transactionCount, transactionCount) || other.transactionCount == transactionCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dimensionId,dimensionName,totalIncome,totalExpense,net,transactionCount);
}

@override
String toString() {
    return 'AmountsQueryRow(dimensionId: $dimensionId, dimensionName: $dimensionName, totalIncome: $totalIncome, totalExpense: $totalExpense, net: $net, transactionCount: $transactionCount)';
}


}

/// @nodoc
abstract mixin class _$AmountsQueryRowCopyWith<$Res> implements $AmountsQueryRowCopyWith<$Res> {
  factory _$AmountsQueryRowCopyWith(_AmountsQueryRow value, $Res Function(_AmountsQueryRow) _then) = __$AmountsQueryRowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'dimensionId') String dimensionId,@JsonKey(name: 'dimensionName') String dimensionName,@JsonKey(name: 'totalIncome') String totalIncome,@JsonKey(name: 'totalExpense') String totalExpense,@JsonKey(name: 'net') String net,@JsonKey(name: 'transactionCount') int transactionCount
});




}
/// @nodoc
class __$AmountsQueryRowCopyWithImpl<$Res>
    implements _$AmountsQueryRowCopyWith<$Res> {
  __$AmountsQueryRowCopyWithImpl(this._self, this._then);

  final _AmountsQueryRow _self;
  final $Res Function(_AmountsQueryRow) _then;

/// Create a copy of AmountsQueryRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dimensionId = null,Object? dimensionName = null,Object? totalIncome = null,Object? totalExpense = null,Object? net = null,Object? transactionCount = null,}) {
  return _then(_AmountsQueryRow(
dimensionId: null == dimensionId ? _self.dimensionId : dimensionId // ignore: cast_nullable_to_non_nullable
as String,dimensionName: null == dimensionName ? _self.dimensionName : dimensionName // ignore: cast_nullable_to_non_nullable
as String,totalIncome: null == totalIncome ? _self.totalIncome : totalIncome // ignore: cast_nullable_to_non_nullable
as String,totalExpense: null == totalExpense ? _self.totalExpense : totalExpense // ignore: cast_nullable_to_non_nullable
as String,net: null == net ? _self.net : net // ignore: cast_nullable_to_non_nullable
as String,transactionCount: null == transactionCount ? _self.transactionCount : transactionCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ExplorerSettings {

@JsonKey(name: 'chartType') ExplorerChartType get chartType;@JsonKey(name: 'description') String? get description;@JsonKey(name: 'startTime') int? get startTime;@JsonKey(name: 'endTime') int? get endTime;@JsonKey(name: 'accountIds') List<String>? get accountIds;@JsonKey(name: 'categoryIds') List<String>? get categoryIds;@JsonKey(name: 'tagIds') List<String>? get tagIds;@JsonKey(name: 'type') TransactionType? get type;@JsonKey(name: 'favorite') bool? get isFavorite;@JsonKey(name: 'pinned') bool? get isPinned;@JsonKey(name: 'shared') bool? get isShared;@JsonKey(name: 'accountScope') List<String>? get accountScope;
/// Create a copy of ExplorerSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExplorerSettingsCopyWith<ExplorerSettings> get copyWith => _$ExplorerSettingsCopyWithImpl<ExplorerSettings>(this as ExplorerSettings, _$identity);

  /// Serializes this ExplorerSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExplorerSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExplorerSettings&&(identical(other.chartType, _this.chartType) || other.chartType == _this.chartType)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.startTime, _this.startTime) || other.startTime == _this.startTime)&&(identical(other.endTime, _this.endTime) || other.endTime == _this.endTime)&&const DeepCollectionEquality().equals(other.accountIds, _this.accountIds)&&const DeepCollectionEquality().equals(other.categoryIds, _this.categoryIds)&&const DeepCollectionEquality().equals(other.tagIds, _this.tagIds)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.isFavorite, _this.isFavorite) || other.isFavorite == _this.isFavorite)&&(identical(other.isPinned, _this.isPinned) || other.isPinned == _this.isPinned)&&(identical(other.isShared, _this.isShared) || other.isShared == _this.isShared)&&const DeepCollectionEquality().equals(other.accountScope, _this.accountScope));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExplorerSettings;
  return Object.hash(runtimeType,_this.chartType,_this.description,_this.startTime,_this.endTime,const DeepCollectionEquality().hash(_this.accountIds),const DeepCollectionEquality().hash(_this.categoryIds),const DeepCollectionEquality().hash(_this.tagIds),_this.type,_this.isFavorite,_this.isPinned,_this.isShared,const DeepCollectionEquality().hash(_this.accountScope));
}

@override
String toString() {
  final _this = this as ExplorerSettings;
  return 'ExplorerSettings(chartType: ${_this.chartType}, description: ${_this.description}, startTime: ${_this.startTime}, endTime: ${_this.endTime}, accountIds: ${_this.accountIds}, categoryIds: ${_this.categoryIds}, tagIds: ${_this.tagIds}, type: ${_this.type}, isFavorite: ${_this.isFavorite}, isPinned: ${_this.isPinned}, isShared: ${_this.isShared}, accountScope: ${_this.accountScope})';
}


}

/// @nodoc
abstract mixin class $ExplorerSettingsCopyWith<$Res>  {
  factory $ExplorerSettingsCopyWith(ExplorerSettings value, $Res Function(ExplorerSettings) _then) = _$ExplorerSettingsCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'chartType') ExplorerChartType chartType,@JsonKey(name: 'description') String? description,@JsonKey(name: 'startTime') int? startTime,@JsonKey(name: 'endTime') int? endTime,@JsonKey(name: 'accountIds') List<String>? accountIds,@JsonKey(name: 'categoryIds') List<String>? categoryIds,@JsonKey(name: 'tagIds') List<String>? tagIds,@JsonKey(name: 'type') TransactionType? type,@JsonKey(name: 'favorite') bool? isFavorite,@JsonKey(name: 'pinned') bool? isPinned,@JsonKey(name: 'shared') bool? isShared,@JsonKey(name: 'accountScope') List<String>? accountScope
});




}
/// @nodoc
class _$ExplorerSettingsCopyWithImpl<$Res>
    implements $ExplorerSettingsCopyWith<$Res> {
  _$ExplorerSettingsCopyWithImpl(this._self, this._then);

  final ExplorerSettings _self;
  final $Res Function(ExplorerSettings) _then;

/// Create a copy of ExplorerSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chartType = null,Object? description = freezed,Object? startTime = freezed,Object? endTime = freezed,Object? accountIds = freezed,Object? categoryIds = freezed,Object? tagIds = freezed,Object? type = freezed,Object? isFavorite = freezed,Object? isPinned = freezed,Object? isShared = freezed,Object? accountScope = freezed,}) {
  return _then(ExplorerSettings(
chartType: null == chartType ? _self.chartType : chartType // ignore: cast_nullable_to_non_nullable
as ExplorerChartType,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,startTime: freezed == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as int?,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as int?,accountIds: freezed == accountIds ? _self.accountIds : accountIds // ignore: cast_nullable_to_non_nullable
as List<String>?,categoryIds: freezed == categoryIds ? _self.categoryIds : categoryIds // ignore: cast_nullable_to_non_nullable
as List<String>?,tagIds: freezed == tagIds ? _self.tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as List<String>?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType?,isFavorite: freezed == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool?,isPinned: freezed == isPinned ? _self.isPinned : isPinned // ignore: cast_nullable_to_non_nullable
as bool?,isShared: freezed == isShared ? _self.isShared : isShared // ignore: cast_nullable_to_non_nullable
as bool?,accountScope: freezed == accountScope ? _self.accountScope : accountScope // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExplorerSettings].
extension ExplorerSettingsPatterns on ExplorerSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExplorerSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExplorerSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExplorerSettings value)  $default,){
final _that = this;
switch (_that) {
case _ExplorerSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExplorerSettings value)?  $default,){
final _that = this;
switch (_that) {
case _ExplorerSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'chartType')  ExplorerChartType chartType, @JsonKey(name: 'description')  String? description, @JsonKey(name: 'startTime')  int? startTime, @JsonKey(name: 'endTime')  int? endTime, @JsonKey(name: 'accountIds')  List<String>? accountIds, @JsonKey(name: 'categoryIds')  List<String>? categoryIds, @JsonKey(name: 'tagIds')  List<String>? tagIds, @JsonKey(name: 'type')  TransactionType? type, @JsonKey(name: 'favorite')  bool? isFavorite, @JsonKey(name: 'pinned')  bool? isPinned, @JsonKey(name: 'shared')  bool? isShared, @JsonKey(name: 'accountScope')  List<String>? accountScope)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExplorerSettings() when $default != null:
return $default(_that.chartType,_that.description,_that.startTime,_that.endTime,_that.accountIds,_that.categoryIds,_that.tagIds,_that.type,_that.isFavorite,_that.isPinned,_that.isShared,_that.accountScope);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'chartType')  ExplorerChartType chartType, @JsonKey(name: 'description')  String? description, @JsonKey(name: 'startTime')  int? startTime, @JsonKey(name: 'endTime')  int? endTime, @JsonKey(name: 'accountIds')  List<String>? accountIds, @JsonKey(name: 'categoryIds')  List<String>? categoryIds, @JsonKey(name: 'tagIds')  List<String>? tagIds, @JsonKey(name: 'type')  TransactionType? type, @JsonKey(name: 'favorite')  bool? isFavorite, @JsonKey(name: 'pinned')  bool? isPinned, @JsonKey(name: 'shared')  bool? isShared, @JsonKey(name: 'accountScope')  List<String>? accountScope)  $default,) {final _that = this;
switch (_that) {
case _ExplorerSettings():
return $default(_that.chartType,_that.description,_that.startTime,_that.endTime,_that.accountIds,_that.categoryIds,_that.tagIds,_that.type,_that.isFavorite,_that.isPinned,_that.isShared,_that.accountScope);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'chartType')  ExplorerChartType chartType, @JsonKey(name: 'description')  String? description, @JsonKey(name: 'startTime')  int? startTime, @JsonKey(name: 'endTime')  int? endTime, @JsonKey(name: 'accountIds')  List<String>? accountIds, @JsonKey(name: 'categoryIds')  List<String>? categoryIds, @JsonKey(name: 'tagIds')  List<String>? tagIds, @JsonKey(name: 'type')  TransactionType? type, @JsonKey(name: 'favorite')  bool? isFavorite, @JsonKey(name: 'pinned')  bool? isPinned, @JsonKey(name: 'shared')  bool? isShared, @JsonKey(name: 'accountScope')  List<String>? accountScope)?  $default,) {final _that = this;
switch (_that) {
case _ExplorerSettings() when $default != null:
return $default(_that.chartType,_that.description,_that.startTime,_that.endTime,_that.accountIds,_that.categoryIds,_that.tagIds,_that.type,_that.isFavorite,_that.isPinned,_that.isShared,_that.accountScope);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExplorerSettings extends ExplorerSettings {
  const _ExplorerSettings({@JsonKey(name: 'chartType') required this.chartType, @JsonKey(name: 'description') this.description, @JsonKey(name: 'startTime') this.startTime, @JsonKey(name: 'endTime') this.endTime, @JsonKey(name: 'accountIds')  List<String>? accountIds, @JsonKey(name: 'categoryIds')  List<String>? categoryIds, @JsonKey(name: 'tagIds')  List<String>? tagIds, @JsonKey(name: 'type') this.type, @JsonKey(name: 'favorite') this.isFavorite, @JsonKey(name: 'pinned') this.isPinned, @JsonKey(name: 'shared') this.isShared, @JsonKey(name: 'accountScope')  List<String>? accountScope}): _accountIds = accountIds,_categoryIds = categoryIds,_tagIds = tagIds,_accountScope = accountScope,super._();
  factory _ExplorerSettings.fromJson(Map<String, dynamic> json) => _$ExplorerSettingsFromJson(json);

@override@JsonKey(name: 'chartType') final  ExplorerChartType chartType;
@override@JsonKey(name: 'description') final  String? description;
@override@JsonKey(name: 'startTime') final  int? startTime;
@override@JsonKey(name: 'endTime') final  int? endTime;
 final  List<String>? _accountIds;
@override@JsonKey(name: 'accountIds') List<String>? get accountIds {
  final value = _accountIds;
  if (value == null) return null;
  if (_accountIds is EqualUnmodifiableListView) return _accountIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _categoryIds;
@override@JsonKey(name: 'categoryIds') List<String>? get categoryIds {
  final value = _categoryIds;
  if (value == null) return null;
  if (_categoryIds is EqualUnmodifiableListView) return _categoryIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _tagIds;
@override@JsonKey(name: 'tagIds') List<String>? get tagIds {
  final value = _tagIds;
  if (value == null) return null;
  if (_tagIds is EqualUnmodifiableListView) return _tagIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'type') final  TransactionType? type;
@override@JsonKey(name: 'favorite') final  bool? isFavorite;
@override@JsonKey(name: 'pinned') final  bool? isPinned;
@override@JsonKey(name: 'shared') final  bool? isShared;
 final  List<String>? _accountScope;
@override@JsonKey(name: 'accountScope') List<String>? get accountScope {
  final value = _accountScope;
  if (value == null) return null;
  if (_accountScope is EqualUnmodifiableListView) return _accountScope;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of ExplorerSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExplorerSettingsCopyWith<_ExplorerSettings> get copyWith => __$ExplorerSettingsCopyWithImpl<_ExplorerSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExplorerSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExplorerSettings&&(identical(other.chartType, chartType) || other.chartType == chartType)&&(identical(other.description, description) || other.description == description)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&const DeepCollectionEquality().equals(other.accountIds, _accountIds)&&const DeepCollectionEquality().equals(other.categoryIds, _categoryIds)&&const DeepCollectionEquality().equals(other.tagIds, _tagIds)&&(identical(other.type, type) || other.type == type)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite)&&(identical(other.isPinned, isPinned) || other.isPinned == isPinned)&&(identical(other.isShared, isShared) || other.isShared == isShared)&&const DeepCollectionEquality().equals(other.accountScope, _accountScope));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,chartType,description,startTime,endTime,const DeepCollectionEquality().hash(_accountIds),const DeepCollectionEquality().hash(_categoryIds),const DeepCollectionEquality().hash(_tagIds),type,isFavorite,isPinned,isShared,const DeepCollectionEquality().hash(_accountScope));
}

@override
String toString() {
    return 'ExplorerSettings(chartType: $chartType, description: $description, startTime: $startTime, endTime: $endTime, accountIds: $accountIds, categoryIds: $categoryIds, tagIds: $tagIds, type: $type, isFavorite: $isFavorite, isPinned: $isPinned, isShared: $isShared, accountScope: $accountScope)';
}


}

/// @nodoc
abstract mixin class _$ExplorerSettingsCopyWith<$Res> implements $ExplorerSettingsCopyWith<$Res> {
  factory _$ExplorerSettingsCopyWith(_ExplorerSettings value, $Res Function(_ExplorerSettings) _then) = __$ExplorerSettingsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'chartType') ExplorerChartType chartType,@JsonKey(name: 'description') String? description,@JsonKey(name: 'startTime') int? startTime,@JsonKey(name: 'endTime') int? endTime,@JsonKey(name: 'accountIds') List<String>? accountIds,@JsonKey(name: 'categoryIds') List<String>? categoryIds,@JsonKey(name: 'tagIds') List<String>? tagIds,@JsonKey(name: 'type') TransactionType? type,@JsonKey(name: 'favorite') bool? isFavorite,@JsonKey(name: 'pinned') bool? isPinned,@JsonKey(name: 'shared') bool? isShared,@JsonKey(name: 'accountScope') List<String>? accountScope
});




}
/// @nodoc
class __$ExplorerSettingsCopyWithImpl<$Res>
    implements _$ExplorerSettingsCopyWith<$Res> {
  __$ExplorerSettingsCopyWithImpl(this._self, this._then);

  final _ExplorerSettings _self;
  final $Res Function(_ExplorerSettings) _then;

/// Create a copy of ExplorerSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chartType = null,Object? description = freezed,Object? startTime = freezed,Object? endTime = freezed,Object? accountIds = freezed,Object? categoryIds = freezed,Object? tagIds = freezed,Object? type = freezed,Object? isFavorite = freezed,Object? isPinned = freezed,Object? isShared = freezed,Object? accountScope = freezed,}) {
  return _then(_ExplorerSettings(
chartType: null == chartType ? _self.chartType : chartType // ignore: cast_nullable_to_non_nullable
as ExplorerChartType,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,startTime: freezed == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as int?,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as int?,accountIds: freezed == accountIds ? _self._accountIds : accountIds // ignore: cast_nullable_to_non_nullable
as List<String>?,categoryIds: freezed == categoryIds ? _self._categoryIds : categoryIds // ignore: cast_nullable_to_non_nullable
as List<String>?,tagIds: freezed == tagIds ? _self._tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as List<String>?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType?,isFavorite: freezed == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool?,isPinned: freezed == isPinned ? _self.isPinned : isPinned // ignore: cast_nullable_to_non_nullable
as bool?,isShared: freezed == isShared ? _self.isShared : isShared // ignore: cast_nullable_to_non_nullable
as bool?,accountScope: freezed == accountScope ? _self._accountScope : accountScope // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}


}


/// @nodoc
mixin _$ExplorerCreate {

 String get name;@JsonKey(name: 'settingsJson') String get settingsJson;@JsonKey(name: 'displayOrder') int get displayOrder;
/// Create a copy of ExplorerCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExplorerCreateCopyWith<ExplorerCreate> get copyWith => _$ExplorerCreateCopyWithImpl<ExplorerCreate>(this as ExplorerCreate, _$identity);

  /// Serializes this ExplorerCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExplorerCreate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExplorerCreate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.settingsJson, _this.settingsJson) || other.settingsJson == _this.settingsJson)&&(identical(other.displayOrder, _this.displayOrder) || other.displayOrder == _this.displayOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExplorerCreate;
  return Object.hash(runtimeType,_this.name,_this.settingsJson,_this.displayOrder);
}

@override
String toString() {
  final _this = this as ExplorerCreate;
  return 'ExplorerCreate(name: ${_this.name}, settingsJson: ${_this.settingsJson}, displayOrder: ${_this.displayOrder})';
}


}

/// @nodoc
abstract mixin class $ExplorerCreateCopyWith<$Res>  {
  factory $ExplorerCreateCopyWith(ExplorerCreate value, $Res Function(ExplorerCreate) _then) = _$ExplorerCreateCopyWithImpl;
@useResult
$Res call({
 String name,@JsonKey(name: 'settingsJson') String settingsJson,@JsonKey(name: 'displayOrder') int displayOrder
});




}
/// @nodoc
class _$ExplorerCreateCopyWithImpl<$Res>
    implements $ExplorerCreateCopyWith<$Res> {
  _$ExplorerCreateCopyWithImpl(this._self, this._then);

  final ExplorerCreate _self;
  final $Res Function(ExplorerCreate) _then;

/// Create a copy of ExplorerCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? settingsJson = null,Object? displayOrder = null,}) {
  return _then(ExplorerCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,settingsJson: null == settingsJson ? _self.settingsJson : settingsJson // ignore: cast_nullable_to_non_nullable
as String,displayOrder: null == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ExplorerCreate].
extension ExplorerCreatePatterns on ExplorerCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExplorerCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExplorerCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExplorerCreate value)  $default,){
final _that = this;
switch (_that) {
case _ExplorerCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExplorerCreate value)?  $default,){
final _that = this;
switch (_that) {
case _ExplorerCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name, @JsonKey(name: 'settingsJson')  String settingsJson, @JsonKey(name: 'displayOrder')  int displayOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExplorerCreate() when $default != null:
return $default(_that.name,_that.settingsJson,_that.displayOrder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name, @JsonKey(name: 'settingsJson')  String settingsJson, @JsonKey(name: 'displayOrder')  int displayOrder)  $default,) {final _that = this;
switch (_that) {
case _ExplorerCreate():
return $default(_that.name,_that.settingsJson,_that.displayOrder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name, @JsonKey(name: 'settingsJson')  String settingsJson, @JsonKey(name: 'displayOrder')  int displayOrder)?  $default,) {final _that = this;
switch (_that) {
case _ExplorerCreate() when $default != null:
return $default(_that.name,_that.settingsJson,_that.displayOrder);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExplorerCreate implements ExplorerCreate {
  const _ExplorerCreate({required this.name, @JsonKey(name: 'settingsJson') required this.settingsJson, @JsonKey(name: 'displayOrder') required this.displayOrder});
  factory _ExplorerCreate.fromJson(Map<String, dynamic> json) => _$ExplorerCreateFromJson(json);

@override final  String name;
@override@JsonKey(name: 'settingsJson') final  String settingsJson;
@override@JsonKey(name: 'displayOrder') final  int displayOrder;

/// Create a copy of ExplorerCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExplorerCreateCopyWith<_ExplorerCreate> get copyWith => __$ExplorerCreateCopyWithImpl<_ExplorerCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExplorerCreateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExplorerCreate&&(identical(other.name, name) || other.name == name)&&(identical(other.settingsJson, settingsJson) || other.settingsJson == settingsJson)&&(identical(other.displayOrder, displayOrder) || other.displayOrder == displayOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,settingsJson,displayOrder);
}

@override
String toString() {
    return 'ExplorerCreate(name: $name, settingsJson: $settingsJson, displayOrder: $displayOrder)';
}


}

/// @nodoc
abstract mixin class _$ExplorerCreateCopyWith<$Res> implements $ExplorerCreateCopyWith<$Res> {
  factory _$ExplorerCreateCopyWith(_ExplorerCreate value, $Res Function(_ExplorerCreate) _then) = __$ExplorerCreateCopyWithImpl;
@override @useResult
$Res call({
 String name,@JsonKey(name: 'settingsJson') String settingsJson,@JsonKey(name: 'displayOrder') int displayOrder
});




}
/// @nodoc
class __$ExplorerCreateCopyWithImpl<$Res>
    implements _$ExplorerCreateCopyWith<$Res> {
  __$ExplorerCreateCopyWithImpl(this._self, this._then);

  final _ExplorerCreate _self;
  final $Res Function(_ExplorerCreate) _then;

/// Create a copy of ExplorerCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? settingsJson = null,Object? displayOrder = null,}) {
  return _then(_ExplorerCreate(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,settingsJson: null == settingsJson ? _self.settingsJson : settingsJson // ignore: cast_nullable_to_non_nullable
as String,displayOrder: null == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ExplorerUpdate {

 String? get name;@JsonKey(name: 'settingsJson') String? get settingsJson;@JsonKey(name: 'displayOrder') int? get displayOrder;
/// Create a copy of ExplorerUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExplorerUpdateCopyWith<ExplorerUpdate> get copyWith => _$ExplorerUpdateCopyWithImpl<ExplorerUpdate>(this as ExplorerUpdate, _$identity);

  /// Serializes this ExplorerUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExplorerUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExplorerUpdate&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.settingsJson, _this.settingsJson) || other.settingsJson == _this.settingsJson)&&(identical(other.displayOrder, _this.displayOrder) || other.displayOrder == _this.displayOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExplorerUpdate;
  return Object.hash(runtimeType,_this.name,_this.settingsJson,_this.displayOrder);
}

@override
String toString() {
  final _this = this as ExplorerUpdate;
  return 'ExplorerUpdate(name: ${_this.name}, settingsJson: ${_this.settingsJson}, displayOrder: ${_this.displayOrder})';
}


}

/// @nodoc
abstract mixin class $ExplorerUpdateCopyWith<$Res>  {
  factory $ExplorerUpdateCopyWith(ExplorerUpdate value, $Res Function(ExplorerUpdate) _then) = _$ExplorerUpdateCopyWithImpl;
@useResult
$Res call({
 String? name,@JsonKey(name: 'settingsJson') String? settingsJson,@JsonKey(name: 'displayOrder') int? displayOrder
});




}
/// @nodoc
class _$ExplorerUpdateCopyWithImpl<$Res>
    implements $ExplorerUpdateCopyWith<$Res> {
  _$ExplorerUpdateCopyWithImpl(this._self, this._then);

  final ExplorerUpdate _self;
  final $Res Function(ExplorerUpdate) _then;

/// Create a copy of ExplorerUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? settingsJson = freezed,Object? displayOrder = freezed,}) {
  return _then(ExplorerUpdate(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,settingsJson: freezed == settingsJson ? _self.settingsJson : settingsJson // ignore: cast_nullable_to_non_nullable
as String?,displayOrder: freezed == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExplorerUpdate].
extension ExplorerUpdatePatterns on ExplorerUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExplorerUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExplorerUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExplorerUpdate value)  $default,){
final _that = this;
switch (_that) {
case _ExplorerUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExplorerUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _ExplorerUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name, @JsonKey(name: 'settingsJson')  String? settingsJson, @JsonKey(name: 'displayOrder')  int? displayOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExplorerUpdate() when $default != null:
return $default(_that.name,_that.settingsJson,_that.displayOrder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name, @JsonKey(name: 'settingsJson')  String? settingsJson, @JsonKey(name: 'displayOrder')  int? displayOrder)  $default,) {final _that = this;
switch (_that) {
case _ExplorerUpdate():
return $default(_that.name,_that.settingsJson,_that.displayOrder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name, @JsonKey(name: 'settingsJson')  String? settingsJson, @JsonKey(name: 'displayOrder')  int? displayOrder)?  $default,) {final _that = this;
switch (_that) {
case _ExplorerUpdate() when $default != null:
return $default(_that.name,_that.settingsJson,_that.displayOrder);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExplorerUpdate implements ExplorerUpdate {
  const _ExplorerUpdate({this.name, @JsonKey(name: 'settingsJson') this.settingsJson, @JsonKey(name: 'displayOrder') this.displayOrder});
  factory _ExplorerUpdate.fromJson(Map<String, dynamic> json) => _$ExplorerUpdateFromJson(json);

@override final  String? name;
@override@JsonKey(name: 'settingsJson') final  String? settingsJson;
@override@JsonKey(name: 'displayOrder') final  int? displayOrder;

/// Create a copy of ExplorerUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExplorerUpdateCopyWith<_ExplorerUpdate> get copyWith => __$ExplorerUpdateCopyWithImpl<_ExplorerUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExplorerUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExplorerUpdate&&(identical(other.name, name) || other.name == name)&&(identical(other.settingsJson, settingsJson) || other.settingsJson == settingsJson)&&(identical(other.displayOrder, displayOrder) || other.displayOrder == displayOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,settingsJson,displayOrder);
}

@override
String toString() {
    return 'ExplorerUpdate(name: $name, settingsJson: $settingsJson, displayOrder: $displayOrder)';
}


}

/// @nodoc
abstract mixin class _$ExplorerUpdateCopyWith<$Res> implements $ExplorerUpdateCopyWith<$Res> {
  factory _$ExplorerUpdateCopyWith(_ExplorerUpdate value, $Res Function(_ExplorerUpdate) _then) = __$ExplorerUpdateCopyWithImpl;
@override @useResult
$Res call({
 String? name,@JsonKey(name: 'settingsJson') String? settingsJson,@JsonKey(name: 'displayOrder') int? displayOrder
});




}
/// @nodoc
class __$ExplorerUpdateCopyWithImpl<$Res>
    implements _$ExplorerUpdateCopyWith<$Res> {
  __$ExplorerUpdateCopyWithImpl(this._self, this._then);

  final _ExplorerUpdate _self;
  final $Res Function(_ExplorerUpdate) _then;

/// Create a copy of ExplorerUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? settingsJson = freezed,Object? displayOrder = freezed,}) {
  return _then(_ExplorerUpdate(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,settingsJson: freezed == settingsJson ? _self.settingsJson : settingsJson // ignore: cast_nullable_to_non_nullable
as String?,displayOrder: freezed == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$ExplorerOut {

 String get id; String get name;@JsonKey(name: 'settingsJson') String get settingsJson;@JsonKey(name: 'displayOrder') int get displayOrder;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get createdAt;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? get updatedAt;
/// Create a copy of ExplorerOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExplorerOutCopyWith<ExplorerOut> get copyWith => _$ExplorerOutCopyWithImpl<ExplorerOut>(this as ExplorerOut, _$identity);

  /// Serializes this ExplorerOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExplorerOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExplorerOut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.settingsJson, _this.settingsJson) || other.settingsJson == _this.settingsJson)&&(identical(other.displayOrder, _this.displayOrder) || other.displayOrder == _this.displayOrder)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExplorerOut;
  return Object.hash(runtimeType,_this.id,_this.name,_this.settingsJson,_this.displayOrder,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as ExplorerOut;
  return 'ExplorerOut(id: ${_this.id}, name: ${_this.name}, settingsJson: ${_this.settingsJson}, displayOrder: ${_this.displayOrder}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $ExplorerOutCopyWith<$Res>  {
  factory $ExplorerOutCopyWith(ExplorerOut value, $Res Function(ExplorerOut) _then) = _$ExplorerOutCopyWithImpl;
@useResult
$Res call({
 String id, String name,@JsonKey(name: 'settingsJson') String settingsJson,@JsonKey(name: 'displayOrder') int displayOrder,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class _$ExplorerOutCopyWithImpl<$Res>
    implements $ExplorerOutCopyWith<$Res> {
  _$ExplorerOutCopyWithImpl(this._self, this._then);

  final ExplorerOut _self;
  final $Res Function(ExplorerOut) _then;

/// Create a copy of ExplorerOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? settingsJson = null,Object? displayOrder = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(ExplorerOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,settingsJson: null == settingsJson ? _self.settingsJson : settingsJson // ignore: cast_nullable_to_non_nullable
as String,displayOrder: null == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExplorerOut].
extension ExplorerOutPatterns on ExplorerOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExplorerOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExplorerOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExplorerOut value)  $default,){
final _that = this;
switch (_that) {
case _ExplorerOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExplorerOut value)?  $default,){
final _that = this;
switch (_that) {
case _ExplorerOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(name: 'settingsJson')  String settingsJson, @JsonKey(name: 'displayOrder')  int displayOrder, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExplorerOut() when $default != null:
return $default(_that.id,_that.name,_that.settingsJson,_that.displayOrder,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(name: 'settingsJson')  String settingsJson, @JsonKey(name: 'displayOrder')  int displayOrder, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _ExplorerOut():
return $default(_that.id,_that.name,_that.settingsJson,_that.displayOrder,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @JsonKey(name: 'settingsJson')  String settingsJson, @JsonKey(name: 'displayOrder')  int displayOrder, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _ExplorerOut() when $default != null:
return $default(_that.id,_that.name,_that.settingsJson,_that.displayOrder,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExplorerOut extends ExplorerOut {
  const _ExplorerOut({required this.id, required this.name, @JsonKey(name: 'settingsJson') required this.settingsJson, @JsonKey(name: 'displayOrder') required this.displayOrder, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.createdAt, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) this.updatedAt}): super._();
  factory _ExplorerOut.fromJson(Map<String, dynamic> json) => _$ExplorerOutFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey(name: 'settingsJson') final  String settingsJson;
@override@JsonKey(name: 'displayOrder') final  int displayOrder;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? createdAt;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) final  DateTime? updatedAt;

/// Create a copy of ExplorerOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExplorerOutCopyWith<_ExplorerOut> get copyWith => __$ExplorerOutCopyWithImpl<_ExplorerOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExplorerOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExplorerOut&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.settingsJson, settingsJson) || other.settingsJson == settingsJson)&&(identical(other.displayOrder, displayOrder) || other.displayOrder == displayOrder)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,settingsJson,displayOrder,createdAt,updatedAt);
}

@override
String toString() {
    return 'ExplorerOut(id: $id, name: $name, settingsJson: $settingsJson, displayOrder: $displayOrder, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$ExplorerOutCopyWith<$Res> implements $ExplorerOutCopyWith<$Res> {
  factory _$ExplorerOutCopyWith(_ExplorerOut value, $Res Function(_ExplorerOut) _then) = __$ExplorerOutCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@JsonKey(name: 'settingsJson') String settingsJson,@JsonKey(name: 'displayOrder') int displayOrder,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? createdAt,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull) DateTime? updatedAt
});




}
/// @nodoc
class __$ExplorerOutCopyWithImpl<$Res>
    implements _$ExplorerOutCopyWith<$Res> {
  __$ExplorerOutCopyWithImpl(this._self, this._then);

  final _ExplorerOut _self;
  final $Res Function(_ExplorerOut) _then;

/// Create a copy of ExplorerOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? settingsJson = null,Object? displayOrder = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_ExplorerOut(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,settingsJson: null == settingsJson ? _self.settingsJson : settingsJson // ignore: cast_nullable_to_non_nullable
as String,displayOrder: null == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$FormatPreferences {

@JsonKey(name: 'dateFormat') String get dateFormat;@JsonKey(name: 'timeFormat') TimeFormat get timeFormat;@JsonKey(name: 'numberFormat') String get numberFormat;@JsonKey(name: 'firstDayOfWeek') FirstDayOfWeek get firstDayOfWeek;@JsonKey(name: 'calendarSystem') CalendarSystem get calendarSystem;@JsonKey(name: 'decimalPrecision') int get decimalPrecision;@JsonKey(name: 'negativeFormat') NegativeFormat get negativeFormat;@JsonKey(name: 'fiscalYearStart') int get fiscalYearStart;
/// Create a copy of FormatPreferences
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FormatPreferencesCopyWith<FormatPreferences> get copyWith => _$FormatPreferencesCopyWithImpl<FormatPreferences>(this as FormatPreferences, _$identity);

  /// Serializes this FormatPreferences to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FormatPreferences;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FormatPreferences&&(identical(other.dateFormat, _this.dateFormat) || other.dateFormat == _this.dateFormat)&&(identical(other.timeFormat, _this.timeFormat) || other.timeFormat == _this.timeFormat)&&(identical(other.numberFormat, _this.numberFormat) || other.numberFormat == _this.numberFormat)&&(identical(other.firstDayOfWeek, _this.firstDayOfWeek) || other.firstDayOfWeek == _this.firstDayOfWeek)&&(identical(other.calendarSystem, _this.calendarSystem) || other.calendarSystem == _this.calendarSystem)&&(identical(other.decimalPrecision, _this.decimalPrecision) || other.decimalPrecision == _this.decimalPrecision)&&(identical(other.negativeFormat, _this.negativeFormat) || other.negativeFormat == _this.negativeFormat)&&(identical(other.fiscalYearStart, _this.fiscalYearStart) || other.fiscalYearStart == _this.fiscalYearStart));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FormatPreferences;
  return Object.hash(runtimeType,_this.dateFormat,_this.timeFormat,_this.numberFormat,_this.firstDayOfWeek,_this.calendarSystem,_this.decimalPrecision,_this.negativeFormat,_this.fiscalYearStart);
}

@override
String toString() {
  final _this = this as FormatPreferences;
  return 'FormatPreferences(dateFormat: ${_this.dateFormat}, timeFormat: ${_this.timeFormat}, numberFormat: ${_this.numberFormat}, firstDayOfWeek: ${_this.firstDayOfWeek}, calendarSystem: ${_this.calendarSystem}, decimalPrecision: ${_this.decimalPrecision}, negativeFormat: ${_this.negativeFormat}, fiscalYearStart: ${_this.fiscalYearStart})';
}


}

/// @nodoc
abstract mixin class $FormatPreferencesCopyWith<$Res>  {
  factory $FormatPreferencesCopyWith(FormatPreferences value, $Res Function(FormatPreferences) _then) = _$FormatPreferencesCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'dateFormat') String dateFormat,@JsonKey(name: 'timeFormat') TimeFormat timeFormat,@JsonKey(name: 'numberFormat') String numberFormat,@JsonKey(name: 'firstDayOfWeek') FirstDayOfWeek firstDayOfWeek,@JsonKey(name: 'calendarSystem') CalendarSystem calendarSystem,@JsonKey(name: 'decimalPrecision') int decimalPrecision,@JsonKey(name: 'negativeFormat') NegativeFormat negativeFormat,@JsonKey(name: 'fiscalYearStart') int fiscalYearStart
});




}
/// @nodoc
class _$FormatPreferencesCopyWithImpl<$Res>
    implements $FormatPreferencesCopyWith<$Res> {
  _$FormatPreferencesCopyWithImpl(this._self, this._then);

  final FormatPreferences _self;
  final $Res Function(FormatPreferences) _then;

/// Create a copy of FormatPreferences
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dateFormat = null,Object? timeFormat = null,Object? numberFormat = null,Object? firstDayOfWeek = null,Object? calendarSystem = null,Object? decimalPrecision = null,Object? negativeFormat = null,Object? fiscalYearStart = null,}) {
  return _then(FormatPreferences(
dateFormat: null == dateFormat ? _self.dateFormat : dateFormat // ignore: cast_nullable_to_non_nullable
as String,timeFormat: null == timeFormat ? _self.timeFormat : timeFormat // ignore: cast_nullable_to_non_nullable
as TimeFormat,numberFormat: null == numberFormat ? _self.numberFormat : numberFormat // ignore: cast_nullable_to_non_nullable
as String,firstDayOfWeek: null == firstDayOfWeek ? _self.firstDayOfWeek : firstDayOfWeek // ignore: cast_nullable_to_non_nullable
as FirstDayOfWeek,calendarSystem: null == calendarSystem ? _self.calendarSystem : calendarSystem // ignore: cast_nullable_to_non_nullable
as CalendarSystem,decimalPrecision: null == decimalPrecision ? _self.decimalPrecision : decimalPrecision // ignore: cast_nullable_to_non_nullable
as int,negativeFormat: null == negativeFormat ? _self.negativeFormat : negativeFormat // ignore: cast_nullable_to_non_nullable
as NegativeFormat,fiscalYearStart: null == fiscalYearStart ? _self.fiscalYearStart : fiscalYearStart // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [FormatPreferences].
extension FormatPreferencesPatterns on FormatPreferences {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FormatPreferences value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FormatPreferences() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FormatPreferences value)  $default,){
final _that = this;
switch (_that) {
case _FormatPreferences():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FormatPreferences value)?  $default,){
final _that = this;
switch (_that) {
case _FormatPreferences() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'dateFormat')  String dateFormat, @JsonKey(name: 'timeFormat')  TimeFormat timeFormat, @JsonKey(name: 'numberFormat')  String numberFormat, @JsonKey(name: 'firstDayOfWeek')  FirstDayOfWeek firstDayOfWeek, @JsonKey(name: 'calendarSystem')  CalendarSystem calendarSystem, @JsonKey(name: 'decimalPrecision')  int decimalPrecision, @JsonKey(name: 'negativeFormat')  NegativeFormat negativeFormat, @JsonKey(name: 'fiscalYearStart')  int fiscalYearStart)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FormatPreferences() when $default != null:
return $default(_that.dateFormat,_that.timeFormat,_that.numberFormat,_that.firstDayOfWeek,_that.calendarSystem,_that.decimalPrecision,_that.negativeFormat,_that.fiscalYearStart);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'dateFormat')  String dateFormat, @JsonKey(name: 'timeFormat')  TimeFormat timeFormat, @JsonKey(name: 'numberFormat')  String numberFormat, @JsonKey(name: 'firstDayOfWeek')  FirstDayOfWeek firstDayOfWeek, @JsonKey(name: 'calendarSystem')  CalendarSystem calendarSystem, @JsonKey(name: 'decimalPrecision')  int decimalPrecision, @JsonKey(name: 'negativeFormat')  NegativeFormat negativeFormat, @JsonKey(name: 'fiscalYearStart')  int fiscalYearStart)  $default,) {final _that = this;
switch (_that) {
case _FormatPreferences():
return $default(_that.dateFormat,_that.timeFormat,_that.numberFormat,_that.firstDayOfWeek,_that.calendarSystem,_that.decimalPrecision,_that.negativeFormat,_that.fiscalYearStart);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'dateFormat')  String dateFormat, @JsonKey(name: 'timeFormat')  TimeFormat timeFormat, @JsonKey(name: 'numberFormat')  String numberFormat, @JsonKey(name: 'firstDayOfWeek')  FirstDayOfWeek firstDayOfWeek, @JsonKey(name: 'calendarSystem')  CalendarSystem calendarSystem, @JsonKey(name: 'decimalPrecision')  int decimalPrecision, @JsonKey(name: 'negativeFormat')  NegativeFormat negativeFormat, @JsonKey(name: 'fiscalYearStart')  int fiscalYearStart)?  $default,) {final _that = this;
switch (_that) {
case _FormatPreferences() when $default != null:
return $default(_that.dateFormat,_that.timeFormat,_that.numberFormat,_that.firstDayOfWeek,_that.calendarSystem,_that.decimalPrecision,_that.negativeFormat,_that.fiscalYearStart);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FormatPreferences implements FormatPreferences {
  const _FormatPreferences({@JsonKey(name: 'dateFormat') required this.dateFormat, @JsonKey(name: 'timeFormat') required this.timeFormat, @JsonKey(name: 'numberFormat') required this.numberFormat, @JsonKey(name: 'firstDayOfWeek') required this.firstDayOfWeek, @JsonKey(name: 'calendarSystem') required this.calendarSystem, @JsonKey(name: 'decimalPrecision') this.decimalPrecision = 2, @JsonKey(name: 'negativeFormat') this.negativeFormat = NegativeFormat.minus, @JsonKey(name: 'fiscalYearStart') this.fiscalYearStart = 0});
  factory _FormatPreferences.fromJson(Map<String, dynamic> json) => _$FormatPreferencesFromJson(json);

@override@JsonKey(name: 'dateFormat') final  String dateFormat;
@override@JsonKey(name: 'timeFormat') final  TimeFormat timeFormat;
@override@JsonKey(name: 'numberFormat') final  String numberFormat;
@override@JsonKey(name: 'firstDayOfWeek') final  FirstDayOfWeek firstDayOfWeek;
@override@JsonKey(name: 'calendarSystem') final  CalendarSystem calendarSystem;
@override@JsonKey(name: 'decimalPrecision') final  int decimalPrecision;
@override@JsonKey(name: 'negativeFormat') final  NegativeFormat negativeFormat;
@override@JsonKey(name: 'fiscalYearStart') final  int fiscalYearStart;

/// Create a copy of FormatPreferences
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FormatPreferencesCopyWith<_FormatPreferences> get copyWith => __$FormatPreferencesCopyWithImpl<_FormatPreferences>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FormatPreferencesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FormatPreferences&&(identical(other.dateFormat, dateFormat) || other.dateFormat == dateFormat)&&(identical(other.timeFormat, timeFormat) || other.timeFormat == timeFormat)&&(identical(other.numberFormat, numberFormat) || other.numberFormat == numberFormat)&&(identical(other.firstDayOfWeek, firstDayOfWeek) || other.firstDayOfWeek == firstDayOfWeek)&&(identical(other.calendarSystem, calendarSystem) || other.calendarSystem == calendarSystem)&&(identical(other.decimalPrecision, decimalPrecision) || other.decimalPrecision == decimalPrecision)&&(identical(other.negativeFormat, negativeFormat) || other.negativeFormat == negativeFormat)&&(identical(other.fiscalYearStart, fiscalYearStart) || other.fiscalYearStart == fiscalYearStart));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dateFormat,timeFormat,numberFormat,firstDayOfWeek,calendarSystem,decimalPrecision,negativeFormat,fiscalYearStart);
}

@override
String toString() {
    return 'FormatPreferences(dateFormat: $dateFormat, timeFormat: $timeFormat, numberFormat: $numberFormat, firstDayOfWeek: $firstDayOfWeek, calendarSystem: $calendarSystem, decimalPrecision: $decimalPrecision, negativeFormat: $negativeFormat, fiscalYearStart: $fiscalYearStart)';
}


}

/// @nodoc
abstract mixin class _$FormatPreferencesCopyWith<$Res> implements $FormatPreferencesCopyWith<$Res> {
  factory _$FormatPreferencesCopyWith(_FormatPreferences value, $Res Function(_FormatPreferences) _then) = __$FormatPreferencesCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'dateFormat') String dateFormat,@JsonKey(name: 'timeFormat') TimeFormat timeFormat,@JsonKey(name: 'numberFormat') String numberFormat,@JsonKey(name: 'firstDayOfWeek') FirstDayOfWeek firstDayOfWeek,@JsonKey(name: 'calendarSystem') CalendarSystem calendarSystem,@JsonKey(name: 'decimalPrecision') int decimalPrecision,@JsonKey(name: 'negativeFormat') NegativeFormat negativeFormat,@JsonKey(name: 'fiscalYearStart') int fiscalYearStart
});




}
/// @nodoc
class __$FormatPreferencesCopyWithImpl<$Res>
    implements _$FormatPreferencesCopyWith<$Res> {
  __$FormatPreferencesCopyWithImpl(this._self, this._then);

  final _FormatPreferences _self;
  final $Res Function(_FormatPreferences) _then;

/// Create a copy of FormatPreferences
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dateFormat = null,Object? timeFormat = null,Object? numberFormat = null,Object? firstDayOfWeek = null,Object? calendarSystem = null,Object? decimalPrecision = null,Object? negativeFormat = null,Object? fiscalYearStart = null,}) {
  return _then(_FormatPreferences(
dateFormat: null == dateFormat ? _self.dateFormat : dateFormat // ignore: cast_nullable_to_non_nullable
as String,timeFormat: null == timeFormat ? _self.timeFormat : timeFormat // ignore: cast_nullable_to_non_nullable
as TimeFormat,numberFormat: null == numberFormat ? _self.numberFormat : numberFormat // ignore: cast_nullable_to_non_nullable
as String,firstDayOfWeek: null == firstDayOfWeek ? _self.firstDayOfWeek : firstDayOfWeek // ignore: cast_nullable_to_non_nullable
as FirstDayOfWeek,calendarSystem: null == calendarSystem ? _self.calendarSystem : calendarSystem // ignore: cast_nullable_to_non_nullable
as CalendarSystem,decimalPrecision: null == decimalPrecision ? _self.decimalPrecision : decimalPrecision // ignore: cast_nullable_to_non_nullable
as int,negativeFormat: null == negativeFormat ? _self.negativeFormat : negativeFormat // ignore: cast_nullable_to_non_nullable
as NegativeFormat,fiscalYearStart: null == fiscalYearStart ? _self.fiscalYearStart : fiscalYearStart // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$JsonRpcRequest {

 String get jsonrpc;@JsonKey(includeIfNull: false) Object? get id; String get method;@JsonKey(includeIfNull: false) Map<String, dynamic>? get params;
/// Create a copy of JsonRpcRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JsonRpcRequestCopyWith<JsonRpcRequest> get copyWith => _$JsonRpcRequestCopyWithImpl<JsonRpcRequest>(this as JsonRpcRequest, _$identity);

  /// Serializes this JsonRpcRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as JsonRpcRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JsonRpcRequest&&(identical(other.jsonrpc, _this.jsonrpc) || other.jsonrpc == _this.jsonrpc)&&const DeepCollectionEquality().equals(other.id, _this.id)&&(identical(other.method, _this.method) || other.method == _this.method)&&const DeepCollectionEquality().equals(other.params, _this.params));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as JsonRpcRequest;
  return Object.hash(runtimeType,_this.jsonrpc,const DeepCollectionEquality().hash(_this.id),_this.method,const DeepCollectionEquality().hash(_this.params));
}

@override
String toString() {
  final _this = this as JsonRpcRequest;
  return 'JsonRpcRequest(jsonrpc: ${_this.jsonrpc}, id: ${_this.id}, method: ${_this.method}, params: ${_this.params})';
}


}

/// @nodoc
abstract mixin class $JsonRpcRequestCopyWith<$Res>  {
  factory $JsonRpcRequestCopyWith(JsonRpcRequest value, $Res Function(JsonRpcRequest) _then) = _$JsonRpcRequestCopyWithImpl;
@useResult
$Res call({
 String jsonrpc,@JsonKey(includeIfNull: false) Object? id, String method,@JsonKey(includeIfNull: false) Map<String, dynamic>? params
});




}
/// @nodoc
class _$JsonRpcRequestCopyWithImpl<$Res>
    implements $JsonRpcRequestCopyWith<$Res> {
  _$JsonRpcRequestCopyWithImpl(this._self, this._then);

  final JsonRpcRequest _self;
  final $Res Function(JsonRpcRequest) _then;

/// Create a copy of JsonRpcRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? jsonrpc = null,Object? id = freezed,Object? method = null,Object? params = freezed,}) {
  return _then(JsonRpcRequest(
jsonrpc: null == jsonrpc ? _self.jsonrpc : jsonrpc // ignore: cast_nullable_to_non_nullable
as String,id: freezed == id ? _self.id : id ,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String,params: freezed == params ? _self.params : params // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [JsonRpcRequest].
extension JsonRpcRequestPatterns on JsonRpcRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JsonRpcRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JsonRpcRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JsonRpcRequest value)  $default,){
final _that = this;
switch (_that) {
case _JsonRpcRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JsonRpcRequest value)?  $default,){
final _that = this;
switch (_that) {
case _JsonRpcRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String jsonrpc, @JsonKey(includeIfNull: false)  Object? id,  String method, @JsonKey(includeIfNull: false)  Map<String, dynamic>? params)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JsonRpcRequest() when $default != null:
return $default(_that.jsonrpc,_that.id,_that.method,_that.params);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String jsonrpc, @JsonKey(includeIfNull: false)  Object? id,  String method, @JsonKey(includeIfNull: false)  Map<String, dynamic>? params)  $default,) {final _that = this;
switch (_that) {
case _JsonRpcRequest():
return $default(_that.jsonrpc,_that.id,_that.method,_that.params);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String jsonrpc, @JsonKey(includeIfNull: false)  Object? id,  String method, @JsonKey(includeIfNull: false)  Map<String, dynamic>? params)?  $default,) {final _that = this;
switch (_that) {
case _JsonRpcRequest() when $default != null:
return $default(_that.jsonrpc,_that.id,_that.method,_that.params);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _JsonRpcRequest implements JsonRpcRequest {
  const _JsonRpcRequest({this.jsonrpc = '2.0', @JsonKey(includeIfNull: false) this.id, required this.method, @JsonKey(includeIfNull: false)  Map<String, dynamic>? params}): _params = params;
  factory _JsonRpcRequest.fromJson(Map<String, dynamic> json) => _$JsonRpcRequestFromJson(json);

@override@JsonKey() final  String jsonrpc;
@override@JsonKey(includeIfNull: false) final  Object? id;
@override final  String method;
 final  Map<String, dynamic>? _params;
@override@JsonKey(includeIfNull: false) Map<String, dynamic>? get params {
  final value = _params;
  if (value == null) return null;
  if (_params is EqualUnmodifiableMapView) return _params;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of JsonRpcRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JsonRpcRequestCopyWith<_JsonRpcRequest> get copyWith => __$JsonRpcRequestCopyWithImpl<_JsonRpcRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JsonRpcRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _JsonRpcRequest&&(identical(other.jsonrpc, jsonrpc) || other.jsonrpc == jsonrpc)&&const DeepCollectionEquality().equals(other.id, id)&&(identical(other.method, method) || other.method == method)&&const DeepCollectionEquality().equals(other.params, _params));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,jsonrpc,const DeepCollectionEquality().hash(id),method,const DeepCollectionEquality().hash(_params));
}

@override
String toString() {
    return 'JsonRpcRequest(jsonrpc: $jsonrpc, id: $id, method: $method, params: $params)';
}


}

/// @nodoc
abstract mixin class _$JsonRpcRequestCopyWith<$Res> implements $JsonRpcRequestCopyWith<$Res> {
  factory _$JsonRpcRequestCopyWith(_JsonRpcRequest value, $Res Function(_JsonRpcRequest) _then) = __$JsonRpcRequestCopyWithImpl;
@override @useResult
$Res call({
 String jsonrpc,@JsonKey(includeIfNull: false) Object? id, String method,@JsonKey(includeIfNull: false) Map<String, dynamic>? params
});




}
/// @nodoc
class __$JsonRpcRequestCopyWithImpl<$Res>
    implements _$JsonRpcRequestCopyWith<$Res> {
  __$JsonRpcRequestCopyWithImpl(this._self, this._then);

  final _JsonRpcRequest _self;
  final $Res Function(_JsonRpcRequest) _then;

/// Create a copy of JsonRpcRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? jsonrpc = null,Object? id = freezed,Object? method = null,Object? params = freezed,}) {
  return _then(_JsonRpcRequest(
jsonrpc: null == jsonrpc ? _self.jsonrpc : jsonrpc // ignore: cast_nullable_to_non_nullable
as String,id: freezed == id ? _self.id : id ,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String,params: freezed == params ? _self._params : params // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}


/// @nodoc
mixin _$JsonRpcError {

 int get code; String get message; Map<String, dynamic>? get data;
/// Create a copy of JsonRpcError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JsonRpcErrorCopyWith<JsonRpcError> get copyWith => _$JsonRpcErrorCopyWithImpl<JsonRpcError>(this as JsonRpcError, _$identity);

  /// Serializes this JsonRpcError to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as JsonRpcError;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JsonRpcError&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.message, _this.message) || other.message == _this.message)&&const DeepCollectionEquality().equals(other.data, _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as JsonRpcError;
  return Object.hash(runtimeType,_this.code,_this.message,const DeepCollectionEquality().hash(_this.data));
}

@override
String toString() {
  final _this = this as JsonRpcError;
  return 'JsonRpcError(code: ${_this.code}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $JsonRpcErrorCopyWith<$Res>  {
  factory $JsonRpcErrorCopyWith(JsonRpcError value, $Res Function(JsonRpcError) _then) = _$JsonRpcErrorCopyWithImpl;
@useResult
$Res call({
 int code, String message, Map<String, dynamic>? data
});




}
/// @nodoc
class _$JsonRpcErrorCopyWithImpl<$Res>
    implements $JsonRpcErrorCopyWith<$Res> {
  _$JsonRpcErrorCopyWithImpl(this._self, this._then);

  final JsonRpcError _self;
  final $Res Function(JsonRpcError) _then;

/// Create a copy of JsonRpcError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? message = null,Object? data = freezed,}) {
  return _then(JsonRpcError(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [JsonRpcError].
extension JsonRpcErrorPatterns on JsonRpcError {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JsonRpcError value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JsonRpcError() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JsonRpcError value)  $default,){
final _that = this;
switch (_that) {
case _JsonRpcError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JsonRpcError value)?  $default,){
final _that = this;
switch (_that) {
case _JsonRpcError() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int code,  String message,  Map<String, dynamic>? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JsonRpcError() when $default != null:
return $default(_that.code,_that.message,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int code,  String message,  Map<String, dynamic>? data)  $default,) {final _that = this;
switch (_that) {
case _JsonRpcError():
return $default(_that.code,_that.message,_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int code,  String message,  Map<String, dynamic>? data)?  $default,) {final _that = this;
switch (_that) {
case _JsonRpcError() when $default != null:
return $default(_that.code,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _JsonRpcError implements JsonRpcError {
  const _JsonRpcError({required this.code, required this.message,  Map<String, dynamic>? data}): _data = data;
  factory _JsonRpcError.fromJson(Map<String, dynamic> json) => _$JsonRpcErrorFromJson(json);

@override final  int code;
@override final  String message;
 final  Map<String, dynamic>? _data;
@override Map<String, dynamic>? get data {
  final value = _data;
  if (value == null) return null;
  if (_data is EqualUnmodifiableMapView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of JsonRpcError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JsonRpcErrorCopyWith<_JsonRpcError> get copyWith => __$JsonRpcErrorCopyWithImpl<_JsonRpcError>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JsonRpcErrorToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _JsonRpcError&&(identical(other.code, code) || other.code == code)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,code,message,const DeepCollectionEquality().hash(_data));
}

@override
String toString() {
    return 'JsonRpcError(code: $code, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$JsonRpcErrorCopyWith<$Res> implements $JsonRpcErrorCopyWith<$Res> {
  factory _$JsonRpcErrorCopyWith(_JsonRpcError value, $Res Function(_JsonRpcError) _then) = __$JsonRpcErrorCopyWithImpl;
@override @useResult
$Res call({
 int code, String message, Map<String, dynamic>? data
});




}
/// @nodoc
class __$JsonRpcErrorCopyWithImpl<$Res>
    implements _$JsonRpcErrorCopyWith<$Res> {
  __$JsonRpcErrorCopyWithImpl(this._self, this._then);

  final _JsonRpcError _self;
  final $Res Function(_JsonRpcError) _then;

/// Create a copy of JsonRpcError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? message = null,Object? data = freezed,}) {
  return _then(_JsonRpcError(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}


/// @nodoc
mixin _$JsonRpcResponse {

 String get jsonrpc; Object? get id; Map<String, dynamic>? get result; JsonRpcError? get error;
/// Create a copy of JsonRpcResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JsonRpcResponseCopyWith<JsonRpcResponse> get copyWith => _$JsonRpcResponseCopyWithImpl<JsonRpcResponse>(this as JsonRpcResponse, _$identity);

  /// Serializes this JsonRpcResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as JsonRpcResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JsonRpcResponse&&(identical(other.jsonrpc, _this.jsonrpc) || other.jsonrpc == _this.jsonrpc)&&const DeepCollectionEquality().equals(other.id, _this.id)&&const DeepCollectionEquality().equals(other.result, _this.result)&&(identical(other.error, _this.error) || other.error == _this.error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as JsonRpcResponse;
  return Object.hash(runtimeType,_this.jsonrpc,const DeepCollectionEquality().hash(_this.id),const DeepCollectionEquality().hash(_this.result),_this.error);
}

@override
String toString() {
  final _this = this as JsonRpcResponse;
  return 'JsonRpcResponse(jsonrpc: ${_this.jsonrpc}, id: ${_this.id}, result: ${_this.result}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $JsonRpcResponseCopyWith<$Res>  {
  factory $JsonRpcResponseCopyWith(JsonRpcResponse value, $Res Function(JsonRpcResponse) _then) = _$JsonRpcResponseCopyWithImpl;
@useResult
$Res call({
 String jsonrpc, Object? id, Map<String, dynamic>? result, JsonRpcError? error
});


$JsonRpcErrorCopyWith<$Res>? get error;

}
/// @nodoc
class _$JsonRpcResponseCopyWithImpl<$Res>
    implements $JsonRpcResponseCopyWith<$Res> {
  _$JsonRpcResponseCopyWithImpl(this._self, this._then);

  final JsonRpcResponse _self;
  final $Res Function(JsonRpcResponse) _then;

/// Create a copy of JsonRpcResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? jsonrpc = null,Object? id = freezed,Object? result = freezed,Object? error = freezed,}) {
  return _then(JsonRpcResponse(
jsonrpc: null == jsonrpc ? _self.jsonrpc : jsonrpc // ignore: cast_nullable_to_non_nullable
as String,id: freezed == id ? _self.id : id ,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as JsonRpcError?,
  ));
}
/// Create a copy of JsonRpcResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JsonRpcErrorCopyWith<$Res>? get error {
    if (_self.error == null) {
    return null;
  }

  return $JsonRpcErrorCopyWith<$Res>(_self.error!, (value) {
    return _then(_self.copyWith(error: value));
  });
}
}


/// Adds pattern-matching-related methods to [JsonRpcResponse].
extension JsonRpcResponsePatterns on JsonRpcResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JsonRpcResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JsonRpcResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JsonRpcResponse value)  $default,){
final _that = this;
switch (_that) {
case _JsonRpcResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JsonRpcResponse value)?  $default,){
final _that = this;
switch (_that) {
case _JsonRpcResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String jsonrpc,  Object? id,  Map<String, dynamic>? result,  JsonRpcError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JsonRpcResponse() when $default != null:
return $default(_that.jsonrpc,_that.id,_that.result,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String jsonrpc,  Object? id,  Map<String, dynamic>? result,  JsonRpcError? error)  $default,) {final _that = this;
switch (_that) {
case _JsonRpcResponse():
return $default(_that.jsonrpc,_that.id,_that.result,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String jsonrpc,  Object? id,  Map<String, dynamic>? result,  JsonRpcError? error)?  $default,) {final _that = this;
switch (_that) {
case _JsonRpcResponse() when $default != null:
return $default(_that.jsonrpc,_that.id,_that.result,_that.error);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _JsonRpcResponse implements JsonRpcResponse {
  const _JsonRpcResponse({this.jsonrpc = '2.0', required this.id,  Map<String, dynamic>? result, this.error}): _result = result;
  factory _JsonRpcResponse.fromJson(Map<String, dynamic> json) => _$JsonRpcResponseFromJson(json);

@override@JsonKey() final  String jsonrpc;
@override final  Object? id;
 final  Map<String, dynamic>? _result;
@override Map<String, dynamic>? get result {
  final value = _result;
  if (value == null) return null;
  if (_result is EqualUnmodifiableMapView) return _result;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override final  JsonRpcError? error;

/// Create a copy of JsonRpcResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JsonRpcResponseCopyWith<_JsonRpcResponse> get copyWith => __$JsonRpcResponseCopyWithImpl<_JsonRpcResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JsonRpcResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _JsonRpcResponse&&(identical(other.jsonrpc, jsonrpc) || other.jsonrpc == jsonrpc)&&const DeepCollectionEquality().equals(other.id, id)&&const DeepCollectionEquality().equals(other.result, _result)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,jsonrpc,const DeepCollectionEquality().hash(id),const DeepCollectionEquality().hash(_result),error);
}

@override
String toString() {
    return 'JsonRpcResponse(jsonrpc: $jsonrpc, id: $id, result: $result, error: $error)';
}


}

/// @nodoc
abstract mixin class _$JsonRpcResponseCopyWith<$Res> implements $JsonRpcResponseCopyWith<$Res> {
  factory _$JsonRpcResponseCopyWith(_JsonRpcResponse value, $Res Function(_JsonRpcResponse) _then) = __$JsonRpcResponseCopyWithImpl;
@override @useResult
$Res call({
 String jsonrpc, Object? id, Map<String, dynamic>? result, JsonRpcError? error
});


@override $JsonRpcErrorCopyWith<$Res>? get error;

}
/// @nodoc
class __$JsonRpcResponseCopyWithImpl<$Res>
    implements _$JsonRpcResponseCopyWith<$Res> {
  __$JsonRpcResponseCopyWithImpl(this._self, this._then);

  final _JsonRpcResponse _self;
  final $Res Function(_JsonRpcResponse) _then;

/// Create a copy of JsonRpcResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? jsonrpc = null,Object? id = freezed,Object? result = freezed,Object? error = freezed,}) {
  return _then(_JsonRpcResponse(
jsonrpc: null == jsonrpc ? _self.jsonrpc : jsonrpc // ignore: cast_nullable_to_non_nullable
as String,id: freezed == id ? _self.id : id ,result: freezed == result ? _self._result : result // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as JsonRpcError?,
  ));
}

/// Create a copy of JsonRpcResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JsonRpcErrorCopyWith<$Res>? get error {
    if (_self.error == null) {
    return null;
  }

  return $JsonRpcErrorCopyWith<$Res>(_self.error!, (value) {
    return _then(_self.copyWith(error: value));
  });
}
}

// dart format on
