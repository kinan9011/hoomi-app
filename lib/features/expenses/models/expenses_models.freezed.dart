// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'expenses_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AccountCreate _$AccountCreateFromJson(Map<String, dynamic> json) {
  return _AccountCreate.fromJson(json);
}

/// @nodoc
mixin _$AccountCreate {
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'category')
  String get category => throw _privateConstructorUsedError;
  @JsonKey(name: 'accountType')
  String get accountType => throw _privateConstructorUsedError;
  @JsonKey(name: 'parentAccountId')
  String? get parentAccountId => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  @JsonKey(name: 'icon')
  String get icon => throw _privateConstructorUsedError;
  @JsonKey(name: 'color')
  String get color => throw _privateConstructorUsedError;
  @JsonKey(name: 'initialBalance')
  String get initialBalance => throw _privateConstructorUsedError;
  @JsonKey(name: 'comment')
  String get comment => throw _privateConstructorUsedError;
  @JsonKey(name: 'status')
  AccountStatus? get status => throw _privateConstructorUsedError;

  /// Serializes this AccountCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AccountCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AccountCreateCopyWith<AccountCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AccountCreateCopyWith<$Res> {
  factory $AccountCreateCopyWith(
    AccountCreate value,
    $Res Function(AccountCreate) then,
  ) = _$AccountCreateCopyWithImpl<$Res, AccountCreate>;
  @useResult
  $Res call({
    String name,
    @JsonKey(name: 'category') String category,
    @JsonKey(name: 'accountType') String accountType,
    @JsonKey(name: 'parentAccountId') String? parentAccountId,
    String currency,
    @JsonKey(name: 'icon') String icon,
    @JsonKey(name: 'color') String color,
    @JsonKey(name: 'initialBalance') String initialBalance,
    @JsonKey(name: 'comment') String comment,
    @JsonKey(name: 'status') AccountStatus? status,
  });
}

/// @nodoc
class _$AccountCreateCopyWithImpl<$Res, $Val extends AccountCreate>
    implements $AccountCreateCopyWith<$Res> {
  _$AccountCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AccountCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? category = null,
    Object? accountType = null,
    Object? parentAccountId = freezed,
    Object? currency = null,
    Object? icon = null,
    Object? color = null,
    Object? initialBalance = null,
    Object? comment = null,
    Object? status = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            category: null == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String,
            accountType: null == accountType
                ? _value.accountType
                : accountType // ignore: cast_nullable_to_non_nullable
                      as String,
            parentAccountId: freezed == parentAccountId
                ? _value.parentAccountId
                : parentAccountId // ignore: cast_nullable_to_non_nullable
                      as String?,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            icon: null == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as String,
            color: null == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
                      as String,
            initialBalance: null == initialBalance
                ? _value.initialBalance
                : initialBalance // ignore: cast_nullable_to_non_nullable
                      as String,
            comment: null == comment
                ? _value.comment
                : comment // ignore: cast_nullable_to_non_nullable
                      as String,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as AccountStatus?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AccountCreateImplCopyWith<$Res>
    implements $AccountCreateCopyWith<$Res> {
  factory _$$AccountCreateImplCopyWith(
    _$AccountCreateImpl value,
    $Res Function(_$AccountCreateImpl) then,
  ) = __$$AccountCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    @JsonKey(name: 'category') String category,
    @JsonKey(name: 'accountType') String accountType,
    @JsonKey(name: 'parentAccountId') String? parentAccountId,
    String currency,
    @JsonKey(name: 'icon') String icon,
    @JsonKey(name: 'color') String color,
    @JsonKey(name: 'initialBalance') String initialBalance,
    @JsonKey(name: 'comment') String comment,
    @JsonKey(name: 'status') AccountStatus? status,
  });
}

/// @nodoc
class __$$AccountCreateImplCopyWithImpl<$Res>
    extends _$AccountCreateCopyWithImpl<$Res, _$AccountCreateImpl>
    implements _$$AccountCreateImplCopyWith<$Res> {
  __$$AccountCreateImplCopyWithImpl(
    _$AccountCreateImpl _value,
    $Res Function(_$AccountCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AccountCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? category = null,
    Object? accountType = null,
    Object? parentAccountId = freezed,
    Object? currency = null,
    Object? icon = null,
    Object? color = null,
    Object? initialBalance = null,
    Object? comment = null,
    Object? status = freezed,
  }) {
    return _then(
      _$AccountCreateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        category: null == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String,
        accountType: null == accountType
            ? _value.accountType
            : accountType // ignore: cast_nullable_to_non_nullable
                  as String,
        parentAccountId: freezed == parentAccountId
            ? _value.parentAccountId
            : parentAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        icon: null == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as String,
        color: null == color
            ? _value.color
            : color // ignore: cast_nullable_to_non_nullable
                  as String,
        initialBalance: null == initialBalance
            ? _value.initialBalance
            : initialBalance // ignore: cast_nullable_to_non_nullable
                  as String,
        comment: null == comment
            ? _value.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as AccountStatus?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AccountCreateImpl implements _AccountCreate {
  const _$AccountCreateImpl({
    required this.name,
    @JsonKey(name: 'category') this.category = '',
    @JsonKey(name: 'accountType') this.accountType = '',
    @JsonKey(name: 'parentAccountId') this.parentAccountId,
    this.currency = 'eur',
    @JsonKey(name: 'icon') this.icon = '0',
    @JsonKey(name: 'color') this.color = '#9E9E9E',
    @JsonKey(name: 'initialBalance') this.initialBalance = '0',
    @JsonKey(name: 'comment') this.comment = '',
    @JsonKey(name: 'status') this.status,
  });

  factory _$AccountCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$AccountCreateImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey(name: 'category')
  final String category;
  @override
  @JsonKey(name: 'accountType')
  final String accountType;
  @override
  @JsonKey(name: 'parentAccountId')
  final String? parentAccountId;
  @override
  @JsonKey()
  final String currency;
  @override
  @JsonKey(name: 'icon')
  final String icon;
  @override
  @JsonKey(name: 'color')
  final String color;
  @override
  @JsonKey(name: 'initialBalance')
  final String initialBalance;
  @override
  @JsonKey(name: 'comment')
  final String comment;
  @override
  @JsonKey(name: 'status')
  final AccountStatus? status;

  @override
  String toString() {
    return 'AccountCreate(name: $name, category: $category, accountType: $accountType, parentAccountId: $parentAccountId, currency: $currency, icon: $icon, color: $color, initialBalance: $initialBalance, comment: $comment, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AccountCreateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.accountType, accountType) ||
                other.accountType == accountType) &&
            (identical(other.parentAccountId, parentAccountId) ||
                other.parentAccountId == parentAccountId) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.initialBalance, initialBalance) ||
                other.initialBalance == initialBalance) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    category,
    accountType,
    parentAccountId,
    currency,
    icon,
    color,
    initialBalance,
    comment,
    status,
  );

  /// Create a copy of AccountCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AccountCreateImplCopyWith<_$AccountCreateImpl> get copyWith =>
      __$$AccountCreateImplCopyWithImpl<_$AccountCreateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AccountCreateImplToJson(this);
  }
}

abstract class _AccountCreate implements AccountCreate {
  const factory _AccountCreate({
    required final String name,
    @JsonKey(name: 'category') final String category,
    @JsonKey(name: 'accountType') final String accountType,
    @JsonKey(name: 'parentAccountId') final String? parentAccountId,
    final String currency,
    @JsonKey(name: 'icon') final String icon,
    @JsonKey(name: 'color') final String color,
    @JsonKey(name: 'initialBalance') final String initialBalance,
    @JsonKey(name: 'comment') final String comment,
    @JsonKey(name: 'status') final AccountStatus? status,
  }) = _$AccountCreateImpl;

  factory _AccountCreate.fromJson(Map<String, dynamic> json) =
      _$AccountCreateImpl.fromJson;

  @override
  String get name;
  @override
  @JsonKey(name: 'category')
  String get category;
  @override
  @JsonKey(name: 'accountType')
  String get accountType;
  @override
  @JsonKey(name: 'parentAccountId')
  String? get parentAccountId;
  @override
  String get currency;
  @override
  @JsonKey(name: 'icon')
  String get icon;
  @override
  @JsonKey(name: 'color')
  String get color;
  @override
  @JsonKey(name: 'initialBalance')
  String get initialBalance;
  @override
  @JsonKey(name: 'comment')
  String get comment;
  @override
  @JsonKey(name: 'status')
  AccountStatus? get status;

  /// Create a copy of AccountCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AccountCreateImplCopyWith<_$AccountCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AccountUpdate _$AccountUpdateFromJson(Map<String, dynamic> json) {
  return _AccountUpdate.fromJson(json);
}

/// @nodoc
mixin _$AccountUpdate {
  String? get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'category')
  String? get category => throw _privateConstructorUsedError;
  @JsonKey(name: 'accountType')
  String? get accountType => throw _privateConstructorUsedError;
  @JsonKey(name: 'parentAccountId')
  String? get parentAccountId => throw _privateConstructorUsedError;
  @JsonKey(name: 'currency')
  String? get currency => throw _privateConstructorUsedError;
  @JsonKey(name: 'icon')
  String? get icon => throw _privateConstructorUsedError;
  @JsonKey(name: 'color')
  String? get color => throw _privateConstructorUsedError;
  @JsonKey(name: 'comment')
  String? get comment => throw _privateConstructorUsedError;
  @JsonKey(name: 'hidden')
  bool? get hidden => throw _privateConstructorUsedError;
  @JsonKey(name: 'displayOrder')
  int? get displayOrder => throw _privateConstructorUsedError;
  @JsonKey(name: 'status')
  AccountStatus? get status => throw _privateConstructorUsedError;

  /// Serializes this AccountUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AccountUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AccountUpdateCopyWith<AccountUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AccountUpdateCopyWith<$Res> {
  factory $AccountUpdateCopyWith(
    AccountUpdate value,
    $Res Function(AccountUpdate) then,
  ) = _$AccountUpdateCopyWithImpl<$Res, AccountUpdate>;
  @useResult
  $Res call({
    String? name,
    @JsonKey(name: 'category') String? category,
    @JsonKey(name: 'accountType') String? accountType,
    @JsonKey(name: 'parentAccountId') String? parentAccountId,
    @JsonKey(name: 'currency') String? currency,
    @JsonKey(name: 'icon') String? icon,
    @JsonKey(name: 'color') String? color,
    @JsonKey(name: 'comment') String? comment,
    @JsonKey(name: 'hidden') bool? hidden,
    @JsonKey(name: 'displayOrder') int? displayOrder,
    @JsonKey(name: 'status') AccountStatus? status,
  });
}

/// @nodoc
class _$AccountUpdateCopyWithImpl<$Res, $Val extends AccountUpdate>
    implements $AccountUpdateCopyWith<$Res> {
  _$AccountUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AccountUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? category = freezed,
    Object? accountType = freezed,
    Object? parentAccountId = freezed,
    Object? currency = freezed,
    Object? icon = freezed,
    Object? color = freezed,
    Object? comment = freezed,
    Object? hidden = freezed,
    Object? displayOrder = freezed,
    Object? status = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            category: freezed == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String?,
            accountType: freezed == accountType
                ? _value.accountType
                : accountType // ignore: cast_nullable_to_non_nullable
                      as String?,
            parentAccountId: freezed == parentAccountId
                ? _value.parentAccountId
                : parentAccountId // ignore: cast_nullable_to_non_nullable
                      as String?,
            currency: freezed == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String?,
            icon: freezed == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as String?,
            color: freezed == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
                      as String?,
            comment: freezed == comment
                ? _value.comment
                : comment // ignore: cast_nullable_to_non_nullable
                      as String?,
            hidden: freezed == hidden
                ? _value.hidden
                : hidden // ignore: cast_nullable_to_non_nullable
                      as bool?,
            displayOrder: freezed == displayOrder
                ? _value.displayOrder
                : displayOrder // ignore: cast_nullable_to_non_nullable
                      as int?,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as AccountStatus?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AccountUpdateImplCopyWith<$Res>
    implements $AccountUpdateCopyWith<$Res> {
  factory _$$AccountUpdateImplCopyWith(
    _$AccountUpdateImpl value,
    $Res Function(_$AccountUpdateImpl) then,
  ) = __$$AccountUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? name,
    @JsonKey(name: 'category') String? category,
    @JsonKey(name: 'accountType') String? accountType,
    @JsonKey(name: 'parentAccountId') String? parentAccountId,
    @JsonKey(name: 'currency') String? currency,
    @JsonKey(name: 'icon') String? icon,
    @JsonKey(name: 'color') String? color,
    @JsonKey(name: 'comment') String? comment,
    @JsonKey(name: 'hidden') bool? hidden,
    @JsonKey(name: 'displayOrder') int? displayOrder,
    @JsonKey(name: 'status') AccountStatus? status,
  });
}

/// @nodoc
class __$$AccountUpdateImplCopyWithImpl<$Res>
    extends _$AccountUpdateCopyWithImpl<$Res, _$AccountUpdateImpl>
    implements _$$AccountUpdateImplCopyWith<$Res> {
  __$$AccountUpdateImplCopyWithImpl(
    _$AccountUpdateImpl _value,
    $Res Function(_$AccountUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AccountUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? category = freezed,
    Object? accountType = freezed,
    Object? parentAccountId = freezed,
    Object? currency = freezed,
    Object? icon = freezed,
    Object? color = freezed,
    Object? comment = freezed,
    Object? hidden = freezed,
    Object? displayOrder = freezed,
    Object? status = freezed,
  }) {
    return _then(
      _$AccountUpdateImpl(
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        category: freezed == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String?,
        accountType: freezed == accountType
            ? _value.accountType
            : accountType // ignore: cast_nullable_to_non_nullable
                  as String?,
        parentAccountId: freezed == parentAccountId
            ? _value.parentAccountId
            : parentAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        currency: freezed == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String?,
        icon: freezed == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as String?,
        color: freezed == color
            ? _value.color
            : color // ignore: cast_nullable_to_non_nullable
                  as String?,
        comment: freezed == comment
            ? _value.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String?,
        hidden: freezed == hidden
            ? _value.hidden
            : hidden // ignore: cast_nullable_to_non_nullable
                  as bool?,
        displayOrder: freezed == displayOrder
            ? _value.displayOrder
            : displayOrder // ignore: cast_nullable_to_non_nullable
                  as int?,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as AccountStatus?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AccountUpdateImpl implements _AccountUpdate {
  const _$AccountUpdateImpl({
    this.name,
    @JsonKey(name: 'category') this.category,
    @JsonKey(name: 'accountType') this.accountType,
    @JsonKey(name: 'parentAccountId') this.parentAccountId,
    @JsonKey(name: 'currency') this.currency,
    @JsonKey(name: 'icon') this.icon,
    @JsonKey(name: 'color') this.color,
    @JsonKey(name: 'comment') this.comment,
    @JsonKey(name: 'hidden') this.hidden,
    @JsonKey(name: 'displayOrder') this.displayOrder,
    @JsonKey(name: 'status') this.status,
  });

  factory _$AccountUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$AccountUpdateImplFromJson(json);

  @override
  final String? name;
  @override
  @JsonKey(name: 'category')
  final String? category;
  @override
  @JsonKey(name: 'accountType')
  final String? accountType;
  @override
  @JsonKey(name: 'parentAccountId')
  final String? parentAccountId;
  @override
  @JsonKey(name: 'currency')
  final String? currency;
  @override
  @JsonKey(name: 'icon')
  final String? icon;
  @override
  @JsonKey(name: 'color')
  final String? color;
  @override
  @JsonKey(name: 'comment')
  final String? comment;
  @override
  @JsonKey(name: 'hidden')
  final bool? hidden;
  @override
  @JsonKey(name: 'displayOrder')
  final int? displayOrder;
  @override
  @JsonKey(name: 'status')
  final AccountStatus? status;

  @override
  String toString() {
    return 'AccountUpdate(name: $name, category: $category, accountType: $accountType, parentAccountId: $parentAccountId, currency: $currency, icon: $icon, color: $color, comment: $comment, hidden: $hidden, displayOrder: $displayOrder, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AccountUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.accountType, accountType) ||
                other.accountType == accountType) &&
            (identical(other.parentAccountId, parentAccountId) ||
                other.parentAccountId == parentAccountId) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.hidden, hidden) || other.hidden == hidden) &&
            (identical(other.displayOrder, displayOrder) ||
                other.displayOrder == displayOrder) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    category,
    accountType,
    parentAccountId,
    currency,
    icon,
    color,
    comment,
    hidden,
    displayOrder,
    status,
  );

  /// Create a copy of AccountUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AccountUpdateImplCopyWith<_$AccountUpdateImpl> get copyWith =>
      __$$AccountUpdateImplCopyWithImpl<_$AccountUpdateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AccountUpdateImplToJson(this);
  }
}

abstract class _AccountUpdate implements AccountUpdate {
  const factory _AccountUpdate({
    final String? name,
    @JsonKey(name: 'category') final String? category,
    @JsonKey(name: 'accountType') final String? accountType,
    @JsonKey(name: 'parentAccountId') final String? parentAccountId,
    @JsonKey(name: 'currency') final String? currency,
    @JsonKey(name: 'icon') final String? icon,
    @JsonKey(name: 'color') final String? color,
    @JsonKey(name: 'comment') final String? comment,
    @JsonKey(name: 'hidden') final bool? hidden,
    @JsonKey(name: 'displayOrder') final int? displayOrder,
    @JsonKey(name: 'status') final AccountStatus? status,
  }) = _$AccountUpdateImpl;

  factory _AccountUpdate.fromJson(Map<String, dynamic> json) =
      _$AccountUpdateImpl.fromJson;

  @override
  String? get name;
  @override
  @JsonKey(name: 'category')
  String? get category;
  @override
  @JsonKey(name: 'accountType')
  String? get accountType;
  @override
  @JsonKey(name: 'parentAccountId')
  String? get parentAccountId;
  @override
  @JsonKey(name: 'currency')
  String? get currency;
  @override
  @JsonKey(name: 'icon')
  String? get icon;
  @override
  @JsonKey(name: 'color')
  String? get color;
  @override
  @JsonKey(name: 'comment')
  String? get comment;
  @override
  @JsonKey(name: 'hidden')
  bool? get hidden;
  @override
  @JsonKey(name: 'displayOrder')
  int? get displayOrder;
  @override
  @JsonKey(name: 'status')
  AccountStatus? get status;

  /// Create a copy of AccountUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AccountUpdateImplCopyWith<_$AccountUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AccountOut _$AccountOutFromJson(Map<String, dynamic> json) {
  return _AccountOut.fromJson(json);
}

/// @nodoc
mixin _$AccountOut {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'category')
  String get category => throw _privateConstructorUsedError;
  @JsonKey(name: 'accountType')
  String get accountType => throw _privateConstructorUsedError;
  @JsonKey(name: 'parentAccountId')
  String? get parentAccountId => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  @JsonKey(name: 'balance')
  String get balance => throw _privateConstructorUsedError;
  @JsonKey(name: 'icon')
  String get icon => throw _privateConstructorUsedError;
  @JsonKey(name: 'color')
  String get color => throw _privateConstructorUsedError;
  @JsonKey(name: 'comment')
  String get comment => throw _privateConstructorUsedError;
  @JsonKey(name: 'displayOrder')
  int get displayOrder => throw _privateConstructorUsedError;
  @JsonKey(name: 'hidden')
  bool get hidden => throw _privateConstructorUsedError;
  @JsonKey(name: 'deleted')
  bool get deleted => throw _privateConstructorUsedError;
  @JsonKey(name: 'status')
  AccountStatus get status => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this AccountOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AccountOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AccountOutCopyWith<AccountOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AccountOutCopyWith<$Res> {
  factory $AccountOutCopyWith(
    AccountOut value,
    $Res Function(AccountOut) then,
  ) = _$AccountOutCopyWithImpl<$Res, AccountOut>;
  @useResult
  $Res call({
    String id,
    String name,
    @JsonKey(name: 'category') String category,
    @JsonKey(name: 'accountType') String accountType,
    @JsonKey(name: 'parentAccountId') String? parentAccountId,
    String currency,
    @JsonKey(name: 'balance') String balance,
    @JsonKey(name: 'icon') String icon,
    @JsonKey(name: 'color') String color,
    @JsonKey(name: 'comment') String comment,
    @JsonKey(name: 'displayOrder') int displayOrder,
    @JsonKey(name: 'hidden') bool hidden,
    @JsonKey(name: 'deleted') bool deleted,
    @JsonKey(name: 'status') AccountStatus status,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$AccountOutCopyWithImpl<$Res, $Val extends AccountOut>
    implements $AccountOutCopyWith<$Res> {
  _$AccountOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AccountOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? category = null,
    Object? accountType = null,
    Object? parentAccountId = freezed,
    Object? currency = null,
    Object? balance = null,
    Object? icon = null,
    Object? color = null,
    Object? comment = null,
    Object? displayOrder = null,
    Object? hidden = null,
    Object? deleted = null,
    Object? status = null,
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
            category: null == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String,
            accountType: null == accountType
                ? _value.accountType
                : accountType // ignore: cast_nullable_to_non_nullable
                      as String,
            parentAccountId: freezed == parentAccountId
                ? _value.parentAccountId
                : parentAccountId // ignore: cast_nullable_to_non_nullable
                      as String?,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            balance: null == balance
                ? _value.balance
                : balance // ignore: cast_nullable_to_non_nullable
                      as String,
            icon: null == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as String,
            color: null == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
                      as String,
            comment: null == comment
                ? _value.comment
                : comment // ignore: cast_nullable_to_non_nullable
                      as String,
            displayOrder: null == displayOrder
                ? _value.displayOrder
                : displayOrder // ignore: cast_nullable_to_non_nullable
                      as int,
            hidden: null == hidden
                ? _value.hidden
                : hidden // ignore: cast_nullable_to_non_nullable
                      as bool,
            deleted: null == deleted
                ? _value.deleted
                : deleted // ignore: cast_nullable_to_non_nullable
                      as bool,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as AccountStatus,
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
abstract class _$$AccountOutImplCopyWith<$Res>
    implements $AccountOutCopyWith<$Res> {
  factory _$$AccountOutImplCopyWith(
    _$AccountOutImpl value,
    $Res Function(_$AccountOutImpl) then,
  ) = __$$AccountOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    @JsonKey(name: 'category') String category,
    @JsonKey(name: 'accountType') String accountType,
    @JsonKey(name: 'parentAccountId') String? parentAccountId,
    String currency,
    @JsonKey(name: 'balance') String balance,
    @JsonKey(name: 'icon') String icon,
    @JsonKey(name: 'color') String color,
    @JsonKey(name: 'comment') String comment,
    @JsonKey(name: 'displayOrder') int displayOrder,
    @JsonKey(name: 'hidden') bool hidden,
    @JsonKey(name: 'deleted') bool deleted,
    @JsonKey(name: 'status') AccountStatus status,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$AccountOutImplCopyWithImpl<$Res>
    extends _$AccountOutCopyWithImpl<$Res, _$AccountOutImpl>
    implements _$$AccountOutImplCopyWith<$Res> {
  __$$AccountOutImplCopyWithImpl(
    _$AccountOutImpl _value,
    $Res Function(_$AccountOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AccountOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? category = null,
    Object? accountType = null,
    Object? parentAccountId = freezed,
    Object? currency = null,
    Object? balance = null,
    Object? icon = null,
    Object? color = null,
    Object? comment = null,
    Object? displayOrder = null,
    Object? hidden = null,
    Object? deleted = null,
    Object? status = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$AccountOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        category: null == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String,
        accountType: null == accountType
            ? _value.accountType
            : accountType // ignore: cast_nullable_to_non_nullable
                  as String,
        parentAccountId: freezed == parentAccountId
            ? _value.parentAccountId
            : parentAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        balance: null == balance
            ? _value.balance
            : balance // ignore: cast_nullable_to_non_nullable
                  as String,
        icon: null == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as String,
        color: null == color
            ? _value.color
            : color // ignore: cast_nullable_to_non_nullable
                  as String,
        comment: null == comment
            ? _value.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String,
        displayOrder: null == displayOrder
            ? _value.displayOrder
            : displayOrder // ignore: cast_nullable_to_non_nullable
                  as int,
        hidden: null == hidden
            ? _value.hidden
            : hidden // ignore: cast_nullable_to_non_nullable
                  as bool,
        deleted: null == deleted
            ? _value.deleted
            : deleted // ignore: cast_nullable_to_non_nullable
                  as bool,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as AccountStatus,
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
class _$AccountOutImpl implements _AccountOut {
  const _$AccountOutImpl({
    required this.id,
    required this.name,
    @JsonKey(name: 'category') this.category = '',
    @JsonKey(name: 'accountType') this.accountType = '',
    @JsonKey(name: 'parentAccountId') this.parentAccountId,
    this.currency = 'eur',
    @JsonKey(name: 'balance') this.balance = '0',
    @JsonKey(name: 'icon') this.icon = '0',
    @JsonKey(name: 'color') this.color = '#9E9E9E',
    @JsonKey(name: 'comment') this.comment = '',
    @JsonKey(name: 'displayOrder') this.displayOrder = 0,
    @JsonKey(name: 'hidden') this.hidden = false,
    @JsonKey(name: 'deleted') this.deleted = false,
    @JsonKey(name: 'status') this.status = AccountStatus.active,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
  });

  factory _$AccountOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$AccountOutImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey(name: 'category')
  final String category;
  @override
  @JsonKey(name: 'accountType')
  final String accountType;
  @override
  @JsonKey(name: 'parentAccountId')
  final String? parentAccountId;
  @override
  @JsonKey()
  final String currency;
  @override
  @JsonKey(name: 'balance')
  final String balance;
  @override
  @JsonKey(name: 'icon')
  final String icon;
  @override
  @JsonKey(name: 'color')
  final String color;
  @override
  @JsonKey(name: 'comment')
  final String comment;
  @override
  @JsonKey(name: 'displayOrder')
  final int displayOrder;
  @override
  @JsonKey(name: 'hidden')
  final bool hidden;
  @override
  @JsonKey(name: 'deleted')
  final bool deleted;
  @override
  @JsonKey(name: 'status')
  final AccountStatus status;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'AccountOut(id: $id, name: $name, category: $category, accountType: $accountType, parentAccountId: $parentAccountId, currency: $currency, balance: $balance, icon: $icon, color: $color, comment: $comment, displayOrder: $displayOrder, hidden: $hidden, deleted: $deleted, status: $status, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AccountOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.accountType, accountType) ||
                other.accountType == accountType) &&
            (identical(other.parentAccountId, parentAccountId) ||
                other.parentAccountId == parentAccountId) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.balance, balance) || other.balance == balance) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.displayOrder, displayOrder) ||
                other.displayOrder == displayOrder) &&
            (identical(other.hidden, hidden) || other.hidden == hidden) &&
            (identical(other.deleted, deleted) || other.deleted == deleted) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    category,
    accountType,
    parentAccountId,
    currency,
    balance,
    icon,
    color,
    comment,
    displayOrder,
    hidden,
    deleted,
    status,
    createdAt,
    updatedAt,
  );

  /// Create a copy of AccountOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AccountOutImplCopyWith<_$AccountOutImpl> get copyWith =>
      __$$AccountOutImplCopyWithImpl<_$AccountOutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AccountOutImplToJson(this);
  }
}

abstract class _AccountOut implements AccountOut {
  const factory _AccountOut({
    required final String id,
    required final String name,
    @JsonKey(name: 'category') final String category,
    @JsonKey(name: 'accountType') final String accountType,
    @JsonKey(name: 'parentAccountId') final String? parentAccountId,
    final String currency,
    @JsonKey(name: 'balance') final String balance,
    @JsonKey(name: 'icon') final String icon,
    @JsonKey(name: 'color') final String color,
    @JsonKey(name: 'comment') final String comment,
    @JsonKey(name: 'displayOrder') final int displayOrder,
    @JsonKey(name: 'hidden') final bool hidden,
    @JsonKey(name: 'deleted') final bool deleted,
    @JsonKey(name: 'status') final AccountStatus status,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
  }) = _$AccountOutImpl;

  factory _AccountOut.fromJson(Map<String, dynamic> json) =
      _$AccountOutImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  @JsonKey(name: 'category')
  String get category;
  @override
  @JsonKey(name: 'accountType')
  String get accountType;
  @override
  @JsonKey(name: 'parentAccountId')
  String? get parentAccountId;
  @override
  String get currency;
  @override
  @JsonKey(name: 'balance')
  String get balance;
  @override
  @JsonKey(name: 'icon')
  String get icon;
  @override
  @JsonKey(name: 'color')
  String get color;
  @override
  @JsonKey(name: 'comment')
  String get comment;
  @override
  @JsonKey(name: 'displayOrder')
  int get displayOrder;
  @override
  @JsonKey(name: 'hidden')
  bool get hidden;
  @override
  @JsonKey(name: 'deleted')
  bool get deleted;
  @override
  @JsonKey(name: 'status')
  AccountStatus get status;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;

  /// Create a copy of AccountOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AccountOutImplCopyWith<_$AccountOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AccountBalanceOut _$AccountBalanceOutFromJson(Map<String, dynamic> json) {
  return _AccountBalanceOut.fromJson(json);
}

/// @nodoc
mixin _$AccountBalanceOut {
  // ponytail: live-balance endpoint returns only {"balance": "..."}.
  // The caller already knows the id from the URL path, so it's optional.
  @JsonKey(name: 'accountId')
  String get accountId => throw _privateConstructorUsedError;
  @JsonKey(name: 'balance')
  String get balance => throw _privateConstructorUsedError;

  /// Serializes this AccountBalanceOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AccountBalanceOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AccountBalanceOutCopyWith<AccountBalanceOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AccountBalanceOutCopyWith<$Res> {
  factory $AccountBalanceOutCopyWith(
    AccountBalanceOut value,
    $Res Function(AccountBalanceOut) then,
  ) = _$AccountBalanceOutCopyWithImpl<$Res, AccountBalanceOut>;
  @useResult
  $Res call({
    @JsonKey(name: 'accountId') String accountId,
    @JsonKey(name: 'balance') String balance,
  });
}

/// @nodoc
class _$AccountBalanceOutCopyWithImpl<$Res, $Val extends AccountBalanceOut>
    implements $AccountBalanceOutCopyWith<$Res> {
  _$AccountBalanceOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AccountBalanceOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? accountId = null, Object? balance = null}) {
    return _then(
      _value.copyWith(
            accountId: null == accountId
                ? _value.accountId
                : accountId // ignore: cast_nullable_to_non_nullable
                      as String,
            balance: null == balance
                ? _value.balance
                : balance // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AccountBalanceOutImplCopyWith<$Res>
    implements $AccountBalanceOutCopyWith<$Res> {
  factory _$$AccountBalanceOutImplCopyWith(
    _$AccountBalanceOutImpl value,
    $Res Function(_$AccountBalanceOutImpl) then,
  ) = __$$AccountBalanceOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'accountId') String accountId,
    @JsonKey(name: 'balance') String balance,
  });
}

/// @nodoc
class __$$AccountBalanceOutImplCopyWithImpl<$Res>
    extends _$AccountBalanceOutCopyWithImpl<$Res, _$AccountBalanceOutImpl>
    implements _$$AccountBalanceOutImplCopyWith<$Res> {
  __$$AccountBalanceOutImplCopyWithImpl(
    _$AccountBalanceOutImpl _value,
    $Res Function(_$AccountBalanceOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AccountBalanceOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? accountId = null, Object? balance = null}) {
    return _then(
      _$AccountBalanceOutImpl(
        accountId: null == accountId
            ? _value.accountId
            : accountId // ignore: cast_nullable_to_non_nullable
                  as String,
        balance: null == balance
            ? _value.balance
            : balance // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AccountBalanceOutImpl implements _AccountBalanceOut {
  const _$AccountBalanceOutImpl({
    @JsonKey(name: 'accountId') this.accountId = '',
    @JsonKey(name: 'balance') this.balance = '0',
  });

  factory _$AccountBalanceOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$AccountBalanceOutImplFromJson(json);

  // ponytail: live-balance endpoint returns only {"balance": "..."}.
  // The caller already knows the id from the URL path, so it's optional.
  @override
  @JsonKey(name: 'accountId')
  final String accountId;
  @override
  @JsonKey(name: 'balance')
  final String balance;

  @override
  String toString() {
    return 'AccountBalanceOut(accountId: $accountId, balance: $balance)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AccountBalanceOutImpl &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.balance, balance) || other.balance == balance));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, accountId, balance);

  /// Create a copy of AccountBalanceOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AccountBalanceOutImplCopyWith<_$AccountBalanceOutImpl> get copyWith =>
      __$$AccountBalanceOutImplCopyWithImpl<_$AccountBalanceOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AccountBalanceOutImplToJson(this);
  }
}

abstract class _AccountBalanceOut implements AccountBalanceOut {
  const factory _AccountBalanceOut({
    @JsonKey(name: 'accountId') final String accountId,
    @JsonKey(name: 'balance') final String balance,
  }) = _$AccountBalanceOutImpl;

  factory _AccountBalanceOut.fromJson(Map<String, dynamic> json) =
      _$AccountBalanceOutImpl.fromJson;

  // ponytail: live-balance endpoint returns only {"balance": "..."}.
  // The caller already knows the id from the URL path, so it's optional.
  @override
  @JsonKey(name: 'accountId')
  String get accountId;
  @override
  @JsonKey(name: 'balance')
  String get balance;

  /// Create a copy of AccountBalanceOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AccountBalanceOutImplCopyWith<_$AccountBalanceOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MoveTransactionsRequest _$MoveTransactionsRequestFromJson(
  Map<String, dynamic> json,
) {
  return _MoveTransactionsRequest.fromJson(json);
}

/// @nodoc
mixin _$MoveTransactionsRequest {
  @JsonKey(name: 'targetAccountId')
  String get targetAccountId => throw _privateConstructorUsedError;

  /// Serializes this MoveTransactionsRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MoveTransactionsRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MoveTransactionsRequestCopyWith<MoveTransactionsRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MoveTransactionsRequestCopyWith<$Res> {
  factory $MoveTransactionsRequestCopyWith(
    MoveTransactionsRequest value,
    $Res Function(MoveTransactionsRequest) then,
  ) = _$MoveTransactionsRequestCopyWithImpl<$Res, MoveTransactionsRequest>;
  @useResult
  $Res call({@JsonKey(name: 'targetAccountId') String targetAccountId});
}

/// @nodoc
class _$MoveTransactionsRequestCopyWithImpl<
  $Res,
  $Val extends MoveTransactionsRequest
>
    implements $MoveTransactionsRequestCopyWith<$Res> {
  _$MoveTransactionsRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MoveTransactionsRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? targetAccountId = null}) {
    return _then(
      _value.copyWith(
            targetAccountId: null == targetAccountId
                ? _value.targetAccountId
                : targetAccountId // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MoveTransactionsRequestImplCopyWith<$Res>
    implements $MoveTransactionsRequestCopyWith<$Res> {
  factory _$$MoveTransactionsRequestImplCopyWith(
    _$MoveTransactionsRequestImpl value,
    $Res Function(_$MoveTransactionsRequestImpl) then,
  ) = __$$MoveTransactionsRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: 'targetAccountId') String targetAccountId});
}

/// @nodoc
class __$$MoveTransactionsRequestImplCopyWithImpl<$Res>
    extends
        _$MoveTransactionsRequestCopyWithImpl<
          $Res,
          _$MoveTransactionsRequestImpl
        >
    implements _$$MoveTransactionsRequestImplCopyWith<$Res> {
  __$$MoveTransactionsRequestImplCopyWithImpl(
    _$MoveTransactionsRequestImpl _value,
    $Res Function(_$MoveTransactionsRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MoveTransactionsRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? targetAccountId = null}) {
    return _then(
      _$MoveTransactionsRequestImpl(
        targetAccountId: null == targetAccountId
            ? _value.targetAccountId
            : targetAccountId // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MoveTransactionsRequestImpl implements _MoveTransactionsRequest {
  const _$MoveTransactionsRequestImpl({
    @JsonKey(name: 'targetAccountId') required this.targetAccountId,
  });

  factory _$MoveTransactionsRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$MoveTransactionsRequestImplFromJson(json);

  @override
  @JsonKey(name: 'targetAccountId')
  final String targetAccountId;

  @override
  String toString() {
    return 'MoveTransactionsRequest(targetAccountId: $targetAccountId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MoveTransactionsRequestImpl &&
            (identical(other.targetAccountId, targetAccountId) ||
                other.targetAccountId == targetAccountId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, targetAccountId);

  /// Create a copy of MoveTransactionsRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MoveTransactionsRequestImplCopyWith<_$MoveTransactionsRequestImpl>
  get copyWith =>
      __$$MoveTransactionsRequestImplCopyWithImpl<
        _$MoveTransactionsRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MoveTransactionsRequestImplToJson(this);
  }
}

abstract class _MoveTransactionsRequest implements MoveTransactionsRequest {
  const factory _MoveTransactionsRequest({
    @JsonKey(name: 'targetAccountId') required final String targetAccountId,
  }) = _$MoveTransactionsRequestImpl;

  factory _MoveTransactionsRequest.fromJson(Map<String, dynamic> json) =
      _$MoveTransactionsRequestImpl.fromJson;

  @override
  @JsonKey(name: 'targetAccountId')
  String get targetAccountId;

  /// Create a copy of MoveTransactionsRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MoveTransactionsRequestImplCopyWith<_$MoveTransactionsRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ReconciliationRow _$ReconciliationRowFromJson(Map<String, dynamic> json) {
  return _ReconciliationRow.fromJson(json);
}

/// @nodoc
mixin _$ReconciliationRow {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'transactionTime')
  String get transactionTime => throw _privateConstructorUsedError;
  @JsonKey(name: 'amount')
  String get amount => throw _privateConstructorUsedError;
  @JsonKey(name: 'runningBalance')
  String get runningBalance => throw _privateConstructorUsedError;
  String get comment => throw _privateConstructorUsedError;

  /// Serializes this ReconciliationRow to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ReconciliationRow
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReconciliationRowCopyWith<ReconciliationRow> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReconciliationRowCopyWith<$Res> {
  factory $ReconciliationRowCopyWith(
    ReconciliationRow value,
    $Res Function(ReconciliationRow) then,
  ) = _$ReconciliationRowCopyWithImpl<$Res, ReconciliationRow>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'transactionTime') String transactionTime,
    @JsonKey(name: 'amount') String amount,
    @JsonKey(name: 'runningBalance') String runningBalance,
    String comment,
  });
}

/// @nodoc
class _$ReconciliationRowCopyWithImpl<$Res, $Val extends ReconciliationRow>
    implements $ReconciliationRowCopyWith<$Res> {
  _$ReconciliationRowCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReconciliationRow
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? transactionTime = null,
    Object? amount = null,
    Object? runningBalance = null,
    Object? comment = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            transactionTime: null == transactionTime
                ? _value.transactionTime
                : transactionTime // ignore: cast_nullable_to_non_nullable
                      as String,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as String,
            runningBalance: null == runningBalance
                ? _value.runningBalance
                : runningBalance // ignore: cast_nullable_to_non_nullable
                      as String,
            comment: null == comment
                ? _value.comment
                : comment // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ReconciliationRowImplCopyWith<$Res>
    implements $ReconciliationRowCopyWith<$Res> {
  factory _$$ReconciliationRowImplCopyWith(
    _$ReconciliationRowImpl value,
    $Res Function(_$ReconciliationRowImpl) then,
  ) = __$$ReconciliationRowImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'transactionTime') String transactionTime,
    @JsonKey(name: 'amount') String amount,
    @JsonKey(name: 'runningBalance') String runningBalance,
    String comment,
  });
}

/// @nodoc
class __$$ReconciliationRowImplCopyWithImpl<$Res>
    extends _$ReconciliationRowCopyWithImpl<$Res, _$ReconciliationRowImpl>
    implements _$$ReconciliationRowImplCopyWith<$Res> {
  __$$ReconciliationRowImplCopyWithImpl(
    _$ReconciliationRowImpl _value,
    $Res Function(_$ReconciliationRowImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReconciliationRow
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? transactionTime = null,
    Object? amount = null,
    Object? runningBalance = null,
    Object? comment = null,
  }) {
    return _then(
      _$ReconciliationRowImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        transactionTime: null == transactionTime
            ? _value.transactionTime
            : transactionTime // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as String,
        runningBalance: null == runningBalance
            ? _value.runningBalance
            : runningBalance // ignore: cast_nullable_to_non_nullable
                  as String,
        comment: null == comment
            ? _value.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ReconciliationRowImpl implements _ReconciliationRow {
  const _$ReconciliationRowImpl({
    required this.id,
    @JsonKey(name: 'transactionTime') this.transactionTime = '0',
    @JsonKey(name: 'amount') this.amount = '0',
    @JsonKey(name: 'runningBalance') this.runningBalance = '0',
    this.comment = '',
  });

  factory _$ReconciliationRowImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReconciliationRowImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'transactionTime')
  final String transactionTime;
  @override
  @JsonKey(name: 'amount')
  final String amount;
  @override
  @JsonKey(name: 'runningBalance')
  final String runningBalance;
  @override
  @JsonKey()
  final String comment;

  @override
  String toString() {
    return 'ReconciliationRow(id: $id, transactionTime: $transactionTime, amount: $amount, runningBalance: $runningBalance, comment: $comment)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReconciliationRowImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.transactionTime, transactionTime) ||
                other.transactionTime == transactionTime) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.runningBalance, runningBalance) ||
                other.runningBalance == runningBalance) &&
            (identical(other.comment, comment) || other.comment == comment));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    transactionTime,
    amount,
    runningBalance,
    comment,
  );

  /// Create a copy of ReconciliationRow
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReconciliationRowImplCopyWith<_$ReconciliationRowImpl> get copyWith =>
      __$$ReconciliationRowImplCopyWithImpl<_$ReconciliationRowImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ReconciliationRowImplToJson(this);
  }
}

abstract class _ReconciliationRow implements ReconciliationRow {
  const factory _ReconciliationRow({
    required final String id,
    @JsonKey(name: 'transactionTime') final String transactionTime,
    @JsonKey(name: 'amount') final String amount,
    @JsonKey(name: 'runningBalance') final String runningBalance,
    final String comment,
  }) = _$ReconciliationRowImpl;

  factory _ReconciliationRow.fromJson(Map<String, dynamic> json) =
      _$ReconciliationRowImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'transactionTime')
  String get transactionTime;
  @override
  @JsonKey(name: 'amount')
  String get amount;
  @override
  @JsonKey(name: 'runningBalance')
  String get runningBalance;
  @override
  String get comment;

  /// Create a copy of ReconciliationRow
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReconciliationRowImplCopyWith<_$ReconciliationRowImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ReconciliationStatement _$ReconciliationStatementFromJson(
  Map<String, dynamic> json,
) {
  return _ReconciliationStatement.fromJson(json);
}

/// @nodoc
mixin _$ReconciliationStatement {
  @JsonKey(name: 'accountId')
  String get accountId => throw _privateConstructorUsedError;
  List<ReconciliationRow> get rows => throw _privateConstructorUsedError;

  /// Serializes this ReconciliationStatement to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ReconciliationStatement
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReconciliationStatementCopyWith<ReconciliationStatement> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReconciliationStatementCopyWith<$Res> {
  factory $ReconciliationStatementCopyWith(
    ReconciliationStatement value,
    $Res Function(ReconciliationStatement) then,
  ) = _$ReconciliationStatementCopyWithImpl<$Res, ReconciliationStatement>;
  @useResult
  $Res call({
    @JsonKey(name: 'accountId') String accountId,
    List<ReconciliationRow> rows,
  });
}

/// @nodoc
class _$ReconciliationStatementCopyWithImpl<
  $Res,
  $Val extends ReconciliationStatement
>
    implements $ReconciliationStatementCopyWith<$Res> {
  _$ReconciliationStatementCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReconciliationStatement
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? accountId = null, Object? rows = null}) {
    return _then(
      _value.copyWith(
            accountId: null == accountId
                ? _value.accountId
                : accountId // ignore: cast_nullable_to_non_nullable
                      as String,
            rows: null == rows
                ? _value.rows
                : rows // ignore: cast_nullable_to_non_nullable
                      as List<ReconciliationRow>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ReconciliationStatementImplCopyWith<$Res>
    implements $ReconciliationStatementCopyWith<$Res> {
  factory _$$ReconciliationStatementImplCopyWith(
    _$ReconciliationStatementImpl value,
    $Res Function(_$ReconciliationStatementImpl) then,
  ) = __$$ReconciliationStatementImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'accountId') String accountId,
    List<ReconciliationRow> rows,
  });
}

/// @nodoc
class __$$ReconciliationStatementImplCopyWithImpl<$Res>
    extends
        _$ReconciliationStatementCopyWithImpl<
          $Res,
          _$ReconciliationStatementImpl
        >
    implements _$$ReconciliationStatementImplCopyWith<$Res> {
  __$$ReconciliationStatementImplCopyWithImpl(
    _$ReconciliationStatementImpl _value,
    $Res Function(_$ReconciliationStatementImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReconciliationStatement
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? accountId = null, Object? rows = null}) {
    return _then(
      _$ReconciliationStatementImpl(
        accountId: null == accountId
            ? _value.accountId
            : accountId // ignore: cast_nullable_to_non_nullable
                  as String,
        rows: null == rows
            ? _value._rows
            : rows // ignore: cast_nullable_to_non_nullable
                  as List<ReconciliationRow>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ReconciliationStatementImpl implements _ReconciliationStatement {
  const _$ReconciliationStatementImpl({
    @JsonKey(name: 'accountId') required this.accountId,
    final List<ReconciliationRow> rows = const <ReconciliationRow>[],
  }) : _rows = rows;

  factory _$ReconciliationStatementImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReconciliationStatementImplFromJson(json);

  @override
  @JsonKey(name: 'accountId')
  final String accountId;
  final List<ReconciliationRow> _rows;
  @override
  @JsonKey()
  List<ReconciliationRow> get rows {
    if (_rows is EqualUnmodifiableListView) return _rows;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rows);
  }

  @override
  String toString() {
    return 'ReconciliationStatement(accountId: $accountId, rows: $rows)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReconciliationStatementImpl &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            const DeepCollectionEquality().equals(other._rows, _rows));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    accountId,
    const DeepCollectionEquality().hash(_rows),
  );

  /// Create a copy of ReconciliationStatement
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReconciliationStatementImplCopyWith<_$ReconciliationStatementImpl>
  get copyWith =>
      __$$ReconciliationStatementImplCopyWithImpl<
        _$ReconciliationStatementImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReconciliationStatementImplToJson(this);
  }
}

abstract class _ReconciliationStatement implements ReconciliationStatement {
  const factory _ReconciliationStatement({
    @JsonKey(name: 'accountId') required final String accountId,
    final List<ReconciliationRow> rows,
  }) = _$ReconciliationStatementImpl;

  factory _ReconciliationStatement.fromJson(Map<String, dynamic> json) =
      _$ReconciliationStatementImpl.fromJson;

  @override
  @JsonKey(name: 'accountId')
  String get accountId;
  @override
  List<ReconciliationRow> get rows;

  /// Create a copy of ReconciliationStatement
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReconciliationStatementImplCopyWith<_$ReconciliationStatementImpl>
  get copyWith => throw _privateConstructorUsedError;
}

CategoryCreate _$CategoryCreateFromJson(Map<String, dynamic> json) {
  return _CategoryCreate.fromJson(json);
}

/// @nodoc
mixin _$CategoryCreate {
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'parentCategoryId')
  String? get parentId => throw _privateConstructorUsedError;
  String get color => throw _privateConstructorUsedError;
  String get icon => throw _privateConstructorUsedError;
  @JsonKey(name: 'categoryType')
  String? get categoryType => throw _privateConstructorUsedError;

  /// Serializes this CategoryCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CategoryCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CategoryCreateCopyWith<CategoryCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoryCreateCopyWith<$Res> {
  factory $CategoryCreateCopyWith(
    CategoryCreate value,
    $Res Function(CategoryCreate) then,
  ) = _$CategoryCreateCopyWithImpl<$Res, CategoryCreate>;
  @useResult
  $Res call({
    String name,
    @JsonKey(name: 'parentCategoryId') String? parentId,
    String color,
    String icon,
    @JsonKey(name: 'categoryType') String? categoryType,
  });
}

/// @nodoc
class _$CategoryCreateCopyWithImpl<$Res, $Val extends CategoryCreate>
    implements $CategoryCreateCopyWith<$Res> {
  _$CategoryCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CategoryCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? parentId = freezed,
    Object? color = null,
    Object? icon = null,
    Object? categoryType = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            parentId: freezed == parentId
                ? _value.parentId
                : parentId // ignore: cast_nullable_to_non_nullable
                      as String?,
            color: null == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
                      as String,
            icon: null == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as String,
            categoryType: freezed == categoryType
                ? _value.categoryType
                : categoryType // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CategoryCreateImplCopyWith<$Res>
    implements $CategoryCreateCopyWith<$Res> {
  factory _$$CategoryCreateImplCopyWith(
    _$CategoryCreateImpl value,
    $Res Function(_$CategoryCreateImpl) then,
  ) = __$$CategoryCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    @JsonKey(name: 'parentCategoryId') String? parentId,
    String color,
    String icon,
    @JsonKey(name: 'categoryType') String? categoryType,
  });
}

/// @nodoc
class __$$CategoryCreateImplCopyWithImpl<$Res>
    extends _$CategoryCreateCopyWithImpl<$Res, _$CategoryCreateImpl>
    implements _$$CategoryCreateImplCopyWith<$Res> {
  __$$CategoryCreateImplCopyWithImpl(
    _$CategoryCreateImpl _value,
    $Res Function(_$CategoryCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CategoryCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? parentId = freezed,
    Object? color = null,
    Object? icon = null,
    Object? categoryType = freezed,
  }) {
    return _then(
      _$CategoryCreateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        parentId: freezed == parentId
            ? _value.parentId
            : parentId // ignore: cast_nullable_to_non_nullable
                  as String?,
        color: null == color
            ? _value.color
            : color // ignore: cast_nullable_to_non_nullable
                  as String,
        icon: null == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as String,
        categoryType: freezed == categoryType
            ? _value.categoryType
            : categoryType // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CategoryCreateImpl implements _CategoryCreate {
  const _$CategoryCreateImpl({
    required this.name,
    @JsonKey(name: 'parentCategoryId') this.parentId,
    this.color = '#F44336',
    this.icon = 'category_outlined',
    @JsonKey(name: 'categoryType') this.categoryType,
  });

  factory _$CategoryCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryCreateImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey(name: 'parentCategoryId')
  final String? parentId;
  @override
  @JsonKey()
  final String color;
  @override
  @JsonKey()
  final String icon;
  @override
  @JsonKey(name: 'categoryType')
  final String? categoryType;

  @override
  String toString() {
    return 'CategoryCreate(name: $name, parentId: $parentId, color: $color, icon: $icon, categoryType: $categoryType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryCreateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.parentId, parentId) ||
                other.parentId == parentId) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.categoryType, categoryType) ||
                other.categoryType == categoryType));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, name, parentId, color, icon, categoryType);

  /// Create a copy of CategoryCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CategoryCreateImplCopyWith<_$CategoryCreateImpl> get copyWith =>
      __$$CategoryCreateImplCopyWithImpl<_$CategoryCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CategoryCreateImplToJson(this);
  }
}

abstract class _CategoryCreate implements CategoryCreate {
  const factory _CategoryCreate({
    required final String name,
    @JsonKey(name: 'parentCategoryId') final String? parentId,
    final String color,
    final String icon,
    @JsonKey(name: 'categoryType') final String? categoryType,
  }) = _$CategoryCreateImpl;

  factory _CategoryCreate.fromJson(Map<String, dynamic> json) =
      _$CategoryCreateImpl.fromJson;

  @override
  String get name;
  @override
  @JsonKey(name: 'parentCategoryId')
  String? get parentId;
  @override
  String get color;
  @override
  String get icon;
  @override
  @JsonKey(name: 'categoryType')
  String? get categoryType;

  /// Create a copy of CategoryCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CategoryCreateImplCopyWith<_$CategoryCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CategoryUpdate _$CategoryUpdateFromJson(Map<String, dynamic> json) {
  return _CategoryUpdate.fromJson(json);
}

/// @nodoc
mixin _$CategoryUpdate {
  String? get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'parentCategoryId')
  String? get parentId => throw _privateConstructorUsedError;
  String? get color => throw _privateConstructorUsedError;
  String? get icon => throw _privateConstructorUsedError;
  @JsonKey(name: 'categoryType')
  String? get categoryType => throw _privateConstructorUsedError;

  /// Serializes this CategoryUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CategoryUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CategoryUpdateCopyWith<CategoryUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoryUpdateCopyWith<$Res> {
  factory $CategoryUpdateCopyWith(
    CategoryUpdate value,
    $Res Function(CategoryUpdate) then,
  ) = _$CategoryUpdateCopyWithImpl<$Res, CategoryUpdate>;
  @useResult
  $Res call({
    String? name,
    @JsonKey(name: 'parentCategoryId') String? parentId,
    String? color,
    String? icon,
    @JsonKey(name: 'categoryType') String? categoryType,
  });
}

/// @nodoc
class _$CategoryUpdateCopyWithImpl<$Res, $Val extends CategoryUpdate>
    implements $CategoryUpdateCopyWith<$Res> {
  _$CategoryUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CategoryUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? parentId = freezed,
    Object? color = freezed,
    Object? icon = freezed,
    Object? categoryType = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            parentId: freezed == parentId
                ? _value.parentId
                : parentId // ignore: cast_nullable_to_non_nullable
                      as String?,
            color: freezed == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
                      as String?,
            icon: freezed == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as String?,
            categoryType: freezed == categoryType
                ? _value.categoryType
                : categoryType // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CategoryUpdateImplCopyWith<$Res>
    implements $CategoryUpdateCopyWith<$Res> {
  factory _$$CategoryUpdateImplCopyWith(
    _$CategoryUpdateImpl value,
    $Res Function(_$CategoryUpdateImpl) then,
  ) = __$$CategoryUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? name,
    @JsonKey(name: 'parentCategoryId') String? parentId,
    String? color,
    String? icon,
    @JsonKey(name: 'categoryType') String? categoryType,
  });
}

/// @nodoc
class __$$CategoryUpdateImplCopyWithImpl<$Res>
    extends _$CategoryUpdateCopyWithImpl<$Res, _$CategoryUpdateImpl>
    implements _$$CategoryUpdateImplCopyWith<$Res> {
  __$$CategoryUpdateImplCopyWithImpl(
    _$CategoryUpdateImpl _value,
    $Res Function(_$CategoryUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CategoryUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? parentId = freezed,
    Object? color = freezed,
    Object? icon = freezed,
    Object? categoryType = freezed,
  }) {
    return _then(
      _$CategoryUpdateImpl(
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        parentId: freezed == parentId
            ? _value.parentId
            : parentId // ignore: cast_nullable_to_non_nullable
                  as String?,
        color: freezed == color
            ? _value.color
            : color // ignore: cast_nullable_to_non_nullable
                  as String?,
        icon: freezed == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as String?,
        categoryType: freezed == categoryType
            ? _value.categoryType
            : categoryType // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CategoryUpdateImpl implements _CategoryUpdate {
  const _$CategoryUpdateImpl({
    this.name,
    @JsonKey(name: 'parentCategoryId') this.parentId,
    this.color,
    this.icon,
    @JsonKey(name: 'categoryType') this.categoryType,
  });

  factory _$CategoryUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryUpdateImplFromJson(json);

  @override
  final String? name;
  @override
  @JsonKey(name: 'parentCategoryId')
  final String? parentId;
  @override
  final String? color;
  @override
  final String? icon;
  @override
  @JsonKey(name: 'categoryType')
  final String? categoryType;

  @override
  String toString() {
    return 'CategoryUpdate(name: $name, parentId: $parentId, color: $color, icon: $icon, categoryType: $categoryType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.parentId, parentId) ||
                other.parentId == parentId) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.categoryType, categoryType) ||
                other.categoryType == categoryType));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, name, parentId, color, icon, categoryType);

  /// Create a copy of CategoryUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CategoryUpdateImplCopyWith<_$CategoryUpdateImpl> get copyWith =>
      __$$CategoryUpdateImplCopyWithImpl<_$CategoryUpdateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CategoryUpdateImplToJson(this);
  }
}

abstract class _CategoryUpdate implements CategoryUpdate {
  const factory _CategoryUpdate({
    final String? name,
    @JsonKey(name: 'parentCategoryId') final String? parentId,
    final String? color,
    final String? icon,
    @JsonKey(name: 'categoryType') final String? categoryType,
  }) = _$CategoryUpdateImpl;

  factory _CategoryUpdate.fromJson(Map<String, dynamic> json) =
      _$CategoryUpdateImpl.fromJson;

  @override
  String? get name;
  @override
  @JsonKey(name: 'parentCategoryId')
  String? get parentId;
  @override
  String? get color;
  @override
  String? get icon;
  @override
  @JsonKey(name: 'categoryType')
  String? get categoryType;

  /// Create a copy of CategoryUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CategoryUpdateImplCopyWith<_$CategoryUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CategoryOut _$CategoryOutFromJson(Map<String, dynamic> json) {
  return _CategoryOut.fromJson(json);
}

/// @nodoc
mixin _$CategoryOut {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'parentCategoryId')
  String? get parentId => throw _privateConstructorUsedError;
  String get color => throw _privateConstructorUsedError;
  String get icon => throw _privateConstructorUsedError;
  @JsonKey(name: 'transactionCount')
  int get transactionCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'categoryType')
  String? get categoryType => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this CategoryOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CategoryOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CategoryOutCopyWith<CategoryOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoryOutCopyWith<$Res> {
  factory $CategoryOutCopyWith(
    CategoryOut value,
    $Res Function(CategoryOut) then,
  ) = _$CategoryOutCopyWithImpl<$Res, CategoryOut>;
  @useResult
  $Res call({
    String id,
    String name,
    @JsonKey(name: 'parentCategoryId') String? parentId,
    String color,
    String icon,
    @JsonKey(name: 'transactionCount') int transactionCount,
    @JsonKey(name: 'categoryType') String? categoryType,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$CategoryOutCopyWithImpl<$Res, $Val extends CategoryOut>
    implements $CategoryOutCopyWith<$Res> {
  _$CategoryOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CategoryOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? parentId = freezed,
    Object? color = null,
    Object? icon = null,
    Object? transactionCount = null,
    Object? categoryType = freezed,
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
            parentId: freezed == parentId
                ? _value.parentId
                : parentId // ignore: cast_nullable_to_non_nullable
                      as String?,
            color: null == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
                      as String,
            icon: null == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as String,
            transactionCount: null == transactionCount
                ? _value.transactionCount
                : transactionCount // ignore: cast_nullable_to_non_nullable
                      as int,
            categoryType: freezed == categoryType
                ? _value.categoryType
                : categoryType // ignore: cast_nullable_to_non_nullable
                      as String?,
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
abstract class _$$CategoryOutImplCopyWith<$Res>
    implements $CategoryOutCopyWith<$Res> {
  factory _$$CategoryOutImplCopyWith(
    _$CategoryOutImpl value,
    $Res Function(_$CategoryOutImpl) then,
  ) = __$$CategoryOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    @JsonKey(name: 'parentCategoryId') String? parentId,
    String color,
    String icon,
    @JsonKey(name: 'transactionCount') int transactionCount,
    @JsonKey(name: 'categoryType') String? categoryType,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$CategoryOutImplCopyWithImpl<$Res>
    extends _$CategoryOutCopyWithImpl<$Res, _$CategoryOutImpl>
    implements _$$CategoryOutImplCopyWith<$Res> {
  __$$CategoryOutImplCopyWithImpl(
    _$CategoryOutImpl _value,
    $Res Function(_$CategoryOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CategoryOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? parentId = freezed,
    Object? color = null,
    Object? icon = null,
    Object? transactionCount = null,
    Object? categoryType = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$CategoryOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        parentId: freezed == parentId
            ? _value.parentId
            : parentId // ignore: cast_nullable_to_non_nullable
                  as String?,
        color: null == color
            ? _value.color
            : color // ignore: cast_nullable_to_non_nullable
                  as String,
        icon: null == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as String,
        transactionCount: null == transactionCount
            ? _value.transactionCount
            : transactionCount // ignore: cast_nullable_to_non_nullable
                  as int,
        categoryType: freezed == categoryType
            ? _value.categoryType
            : categoryType // ignore: cast_nullable_to_non_nullable
                  as String?,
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
class _$CategoryOutImpl implements _CategoryOut {
  const _$CategoryOutImpl({
    required this.id,
    required this.name,
    @JsonKey(name: 'parentCategoryId') this.parentId,
    this.color = '#F44336',
    this.icon = 'category_outlined',
    @JsonKey(name: 'transactionCount') this.transactionCount = 0,
    @JsonKey(name: 'categoryType') this.categoryType,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
  });

  factory _$CategoryOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryOutImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey(name: 'parentCategoryId')
  final String? parentId;
  @override
  @JsonKey()
  final String color;
  @override
  @JsonKey()
  final String icon;
  @override
  @JsonKey(name: 'transactionCount')
  final int transactionCount;
  @override
  @JsonKey(name: 'categoryType')
  final String? categoryType;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'CategoryOut(id: $id, name: $name, parentId: $parentId, color: $color, icon: $icon, transactionCount: $transactionCount, categoryType: $categoryType, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.parentId, parentId) ||
                other.parentId == parentId) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.transactionCount, transactionCount) ||
                other.transactionCount == transactionCount) &&
            (identical(other.categoryType, categoryType) ||
                other.categoryType == categoryType) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    parentId,
    color,
    icon,
    transactionCount,
    categoryType,
    createdAt,
    updatedAt,
  );

  /// Create a copy of CategoryOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CategoryOutImplCopyWith<_$CategoryOutImpl> get copyWith =>
      __$$CategoryOutImplCopyWithImpl<_$CategoryOutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CategoryOutImplToJson(this);
  }
}

abstract class _CategoryOut implements CategoryOut {
  const factory _CategoryOut({
    required final String id,
    required final String name,
    @JsonKey(name: 'parentCategoryId') final String? parentId,
    final String color,
    final String icon,
    @JsonKey(name: 'transactionCount') final int transactionCount,
    @JsonKey(name: 'categoryType') final String? categoryType,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
  }) = _$CategoryOutImpl;

  factory _CategoryOut.fromJson(Map<String, dynamic> json) =
      _$CategoryOutImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  @JsonKey(name: 'parentCategoryId')
  String? get parentId;
  @override
  String get color;
  @override
  String get icon;
  @override
  @JsonKey(name: 'transactionCount')
  int get transactionCount;
  @override
  @JsonKey(name: 'categoryType')
  String? get categoryType;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;

  /// Create a copy of CategoryOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CategoryOutImplCopyWith<_$CategoryOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TagOut _$TagOutFromJson(Map<String, dynamic> json) {
  return _TagOut.fromJson(json);
}

/// @nodoc
mixin _$TagOut {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get color => throw _privateConstructorUsedError;
  int get displayOrder => throw _privateConstructorUsedError;
  bool get hidden => throw _privateConstructorUsedError;
  bool get deleted => throw _privateConstructorUsedError;
  @JsonKey(name: 'tagGroupId')
  String? get tagGroupId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this TagOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TagOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TagOutCopyWith<TagOut> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TagOutCopyWith<$Res> {
  factory $TagOutCopyWith(TagOut value, $Res Function(TagOut) then) =
      _$TagOutCopyWithImpl<$Res, TagOut>;
  @useResult
  $Res call({
    String id,
    String name,
    String color,
    int displayOrder,
    bool hidden,
    bool deleted,
    @JsonKey(name: 'tagGroupId') String? tagGroupId,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$TagOutCopyWithImpl<$Res, $Val extends TagOut>
    implements $TagOutCopyWith<$Res> {
  _$TagOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TagOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? color = null,
    Object? displayOrder = null,
    Object? hidden = null,
    Object? deleted = null,
    Object? tagGroupId = freezed,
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
            color: null == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
                      as String,
            displayOrder: null == displayOrder
                ? _value.displayOrder
                : displayOrder // ignore: cast_nullable_to_non_nullable
                      as int,
            hidden: null == hidden
                ? _value.hidden
                : hidden // ignore: cast_nullable_to_non_nullable
                      as bool,
            deleted: null == deleted
                ? _value.deleted
                : deleted // ignore: cast_nullable_to_non_nullable
                      as bool,
            tagGroupId: freezed == tagGroupId
                ? _value.tagGroupId
                : tagGroupId // ignore: cast_nullable_to_non_nullable
                      as String?,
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
abstract class _$$TagOutImplCopyWith<$Res> implements $TagOutCopyWith<$Res> {
  factory _$$TagOutImplCopyWith(
    _$TagOutImpl value,
    $Res Function(_$TagOutImpl) then,
  ) = __$$TagOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String color,
    int displayOrder,
    bool hidden,
    bool deleted,
    @JsonKey(name: 'tagGroupId') String? tagGroupId,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$TagOutImplCopyWithImpl<$Res>
    extends _$TagOutCopyWithImpl<$Res, _$TagOutImpl>
    implements _$$TagOutImplCopyWith<$Res> {
  __$$TagOutImplCopyWithImpl(
    _$TagOutImpl _value,
    $Res Function(_$TagOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TagOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? color = null,
    Object? displayOrder = null,
    Object? hidden = null,
    Object? deleted = null,
    Object? tagGroupId = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$TagOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        color: null == color
            ? _value.color
            : color // ignore: cast_nullable_to_non_nullable
                  as String,
        displayOrder: null == displayOrder
            ? _value.displayOrder
            : displayOrder // ignore: cast_nullable_to_non_nullable
                  as int,
        hidden: null == hidden
            ? _value.hidden
            : hidden // ignore: cast_nullable_to_non_nullable
                  as bool,
        deleted: null == deleted
            ? _value.deleted
            : deleted // ignore: cast_nullable_to_non_nullable
                  as bool,
        tagGroupId: freezed == tagGroupId
            ? _value.tagGroupId
            : tagGroupId // ignore: cast_nullable_to_non_nullable
                  as String?,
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
class _$TagOutImpl implements _TagOut {
  const _$TagOutImpl({
    required this.id,
    required this.name,
    this.color = '#9E9E9E',
    this.displayOrder = 0,
    this.hidden = false,
    this.deleted = false,
    @JsonKey(name: 'tagGroupId') this.tagGroupId,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
  });

  factory _$TagOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$TagOutImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey()
  final String color;
  @override
  @JsonKey()
  final int displayOrder;
  @override
  @JsonKey()
  final bool hidden;
  @override
  @JsonKey()
  final bool deleted;
  @override
  @JsonKey(name: 'tagGroupId')
  final String? tagGroupId;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'TagOut(id: $id, name: $name, color: $color, displayOrder: $displayOrder, hidden: $hidden, deleted: $deleted, tagGroupId: $tagGroupId, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TagOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.displayOrder, displayOrder) ||
                other.displayOrder == displayOrder) &&
            (identical(other.hidden, hidden) || other.hidden == hidden) &&
            (identical(other.deleted, deleted) || other.deleted == deleted) &&
            (identical(other.tagGroupId, tagGroupId) ||
                other.tagGroupId == tagGroupId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    color,
    displayOrder,
    hidden,
    deleted,
    tagGroupId,
    createdAt,
    updatedAt,
  );

  /// Create a copy of TagOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TagOutImplCopyWith<_$TagOutImpl> get copyWith =>
      __$$TagOutImplCopyWithImpl<_$TagOutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TagOutImplToJson(this);
  }
}

abstract class _TagOut implements TagOut {
  const factory _TagOut({
    required final String id,
    required final String name,
    final String color,
    final int displayOrder,
    final bool hidden,
    final bool deleted,
    @JsonKey(name: 'tagGroupId') final String? tagGroupId,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
  }) = _$TagOutImpl;

  factory _TagOut.fromJson(Map<String, dynamic> json) = _$TagOutImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get color;
  @override
  int get displayOrder;
  @override
  bool get hidden;
  @override
  bool get deleted;
  @override
  @JsonKey(name: 'tagGroupId')
  String? get tagGroupId;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;

  /// Create a copy of TagOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TagOutImplCopyWith<_$TagOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AssignTagsRequest _$AssignTagsRequestFromJson(Map<String, dynamic> json) {
  return _AssignTagsRequest.fromJson(json);
}

/// @nodoc
mixin _$AssignTagsRequest {
  List<String> get tagIds => throw _privateConstructorUsedError;

  /// Serializes this AssignTagsRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AssignTagsRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AssignTagsRequestCopyWith<AssignTagsRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AssignTagsRequestCopyWith<$Res> {
  factory $AssignTagsRequestCopyWith(
    AssignTagsRequest value,
    $Res Function(AssignTagsRequest) then,
  ) = _$AssignTagsRequestCopyWithImpl<$Res, AssignTagsRequest>;
  @useResult
  $Res call({List<String> tagIds});
}

/// @nodoc
class _$AssignTagsRequestCopyWithImpl<$Res, $Val extends AssignTagsRequest>
    implements $AssignTagsRequestCopyWith<$Res> {
  _$AssignTagsRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AssignTagsRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? tagIds = null}) {
    return _then(
      _value.copyWith(
            tagIds: null == tagIds
                ? _value.tagIds
                : tagIds // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AssignTagsRequestImplCopyWith<$Res>
    implements $AssignTagsRequestCopyWith<$Res> {
  factory _$$AssignTagsRequestImplCopyWith(
    _$AssignTagsRequestImpl value,
    $Res Function(_$AssignTagsRequestImpl) then,
  ) = __$$AssignTagsRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<String> tagIds});
}

/// @nodoc
class __$$AssignTagsRequestImplCopyWithImpl<$Res>
    extends _$AssignTagsRequestCopyWithImpl<$Res, _$AssignTagsRequestImpl>
    implements _$$AssignTagsRequestImplCopyWith<$Res> {
  __$$AssignTagsRequestImplCopyWithImpl(
    _$AssignTagsRequestImpl _value,
    $Res Function(_$AssignTagsRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AssignTagsRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? tagIds = null}) {
    return _then(
      _$AssignTagsRequestImpl(
        tagIds: null == tagIds
            ? _value._tagIds
            : tagIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AssignTagsRequestImpl implements _AssignTagsRequest {
  const _$AssignTagsRequestImpl({final List<String> tagIds = const <String>[]})
    : _tagIds = tagIds;

  factory _$AssignTagsRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$AssignTagsRequestImplFromJson(json);

  final List<String> _tagIds;
  @override
  @JsonKey()
  List<String> get tagIds {
    if (_tagIds is EqualUnmodifiableListView) return _tagIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tagIds);
  }

  @override
  String toString() {
    return 'AssignTagsRequest(tagIds: $tagIds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AssignTagsRequestImpl &&
            const DeepCollectionEquality().equals(other._tagIds, _tagIds));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_tagIds));

  /// Create a copy of AssignTagsRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AssignTagsRequestImplCopyWith<_$AssignTagsRequestImpl> get copyWith =>
      __$$AssignTagsRequestImplCopyWithImpl<_$AssignTagsRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AssignTagsRequestImplToJson(this);
  }
}

abstract class _AssignTagsRequest implements AssignTagsRequest {
  const factory _AssignTagsRequest({final List<String> tagIds}) =
      _$AssignTagsRequestImpl;

  factory _AssignTagsRequest.fromJson(Map<String, dynamic> json) =
      _$AssignTagsRequestImpl.fromJson;

  @override
  List<String> get tagIds;

  /// Create a copy of AssignTagsRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AssignTagsRequestImplCopyWith<_$AssignTagsRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TagGroupCreate _$TagGroupCreateFromJson(Map<String, dynamic> json) {
  return _TagGroupCreate.fromJson(json);
}

/// @nodoc
mixin _$TagGroupCreate {
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'displayOrder')
  int get displayOrder => throw _privateConstructorUsedError;

  /// Serializes this TagGroupCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TagGroupCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TagGroupCreateCopyWith<TagGroupCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TagGroupCreateCopyWith<$Res> {
  factory $TagGroupCreateCopyWith(
    TagGroupCreate value,
    $Res Function(TagGroupCreate) then,
  ) = _$TagGroupCreateCopyWithImpl<$Res, TagGroupCreate>;
  @useResult
  $Res call({String name, @JsonKey(name: 'displayOrder') int displayOrder});
}

/// @nodoc
class _$TagGroupCreateCopyWithImpl<$Res, $Val extends TagGroupCreate>
    implements $TagGroupCreateCopyWith<$Res> {
  _$TagGroupCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TagGroupCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? displayOrder = null}) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            displayOrder: null == displayOrder
                ? _value.displayOrder
                : displayOrder // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TagGroupCreateImplCopyWith<$Res>
    implements $TagGroupCreateCopyWith<$Res> {
  factory _$$TagGroupCreateImplCopyWith(
    _$TagGroupCreateImpl value,
    $Res Function(_$TagGroupCreateImpl) then,
  ) = __$$TagGroupCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, @JsonKey(name: 'displayOrder') int displayOrder});
}

/// @nodoc
class __$$TagGroupCreateImplCopyWithImpl<$Res>
    extends _$TagGroupCreateCopyWithImpl<$Res, _$TagGroupCreateImpl>
    implements _$$TagGroupCreateImplCopyWith<$Res> {
  __$$TagGroupCreateImplCopyWithImpl(
    _$TagGroupCreateImpl _value,
    $Res Function(_$TagGroupCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TagGroupCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? displayOrder = null}) {
    return _then(
      _$TagGroupCreateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        displayOrder: null == displayOrder
            ? _value.displayOrder
            : displayOrder // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TagGroupCreateImpl implements _TagGroupCreate {
  const _$TagGroupCreateImpl({
    required this.name,
    @JsonKey(name: 'displayOrder') this.displayOrder = 0,
  });

  factory _$TagGroupCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$TagGroupCreateImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey(name: 'displayOrder')
  final int displayOrder;

  @override
  String toString() {
    return 'TagGroupCreate(name: $name, displayOrder: $displayOrder)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TagGroupCreateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.displayOrder, displayOrder) ||
                other.displayOrder == displayOrder));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, displayOrder);

  /// Create a copy of TagGroupCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TagGroupCreateImplCopyWith<_$TagGroupCreateImpl> get copyWith =>
      __$$TagGroupCreateImplCopyWithImpl<_$TagGroupCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TagGroupCreateImplToJson(this);
  }
}

abstract class _TagGroupCreate implements TagGroupCreate {
  const factory _TagGroupCreate({
    required final String name,
    @JsonKey(name: 'displayOrder') final int displayOrder,
  }) = _$TagGroupCreateImpl;

  factory _TagGroupCreate.fromJson(Map<String, dynamic> json) =
      _$TagGroupCreateImpl.fromJson;

  @override
  String get name;
  @override
  @JsonKey(name: 'displayOrder')
  int get displayOrder;

  /// Create a copy of TagGroupCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TagGroupCreateImplCopyWith<_$TagGroupCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TagGroupUpdate _$TagGroupUpdateFromJson(Map<String, dynamic> json) {
  return _TagGroupUpdate.fromJson(json);
}

/// @nodoc
mixin _$TagGroupUpdate {
  String? get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'displayOrder')
  int? get displayOrder => throw _privateConstructorUsedError;
  bool? get hidden => throw _privateConstructorUsedError;

  /// Serializes this TagGroupUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TagGroupUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TagGroupUpdateCopyWith<TagGroupUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TagGroupUpdateCopyWith<$Res> {
  factory $TagGroupUpdateCopyWith(
    TagGroupUpdate value,
    $Res Function(TagGroupUpdate) then,
  ) = _$TagGroupUpdateCopyWithImpl<$Res, TagGroupUpdate>;
  @useResult
  $Res call({
    String? name,
    @JsonKey(name: 'displayOrder') int? displayOrder,
    bool? hidden,
  });
}

/// @nodoc
class _$TagGroupUpdateCopyWithImpl<$Res, $Val extends TagGroupUpdate>
    implements $TagGroupUpdateCopyWith<$Res> {
  _$TagGroupUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TagGroupUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? displayOrder = freezed,
    Object? hidden = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            displayOrder: freezed == displayOrder
                ? _value.displayOrder
                : displayOrder // ignore: cast_nullable_to_non_nullable
                      as int?,
            hidden: freezed == hidden
                ? _value.hidden
                : hidden // ignore: cast_nullable_to_non_nullable
                      as bool?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TagGroupUpdateImplCopyWith<$Res>
    implements $TagGroupUpdateCopyWith<$Res> {
  factory _$$TagGroupUpdateImplCopyWith(
    _$TagGroupUpdateImpl value,
    $Res Function(_$TagGroupUpdateImpl) then,
  ) = __$$TagGroupUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? name,
    @JsonKey(name: 'displayOrder') int? displayOrder,
    bool? hidden,
  });
}

/// @nodoc
class __$$TagGroupUpdateImplCopyWithImpl<$Res>
    extends _$TagGroupUpdateCopyWithImpl<$Res, _$TagGroupUpdateImpl>
    implements _$$TagGroupUpdateImplCopyWith<$Res> {
  __$$TagGroupUpdateImplCopyWithImpl(
    _$TagGroupUpdateImpl _value,
    $Res Function(_$TagGroupUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TagGroupUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? displayOrder = freezed,
    Object? hidden = freezed,
  }) {
    return _then(
      _$TagGroupUpdateImpl(
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        displayOrder: freezed == displayOrder
            ? _value.displayOrder
            : displayOrder // ignore: cast_nullable_to_non_nullable
                  as int?,
        hidden: freezed == hidden
            ? _value.hidden
            : hidden // ignore: cast_nullable_to_non_nullable
                  as bool?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TagGroupUpdateImpl implements _TagGroupUpdate {
  const _$TagGroupUpdateImpl({
    this.name,
    @JsonKey(name: 'displayOrder') this.displayOrder,
    this.hidden,
  });

  factory _$TagGroupUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$TagGroupUpdateImplFromJson(json);

  @override
  final String? name;
  @override
  @JsonKey(name: 'displayOrder')
  final int? displayOrder;
  @override
  final bool? hidden;

  @override
  String toString() {
    return 'TagGroupUpdate(name: $name, displayOrder: $displayOrder, hidden: $hidden)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TagGroupUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.displayOrder, displayOrder) ||
                other.displayOrder == displayOrder) &&
            (identical(other.hidden, hidden) || other.hidden == hidden));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, displayOrder, hidden);

  /// Create a copy of TagGroupUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TagGroupUpdateImplCopyWith<_$TagGroupUpdateImpl> get copyWith =>
      __$$TagGroupUpdateImplCopyWithImpl<_$TagGroupUpdateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TagGroupUpdateImplToJson(this);
  }
}

abstract class _TagGroupUpdate implements TagGroupUpdate {
  const factory _TagGroupUpdate({
    final String? name,
    @JsonKey(name: 'displayOrder') final int? displayOrder,
    final bool? hidden,
  }) = _$TagGroupUpdateImpl;

  factory _TagGroupUpdate.fromJson(Map<String, dynamic> json) =
      _$TagGroupUpdateImpl.fromJson;

  @override
  String? get name;
  @override
  @JsonKey(name: 'displayOrder')
  int? get displayOrder;
  @override
  bool? get hidden;

  /// Create a copy of TagGroupUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TagGroupUpdateImplCopyWith<_$TagGroupUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TagGroupOut _$TagGroupOutFromJson(Map<String, dynamic> json) {
  return _TagGroupOut.fromJson(json);
}

/// @nodoc
mixin _$TagGroupOut {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'displayOrder')
  int get displayOrder => throw _privateConstructorUsedError;
  @JsonKey(name: 'hidden')
  bool get hidden => throw _privateConstructorUsedError;
  @JsonKey(name: 'deleted')
  bool get deleted => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this TagGroupOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TagGroupOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TagGroupOutCopyWith<TagGroupOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TagGroupOutCopyWith<$Res> {
  factory $TagGroupOutCopyWith(
    TagGroupOut value,
    $Res Function(TagGroupOut) then,
  ) = _$TagGroupOutCopyWithImpl<$Res, TagGroupOut>;
  @useResult
  $Res call({
    String id,
    String name,
    @JsonKey(name: 'displayOrder') int displayOrder,
    @JsonKey(name: 'hidden') bool hidden,
    @JsonKey(name: 'deleted') bool deleted,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$TagGroupOutCopyWithImpl<$Res, $Val extends TagGroupOut>
    implements $TagGroupOutCopyWith<$Res> {
  _$TagGroupOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TagGroupOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? displayOrder = null,
    Object? hidden = null,
    Object? deleted = null,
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
            displayOrder: null == displayOrder
                ? _value.displayOrder
                : displayOrder // ignore: cast_nullable_to_non_nullable
                      as int,
            hidden: null == hidden
                ? _value.hidden
                : hidden // ignore: cast_nullable_to_non_nullable
                      as bool,
            deleted: null == deleted
                ? _value.deleted
                : deleted // ignore: cast_nullable_to_non_nullable
                      as bool,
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
abstract class _$$TagGroupOutImplCopyWith<$Res>
    implements $TagGroupOutCopyWith<$Res> {
  factory _$$TagGroupOutImplCopyWith(
    _$TagGroupOutImpl value,
    $Res Function(_$TagGroupOutImpl) then,
  ) = __$$TagGroupOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    @JsonKey(name: 'displayOrder') int displayOrder,
    @JsonKey(name: 'hidden') bool hidden,
    @JsonKey(name: 'deleted') bool deleted,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$TagGroupOutImplCopyWithImpl<$Res>
    extends _$TagGroupOutCopyWithImpl<$Res, _$TagGroupOutImpl>
    implements _$$TagGroupOutImplCopyWith<$Res> {
  __$$TagGroupOutImplCopyWithImpl(
    _$TagGroupOutImpl _value,
    $Res Function(_$TagGroupOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TagGroupOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? displayOrder = null,
    Object? hidden = null,
    Object? deleted = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$TagGroupOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        displayOrder: null == displayOrder
            ? _value.displayOrder
            : displayOrder // ignore: cast_nullable_to_non_nullable
                  as int,
        hidden: null == hidden
            ? _value.hidden
            : hidden // ignore: cast_nullable_to_non_nullable
                  as bool,
        deleted: null == deleted
            ? _value.deleted
            : deleted // ignore: cast_nullable_to_non_nullable
                  as bool,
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
class _$TagGroupOutImpl implements _TagGroupOut {
  const _$TagGroupOutImpl({
    required this.id,
    required this.name,
    @JsonKey(name: 'displayOrder') this.displayOrder = 0,
    @JsonKey(name: 'hidden') this.hidden = false,
    @JsonKey(name: 'deleted') this.deleted = false,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
  });

  factory _$TagGroupOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$TagGroupOutImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey(name: 'displayOrder')
  final int displayOrder;
  @override
  @JsonKey(name: 'hidden')
  final bool hidden;
  @override
  @JsonKey(name: 'deleted')
  final bool deleted;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'TagGroupOut(id: $id, name: $name, displayOrder: $displayOrder, hidden: $hidden, deleted: $deleted, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TagGroupOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.displayOrder, displayOrder) ||
                other.displayOrder == displayOrder) &&
            (identical(other.hidden, hidden) || other.hidden == hidden) &&
            (identical(other.deleted, deleted) || other.deleted == deleted) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    displayOrder,
    hidden,
    deleted,
    createdAt,
    updatedAt,
  );

  /// Create a copy of TagGroupOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TagGroupOutImplCopyWith<_$TagGroupOutImpl> get copyWith =>
      __$$TagGroupOutImplCopyWithImpl<_$TagGroupOutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TagGroupOutImplToJson(this);
  }
}

abstract class _TagGroupOut implements TagGroupOut {
  const factory _TagGroupOut({
    required final String id,
    required final String name,
    @JsonKey(name: 'displayOrder') final int displayOrder,
    @JsonKey(name: 'hidden') final bool hidden,
    @JsonKey(name: 'deleted') final bool deleted,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
  }) = _$TagGroupOutImpl;

  factory _TagGroupOut.fromJson(Map<String, dynamic> json) =
      _$TagGroupOutImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  @JsonKey(name: 'displayOrder')
  int get displayOrder;
  @override
  @JsonKey(name: 'hidden')
  bool get hidden;
  @override
  @JsonKey(name: 'deleted')
  bool get deleted;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;

  /// Create a copy of TagGroupOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TagGroupOutImplCopyWith<_$TagGroupOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TagCreate _$TagCreateFromJson(Map<String, dynamic> json) {
  return _TagCreate.fromJson(json);
}

/// @nodoc
mixin _$TagCreate {
  String get name => throw _privateConstructorUsedError;
  String get color => throw _privateConstructorUsedError;
  @JsonKey(name: 'displayOrder')
  int get displayOrder => throw _privateConstructorUsedError;
  @JsonKey(name: 'tagGroupId')
  String? get tagGroupId => throw _privateConstructorUsedError;

  /// Serializes this TagCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TagCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TagCreateCopyWith<TagCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TagCreateCopyWith<$Res> {
  factory $TagCreateCopyWith(TagCreate value, $Res Function(TagCreate) then) =
      _$TagCreateCopyWithImpl<$Res, TagCreate>;
  @useResult
  $Res call({
    String name,
    String color,
    @JsonKey(name: 'displayOrder') int displayOrder,
    @JsonKey(name: 'tagGroupId') String? tagGroupId,
  });
}

/// @nodoc
class _$TagCreateCopyWithImpl<$Res, $Val extends TagCreate>
    implements $TagCreateCopyWith<$Res> {
  _$TagCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TagCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? color = null,
    Object? displayOrder = null,
    Object? tagGroupId = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            color: null == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
                      as String,
            displayOrder: null == displayOrder
                ? _value.displayOrder
                : displayOrder // ignore: cast_nullable_to_non_nullable
                      as int,
            tagGroupId: freezed == tagGroupId
                ? _value.tagGroupId
                : tagGroupId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TagCreateImplCopyWith<$Res>
    implements $TagCreateCopyWith<$Res> {
  factory _$$TagCreateImplCopyWith(
    _$TagCreateImpl value,
    $Res Function(_$TagCreateImpl) then,
  ) = __$$TagCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    String color,
    @JsonKey(name: 'displayOrder') int displayOrder,
    @JsonKey(name: 'tagGroupId') String? tagGroupId,
  });
}

/// @nodoc
class __$$TagCreateImplCopyWithImpl<$Res>
    extends _$TagCreateCopyWithImpl<$Res, _$TagCreateImpl>
    implements _$$TagCreateImplCopyWith<$Res> {
  __$$TagCreateImplCopyWithImpl(
    _$TagCreateImpl _value,
    $Res Function(_$TagCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TagCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? color = null,
    Object? displayOrder = null,
    Object? tagGroupId = freezed,
  }) {
    return _then(
      _$TagCreateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        color: null == color
            ? _value.color
            : color // ignore: cast_nullable_to_non_nullable
                  as String,
        displayOrder: null == displayOrder
            ? _value.displayOrder
            : displayOrder // ignore: cast_nullable_to_non_nullable
                  as int,
        tagGroupId: freezed == tagGroupId
            ? _value.tagGroupId
            : tagGroupId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TagCreateImpl implements _TagCreate {
  const _$TagCreateImpl({
    required this.name,
    this.color = '#9E9E9E',
    @JsonKey(name: 'displayOrder') this.displayOrder = 0,
    @JsonKey(name: 'tagGroupId') this.tagGroupId,
  });

  factory _$TagCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$TagCreateImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey()
  final String color;
  @override
  @JsonKey(name: 'displayOrder')
  final int displayOrder;
  @override
  @JsonKey(name: 'tagGroupId')
  final String? tagGroupId;

  @override
  String toString() {
    return 'TagCreate(name: $name, color: $color, displayOrder: $displayOrder, tagGroupId: $tagGroupId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TagCreateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.displayOrder, displayOrder) ||
                other.displayOrder == displayOrder) &&
            (identical(other.tagGroupId, tagGroupId) ||
                other.tagGroupId == tagGroupId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, name, color, displayOrder, tagGroupId);

  /// Create a copy of TagCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TagCreateImplCopyWith<_$TagCreateImpl> get copyWith =>
      __$$TagCreateImplCopyWithImpl<_$TagCreateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TagCreateImplToJson(this);
  }
}

abstract class _TagCreate implements TagCreate {
  const factory _TagCreate({
    required final String name,
    final String color,
    @JsonKey(name: 'displayOrder') final int displayOrder,
    @JsonKey(name: 'tagGroupId') final String? tagGroupId,
  }) = _$TagCreateImpl;

  factory _TagCreate.fromJson(Map<String, dynamic> json) =
      _$TagCreateImpl.fromJson;

  @override
  String get name;
  @override
  String get color;
  @override
  @JsonKey(name: 'displayOrder')
  int get displayOrder;
  @override
  @JsonKey(name: 'tagGroupId')
  String? get tagGroupId;

  /// Create a copy of TagCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TagCreateImplCopyWith<_$TagCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TagUpdate _$TagUpdateFromJson(Map<String, dynamic> json) {
  return _TagUpdate.fromJson(json);
}

/// @nodoc
mixin _$TagUpdate {
  String? get name => throw _privateConstructorUsedError;
  String? get color => throw _privateConstructorUsedError;
  @JsonKey(name: 'displayOrder')
  int? get displayOrder => throw _privateConstructorUsedError;
  bool? get hidden => throw _privateConstructorUsedError;
  @JsonKey(name: 'tagGroupId')
  String? get tagGroupId => throw _privateConstructorUsedError;

  /// Serializes this TagUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TagUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TagUpdateCopyWith<TagUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TagUpdateCopyWith<$Res> {
  factory $TagUpdateCopyWith(TagUpdate value, $Res Function(TagUpdate) then) =
      _$TagUpdateCopyWithImpl<$Res, TagUpdate>;
  @useResult
  $Res call({
    String? name,
    String? color,
    @JsonKey(name: 'displayOrder') int? displayOrder,
    bool? hidden,
    @JsonKey(name: 'tagGroupId') String? tagGroupId,
  });
}

/// @nodoc
class _$TagUpdateCopyWithImpl<$Res, $Val extends TagUpdate>
    implements $TagUpdateCopyWith<$Res> {
  _$TagUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TagUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? color = freezed,
    Object? displayOrder = freezed,
    Object? hidden = freezed,
    Object? tagGroupId = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            color: freezed == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
                      as String?,
            displayOrder: freezed == displayOrder
                ? _value.displayOrder
                : displayOrder // ignore: cast_nullable_to_non_nullable
                      as int?,
            hidden: freezed == hidden
                ? _value.hidden
                : hidden // ignore: cast_nullable_to_non_nullable
                      as bool?,
            tagGroupId: freezed == tagGroupId
                ? _value.tagGroupId
                : tagGroupId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TagUpdateImplCopyWith<$Res>
    implements $TagUpdateCopyWith<$Res> {
  factory _$$TagUpdateImplCopyWith(
    _$TagUpdateImpl value,
    $Res Function(_$TagUpdateImpl) then,
  ) = __$$TagUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? name,
    String? color,
    @JsonKey(name: 'displayOrder') int? displayOrder,
    bool? hidden,
    @JsonKey(name: 'tagGroupId') String? tagGroupId,
  });
}

/// @nodoc
class __$$TagUpdateImplCopyWithImpl<$Res>
    extends _$TagUpdateCopyWithImpl<$Res, _$TagUpdateImpl>
    implements _$$TagUpdateImplCopyWith<$Res> {
  __$$TagUpdateImplCopyWithImpl(
    _$TagUpdateImpl _value,
    $Res Function(_$TagUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TagUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? color = freezed,
    Object? displayOrder = freezed,
    Object? hidden = freezed,
    Object? tagGroupId = freezed,
  }) {
    return _then(
      _$TagUpdateImpl(
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        color: freezed == color
            ? _value.color
            : color // ignore: cast_nullable_to_non_nullable
                  as String?,
        displayOrder: freezed == displayOrder
            ? _value.displayOrder
            : displayOrder // ignore: cast_nullable_to_non_nullable
                  as int?,
        hidden: freezed == hidden
            ? _value.hidden
            : hidden // ignore: cast_nullable_to_non_nullable
                  as bool?,
        tagGroupId: freezed == tagGroupId
            ? _value.tagGroupId
            : tagGroupId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TagUpdateImpl implements _TagUpdate {
  const _$TagUpdateImpl({
    this.name,
    this.color,
    @JsonKey(name: 'displayOrder') this.displayOrder,
    this.hidden,
    @JsonKey(name: 'tagGroupId') this.tagGroupId,
  });

  factory _$TagUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$TagUpdateImplFromJson(json);

  @override
  final String? name;
  @override
  final String? color;
  @override
  @JsonKey(name: 'displayOrder')
  final int? displayOrder;
  @override
  final bool? hidden;
  @override
  @JsonKey(name: 'tagGroupId')
  final String? tagGroupId;

  @override
  String toString() {
    return 'TagUpdate(name: $name, color: $color, displayOrder: $displayOrder, hidden: $hidden, tagGroupId: $tagGroupId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TagUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.displayOrder, displayOrder) ||
                other.displayOrder == displayOrder) &&
            (identical(other.hidden, hidden) || other.hidden == hidden) &&
            (identical(other.tagGroupId, tagGroupId) ||
                other.tagGroupId == tagGroupId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, name, color, displayOrder, hidden, tagGroupId);

  /// Create a copy of TagUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TagUpdateImplCopyWith<_$TagUpdateImpl> get copyWith =>
      __$$TagUpdateImplCopyWithImpl<_$TagUpdateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TagUpdateImplToJson(this);
  }
}

abstract class _TagUpdate implements TagUpdate {
  const factory _TagUpdate({
    final String? name,
    final String? color,
    @JsonKey(name: 'displayOrder') final int? displayOrder,
    final bool? hidden,
    @JsonKey(name: 'tagGroupId') final String? tagGroupId,
  }) = _$TagUpdateImpl;

  factory _TagUpdate.fromJson(Map<String, dynamic> json) =
      _$TagUpdateImpl.fromJson;

  @override
  String? get name;
  @override
  String? get color;
  @override
  @JsonKey(name: 'displayOrder')
  int? get displayOrder;
  @override
  bool? get hidden;
  @override
  @JsonKey(name: 'tagGroupId')
  String? get tagGroupId;

  /// Create a copy of TagUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TagUpdateImplCopyWith<_$TagUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ReorderItem _$ReorderItemFromJson(Map<String, dynamic> json) {
  return _ReorderItem.fromJson(json);
}

/// @nodoc
mixin _$ReorderItem {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'displayOrder')
  int get displayOrder => throw _privateConstructorUsedError;

  /// Serializes this ReorderItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ReorderItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReorderItemCopyWith<ReorderItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReorderItemCopyWith<$Res> {
  factory $ReorderItemCopyWith(
    ReorderItem value,
    $Res Function(ReorderItem) then,
  ) = _$ReorderItemCopyWithImpl<$Res, ReorderItem>;
  @useResult
  $Res call({String id, @JsonKey(name: 'displayOrder') int displayOrder});
}

/// @nodoc
class _$ReorderItemCopyWithImpl<$Res, $Val extends ReorderItem>
    implements $ReorderItemCopyWith<$Res> {
  _$ReorderItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReorderItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? displayOrder = null}) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            displayOrder: null == displayOrder
                ? _value.displayOrder
                : displayOrder // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ReorderItemImplCopyWith<$Res>
    implements $ReorderItemCopyWith<$Res> {
  factory _$$ReorderItemImplCopyWith(
    _$ReorderItemImpl value,
    $Res Function(_$ReorderItemImpl) then,
  ) = __$$ReorderItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, @JsonKey(name: 'displayOrder') int displayOrder});
}

/// @nodoc
class __$$ReorderItemImplCopyWithImpl<$Res>
    extends _$ReorderItemCopyWithImpl<$Res, _$ReorderItemImpl>
    implements _$$ReorderItemImplCopyWith<$Res> {
  __$$ReorderItemImplCopyWithImpl(
    _$ReorderItemImpl _value,
    $Res Function(_$ReorderItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReorderItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? displayOrder = null}) {
    return _then(
      _$ReorderItemImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        displayOrder: null == displayOrder
            ? _value.displayOrder
            : displayOrder // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ReorderItemImpl implements _ReorderItem {
  const _$ReorderItemImpl({
    required this.id,
    @JsonKey(name: 'displayOrder') required this.displayOrder,
  });

  factory _$ReorderItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReorderItemImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'displayOrder')
  final int displayOrder;

  @override
  String toString() {
    return 'ReorderItem(id: $id, displayOrder: $displayOrder)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReorderItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.displayOrder, displayOrder) ||
                other.displayOrder == displayOrder));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, displayOrder);

  /// Create a copy of ReorderItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReorderItemImplCopyWith<_$ReorderItemImpl> get copyWith =>
      __$$ReorderItemImplCopyWithImpl<_$ReorderItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReorderItemImplToJson(this);
  }
}

abstract class _ReorderItem implements ReorderItem {
  const factory _ReorderItem({
    required final String id,
    @JsonKey(name: 'displayOrder') required final int displayOrder,
  }) = _$ReorderItemImpl;

  factory _ReorderItem.fromJson(Map<String, dynamic> json) =
      _$ReorderItemImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'displayOrder')
  int get displayOrder;

  /// Create a copy of ReorderItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReorderItemImplCopyWith<_$ReorderItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ReorderRequest _$ReorderRequestFromJson(Map<String, dynamic> json) {
  return _ReorderRequest.fromJson(json);
}

/// @nodoc
mixin _$ReorderRequest {
  List<ReorderItem> get items => throw _privateConstructorUsedError;

  /// Serializes this ReorderRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ReorderRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReorderRequestCopyWith<ReorderRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReorderRequestCopyWith<$Res> {
  factory $ReorderRequestCopyWith(
    ReorderRequest value,
    $Res Function(ReorderRequest) then,
  ) = _$ReorderRequestCopyWithImpl<$Res, ReorderRequest>;
  @useResult
  $Res call({List<ReorderItem> items});
}

/// @nodoc
class _$ReorderRequestCopyWithImpl<$Res, $Val extends ReorderRequest>
    implements $ReorderRequestCopyWith<$Res> {
  _$ReorderRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReorderRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? items = null}) {
    return _then(
      _value.copyWith(
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<ReorderItem>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ReorderRequestImplCopyWith<$Res>
    implements $ReorderRequestCopyWith<$Res> {
  factory _$$ReorderRequestImplCopyWith(
    _$ReorderRequestImpl value,
    $Res Function(_$ReorderRequestImpl) then,
  ) = __$$ReorderRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ReorderItem> items});
}

/// @nodoc
class __$$ReorderRequestImplCopyWithImpl<$Res>
    extends _$ReorderRequestCopyWithImpl<$Res, _$ReorderRequestImpl>
    implements _$$ReorderRequestImplCopyWith<$Res> {
  __$$ReorderRequestImplCopyWithImpl(
    _$ReorderRequestImpl _value,
    $Res Function(_$ReorderRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReorderRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? items = null}) {
    return _then(
      _$ReorderRequestImpl(
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<ReorderItem>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ReorderRequestImpl implements _ReorderRequest {
  const _$ReorderRequestImpl({
    final List<ReorderItem> items = const <ReorderItem>[],
  }) : _items = items;

  factory _$ReorderRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReorderRequestImplFromJson(json);

  final List<ReorderItem> _items;
  @override
  @JsonKey()
  List<ReorderItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  String toString() {
    return 'ReorderRequest(items: $items)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReorderRequestImpl &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_items));

  /// Create a copy of ReorderRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReorderRequestImplCopyWith<_$ReorderRequestImpl> get copyWith =>
      __$$ReorderRequestImplCopyWithImpl<_$ReorderRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ReorderRequestImplToJson(this);
  }
}

abstract class _ReorderRequest implements ReorderRequest {
  const factory _ReorderRequest({final List<ReorderItem> items}) =
      _$ReorderRequestImpl;

  factory _ReorderRequest.fromJson(Map<String, dynamic> json) =
      _$ReorderRequestImpl.fromJson;

  @override
  List<ReorderItem> get items;

  /// Create a copy of ReorderRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReorderRequestImplCopyWith<_$ReorderRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TemplateCreate _$TemplateCreateFromJson(Map<String, dynamic> json) {
  return _TemplateCreate.fromJson(json);
}

/// @nodoc
mixin _$TemplateCreate {
  String get name => throw _privateConstructorUsedError;
  String get templateType => throw _privateConstructorUsedError;
  TransactionType get transactionType => throw _privateConstructorUsedError;
  @JsonKey(name: 'accountId')
  String? get accountId => throw _privateConstructorUsedError;
  @JsonKey(name: 'categoryId')
  String? get categoryId => throw _privateConstructorUsedError;
  String get amount => throw _privateConstructorUsedError;
  @JsonKey(name: 'relatedAccountId')
  String? get relatedAccountId => throw _privateConstructorUsedError;
  @JsonKey(name: 'relatedAccountAmount')
  String get relatedAccountAmount => throw _privateConstructorUsedError;
  String get comment => throw _privateConstructorUsedError;
  ScheduleType get scheduleType => throw _privateConstructorUsedError;
  int get scheduleInterval => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduleNextTime')
  String get scheduleNextTime => throw _privateConstructorUsedError;
  @JsonKey(name: 'autoExecute')
  bool get autoExecute => throw _privateConstructorUsedError;
  @JsonKey(name: 'isActive')
  bool get isActive => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduleDaysOfWeek')
  String get scheduleDaysOfWeek => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduleDayOfMonth')
  int? get scheduleDayOfMonth => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduleMonthAnchor')
  int? get scheduleMonthAnchor => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduleDayAnchor')
  int? get scheduleDayAnchor => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduleTimezone')
  String get scheduleTimezone => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduleStartDate')
  int get scheduleStartDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduleEndDate')
  int get scheduleEndDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduleOccurrenceCount')
  int? get scheduleOccurrenceCount => throw _privateConstructorUsedError;

  /// Serializes this TemplateCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TemplateCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TemplateCreateCopyWith<TemplateCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TemplateCreateCopyWith<$Res> {
  factory $TemplateCreateCopyWith(
    TemplateCreate value,
    $Res Function(TemplateCreate) then,
  ) = _$TemplateCreateCopyWithImpl<$Res, TemplateCreate>;
  @useResult
  $Res call({
    String name,
    String templateType,
    TransactionType transactionType,
    @JsonKey(name: 'accountId') String? accountId,
    @JsonKey(name: 'categoryId') String? categoryId,
    String amount,
    @JsonKey(name: 'relatedAccountId') String? relatedAccountId,
    @JsonKey(name: 'relatedAccountAmount') String relatedAccountAmount,
    String comment,
    ScheduleType scheduleType,
    int scheduleInterval,
    @JsonKey(name: 'scheduleNextTime') String scheduleNextTime,
    @JsonKey(name: 'autoExecute') bool autoExecute,
    @JsonKey(name: 'isActive') bool isActive,
    @JsonKey(name: 'scheduleDaysOfWeek') String scheduleDaysOfWeek,
    @JsonKey(name: 'scheduleDayOfMonth') int? scheduleDayOfMonth,
    @JsonKey(name: 'scheduleMonthAnchor') int? scheduleMonthAnchor,
    @JsonKey(name: 'scheduleDayAnchor') int? scheduleDayAnchor,
    @JsonKey(name: 'scheduleTimezone') String scheduleTimezone,
    @JsonKey(name: 'scheduleStartDate') int scheduleStartDate,
    @JsonKey(name: 'scheduleEndDate') int scheduleEndDate,
    @JsonKey(name: 'scheduleOccurrenceCount') int? scheduleOccurrenceCount,
  });
}

/// @nodoc
class _$TemplateCreateCopyWithImpl<$Res, $Val extends TemplateCreate>
    implements $TemplateCreateCopyWith<$Res> {
  _$TemplateCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TemplateCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? templateType = null,
    Object? transactionType = null,
    Object? accountId = freezed,
    Object? categoryId = freezed,
    Object? amount = null,
    Object? relatedAccountId = freezed,
    Object? relatedAccountAmount = null,
    Object? comment = null,
    Object? scheduleType = null,
    Object? scheduleInterval = null,
    Object? scheduleNextTime = null,
    Object? autoExecute = null,
    Object? isActive = null,
    Object? scheduleDaysOfWeek = null,
    Object? scheduleDayOfMonth = freezed,
    Object? scheduleMonthAnchor = freezed,
    Object? scheduleDayAnchor = freezed,
    Object? scheduleTimezone = null,
    Object? scheduleStartDate = null,
    Object? scheduleEndDate = null,
    Object? scheduleOccurrenceCount = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            templateType: null == templateType
                ? _value.templateType
                : templateType // ignore: cast_nullable_to_non_nullable
                      as String,
            transactionType: null == transactionType
                ? _value.transactionType
                : transactionType // ignore: cast_nullable_to_non_nullable
                      as TransactionType,
            accountId: freezed == accountId
                ? _value.accountId
                : accountId // ignore: cast_nullable_to_non_nullable
                      as String?,
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as String,
            relatedAccountId: freezed == relatedAccountId
                ? _value.relatedAccountId
                : relatedAccountId // ignore: cast_nullable_to_non_nullable
                      as String?,
            relatedAccountAmount: null == relatedAccountAmount
                ? _value.relatedAccountAmount
                : relatedAccountAmount // ignore: cast_nullable_to_non_nullable
                      as String,
            comment: null == comment
                ? _value.comment
                : comment // ignore: cast_nullable_to_non_nullable
                      as String,
            scheduleType: null == scheduleType
                ? _value.scheduleType
                : scheduleType // ignore: cast_nullable_to_non_nullable
                      as ScheduleType,
            scheduleInterval: null == scheduleInterval
                ? _value.scheduleInterval
                : scheduleInterval // ignore: cast_nullable_to_non_nullable
                      as int,
            scheduleNextTime: null == scheduleNextTime
                ? _value.scheduleNextTime
                : scheduleNextTime // ignore: cast_nullable_to_non_nullable
                      as String,
            autoExecute: null == autoExecute
                ? _value.autoExecute
                : autoExecute // ignore: cast_nullable_to_non_nullable
                      as bool,
            isActive: null == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool,
            scheduleDaysOfWeek: null == scheduleDaysOfWeek
                ? _value.scheduleDaysOfWeek
                : scheduleDaysOfWeek // ignore: cast_nullable_to_non_nullable
                      as String,
            scheduleDayOfMonth: freezed == scheduleDayOfMonth
                ? _value.scheduleDayOfMonth
                : scheduleDayOfMonth // ignore: cast_nullable_to_non_nullable
                      as int?,
            scheduleMonthAnchor: freezed == scheduleMonthAnchor
                ? _value.scheduleMonthAnchor
                : scheduleMonthAnchor // ignore: cast_nullable_to_non_nullable
                      as int?,
            scheduleDayAnchor: freezed == scheduleDayAnchor
                ? _value.scheduleDayAnchor
                : scheduleDayAnchor // ignore: cast_nullable_to_non_nullable
                      as int?,
            scheduleTimezone: null == scheduleTimezone
                ? _value.scheduleTimezone
                : scheduleTimezone // ignore: cast_nullable_to_non_nullable
                      as String,
            scheduleStartDate: null == scheduleStartDate
                ? _value.scheduleStartDate
                : scheduleStartDate // ignore: cast_nullable_to_non_nullable
                      as int,
            scheduleEndDate: null == scheduleEndDate
                ? _value.scheduleEndDate
                : scheduleEndDate // ignore: cast_nullable_to_non_nullable
                      as int,
            scheduleOccurrenceCount: freezed == scheduleOccurrenceCount
                ? _value.scheduleOccurrenceCount
                : scheduleOccurrenceCount // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TemplateCreateImplCopyWith<$Res>
    implements $TemplateCreateCopyWith<$Res> {
  factory _$$TemplateCreateImplCopyWith(
    _$TemplateCreateImpl value,
    $Res Function(_$TemplateCreateImpl) then,
  ) = __$$TemplateCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    String templateType,
    TransactionType transactionType,
    @JsonKey(name: 'accountId') String? accountId,
    @JsonKey(name: 'categoryId') String? categoryId,
    String amount,
    @JsonKey(name: 'relatedAccountId') String? relatedAccountId,
    @JsonKey(name: 'relatedAccountAmount') String relatedAccountAmount,
    String comment,
    ScheduleType scheduleType,
    int scheduleInterval,
    @JsonKey(name: 'scheduleNextTime') String scheduleNextTime,
    @JsonKey(name: 'autoExecute') bool autoExecute,
    @JsonKey(name: 'isActive') bool isActive,
    @JsonKey(name: 'scheduleDaysOfWeek') String scheduleDaysOfWeek,
    @JsonKey(name: 'scheduleDayOfMonth') int? scheduleDayOfMonth,
    @JsonKey(name: 'scheduleMonthAnchor') int? scheduleMonthAnchor,
    @JsonKey(name: 'scheduleDayAnchor') int? scheduleDayAnchor,
    @JsonKey(name: 'scheduleTimezone') String scheduleTimezone,
    @JsonKey(name: 'scheduleStartDate') int scheduleStartDate,
    @JsonKey(name: 'scheduleEndDate') int scheduleEndDate,
    @JsonKey(name: 'scheduleOccurrenceCount') int? scheduleOccurrenceCount,
  });
}

/// @nodoc
class __$$TemplateCreateImplCopyWithImpl<$Res>
    extends _$TemplateCreateCopyWithImpl<$Res, _$TemplateCreateImpl>
    implements _$$TemplateCreateImplCopyWith<$Res> {
  __$$TemplateCreateImplCopyWithImpl(
    _$TemplateCreateImpl _value,
    $Res Function(_$TemplateCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TemplateCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? templateType = null,
    Object? transactionType = null,
    Object? accountId = freezed,
    Object? categoryId = freezed,
    Object? amount = null,
    Object? relatedAccountId = freezed,
    Object? relatedAccountAmount = null,
    Object? comment = null,
    Object? scheduleType = null,
    Object? scheduleInterval = null,
    Object? scheduleNextTime = null,
    Object? autoExecute = null,
    Object? isActive = null,
    Object? scheduleDaysOfWeek = null,
    Object? scheduleDayOfMonth = freezed,
    Object? scheduleMonthAnchor = freezed,
    Object? scheduleDayAnchor = freezed,
    Object? scheduleTimezone = null,
    Object? scheduleStartDate = null,
    Object? scheduleEndDate = null,
    Object? scheduleOccurrenceCount = freezed,
  }) {
    return _then(
      _$TemplateCreateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        templateType: null == templateType
            ? _value.templateType
            : templateType // ignore: cast_nullable_to_non_nullable
                  as String,
        transactionType: null == transactionType
            ? _value.transactionType
            : transactionType // ignore: cast_nullable_to_non_nullable
                  as TransactionType,
        accountId: freezed == accountId
            ? _value.accountId
            : accountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as String,
        relatedAccountId: freezed == relatedAccountId
            ? _value.relatedAccountId
            : relatedAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        relatedAccountAmount: null == relatedAccountAmount
            ? _value.relatedAccountAmount
            : relatedAccountAmount // ignore: cast_nullable_to_non_nullable
                  as String,
        comment: null == comment
            ? _value.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String,
        scheduleType: null == scheduleType
            ? _value.scheduleType
            : scheduleType // ignore: cast_nullable_to_non_nullable
                  as ScheduleType,
        scheduleInterval: null == scheduleInterval
            ? _value.scheduleInterval
            : scheduleInterval // ignore: cast_nullable_to_non_nullable
                  as int,
        scheduleNextTime: null == scheduleNextTime
            ? _value.scheduleNextTime
            : scheduleNextTime // ignore: cast_nullable_to_non_nullable
                  as String,
        autoExecute: null == autoExecute
            ? _value.autoExecute
            : autoExecute // ignore: cast_nullable_to_non_nullable
                  as bool,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        scheduleDaysOfWeek: null == scheduleDaysOfWeek
            ? _value.scheduleDaysOfWeek
            : scheduleDaysOfWeek // ignore: cast_nullable_to_non_nullable
                  as String,
        scheduleDayOfMonth: freezed == scheduleDayOfMonth
            ? _value.scheduleDayOfMonth
            : scheduleDayOfMonth // ignore: cast_nullable_to_non_nullable
                  as int?,
        scheduleMonthAnchor: freezed == scheduleMonthAnchor
            ? _value.scheduleMonthAnchor
            : scheduleMonthAnchor // ignore: cast_nullable_to_non_nullable
                  as int?,
        scheduleDayAnchor: freezed == scheduleDayAnchor
            ? _value.scheduleDayAnchor
            : scheduleDayAnchor // ignore: cast_nullable_to_non_nullable
                  as int?,
        scheduleTimezone: null == scheduleTimezone
            ? _value.scheduleTimezone
            : scheduleTimezone // ignore: cast_nullable_to_non_nullable
                  as String,
        scheduleStartDate: null == scheduleStartDate
            ? _value.scheduleStartDate
            : scheduleStartDate // ignore: cast_nullable_to_non_nullable
                  as int,
        scheduleEndDate: null == scheduleEndDate
            ? _value.scheduleEndDate
            : scheduleEndDate // ignore: cast_nullable_to_non_nullable
                  as int,
        scheduleOccurrenceCount: freezed == scheduleOccurrenceCount
            ? _value.scheduleOccurrenceCount
            : scheduleOccurrenceCount // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TemplateCreateImpl implements _TemplateCreate {
  const _$TemplateCreateImpl({
    required this.name,
    this.templateType = 'scheduled',
    this.transactionType = TransactionType.expense,
    @JsonKey(name: 'accountId') this.accountId,
    @JsonKey(name: 'categoryId') this.categoryId,
    this.amount = '0',
    @JsonKey(name: 'relatedAccountId') this.relatedAccountId,
    @JsonKey(name: 'relatedAccountAmount') this.relatedAccountAmount = '0',
    this.comment = '',
    required this.scheduleType,
    required this.scheduleInterval,
    @JsonKey(name: 'scheduleNextTime') required this.scheduleNextTime,
    @JsonKey(name: 'autoExecute') this.autoExecute = false,
    @JsonKey(name: 'isActive') this.isActive = true,
    @JsonKey(name: 'scheduleDaysOfWeek') this.scheduleDaysOfWeek = '',
    @JsonKey(name: 'scheduleDayOfMonth') this.scheduleDayOfMonth,
    @JsonKey(name: 'scheduleMonthAnchor') this.scheduleMonthAnchor,
    @JsonKey(name: 'scheduleDayAnchor') this.scheduleDayAnchor,
    @JsonKey(name: 'scheduleTimezone') this.scheduleTimezone = '',
    @JsonKey(name: 'scheduleStartDate') this.scheduleStartDate = 0,
    @JsonKey(name: 'scheduleEndDate') this.scheduleEndDate = 0,
    @JsonKey(name: 'scheduleOccurrenceCount') this.scheduleOccurrenceCount,
  });

  factory _$TemplateCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$TemplateCreateImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey()
  final String templateType;
  @override
  @JsonKey()
  final TransactionType transactionType;
  @override
  @JsonKey(name: 'accountId')
  final String? accountId;
  @override
  @JsonKey(name: 'categoryId')
  final String? categoryId;
  @override
  @JsonKey()
  final String amount;
  @override
  @JsonKey(name: 'relatedAccountId')
  final String? relatedAccountId;
  @override
  @JsonKey(name: 'relatedAccountAmount')
  final String relatedAccountAmount;
  @override
  @JsonKey()
  final String comment;
  @override
  final ScheduleType scheduleType;
  @override
  final int scheduleInterval;
  @override
  @JsonKey(name: 'scheduleNextTime')
  final String scheduleNextTime;
  @override
  @JsonKey(name: 'autoExecute')
  final bool autoExecute;
  @override
  @JsonKey(name: 'isActive')
  final bool isActive;
  @override
  @JsonKey(name: 'scheduleDaysOfWeek')
  final String scheduleDaysOfWeek;
  @override
  @JsonKey(name: 'scheduleDayOfMonth')
  final int? scheduleDayOfMonth;
  @override
  @JsonKey(name: 'scheduleMonthAnchor')
  final int? scheduleMonthAnchor;
  @override
  @JsonKey(name: 'scheduleDayAnchor')
  final int? scheduleDayAnchor;
  @override
  @JsonKey(name: 'scheduleTimezone')
  final String scheduleTimezone;
  @override
  @JsonKey(name: 'scheduleStartDate')
  final int scheduleStartDate;
  @override
  @JsonKey(name: 'scheduleEndDate')
  final int scheduleEndDate;
  @override
  @JsonKey(name: 'scheduleOccurrenceCount')
  final int? scheduleOccurrenceCount;

  @override
  String toString() {
    return 'TemplateCreate(name: $name, templateType: $templateType, transactionType: $transactionType, accountId: $accountId, categoryId: $categoryId, amount: $amount, relatedAccountId: $relatedAccountId, relatedAccountAmount: $relatedAccountAmount, comment: $comment, scheduleType: $scheduleType, scheduleInterval: $scheduleInterval, scheduleNextTime: $scheduleNextTime, autoExecute: $autoExecute, isActive: $isActive, scheduleDaysOfWeek: $scheduleDaysOfWeek, scheduleDayOfMonth: $scheduleDayOfMonth, scheduleMonthAnchor: $scheduleMonthAnchor, scheduleDayAnchor: $scheduleDayAnchor, scheduleTimezone: $scheduleTimezone, scheduleStartDate: $scheduleStartDate, scheduleEndDate: $scheduleEndDate, scheduleOccurrenceCount: $scheduleOccurrenceCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TemplateCreateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.templateType, templateType) ||
                other.templateType == templateType) &&
            (identical(other.transactionType, transactionType) ||
                other.transactionType == transactionType) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.relatedAccountId, relatedAccountId) ||
                other.relatedAccountId == relatedAccountId) &&
            (identical(other.relatedAccountAmount, relatedAccountAmount) ||
                other.relatedAccountAmount == relatedAccountAmount) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.scheduleType, scheduleType) ||
                other.scheduleType == scheduleType) &&
            (identical(other.scheduleInterval, scheduleInterval) ||
                other.scheduleInterval == scheduleInterval) &&
            (identical(other.scheduleNextTime, scheduleNextTime) ||
                other.scheduleNextTime == scheduleNextTime) &&
            (identical(other.autoExecute, autoExecute) ||
                other.autoExecute == autoExecute) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.scheduleDaysOfWeek, scheduleDaysOfWeek) ||
                other.scheduleDaysOfWeek == scheduleDaysOfWeek) &&
            (identical(other.scheduleDayOfMonth, scheduleDayOfMonth) ||
                other.scheduleDayOfMonth == scheduleDayOfMonth) &&
            (identical(other.scheduleMonthAnchor, scheduleMonthAnchor) ||
                other.scheduleMonthAnchor == scheduleMonthAnchor) &&
            (identical(other.scheduleDayAnchor, scheduleDayAnchor) ||
                other.scheduleDayAnchor == scheduleDayAnchor) &&
            (identical(other.scheduleTimezone, scheduleTimezone) ||
                other.scheduleTimezone == scheduleTimezone) &&
            (identical(other.scheduleStartDate, scheduleStartDate) ||
                other.scheduleStartDate == scheduleStartDate) &&
            (identical(other.scheduleEndDate, scheduleEndDate) ||
                other.scheduleEndDate == scheduleEndDate) &&
            (identical(
                  other.scheduleOccurrenceCount,
                  scheduleOccurrenceCount,
                ) ||
                other.scheduleOccurrenceCount == scheduleOccurrenceCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    name,
    templateType,
    transactionType,
    accountId,
    categoryId,
    amount,
    relatedAccountId,
    relatedAccountAmount,
    comment,
    scheduleType,
    scheduleInterval,
    scheduleNextTime,
    autoExecute,
    isActive,
    scheduleDaysOfWeek,
    scheduleDayOfMonth,
    scheduleMonthAnchor,
    scheduleDayAnchor,
    scheduleTimezone,
    scheduleStartDate,
    scheduleEndDate,
    scheduleOccurrenceCount,
  ]);

  /// Create a copy of TemplateCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TemplateCreateImplCopyWith<_$TemplateCreateImpl> get copyWith =>
      __$$TemplateCreateImplCopyWithImpl<_$TemplateCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TemplateCreateImplToJson(this);
  }
}

abstract class _TemplateCreate implements TemplateCreate {
  const factory _TemplateCreate({
    required final String name,
    final String templateType,
    final TransactionType transactionType,
    @JsonKey(name: 'accountId') final String? accountId,
    @JsonKey(name: 'categoryId') final String? categoryId,
    final String amount,
    @JsonKey(name: 'relatedAccountId') final String? relatedAccountId,
    @JsonKey(name: 'relatedAccountAmount') final String relatedAccountAmount,
    final String comment,
    required final ScheduleType scheduleType,
    required final int scheduleInterval,
    @JsonKey(name: 'scheduleNextTime') required final String scheduleNextTime,
    @JsonKey(name: 'autoExecute') final bool autoExecute,
    @JsonKey(name: 'isActive') final bool isActive,
    @JsonKey(name: 'scheduleDaysOfWeek') final String scheduleDaysOfWeek,
    @JsonKey(name: 'scheduleDayOfMonth') final int? scheduleDayOfMonth,
    @JsonKey(name: 'scheduleMonthAnchor') final int? scheduleMonthAnchor,
    @JsonKey(name: 'scheduleDayAnchor') final int? scheduleDayAnchor,
    @JsonKey(name: 'scheduleTimezone') final String scheduleTimezone,
    @JsonKey(name: 'scheduleStartDate') final int scheduleStartDate,
    @JsonKey(name: 'scheduleEndDate') final int scheduleEndDate,
    @JsonKey(name: 'scheduleOccurrenceCount')
    final int? scheduleOccurrenceCount,
  }) = _$TemplateCreateImpl;

  factory _TemplateCreate.fromJson(Map<String, dynamic> json) =
      _$TemplateCreateImpl.fromJson;

  @override
  String get name;
  @override
  String get templateType;
  @override
  TransactionType get transactionType;
  @override
  @JsonKey(name: 'accountId')
  String? get accountId;
  @override
  @JsonKey(name: 'categoryId')
  String? get categoryId;
  @override
  String get amount;
  @override
  @JsonKey(name: 'relatedAccountId')
  String? get relatedAccountId;
  @override
  @JsonKey(name: 'relatedAccountAmount')
  String get relatedAccountAmount;
  @override
  String get comment;
  @override
  ScheduleType get scheduleType;
  @override
  int get scheduleInterval;
  @override
  @JsonKey(name: 'scheduleNextTime')
  String get scheduleNextTime;
  @override
  @JsonKey(name: 'autoExecute')
  bool get autoExecute;
  @override
  @JsonKey(name: 'isActive')
  bool get isActive;
  @override
  @JsonKey(name: 'scheduleDaysOfWeek')
  String get scheduleDaysOfWeek;
  @override
  @JsonKey(name: 'scheduleDayOfMonth')
  int? get scheduleDayOfMonth;
  @override
  @JsonKey(name: 'scheduleMonthAnchor')
  int? get scheduleMonthAnchor;
  @override
  @JsonKey(name: 'scheduleDayAnchor')
  int? get scheduleDayAnchor;
  @override
  @JsonKey(name: 'scheduleTimezone')
  String get scheduleTimezone;
  @override
  @JsonKey(name: 'scheduleStartDate')
  int get scheduleStartDate;
  @override
  @JsonKey(name: 'scheduleEndDate')
  int get scheduleEndDate;
  @override
  @JsonKey(name: 'scheduleOccurrenceCount')
  int? get scheduleOccurrenceCount;

  /// Create a copy of TemplateCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TemplateCreateImplCopyWith<_$TemplateCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TemplateUpdate _$TemplateUpdateFromJson(Map<String, dynamic> json) {
  return _TemplateUpdate.fromJson(json);
}

/// @nodoc
mixin _$TemplateUpdate {
  String? get name => throw _privateConstructorUsedError;
  TransactionType? get transactionType => throw _privateConstructorUsedError;
  @JsonKey(name: 'accountId')
  String? get accountId => throw _privateConstructorUsedError;
  @JsonKey(name: 'categoryId')
  String? get categoryId => throw _privateConstructorUsedError;
  String? get amount => throw _privateConstructorUsedError;
  @JsonKey(name: 'relatedAccountId')
  String? get relatedAccountId => throw _privateConstructorUsedError;
  @JsonKey(name: 'relatedAccountAmount')
  String? get relatedAccountAmount => throw _privateConstructorUsedError;
  String? get comment => throw _privateConstructorUsedError;
  ScheduleType? get scheduleType => throw _privateConstructorUsedError;
  int? get scheduleInterval => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduleNextTime')
  String? get scheduleNextTime => throw _privateConstructorUsedError;
  @JsonKey(name: 'autoExecute')
  bool? get autoExecute => throw _privateConstructorUsedError;
  @JsonKey(name: 'isActive')
  bool? get isActive => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduleDaysOfWeek')
  String? get scheduleDaysOfWeek => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduleDayOfMonth')
  int? get scheduleDayOfMonth => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduleMonthAnchor')
  int? get scheduleMonthAnchor => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduleDayAnchor')
  int? get scheduleDayAnchor => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduleTimezone')
  String? get scheduleTimezone => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduleStartDate')
  int? get scheduleStartDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduleEndDate')
  int? get scheduleEndDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduleOccurrenceCount')
  int? get scheduleOccurrenceCount => throw _privateConstructorUsedError;

  /// Serializes this TemplateUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TemplateUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TemplateUpdateCopyWith<TemplateUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TemplateUpdateCopyWith<$Res> {
  factory $TemplateUpdateCopyWith(
    TemplateUpdate value,
    $Res Function(TemplateUpdate) then,
  ) = _$TemplateUpdateCopyWithImpl<$Res, TemplateUpdate>;
  @useResult
  $Res call({
    String? name,
    TransactionType? transactionType,
    @JsonKey(name: 'accountId') String? accountId,
    @JsonKey(name: 'categoryId') String? categoryId,
    String? amount,
    @JsonKey(name: 'relatedAccountId') String? relatedAccountId,
    @JsonKey(name: 'relatedAccountAmount') String? relatedAccountAmount,
    String? comment,
    ScheduleType? scheduleType,
    int? scheduleInterval,
    @JsonKey(name: 'scheduleNextTime') String? scheduleNextTime,
    @JsonKey(name: 'autoExecute') bool? autoExecute,
    @JsonKey(name: 'isActive') bool? isActive,
    @JsonKey(name: 'scheduleDaysOfWeek') String? scheduleDaysOfWeek,
    @JsonKey(name: 'scheduleDayOfMonth') int? scheduleDayOfMonth,
    @JsonKey(name: 'scheduleMonthAnchor') int? scheduleMonthAnchor,
    @JsonKey(name: 'scheduleDayAnchor') int? scheduleDayAnchor,
    @JsonKey(name: 'scheduleTimezone') String? scheduleTimezone,
    @JsonKey(name: 'scheduleStartDate') int? scheduleStartDate,
    @JsonKey(name: 'scheduleEndDate') int? scheduleEndDate,
    @JsonKey(name: 'scheduleOccurrenceCount') int? scheduleOccurrenceCount,
  });
}

/// @nodoc
class _$TemplateUpdateCopyWithImpl<$Res, $Val extends TemplateUpdate>
    implements $TemplateUpdateCopyWith<$Res> {
  _$TemplateUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TemplateUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? transactionType = freezed,
    Object? accountId = freezed,
    Object? categoryId = freezed,
    Object? amount = freezed,
    Object? relatedAccountId = freezed,
    Object? relatedAccountAmount = freezed,
    Object? comment = freezed,
    Object? scheduleType = freezed,
    Object? scheduleInterval = freezed,
    Object? scheduleNextTime = freezed,
    Object? autoExecute = freezed,
    Object? isActive = freezed,
    Object? scheduleDaysOfWeek = freezed,
    Object? scheduleDayOfMonth = freezed,
    Object? scheduleMonthAnchor = freezed,
    Object? scheduleDayAnchor = freezed,
    Object? scheduleTimezone = freezed,
    Object? scheduleStartDate = freezed,
    Object? scheduleEndDate = freezed,
    Object? scheduleOccurrenceCount = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            transactionType: freezed == transactionType
                ? _value.transactionType
                : transactionType // ignore: cast_nullable_to_non_nullable
                      as TransactionType?,
            accountId: freezed == accountId
                ? _value.accountId
                : accountId // ignore: cast_nullable_to_non_nullable
                      as String?,
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            amount: freezed == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as String?,
            relatedAccountId: freezed == relatedAccountId
                ? _value.relatedAccountId
                : relatedAccountId // ignore: cast_nullable_to_non_nullable
                      as String?,
            relatedAccountAmount: freezed == relatedAccountAmount
                ? _value.relatedAccountAmount
                : relatedAccountAmount // ignore: cast_nullable_to_non_nullable
                      as String?,
            comment: freezed == comment
                ? _value.comment
                : comment // ignore: cast_nullable_to_non_nullable
                      as String?,
            scheduleType: freezed == scheduleType
                ? _value.scheduleType
                : scheduleType // ignore: cast_nullable_to_non_nullable
                      as ScheduleType?,
            scheduleInterval: freezed == scheduleInterval
                ? _value.scheduleInterval
                : scheduleInterval // ignore: cast_nullable_to_non_nullable
                      as int?,
            scheduleNextTime: freezed == scheduleNextTime
                ? _value.scheduleNextTime
                : scheduleNextTime // ignore: cast_nullable_to_non_nullable
                      as String?,
            autoExecute: freezed == autoExecute
                ? _value.autoExecute
                : autoExecute // ignore: cast_nullable_to_non_nullable
                      as bool?,
            isActive: freezed == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool?,
            scheduleDaysOfWeek: freezed == scheduleDaysOfWeek
                ? _value.scheduleDaysOfWeek
                : scheduleDaysOfWeek // ignore: cast_nullable_to_non_nullable
                      as String?,
            scheduleDayOfMonth: freezed == scheduleDayOfMonth
                ? _value.scheduleDayOfMonth
                : scheduleDayOfMonth // ignore: cast_nullable_to_non_nullable
                      as int?,
            scheduleMonthAnchor: freezed == scheduleMonthAnchor
                ? _value.scheduleMonthAnchor
                : scheduleMonthAnchor // ignore: cast_nullable_to_non_nullable
                      as int?,
            scheduleDayAnchor: freezed == scheduleDayAnchor
                ? _value.scheduleDayAnchor
                : scheduleDayAnchor // ignore: cast_nullable_to_non_nullable
                      as int?,
            scheduleTimezone: freezed == scheduleTimezone
                ? _value.scheduleTimezone
                : scheduleTimezone // ignore: cast_nullable_to_non_nullable
                      as String?,
            scheduleStartDate: freezed == scheduleStartDate
                ? _value.scheduleStartDate
                : scheduleStartDate // ignore: cast_nullable_to_non_nullable
                      as int?,
            scheduleEndDate: freezed == scheduleEndDate
                ? _value.scheduleEndDate
                : scheduleEndDate // ignore: cast_nullable_to_non_nullable
                      as int?,
            scheduleOccurrenceCount: freezed == scheduleOccurrenceCount
                ? _value.scheduleOccurrenceCount
                : scheduleOccurrenceCount // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TemplateUpdateImplCopyWith<$Res>
    implements $TemplateUpdateCopyWith<$Res> {
  factory _$$TemplateUpdateImplCopyWith(
    _$TemplateUpdateImpl value,
    $Res Function(_$TemplateUpdateImpl) then,
  ) = __$$TemplateUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? name,
    TransactionType? transactionType,
    @JsonKey(name: 'accountId') String? accountId,
    @JsonKey(name: 'categoryId') String? categoryId,
    String? amount,
    @JsonKey(name: 'relatedAccountId') String? relatedAccountId,
    @JsonKey(name: 'relatedAccountAmount') String? relatedAccountAmount,
    String? comment,
    ScheduleType? scheduleType,
    int? scheduleInterval,
    @JsonKey(name: 'scheduleNextTime') String? scheduleNextTime,
    @JsonKey(name: 'autoExecute') bool? autoExecute,
    @JsonKey(name: 'isActive') bool? isActive,
    @JsonKey(name: 'scheduleDaysOfWeek') String? scheduleDaysOfWeek,
    @JsonKey(name: 'scheduleDayOfMonth') int? scheduleDayOfMonth,
    @JsonKey(name: 'scheduleMonthAnchor') int? scheduleMonthAnchor,
    @JsonKey(name: 'scheduleDayAnchor') int? scheduleDayAnchor,
    @JsonKey(name: 'scheduleTimezone') String? scheduleTimezone,
    @JsonKey(name: 'scheduleStartDate') int? scheduleStartDate,
    @JsonKey(name: 'scheduleEndDate') int? scheduleEndDate,
    @JsonKey(name: 'scheduleOccurrenceCount') int? scheduleOccurrenceCount,
  });
}

/// @nodoc
class __$$TemplateUpdateImplCopyWithImpl<$Res>
    extends _$TemplateUpdateCopyWithImpl<$Res, _$TemplateUpdateImpl>
    implements _$$TemplateUpdateImplCopyWith<$Res> {
  __$$TemplateUpdateImplCopyWithImpl(
    _$TemplateUpdateImpl _value,
    $Res Function(_$TemplateUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TemplateUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? transactionType = freezed,
    Object? accountId = freezed,
    Object? categoryId = freezed,
    Object? amount = freezed,
    Object? relatedAccountId = freezed,
    Object? relatedAccountAmount = freezed,
    Object? comment = freezed,
    Object? scheduleType = freezed,
    Object? scheduleInterval = freezed,
    Object? scheduleNextTime = freezed,
    Object? autoExecute = freezed,
    Object? isActive = freezed,
    Object? scheduleDaysOfWeek = freezed,
    Object? scheduleDayOfMonth = freezed,
    Object? scheduleMonthAnchor = freezed,
    Object? scheduleDayAnchor = freezed,
    Object? scheduleTimezone = freezed,
    Object? scheduleStartDate = freezed,
    Object? scheduleEndDate = freezed,
    Object? scheduleOccurrenceCount = freezed,
  }) {
    return _then(
      _$TemplateUpdateImpl(
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        transactionType: freezed == transactionType
            ? _value.transactionType
            : transactionType // ignore: cast_nullable_to_non_nullable
                  as TransactionType?,
        accountId: freezed == accountId
            ? _value.accountId
            : accountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        amount: freezed == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as String?,
        relatedAccountId: freezed == relatedAccountId
            ? _value.relatedAccountId
            : relatedAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        relatedAccountAmount: freezed == relatedAccountAmount
            ? _value.relatedAccountAmount
            : relatedAccountAmount // ignore: cast_nullable_to_non_nullable
                  as String?,
        comment: freezed == comment
            ? _value.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String?,
        scheduleType: freezed == scheduleType
            ? _value.scheduleType
            : scheduleType // ignore: cast_nullable_to_non_nullable
                  as ScheduleType?,
        scheduleInterval: freezed == scheduleInterval
            ? _value.scheduleInterval
            : scheduleInterval // ignore: cast_nullable_to_non_nullable
                  as int?,
        scheduleNextTime: freezed == scheduleNextTime
            ? _value.scheduleNextTime
            : scheduleNextTime // ignore: cast_nullable_to_non_nullable
                  as String?,
        autoExecute: freezed == autoExecute
            ? _value.autoExecute
            : autoExecute // ignore: cast_nullable_to_non_nullable
                  as bool?,
        isActive: freezed == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool?,
        scheduleDaysOfWeek: freezed == scheduleDaysOfWeek
            ? _value.scheduleDaysOfWeek
            : scheduleDaysOfWeek // ignore: cast_nullable_to_non_nullable
                  as String?,
        scheduleDayOfMonth: freezed == scheduleDayOfMonth
            ? _value.scheduleDayOfMonth
            : scheduleDayOfMonth // ignore: cast_nullable_to_non_nullable
                  as int?,
        scheduleMonthAnchor: freezed == scheduleMonthAnchor
            ? _value.scheduleMonthAnchor
            : scheduleMonthAnchor // ignore: cast_nullable_to_non_nullable
                  as int?,
        scheduleDayAnchor: freezed == scheduleDayAnchor
            ? _value.scheduleDayAnchor
            : scheduleDayAnchor // ignore: cast_nullable_to_non_nullable
                  as int?,
        scheduleTimezone: freezed == scheduleTimezone
            ? _value.scheduleTimezone
            : scheduleTimezone // ignore: cast_nullable_to_non_nullable
                  as String?,
        scheduleStartDate: freezed == scheduleStartDate
            ? _value.scheduleStartDate
            : scheduleStartDate // ignore: cast_nullable_to_non_nullable
                  as int?,
        scheduleEndDate: freezed == scheduleEndDate
            ? _value.scheduleEndDate
            : scheduleEndDate // ignore: cast_nullable_to_non_nullable
                  as int?,
        scheduleOccurrenceCount: freezed == scheduleOccurrenceCount
            ? _value.scheduleOccurrenceCount
            : scheduleOccurrenceCount // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TemplateUpdateImpl implements _TemplateUpdate {
  const _$TemplateUpdateImpl({
    this.name,
    this.transactionType,
    @JsonKey(name: 'accountId') this.accountId,
    @JsonKey(name: 'categoryId') this.categoryId,
    this.amount,
    @JsonKey(name: 'relatedAccountId') this.relatedAccountId,
    @JsonKey(name: 'relatedAccountAmount') this.relatedAccountAmount,
    this.comment,
    this.scheduleType,
    this.scheduleInterval,
    @JsonKey(name: 'scheduleNextTime') this.scheduleNextTime,
    @JsonKey(name: 'autoExecute') this.autoExecute,
    @JsonKey(name: 'isActive') this.isActive,
    @JsonKey(name: 'scheduleDaysOfWeek') this.scheduleDaysOfWeek,
    @JsonKey(name: 'scheduleDayOfMonth') this.scheduleDayOfMonth,
    @JsonKey(name: 'scheduleMonthAnchor') this.scheduleMonthAnchor,
    @JsonKey(name: 'scheduleDayAnchor') this.scheduleDayAnchor,
    @JsonKey(name: 'scheduleTimezone') this.scheduleTimezone,
    @JsonKey(name: 'scheduleStartDate') this.scheduleStartDate,
    @JsonKey(name: 'scheduleEndDate') this.scheduleEndDate,
    @JsonKey(name: 'scheduleOccurrenceCount') this.scheduleOccurrenceCount,
  });

  factory _$TemplateUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$TemplateUpdateImplFromJson(json);

  @override
  final String? name;
  @override
  final TransactionType? transactionType;
  @override
  @JsonKey(name: 'accountId')
  final String? accountId;
  @override
  @JsonKey(name: 'categoryId')
  final String? categoryId;
  @override
  final String? amount;
  @override
  @JsonKey(name: 'relatedAccountId')
  final String? relatedAccountId;
  @override
  @JsonKey(name: 'relatedAccountAmount')
  final String? relatedAccountAmount;
  @override
  final String? comment;
  @override
  final ScheduleType? scheduleType;
  @override
  final int? scheduleInterval;
  @override
  @JsonKey(name: 'scheduleNextTime')
  final String? scheduleNextTime;
  @override
  @JsonKey(name: 'autoExecute')
  final bool? autoExecute;
  @override
  @JsonKey(name: 'isActive')
  final bool? isActive;
  @override
  @JsonKey(name: 'scheduleDaysOfWeek')
  final String? scheduleDaysOfWeek;
  @override
  @JsonKey(name: 'scheduleDayOfMonth')
  final int? scheduleDayOfMonth;
  @override
  @JsonKey(name: 'scheduleMonthAnchor')
  final int? scheduleMonthAnchor;
  @override
  @JsonKey(name: 'scheduleDayAnchor')
  final int? scheduleDayAnchor;
  @override
  @JsonKey(name: 'scheduleTimezone')
  final String? scheduleTimezone;
  @override
  @JsonKey(name: 'scheduleStartDate')
  final int? scheduleStartDate;
  @override
  @JsonKey(name: 'scheduleEndDate')
  final int? scheduleEndDate;
  @override
  @JsonKey(name: 'scheduleOccurrenceCount')
  final int? scheduleOccurrenceCount;

  @override
  String toString() {
    return 'TemplateUpdate(name: $name, transactionType: $transactionType, accountId: $accountId, categoryId: $categoryId, amount: $amount, relatedAccountId: $relatedAccountId, relatedAccountAmount: $relatedAccountAmount, comment: $comment, scheduleType: $scheduleType, scheduleInterval: $scheduleInterval, scheduleNextTime: $scheduleNextTime, autoExecute: $autoExecute, isActive: $isActive, scheduleDaysOfWeek: $scheduleDaysOfWeek, scheduleDayOfMonth: $scheduleDayOfMonth, scheduleMonthAnchor: $scheduleMonthAnchor, scheduleDayAnchor: $scheduleDayAnchor, scheduleTimezone: $scheduleTimezone, scheduleStartDate: $scheduleStartDate, scheduleEndDate: $scheduleEndDate, scheduleOccurrenceCount: $scheduleOccurrenceCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TemplateUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.transactionType, transactionType) ||
                other.transactionType == transactionType) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.relatedAccountId, relatedAccountId) ||
                other.relatedAccountId == relatedAccountId) &&
            (identical(other.relatedAccountAmount, relatedAccountAmount) ||
                other.relatedAccountAmount == relatedAccountAmount) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.scheduleType, scheduleType) ||
                other.scheduleType == scheduleType) &&
            (identical(other.scheduleInterval, scheduleInterval) ||
                other.scheduleInterval == scheduleInterval) &&
            (identical(other.scheduleNextTime, scheduleNextTime) ||
                other.scheduleNextTime == scheduleNextTime) &&
            (identical(other.autoExecute, autoExecute) ||
                other.autoExecute == autoExecute) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.scheduleDaysOfWeek, scheduleDaysOfWeek) ||
                other.scheduleDaysOfWeek == scheduleDaysOfWeek) &&
            (identical(other.scheduleDayOfMonth, scheduleDayOfMonth) ||
                other.scheduleDayOfMonth == scheduleDayOfMonth) &&
            (identical(other.scheduleMonthAnchor, scheduleMonthAnchor) ||
                other.scheduleMonthAnchor == scheduleMonthAnchor) &&
            (identical(other.scheduleDayAnchor, scheduleDayAnchor) ||
                other.scheduleDayAnchor == scheduleDayAnchor) &&
            (identical(other.scheduleTimezone, scheduleTimezone) ||
                other.scheduleTimezone == scheduleTimezone) &&
            (identical(other.scheduleStartDate, scheduleStartDate) ||
                other.scheduleStartDate == scheduleStartDate) &&
            (identical(other.scheduleEndDate, scheduleEndDate) ||
                other.scheduleEndDate == scheduleEndDate) &&
            (identical(
                  other.scheduleOccurrenceCount,
                  scheduleOccurrenceCount,
                ) ||
                other.scheduleOccurrenceCount == scheduleOccurrenceCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    name,
    transactionType,
    accountId,
    categoryId,
    amount,
    relatedAccountId,
    relatedAccountAmount,
    comment,
    scheduleType,
    scheduleInterval,
    scheduleNextTime,
    autoExecute,
    isActive,
    scheduleDaysOfWeek,
    scheduleDayOfMonth,
    scheduleMonthAnchor,
    scheduleDayAnchor,
    scheduleTimezone,
    scheduleStartDate,
    scheduleEndDate,
    scheduleOccurrenceCount,
  ]);

  /// Create a copy of TemplateUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TemplateUpdateImplCopyWith<_$TemplateUpdateImpl> get copyWith =>
      __$$TemplateUpdateImplCopyWithImpl<_$TemplateUpdateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TemplateUpdateImplToJson(this);
  }
}

abstract class _TemplateUpdate implements TemplateUpdate {
  const factory _TemplateUpdate({
    final String? name,
    final TransactionType? transactionType,
    @JsonKey(name: 'accountId') final String? accountId,
    @JsonKey(name: 'categoryId') final String? categoryId,
    final String? amount,
    @JsonKey(name: 'relatedAccountId') final String? relatedAccountId,
    @JsonKey(name: 'relatedAccountAmount') final String? relatedAccountAmount,
    final String? comment,
    final ScheduleType? scheduleType,
    final int? scheduleInterval,
    @JsonKey(name: 'scheduleNextTime') final String? scheduleNextTime,
    @JsonKey(name: 'autoExecute') final bool? autoExecute,
    @JsonKey(name: 'isActive') final bool? isActive,
    @JsonKey(name: 'scheduleDaysOfWeek') final String? scheduleDaysOfWeek,
    @JsonKey(name: 'scheduleDayOfMonth') final int? scheduleDayOfMonth,
    @JsonKey(name: 'scheduleMonthAnchor') final int? scheduleMonthAnchor,
    @JsonKey(name: 'scheduleDayAnchor') final int? scheduleDayAnchor,
    @JsonKey(name: 'scheduleTimezone') final String? scheduleTimezone,
    @JsonKey(name: 'scheduleStartDate') final int? scheduleStartDate,
    @JsonKey(name: 'scheduleEndDate') final int? scheduleEndDate,
    @JsonKey(name: 'scheduleOccurrenceCount')
    final int? scheduleOccurrenceCount,
  }) = _$TemplateUpdateImpl;

  factory _TemplateUpdate.fromJson(Map<String, dynamic> json) =
      _$TemplateUpdateImpl.fromJson;

  @override
  String? get name;
  @override
  TransactionType? get transactionType;
  @override
  @JsonKey(name: 'accountId')
  String? get accountId;
  @override
  @JsonKey(name: 'categoryId')
  String? get categoryId;
  @override
  String? get amount;
  @override
  @JsonKey(name: 'relatedAccountId')
  String? get relatedAccountId;
  @override
  @JsonKey(name: 'relatedAccountAmount')
  String? get relatedAccountAmount;
  @override
  String? get comment;
  @override
  ScheduleType? get scheduleType;
  @override
  int? get scheduleInterval;
  @override
  @JsonKey(name: 'scheduleNextTime')
  String? get scheduleNextTime;
  @override
  @JsonKey(name: 'autoExecute')
  bool? get autoExecute;
  @override
  @JsonKey(name: 'isActive')
  bool? get isActive;
  @override
  @JsonKey(name: 'scheduleDaysOfWeek')
  String? get scheduleDaysOfWeek;
  @override
  @JsonKey(name: 'scheduleDayOfMonth')
  int? get scheduleDayOfMonth;
  @override
  @JsonKey(name: 'scheduleMonthAnchor')
  int? get scheduleMonthAnchor;
  @override
  @JsonKey(name: 'scheduleDayAnchor')
  int? get scheduleDayAnchor;
  @override
  @JsonKey(name: 'scheduleTimezone')
  String? get scheduleTimezone;
  @override
  @JsonKey(name: 'scheduleStartDate')
  int? get scheduleStartDate;
  @override
  @JsonKey(name: 'scheduleEndDate')
  int? get scheduleEndDate;
  @override
  @JsonKey(name: 'scheduleOccurrenceCount')
  int? get scheduleOccurrenceCount;

  /// Create a copy of TemplateUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TemplateUpdateImplCopyWith<_$TemplateUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TemplateOut _$TemplateOutFromJson(Map<String, dynamic> json) {
  return _TemplateOut.fromJson(json);
}

/// @nodoc
mixin _$TemplateOut {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'groupId')
  String get groupId => throw _privateConstructorUsedError;
  String get templateType => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  TransactionType get transactionType => throw _privateConstructorUsedError;
  @JsonKey(name: 'accountId')
  String? get accountId => throw _privateConstructorUsedError;
  @JsonKey(name: 'categoryId')
  String? get categoryId => throw _privateConstructorUsedError;
  String get amount => throw _privateConstructorUsedError;
  @JsonKey(name: 'relatedAccountId')
  String? get relatedAccountId => throw _privateConstructorUsedError;
  @JsonKey(name: 'relatedAccountAmount')
  String get relatedAccountAmount => throw _privateConstructorUsedError;
  String get comment => throw _privateConstructorUsedError;
  ScheduleType get scheduleType => throw _privateConstructorUsedError;
  int get scheduleInterval => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduleNextTime')
  String get scheduleNextTime => throw _privateConstructorUsedError;
  @JsonKey(name: 'lastPostedAt')
  String get lastPostedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'autoExecute')
  bool get autoExecute => throw _privateConstructorUsedError;
  @JsonKey(name: 'isActive')
  bool get isActive => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduleDaysOfWeek')
  String get scheduleDaysOfWeek => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduleDayOfMonth')
  int get scheduleDayOfMonth => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduleMonthAnchor')
  int get scheduleMonthAnchor => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduleDayAnchor')
  int get scheduleDayAnchor => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduleTimezone')
  String get scheduleTimezone => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduleStartDate')
  int get scheduleStartDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduleEndDate')
  int get scheduleEndDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduleOccurrenceCount')
  int get scheduleOccurrenceCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'tagIds')
  List<String> get tagIds => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this TemplateOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TemplateOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TemplateOutCopyWith<TemplateOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TemplateOutCopyWith<$Res> {
  factory $TemplateOutCopyWith(
    TemplateOut value,
    $Res Function(TemplateOut) then,
  ) = _$TemplateOutCopyWithImpl<$Res, TemplateOut>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'groupId') String groupId,
    String templateType,
    String name,
    TransactionType transactionType,
    @JsonKey(name: 'accountId') String? accountId,
    @JsonKey(name: 'categoryId') String? categoryId,
    String amount,
    @JsonKey(name: 'relatedAccountId') String? relatedAccountId,
    @JsonKey(name: 'relatedAccountAmount') String relatedAccountAmount,
    String comment,
    ScheduleType scheduleType,
    int scheduleInterval,
    @JsonKey(name: 'scheduleNextTime') String scheduleNextTime,
    @JsonKey(name: 'lastPostedAt') String lastPostedAt,
    @JsonKey(name: 'autoExecute') bool autoExecute,
    @JsonKey(name: 'isActive') bool isActive,
    @JsonKey(name: 'scheduleDaysOfWeek') String scheduleDaysOfWeek,
    @JsonKey(name: 'scheduleDayOfMonth') int scheduleDayOfMonth,
    @JsonKey(name: 'scheduleMonthAnchor') int scheduleMonthAnchor,
    @JsonKey(name: 'scheduleDayAnchor') int scheduleDayAnchor,
    @JsonKey(name: 'scheduleTimezone') String scheduleTimezone,
    @JsonKey(name: 'scheduleStartDate') int scheduleStartDate,
    @JsonKey(name: 'scheduleEndDate') int scheduleEndDate,
    @JsonKey(name: 'scheduleOccurrenceCount') int scheduleOccurrenceCount,
    @JsonKey(name: 'tagIds') List<String> tagIds,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$TemplateOutCopyWithImpl<$Res, $Val extends TemplateOut>
    implements $TemplateOutCopyWith<$Res> {
  _$TemplateOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TemplateOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? groupId = null,
    Object? templateType = null,
    Object? name = null,
    Object? transactionType = null,
    Object? accountId = freezed,
    Object? categoryId = freezed,
    Object? amount = null,
    Object? relatedAccountId = freezed,
    Object? relatedAccountAmount = null,
    Object? comment = null,
    Object? scheduleType = null,
    Object? scheduleInterval = null,
    Object? scheduleNextTime = null,
    Object? lastPostedAt = null,
    Object? autoExecute = null,
    Object? isActive = null,
    Object? scheduleDaysOfWeek = null,
    Object? scheduleDayOfMonth = null,
    Object? scheduleMonthAnchor = null,
    Object? scheduleDayAnchor = null,
    Object? scheduleTimezone = null,
    Object? scheduleStartDate = null,
    Object? scheduleEndDate = null,
    Object? scheduleOccurrenceCount = null,
    Object? tagIds = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            groupId: null == groupId
                ? _value.groupId
                : groupId // ignore: cast_nullable_to_non_nullable
                      as String,
            templateType: null == templateType
                ? _value.templateType
                : templateType // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            transactionType: null == transactionType
                ? _value.transactionType
                : transactionType // ignore: cast_nullable_to_non_nullable
                      as TransactionType,
            accountId: freezed == accountId
                ? _value.accountId
                : accountId // ignore: cast_nullable_to_non_nullable
                      as String?,
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as String,
            relatedAccountId: freezed == relatedAccountId
                ? _value.relatedAccountId
                : relatedAccountId // ignore: cast_nullable_to_non_nullable
                      as String?,
            relatedAccountAmount: null == relatedAccountAmount
                ? _value.relatedAccountAmount
                : relatedAccountAmount // ignore: cast_nullable_to_non_nullable
                      as String,
            comment: null == comment
                ? _value.comment
                : comment // ignore: cast_nullable_to_non_nullable
                      as String,
            scheduleType: null == scheduleType
                ? _value.scheduleType
                : scheduleType // ignore: cast_nullable_to_non_nullable
                      as ScheduleType,
            scheduleInterval: null == scheduleInterval
                ? _value.scheduleInterval
                : scheduleInterval // ignore: cast_nullable_to_non_nullable
                      as int,
            scheduleNextTime: null == scheduleNextTime
                ? _value.scheduleNextTime
                : scheduleNextTime // ignore: cast_nullable_to_non_nullable
                      as String,
            lastPostedAt: null == lastPostedAt
                ? _value.lastPostedAt
                : lastPostedAt // ignore: cast_nullable_to_non_nullable
                      as String,
            autoExecute: null == autoExecute
                ? _value.autoExecute
                : autoExecute // ignore: cast_nullable_to_non_nullable
                      as bool,
            isActive: null == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool,
            scheduleDaysOfWeek: null == scheduleDaysOfWeek
                ? _value.scheduleDaysOfWeek
                : scheduleDaysOfWeek // ignore: cast_nullable_to_non_nullable
                      as String,
            scheduleDayOfMonth: null == scheduleDayOfMonth
                ? _value.scheduleDayOfMonth
                : scheduleDayOfMonth // ignore: cast_nullable_to_non_nullable
                      as int,
            scheduleMonthAnchor: null == scheduleMonthAnchor
                ? _value.scheduleMonthAnchor
                : scheduleMonthAnchor // ignore: cast_nullable_to_non_nullable
                      as int,
            scheduleDayAnchor: null == scheduleDayAnchor
                ? _value.scheduleDayAnchor
                : scheduleDayAnchor // ignore: cast_nullable_to_non_nullable
                      as int,
            scheduleTimezone: null == scheduleTimezone
                ? _value.scheduleTimezone
                : scheduleTimezone // ignore: cast_nullable_to_non_nullable
                      as String,
            scheduleStartDate: null == scheduleStartDate
                ? _value.scheduleStartDate
                : scheduleStartDate // ignore: cast_nullable_to_non_nullable
                      as int,
            scheduleEndDate: null == scheduleEndDate
                ? _value.scheduleEndDate
                : scheduleEndDate // ignore: cast_nullable_to_non_nullable
                      as int,
            scheduleOccurrenceCount: null == scheduleOccurrenceCount
                ? _value.scheduleOccurrenceCount
                : scheduleOccurrenceCount // ignore: cast_nullable_to_non_nullable
                      as int,
            tagIds: null == tagIds
                ? _value.tagIds
                : tagIds // ignore: cast_nullable_to_non_nullable
                      as List<String>,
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
abstract class _$$TemplateOutImplCopyWith<$Res>
    implements $TemplateOutCopyWith<$Res> {
  factory _$$TemplateOutImplCopyWith(
    _$TemplateOutImpl value,
    $Res Function(_$TemplateOutImpl) then,
  ) = __$$TemplateOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'groupId') String groupId,
    String templateType,
    String name,
    TransactionType transactionType,
    @JsonKey(name: 'accountId') String? accountId,
    @JsonKey(name: 'categoryId') String? categoryId,
    String amount,
    @JsonKey(name: 'relatedAccountId') String? relatedAccountId,
    @JsonKey(name: 'relatedAccountAmount') String relatedAccountAmount,
    String comment,
    ScheduleType scheduleType,
    int scheduleInterval,
    @JsonKey(name: 'scheduleNextTime') String scheduleNextTime,
    @JsonKey(name: 'lastPostedAt') String lastPostedAt,
    @JsonKey(name: 'autoExecute') bool autoExecute,
    @JsonKey(name: 'isActive') bool isActive,
    @JsonKey(name: 'scheduleDaysOfWeek') String scheduleDaysOfWeek,
    @JsonKey(name: 'scheduleDayOfMonth') int scheduleDayOfMonth,
    @JsonKey(name: 'scheduleMonthAnchor') int scheduleMonthAnchor,
    @JsonKey(name: 'scheduleDayAnchor') int scheduleDayAnchor,
    @JsonKey(name: 'scheduleTimezone') String scheduleTimezone,
    @JsonKey(name: 'scheduleStartDate') int scheduleStartDate,
    @JsonKey(name: 'scheduleEndDate') int scheduleEndDate,
    @JsonKey(name: 'scheduleOccurrenceCount') int scheduleOccurrenceCount,
    @JsonKey(name: 'tagIds') List<String> tagIds,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$TemplateOutImplCopyWithImpl<$Res>
    extends _$TemplateOutCopyWithImpl<$Res, _$TemplateOutImpl>
    implements _$$TemplateOutImplCopyWith<$Res> {
  __$$TemplateOutImplCopyWithImpl(
    _$TemplateOutImpl _value,
    $Res Function(_$TemplateOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TemplateOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? groupId = null,
    Object? templateType = null,
    Object? name = null,
    Object? transactionType = null,
    Object? accountId = freezed,
    Object? categoryId = freezed,
    Object? amount = null,
    Object? relatedAccountId = freezed,
    Object? relatedAccountAmount = null,
    Object? comment = null,
    Object? scheduleType = null,
    Object? scheduleInterval = null,
    Object? scheduleNextTime = null,
    Object? lastPostedAt = null,
    Object? autoExecute = null,
    Object? isActive = null,
    Object? scheduleDaysOfWeek = null,
    Object? scheduleDayOfMonth = null,
    Object? scheduleMonthAnchor = null,
    Object? scheduleDayAnchor = null,
    Object? scheduleTimezone = null,
    Object? scheduleStartDate = null,
    Object? scheduleEndDate = null,
    Object? scheduleOccurrenceCount = null,
    Object? tagIds = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$TemplateOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        groupId: null == groupId
            ? _value.groupId
            : groupId // ignore: cast_nullable_to_non_nullable
                  as String,
        templateType: null == templateType
            ? _value.templateType
            : templateType // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        transactionType: null == transactionType
            ? _value.transactionType
            : transactionType // ignore: cast_nullable_to_non_nullable
                  as TransactionType,
        accountId: freezed == accountId
            ? _value.accountId
            : accountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as String,
        relatedAccountId: freezed == relatedAccountId
            ? _value.relatedAccountId
            : relatedAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        relatedAccountAmount: null == relatedAccountAmount
            ? _value.relatedAccountAmount
            : relatedAccountAmount // ignore: cast_nullable_to_non_nullable
                  as String,
        comment: null == comment
            ? _value.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String,
        scheduleType: null == scheduleType
            ? _value.scheduleType
            : scheduleType // ignore: cast_nullable_to_non_nullable
                  as ScheduleType,
        scheduleInterval: null == scheduleInterval
            ? _value.scheduleInterval
            : scheduleInterval // ignore: cast_nullable_to_non_nullable
                  as int,
        scheduleNextTime: null == scheduleNextTime
            ? _value.scheduleNextTime
            : scheduleNextTime // ignore: cast_nullable_to_non_nullable
                  as String,
        lastPostedAt: null == lastPostedAt
            ? _value.lastPostedAt
            : lastPostedAt // ignore: cast_nullable_to_non_nullable
                  as String,
        autoExecute: null == autoExecute
            ? _value.autoExecute
            : autoExecute // ignore: cast_nullable_to_non_nullable
                  as bool,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        scheduleDaysOfWeek: null == scheduleDaysOfWeek
            ? _value.scheduleDaysOfWeek
            : scheduleDaysOfWeek // ignore: cast_nullable_to_non_nullable
                  as String,
        scheduleDayOfMonth: null == scheduleDayOfMonth
            ? _value.scheduleDayOfMonth
            : scheduleDayOfMonth // ignore: cast_nullable_to_non_nullable
                  as int,
        scheduleMonthAnchor: null == scheduleMonthAnchor
            ? _value.scheduleMonthAnchor
            : scheduleMonthAnchor // ignore: cast_nullable_to_non_nullable
                  as int,
        scheduleDayAnchor: null == scheduleDayAnchor
            ? _value.scheduleDayAnchor
            : scheduleDayAnchor // ignore: cast_nullable_to_non_nullable
                  as int,
        scheduleTimezone: null == scheduleTimezone
            ? _value.scheduleTimezone
            : scheduleTimezone // ignore: cast_nullable_to_non_nullable
                  as String,
        scheduleStartDate: null == scheduleStartDate
            ? _value.scheduleStartDate
            : scheduleStartDate // ignore: cast_nullable_to_non_nullable
                  as int,
        scheduleEndDate: null == scheduleEndDate
            ? _value.scheduleEndDate
            : scheduleEndDate // ignore: cast_nullable_to_non_nullable
                  as int,
        scheduleOccurrenceCount: null == scheduleOccurrenceCount
            ? _value.scheduleOccurrenceCount
            : scheduleOccurrenceCount // ignore: cast_nullable_to_non_nullable
                  as int,
        tagIds: null == tagIds
            ? _value._tagIds
            : tagIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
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
class _$TemplateOutImpl implements _TemplateOut {
  const _$TemplateOutImpl({
    required this.id,
    @JsonKey(name: 'groupId') required this.groupId,
    this.templateType = '',
    required this.name,
    this.transactionType = TransactionType.expense,
    @JsonKey(name: 'accountId') this.accountId,
    @JsonKey(name: 'categoryId') this.categoryId,
    this.amount = '0',
    @JsonKey(name: 'relatedAccountId') this.relatedAccountId,
    @JsonKey(name: 'relatedAccountAmount') this.relatedAccountAmount = '0',
    this.comment = '',
    required this.scheduleType,
    required this.scheduleInterval,
    @JsonKey(name: 'scheduleNextTime') required this.scheduleNextTime,
    @JsonKey(name: 'lastPostedAt') this.lastPostedAt = '',
    @JsonKey(name: 'autoExecute') this.autoExecute = false,
    @JsonKey(name: 'isActive') this.isActive = true,
    @JsonKey(name: 'scheduleDaysOfWeek') this.scheduleDaysOfWeek = '',
    @JsonKey(name: 'scheduleDayOfMonth') this.scheduleDayOfMonth = 0,
    @JsonKey(name: 'scheduleMonthAnchor') this.scheduleMonthAnchor = 0,
    @JsonKey(name: 'scheduleDayAnchor') this.scheduleDayAnchor = 0,
    @JsonKey(name: 'scheduleTimezone') this.scheduleTimezone = '',
    @JsonKey(name: 'scheduleStartDate') this.scheduleStartDate = 0,
    @JsonKey(name: 'scheduleEndDate') this.scheduleEndDate = 0,
    @JsonKey(name: 'scheduleOccurrenceCount') this.scheduleOccurrenceCount = 0,
    @JsonKey(name: 'tagIds') final List<String> tagIds = const <String>[],
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
  }) : _tagIds = tagIds;

  factory _$TemplateOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$TemplateOutImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'groupId')
  final String groupId;
  @override
  @JsonKey()
  final String templateType;
  @override
  final String name;
  @override
  @JsonKey()
  final TransactionType transactionType;
  @override
  @JsonKey(name: 'accountId')
  final String? accountId;
  @override
  @JsonKey(name: 'categoryId')
  final String? categoryId;
  @override
  @JsonKey()
  final String amount;
  @override
  @JsonKey(name: 'relatedAccountId')
  final String? relatedAccountId;
  @override
  @JsonKey(name: 'relatedAccountAmount')
  final String relatedAccountAmount;
  @override
  @JsonKey()
  final String comment;
  @override
  final ScheduleType scheduleType;
  @override
  final int scheduleInterval;
  @override
  @JsonKey(name: 'scheduleNextTime')
  final String scheduleNextTime;
  @override
  @JsonKey(name: 'lastPostedAt')
  final String lastPostedAt;
  @override
  @JsonKey(name: 'autoExecute')
  final bool autoExecute;
  @override
  @JsonKey(name: 'isActive')
  final bool isActive;
  @override
  @JsonKey(name: 'scheduleDaysOfWeek')
  final String scheduleDaysOfWeek;
  @override
  @JsonKey(name: 'scheduleDayOfMonth')
  final int scheduleDayOfMonth;
  @override
  @JsonKey(name: 'scheduleMonthAnchor')
  final int scheduleMonthAnchor;
  @override
  @JsonKey(name: 'scheduleDayAnchor')
  final int scheduleDayAnchor;
  @override
  @JsonKey(name: 'scheduleTimezone')
  final String scheduleTimezone;
  @override
  @JsonKey(name: 'scheduleStartDate')
  final int scheduleStartDate;
  @override
  @JsonKey(name: 'scheduleEndDate')
  final int scheduleEndDate;
  @override
  @JsonKey(name: 'scheduleOccurrenceCount')
  final int scheduleOccurrenceCount;
  final List<String> _tagIds;
  @override
  @JsonKey(name: 'tagIds')
  List<String> get tagIds {
    if (_tagIds is EqualUnmodifiableListView) return _tagIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tagIds);
  }

  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'TemplateOut(id: $id, groupId: $groupId, templateType: $templateType, name: $name, transactionType: $transactionType, accountId: $accountId, categoryId: $categoryId, amount: $amount, relatedAccountId: $relatedAccountId, relatedAccountAmount: $relatedAccountAmount, comment: $comment, scheduleType: $scheduleType, scheduleInterval: $scheduleInterval, scheduleNextTime: $scheduleNextTime, lastPostedAt: $lastPostedAt, autoExecute: $autoExecute, isActive: $isActive, scheduleDaysOfWeek: $scheduleDaysOfWeek, scheduleDayOfMonth: $scheduleDayOfMonth, scheduleMonthAnchor: $scheduleMonthAnchor, scheduleDayAnchor: $scheduleDayAnchor, scheduleTimezone: $scheduleTimezone, scheduleStartDate: $scheduleStartDate, scheduleEndDate: $scheduleEndDate, scheduleOccurrenceCount: $scheduleOccurrenceCount, tagIds: $tagIds, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TemplateOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.templateType, templateType) ||
                other.templateType == templateType) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.transactionType, transactionType) ||
                other.transactionType == transactionType) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.relatedAccountId, relatedAccountId) ||
                other.relatedAccountId == relatedAccountId) &&
            (identical(other.relatedAccountAmount, relatedAccountAmount) ||
                other.relatedAccountAmount == relatedAccountAmount) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.scheduleType, scheduleType) ||
                other.scheduleType == scheduleType) &&
            (identical(other.scheduleInterval, scheduleInterval) ||
                other.scheduleInterval == scheduleInterval) &&
            (identical(other.scheduleNextTime, scheduleNextTime) ||
                other.scheduleNextTime == scheduleNextTime) &&
            (identical(other.lastPostedAt, lastPostedAt) ||
                other.lastPostedAt == lastPostedAt) &&
            (identical(other.autoExecute, autoExecute) ||
                other.autoExecute == autoExecute) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.scheduleDaysOfWeek, scheduleDaysOfWeek) ||
                other.scheduleDaysOfWeek == scheduleDaysOfWeek) &&
            (identical(other.scheduleDayOfMonth, scheduleDayOfMonth) ||
                other.scheduleDayOfMonth == scheduleDayOfMonth) &&
            (identical(other.scheduleMonthAnchor, scheduleMonthAnchor) ||
                other.scheduleMonthAnchor == scheduleMonthAnchor) &&
            (identical(other.scheduleDayAnchor, scheduleDayAnchor) ||
                other.scheduleDayAnchor == scheduleDayAnchor) &&
            (identical(other.scheduleTimezone, scheduleTimezone) ||
                other.scheduleTimezone == scheduleTimezone) &&
            (identical(other.scheduleStartDate, scheduleStartDate) ||
                other.scheduleStartDate == scheduleStartDate) &&
            (identical(other.scheduleEndDate, scheduleEndDate) ||
                other.scheduleEndDate == scheduleEndDate) &&
            (identical(
                  other.scheduleOccurrenceCount,
                  scheduleOccurrenceCount,
                ) ||
                other.scheduleOccurrenceCount == scheduleOccurrenceCount) &&
            const DeepCollectionEquality().equals(other._tagIds, _tagIds) &&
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
    groupId,
    templateType,
    name,
    transactionType,
    accountId,
    categoryId,
    amount,
    relatedAccountId,
    relatedAccountAmount,
    comment,
    scheduleType,
    scheduleInterval,
    scheduleNextTime,
    lastPostedAt,
    autoExecute,
    isActive,
    scheduleDaysOfWeek,
    scheduleDayOfMonth,
    scheduleMonthAnchor,
    scheduleDayAnchor,
    scheduleTimezone,
    scheduleStartDate,
    scheduleEndDate,
    scheduleOccurrenceCount,
    const DeepCollectionEquality().hash(_tagIds),
    createdAt,
    updatedAt,
  ]);

  /// Create a copy of TemplateOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TemplateOutImplCopyWith<_$TemplateOutImpl> get copyWith =>
      __$$TemplateOutImplCopyWithImpl<_$TemplateOutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TemplateOutImplToJson(this);
  }
}

abstract class _TemplateOut implements TemplateOut {
  const factory _TemplateOut({
    required final String id,
    @JsonKey(name: 'groupId') required final String groupId,
    final String templateType,
    required final String name,
    final TransactionType transactionType,
    @JsonKey(name: 'accountId') final String? accountId,
    @JsonKey(name: 'categoryId') final String? categoryId,
    final String amount,
    @JsonKey(name: 'relatedAccountId') final String? relatedAccountId,
    @JsonKey(name: 'relatedAccountAmount') final String relatedAccountAmount,
    final String comment,
    required final ScheduleType scheduleType,
    required final int scheduleInterval,
    @JsonKey(name: 'scheduleNextTime') required final String scheduleNextTime,
    @JsonKey(name: 'lastPostedAt') final String lastPostedAt,
    @JsonKey(name: 'autoExecute') final bool autoExecute,
    @JsonKey(name: 'isActive') final bool isActive,
    @JsonKey(name: 'scheduleDaysOfWeek') final String scheduleDaysOfWeek,
    @JsonKey(name: 'scheduleDayOfMonth') final int scheduleDayOfMonth,
    @JsonKey(name: 'scheduleMonthAnchor') final int scheduleMonthAnchor,
    @JsonKey(name: 'scheduleDayAnchor') final int scheduleDayAnchor,
    @JsonKey(name: 'scheduleTimezone') final String scheduleTimezone,
    @JsonKey(name: 'scheduleStartDate') final int scheduleStartDate,
    @JsonKey(name: 'scheduleEndDate') final int scheduleEndDate,
    @JsonKey(name: 'scheduleOccurrenceCount') final int scheduleOccurrenceCount,
    @JsonKey(name: 'tagIds') final List<String> tagIds,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
  }) = _$TemplateOutImpl;

  factory _TemplateOut.fromJson(Map<String, dynamic> json) =
      _$TemplateOutImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'groupId')
  String get groupId;
  @override
  String get templateType;
  @override
  String get name;
  @override
  TransactionType get transactionType;
  @override
  @JsonKey(name: 'accountId')
  String? get accountId;
  @override
  @JsonKey(name: 'categoryId')
  String? get categoryId;
  @override
  String get amount;
  @override
  @JsonKey(name: 'relatedAccountId')
  String? get relatedAccountId;
  @override
  @JsonKey(name: 'relatedAccountAmount')
  String get relatedAccountAmount;
  @override
  String get comment;
  @override
  ScheduleType get scheduleType;
  @override
  int get scheduleInterval;
  @override
  @JsonKey(name: 'scheduleNextTime')
  String get scheduleNextTime;
  @override
  @JsonKey(name: 'lastPostedAt')
  String get lastPostedAt;
  @override
  @JsonKey(name: 'autoExecute')
  bool get autoExecute;
  @override
  @JsonKey(name: 'isActive')
  bool get isActive;
  @override
  @JsonKey(name: 'scheduleDaysOfWeek')
  String get scheduleDaysOfWeek;
  @override
  @JsonKey(name: 'scheduleDayOfMonth')
  int get scheduleDayOfMonth;
  @override
  @JsonKey(name: 'scheduleMonthAnchor')
  int get scheduleMonthAnchor;
  @override
  @JsonKey(name: 'scheduleDayAnchor')
  int get scheduleDayAnchor;
  @override
  @JsonKey(name: 'scheduleTimezone')
  String get scheduleTimezone;
  @override
  @JsonKey(name: 'scheduleStartDate')
  int get scheduleStartDate;
  @override
  @JsonKey(name: 'scheduleEndDate')
  int get scheduleEndDate;
  @override
  @JsonKey(name: 'scheduleOccurrenceCount')
  int get scheduleOccurrenceCount;
  @override
  @JsonKey(name: 'tagIds')
  List<String> get tagIds;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;

  /// Create a copy of TemplateOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TemplateOutImplCopyWith<_$TemplateOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TransactionSplitLine _$TransactionSplitLineFromJson(Map<String, dynamic> json) {
  return _TransactionSplitLine.fromJson(json);
}

/// @nodoc
mixin _$TransactionSplitLine {
  @JsonKey(name: 'categoryId')
  String? get categoryId => throw _privateConstructorUsedError;
  String get amount => throw _privateConstructorUsedError;

  /// Serializes this TransactionSplitLine to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TransactionSplitLine
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TransactionSplitLineCopyWith<TransactionSplitLine> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransactionSplitLineCopyWith<$Res> {
  factory $TransactionSplitLineCopyWith(
    TransactionSplitLine value,
    $Res Function(TransactionSplitLine) then,
  ) = _$TransactionSplitLineCopyWithImpl<$Res, TransactionSplitLine>;
  @useResult
  $Res call({@JsonKey(name: 'categoryId') String? categoryId, String amount});
}

/// @nodoc
class _$TransactionSplitLineCopyWithImpl<
  $Res,
  $Val extends TransactionSplitLine
>
    implements $TransactionSplitLineCopyWith<$Res> {
  _$TransactionSplitLineCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransactionSplitLine
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? categoryId = freezed, Object? amount = null}) {
    return _then(
      _value.copyWith(
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TransactionSplitLineImplCopyWith<$Res>
    implements $TransactionSplitLineCopyWith<$Res> {
  factory _$$TransactionSplitLineImplCopyWith(
    _$TransactionSplitLineImpl value,
    $Res Function(_$TransactionSplitLineImpl) then,
  ) = __$$TransactionSplitLineImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: 'categoryId') String? categoryId, String amount});
}

/// @nodoc
class __$$TransactionSplitLineImplCopyWithImpl<$Res>
    extends _$TransactionSplitLineCopyWithImpl<$Res, _$TransactionSplitLineImpl>
    implements _$$TransactionSplitLineImplCopyWith<$Res> {
  __$$TransactionSplitLineImplCopyWithImpl(
    _$TransactionSplitLineImpl _value,
    $Res Function(_$TransactionSplitLineImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransactionSplitLine
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? categoryId = freezed, Object? amount = null}) {
    return _then(
      _$TransactionSplitLineImpl(
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TransactionSplitLineImpl implements _TransactionSplitLine {
  const _$TransactionSplitLineImpl({
    @JsonKey(name: 'categoryId') this.categoryId,
    this.amount = '0',
  });

  factory _$TransactionSplitLineImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransactionSplitLineImplFromJson(json);

  @override
  @JsonKey(name: 'categoryId')
  final String? categoryId;
  @override
  @JsonKey()
  final String amount;

  @override
  String toString() {
    return 'TransactionSplitLine(categoryId: $categoryId, amount: $amount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransactionSplitLineImpl &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, categoryId, amount);

  /// Create a copy of TransactionSplitLine
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransactionSplitLineImplCopyWith<_$TransactionSplitLineImpl>
  get copyWith =>
      __$$TransactionSplitLineImplCopyWithImpl<_$TransactionSplitLineImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TransactionSplitLineImplToJson(this);
  }
}

abstract class _TransactionSplitLine implements TransactionSplitLine {
  const factory _TransactionSplitLine({
    @JsonKey(name: 'categoryId') final String? categoryId,
    final String amount,
  }) = _$TransactionSplitLineImpl;

  factory _TransactionSplitLine.fromJson(Map<String, dynamic> json) =
      _$TransactionSplitLineImpl.fromJson;

  @override
  @JsonKey(name: 'categoryId')
  String? get categoryId;
  @override
  String get amount;

  /// Create a copy of TransactionSplitLine
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransactionSplitLineImplCopyWith<_$TransactionSplitLineImpl>
  get copyWith => throw _privateConstructorUsedError;
}

TransactionCreate _$TransactionCreateFromJson(Map<String, dynamic> json) {
  return _TransactionCreate.fromJson(json);
}

/// @nodoc
mixin _$TransactionCreate {
  TransactionType get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'accountId')
  String get accountId => throw _privateConstructorUsedError;
  @JsonKey(name: 'destAccountId')
  String? get destAccountId => throw _privateConstructorUsedError;
  @JsonKey(name: 'categoryId')
  String? get categoryId => throw _privateConstructorUsedError;
  String get amount => throw _privateConstructorUsedError;
  @JsonKey(name: 'destAmount')
  String get destAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'transactionTime')
  String get transactionTime => throw _privateConstructorUsedError;
  @JsonKey(name: 'timezoneUtcOffset')
  int get timezoneUtcOffset => throw _privateConstructorUsedError;
  String get comment => throw _privateConstructorUsedError;
  @JsonKey(name: 'hideAmount')
  bool get hideAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduledCreated')
  bool get scheduledCreated => throw _privateConstructorUsedError;
  @JsonKey(name: 'geoLongitude')
  double? get geoLongitude => throw _privateConstructorUsedError;
  @JsonKey(name: 'geoLatitude')
  double? get geoLatitude => throw _privateConstructorUsedError;
  @JsonKey(name: 'locationName')
  String? get locationName => throw _privateConstructorUsedError;
  String get merchant => throw _privateConstructorUsedError;
  TransactionStatus? get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'referenceId')
  String? get referenceId => throw _privateConstructorUsedError;
  @JsonKey(name: 'batchId')
  String? get batchId => throw _privateConstructorUsedError;

  /// Serializes this TransactionCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TransactionCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TransactionCreateCopyWith<TransactionCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransactionCreateCopyWith<$Res> {
  factory $TransactionCreateCopyWith(
    TransactionCreate value,
    $Res Function(TransactionCreate) then,
  ) = _$TransactionCreateCopyWithImpl<$Res, TransactionCreate>;
  @useResult
  $Res call({
    TransactionType type,
    @JsonKey(name: 'accountId') String accountId,
    @JsonKey(name: 'destAccountId') String? destAccountId,
    @JsonKey(name: 'categoryId') String? categoryId,
    String amount,
    @JsonKey(name: 'destAmount') String destAmount,
    @JsonKey(name: 'transactionTime') String transactionTime,
    @JsonKey(name: 'timezoneUtcOffset') int timezoneUtcOffset,
    String comment,
    @JsonKey(name: 'hideAmount') bool hideAmount,
    @JsonKey(name: 'scheduledCreated') bool scheduledCreated,
    @JsonKey(name: 'geoLongitude') double? geoLongitude,
    @JsonKey(name: 'geoLatitude') double? geoLatitude,
    @JsonKey(name: 'locationName') String? locationName,
    String merchant,
    TransactionStatus? status,
    @JsonKey(name: 'referenceId') String? referenceId,
    @JsonKey(name: 'batchId') String? batchId,
  });
}

/// @nodoc
class _$TransactionCreateCopyWithImpl<$Res, $Val extends TransactionCreate>
    implements $TransactionCreateCopyWith<$Res> {
  _$TransactionCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransactionCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? accountId = null,
    Object? destAccountId = freezed,
    Object? categoryId = freezed,
    Object? amount = null,
    Object? destAmount = null,
    Object? transactionTime = null,
    Object? timezoneUtcOffset = null,
    Object? comment = null,
    Object? hideAmount = null,
    Object? scheduledCreated = null,
    Object? geoLongitude = freezed,
    Object? geoLatitude = freezed,
    Object? locationName = freezed,
    Object? merchant = null,
    Object? status = freezed,
    Object? referenceId = freezed,
    Object? batchId = freezed,
  }) {
    return _then(
      _value.copyWith(
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as TransactionType,
            accountId: null == accountId
                ? _value.accountId
                : accountId // ignore: cast_nullable_to_non_nullable
                      as String,
            destAccountId: freezed == destAccountId
                ? _value.destAccountId
                : destAccountId // ignore: cast_nullable_to_non_nullable
                      as String?,
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as String,
            destAmount: null == destAmount
                ? _value.destAmount
                : destAmount // ignore: cast_nullable_to_non_nullable
                      as String,
            transactionTime: null == transactionTime
                ? _value.transactionTime
                : transactionTime // ignore: cast_nullable_to_non_nullable
                      as String,
            timezoneUtcOffset: null == timezoneUtcOffset
                ? _value.timezoneUtcOffset
                : timezoneUtcOffset // ignore: cast_nullable_to_non_nullable
                      as int,
            comment: null == comment
                ? _value.comment
                : comment // ignore: cast_nullable_to_non_nullable
                      as String,
            hideAmount: null == hideAmount
                ? _value.hideAmount
                : hideAmount // ignore: cast_nullable_to_non_nullable
                      as bool,
            scheduledCreated: null == scheduledCreated
                ? _value.scheduledCreated
                : scheduledCreated // ignore: cast_nullable_to_non_nullable
                      as bool,
            geoLongitude: freezed == geoLongitude
                ? _value.geoLongitude
                : geoLongitude // ignore: cast_nullable_to_non_nullable
                      as double?,
            geoLatitude: freezed == geoLatitude
                ? _value.geoLatitude
                : geoLatitude // ignore: cast_nullable_to_non_nullable
                      as double?,
            locationName: freezed == locationName
                ? _value.locationName
                : locationName // ignore: cast_nullable_to_non_nullable
                      as String?,
            merchant: null == merchant
                ? _value.merchant
                : merchant // ignore: cast_nullable_to_non_nullable
                      as String,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as TransactionStatus?,
            referenceId: freezed == referenceId
                ? _value.referenceId
                : referenceId // ignore: cast_nullable_to_non_nullable
                      as String?,
            batchId: freezed == batchId
                ? _value.batchId
                : batchId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TransactionCreateImplCopyWith<$Res>
    implements $TransactionCreateCopyWith<$Res> {
  factory _$$TransactionCreateImplCopyWith(
    _$TransactionCreateImpl value,
    $Res Function(_$TransactionCreateImpl) then,
  ) = __$$TransactionCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    TransactionType type,
    @JsonKey(name: 'accountId') String accountId,
    @JsonKey(name: 'destAccountId') String? destAccountId,
    @JsonKey(name: 'categoryId') String? categoryId,
    String amount,
    @JsonKey(name: 'destAmount') String destAmount,
    @JsonKey(name: 'transactionTime') String transactionTime,
    @JsonKey(name: 'timezoneUtcOffset') int timezoneUtcOffset,
    String comment,
    @JsonKey(name: 'hideAmount') bool hideAmount,
    @JsonKey(name: 'scheduledCreated') bool scheduledCreated,
    @JsonKey(name: 'geoLongitude') double? geoLongitude,
    @JsonKey(name: 'geoLatitude') double? geoLatitude,
    @JsonKey(name: 'locationName') String? locationName,
    String merchant,
    TransactionStatus? status,
    @JsonKey(name: 'referenceId') String? referenceId,
    @JsonKey(name: 'batchId') String? batchId,
  });
}

/// @nodoc
class __$$TransactionCreateImplCopyWithImpl<$Res>
    extends _$TransactionCreateCopyWithImpl<$Res, _$TransactionCreateImpl>
    implements _$$TransactionCreateImplCopyWith<$Res> {
  __$$TransactionCreateImplCopyWithImpl(
    _$TransactionCreateImpl _value,
    $Res Function(_$TransactionCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransactionCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? accountId = null,
    Object? destAccountId = freezed,
    Object? categoryId = freezed,
    Object? amount = null,
    Object? destAmount = null,
    Object? transactionTime = null,
    Object? timezoneUtcOffset = null,
    Object? comment = null,
    Object? hideAmount = null,
    Object? scheduledCreated = null,
    Object? geoLongitude = freezed,
    Object? geoLatitude = freezed,
    Object? locationName = freezed,
    Object? merchant = null,
    Object? status = freezed,
    Object? referenceId = freezed,
    Object? batchId = freezed,
  }) {
    return _then(
      _$TransactionCreateImpl(
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as TransactionType,
        accountId: null == accountId
            ? _value.accountId
            : accountId // ignore: cast_nullable_to_non_nullable
                  as String,
        destAccountId: freezed == destAccountId
            ? _value.destAccountId
            : destAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as String,
        destAmount: null == destAmount
            ? _value.destAmount
            : destAmount // ignore: cast_nullable_to_non_nullable
                  as String,
        transactionTime: null == transactionTime
            ? _value.transactionTime
            : transactionTime // ignore: cast_nullable_to_non_nullable
                  as String,
        timezoneUtcOffset: null == timezoneUtcOffset
            ? _value.timezoneUtcOffset
            : timezoneUtcOffset // ignore: cast_nullable_to_non_nullable
                  as int,
        comment: null == comment
            ? _value.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String,
        hideAmount: null == hideAmount
            ? _value.hideAmount
            : hideAmount // ignore: cast_nullable_to_non_nullable
                  as bool,
        scheduledCreated: null == scheduledCreated
            ? _value.scheduledCreated
            : scheduledCreated // ignore: cast_nullable_to_non_nullable
                  as bool,
        geoLongitude: freezed == geoLongitude
            ? _value.geoLongitude
            : geoLongitude // ignore: cast_nullable_to_non_nullable
                  as double?,
        geoLatitude: freezed == geoLatitude
            ? _value.geoLatitude
            : geoLatitude // ignore: cast_nullable_to_non_nullable
                  as double?,
        locationName: freezed == locationName
            ? _value.locationName
            : locationName // ignore: cast_nullable_to_non_nullable
                  as String?,
        merchant: null == merchant
            ? _value.merchant
            : merchant // ignore: cast_nullable_to_non_nullable
                  as String,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as TransactionStatus?,
        referenceId: freezed == referenceId
            ? _value.referenceId
            : referenceId // ignore: cast_nullable_to_non_nullable
                  as String?,
        batchId: freezed == batchId
            ? _value.batchId
            : batchId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TransactionCreateImpl implements _TransactionCreate {
  const _$TransactionCreateImpl({
    required this.type,
    @JsonKey(name: 'accountId') required this.accountId,
    @JsonKey(name: 'destAccountId') this.destAccountId,
    @JsonKey(name: 'categoryId') this.categoryId,
    required this.amount,
    @JsonKey(name: 'destAmount') this.destAmount = '0',
    @JsonKey(name: 'transactionTime') this.transactionTime = '0',
    @JsonKey(name: 'timezoneUtcOffset') this.timezoneUtcOffset = 0,
    this.comment = '',
    @JsonKey(name: 'hideAmount') this.hideAmount = false,
    @JsonKey(name: 'scheduledCreated') this.scheduledCreated = false,
    @JsonKey(name: 'geoLongitude') this.geoLongitude,
    @JsonKey(name: 'geoLatitude') this.geoLatitude,
    @JsonKey(name: 'locationName') this.locationName,
    this.merchant = '',
    this.status,
    @JsonKey(name: 'referenceId') this.referenceId,
    @JsonKey(name: 'batchId') this.batchId,
  });

  factory _$TransactionCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransactionCreateImplFromJson(json);

  @override
  final TransactionType type;
  @override
  @JsonKey(name: 'accountId')
  final String accountId;
  @override
  @JsonKey(name: 'destAccountId')
  final String? destAccountId;
  @override
  @JsonKey(name: 'categoryId')
  final String? categoryId;
  @override
  final String amount;
  @override
  @JsonKey(name: 'destAmount')
  final String destAmount;
  @override
  @JsonKey(name: 'transactionTime')
  final String transactionTime;
  @override
  @JsonKey(name: 'timezoneUtcOffset')
  final int timezoneUtcOffset;
  @override
  @JsonKey()
  final String comment;
  @override
  @JsonKey(name: 'hideAmount')
  final bool hideAmount;
  @override
  @JsonKey(name: 'scheduledCreated')
  final bool scheduledCreated;
  @override
  @JsonKey(name: 'geoLongitude')
  final double? geoLongitude;
  @override
  @JsonKey(name: 'geoLatitude')
  final double? geoLatitude;
  @override
  @JsonKey(name: 'locationName')
  final String? locationName;
  @override
  @JsonKey()
  final String merchant;
  @override
  final TransactionStatus? status;
  @override
  @JsonKey(name: 'referenceId')
  final String? referenceId;
  @override
  @JsonKey(name: 'batchId')
  final String? batchId;

  @override
  String toString() {
    return 'TransactionCreate(type: $type, accountId: $accountId, destAccountId: $destAccountId, categoryId: $categoryId, amount: $amount, destAmount: $destAmount, transactionTime: $transactionTime, timezoneUtcOffset: $timezoneUtcOffset, comment: $comment, hideAmount: $hideAmount, scheduledCreated: $scheduledCreated, geoLongitude: $geoLongitude, geoLatitude: $geoLatitude, locationName: $locationName, merchant: $merchant, status: $status, referenceId: $referenceId, batchId: $batchId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransactionCreateImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.destAccountId, destAccountId) ||
                other.destAccountId == destAccountId) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.destAmount, destAmount) ||
                other.destAmount == destAmount) &&
            (identical(other.transactionTime, transactionTime) ||
                other.transactionTime == transactionTime) &&
            (identical(other.timezoneUtcOffset, timezoneUtcOffset) ||
                other.timezoneUtcOffset == timezoneUtcOffset) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.hideAmount, hideAmount) ||
                other.hideAmount == hideAmount) &&
            (identical(other.scheduledCreated, scheduledCreated) ||
                other.scheduledCreated == scheduledCreated) &&
            (identical(other.geoLongitude, geoLongitude) ||
                other.geoLongitude == geoLongitude) &&
            (identical(other.geoLatitude, geoLatitude) ||
                other.geoLatitude == geoLatitude) &&
            (identical(other.locationName, locationName) ||
                other.locationName == locationName) &&
            (identical(other.merchant, merchant) ||
                other.merchant == merchant) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.referenceId, referenceId) ||
                other.referenceId == referenceId) &&
            (identical(other.batchId, batchId) || other.batchId == batchId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    type,
    accountId,
    destAccountId,
    categoryId,
    amount,
    destAmount,
    transactionTime,
    timezoneUtcOffset,
    comment,
    hideAmount,
    scheduledCreated,
    geoLongitude,
    geoLatitude,
    locationName,
    merchant,
    status,
    referenceId,
    batchId,
  );

  /// Create a copy of TransactionCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransactionCreateImplCopyWith<_$TransactionCreateImpl> get copyWith =>
      __$$TransactionCreateImplCopyWithImpl<_$TransactionCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TransactionCreateImplToJson(this);
  }
}

abstract class _TransactionCreate implements TransactionCreate {
  const factory _TransactionCreate({
    required final TransactionType type,
    @JsonKey(name: 'accountId') required final String accountId,
    @JsonKey(name: 'destAccountId') final String? destAccountId,
    @JsonKey(name: 'categoryId') final String? categoryId,
    required final String amount,
    @JsonKey(name: 'destAmount') final String destAmount,
    @JsonKey(name: 'transactionTime') final String transactionTime,
    @JsonKey(name: 'timezoneUtcOffset') final int timezoneUtcOffset,
    final String comment,
    @JsonKey(name: 'hideAmount') final bool hideAmount,
    @JsonKey(name: 'scheduledCreated') final bool scheduledCreated,
    @JsonKey(name: 'geoLongitude') final double? geoLongitude,
    @JsonKey(name: 'geoLatitude') final double? geoLatitude,
    @JsonKey(name: 'locationName') final String? locationName,
    final String merchant,
    final TransactionStatus? status,
    @JsonKey(name: 'referenceId') final String? referenceId,
    @JsonKey(name: 'batchId') final String? batchId,
  }) = _$TransactionCreateImpl;

  factory _TransactionCreate.fromJson(Map<String, dynamic> json) =
      _$TransactionCreateImpl.fromJson;

  @override
  TransactionType get type;
  @override
  @JsonKey(name: 'accountId')
  String get accountId;
  @override
  @JsonKey(name: 'destAccountId')
  String? get destAccountId;
  @override
  @JsonKey(name: 'categoryId')
  String? get categoryId;
  @override
  String get amount;
  @override
  @JsonKey(name: 'destAmount')
  String get destAmount;
  @override
  @JsonKey(name: 'transactionTime')
  String get transactionTime;
  @override
  @JsonKey(name: 'timezoneUtcOffset')
  int get timezoneUtcOffset;
  @override
  String get comment;
  @override
  @JsonKey(name: 'hideAmount')
  bool get hideAmount;
  @override
  @JsonKey(name: 'scheduledCreated')
  bool get scheduledCreated;
  @override
  @JsonKey(name: 'geoLongitude')
  double? get geoLongitude;
  @override
  @JsonKey(name: 'geoLatitude')
  double? get geoLatitude;
  @override
  @JsonKey(name: 'locationName')
  String? get locationName;
  @override
  String get merchant;
  @override
  TransactionStatus? get status;
  @override
  @JsonKey(name: 'referenceId')
  String? get referenceId;
  @override
  @JsonKey(name: 'batchId')
  String? get batchId;

  /// Create a copy of TransactionCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransactionCreateImplCopyWith<_$TransactionCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TransactionCreateWithSplits _$TransactionCreateWithSplitsFromJson(
  Map<String, dynamic> json,
) {
  return _TransactionCreateWithSplits.fromJson(json);
}

/// @nodoc
mixin _$TransactionCreateWithSplits {
  TransactionType get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'accountId')
  String get accountId => throw _privateConstructorUsedError;
  @JsonKey(name: 'destAccountId')
  String? get destAccountId => throw _privateConstructorUsedError;
  @JsonKey(name: 'categoryId')
  String? get categoryId => throw _privateConstructorUsedError;
  String get amount => throw _privateConstructorUsedError;
  @JsonKey(name: 'destAmount')
  String get destAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'transactionTime')
  String get transactionTime => throw _privateConstructorUsedError;
  @JsonKey(name: 'timezoneUtcOffset')
  int get timezoneUtcOffset => throw _privateConstructorUsedError;
  String get comment => throw _privateConstructorUsedError;
  @JsonKey(name: 'hideAmount')
  bool get hideAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduledCreated')
  bool get scheduledCreated => throw _privateConstructorUsedError;
  @JsonKey(name: 'geoLongitude')
  double? get geoLongitude => throw _privateConstructorUsedError;
  @JsonKey(name: 'geoLatitude')
  double? get geoLatitude => throw _privateConstructorUsedError;
  @JsonKey(name: 'locationName')
  String? get locationName => throw _privateConstructorUsedError;
  String get merchant => throw _privateConstructorUsedError;
  TransactionStatus? get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'referenceId')
  String? get referenceId => throw _privateConstructorUsedError;
  @JsonKey(name: 'batchId')
  String? get batchId => throw _privateConstructorUsedError;
  List<TransactionSplitLine> get splits => throw _privateConstructorUsedError;

  /// Serializes this TransactionCreateWithSplits to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TransactionCreateWithSplits
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TransactionCreateWithSplitsCopyWith<TransactionCreateWithSplits>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransactionCreateWithSplitsCopyWith<$Res> {
  factory $TransactionCreateWithSplitsCopyWith(
    TransactionCreateWithSplits value,
    $Res Function(TransactionCreateWithSplits) then,
  ) =
      _$TransactionCreateWithSplitsCopyWithImpl<
        $Res,
        TransactionCreateWithSplits
      >;
  @useResult
  $Res call({
    TransactionType type,
    @JsonKey(name: 'accountId') String accountId,
    @JsonKey(name: 'destAccountId') String? destAccountId,
    @JsonKey(name: 'categoryId') String? categoryId,
    String amount,
    @JsonKey(name: 'destAmount') String destAmount,
    @JsonKey(name: 'transactionTime') String transactionTime,
    @JsonKey(name: 'timezoneUtcOffset') int timezoneUtcOffset,
    String comment,
    @JsonKey(name: 'hideAmount') bool hideAmount,
    @JsonKey(name: 'scheduledCreated') bool scheduledCreated,
    @JsonKey(name: 'geoLongitude') double? geoLongitude,
    @JsonKey(name: 'geoLatitude') double? geoLatitude,
    @JsonKey(name: 'locationName') String? locationName,
    String merchant,
    TransactionStatus? status,
    @JsonKey(name: 'referenceId') String? referenceId,
    @JsonKey(name: 'batchId') String? batchId,
    List<TransactionSplitLine> splits,
  });
}

/// @nodoc
class _$TransactionCreateWithSplitsCopyWithImpl<
  $Res,
  $Val extends TransactionCreateWithSplits
>
    implements $TransactionCreateWithSplitsCopyWith<$Res> {
  _$TransactionCreateWithSplitsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransactionCreateWithSplits
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? accountId = null,
    Object? destAccountId = freezed,
    Object? categoryId = freezed,
    Object? amount = null,
    Object? destAmount = null,
    Object? transactionTime = null,
    Object? timezoneUtcOffset = null,
    Object? comment = null,
    Object? hideAmount = null,
    Object? scheduledCreated = null,
    Object? geoLongitude = freezed,
    Object? geoLatitude = freezed,
    Object? locationName = freezed,
    Object? merchant = null,
    Object? status = freezed,
    Object? referenceId = freezed,
    Object? batchId = freezed,
    Object? splits = null,
  }) {
    return _then(
      _value.copyWith(
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as TransactionType,
            accountId: null == accountId
                ? _value.accountId
                : accountId // ignore: cast_nullable_to_non_nullable
                      as String,
            destAccountId: freezed == destAccountId
                ? _value.destAccountId
                : destAccountId // ignore: cast_nullable_to_non_nullable
                      as String?,
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as String,
            destAmount: null == destAmount
                ? _value.destAmount
                : destAmount // ignore: cast_nullable_to_non_nullable
                      as String,
            transactionTime: null == transactionTime
                ? _value.transactionTime
                : transactionTime // ignore: cast_nullable_to_non_nullable
                      as String,
            timezoneUtcOffset: null == timezoneUtcOffset
                ? _value.timezoneUtcOffset
                : timezoneUtcOffset // ignore: cast_nullable_to_non_nullable
                      as int,
            comment: null == comment
                ? _value.comment
                : comment // ignore: cast_nullable_to_non_nullable
                      as String,
            hideAmount: null == hideAmount
                ? _value.hideAmount
                : hideAmount // ignore: cast_nullable_to_non_nullable
                      as bool,
            scheduledCreated: null == scheduledCreated
                ? _value.scheduledCreated
                : scheduledCreated // ignore: cast_nullable_to_non_nullable
                      as bool,
            geoLongitude: freezed == geoLongitude
                ? _value.geoLongitude
                : geoLongitude // ignore: cast_nullable_to_non_nullable
                      as double?,
            geoLatitude: freezed == geoLatitude
                ? _value.geoLatitude
                : geoLatitude // ignore: cast_nullable_to_non_nullable
                      as double?,
            locationName: freezed == locationName
                ? _value.locationName
                : locationName // ignore: cast_nullable_to_non_nullable
                      as String?,
            merchant: null == merchant
                ? _value.merchant
                : merchant // ignore: cast_nullable_to_non_nullable
                      as String,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as TransactionStatus?,
            referenceId: freezed == referenceId
                ? _value.referenceId
                : referenceId // ignore: cast_nullable_to_non_nullable
                      as String?,
            batchId: freezed == batchId
                ? _value.batchId
                : batchId // ignore: cast_nullable_to_non_nullable
                      as String?,
            splits: null == splits
                ? _value.splits
                : splits // ignore: cast_nullable_to_non_nullable
                      as List<TransactionSplitLine>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TransactionCreateWithSplitsImplCopyWith<$Res>
    implements $TransactionCreateWithSplitsCopyWith<$Res> {
  factory _$$TransactionCreateWithSplitsImplCopyWith(
    _$TransactionCreateWithSplitsImpl value,
    $Res Function(_$TransactionCreateWithSplitsImpl) then,
  ) = __$$TransactionCreateWithSplitsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    TransactionType type,
    @JsonKey(name: 'accountId') String accountId,
    @JsonKey(name: 'destAccountId') String? destAccountId,
    @JsonKey(name: 'categoryId') String? categoryId,
    String amount,
    @JsonKey(name: 'destAmount') String destAmount,
    @JsonKey(name: 'transactionTime') String transactionTime,
    @JsonKey(name: 'timezoneUtcOffset') int timezoneUtcOffset,
    String comment,
    @JsonKey(name: 'hideAmount') bool hideAmount,
    @JsonKey(name: 'scheduledCreated') bool scheduledCreated,
    @JsonKey(name: 'geoLongitude') double? geoLongitude,
    @JsonKey(name: 'geoLatitude') double? geoLatitude,
    @JsonKey(name: 'locationName') String? locationName,
    String merchant,
    TransactionStatus? status,
    @JsonKey(name: 'referenceId') String? referenceId,
    @JsonKey(name: 'batchId') String? batchId,
    List<TransactionSplitLine> splits,
  });
}

/// @nodoc
class __$$TransactionCreateWithSplitsImplCopyWithImpl<$Res>
    extends
        _$TransactionCreateWithSplitsCopyWithImpl<
          $Res,
          _$TransactionCreateWithSplitsImpl
        >
    implements _$$TransactionCreateWithSplitsImplCopyWith<$Res> {
  __$$TransactionCreateWithSplitsImplCopyWithImpl(
    _$TransactionCreateWithSplitsImpl _value,
    $Res Function(_$TransactionCreateWithSplitsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransactionCreateWithSplits
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? accountId = null,
    Object? destAccountId = freezed,
    Object? categoryId = freezed,
    Object? amount = null,
    Object? destAmount = null,
    Object? transactionTime = null,
    Object? timezoneUtcOffset = null,
    Object? comment = null,
    Object? hideAmount = null,
    Object? scheduledCreated = null,
    Object? geoLongitude = freezed,
    Object? geoLatitude = freezed,
    Object? locationName = freezed,
    Object? merchant = null,
    Object? status = freezed,
    Object? referenceId = freezed,
    Object? batchId = freezed,
    Object? splits = null,
  }) {
    return _then(
      _$TransactionCreateWithSplitsImpl(
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as TransactionType,
        accountId: null == accountId
            ? _value.accountId
            : accountId // ignore: cast_nullable_to_non_nullable
                  as String,
        destAccountId: freezed == destAccountId
            ? _value.destAccountId
            : destAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as String,
        destAmount: null == destAmount
            ? _value.destAmount
            : destAmount // ignore: cast_nullable_to_non_nullable
                  as String,
        transactionTime: null == transactionTime
            ? _value.transactionTime
            : transactionTime // ignore: cast_nullable_to_non_nullable
                  as String,
        timezoneUtcOffset: null == timezoneUtcOffset
            ? _value.timezoneUtcOffset
            : timezoneUtcOffset // ignore: cast_nullable_to_non_nullable
                  as int,
        comment: null == comment
            ? _value.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String,
        hideAmount: null == hideAmount
            ? _value.hideAmount
            : hideAmount // ignore: cast_nullable_to_non_nullable
                  as bool,
        scheduledCreated: null == scheduledCreated
            ? _value.scheduledCreated
            : scheduledCreated // ignore: cast_nullable_to_non_nullable
                  as bool,
        geoLongitude: freezed == geoLongitude
            ? _value.geoLongitude
            : geoLongitude // ignore: cast_nullable_to_non_nullable
                  as double?,
        geoLatitude: freezed == geoLatitude
            ? _value.geoLatitude
            : geoLatitude // ignore: cast_nullable_to_non_nullable
                  as double?,
        locationName: freezed == locationName
            ? _value.locationName
            : locationName // ignore: cast_nullable_to_non_nullable
                  as String?,
        merchant: null == merchant
            ? _value.merchant
            : merchant // ignore: cast_nullable_to_non_nullable
                  as String,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as TransactionStatus?,
        referenceId: freezed == referenceId
            ? _value.referenceId
            : referenceId // ignore: cast_nullable_to_non_nullable
                  as String?,
        batchId: freezed == batchId
            ? _value.batchId
            : batchId // ignore: cast_nullable_to_non_nullable
                  as String?,
        splits: null == splits
            ? _value._splits
            : splits // ignore: cast_nullable_to_non_nullable
                  as List<TransactionSplitLine>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TransactionCreateWithSplitsImpl
    implements _TransactionCreateWithSplits {
  const _$TransactionCreateWithSplitsImpl({
    required this.type,
    @JsonKey(name: 'accountId') required this.accountId,
    @JsonKey(name: 'destAccountId') this.destAccountId,
    @JsonKey(name: 'categoryId') this.categoryId,
    required this.amount,
    @JsonKey(name: 'destAmount') this.destAmount = '0',
    @JsonKey(name: 'transactionTime') this.transactionTime = '0',
    @JsonKey(name: 'timezoneUtcOffset') this.timezoneUtcOffset = 0,
    this.comment = '',
    @JsonKey(name: 'hideAmount') this.hideAmount = false,
    @JsonKey(name: 'scheduledCreated') this.scheduledCreated = false,
    @JsonKey(name: 'geoLongitude') this.geoLongitude,
    @JsonKey(name: 'geoLatitude') this.geoLatitude,
    @JsonKey(name: 'locationName') this.locationName,
    this.merchant = '',
    this.status,
    @JsonKey(name: 'referenceId') this.referenceId,
    @JsonKey(name: 'batchId') this.batchId,
    final List<TransactionSplitLine> splits = const <TransactionSplitLine>[],
  }) : _splits = splits;

  factory _$TransactionCreateWithSplitsImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$TransactionCreateWithSplitsImplFromJson(json);

  @override
  final TransactionType type;
  @override
  @JsonKey(name: 'accountId')
  final String accountId;
  @override
  @JsonKey(name: 'destAccountId')
  final String? destAccountId;
  @override
  @JsonKey(name: 'categoryId')
  final String? categoryId;
  @override
  final String amount;
  @override
  @JsonKey(name: 'destAmount')
  final String destAmount;
  @override
  @JsonKey(name: 'transactionTime')
  final String transactionTime;
  @override
  @JsonKey(name: 'timezoneUtcOffset')
  final int timezoneUtcOffset;
  @override
  @JsonKey()
  final String comment;
  @override
  @JsonKey(name: 'hideAmount')
  final bool hideAmount;
  @override
  @JsonKey(name: 'scheduledCreated')
  final bool scheduledCreated;
  @override
  @JsonKey(name: 'geoLongitude')
  final double? geoLongitude;
  @override
  @JsonKey(name: 'geoLatitude')
  final double? geoLatitude;
  @override
  @JsonKey(name: 'locationName')
  final String? locationName;
  @override
  @JsonKey()
  final String merchant;
  @override
  final TransactionStatus? status;
  @override
  @JsonKey(name: 'referenceId')
  final String? referenceId;
  @override
  @JsonKey(name: 'batchId')
  final String? batchId;
  final List<TransactionSplitLine> _splits;
  @override
  @JsonKey()
  List<TransactionSplitLine> get splits {
    if (_splits is EqualUnmodifiableListView) return _splits;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_splits);
  }

  @override
  String toString() {
    return 'TransactionCreateWithSplits(type: $type, accountId: $accountId, destAccountId: $destAccountId, categoryId: $categoryId, amount: $amount, destAmount: $destAmount, transactionTime: $transactionTime, timezoneUtcOffset: $timezoneUtcOffset, comment: $comment, hideAmount: $hideAmount, scheduledCreated: $scheduledCreated, geoLongitude: $geoLongitude, geoLatitude: $geoLatitude, locationName: $locationName, merchant: $merchant, status: $status, referenceId: $referenceId, batchId: $batchId, splits: $splits)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransactionCreateWithSplitsImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.destAccountId, destAccountId) ||
                other.destAccountId == destAccountId) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.destAmount, destAmount) ||
                other.destAmount == destAmount) &&
            (identical(other.transactionTime, transactionTime) ||
                other.transactionTime == transactionTime) &&
            (identical(other.timezoneUtcOffset, timezoneUtcOffset) ||
                other.timezoneUtcOffset == timezoneUtcOffset) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.hideAmount, hideAmount) ||
                other.hideAmount == hideAmount) &&
            (identical(other.scheduledCreated, scheduledCreated) ||
                other.scheduledCreated == scheduledCreated) &&
            (identical(other.geoLongitude, geoLongitude) ||
                other.geoLongitude == geoLongitude) &&
            (identical(other.geoLatitude, geoLatitude) ||
                other.geoLatitude == geoLatitude) &&
            (identical(other.locationName, locationName) ||
                other.locationName == locationName) &&
            (identical(other.merchant, merchant) ||
                other.merchant == merchant) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.referenceId, referenceId) ||
                other.referenceId == referenceId) &&
            (identical(other.batchId, batchId) || other.batchId == batchId) &&
            const DeepCollectionEquality().equals(other._splits, _splits));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    type,
    accountId,
    destAccountId,
    categoryId,
    amount,
    destAmount,
    transactionTime,
    timezoneUtcOffset,
    comment,
    hideAmount,
    scheduledCreated,
    geoLongitude,
    geoLatitude,
    locationName,
    merchant,
    status,
    referenceId,
    batchId,
    const DeepCollectionEquality().hash(_splits),
  ]);

  /// Create a copy of TransactionCreateWithSplits
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransactionCreateWithSplitsImplCopyWith<_$TransactionCreateWithSplitsImpl>
  get copyWith =>
      __$$TransactionCreateWithSplitsImplCopyWithImpl<
        _$TransactionCreateWithSplitsImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TransactionCreateWithSplitsImplToJson(this);
  }
}

abstract class _TransactionCreateWithSplits
    implements TransactionCreateWithSplits {
  const factory _TransactionCreateWithSplits({
    required final TransactionType type,
    @JsonKey(name: 'accountId') required final String accountId,
    @JsonKey(name: 'destAccountId') final String? destAccountId,
    @JsonKey(name: 'categoryId') final String? categoryId,
    required final String amount,
    @JsonKey(name: 'destAmount') final String destAmount,
    @JsonKey(name: 'transactionTime') final String transactionTime,
    @JsonKey(name: 'timezoneUtcOffset') final int timezoneUtcOffset,
    final String comment,
    @JsonKey(name: 'hideAmount') final bool hideAmount,
    @JsonKey(name: 'scheduledCreated') final bool scheduledCreated,
    @JsonKey(name: 'geoLongitude') final double? geoLongitude,
    @JsonKey(name: 'geoLatitude') final double? geoLatitude,
    @JsonKey(name: 'locationName') final String? locationName,
    final String merchant,
    final TransactionStatus? status,
    @JsonKey(name: 'referenceId') final String? referenceId,
    @JsonKey(name: 'batchId') final String? batchId,
    final List<TransactionSplitLine> splits,
  }) = _$TransactionCreateWithSplitsImpl;

  factory _TransactionCreateWithSplits.fromJson(Map<String, dynamic> json) =
      _$TransactionCreateWithSplitsImpl.fromJson;

  @override
  TransactionType get type;
  @override
  @JsonKey(name: 'accountId')
  String get accountId;
  @override
  @JsonKey(name: 'destAccountId')
  String? get destAccountId;
  @override
  @JsonKey(name: 'categoryId')
  String? get categoryId;
  @override
  String get amount;
  @override
  @JsonKey(name: 'destAmount')
  String get destAmount;
  @override
  @JsonKey(name: 'transactionTime')
  String get transactionTime;
  @override
  @JsonKey(name: 'timezoneUtcOffset')
  int get timezoneUtcOffset;
  @override
  String get comment;
  @override
  @JsonKey(name: 'hideAmount')
  bool get hideAmount;
  @override
  @JsonKey(name: 'scheduledCreated')
  bool get scheduledCreated;
  @override
  @JsonKey(name: 'geoLongitude')
  double? get geoLongitude;
  @override
  @JsonKey(name: 'geoLatitude')
  double? get geoLatitude;
  @override
  @JsonKey(name: 'locationName')
  String? get locationName;
  @override
  String get merchant;
  @override
  TransactionStatus? get status;
  @override
  @JsonKey(name: 'referenceId')
  String? get referenceId;
  @override
  @JsonKey(name: 'batchId')
  String? get batchId;
  @override
  List<TransactionSplitLine> get splits;

  /// Create a copy of TransactionCreateWithSplits
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransactionCreateWithSplitsImplCopyWith<_$TransactionCreateWithSplitsImpl>
  get copyWith => throw _privateConstructorUsedError;
}

TransactionUpdate _$TransactionUpdateFromJson(Map<String, dynamic> json) {
  return _TransactionUpdate.fromJson(json);
}

/// @nodoc
mixin _$TransactionUpdate {
  @JsonKey(name: 'accountId')
  String? get accountId => throw _privateConstructorUsedError;
  @JsonKey(name: 'destAccountId')
  String? get destAccountId => throw _privateConstructorUsedError;
  @JsonKey(name: 'categoryId')
  String? get categoryId => throw _privateConstructorUsedError;
  String? get amount => throw _privateConstructorUsedError;
  @JsonKey(name: 'destAmount')
  String? get destAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'transactionTime')
  String? get transactionTime => throw _privateConstructorUsedError;
  @JsonKey(name: 'timezoneUtcOffset')
  int? get timezoneUtcOffset => throw _privateConstructorUsedError;
  String? get comment => throw _privateConstructorUsedError;
  @JsonKey(name: 'hideAmount')
  bool? get hideAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'geoLongitude')
  double? get geoLongitude => throw _privateConstructorUsedError;
  @JsonKey(name: 'geoLatitude')
  double? get geoLatitude => throw _privateConstructorUsedError;
  @JsonKey(name: 'locationName')
  String? get locationName => throw _privateConstructorUsedError;
  String? get merchant => throw _privateConstructorUsedError;
  TransactionStatus? get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'referenceId')
  String? get referenceId => throw _privateConstructorUsedError;

  /// Serializes this TransactionUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TransactionUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TransactionUpdateCopyWith<TransactionUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransactionUpdateCopyWith<$Res> {
  factory $TransactionUpdateCopyWith(
    TransactionUpdate value,
    $Res Function(TransactionUpdate) then,
  ) = _$TransactionUpdateCopyWithImpl<$Res, TransactionUpdate>;
  @useResult
  $Res call({
    @JsonKey(name: 'accountId') String? accountId,
    @JsonKey(name: 'destAccountId') String? destAccountId,
    @JsonKey(name: 'categoryId') String? categoryId,
    String? amount,
    @JsonKey(name: 'destAmount') String? destAmount,
    @JsonKey(name: 'transactionTime') String? transactionTime,
    @JsonKey(name: 'timezoneUtcOffset') int? timezoneUtcOffset,
    String? comment,
    @JsonKey(name: 'hideAmount') bool? hideAmount,
    @JsonKey(name: 'geoLongitude') double? geoLongitude,
    @JsonKey(name: 'geoLatitude') double? geoLatitude,
    @JsonKey(name: 'locationName') String? locationName,
    String? merchant,
    TransactionStatus? status,
    @JsonKey(name: 'referenceId') String? referenceId,
  });
}

/// @nodoc
class _$TransactionUpdateCopyWithImpl<$Res, $Val extends TransactionUpdate>
    implements $TransactionUpdateCopyWith<$Res> {
  _$TransactionUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransactionUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accountId = freezed,
    Object? destAccountId = freezed,
    Object? categoryId = freezed,
    Object? amount = freezed,
    Object? destAmount = freezed,
    Object? transactionTime = freezed,
    Object? timezoneUtcOffset = freezed,
    Object? comment = freezed,
    Object? hideAmount = freezed,
    Object? geoLongitude = freezed,
    Object? geoLatitude = freezed,
    Object? locationName = freezed,
    Object? merchant = freezed,
    Object? status = freezed,
    Object? referenceId = freezed,
  }) {
    return _then(
      _value.copyWith(
            accountId: freezed == accountId
                ? _value.accountId
                : accountId // ignore: cast_nullable_to_non_nullable
                      as String?,
            destAccountId: freezed == destAccountId
                ? _value.destAccountId
                : destAccountId // ignore: cast_nullable_to_non_nullable
                      as String?,
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            amount: freezed == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as String?,
            destAmount: freezed == destAmount
                ? _value.destAmount
                : destAmount // ignore: cast_nullable_to_non_nullable
                      as String?,
            transactionTime: freezed == transactionTime
                ? _value.transactionTime
                : transactionTime // ignore: cast_nullable_to_non_nullable
                      as String?,
            timezoneUtcOffset: freezed == timezoneUtcOffset
                ? _value.timezoneUtcOffset
                : timezoneUtcOffset // ignore: cast_nullable_to_non_nullable
                      as int?,
            comment: freezed == comment
                ? _value.comment
                : comment // ignore: cast_nullable_to_non_nullable
                      as String?,
            hideAmount: freezed == hideAmount
                ? _value.hideAmount
                : hideAmount // ignore: cast_nullable_to_non_nullable
                      as bool?,
            geoLongitude: freezed == geoLongitude
                ? _value.geoLongitude
                : geoLongitude // ignore: cast_nullable_to_non_nullable
                      as double?,
            geoLatitude: freezed == geoLatitude
                ? _value.geoLatitude
                : geoLatitude // ignore: cast_nullable_to_non_nullable
                      as double?,
            locationName: freezed == locationName
                ? _value.locationName
                : locationName // ignore: cast_nullable_to_non_nullable
                      as String?,
            merchant: freezed == merchant
                ? _value.merchant
                : merchant // ignore: cast_nullable_to_non_nullable
                      as String?,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as TransactionStatus?,
            referenceId: freezed == referenceId
                ? _value.referenceId
                : referenceId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TransactionUpdateImplCopyWith<$Res>
    implements $TransactionUpdateCopyWith<$Res> {
  factory _$$TransactionUpdateImplCopyWith(
    _$TransactionUpdateImpl value,
    $Res Function(_$TransactionUpdateImpl) then,
  ) = __$$TransactionUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'accountId') String? accountId,
    @JsonKey(name: 'destAccountId') String? destAccountId,
    @JsonKey(name: 'categoryId') String? categoryId,
    String? amount,
    @JsonKey(name: 'destAmount') String? destAmount,
    @JsonKey(name: 'transactionTime') String? transactionTime,
    @JsonKey(name: 'timezoneUtcOffset') int? timezoneUtcOffset,
    String? comment,
    @JsonKey(name: 'hideAmount') bool? hideAmount,
    @JsonKey(name: 'geoLongitude') double? geoLongitude,
    @JsonKey(name: 'geoLatitude') double? geoLatitude,
    @JsonKey(name: 'locationName') String? locationName,
    String? merchant,
    TransactionStatus? status,
    @JsonKey(name: 'referenceId') String? referenceId,
  });
}

/// @nodoc
class __$$TransactionUpdateImplCopyWithImpl<$Res>
    extends _$TransactionUpdateCopyWithImpl<$Res, _$TransactionUpdateImpl>
    implements _$$TransactionUpdateImplCopyWith<$Res> {
  __$$TransactionUpdateImplCopyWithImpl(
    _$TransactionUpdateImpl _value,
    $Res Function(_$TransactionUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransactionUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accountId = freezed,
    Object? destAccountId = freezed,
    Object? categoryId = freezed,
    Object? amount = freezed,
    Object? destAmount = freezed,
    Object? transactionTime = freezed,
    Object? timezoneUtcOffset = freezed,
    Object? comment = freezed,
    Object? hideAmount = freezed,
    Object? geoLongitude = freezed,
    Object? geoLatitude = freezed,
    Object? locationName = freezed,
    Object? merchant = freezed,
    Object? status = freezed,
    Object? referenceId = freezed,
  }) {
    return _then(
      _$TransactionUpdateImpl(
        accountId: freezed == accountId
            ? _value.accountId
            : accountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        destAccountId: freezed == destAccountId
            ? _value.destAccountId
            : destAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        amount: freezed == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as String?,
        destAmount: freezed == destAmount
            ? _value.destAmount
            : destAmount // ignore: cast_nullable_to_non_nullable
                  as String?,
        transactionTime: freezed == transactionTime
            ? _value.transactionTime
            : transactionTime // ignore: cast_nullable_to_non_nullable
                  as String?,
        timezoneUtcOffset: freezed == timezoneUtcOffset
            ? _value.timezoneUtcOffset
            : timezoneUtcOffset // ignore: cast_nullable_to_non_nullable
                  as int?,
        comment: freezed == comment
            ? _value.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String?,
        hideAmount: freezed == hideAmount
            ? _value.hideAmount
            : hideAmount // ignore: cast_nullable_to_non_nullable
                  as bool?,
        geoLongitude: freezed == geoLongitude
            ? _value.geoLongitude
            : geoLongitude // ignore: cast_nullable_to_non_nullable
                  as double?,
        geoLatitude: freezed == geoLatitude
            ? _value.geoLatitude
            : geoLatitude // ignore: cast_nullable_to_non_nullable
                  as double?,
        locationName: freezed == locationName
            ? _value.locationName
            : locationName // ignore: cast_nullable_to_non_nullable
                  as String?,
        merchant: freezed == merchant
            ? _value.merchant
            : merchant // ignore: cast_nullable_to_non_nullable
                  as String?,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as TransactionStatus?,
        referenceId: freezed == referenceId
            ? _value.referenceId
            : referenceId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TransactionUpdateImpl implements _TransactionUpdate {
  const _$TransactionUpdateImpl({
    @JsonKey(name: 'accountId') this.accountId,
    @JsonKey(name: 'destAccountId') this.destAccountId,
    @JsonKey(name: 'categoryId') this.categoryId,
    this.amount,
    @JsonKey(name: 'destAmount') this.destAmount,
    @JsonKey(name: 'transactionTime') this.transactionTime,
    @JsonKey(name: 'timezoneUtcOffset') this.timezoneUtcOffset,
    this.comment,
    @JsonKey(name: 'hideAmount') this.hideAmount,
    @JsonKey(name: 'geoLongitude') this.geoLongitude,
    @JsonKey(name: 'geoLatitude') this.geoLatitude,
    @JsonKey(name: 'locationName') this.locationName,
    this.merchant,
    this.status,
    @JsonKey(name: 'referenceId') this.referenceId,
  });

  factory _$TransactionUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransactionUpdateImplFromJson(json);

  @override
  @JsonKey(name: 'accountId')
  final String? accountId;
  @override
  @JsonKey(name: 'destAccountId')
  final String? destAccountId;
  @override
  @JsonKey(name: 'categoryId')
  final String? categoryId;
  @override
  final String? amount;
  @override
  @JsonKey(name: 'destAmount')
  final String? destAmount;
  @override
  @JsonKey(name: 'transactionTime')
  final String? transactionTime;
  @override
  @JsonKey(name: 'timezoneUtcOffset')
  final int? timezoneUtcOffset;
  @override
  final String? comment;
  @override
  @JsonKey(name: 'hideAmount')
  final bool? hideAmount;
  @override
  @JsonKey(name: 'geoLongitude')
  final double? geoLongitude;
  @override
  @JsonKey(name: 'geoLatitude')
  final double? geoLatitude;
  @override
  @JsonKey(name: 'locationName')
  final String? locationName;
  @override
  final String? merchant;
  @override
  final TransactionStatus? status;
  @override
  @JsonKey(name: 'referenceId')
  final String? referenceId;

  @override
  String toString() {
    return 'TransactionUpdate(accountId: $accountId, destAccountId: $destAccountId, categoryId: $categoryId, amount: $amount, destAmount: $destAmount, transactionTime: $transactionTime, timezoneUtcOffset: $timezoneUtcOffset, comment: $comment, hideAmount: $hideAmount, geoLongitude: $geoLongitude, geoLatitude: $geoLatitude, locationName: $locationName, merchant: $merchant, status: $status, referenceId: $referenceId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransactionUpdateImpl &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.destAccountId, destAccountId) ||
                other.destAccountId == destAccountId) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.destAmount, destAmount) ||
                other.destAmount == destAmount) &&
            (identical(other.transactionTime, transactionTime) ||
                other.transactionTime == transactionTime) &&
            (identical(other.timezoneUtcOffset, timezoneUtcOffset) ||
                other.timezoneUtcOffset == timezoneUtcOffset) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.hideAmount, hideAmount) ||
                other.hideAmount == hideAmount) &&
            (identical(other.geoLongitude, geoLongitude) ||
                other.geoLongitude == geoLongitude) &&
            (identical(other.geoLatitude, geoLatitude) ||
                other.geoLatitude == geoLatitude) &&
            (identical(other.locationName, locationName) ||
                other.locationName == locationName) &&
            (identical(other.merchant, merchant) ||
                other.merchant == merchant) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.referenceId, referenceId) ||
                other.referenceId == referenceId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    accountId,
    destAccountId,
    categoryId,
    amount,
    destAmount,
    transactionTime,
    timezoneUtcOffset,
    comment,
    hideAmount,
    geoLongitude,
    geoLatitude,
    locationName,
    merchant,
    status,
    referenceId,
  );

  /// Create a copy of TransactionUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransactionUpdateImplCopyWith<_$TransactionUpdateImpl> get copyWith =>
      __$$TransactionUpdateImplCopyWithImpl<_$TransactionUpdateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TransactionUpdateImplToJson(this);
  }
}

abstract class _TransactionUpdate implements TransactionUpdate {
  const factory _TransactionUpdate({
    @JsonKey(name: 'accountId') final String? accountId,
    @JsonKey(name: 'destAccountId') final String? destAccountId,
    @JsonKey(name: 'categoryId') final String? categoryId,
    final String? amount,
    @JsonKey(name: 'destAmount') final String? destAmount,
    @JsonKey(name: 'transactionTime') final String? transactionTime,
    @JsonKey(name: 'timezoneUtcOffset') final int? timezoneUtcOffset,
    final String? comment,
    @JsonKey(name: 'hideAmount') final bool? hideAmount,
    @JsonKey(name: 'geoLongitude') final double? geoLongitude,
    @JsonKey(name: 'geoLatitude') final double? geoLatitude,
    @JsonKey(name: 'locationName') final String? locationName,
    final String? merchant,
    final TransactionStatus? status,
    @JsonKey(name: 'referenceId') final String? referenceId,
  }) = _$TransactionUpdateImpl;

  factory _TransactionUpdate.fromJson(Map<String, dynamic> json) =
      _$TransactionUpdateImpl.fromJson;

  @override
  @JsonKey(name: 'accountId')
  String? get accountId;
  @override
  @JsonKey(name: 'destAccountId')
  String? get destAccountId;
  @override
  @JsonKey(name: 'categoryId')
  String? get categoryId;
  @override
  String? get amount;
  @override
  @JsonKey(name: 'destAmount')
  String? get destAmount;
  @override
  @JsonKey(name: 'transactionTime')
  String? get transactionTime;
  @override
  @JsonKey(name: 'timezoneUtcOffset')
  int? get timezoneUtcOffset;
  @override
  String? get comment;
  @override
  @JsonKey(name: 'hideAmount')
  bool? get hideAmount;
  @override
  @JsonKey(name: 'geoLongitude')
  double? get geoLongitude;
  @override
  @JsonKey(name: 'geoLatitude')
  double? get geoLatitude;
  @override
  @JsonKey(name: 'locationName')
  String? get locationName;
  @override
  String? get merchant;
  @override
  TransactionStatus? get status;
  @override
  @JsonKey(name: 'referenceId')
  String? get referenceId;

  /// Create a copy of TransactionUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransactionUpdateImplCopyWith<_$TransactionUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TransactionOut _$TransactionOutFromJson(Map<String, dynamic> json) {
  return _TransactionOut.fromJson(json);
}

/// @nodoc
mixin _$TransactionOut {
  String get id => throw _privateConstructorUsedError;
  TransactionType get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'accountId')
  String get accountId => throw _privateConstructorUsedError;
  @JsonKey(name: 'destAccountId')
  String? get destAccountId => throw _privateConstructorUsedError;
  @JsonKey(name: 'categoryId')
  String? get categoryId => throw _privateConstructorUsedError;
  String get amount => throw _privateConstructorUsedError;
  @JsonKey(name: 'destAmount')
  String get destAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'transactionTime')
  String get transactionTime => throw _privateConstructorUsedError;
  @JsonKey(name: 'timezoneUtcOffset')
  int get timezoneUtcOffset => throw _privateConstructorUsedError;
  String get comment => throw _privateConstructorUsedError;
  @JsonKey(name: 'hideAmount')
  bool get hideAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'scheduledCreated')
  bool get scheduledCreated => throw _privateConstructorUsedError;
  @JsonKey(name: 'relatedId')
  String? get relatedId => throw _privateConstructorUsedError;
  @JsonKey(name: 'geoLongitude')
  double? get geoLongitude => throw _privateConstructorUsedError;
  @JsonKey(name: 'geoLatitude')
  double? get geoLatitude => throw _privateConstructorUsedError;
  @JsonKey(name: 'locationName')
  String? get locationName => throw _privateConstructorUsedError;
  String get merchant => throw _privateConstructorUsedError;
  TransactionStatus get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'exchangeRate')
  String get exchangeRate => throw _privateConstructorUsedError;
  @JsonKey(name: 'referenceId')
  String? get referenceId => throw _privateConstructorUsedError;
  List<TagOut> get tags => throw _privateConstructorUsedError;
  @JsonKey(name: 'splitLines')
  List<TransactionSplitLine> get splitLines =>
      throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this TransactionOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TransactionOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TransactionOutCopyWith<TransactionOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransactionOutCopyWith<$Res> {
  factory $TransactionOutCopyWith(
    TransactionOut value,
    $Res Function(TransactionOut) then,
  ) = _$TransactionOutCopyWithImpl<$Res, TransactionOut>;
  @useResult
  $Res call({
    String id,
    TransactionType type,
    @JsonKey(name: 'accountId') String accountId,
    @JsonKey(name: 'destAccountId') String? destAccountId,
    @JsonKey(name: 'categoryId') String? categoryId,
    String amount,
    @JsonKey(name: 'destAmount') String destAmount,
    @JsonKey(name: 'transactionTime') String transactionTime,
    @JsonKey(name: 'timezoneUtcOffset') int timezoneUtcOffset,
    String comment,
    @JsonKey(name: 'hideAmount') bool hideAmount,
    @JsonKey(name: 'scheduledCreated') bool scheduledCreated,
    @JsonKey(name: 'relatedId') String? relatedId,
    @JsonKey(name: 'geoLongitude') double? geoLongitude,
    @JsonKey(name: 'geoLatitude') double? geoLatitude,
    @JsonKey(name: 'locationName') String? locationName,
    String merchant,
    TransactionStatus status,
    @JsonKey(name: 'exchangeRate') String exchangeRate,
    @JsonKey(name: 'referenceId') String? referenceId,
    List<TagOut> tags,
    @JsonKey(name: 'splitLines') List<TransactionSplitLine> splitLines,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$TransactionOutCopyWithImpl<$Res, $Val extends TransactionOut>
    implements $TransactionOutCopyWith<$Res> {
  _$TransactionOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransactionOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? accountId = null,
    Object? destAccountId = freezed,
    Object? categoryId = freezed,
    Object? amount = null,
    Object? destAmount = null,
    Object? transactionTime = null,
    Object? timezoneUtcOffset = null,
    Object? comment = null,
    Object? hideAmount = null,
    Object? scheduledCreated = null,
    Object? relatedId = freezed,
    Object? geoLongitude = freezed,
    Object? geoLatitude = freezed,
    Object? locationName = freezed,
    Object? merchant = null,
    Object? status = null,
    Object? exchangeRate = null,
    Object? referenceId = freezed,
    Object? tags = null,
    Object? splitLines = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as TransactionType,
            accountId: null == accountId
                ? _value.accountId
                : accountId // ignore: cast_nullable_to_non_nullable
                      as String,
            destAccountId: freezed == destAccountId
                ? _value.destAccountId
                : destAccountId // ignore: cast_nullable_to_non_nullable
                      as String?,
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as String,
            destAmount: null == destAmount
                ? _value.destAmount
                : destAmount // ignore: cast_nullable_to_non_nullable
                      as String,
            transactionTime: null == transactionTime
                ? _value.transactionTime
                : transactionTime // ignore: cast_nullable_to_non_nullable
                      as String,
            timezoneUtcOffset: null == timezoneUtcOffset
                ? _value.timezoneUtcOffset
                : timezoneUtcOffset // ignore: cast_nullable_to_non_nullable
                      as int,
            comment: null == comment
                ? _value.comment
                : comment // ignore: cast_nullable_to_non_nullable
                      as String,
            hideAmount: null == hideAmount
                ? _value.hideAmount
                : hideAmount // ignore: cast_nullable_to_non_nullable
                      as bool,
            scheduledCreated: null == scheduledCreated
                ? _value.scheduledCreated
                : scheduledCreated // ignore: cast_nullable_to_non_nullable
                      as bool,
            relatedId: freezed == relatedId
                ? _value.relatedId
                : relatedId // ignore: cast_nullable_to_non_nullable
                      as String?,
            geoLongitude: freezed == geoLongitude
                ? _value.geoLongitude
                : geoLongitude // ignore: cast_nullable_to_non_nullable
                      as double?,
            geoLatitude: freezed == geoLatitude
                ? _value.geoLatitude
                : geoLatitude // ignore: cast_nullable_to_non_nullable
                      as double?,
            locationName: freezed == locationName
                ? _value.locationName
                : locationName // ignore: cast_nullable_to_non_nullable
                      as String?,
            merchant: null == merchant
                ? _value.merchant
                : merchant // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as TransactionStatus,
            exchangeRate: null == exchangeRate
                ? _value.exchangeRate
                : exchangeRate // ignore: cast_nullable_to_non_nullable
                      as String,
            referenceId: freezed == referenceId
                ? _value.referenceId
                : referenceId // ignore: cast_nullable_to_non_nullable
                      as String?,
            tags: null == tags
                ? _value.tags
                : tags // ignore: cast_nullable_to_non_nullable
                      as List<TagOut>,
            splitLines: null == splitLines
                ? _value.splitLines
                : splitLines // ignore: cast_nullable_to_non_nullable
                      as List<TransactionSplitLine>,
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
abstract class _$$TransactionOutImplCopyWith<$Res>
    implements $TransactionOutCopyWith<$Res> {
  factory _$$TransactionOutImplCopyWith(
    _$TransactionOutImpl value,
    $Res Function(_$TransactionOutImpl) then,
  ) = __$$TransactionOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    TransactionType type,
    @JsonKey(name: 'accountId') String accountId,
    @JsonKey(name: 'destAccountId') String? destAccountId,
    @JsonKey(name: 'categoryId') String? categoryId,
    String amount,
    @JsonKey(name: 'destAmount') String destAmount,
    @JsonKey(name: 'transactionTime') String transactionTime,
    @JsonKey(name: 'timezoneUtcOffset') int timezoneUtcOffset,
    String comment,
    @JsonKey(name: 'hideAmount') bool hideAmount,
    @JsonKey(name: 'scheduledCreated') bool scheduledCreated,
    @JsonKey(name: 'relatedId') String? relatedId,
    @JsonKey(name: 'geoLongitude') double? geoLongitude,
    @JsonKey(name: 'geoLatitude') double? geoLatitude,
    @JsonKey(name: 'locationName') String? locationName,
    String merchant,
    TransactionStatus status,
    @JsonKey(name: 'exchangeRate') String exchangeRate,
    @JsonKey(name: 'referenceId') String? referenceId,
    List<TagOut> tags,
    @JsonKey(name: 'splitLines') List<TransactionSplitLine> splitLines,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$TransactionOutImplCopyWithImpl<$Res>
    extends _$TransactionOutCopyWithImpl<$Res, _$TransactionOutImpl>
    implements _$$TransactionOutImplCopyWith<$Res> {
  __$$TransactionOutImplCopyWithImpl(
    _$TransactionOutImpl _value,
    $Res Function(_$TransactionOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransactionOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? accountId = null,
    Object? destAccountId = freezed,
    Object? categoryId = freezed,
    Object? amount = null,
    Object? destAmount = null,
    Object? transactionTime = null,
    Object? timezoneUtcOffset = null,
    Object? comment = null,
    Object? hideAmount = null,
    Object? scheduledCreated = null,
    Object? relatedId = freezed,
    Object? geoLongitude = freezed,
    Object? geoLatitude = freezed,
    Object? locationName = freezed,
    Object? merchant = null,
    Object? status = null,
    Object? exchangeRate = null,
    Object? referenceId = freezed,
    Object? tags = null,
    Object? splitLines = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$TransactionOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as TransactionType,
        accountId: null == accountId
            ? _value.accountId
            : accountId // ignore: cast_nullable_to_non_nullable
                  as String,
        destAccountId: freezed == destAccountId
            ? _value.destAccountId
            : destAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as String,
        destAmount: null == destAmount
            ? _value.destAmount
            : destAmount // ignore: cast_nullable_to_non_nullable
                  as String,
        transactionTime: null == transactionTime
            ? _value.transactionTime
            : transactionTime // ignore: cast_nullable_to_non_nullable
                  as String,
        timezoneUtcOffset: null == timezoneUtcOffset
            ? _value.timezoneUtcOffset
            : timezoneUtcOffset // ignore: cast_nullable_to_non_nullable
                  as int,
        comment: null == comment
            ? _value.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String,
        hideAmount: null == hideAmount
            ? _value.hideAmount
            : hideAmount // ignore: cast_nullable_to_non_nullable
                  as bool,
        scheduledCreated: null == scheduledCreated
            ? _value.scheduledCreated
            : scheduledCreated // ignore: cast_nullable_to_non_nullable
                  as bool,
        relatedId: freezed == relatedId
            ? _value.relatedId
            : relatedId // ignore: cast_nullable_to_non_nullable
                  as String?,
        geoLongitude: freezed == geoLongitude
            ? _value.geoLongitude
            : geoLongitude // ignore: cast_nullable_to_non_nullable
                  as double?,
        geoLatitude: freezed == geoLatitude
            ? _value.geoLatitude
            : geoLatitude // ignore: cast_nullable_to_non_nullable
                  as double?,
        locationName: freezed == locationName
            ? _value.locationName
            : locationName // ignore: cast_nullable_to_non_nullable
                  as String?,
        merchant: null == merchant
            ? _value.merchant
            : merchant // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as TransactionStatus,
        exchangeRate: null == exchangeRate
            ? _value.exchangeRate
            : exchangeRate // ignore: cast_nullable_to_non_nullable
                  as String,
        referenceId: freezed == referenceId
            ? _value.referenceId
            : referenceId // ignore: cast_nullable_to_non_nullable
                  as String?,
        tags: null == tags
            ? _value._tags
            : tags // ignore: cast_nullable_to_non_nullable
                  as List<TagOut>,
        splitLines: null == splitLines
            ? _value._splitLines
            : splitLines // ignore: cast_nullable_to_non_nullable
                  as List<TransactionSplitLine>,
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
class _$TransactionOutImpl implements _TransactionOut {
  const _$TransactionOutImpl({
    required this.id,
    required this.type,
    @JsonKey(name: 'accountId') required this.accountId,
    @JsonKey(name: 'destAccountId') this.destAccountId,
    @JsonKey(name: 'categoryId') this.categoryId,
    required this.amount,
    @JsonKey(name: 'destAmount') this.destAmount = '0',
    @JsonKey(name: 'transactionTime') this.transactionTime = '0',
    @JsonKey(name: 'timezoneUtcOffset') this.timezoneUtcOffset = 0,
    this.comment = '',
    @JsonKey(name: 'hideAmount') this.hideAmount = false,
    @JsonKey(name: 'scheduledCreated') this.scheduledCreated = false,
    @JsonKey(name: 'relatedId') this.relatedId,
    @JsonKey(name: 'geoLongitude') this.geoLongitude,
    @JsonKey(name: 'geoLatitude') this.geoLatitude,
    @JsonKey(name: 'locationName') this.locationName,
    this.merchant = '',
    this.status = TransactionStatus.cleared,
    @JsonKey(name: 'exchangeRate') this.exchangeRate = '1',
    @JsonKey(name: 'referenceId') this.referenceId,
    final List<TagOut> tags = const <TagOut>[],
    @JsonKey(name: 'splitLines')
    final List<TransactionSplitLine> splitLines =
        const <TransactionSplitLine>[],
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
  }) : _tags = tags,
       _splitLines = splitLines;

  factory _$TransactionOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransactionOutImplFromJson(json);

  @override
  final String id;
  @override
  final TransactionType type;
  @override
  @JsonKey(name: 'accountId')
  final String accountId;
  @override
  @JsonKey(name: 'destAccountId')
  final String? destAccountId;
  @override
  @JsonKey(name: 'categoryId')
  final String? categoryId;
  @override
  final String amount;
  @override
  @JsonKey(name: 'destAmount')
  final String destAmount;
  @override
  @JsonKey(name: 'transactionTime')
  final String transactionTime;
  @override
  @JsonKey(name: 'timezoneUtcOffset')
  final int timezoneUtcOffset;
  @override
  @JsonKey()
  final String comment;
  @override
  @JsonKey(name: 'hideAmount')
  final bool hideAmount;
  @override
  @JsonKey(name: 'scheduledCreated')
  final bool scheduledCreated;
  @override
  @JsonKey(name: 'relatedId')
  final String? relatedId;
  @override
  @JsonKey(name: 'geoLongitude')
  final double? geoLongitude;
  @override
  @JsonKey(name: 'geoLatitude')
  final double? geoLatitude;
  @override
  @JsonKey(name: 'locationName')
  final String? locationName;
  @override
  @JsonKey()
  final String merchant;
  @override
  @JsonKey()
  final TransactionStatus status;
  @override
  @JsonKey(name: 'exchangeRate')
  final String exchangeRate;
  @override
  @JsonKey(name: 'referenceId')
  final String? referenceId;
  final List<TagOut> _tags;
  @override
  @JsonKey()
  List<TagOut> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  final List<TransactionSplitLine> _splitLines;
  @override
  @JsonKey(name: 'splitLines')
  List<TransactionSplitLine> get splitLines {
    if (_splitLines is EqualUnmodifiableListView) return _splitLines;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_splitLines);
  }

  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'TransactionOut(id: $id, type: $type, accountId: $accountId, destAccountId: $destAccountId, categoryId: $categoryId, amount: $amount, destAmount: $destAmount, transactionTime: $transactionTime, timezoneUtcOffset: $timezoneUtcOffset, comment: $comment, hideAmount: $hideAmount, scheduledCreated: $scheduledCreated, relatedId: $relatedId, geoLongitude: $geoLongitude, geoLatitude: $geoLatitude, locationName: $locationName, merchant: $merchant, status: $status, exchangeRate: $exchangeRate, referenceId: $referenceId, tags: $tags, splitLines: $splitLines, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransactionOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.destAccountId, destAccountId) ||
                other.destAccountId == destAccountId) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.destAmount, destAmount) ||
                other.destAmount == destAmount) &&
            (identical(other.transactionTime, transactionTime) ||
                other.transactionTime == transactionTime) &&
            (identical(other.timezoneUtcOffset, timezoneUtcOffset) ||
                other.timezoneUtcOffset == timezoneUtcOffset) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.hideAmount, hideAmount) ||
                other.hideAmount == hideAmount) &&
            (identical(other.scheduledCreated, scheduledCreated) ||
                other.scheduledCreated == scheduledCreated) &&
            (identical(other.relatedId, relatedId) ||
                other.relatedId == relatedId) &&
            (identical(other.geoLongitude, geoLongitude) ||
                other.geoLongitude == geoLongitude) &&
            (identical(other.geoLatitude, geoLatitude) ||
                other.geoLatitude == geoLatitude) &&
            (identical(other.locationName, locationName) ||
                other.locationName == locationName) &&
            (identical(other.merchant, merchant) ||
                other.merchant == merchant) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.exchangeRate, exchangeRate) ||
                other.exchangeRate == exchangeRate) &&
            (identical(other.referenceId, referenceId) ||
                other.referenceId == referenceId) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            const DeepCollectionEquality().equals(
              other._splitLines,
              _splitLines,
            ) &&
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
    type,
    accountId,
    destAccountId,
    categoryId,
    amount,
    destAmount,
    transactionTime,
    timezoneUtcOffset,
    comment,
    hideAmount,
    scheduledCreated,
    relatedId,
    geoLongitude,
    geoLatitude,
    locationName,
    merchant,
    status,
    exchangeRate,
    referenceId,
    const DeepCollectionEquality().hash(_tags),
    const DeepCollectionEquality().hash(_splitLines),
    createdAt,
    updatedAt,
  ]);

  /// Create a copy of TransactionOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransactionOutImplCopyWith<_$TransactionOutImpl> get copyWith =>
      __$$TransactionOutImplCopyWithImpl<_$TransactionOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TransactionOutImplToJson(this);
  }
}

abstract class _TransactionOut implements TransactionOut {
  const factory _TransactionOut({
    required final String id,
    required final TransactionType type,
    @JsonKey(name: 'accountId') required final String accountId,
    @JsonKey(name: 'destAccountId') final String? destAccountId,
    @JsonKey(name: 'categoryId') final String? categoryId,
    required final String amount,
    @JsonKey(name: 'destAmount') final String destAmount,
    @JsonKey(name: 'transactionTime') final String transactionTime,
    @JsonKey(name: 'timezoneUtcOffset') final int timezoneUtcOffset,
    final String comment,
    @JsonKey(name: 'hideAmount') final bool hideAmount,
    @JsonKey(name: 'scheduledCreated') final bool scheduledCreated,
    @JsonKey(name: 'relatedId') final String? relatedId,
    @JsonKey(name: 'geoLongitude') final double? geoLongitude,
    @JsonKey(name: 'geoLatitude') final double? geoLatitude,
    @JsonKey(name: 'locationName') final String? locationName,
    final String merchant,
    final TransactionStatus status,
    @JsonKey(name: 'exchangeRate') final String exchangeRate,
    @JsonKey(name: 'referenceId') final String? referenceId,
    final List<TagOut> tags,
    @JsonKey(name: 'splitLines') final List<TransactionSplitLine> splitLines,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
  }) = _$TransactionOutImpl;

  factory _TransactionOut.fromJson(Map<String, dynamic> json) =
      _$TransactionOutImpl.fromJson;

  @override
  String get id;
  @override
  TransactionType get type;
  @override
  @JsonKey(name: 'accountId')
  String get accountId;
  @override
  @JsonKey(name: 'destAccountId')
  String? get destAccountId;
  @override
  @JsonKey(name: 'categoryId')
  String? get categoryId;
  @override
  String get amount;
  @override
  @JsonKey(name: 'destAmount')
  String get destAmount;
  @override
  @JsonKey(name: 'transactionTime')
  String get transactionTime;
  @override
  @JsonKey(name: 'timezoneUtcOffset')
  int get timezoneUtcOffset;
  @override
  String get comment;
  @override
  @JsonKey(name: 'hideAmount')
  bool get hideAmount;
  @override
  @JsonKey(name: 'scheduledCreated')
  bool get scheduledCreated;
  @override
  @JsonKey(name: 'relatedId')
  String? get relatedId;
  @override
  @JsonKey(name: 'geoLongitude')
  double? get geoLongitude;
  @override
  @JsonKey(name: 'geoLatitude')
  double? get geoLatitude;
  @override
  @JsonKey(name: 'locationName')
  String? get locationName;
  @override
  String get merchant;
  @override
  TransactionStatus get status;
  @override
  @JsonKey(name: 'exchangeRate')
  String get exchangeRate;
  @override
  @JsonKey(name: 'referenceId')
  String? get referenceId;
  @override
  List<TagOut> get tags;
  @override
  @JsonKey(name: 'splitLines')
  List<TransactionSplitLine> get splitLines;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;

  /// Create a copy of TransactionOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransactionOutImplCopyWith<_$TransactionOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CalendarOut _$CalendarOutFromJson(Map<String, dynamic> json) {
  return _CalendarOut.fromJson(json);
}

/// @nodoc
mixin _$CalendarOut {
  Map<String, List<TransactionOut>> get days =>
      throw _privateConstructorUsedError;

  /// Serializes this CalendarOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CalendarOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CalendarOutCopyWith<CalendarOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CalendarOutCopyWith<$Res> {
  factory $CalendarOutCopyWith(
    CalendarOut value,
    $Res Function(CalendarOut) then,
  ) = _$CalendarOutCopyWithImpl<$Res, CalendarOut>;
  @useResult
  $Res call({Map<String, List<TransactionOut>> days});
}

/// @nodoc
class _$CalendarOutCopyWithImpl<$Res, $Val extends CalendarOut>
    implements $CalendarOutCopyWith<$Res> {
  _$CalendarOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CalendarOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? days = null}) {
    return _then(
      _value.copyWith(
            days: null == days
                ? _value.days
                : days // ignore: cast_nullable_to_non_nullable
                      as Map<String, List<TransactionOut>>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CalendarOutImplCopyWith<$Res>
    implements $CalendarOutCopyWith<$Res> {
  factory _$$CalendarOutImplCopyWith(
    _$CalendarOutImpl value,
    $Res Function(_$CalendarOutImpl) then,
  ) = __$$CalendarOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Map<String, List<TransactionOut>> days});
}

/// @nodoc
class __$$CalendarOutImplCopyWithImpl<$Res>
    extends _$CalendarOutCopyWithImpl<$Res, _$CalendarOutImpl>
    implements _$$CalendarOutImplCopyWith<$Res> {
  __$$CalendarOutImplCopyWithImpl(
    _$CalendarOutImpl _value,
    $Res Function(_$CalendarOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CalendarOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? days = null}) {
    return _then(
      _$CalendarOutImpl(
        days: null == days
            ? _value._days
            : days // ignore: cast_nullable_to_non_nullable
                  as Map<String, List<TransactionOut>>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CalendarOutImpl implements _CalendarOut {
  const _$CalendarOutImpl({
    final Map<String, List<TransactionOut>> days =
        const <String, List<TransactionOut>>{},
  }) : _days = days;

  factory _$CalendarOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$CalendarOutImplFromJson(json);

  final Map<String, List<TransactionOut>> _days;
  @override
  @JsonKey()
  Map<String, List<TransactionOut>> get days {
    if (_days is EqualUnmodifiableMapView) return _days;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_days);
  }

  @override
  String toString() {
    return 'CalendarOut(days: $days)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CalendarOutImpl &&
            const DeepCollectionEquality().equals(other._days, _days));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_days));

  /// Create a copy of CalendarOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CalendarOutImplCopyWith<_$CalendarOutImpl> get copyWith =>
      __$$CalendarOutImplCopyWithImpl<_$CalendarOutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CalendarOutImplToJson(this);
  }
}

abstract class _CalendarOut implements CalendarOut {
  const factory _CalendarOut({final Map<String, List<TransactionOut>> days}) =
      _$CalendarOutImpl;

  factory _CalendarOut.fromJson(Map<String, dynamic> json) =
      _$CalendarOutImpl.fromJson;

  @override
  Map<String, List<TransactionOut>> get days;

  /// Create a copy of CalendarOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CalendarOutImplCopyWith<_$CalendarOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TransactionMapPoint _$TransactionMapPointFromJson(Map<String, dynamic> json) {
  return _TransactionMapPoint.fromJson(json);
}

/// @nodoc
mixin _$TransactionMapPoint {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'transactionTime')
  String get transactionTime => throw _privateConstructorUsedError;
  String get amount => throw _privateConstructorUsedError;
  String get comment => throw _privateConstructorUsedError;
  @JsonKey(name: 'geoLongitude')
  double get geoLongitude => throw _privateConstructorUsedError;
  @JsonKey(name: 'geoLatitude')
  double get geoLatitude => throw _privateConstructorUsedError;
  @JsonKey(name: 'locationName')
  String get locationName => throw _privateConstructorUsedError;
  TransactionType get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'category_name')
  String get categoryName => throw _privateConstructorUsedError;

  /// Serializes this TransactionMapPoint to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TransactionMapPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TransactionMapPointCopyWith<TransactionMapPoint> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransactionMapPointCopyWith<$Res> {
  factory $TransactionMapPointCopyWith(
    TransactionMapPoint value,
    $Res Function(TransactionMapPoint) then,
  ) = _$TransactionMapPointCopyWithImpl<$Res, TransactionMapPoint>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'transactionTime') String transactionTime,
    String amount,
    String comment,
    @JsonKey(name: 'geoLongitude') double geoLongitude,
    @JsonKey(name: 'geoLatitude') double geoLatitude,
    @JsonKey(name: 'locationName') String locationName,
    TransactionType type,
    @JsonKey(name: 'category_name') String categoryName,
  });
}

/// @nodoc
class _$TransactionMapPointCopyWithImpl<$Res, $Val extends TransactionMapPoint>
    implements $TransactionMapPointCopyWith<$Res> {
  _$TransactionMapPointCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransactionMapPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? transactionTime = null,
    Object? amount = null,
    Object? comment = null,
    Object? geoLongitude = null,
    Object? geoLatitude = null,
    Object? locationName = null,
    Object? type = null,
    Object? categoryName = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            transactionTime: null == transactionTime
                ? _value.transactionTime
                : transactionTime // ignore: cast_nullable_to_non_nullable
                      as String,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as String,
            comment: null == comment
                ? _value.comment
                : comment // ignore: cast_nullable_to_non_nullable
                      as String,
            geoLongitude: null == geoLongitude
                ? _value.geoLongitude
                : geoLongitude // ignore: cast_nullable_to_non_nullable
                      as double,
            geoLatitude: null == geoLatitude
                ? _value.geoLatitude
                : geoLatitude // ignore: cast_nullable_to_non_nullable
                      as double,
            locationName: null == locationName
                ? _value.locationName
                : locationName // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as TransactionType,
            categoryName: null == categoryName
                ? _value.categoryName
                : categoryName // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TransactionMapPointImplCopyWith<$Res>
    implements $TransactionMapPointCopyWith<$Res> {
  factory _$$TransactionMapPointImplCopyWith(
    _$TransactionMapPointImpl value,
    $Res Function(_$TransactionMapPointImpl) then,
  ) = __$$TransactionMapPointImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'transactionTime') String transactionTime,
    String amount,
    String comment,
    @JsonKey(name: 'geoLongitude') double geoLongitude,
    @JsonKey(name: 'geoLatitude') double geoLatitude,
    @JsonKey(name: 'locationName') String locationName,
    TransactionType type,
    @JsonKey(name: 'category_name') String categoryName,
  });
}

/// @nodoc
class __$$TransactionMapPointImplCopyWithImpl<$Res>
    extends _$TransactionMapPointCopyWithImpl<$Res, _$TransactionMapPointImpl>
    implements _$$TransactionMapPointImplCopyWith<$Res> {
  __$$TransactionMapPointImplCopyWithImpl(
    _$TransactionMapPointImpl _value,
    $Res Function(_$TransactionMapPointImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransactionMapPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? transactionTime = null,
    Object? amount = null,
    Object? comment = null,
    Object? geoLongitude = null,
    Object? geoLatitude = null,
    Object? locationName = null,
    Object? type = null,
    Object? categoryName = null,
  }) {
    return _then(
      _$TransactionMapPointImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        transactionTime: null == transactionTime
            ? _value.transactionTime
            : transactionTime // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as String,
        comment: null == comment
            ? _value.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String,
        geoLongitude: null == geoLongitude
            ? _value.geoLongitude
            : geoLongitude // ignore: cast_nullable_to_non_nullable
                  as double,
        geoLatitude: null == geoLatitude
            ? _value.geoLatitude
            : geoLatitude // ignore: cast_nullable_to_non_nullable
                  as double,
        locationName: null == locationName
            ? _value.locationName
            : locationName // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as TransactionType,
        categoryName: null == categoryName
            ? _value.categoryName
            : categoryName // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TransactionMapPointImpl implements _TransactionMapPoint {
  const _$TransactionMapPointImpl({
    required this.id,
    @JsonKey(name: 'transactionTime') this.transactionTime = '0',
    this.amount = '0',
    this.comment = '',
    @JsonKey(name: 'geoLongitude') this.geoLongitude = 0.0,
    @JsonKey(name: 'geoLatitude') this.geoLatitude = 0.0,
    @JsonKey(name: 'locationName') this.locationName = '',
    this.type = TransactionType.expense,
    @JsonKey(name: 'category_name') this.categoryName = '',
  });

  factory _$TransactionMapPointImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransactionMapPointImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'transactionTime')
  final String transactionTime;
  @override
  @JsonKey()
  final String amount;
  @override
  @JsonKey()
  final String comment;
  @override
  @JsonKey(name: 'geoLongitude')
  final double geoLongitude;
  @override
  @JsonKey(name: 'geoLatitude')
  final double geoLatitude;
  @override
  @JsonKey(name: 'locationName')
  final String locationName;
  @override
  @JsonKey()
  final TransactionType type;
  @override
  @JsonKey(name: 'category_name')
  final String categoryName;

  @override
  String toString() {
    return 'TransactionMapPoint(id: $id, transactionTime: $transactionTime, amount: $amount, comment: $comment, geoLongitude: $geoLongitude, geoLatitude: $geoLatitude, locationName: $locationName, type: $type, categoryName: $categoryName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransactionMapPointImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.transactionTime, transactionTime) ||
                other.transactionTime == transactionTime) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.geoLongitude, geoLongitude) ||
                other.geoLongitude == geoLongitude) &&
            (identical(other.geoLatitude, geoLatitude) ||
                other.geoLatitude == geoLatitude) &&
            (identical(other.locationName, locationName) ||
                other.locationName == locationName) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.categoryName, categoryName) ||
                other.categoryName == categoryName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    transactionTime,
    amount,
    comment,
    geoLongitude,
    geoLatitude,
    locationName,
    type,
    categoryName,
  );

  /// Create a copy of TransactionMapPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransactionMapPointImplCopyWith<_$TransactionMapPointImpl> get copyWith =>
      __$$TransactionMapPointImplCopyWithImpl<_$TransactionMapPointImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TransactionMapPointImplToJson(this);
  }
}

abstract class _TransactionMapPoint implements TransactionMapPoint {
  const factory _TransactionMapPoint({
    required final String id,
    @JsonKey(name: 'transactionTime') final String transactionTime,
    final String amount,
    final String comment,
    @JsonKey(name: 'geoLongitude') final double geoLongitude,
    @JsonKey(name: 'geoLatitude') final double geoLatitude,
    @JsonKey(name: 'locationName') final String locationName,
    final TransactionType type,
    @JsonKey(name: 'category_name') final String categoryName,
  }) = _$TransactionMapPointImpl;

  factory _TransactionMapPoint.fromJson(Map<String, dynamic> json) =
      _$TransactionMapPointImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'transactionTime')
  String get transactionTime;
  @override
  String get amount;
  @override
  String get comment;
  @override
  @JsonKey(name: 'geoLongitude')
  double get geoLongitude;
  @override
  @JsonKey(name: 'geoLatitude')
  double get geoLatitude;
  @override
  @JsonKey(name: 'locationName')
  String get locationName;
  @override
  TransactionType get type;
  @override
  @JsonKey(name: 'category_name')
  String get categoryName;

  /// Create a copy of TransactionMapPoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransactionMapPointImplCopyWith<_$TransactionMapPointImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DuplicateCheckOut _$DuplicateCheckOutFromJson(Map<String, dynamic> json) {
  return _DuplicateCheckOut.fromJson(json);
}

/// @nodoc
mixin _$DuplicateCheckOut {
  @JsonKey(name: 'isDuplicate')
  bool get isDuplicate => throw _privateConstructorUsedError;
  @JsonKey(name: 'existingTransactionId')
  String? get existingTransactionId => throw _privateConstructorUsedError;

  /// Serializes this DuplicateCheckOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DuplicateCheckOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DuplicateCheckOutCopyWith<DuplicateCheckOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DuplicateCheckOutCopyWith<$Res> {
  factory $DuplicateCheckOutCopyWith(
    DuplicateCheckOut value,
    $Res Function(DuplicateCheckOut) then,
  ) = _$DuplicateCheckOutCopyWithImpl<$Res, DuplicateCheckOut>;
  @useResult
  $Res call({
    @JsonKey(name: 'isDuplicate') bool isDuplicate,
    @JsonKey(name: 'existingTransactionId') String? existingTransactionId,
  });
}

/// @nodoc
class _$DuplicateCheckOutCopyWithImpl<$Res, $Val extends DuplicateCheckOut>
    implements $DuplicateCheckOutCopyWith<$Res> {
  _$DuplicateCheckOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DuplicateCheckOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isDuplicate = null,
    Object? existingTransactionId = freezed,
  }) {
    return _then(
      _value.copyWith(
            isDuplicate: null == isDuplicate
                ? _value.isDuplicate
                : isDuplicate // ignore: cast_nullable_to_non_nullable
                      as bool,
            existingTransactionId: freezed == existingTransactionId
                ? _value.existingTransactionId
                : existingTransactionId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DuplicateCheckOutImplCopyWith<$Res>
    implements $DuplicateCheckOutCopyWith<$Res> {
  factory _$$DuplicateCheckOutImplCopyWith(
    _$DuplicateCheckOutImpl value,
    $Res Function(_$DuplicateCheckOutImpl) then,
  ) = __$$DuplicateCheckOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'isDuplicate') bool isDuplicate,
    @JsonKey(name: 'existingTransactionId') String? existingTransactionId,
  });
}

/// @nodoc
class __$$DuplicateCheckOutImplCopyWithImpl<$Res>
    extends _$DuplicateCheckOutCopyWithImpl<$Res, _$DuplicateCheckOutImpl>
    implements _$$DuplicateCheckOutImplCopyWith<$Res> {
  __$$DuplicateCheckOutImplCopyWithImpl(
    _$DuplicateCheckOutImpl _value,
    $Res Function(_$DuplicateCheckOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DuplicateCheckOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isDuplicate = null,
    Object? existingTransactionId = freezed,
  }) {
    return _then(
      _$DuplicateCheckOutImpl(
        isDuplicate: null == isDuplicate
            ? _value.isDuplicate
            : isDuplicate // ignore: cast_nullable_to_non_nullable
                  as bool,
        existingTransactionId: freezed == existingTransactionId
            ? _value.existingTransactionId
            : existingTransactionId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DuplicateCheckOutImpl implements _DuplicateCheckOut {
  const _$DuplicateCheckOutImpl({
    @JsonKey(name: 'isDuplicate') this.isDuplicate = false,
    @JsonKey(name: 'existingTransactionId') this.existingTransactionId,
  });

  factory _$DuplicateCheckOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$DuplicateCheckOutImplFromJson(json);

  @override
  @JsonKey(name: 'isDuplicate')
  final bool isDuplicate;
  @override
  @JsonKey(name: 'existingTransactionId')
  final String? existingTransactionId;

  @override
  String toString() {
    return 'DuplicateCheckOut(isDuplicate: $isDuplicate, existingTransactionId: $existingTransactionId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DuplicateCheckOutImpl &&
            (identical(other.isDuplicate, isDuplicate) ||
                other.isDuplicate == isDuplicate) &&
            (identical(other.existingTransactionId, existingTransactionId) ||
                other.existingTransactionId == existingTransactionId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, isDuplicate, existingTransactionId);

  /// Create a copy of DuplicateCheckOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DuplicateCheckOutImplCopyWith<_$DuplicateCheckOutImpl> get copyWith =>
      __$$DuplicateCheckOutImplCopyWithImpl<_$DuplicateCheckOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$DuplicateCheckOutImplToJson(this);
  }
}

abstract class _DuplicateCheckOut implements DuplicateCheckOut {
  const factory _DuplicateCheckOut({
    @JsonKey(name: 'isDuplicate') final bool isDuplicate,
    @JsonKey(name: 'existingTransactionId') final String? existingTransactionId,
  }) = _$DuplicateCheckOutImpl;

  factory _DuplicateCheckOut.fromJson(Map<String, dynamic> json) =
      _$DuplicateCheckOutImpl.fromJson;

  @override
  @JsonKey(name: 'isDuplicate')
  bool get isDuplicate;
  @override
  @JsonKey(name: 'existingTransactionId')
  String? get existingTransactionId;

  /// Create a copy of DuplicateCheckOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DuplicateCheckOutImplCopyWith<_$DuplicateCheckOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SetLocationRequest _$SetLocationRequestFromJson(Map<String, dynamic> json) {
  return _SetLocationRequest.fromJson(json);
}

/// @nodoc
mixin _$SetLocationRequest {
  @JsonKey(name: 'geoLongitude')
  double get geoLongitude => throw _privateConstructorUsedError;
  @JsonKey(name: 'geoLatitude')
  double get geoLatitude => throw _privateConstructorUsedError;
  @JsonKey(name: 'locationName')
  String get locationName => throw _privateConstructorUsedError;

  /// Serializes this SetLocationRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SetLocationRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SetLocationRequestCopyWith<SetLocationRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SetLocationRequestCopyWith<$Res> {
  factory $SetLocationRequestCopyWith(
    SetLocationRequest value,
    $Res Function(SetLocationRequest) then,
  ) = _$SetLocationRequestCopyWithImpl<$Res, SetLocationRequest>;
  @useResult
  $Res call({
    @JsonKey(name: 'geoLongitude') double geoLongitude,
    @JsonKey(name: 'geoLatitude') double geoLatitude,
    @JsonKey(name: 'locationName') String locationName,
  });
}

/// @nodoc
class _$SetLocationRequestCopyWithImpl<$Res, $Val extends SetLocationRequest>
    implements $SetLocationRequestCopyWith<$Res> {
  _$SetLocationRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SetLocationRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? geoLongitude = null,
    Object? geoLatitude = null,
    Object? locationName = null,
  }) {
    return _then(
      _value.copyWith(
            geoLongitude: null == geoLongitude
                ? _value.geoLongitude
                : geoLongitude // ignore: cast_nullable_to_non_nullable
                      as double,
            geoLatitude: null == geoLatitude
                ? _value.geoLatitude
                : geoLatitude // ignore: cast_nullable_to_non_nullable
                      as double,
            locationName: null == locationName
                ? _value.locationName
                : locationName // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SetLocationRequestImplCopyWith<$Res>
    implements $SetLocationRequestCopyWith<$Res> {
  factory _$$SetLocationRequestImplCopyWith(
    _$SetLocationRequestImpl value,
    $Res Function(_$SetLocationRequestImpl) then,
  ) = __$$SetLocationRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'geoLongitude') double geoLongitude,
    @JsonKey(name: 'geoLatitude') double geoLatitude,
    @JsonKey(name: 'locationName') String locationName,
  });
}

/// @nodoc
class __$$SetLocationRequestImplCopyWithImpl<$Res>
    extends _$SetLocationRequestCopyWithImpl<$Res, _$SetLocationRequestImpl>
    implements _$$SetLocationRequestImplCopyWith<$Res> {
  __$$SetLocationRequestImplCopyWithImpl(
    _$SetLocationRequestImpl _value,
    $Res Function(_$SetLocationRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SetLocationRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? geoLongitude = null,
    Object? geoLatitude = null,
    Object? locationName = null,
  }) {
    return _then(
      _$SetLocationRequestImpl(
        geoLongitude: null == geoLongitude
            ? _value.geoLongitude
            : geoLongitude // ignore: cast_nullable_to_non_nullable
                  as double,
        geoLatitude: null == geoLatitude
            ? _value.geoLatitude
            : geoLatitude // ignore: cast_nullable_to_non_nullable
                  as double,
        locationName: null == locationName
            ? _value.locationName
            : locationName // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SetLocationRequestImpl implements _SetLocationRequest {
  const _$SetLocationRequestImpl({
    @JsonKey(name: 'geoLongitude') required this.geoLongitude,
    @JsonKey(name: 'geoLatitude') required this.geoLatitude,
    @JsonKey(name: 'locationName') required this.locationName,
  });

  factory _$SetLocationRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$SetLocationRequestImplFromJson(json);

  @override
  @JsonKey(name: 'geoLongitude')
  final double geoLongitude;
  @override
  @JsonKey(name: 'geoLatitude')
  final double geoLatitude;
  @override
  @JsonKey(name: 'locationName')
  final String locationName;

  @override
  String toString() {
    return 'SetLocationRequest(geoLongitude: $geoLongitude, geoLatitude: $geoLatitude, locationName: $locationName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SetLocationRequestImpl &&
            (identical(other.geoLongitude, geoLongitude) ||
                other.geoLongitude == geoLongitude) &&
            (identical(other.geoLatitude, geoLatitude) ||
                other.geoLatitude == geoLatitude) &&
            (identical(other.locationName, locationName) ||
                other.locationName == locationName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, geoLongitude, geoLatitude, locationName);

  /// Create a copy of SetLocationRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SetLocationRequestImplCopyWith<_$SetLocationRequestImpl> get copyWith =>
      __$$SetLocationRequestImplCopyWithImpl<_$SetLocationRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SetLocationRequestImplToJson(this);
  }
}

abstract class _SetLocationRequest implements SetLocationRequest {
  const factory _SetLocationRequest({
    @JsonKey(name: 'geoLongitude') required final double geoLongitude,
    @JsonKey(name: 'geoLatitude') required final double geoLatitude,
    @JsonKey(name: 'locationName') required final String locationName,
  }) = _$SetLocationRequestImpl;

  factory _SetLocationRequest.fromJson(Map<String, dynamic> json) =
      _$SetLocationRequestImpl.fromJson;

  @override
  @JsonKey(name: 'geoLongitude')
  double get geoLongitude;
  @override
  @JsonKey(name: 'geoLatitude')
  double get geoLatitude;
  @override
  @JsonKey(name: 'locationName')
  String get locationName;

  /// Create a copy of SetLocationRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SetLocationRequestImplCopyWith<_$SetLocationRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BatchDeleteRequest _$BatchDeleteRequestFromJson(Map<String, dynamic> json) {
  return _BatchDeleteRequest.fromJson(json);
}

/// @nodoc
mixin _$BatchDeleteRequest {
  List<String> get ids => throw _privateConstructorUsedError;

  /// Serializes this BatchDeleteRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BatchDeleteRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BatchDeleteRequestCopyWith<BatchDeleteRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BatchDeleteRequestCopyWith<$Res> {
  factory $BatchDeleteRequestCopyWith(
    BatchDeleteRequest value,
    $Res Function(BatchDeleteRequest) then,
  ) = _$BatchDeleteRequestCopyWithImpl<$Res, BatchDeleteRequest>;
  @useResult
  $Res call({List<String> ids});
}

/// @nodoc
class _$BatchDeleteRequestCopyWithImpl<$Res, $Val extends BatchDeleteRequest>
    implements $BatchDeleteRequestCopyWith<$Res> {
  _$BatchDeleteRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BatchDeleteRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? ids = null}) {
    return _then(
      _value.copyWith(
            ids: null == ids
                ? _value.ids
                : ids // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BatchDeleteRequestImplCopyWith<$Res>
    implements $BatchDeleteRequestCopyWith<$Res> {
  factory _$$BatchDeleteRequestImplCopyWith(
    _$BatchDeleteRequestImpl value,
    $Res Function(_$BatchDeleteRequestImpl) then,
  ) = __$$BatchDeleteRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<String> ids});
}

/// @nodoc
class __$$BatchDeleteRequestImplCopyWithImpl<$Res>
    extends _$BatchDeleteRequestCopyWithImpl<$Res, _$BatchDeleteRequestImpl>
    implements _$$BatchDeleteRequestImplCopyWith<$Res> {
  __$$BatchDeleteRequestImplCopyWithImpl(
    _$BatchDeleteRequestImpl _value,
    $Res Function(_$BatchDeleteRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BatchDeleteRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? ids = null}) {
    return _then(
      _$BatchDeleteRequestImpl(
        ids: null == ids
            ? _value._ids
            : ids // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BatchDeleteRequestImpl implements _BatchDeleteRequest {
  const _$BatchDeleteRequestImpl({final List<String> ids = const <String>[]})
    : _ids = ids;

  factory _$BatchDeleteRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$BatchDeleteRequestImplFromJson(json);

  final List<String> _ids;
  @override
  @JsonKey()
  List<String> get ids {
    if (_ids is EqualUnmodifiableListView) return _ids;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_ids);
  }

  @override
  String toString() {
    return 'BatchDeleteRequest(ids: $ids)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BatchDeleteRequestImpl &&
            const DeepCollectionEquality().equals(other._ids, _ids));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_ids));

  /// Create a copy of BatchDeleteRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BatchDeleteRequestImplCopyWith<_$BatchDeleteRequestImpl> get copyWith =>
      __$$BatchDeleteRequestImplCopyWithImpl<_$BatchDeleteRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$BatchDeleteRequestImplToJson(this);
  }
}

abstract class _BatchDeleteRequest implements BatchDeleteRequest {
  const factory _BatchDeleteRequest({final List<String> ids}) =
      _$BatchDeleteRequestImpl;

  factory _BatchDeleteRequest.fromJson(Map<String, dynamic> json) =
      _$BatchDeleteRequestImpl.fromJson;

  @override
  List<String> get ids;

  /// Create a copy of BatchDeleteRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BatchDeleteRequestImplCopyWith<_$BatchDeleteRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PictureOut _$PictureOutFromJson(Map<String, dynamic> json) {
  return _PictureOut.fromJson(json);
}

/// @nodoc
mixin _$PictureOut {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'transactionId')
  String get transactionId => throw _privateConstructorUsedError;
  @JsonKey(name: 'groupId')
  String get groupId => throw _privateConstructorUsedError;
  @JsonKey(name: 'storageBackend')
  String get storageBackend => throw _privateConstructorUsedError;
  @JsonKey(name: 'storagePath')
  String get storagePath => throw _privateConstructorUsedError;
  @JsonKey(name: 'originalFilename')
  String get originalFilename => throw _privateConstructorUsedError;
  @JsonKey(name: 'fileSize')
  String get fileSize => throw _privateConstructorUsedError;
  @JsonKey(name: 'mimeType')
  String get mimeType => throw _privateConstructorUsedError;
  bool get deleted => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this PictureOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PictureOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PictureOutCopyWith<PictureOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PictureOutCopyWith<$Res> {
  factory $PictureOutCopyWith(
    PictureOut value,
    $Res Function(PictureOut) then,
  ) = _$PictureOutCopyWithImpl<$Res, PictureOut>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'transactionId') String transactionId,
    @JsonKey(name: 'groupId') String groupId,
    @JsonKey(name: 'storageBackend') String storageBackend,
    @JsonKey(name: 'storagePath') String storagePath,
    @JsonKey(name: 'originalFilename') String originalFilename,
    @JsonKey(name: 'fileSize') String fileSize,
    @JsonKey(name: 'mimeType') String mimeType,
    bool deleted,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$PictureOutCopyWithImpl<$Res, $Val extends PictureOut>
    implements $PictureOutCopyWith<$Res> {
  _$PictureOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PictureOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? transactionId = null,
    Object? groupId = null,
    Object? storageBackend = null,
    Object? storagePath = null,
    Object? originalFilename = null,
    Object? fileSize = null,
    Object? mimeType = null,
    Object? deleted = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            transactionId: null == transactionId
                ? _value.transactionId
                : transactionId // ignore: cast_nullable_to_non_nullable
                      as String,
            groupId: null == groupId
                ? _value.groupId
                : groupId // ignore: cast_nullable_to_non_nullable
                      as String,
            storageBackend: null == storageBackend
                ? _value.storageBackend
                : storageBackend // ignore: cast_nullable_to_non_nullable
                      as String,
            storagePath: null == storagePath
                ? _value.storagePath
                : storagePath // ignore: cast_nullable_to_non_nullable
                      as String,
            originalFilename: null == originalFilename
                ? _value.originalFilename
                : originalFilename // ignore: cast_nullable_to_non_nullable
                      as String,
            fileSize: null == fileSize
                ? _value.fileSize
                : fileSize // ignore: cast_nullable_to_non_nullable
                      as String,
            mimeType: null == mimeType
                ? _value.mimeType
                : mimeType // ignore: cast_nullable_to_non_nullable
                      as String,
            deleted: null == deleted
                ? _value.deleted
                : deleted // ignore: cast_nullable_to_non_nullable
                      as bool,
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
abstract class _$$PictureOutImplCopyWith<$Res>
    implements $PictureOutCopyWith<$Res> {
  factory _$$PictureOutImplCopyWith(
    _$PictureOutImpl value,
    $Res Function(_$PictureOutImpl) then,
  ) = __$$PictureOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'transactionId') String transactionId,
    @JsonKey(name: 'groupId') String groupId,
    @JsonKey(name: 'storageBackend') String storageBackend,
    @JsonKey(name: 'storagePath') String storagePath,
    @JsonKey(name: 'originalFilename') String originalFilename,
    @JsonKey(name: 'fileSize') String fileSize,
    @JsonKey(name: 'mimeType') String mimeType,
    bool deleted,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$PictureOutImplCopyWithImpl<$Res>
    extends _$PictureOutCopyWithImpl<$Res, _$PictureOutImpl>
    implements _$$PictureOutImplCopyWith<$Res> {
  __$$PictureOutImplCopyWithImpl(
    _$PictureOutImpl _value,
    $Res Function(_$PictureOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PictureOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? transactionId = null,
    Object? groupId = null,
    Object? storageBackend = null,
    Object? storagePath = null,
    Object? originalFilename = null,
    Object? fileSize = null,
    Object? mimeType = null,
    Object? deleted = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$PictureOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        transactionId: null == transactionId
            ? _value.transactionId
            : transactionId // ignore: cast_nullable_to_non_nullable
                  as String,
        groupId: null == groupId
            ? _value.groupId
            : groupId // ignore: cast_nullable_to_non_nullable
                  as String,
        storageBackend: null == storageBackend
            ? _value.storageBackend
            : storageBackend // ignore: cast_nullable_to_non_nullable
                  as String,
        storagePath: null == storagePath
            ? _value.storagePath
            : storagePath // ignore: cast_nullable_to_non_nullable
                  as String,
        originalFilename: null == originalFilename
            ? _value.originalFilename
            : originalFilename // ignore: cast_nullable_to_non_nullable
                  as String,
        fileSize: null == fileSize
            ? _value.fileSize
            : fileSize // ignore: cast_nullable_to_non_nullable
                  as String,
        mimeType: null == mimeType
            ? _value.mimeType
            : mimeType // ignore: cast_nullable_to_non_nullable
                  as String,
        deleted: null == deleted
            ? _value.deleted
            : deleted // ignore: cast_nullable_to_non_nullable
                  as bool,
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
class _$PictureOutImpl implements _PictureOut {
  const _$PictureOutImpl({
    required this.id,
    @JsonKey(name: 'transactionId') required this.transactionId,
    @JsonKey(name: 'groupId') required this.groupId,
    @JsonKey(name: 'storageBackend') this.storageBackend = '',
    @JsonKey(name: 'storagePath') this.storagePath = '',
    @JsonKey(name: 'originalFilename') this.originalFilename = '',
    @JsonKey(name: 'fileSize') this.fileSize = '0',
    @JsonKey(name: 'mimeType') this.mimeType = '',
    this.deleted = false,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
  });

  factory _$PictureOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$PictureOutImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'transactionId')
  final String transactionId;
  @override
  @JsonKey(name: 'groupId')
  final String groupId;
  @override
  @JsonKey(name: 'storageBackend')
  final String storageBackend;
  @override
  @JsonKey(name: 'storagePath')
  final String storagePath;
  @override
  @JsonKey(name: 'originalFilename')
  final String originalFilename;
  @override
  @JsonKey(name: 'fileSize')
  final String fileSize;
  @override
  @JsonKey(name: 'mimeType')
  final String mimeType;
  @override
  @JsonKey()
  final bool deleted;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'PictureOut(id: $id, transactionId: $transactionId, groupId: $groupId, storageBackend: $storageBackend, storagePath: $storagePath, originalFilename: $originalFilename, fileSize: $fileSize, mimeType: $mimeType, deleted: $deleted, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PictureOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.transactionId, transactionId) ||
                other.transactionId == transactionId) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.storageBackend, storageBackend) ||
                other.storageBackend == storageBackend) &&
            (identical(other.storagePath, storagePath) ||
                other.storagePath == storagePath) &&
            (identical(other.originalFilename, originalFilename) ||
                other.originalFilename == originalFilename) &&
            (identical(other.fileSize, fileSize) ||
                other.fileSize == fileSize) &&
            (identical(other.mimeType, mimeType) ||
                other.mimeType == mimeType) &&
            (identical(other.deleted, deleted) || other.deleted == deleted) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    transactionId,
    groupId,
    storageBackend,
    storagePath,
    originalFilename,
    fileSize,
    mimeType,
    deleted,
    createdAt,
    updatedAt,
  );

  /// Create a copy of PictureOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PictureOutImplCopyWith<_$PictureOutImpl> get copyWith =>
      __$$PictureOutImplCopyWithImpl<_$PictureOutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PictureOutImplToJson(this);
  }
}

abstract class _PictureOut implements PictureOut {
  const factory _PictureOut({
    required final String id,
    @JsonKey(name: 'transactionId') required final String transactionId,
    @JsonKey(name: 'groupId') required final String groupId,
    @JsonKey(name: 'storageBackend') final String storageBackend,
    @JsonKey(name: 'storagePath') final String storagePath,
    @JsonKey(name: 'originalFilename') final String originalFilename,
    @JsonKey(name: 'fileSize') final String fileSize,
    @JsonKey(name: 'mimeType') final String mimeType,
    final bool deleted,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
  }) = _$PictureOutImpl;

  factory _PictureOut.fromJson(Map<String, dynamic> json) =
      _$PictureOutImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'transactionId')
  String get transactionId;
  @override
  @JsonKey(name: 'groupId')
  String get groupId;
  @override
  @JsonKey(name: 'storageBackend')
  String get storageBackend;
  @override
  @JsonKey(name: 'storagePath')
  String get storagePath;
  @override
  @JsonKey(name: 'originalFilename')
  String get originalFilename;
  @override
  @JsonKey(name: 'fileSize')
  String get fileSize;
  @override
  @JsonKey(name: 'mimeType')
  String get mimeType;
  @override
  bool get deleted;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;

  /// Create a copy of PictureOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PictureOutImplCopyWith<_$PictureOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ReceiptResult _$ReceiptResultFromJson(Map<String, dynamic> json) {
  return _ReceiptResult.fromJson(json);
}

/// @nodoc
mixin _$ReceiptResult {
  @JsonKey(name: 'amount')
  String get amount => throw _privateConstructorUsedError;
  @JsonKey(name: 'currency')
  String get currency => throw _privateConstructorUsedError;
  @JsonKey(name: 'merchant')
  String get merchant => throw _privateConstructorUsedError;
  @JsonKey(name: 'date')
  String get date => throw _privateConstructorUsedError;
  @JsonKey(name: 'categoryHint')
  String get categoryHint => throw _privateConstructorUsedError;
  @JsonKey(name: 'confidence')
  double get confidence => throw _privateConstructorUsedError;
  @JsonKey(name: 'taxAmount')
  String? get taxAmount => throw _privateConstructorUsedError;

  /// Serializes this ReceiptResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ReceiptResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReceiptResultCopyWith<ReceiptResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReceiptResultCopyWith<$Res> {
  factory $ReceiptResultCopyWith(
    ReceiptResult value,
    $Res Function(ReceiptResult) then,
  ) = _$ReceiptResultCopyWithImpl<$Res, ReceiptResult>;
  @useResult
  $Res call({
    @JsonKey(name: 'amount') String amount,
    @JsonKey(name: 'currency') String currency,
    @JsonKey(name: 'merchant') String merchant,
    @JsonKey(name: 'date') String date,
    @JsonKey(name: 'categoryHint') String categoryHint,
    @JsonKey(name: 'confidence') double confidence,
    @JsonKey(name: 'taxAmount') String? taxAmount,
  });
}

/// @nodoc
class _$ReceiptResultCopyWithImpl<$Res, $Val extends ReceiptResult>
    implements $ReceiptResultCopyWith<$Res> {
  _$ReceiptResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReceiptResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = null,
    Object? currency = null,
    Object? merchant = null,
    Object? date = null,
    Object? categoryHint = null,
    Object? confidence = null,
    Object? taxAmount = freezed,
  }) {
    return _then(
      _value.copyWith(
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as String,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            merchant: null == merchant
                ? _value.merchant
                : merchant // ignore: cast_nullable_to_non_nullable
                      as String,
            date: null == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as String,
            categoryHint: null == categoryHint
                ? _value.categoryHint
                : categoryHint // ignore: cast_nullable_to_non_nullable
                      as String,
            confidence: null == confidence
                ? _value.confidence
                : confidence // ignore: cast_nullable_to_non_nullable
                      as double,
            taxAmount: freezed == taxAmount
                ? _value.taxAmount
                : taxAmount // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ReceiptResultImplCopyWith<$Res>
    implements $ReceiptResultCopyWith<$Res> {
  factory _$$ReceiptResultImplCopyWith(
    _$ReceiptResultImpl value,
    $Res Function(_$ReceiptResultImpl) then,
  ) = __$$ReceiptResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'amount') String amount,
    @JsonKey(name: 'currency') String currency,
    @JsonKey(name: 'merchant') String merchant,
    @JsonKey(name: 'date') String date,
    @JsonKey(name: 'categoryHint') String categoryHint,
    @JsonKey(name: 'confidence') double confidence,
    @JsonKey(name: 'taxAmount') String? taxAmount,
  });
}

/// @nodoc
class __$$ReceiptResultImplCopyWithImpl<$Res>
    extends _$ReceiptResultCopyWithImpl<$Res, _$ReceiptResultImpl>
    implements _$$ReceiptResultImplCopyWith<$Res> {
  __$$ReceiptResultImplCopyWithImpl(
    _$ReceiptResultImpl _value,
    $Res Function(_$ReceiptResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReceiptResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? amount = null,
    Object? currency = null,
    Object? merchant = null,
    Object? date = null,
    Object? categoryHint = null,
    Object? confidence = null,
    Object? taxAmount = freezed,
  }) {
    return _then(
      _$ReceiptResultImpl(
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as String,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        merchant: null == merchant
            ? _value.merchant
            : merchant // ignore: cast_nullable_to_non_nullable
                  as String,
        date: null == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as String,
        categoryHint: null == categoryHint
            ? _value.categoryHint
            : categoryHint // ignore: cast_nullable_to_non_nullable
                  as String,
        confidence: null == confidence
            ? _value.confidence
            : confidence // ignore: cast_nullable_to_non_nullable
                  as double,
        taxAmount: freezed == taxAmount
            ? _value.taxAmount
            : taxAmount // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ReceiptResultImpl implements _ReceiptResult {
  const _$ReceiptResultImpl({
    @JsonKey(name: 'amount') this.amount = '0',
    @JsonKey(name: 'currency') this.currency = '',
    @JsonKey(name: 'merchant') this.merchant = '',
    @JsonKey(name: 'date') this.date = '',
    @JsonKey(name: 'categoryHint') this.categoryHint = '',
    @JsonKey(name: 'confidence') this.confidence = 0.0,
    @JsonKey(name: 'taxAmount') this.taxAmount,
  });

  factory _$ReceiptResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReceiptResultImplFromJson(json);

  @override
  @JsonKey(name: 'amount')
  final String amount;
  @override
  @JsonKey(name: 'currency')
  final String currency;
  @override
  @JsonKey(name: 'merchant')
  final String merchant;
  @override
  @JsonKey(name: 'date')
  final String date;
  @override
  @JsonKey(name: 'categoryHint')
  final String categoryHint;
  @override
  @JsonKey(name: 'confidence')
  final double confidence;
  @override
  @JsonKey(name: 'taxAmount')
  final String? taxAmount;

  @override
  String toString() {
    return 'ReceiptResult(amount: $amount, currency: $currency, merchant: $merchant, date: $date, categoryHint: $categoryHint, confidence: $confidence, taxAmount: $taxAmount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReceiptResultImpl &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.merchant, merchant) ||
                other.merchant == merchant) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.categoryHint, categoryHint) ||
                other.categoryHint == categoryHint) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence) &&
            (identical(other.taxAmount, taxAmount) ||
                other.taxAmount == taxAmount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    amount,
    currency,
    merchant,
    date,
    categoryHint,
    confidence,
    taxAmount,
  );

  /// Create a copy of ReceiptResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReceiptResultImplCopyWith<_$ReceiptResultImpl> get copyWith =>
      __$$ReceiptResultImplCopyWithImpl<_$ReceiptResultImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReceiptResultImplToJson(this);
  }
}

abstract class _ReceiptResult implements ReceiptResult {
  const factory _ReceiptResult({
    @JsonKey(name: 'amount') final String amount,
    @JsonKey(name: 'currency') final String currency,
    @JsonKey(name: 'merchant') final String merchant,
    @JsonKey(name: 'date') final String date,
    @JsonKey(name: 'categoryHint') final String categoryHint,
    @JsonKey(name: 'confidence') final double confidence,
    @JsonKey(name: 'taxAmount') final String? taxAmount,
  }) = _$ReceiptResultImpl;

  factory _ReceiptResult.fromJson(Map<String, dynamic> json) =
      _$ReceiptResultImpl.fromJson;

  @override
  @JsonKey(name: 'amount')
  String get amount;
  @override
  @JsonKey(name: 'currency')
  String get currency;
  @override
  @JsonKey(name: 'merchant')
  String get merchant;
  @override
  @JsonKey(name: 'date')
  String get date;
  @override
  @JsonKey(name: 'categoryHint')
  String get categoryHint;
  @override
  @JsonKey(name: 'confidence')
  double get confidence;
  @override
  @JsonKey(name: 'taxAmount')
  String? get taxAmount;

  /// Create a copy of ReceiptResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReceiptResultImplCopyWith<_$ReceiptResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BudgetCreate _$BudgetCreateFromJson(Map<String, dynamic> json) {
  return _BudgetCreate.fromJson(json);
}

/// @nodoc
mixin _$BudgetCreate {
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'categoryId')
  String? get categoryId => throw _privateConstructorUsedError;
  @JsonKey(name: 'walletId')
  String? get walletId => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  @JsonKey(name: 'periodStart')
  String get periodStart => throw _privateConstructorUsedError;
  @JsonKey(name: 'periodEnd')
  String get periodEnd => throw _privateConstructorUsedError;
  @JsonKey(name: 'repeatCycle')
  RepeatCycle get repeatCycle => throw _privateConstructorUsedError;
  @JsonKey(name: 'rollover')
  bool get rollover => throw _privateConstructorUsedError;

  /// Serializes this BudgetCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BudgetCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BudgetCreateCopyWith<BudgetCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BudgetCreateCopyWith<$Res> {
  factory $BudgetCreateCopyWith(
    BudgetCreate value,
    $Res Function(BudgetCreate) then,
  ) = _$BudgetCreateCopyWithImpl<$Res, BudgetCreate>;
  @useResult
  $Res call({
    String name,
    @JsonKey(name: 'categoryId') String? categoryId,
    @JsonKey(name: 'walletId') String? walletId,
    double amount,
    String currency,
    @JsonKey(name: 'periodStart') String periodStart,
    @JsonKey(name: 'periodEnd') String periodEnd,
    @JsonKey(name: 'repeatCycle') RepeatCycle repeatCycle,
    @JsonKey(name: 'rollover') bool rollover,
  });
}

/// @nodoc
class _$BudgetCreateCopyWithImpl<$Res, $Val extends BudgetCreate>
    implements $BudgetCreateCopyWith<$Res> {
  _$BudgetCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BudgetCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? categoryId = freezed,
    Object? walletId = freezed,
    Object? amount = null,
    Object? currency = null,
    Object? periodStart = null,
    Object? periodEnd = null,
    Object? repeatCycle = null,
    Object? rollover = null,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            walletId: freezed == walletId
                ? _value.walletId
                : walletId // ignore: cast_nullable_to_non_nullable
                      as String?,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as double,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            periodStart: null == periodStart
                ? _value.periodStart
                : periodStart // ignore: cast_nullable_to_non_nullable
                      as String,
            periodEnd: null == periodEnd
                ? _value.periodEnd
                : periodEnd // ignore: cast_nullable_to_non_nullable
                      as String,
            repeatCycle: null == repeatCycle
                ? _value.repeatCycle
                : repeatCycle // ignore: cast_nullable_to_non_nullable
                      as RepeatCycle,
            rollover: null == rollover
                ? _value.rollover
                : rollover // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BudgetCreateImplCopyWith<$Res>
    implements $BudgetCreateCopyWith<$Res> {
  factory _$$BudgetCreateImplCopyWith(
    _$BudgetCreateImpl value,
    $Res Function(_$BudgetCreateImpl) then,
  ) = __$$BudgetCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    @JsonKey(name: 'categoryId') String? categoryId,
    @JsonKey(name: 'walletId') String? walletId,
    double amount,
    String currency,
    @JsonKey(name: 'periodStart') String periodStart,
    @JsonKey(name: 'periodEnd') String periodEnd,
    @JsonKey(name: 'repeatCycle') RepeatCycle repeatCycle,
    @JsonKey(name: 'rollover') bool rollover,
  });
}

/// @nodoc
class __$$BudgetCreateImplCopyWithImpl<$Res>
    extends _$BudgetCreateCopyWithImpl<$Res, _$BudgetCreateImpl>
    implements _$$BudgetCreateImplCopyWith<$Res> {
  __$$BudgetCreateImplCopyWithImpl(
    _$BudgetCreateImpl _value,
    $Res Function(_$BudgetCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BudgetCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? categoryId = freezed,
    Object? walletId = freezed,
    Object? amount = null,
    Object? currency = null,
    Object? periodStart = null,
    Object? periodEnd = null,
    Object? repeatCycle = null,
    Object? rollover = null,
  }) {
    return _then(
      _$BudgetCreateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        walletId: freezed == walletId
            ? _value.walletId
            : walletId // ignore: cast_nullable_to_non_nullable
                  as String?,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        periodStart: null == periodStart
            ? _value.periodStart
            : periodStart // ignore: cast_nullable_to_non_nullable
                  as String,
        periodEnd: null == periodEnd
            ? _value.periodEnd
            : periodEnd // ignore: cast_nullable_to_non_nullable
                  as String,
        repeatCycle: null == repeatCycle
            ? _value.repeatCycle
            : repeatCycle // ignore: cast_nullable_to_non_nullable
                  as RepeatCycle,
        rollover: null == rollover
            ? _value.rollover
            : rollover // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BudgetCreateImpl implements _BudgetCreate {
  const _$BudgetCreateImpl({
    required this.name,
    @JsonKey(name: 'categoryId') this.categoryId,
    @JsonKey(name: 'walletId') this.walletId,
    required this.amount,
    required this.currency,
    @JsonKey(name: 'periodStart') required this.periodStart,
    @JsonKey(name: 'periodEnd') required this.periodEnd,
    @JsonKey(name: 'repeatCycle') required this.repeatCycle,
    @JsonKey(name: 'rollover') required this.rollover,
  });

  factory _$BudgetCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$BudgetCreateImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey(name: 'categoryId')
  final String? categoryId;
  @override
  @JsonKey(name: 'walletId')
  final String? walletId;
  @override
  final double amount;
  @override
  final String currency;
  @override
  @JsonKey(name: 'periodStart')
  final String periodStart;
  @override
  @JsonKey(name: 'periodEnd')
  final String periodEnd;
  @override
  @JsonKey(name: 'repeatCycle')
  final RepeatCycle repeatCycle;
  @override
  @JsonKey(name: 'rollover')
  final bool rollover;

  @override
  String toString() {
    return 'BudgetCreate(name: $name, categoryId: $categoryId, walletId: $walletId, amount: $amount, currency: $currency, periodStart: $periodStart, periodEnd: $periodEnd, repeatCycle: $repeatCycle, rollover: $rollover)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BudgetCreateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.walletId, walletId) ||
                other.walletId == walletId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.periodStart, periodStart) ||
                other.periodStart == periodStart) &&
            (identical(other.periodEnd, periodEnd) ||
                other.periodEnd == periodEnd) &&
            (identical(other.repeatCycle, repeatCycle) ||
                other.repeatCycle == repeatCycle) &&
            (identical(other.rollover, rollover) ||
                other.rollover == rollover));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    categoryId,
    walletId,
    amount,
    currency,
    periodStart,
    periodEnd,
    repeatCycle,
    rollover,
  );

  /// Create a copy of BudgetCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BudgetCreateImplCopyWith<_$BudgetCreateImpl> get copyWith =>
      __$$BudgetCreateImplCopyWithImpl<_$BudgetCreateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BudgetCreateImplToJson(this);
  }
}

abstract class _BudgetCreate implements BudgetCreate {
  const factory _BudgetCreate({
    required final String name,
    @JsonKey(name: 'categoryId') final String? categoryId,
    @JsonKey(name: 'walletId') final String? walletId,
    required final double amount,
    required final String currency,
    @JsonKey(name: 'periodStart') required final String periodStart,
    @JsonKey(name: 'periodEnd') required final String periodEnd,
    @JsonKey(name: 'repeatCycle') required final RepeatCycle repeatCycle,
    @JsonKey(name: 'rollover') required final bool rollover,
  }) = _$BudgetCreateImpl;

  factory _BudgetCreate.fromJson(Map<String, dynamic> json) =
      _$BudgetCreateImpl.fromJson;

  @override
  String get name;
  @override
  @JsonKey(name: 'categoryId')
  String? get categoryId;
  @override
  @JsonKey(name: 'walletId')
  String? get walletId;
  @override
  double get amount;
  @override
  String get currency;
  @override
  @JsonKey(name: 'periodStart')
  String get periodStart;
  @override
  @JsonKey(name: 'periodEnd')
  String get periodEnd;
  @override
  @JsonKey(name: 'repeatCycle')
  RepeatCycle get repeatCycle;
  @override
  @JsonKey(name: 'rollover')
  bool get rollover;

  /// Create a copy of BudgetCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BudgetCreateImplCopyWith<_$BudgetCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BudgetUpdate _$BudgetUpdateFromJson(Map<String, dynamic> json) {
  return _BudgetUpdate.fromJson(json);
}

/// @nodoc
mixin _$BudgetUpdate {
  String? get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'categoryId')
  String? get categoryId => throw _privateConstructorUsedError;
  @JsonKey(name: 'walletId')
  String? get walletId => throw _privateConstructorUsedError;
  double? get amount => throw _privateConstructorUsedError;
  String? get currency => throw _privateConstructorUsedError;
  @JsonKey(name: 'periodStart')
  String? get periodStart => throw _privateConstructorUsedError;
  @JsonKey(name: 'periodEnd')
  String? get periodEnd => throw _privateConstructorUsedError;
  @JsonKey(name: 'repeatCycle')
  RepeatCycle? get repeatCycle => throw _privateConstructorUsedError;
  @JsonKey(name: 'rollover')
  bool? get rollover => throw _privateConstructorUsedError;

  /// Serializes this BudgetUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BudgetUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BudgetUpdateCopyWith<BudgetUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BudgetUpdateCopyWith<$Res> {
  factory $BudgetUpdateCopyWith(
    BudgetUpdate value,
    $Res Function(BudgetUpdate) then,
  ) = _$BudgetUpdateCopyWithImpl<$Res, BudgetUpdate>;
  @useResult
  $Res call({
    String? name,
    @JsonKey(name: 'categoryId') String? categoryId,
    @JsonKey(name: 'walletId') String? walletId,
    double? amount,
    String? currency,
    @JsonKey(name: 'periodStart') String? periodStart,
    @JsonKey(name: 'periodEnd') String? periodEnd,
    @JsonKey(name: 'repeatCycle') RepeatCycle? repeatCycle,
    @JsonKey(name: 'rollover') bool? rollover,
  });
}

/// @nodoc
class _$BudgetUpdateCopyWithImpl<$Res, $Val extends BudgetUpdate>
    implements $BudgetUpdateCopyWith<$Res> {
  _$BudgetUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BudgetUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? categoryId = freezed,
    Object? walletId = freezed,
    Object? amount = freezed,
    Object? currency = freezed,
    Object? periodStart = freezed,
    Object? periodEnd = freezed,
    Object? repeatCycle = freezed,
    Object? rollover = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            walletId: freezed == walletId
                ? _value.walletId
                : walletId // ignore: cast_nullable_to_non_nullable
                      as String?,
            amount: freezed == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as double?,
            currency: freezed == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String?,
            periodStart: freezed == periodStart
                ? _value.periodStart
                : periodStart // ignore: cast_nullable_to_non_nullable
                      as String?,
            periodEnd: freezed == periodEnd
                ? _value.periodEnd
                : periodEnd // ignore: cast_nullable_to_non_nullable
                      as String?,
            repeatCycle: freezed == repeatCycle
                ? _value.repeatCycle
                : repeatCycle // ignore: cast_nullable_to_non_nullable
                      as RepeatCycle?,
            rollover: freezed == rollover
                ? _value.rollover
                : rollover // ignore: cast_nullable_to_non_nullable
                      as bool?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BudgetUpdateImplCopyWith<$Res>
    implements $BudgetUpdateCopyWith<$Res> {
  factory _$$BudgetUpdateImplCopyWith(
    _$BudgetUpdateImpl value,
    $Res Function(_$BudgetUpdateImpl) then,
  ) = __$$BudgetUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? name,
    @JsonKey(name: 'categoryId') String? categoryId,
    @JsonKey(name: 'walletId') String? walletId,
    double? amount,
    String? currency,
    @JsonKey(name: 'periodStart') String? periodStart,
    @JsonKey(name: 'periodEnd') String? periodEnd,
    @JsonKey(name: 'repeatCycle') RepeatCycle? repeatCycle,
    @JsonKey(name: 'rollover') bool? rollover,
  });
}

/// @nodoc
class __$$BudgetUpdateImplCopyWithImpl<$Res>
    extends _$BudgetUpdateCopyWithImpl<$Res, _$BudgetUpdateImpl>
    implements _$$BudgetUpdateImplCopyWith<$Res> {
  __$$BudgetUpdateImplCopyWithImpl(
    _$BudgetUpdateImpl _value,
    $Res Function(_$BudgetUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BudgetUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? categoryId = freezed,
    Object? walletId = freezed,
    Object? amount = freezed,
    Object? currency = freezed,
    Object? periodStart = freezed,
    Object? periodEnd = freezed,
    Object? repeatCycle = freezed,
    Object? rollover = freezed,
  }) {
    return _then(
      _$BudgetUpdateImpl(
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        walletId: freezed == walletId
            ? _value.walletId
            : walletId // ignore: cast_nullable_to_non_nullable
                  as String?,
        amount: freezed == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double?,
        currency: freezed == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String?,
        periodStart: freezed == periodStart
            ? _value.periodStart
            : periodStart // ignore: cast_nullable_to_non_nullable
                  as String?,
        periodEnd: freezed == periodEnd
            ? _value.periodEnd
            : periodEnd // ignore: cast_nullable_to_non_nullable
                  as String?,
        repeatCycle: freezed == repeatCycle
            ? _value.repeatCycle
            : repeatCycle // ignore: cast_nullable_to_non_nullable
                  as RepeatCycle?,
        rollover: freezed == rollover
            ? _value.rollover
            : rollover // ignore: cast_nullable_to_non_nullable
                  as bool?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BudgetUpdateImpl implements _BudgetUpdate {
  const _$BudgetUpdateImpl({
    this.name,
    @JsonKey(name: 'categoryId') this.categoryId,
    @JsonKey(name: 'walletId') this.walletId,
    this.amount,
    this.currency,
    @JsonKey(name: 'periodStart') this.periodStart,
    @JsonKey(name: 'periodEnd') this.periodEnd,
    @JsonKey(name: 'repeatCycle') this.repeatCycle,
    @JsonKey(name: 'rollover') this.rollover,
  });

  factory _$BudgetUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$BudgetUpdateImplFromJson(json);

  @override
  final String? name;
  @override
  @JsonKey(name: 'categoryId')
  final String? categoryId;
  @override
  @JsonKey(name: 'walletId')
  final String? walletId;
  @override
  final double? amount;
  @override
  final String? currency;
  @override
  @JsonKey(name: 'periodStart')
  final String? periodStart;
  @override
  @JsonKey(name: 'periodEnd')
  final String? periodEnd;
  @override
  @JsonKey(name: 'repeatCycle')
  final RepeatCycle? repeatCycle;
  @override
  @JsonKey(name: 'rollover')
  final bool? rollover;

  @override
  String toString() {
    return 'BudgetUpdate(name: $name, categoryId: $categoryId, walletId: $walletId, amount: $amount, currency: $currency, periodStart: $periodStart, periodEnd: $periodEnd, repeatCycle: $repeatCycle, rollover: $rollover)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BudgetUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.walletId, walletId) ||
                other.walletId == walletId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.periodStart, periodStart) ||
                other.periodStart == periodStart) &&
            (identical(other.periodEnd, periodEnd) ||
                other.periodEnd == periodEnd) &&
            (identical(other.repeatCycle, repeatCycle) ||
                other.repeatCycle == repeatCycle) &&
            (identical(other.rollover, rollover) ||
                other.rollover == rollover));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    categoryId,
    walletId,
    amount,
    currency,
    periodStart,
    periodEnd,
    repeatCycle,
    rollover,
  );

  /// Create a copy of BudgetUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BudgetUpdateImplCopyWith<_$BudgetUpdateImpl> get copyWith =>
      __$$BudgetUpdateImplCopyWithImpl<_$BudgetUpdateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BudgetUpdateImplToJson(this);
  }
}

abstract class _BudgetUpdate implements BudgetUpdate {
  const factory _BudgetUpdate({
    final String? name,
    @JsonKey(name: 'categoryId') final String? categoryId,
    @JsonKey(name: 'walletId') final String? walletId,
    final double? amount,
    final String? currency,
    @JsonKey(name: 'periodStart') final String? periodStart,
    @JsonKey(name: 'periodEnd') final String? periodEnd,
    @JsonKey(name: 'repeatCycle') final RepeatCycle? repeatCycle,
    @JsonKey(name: 'rollover') final bool? rollover,
  }) = _$BudgetUpdateImpl;

  factory _BudgetUpdate.fromJson(Map<String, dynamic> json) =
      _$BudgetUpdateImpl.fromJson;

  @override
  String? get name;
  @override
  @JsonKey(name: 'categoryId')
  String? get categoryId;
  @override
  @JsonKey(name: 'walletId')
  String? get walletId;
  @override
  double? get amount;
  @override
  String? get currency;
  @override
  @JsonKey(name: 'periodStart')
  String? get periodStart;
  @override
  @JsonKey(name: 'periodEnd')
  String? get periodEnd;
  @override
  @JsonKey(name: 'repeatCycle')
  RepeatCycle? get repeatCycle;
  @override
  @JsonKey(name: 'rollover')
  bool? get rollover;

  /// Create a copy of BudgetUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BudgetUpdateImplCopyWith<_$BudgetUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BudgetOut _$BudgetOutFromJson(Map<String, dynamic> json) {
  return _BudgetOut.fromJson(json);
}

/// @nodoc
mixin _$BudgetOut {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'groupId')
  String get groupId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'categoryId')
  String? get categoryId => throw _privateConstructorUsedError;
  @JsonKey(name: 'walletId')
  String? get walletId => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  @JsonKey(name: 'periodStart')
  String get periodStart => throw _privateConstructorUsedError;
  @JsonKey(name: 'periodEnd')
  String get periodEnd => throw _privateConstructorUsedError;
  @JsonKey(name: 'repeatCycle')
  RepeatCycle get repeatCycle => throw _privateConstructorUsedError;
  @JsonKey(name: 'rollover')
  bool get rollover => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this BudgetOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BudgetOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BudgetOutCopyWith<BudgetOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BudgetOutCopyWith<$Res> {
  factory $BudgetOutCopyWith(BudgetOut value, $Res Function(BudgetOut) then) =
      _$BudgetOutCopyWithImpl<$Res, BudgetOut>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'groupId') String groupId,
    String name,
    @JsonKey(name: 'categoryId') String? categoryId,
    @JsonKey(name: 'walletId') String? walletId,
    double amount,
    String currency,
    @JsonKey(name: 'periodStart') String periodStart,
    @JsonKey(name: 'periodEnd') String periodEnd,
    @JsonKey(name: 'repeatCycle') RepeatCycle repeatCycle,
    @JsonKey(name: 'rollover') bool rollover,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$BudgetOutCopyWithImpl<$Res, $Val extends BudgetOut>
    implements $BudgetOutCopyWith<$Res> {
  _$BudgetOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BudgetOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? groupId = null,
    Object? name = null,
    Object? categoryId = freezed,
    Object? walletId = freezed,
    Object? amount = null,
    Object? currency = null,
    Object? periodStart = null,
    Object? periodEnd = null,
    Object? repeatCycle = null,
    Object? rollover = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            groupId: null == groupId
                ? _value.groupId
                : groupId // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            walletId: freezed == walletId
                ? _value.walletId
                : walletId // ignore: cast_nullable_to_non_nullable
                      as String?,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as double,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            periodStart: null == periodStart
                ? _value.periodStart
                : periodStart // ignore: cast_nullable_to_non_nullable
                      as String,
            periodEnd: null == periodEnd
                ? _value.periodEnd
                : periodEnd // ignore: cast_nullable_to_non_nullable
                      as String,
            repeatCycle: null == repeatCycle
                ? _value.repeatCycle
                : repeatCycle // ignore: cast_nullable_to_non_nullable
                      as RepeatCycle,
            rollover: null == rollover
                ? _value.rollover
                : rollover // ignore: cast_nullable_to_non_nullable
                      as bool,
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
abstract class _$$BudgetOutImplCopyWith<$Res>
    implements $BudgetOutCopyWith<$Res> {
  factory _$$BudgetOutImplCopyWith(
    _$BudgetOutImpl value,
    $Res Function(_$BudgetOutImpl) then,
  ) = __$$BudgetOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'groupId') String groupId,
    String name,
    @JsonKey(name: 'categoryId') String? categoryId,
    @JsonKey(name: 'walletId') String? walletId,
    double amount,
    String currency,
    @JsonKey(name: 'periodStart') String periodStart,
    @JsonKey(name: 'periodEnd') String periodEnd,
    @JsonKey(name: 'repeatCycle') RepeatCycle repeatCycle,
    @JsonKey(name: 'rollover') bool rollover,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$BudgetOutImplCopyWithImpl<$Res>
    extends _$BudgetOutCopyWithImpl<$Res, _$BudgetOutImpl>
    implements _$$BudgetOutImplCopyWith<$Res> {
  __$$BudgetOutImplCopyWithImpl(
    _$BudgetOutImpl _value,
    $Res Function(_$BudgetOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BudgetOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? groupId = null,
    Object? name = null,
    Object? categoryId = freezed,
    Object? walletId = freezed,
    Object? amount = null,
    Object? currency = null,
    Object? periodStart = null,
    Object? periodEnd = null,
    Object? repeatCycle = null,
    Object? rollover = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$BudgetOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        groupId: null == groupId
            ? _value.groupId
            : groupId // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        walletId: freezed == walletId
            ? _value.walletId
            : walletId // ignore: cast_nullable_to_non_nullable
                  as String?,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        periodStart: null == periodStart
            ? _value.periodStart
            : periodStart // ignore: cast_nullable_to_non_nullable
                  as String,
        periodEnd: null == periodEnd
            ? _value.periodEnd
            : periodEnd // ignore: cast_nullable_to_non_nullable
                  as String,
        repeatCycle: null == repeatCycle
            ? _value.repeatCycle
            : repeatCycle // ignore: cast_nullable_to_non_nullable
                  as RepeatCycle,
        rollover: null == rollover
            ? _value.rollover
            : rollover // ignore: cast_nullable_to_non_nullable
                  as bool,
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
class _$BudgetOutImpl implements _BudgetOut {
  const _$BudgetOutImpl({
    required this.id,
    @JsonKey(name: 'groupId') required this.groupId,
    required this.name,
    @JsonKey(name: 'categoryId') this.categoryId,
    @JsonKey(name: 'walletId') this.walletId,
    required this.amount,
    required this.currency,
    @JsonKey(name: 'periodStart') required this.periodStart,
    @JsonKey(name: 'periodEnd') required this.periodEnd,
    @JsonKey(name: 'repeatCycle') required this.repeatCycle,
    @JsonKey(name: 'rollover') required this.rollover,
    this.createdAt,
    this.updatedAt,
  });

  factory _$BudgetOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$BudgetOutImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'groupId')
  final String groupId;
  @override
  final String name;
  @override
  @JsonKey(name: 'categoryId')
  final String? categoryId;
  @override
  @JsonKey(name: 'walletId')
  final String? walletId;
  @override
  final double amount;
  @override
  final String currency;
  @override
  @JsonKey(name: 'periodStart')
  final String periodStart;
  @override
  @JsonKey(name: 'periodEnd')
  final String periodEnd;
  @override
  @JsonKey(name: 'repeatCycle')
  final RepeatCycle repeatCycle;
  @override
  @JsonKey(name: 'rollover')
  final bool rollover;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'BudgetOut(id: $id, groupId: $groupId, name: $name, categoryId: $categoryId, walletId: $walletId, amount: $amount, currency: $currency, periodStart: $periodStart, periodEnd: $periodEnd, repeatCycle: $repeatCycle, rollover: $rollover, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BudgetOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.walletId, walletId) ||
                other.walletId == walletId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.periodStart, periodStart) ||
                other.periodStart == periodStart) &&
            (identical(other.periodEnd, periodEnd) ||
                other.periodEnd == periodEnd) &&
            (identical(other.repeatCycle, repeatCycle) ||
                other.repeatCycle == repeatCycle) &&
            (identical(other.rollover, rollover) ||
                other.rollover == rollover) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    groupId,
    name,
    categoryId,
    walletId,
    amount,
    currency,
    periodStart,
    periodEnd,
    repeatCycle,
    rollover,
    createdAt,
    updatedAt,
  );

  /// Create a copy of BudgetOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BudgetOutImplCopyWith<_$BudgetOutImpl> get copyWith =>
      __$$BudgetOutImplCopyWithImpl<_$BudgetOutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BudgetOutImplToJson(this);
  }
}

abstract class _BudgetOut implements BudgetOut {
  const factory _BudgetOut({
    required final String id,
    @JsonKey(name: 'groupId') required final String groupId,
    required final String name,
    @JsonKey(name: 'categoryId') final String? categoryId,
    @JsonKey(name: 'walletId') final String? walletId,
    required final double amount,
    required final String currency,
    @JsonKey(name: 'periodStart') required final String periodStart,
    @JsonKey(name: 'periodEnd') required final String periodEnd,
    @JsonKey(name: 'repeatCycle') required final RepeatCycle repeatCycle,
    @JsonKey(name: 'rollover') required final bool rollover,
    final DateTime? createdAt,
    final DateTime? updatedAt,
  }) = _$BudgetOutImpl;

  factory _BudgetOut.fromJson(Map<String, dynamic> json) =
      _$BudgetOutImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'groupId')
  String get groupId;
  @override
  String get name;
  @override
  @JsonKey(name: 'categoryId')
  String? get categoryId;
  @override
  @JsonKey(name: 'walletId')
  String? get walletId;
  @override
  double get amount;
  @override
  String get currency;
  @override
  @JsonKey(name: 'periodStart')
  String get periodStart;
  @override
  @JsonKey(name: 'periodEnd')
  String get periodEnd;
  @override
  @JsonKey(name: 'repeatCycle')
  RepeatCycle get repeatCycle;
  @override
  @JsonKey(name: 'rollover')
  bool get rollover;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of BudgetOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BudgetOutImplCopyWith<_$BudgetOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BudgetProgressOut _$BudgetProgressOutFromJson(Map<String, dynamic> json) {
  return _BudgetProgressOut.fromJson(json);
}

/// @nodoc
mixin _$BudgetProgressOut {
  @JsonKey(name: 'spent')
  String get spent => throw _privateConstructorUsedError;
  @JsonKey(name: 'limit')
  String get limit => throw _privateConstructorUsedError;
  @JsonKey(name: 'percent')
  double get percent => throw _privateConstructorUsedError;
  @JsonKey(name: 'remaining')
  String get remaining => throw _privateConstructorUsedError;
  @JsonKey(name: 'currency')
  String get currency => throw _privateConstructorUsedError;
  @JsonKey(name: 'periodStart')
  String get periodStart => throw _privateConstructorUsedError;
  @JsonKey(name: 'periodEnd')
  String get periodEnd => throw _privateConstructorUsedError;

  /// Serializes this BudgetProgressOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BudgetProgressOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BudgetProgressOutCopyWith<BudgetProgressOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BudgetProgressOutCopyWith<$Res> {
  factory $BudgetProgressOutCopyWith(
    BudgetProgressOut value,
    $Res Function(BudgetProgressOut) then,
  ) = _$BudgetProgressOutCopyWithImpl<$Res, BudgetProgressOut>;
  @useResult
  $Res call({
    @JsonKey(name: 'spent') String spent,
    @JsonKey(name: 'limit') String limit,
    @JsonKey(name: 'percent') double percent,
    @JsonKey(name: 'remaining') String remaining,
    @JsonKey(name: 'currency') String currency,
    @JsonKey(name: 'periodStart') String periodStart,
    @JsonKey(name: 'periodEnd') String periodEnd,
  });
}

/// @nodoc
class _$BudgetProgressOutCopyWithImpl<$Res, $Val extends BudgetProgressOut>
    implements $BudgetProgressOutCopyWith<$Res> {
  _$BudgetProgressOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BudgetProgressOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? spent = null,
    Object? limit = null,
    Object? percent = null,
    Object? remaining = null,
    Object? currency = null,
    Object? periodStart = null,
    Object? periodEnd = null,
  }) {
    return _then(
      _value.copyWith(
            spent: null == spent
                ? _value.spent
                : spent // ignore: cast_nullable_to_non_nullable
                      as String,
            limit: null == limit
                ? _value.limit
                : limit // ignore: cast_nullable_to_non_nullable
                      as String,
            percent: null == percent
                ? _value.percent
                : percent // ignore: cast_nullable_to_non_nullable
                      as double,
            remaining: null == remaining
                ? _value.remaining
                : remaining // ignore: cast_nullable_to_non_nullable
                      as String,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            periodStart: null == periodStart
                ? _value.periodStart
                : periodStart // ignore: cast_nullable_to_non_nullable
                      as String,
            periodEnd: null == periodEnd
                ? _value.periodEnd
                : periodEnd // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BudgetProgressOutImplCopyWith<$Res>
    implements $BudgetProgressOutCopyWith<$Res> {
  factory _$$BudgetProgressOutImplCopyWith(
    _$BudgetProgressOutImpl value,
    $Res Function(_$BudgetProgressOutImpl) then,
  ) = __$$BudgetProgressOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'spent') String spent,
    @JsonKey(name: 'limit') String limit,
    @JsonKey(name: 'percent') double percent,
    @JsonKey(name: 'remaining') String remaining,
    @JsonKey(name: 'currency') String currency,
    @JsonKey(name: 'periodStart') String periodStart,
    @JsonKey(name: 'periodEnd') String periodEnd,
  });
}

/// @nodoc
class __$$BudgetProgressOutImplCopyWithImpl<$Res>
    extends _$BudgetProgressOutCopyWithImpl<$Res, _$BudgetProgressOutImpl>
    implements _$$BudgetProgressOutImplCopyWith<$Res> {
  __$$BudgetProgressOutImplCopyWithImpl(
    _$BudgetProgressOutImpl _value,
    $Res Function(_$BudgetProgressOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BudgetProgressOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? spent = null,
    Object? limit = null,
    Object? percent = null,
    Object? remaining = null,
    Object? currency = null,
    Object? periodStart = null,
    Object? periodEnd = null,
  }) {
    return _then(
      _$BudgetProgressOutImpl(
        spent: null == spent
            ? _value.spent
            : spent // ignore: cast_nullable_to_non_nullable
                  as String,
        limit: null == limit
            ? _value.limit
            : limit // ignore: cast_nullable_to_non_nullable
                  as String,
        percent: null == percent
            ? _value.percent
            : percent // ignore: cast_nullable_to_non_nullable
                  as double,
        remaining: null == remaining
            ? _value.remaining
            : remaining // ignore: cast_nullable_to_non_nullable
                  as String,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        periodStart: null == periodStart
            ? _value.periodStart
            : periodStart // ignore: cast_nullable_to_non_nullable
                  as String,
        periodEnd: null == periodEnd
            ? _value.periodEnd
            : periodEnd // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BudgetProgressOutImpl implements _BudgetProgressOut {
  const _$BudgetProgressOutImpl({
    @JsonKey(name: 'spent') required this.spent,
    @JsonKey(name: 'limit') required this.limit,
    @JsonKey(name: 'percent') required this.percent,
    @JsonKey(name: 'remaining') required this.remaining,
    @JsonKey(name: 'currency') required this.currency,
    @JsonKey(name: 'periodStart') required this.periodStart,
    @JsonKey(name: 'periodEnd') required this.periodEnd,
  });

  factory _$BudgetProgressOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$BudgetProgressOutImplFromJson(json);

  @override
  @JsonKey(name: 'spent')
  final String spent;
  @override
  @JsonKey(name: 'limit')
  final String limit;
  @override
  @JsonKey(name: 'percent')
  final double percent;
  @override
  @JsonKey(name: 'remaining')
  final String remaining;
  @override
  @JsonKey(name: 'currency')
  final String currency;
  @override
  @JsonKey(name: 'periodStart')
  final String periodStart;
  @override
  @JsonKey(name: 'periodEnd')
  final String periodEnd;

  @override
  String toString() {
    return 'BudgetProgressOut(spent: $spent, limit: $limit, percent: $percent, remaining: $remaining, currency: $currency, periodStart: $periodStart, periodEnd: $periodEnd)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BudgetProgressOutImpl &&
            (identical(other.spent, spent) || other.spent == spent) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.percent, percent) || other.percent == percent) &&
            (identical(other.remaining, remaining) ||
                other.remaining == remaining) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.periodStart, periodStart) ||
                other.periodStart == periodStart) &&
            (identical(other.periodEnd, periodEnd) ||
                other.periodEnd == periodEnd));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    spent,
    limit,
    percent,
    remaining,
    currency,
    periodStart,
    periodEnd,
  );

  /// Create a copy of BudgetProgressOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BudgetProgressOutImplCopyWith<_$BudgetProgressOutImpl> get copyWith =>
      __$$BudgetProgressOutImplCopyWithImpl<_$BudgetProgressOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$BudgetProgressOutImplToJson(this);
  }
}

abstract class _BudgetProgressOut implements BudgetProgressOut {
  const factory _BudgetProgressOut({
    @JsonKey(name: 'spent') required final String spent,
    @JsonKey(name: 'limit') required final String limit,
    @JsonKey(name: 'percent') required final double percent,
    @JsonKey(name: 'remaining') required final String remaining,
    @JsonKey(name: 'currency') required final String currency,
    @JsonKey(name: 'periodStart') required final String periodStart,
    @JsonKey(name: 'periodEnd') required final String periodEnd,
  }) = _$BudgetProgressOutImpl;

  factory _BudgetProgressOut.fromJson(Map<String, dynamic> json) =
      _$BudgetProgressOutImpl.fromJson;

  @override
  @JsonKey(name: 'spent')
  String get spent;
  @override
  @JsonKey(name: 'limit')
  String get limit;
  @override
  @JsonKey(name: 'percent')
  double get percent;
  @override
  @JsonKey(name: 'remaining')
  String get remaining;
  @override
  @JsonKey(name: 'currency')
  String get currency;
  @override
  @JsonKey(name: 'periodStart')
  String get periodStart;
  @override
  @JsonKey(name: 'periodEnd')
  String get periodEnd;

  /// Create a copy of BudgetProgressOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BudgetProgressOutImplCopyWith<_$BudgetProgressOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ExchangeRateOut _$ExchangeRateOutFromJson(Map<String, dynamic> json) {
  return _ExchangeRateOut.fromJson(json);
}

/// @nodoc
mixin _$ExchangeRateOut {
  @JsonKey(name: 'from_currency')
  String get fromCurrency => throw _privateConstructorUsedError;
  @JsonKey(name: 'to_currency')
  String get toCurrency => throw _privateConstructorUsedError;
  String get rate => throw _privateConstructorUsedError;
  @JsonKey(name: 'source_name')
  String get sourceName => throw _privateConstructorUsedError;
  @JsonKey(name: 'fetched_at_ms')
  int get fetchedAtMs => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_custom')
  bool get isCustom => throw _privateConstructorUsedError;

  /// Serializes this ExchangeRateOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ExchangeRateOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExchangeRateOutCopyWith<ExchangeRateOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExchangeRateOutCopyWith<$Res> {
  factory $ExchangeRateOutCopyWith(
    ExchangeRateOut value,
    $Res Function(ExchangeRateOut) then,
  ) = _$ExchangeRateOutCopyWithImpl<$Res, ExchangeRateOut>;
  @useResult
  $Res call({
    @JsonKey(name: 'from_currency') String fromCurrency,
    @JsonKey(name: 'to_currency') String toCurrency,
    String rate,
    @JsonKey(name: 'source_name') String sourceName,
    @JsonKey(name: 'fetched_at_ms') int fetchedAtMs,
    @JsonKey(name: 'is_custom') bool isCustom,
  });
}

/// @nodoc
class _$ExchangeRateOutCopyWithImpl<$Res, $Val extends ExchangeRateOut>
    implements $ExchangeRateOutCopyWith<$Res> {
  _$ExchangeRateOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExchangeRateOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fromCurrency = null,
    Object? toCurrency = null,
    Object? rate = null,
    Object? sourceName = null,
    Object? fetchedAtMs = null,
    Object? isCustom = null,
  }) {
    return _then(
      _value.copyWith(
            fromCurrency: null == fromCurrency
                ? _value.fromCurrency
                : fromCurrency // ignore: cast_nullable_to_non_nullable
                      as String,
            toCurrency: null == toCurrency
                ? _value.toCurrency
                : toCurrency // ignore: cast_nullable_to_non_nullable
                      as String,
            rate: null == rate
                ? _value.rate
                : rate // ignore: cast_nullable_to_non_nullable
                      as String,
            sourceName: null == sourceName
                ? _value.sourceName
                : sourceName // ignore: cast_nullable_to_non_nullable
                      as String,
            fetchedAtMs: null == fetchedAtMs
                ? _value.fetchedAtMs
                : fetchedAtMs // ignore: cast_nullable_to_non_nullable
                      as int,
            isCustom: null == isCustom
                ? _value.isCustom
                : isCustom // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ExchangeRateOutImplCopyWith<$Res>
    implements $ExchangeRateOutCopyWith<$Res> {
  factory _$$ExchangeRateOutImplCopyWith(
    _$ExchangeRateOutImpl value,
    $Res Function(_$ExchangeRateOutImpl) then,
  ) = __$$ExchangeRateOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'from_currency') String fromCurrency,
    @JsonKey(name: 'to_currency') String toCurrency,
    String rate,
    @JsonKey(name: 'source_name') String sourceName,
    @JsonKey(name: 'fetched_at_ms') int fetchedAtMs,
    @JsonKey(name: 'is_custom') bool isCustom,
  });
}

/// @nodoc
class __$$ExchangeRateOutImplCopyWithImpl<$Res>
    extends _$ExchangeRateOutCopyWithImpl<$Res, _$ExchangeRateOutImpl>
    implements _$$ExchangeRateOutImplCopyWith<$Res> {
  __$$ExchangeRateOutImplCopyWithImpl(
    _$ExchangeRateOutImpl _value,
    $Res Function(_$ExchangeRateOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ExchangeRateOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fromCurrency = null,
    Object? toCurrency = null,
    Object? rate = null,
    Object? sourceName = null,
    Object? fetchedAtMs = null,
    Object? isCustom = null,
  }) {
    return _then(
      _$ExchangeRateOutImpl(
        fromCurrency: null == fromCurrency
            ? _value.fromCurrency
            : fromCurrency // ignore: cast_nullable_to_non_nullable
                  as String,
        toCurrency: null == toCurrency
            ? _value.toCurrency
            : toCurrency // ignore: cast_nullable_to_non_nullable
                  as String,
        rate: null == rate
            ? _value.rate
            : rate // ignore: cast_nullable_to_non_nullable
                  as String,
        sourceName: null == sourceName
            ? _value.sourceName
            : sourceName // ignore: cast_nullable_to_non_nullable
                  as String,
        fetchedAtMs: null == fetchedAtMs
            ? _value.fetchedAtMs
            : fetchedAtMs // ignore: cast_nullable_to_non_nullable
                  as int,
        isCustom: null == isCustom
            ? _value.isCustom
            : isCustom // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ExchangeRateOutImpl implements _ExchangeRateOut {
  const _$ExchangeRateOutImpl({
    @JsonKey(name: 'from_currency') required this.fromCurrency,
    @JsonKey(name: 'to_currency') required this.toCurrency,
    required this.rate,
    @JsonKey(name: 'source_name') required this.sourceName,
    @JsonKey(name: 'fetched_at_ms') required this.fetchedAtMs,
    @JsonKey(name: 'is_custom') required this.isCustom,
  });

  factory _$ExchangeRateOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExchangeRateOutImplFromJson(json);

  @override
  @JsonKey(name: 'from_currency')
  final String fromCurrency;
  @override
  @JsonKey(name: 'to_currency')
  final String toCurrency;
  @override
  final String rate;
  @override
  @JsonKey(name: 'source_name')
  final String sourceName;
  @override
  @JsonKey(name: 'fetched_at_ms')
  final int fetchedAtMs;
  @override
  @JsonKey(name: 'is_custom')
  final bool isCustom;

  @override
  String toString() {
    return 'ExchangeRateOut(fromCurrency: $fromCurrency, toCurrency: $toCurrency, rate: $rate, sourceName: $sourceName, fetchedAtMs: $fetchedAtMs, isCustom: $isCustom)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExchangeRateOutImpl &&
            (identical(other.fromCurrency, fromCurrency) ||
                other.fromCurrency == fromCurrency) &&
            (identical(other.toCurrency, toCurrency) ||
                other.toCurrency == toCurrency) &&
            (identical(other.rate, rate) || other.rate == rate) &&
            (identical(other.sourceName, sourceName) ||
                other.sourceName == sourceName) &&
            (identical(other.fetchedAtMs, fetchedAtMs) ||
                other.fetchedAtMs == fetchedAtMs) &&
            (identical(other.isCustom, isCustom) ||
                other.isCustom == isCustom));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    fromCurrency,
    toCurrency,
    rate,
    sourceName,
    fetchedAtMs,
    isCustom,
  );

  /// Create a copy of ExchangeRateOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExchangeRateOutImplCopyWith<_$ExchangeRateOutImpl> get copyWith =>
      __$$ExchangeRateOutImplCopyWithImpl<_$ExchangeRateOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ExchangeRateOutImplToJson(this);
  }
}

abstract class _ExchangeRateOut implements ExchangeRateOut {
  const factory _ExchangeRateOut({
    @JsonKey(name: 'from_currency') required final String fromCurrency,
    @JsonKey(name: 'to_currency') required final String toCurrency,
    required final String rate,
    @JsonKey(name: 'source_name') required final String sourceName,
    @JsonKey(name: 'fetched_at_ms') required final int fetchedAtMs,
    @JsonKey(name: 'is_custom') required final bool isCustom,
  }) = _$ExchangeRateOutImpl;

  factory _ExchangeRateOut.fromJson(Map<String, dynamic> json) =
      _$ExchangeRateOutImpl.fromJson;

  @override
  @JsonKey(name: 'from_currency')
  String get fromCurrency;
  @override
  @JsonKey(name: 'to_currency')
  String get toCurrency;
  @override
  String get rate;
  @override
  @JsonKey(name: 'source_name')
  String get sourceName;
  @override
  @JsonKey(name: 'fetched_at_ms')
  int get fetchedAtMs;
  @override
  @JsonKey(name: 'is_custom')
  bool get isCustom;

  /// Create a copy of ExchangeRateOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExchangeRateOutImplCopyWith<_$ExchangeRateOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RateFetchResult _$RateFetchResultFromJson(Map<String, dynamic> json) {
  return _RateFetchResult.fromJson(json);
}

/// @nodoc
mixin _$RateFetchResult {
  String get source => throw _privateConstructorUsedError;
  int get count => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;

  /// Serializes this RateFetchResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RateFetchResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RateFetchResultCopyWith<RateFetchResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RateFetchResultCopyWith<$Res> {
  factory $RateFetchResultCopyWith(
    RateFetchResult value,
    $Res Function(RateFetchResult) then,
  ) = _$RateFetchResultCopyWithImpl<$Res, RateFetchResult>;
  @useResult
  $Res call({String source, int count, String? error});
}

/// @nodoc
class _$RateFetchResultCopyWithImpl<$Res, $Val extends RateFetchResult>
    implements $RateFetchResultCopyWith<$Res> {
  _$RateFetchResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RateFetchResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? source = null,
    Object? count = null,
    Object? error = freezed,
  }) {
    return _then(
      _value.copyWith(
            source: null == source
                ? _value.source
                : source // ignore: cast_nullable_to_non_nullable
                      as String,
            count: null == count
                ? _value.count
                : count // ignore: cast_nullable_to_non_nullable
                      as int,
            error: freezed == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RateFetchResultImplCopyWith<$Res>
    implements $RateFetchResultCopyWith<$Res> {
  factory _$$RateFetchResultImplCopyWith(
    _$RateFetchResultImpl value,
    $Res Function(_$RateFetchResultImpl) then,
  ) = __$$RateFetchResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String source, int count, String? error});
}

/// @nodoc
class __$$RateFetchResultImplCopyWithImpl<$Res>
    extends _$RateFetchResultCopyWithImpl<$Res, _$RateFetchResultImpl>
    implements _$$RateFetchResultImplCopyWith<$Res> {
  __$$RateFetchResultImplCopyWithImpl(
    _$RateFetchResultImpl _value,
    $Res Function(_$RateFetchResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RateFetchResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? source = null,
    Object? count = null,
    Object? error = freezed,
  }) {
    return _then(
      _$RateFetchResultImpl(
        source: null == source
            ? _value.source
            : source // ignore: cast_nullable_to_non_nullable
                  as String,
        count: null == count
            ? _value.count
            : count // ignore: cast_nullable_to_non_nullable
                  as int,
        error: freezed == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RateFetchResultImpl implements _RateFetchResult {
  const _$RateFetchResultImpl({
    required this.source,
    required this.count,
    this.error,
  });

  factory _$RateFetchResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$RateFetchResultImplFromJson(json);

  @override
  final String source;
  @override
  final int count;
  @override
  final String? error;

  @override
  String toString() {
    return 'RateFetchResult(source: $source, count: $count, error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RateFetchResultImpl &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.error, error) || other.error == error));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, source, count, error);

  /// Create a copy of RateFetchResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RateFetchResultImplCopyWith<_$RateFetchResultImpl> get copyWith =>
      __$$RateFetchResultImplCopyWithImpl<_$RateFetchResultImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$RateFetchResultImplToJson(this);
  }
}

abstract class _RateFetchResult implements RateFetchResult {
  const factory _RateFetchResult({
    required final String source,
    required final int count,
    final String? error,
  }) = _$RateFetchResultImpl;

  factory _RateFetchResult.fromJson(Map<String, dynamic> json) =
      _$RateFetchResultImpl.fromJson;

  @override
  String get source;
  @override
  int get count;
  @override
  String? get error;

  /// Create a copy of RateFetchResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RateFetchResultImplCopyWith<_$RateFetchResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SetExchangeRateRequest _$SetExchangeRateRequestFromJson(
  Map<String, dynamic> json,
) {
  return _SetExchangeRateRequest.fromJson(json);
}

/// @nodoc
mixin _$SetExchangeRateRequest {
  String get rate => throw _privateConstructorUsedError;

  /// Serializes this SetExchangeRateRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SetExchangeRateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SetExchangeRateRequestCopyWith<SetExchangeRateRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SetExchangeRateRequestCopyWith<$Res> {
  factory $SetExchangeRateRequestCopyWith(
    SetExchangeRateRequest value,
    $Res Function(SetExchangeRateRequest) then,
  ) = _$SetExchangeRateRequestCopyWithImpl<$Res, SetExchangeRateRequest>;
  @useResult
  $Res call({String rate});
}

/// @nodoc
class _$SetExchangeRateRequestCopyWithImpl<
  $Res,
  $Val extends SetExchangeRateRequest
>
    implements $SetExchangeRateRequestCopyWith<$Res> {
  _$SetExchangeRateRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SetExchangeRateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? rate = null}) {
    return _then(
      _value.copyWith(
            rate: null == rate
                ? _value.rate
                : rate // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SetExchangeRateRequestImplCopyWith<$Res>
    implements $SetExchangeRateRequestCopyWith<$Res> {
  factory _$$SetExchangeRateRequestImplCopyWith(
    _$SetExchangeRateRequestImpl value,
    $Res Function(_$SetExchangeRateRequestImpl) then,
  ) = __$$SetExchangeRateRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String rate});
}

/// @nodoc
class __$$SetExchangeRateRequestImplCopyWithImpl<$Res>
    extends
        _$SetExchangeRateRequestCopyWithImpl<$Res, _$SetExchangeRateRequestImpl>
    implements _$$SetExchangeRateRequestImplCopyWith<$Res> {
  __$$SetExchangeRateRequestImplCopyWithImpl(
    _$SetExchangeRateRequestImpl _value,
    $Res Function(_$SetExchangeRateRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SetExchangeRateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? rate = null}) {
    return _then(
      _$SetExchangeRateRequestImpl(
        rate: null == rate
            ? _value.rate
            : rate // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SetExchangeRateRequestImpl implements _SetExchangeRateRequest {
  const _$SetExchangeRateRequestImpl({required this.rate});

  factory _$SetExchangeRateRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$SetExchangeRateRequestImplFromJson(json);

  @override
  final String rate;

  @override
  String toString() {
    return 'SetExchangeRateRequest(rate: $rate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SetExchangeRateRequestImpl &&
            (identical(other.rate, rate) || other.rate == rate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, rate);

  /// Create a copy of SetExchangeRateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SetExchangeRateRequestImplCopyWith<_$SetExchangeRateRequestImpl>
  get copyWith =>
      __$$SetExchangeRateRequestImplCopyWithImpl<_$SetExchangeRateRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SetExchangeRateRequestImplToJson(this);
  }
}

abstract class _SetExchangeRateRequest implements SetExchangeRateRequest {
  const factory _SetExchangeRateRequest({required final String rate}) =
      _$SetExchangeRateRequestImpl;

  factory _SetExchangeRateRequest.fromJson(Map<String, dynamic> json) =
      _$SetExchangeRateRequestImpl.fromJson;

  @override
  String get rate;

  /// Create a copy of SetExchangeRateRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SetExchangeRateRequestImplCopyWith<_$SetExchangeRateRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ExchangeRateHistoryQuery _$ExchangeRateHistoryQueryFromJson(
  Map<String, dynamic> json,
) {
  return _ExchangeRateHistoryQuery.fromJson(json);
}

/// @nodoc
mixin _$ExchangeRateHistoryQuery {
  @JsonKey(name: 'fromCurrency')
  String get fromCurrency => throw _privateConstructorUsedError;
  @JsonKey(name: 'toCurrency')
  String get toCurrency => throw _privateConstructorUsedError;
  ExchangeRateHistoryRange get range => throw _privateConstructorUsedError;

  /// Serializes this ExchangeRateHistoryQuery to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ExchangeRateHistoryQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExchangeRateHistoryQueryCopyWith<ExchangeRateHistoryQuery> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExchangeRateHistoryQueryCopyWith<$Res> {
  factory $ExchangeRateHistoryQueryCopyWith(
    ExchangeRateHistoryQuery value,
    $Res Function(ExchangeRateHistoryQuery) then,
  ) = _$ExchangeRateHistoryQueryCopyWithImpl<$Res, ExchangeRateHistoryQuery>;
  @useResult
  $Res call({
    @JsonKey(name: 'fromCurrency') String fromCurrency,
    @JsonKey(name: 'toCurrency') String toCurrency,
    ExchangeRateHistoryRange range,
  });
}

/// @nodoc
class _$ExchangeRateHistoryQueryCopyWithImpl<
  $Res,
  $Val extends ExchangeRateHistoryQuery
>
    implements $ExchangeRateHistoryQueryCopyWith<$Res> {
  _$ExchangeRateHistoryQueryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExchangeRateHistoryQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fromCurrency = null,
    Object? toCurrency = null,
    Object? range = null,
  }) {
    return _then(
      _value.copyWith(
            fromCurrency: null == fromCurrency
                ? _value.fromCurrency
                : fromCurrency // ignore: cast_nullable_to_non_nullable
                      as String,
            toCurrency: null == toCurrency
                ? _value.toCurrency
                : toCurrency // ignore: cast_nullable_to_non_nullable
                      as String,
            range: null == range
                ? _value.range
                : range // ignore: cast_nullable_to_non_nullable
                      as ExchangeRateHistoryRange,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ExchangeRateHistoryQueryImplCopyWith<$Res>
    implements $ExchangeRateHistoryQueryCopyWith<$Res> {
  factory _$$ExchangeRateHistoryQueryImplCopyWith(
    _$ExchangeRateHistoryQueryImpl value,
    $Res Function(_$ExchangeRateHistoryQueryImpl) then,
  ) = __$$ExchangeRateHistoryQueryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'fromCurrency') String fromCurrency,
    @JsonKey(name: 'toCurrency') String toCurrency,
    ExchangeRateHistoryRange range,
  });
}

/// @nodoc
class __$$ExchangeRateHistoryQueryImplCopyWithImpl<$Res>
    extends
        _$ExchangeRateHistoryQueryCopyWithImpl<
          $Res,
          _$ExchangeRateHistoryQueryImpl
        >
    implements _$$ExchangeRateHistoryQueryImplCopyWith<$Res> {
  __$$ExchangeRateHistoryQueryImplCopyWithImpl(
    _$ExchangeRateHistoryQueryImpl _value,
    $Res Function(_$ExchangeRateHistoryQueryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ExchangeRateHistoryQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fromCurrency = null,
    Object? toCurrency = null,
    Object? range = null,
  }) {
    return _then(
      _$ExchangeRateHistoryQueryImpl(
        fromCurrency: null == fromCurrency
            ? _value.fromCurrency
            : fromCurrency // ignore: cast_nullable_to_non_nullable
                  as String,
        toCurrency: null == toCurrency
            ? _value.toCurrency
            : toCurrency // ignore: cast_nullable_to_non_nullable
                  as String,
        range: null == range
            ? _value.range
            : range // ignore: cast_nullable_to_non_nullable
                  as ExchangeRateHistoryRange,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ExchangeRateHistoryQueryImpl extends _ExchangeRateHistoryQuery {
  const _$ExchangeRateHistoryQueryImpl({
    @JsonKey(name: 'fromCurrency') required this.fromCurrency,
    @JsonKey(name: 'toCurrency') required this.toCurrency,
    this.range = ExchangeRateHistoryRange.d7,
  }) : super._();

  factory _$ExchangeRateHistoryQueryImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExchangeRateHistoryQueryImplFromJson(json);

  @override
  @JsonKey(name: 'fromCurrency')
  final String fromCurrency;
  @override
  @JsonKey(name: 'toCurrency')
  final String toCurrency;
  @override
  @JsonKey()
  final ExchangeRateHistoryRange range;

  @override
  String toString() {
    return 'ExchangeRateHistoryQuery(fromCurrency: $fromCurrency, toCurrency: $toCurrency, range: $range)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExchangeRateHistoryQueryImpl &&
            (identical(other.fromCurrency, fromCurrency) ||
                other.fromCurrency == fromCurrency) &&
            (identical(other.toCurrency, toCurrency) ||
                other.toCurrency == toCurrency) &&
            (identical(other.range, range) || other.range == range));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, fromCurrency, toCurrency, range);

  /// Create a copy of ExchangeRateHistoryQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExchangeRateHistoryQueryImplCopyWith<_$ExchangeRateHistoryQueryImpl>
  get copyWith =>
      __$$ExchangeRateHistoryQueryImplCopyWithImpl<
        _$ExchangeRateHistoryQueryImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ExchangeRateHistoryQueryImplToJson(this);
  }
}

abstract class _ExchangeRateHistoryQuery extends ExchangeRateHistoryQuery {
  const factory _ExchangeRateHistoryQuery({
    @JsonKey(name: 'fromCurrency') required final String fromCurrency,
    @JsonKey(name: 'toCurrency') required final String toCurrency,
    final ExchangeRateHistoryRange range,
  }) = _$ExchangeRateHistoryQueryImpl;
  const _ExchangeRateHistoryQuery._() : super._();

  factory _ExchangeRateHistoryQuery.fromJson(Map<String, dynamic> json) =
      _$ExchangeRateHistoryQueryImpl.fromJson;

  @override
  @JsonKey(name: 'fromCurrency')
  String get fromCurrency;
  @override
  @JsonKey(name: 'toCurrency')
  String get toCurrency;
  @override
  ExchangeRateHistoryRange get range;

  /// Create a copy of ExchangeRateHistoryQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExchangeRateHistoryQueryImplCopyWith<_$ExchangeRateHistoryQueryImpl>
  get copyWith => throw _privateConstructorUsedError;
}

RateHistoryOut _$RateHistoryOutFromJson(Map<String, dynamic> json) {
  return _RateHistoryOut.fromJson(json);
}

/// @nodoc
mixin _$RateHistoryOut {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _flexibleIntFromJson)
  int get rate => throw _privateConstructorUsedError;
  @JsonKey(name: 'sourceName')
  String get sourceName => throw _privateConstructorUsedError;
  @JsonKey(name: 'fetchedAtMs', fromJson: _flexibleIntFromJson)
  int get fetchedAtMs => throw _privateConstructorUsedError;
  @JsonKey(name: 'deltaPct')
  double get deltaPct => throw _privateConstructorUsedError;

  /// Serializes this RateHistoryOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RateHistoryOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RateHistoryOutCopyWith<RateHistoryOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RateHistoryOutCopyWith<$Res> {
  factory $RateHistoryOutCopyWith(
    RateHistoryOut value,
    $Res Function(RateHistoryOut) then,
  ) = _$RateHistoryOutCopyWithImpl<$Res, RateHistoryOut>;
  @useResult
  $Res call({
    String id,
    @JsonKey(fromJson: _flexibleIntFromJson) int rate,
    @JsonKey(name: 'sourceName') String sourceName,
    @JsonKey(name: 'fetchedAtMs', fromJson: _flexibleIntFromJson)
    int fetchedAtMs,
    @JsonKey(name: 'deltaPct') double deltaPct,
  });
}

/// @nodoc
class _$RateHistoryOutCopyWithImpl<$Res, $Val extends RateHistoryOut>
    implements $RateHistoryOutCopyWith<$Res> {
  _$RateHistoryOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RateHistoryOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? rate = null,
    Object? sourceName = null,
    Object? fetchedAtMs = null,
    Object? deltaPct = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            rate: null == rate
                ? _value.rate
                : rate // ignore: cast_nullable_to_non_nullable
                      as int,
            sourceName: null == sourceName
                ? _value.sourceName
                : sourceName // ignore: cast_nullable_to_non_nullable
                      as String,
            fetchedAtMs: null == fetchedAtMs
                ? _value.fetchedAtMs
                : fetchedAtMs // ignore: cast_nullable_to_non_nullable
                      as int,
            deltaPct: null == deltaPct
                ? _value.deltaPct
                : deltaPct // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RateHistoryOutImplCopyWith<$Res>
    implements $RateHistoryOutCopyWith<$Res> {
  factory _$$RateHistoryOutImplCopyWith(
    _$RateHistoryOutImpl value,
    $Res Function(_$RateHistoryOutImpl) then,
  ) = __$$RateHistoryOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(fromJson: _flexibleIntFromJson) int rate,
    @JsonKey(name: 'sourceName') String sourceName,
    @JsonKey(name: 'fetchedAtMs', fromJson: _flexibleIntFromJson)
    int fetchedAtMs,
    @JsonKey(name: 'deltaPct') double deltaPct,
  });
}

/// @nodoc
class __$$RateHistoryOutImplCopyWithImpl<$Res>
    extends _$RateHistoryOutCopyWithImpl<$Res, _$RateHistoryOutImpl>
    implements _$$RateHistoryOutImplCopyWith<$Res> {
  __$$RateHistoryOutImplCopyWithImpl(
    _$RateHistoryOutImpl _value,
    $Res Function(_$RateHistoryOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RateHistoryOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? rate = null,
    Object? sourceName = null,
    Object? fetchedAtMs = null,
    Object? deltaPct = null,
  }) {
    return _then(
      _$RateHistoryOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        rate: null == rate
            ? _value.rate
            : rate // ignore: cast_nullable_to_non_nullable
                  as int,
        sourceName: null == sourceName
            ? _value.sourceName
            : sourceName // ignore: cast_nullable_to_non_nullable
                  as String,
        fetchedAtMs: null == fetchedAtMs
            ? _value.fetchedAtMs
            : fetchedAtMs // ignore: cast_nullable_to_non_nullable
                  as int,
        deltaPct: null == deltaPct
            ? _value.deltaPct
            : deltaPct // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RateHistoryOutImpl implements _RateHistoryOut {
  const _$RateHistoryOutImpl({
    required this.id,
    @JsonKey(fromJson: _flexibleIntFromJson) required this.rate,
    @JsonKey(name: 'sourceName') required this.sourceName,
    @JsonKey(name: 'fetchedAtMs', fromJson: _flexibleIntFromJson)
    required this.fetchedAtMs,
    @JsonKey(name: 'deltaPct') required this.deltaPct,
  });

  factory _$RateHistoryOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$RateHistoryOutImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(fromJson: _flexibleIntFromJson)
  final int rate;
  @override
  @JsonKey(name: 'sourceName')
  final String sourceName;
  @override
  @JsonKey(name: 'fetchedAtMs', fromJson: _flexibleIntFromJson)
  final int fetchedAtMs;
  @override
  @JsonKey(name: 'deltaPct')
  final double deltaPct;

  @override
  String toString() {
    return 'RateHistoryOut(id: $id, rate: $rate, sourceName: $sourceName, fetchedAtMs: $fetchedAtMs, deltaPct: $deltaPct)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RateHistoryOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.rate, rate) || other.rate == rate) &&
            (identical(other.sourceName, sourceName) ||
                other.sourceName == sourceName) &&
            (identical(other.fetchedAtMs, fetchedAtMs) ||
                other.fetchedAtMs == fetchedAtMs) &&
            (identical(other.deltaPct, deltaPct) ||
                other.deltaPct == deltaPct));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, rate, sourceName, fetchedAtMs, deltaPct);

  /// Create a copy of RateHistoryOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RateHistoryOutImplCopyWith<_$RateHistoryOutImpl> get copyWith =>
      __$$RateHistoryOutImplCopyWithImpl<_$RateHistoryOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$RateHistoryOutImplToJson(this);
  }
}

abstract class _RateHistoryOut implements RateHistoryOut {
  const factory _RateHistoryOut({
    required final String id,
    @JsonKey(fromJson: _flexibleIntFromJson) required final int rate,
    @JsonKey(name: 'sourceName') required final String sourceName,
    @JsonKey(name: 'fetchedAtMs', fromJson: _flexibleIntFromJson)
    required final int fetchedAtMs,
    @JsonKey(name: 'deltaPct') required final double deltaPct,
  }) = _$RateHistoryOutImpl;

  factory _RateHistoryOut.fromJson(Map<String, dynamic> json) =
      _$RateHistoryOutImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(fromJson: _flexibleIntFromJson)
  int get rate;
  @override
  @JsonKey(name: 'sourceName')
  String get sourceName;
  @override
  @JsonKey(name: 'fetchedAtMs', fromJson: _flexibleIntFromJson)
  int get fetchedAtMs;
  @override
  @JsonKey(name: 'deltaPct')
  double get deltaPct;

  /// Create a copy of RateHistoryOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RateHistoryOutImplCopyWith<_$RateHistoryOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ParsedRowOut _$ParsedRowOutFromJson(Map<String, dynamic> json) {
  return _ParsedRowOut.fromJson(json);
}

/// @nodoc
mixin _$ParsedRowOut {
  @JsonKey(readValue: _parsedRowValue)
  int get date => throw _privateConstructorUsedError;
  @JsonKey(readValue: _parsedRowValue)
  double get amount => throw _privateConstructorUsedError;
  @JsonKey(readValue: _parsedRowValue)
  String get currency => throw _privateConstructorUsedError;
  @JsonKey(readValue: _parsedRowValue)
  String get description => throw _privateConstructorUsedError;
  @JsonKey(readValue: _parsedRowValue)
  String get type => throw _privateConstructorUsedError;
  @JsonKey(readValue: _parsedRowValue)
  String get hash => throw _privateConstructorUsedError;
  @JsonKey(readValue: _parsedRowValue)
  String get comment => throw _privateConstructorUsedError;
  @JsonKey(readValue: _parsedRowValue)
  String get categoryName => throw _privateConstructorUsedError;

  /// Serializes this ParsedRowOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ParsedRowOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ParsedRowOutCopyWith<ParsedRowOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ParsedRowOutCopyWith<$Res> {
  factory $ParsedRowOutCopyWith(
    ParsedRowOut value,
    $Res Function(ParsedRowOut) then,
  ) = _$ParsedRowOutCopyWithImpl<$Res, ParsedRowOut>;
  @useResult
  $Res call({
    @JsonKey(readValue: _parsedRowValue) int date,
    @JsonKey(readValue: _parsedRowValue) double amount,
    @JsonKey(readValue: _parsedRowValue) String currency,
    @JsonKey(readValue: _parsedRowValue) String description,
    @JsonKey(readValue: _parsedRowValue) String type,
    @JsonKey(readValue: _parsedRowValue) String hash,
    @JsonKey(readValue: _parsedRowValue) String comment,
    @JsonKey(readValue: _parsedRowValue) String categoryName,
  });
}

/// @nodoc
class _$ParsedRowOutCopyWithImpl<$Res, $Val extends ParsedRowOut>
    implements $ParsedRowOutCopyWith<$Res> {
  _$ParsedRowOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ParsedRowOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? amount = null,
    Object? currency = null,
    Object? description = null,
    Object? type = null,
    Object? hash = null,
    Object? comment = null,
    Object? categoryName = null,
  }) {
    return _then(
      _value.copyWith(
            date: null == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as int,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as double,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            hash: null == hash
                ? _value.hash
                : hash // ignore: cast_nullable_to_non_nullable
                      as String,
            comment: null == comment
                ? _value.comment
                : comment // ignore: cast_nullable_to_non_nullable
                      as String,
            categoryName: null == categoryName
                ? _value.categoryName
                : categoryName // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ParsedRowOutImplCopyWith<$Res>
    implements $ParsedRowOutCopyWith<$Res> {
  factory _$$ParsedRowOutImplCopyWith(
    _$ParsedRowOutImpl value,
    $Res Function(_$ParsedRowOutImpl) then,
  ) = __$$ParsedRowOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(readValue: _parsedRowValue) int date,
    @JsonKey(readValue: _parsedRowValue) double amount,
    @JsonKey(readValue: _parsedRowValue) String currency,
    @JsonKey(readValue: _parsedRowValue) String description,
    @JsonKey(readValue: _parsedRowValue) String type,
    @JsonKey(readValue: _parsedRowValue) String hash,
    @JsonKey(readValue: _parsedRowValue) String comment,
    @JsonKey(readValue: _parsedRowValue) String categoryName,
  });
}

/// @nodoc
class __$$ParsedRowOutImplCopyWithImpl<$Res>
    extends _$ParsedRowOutCopyWithImpl<$Res, _$ParsedRowOutImpl>
    implements _$$ParsedRowOutImplCopyWith<$Res> {
  __$$ParsedRowOutImplCopyWithImpl(
    _$ParsedRowOutImpl _value,
    $Res Function(_$ParsedRowOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ParsedRowOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? amount = null,
    Object? currency = null,
    Object? description = null,
    Object? type = null,
    Object? hash = null,
    Object? comment = null,
    Object? categoryName = null,
  }) {
    return _then(
      _$ParsedRowOutImpl(
        date: null == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as int,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        hash: null == hash
            ? _value.hash
            : hash // ignore: cast_nullable_to_non_nullable
                  as String,
        comment: null == comment
            ? _value.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String,
        categoryName: null == categoryName
            ? _value.categoryName
            : categoryName // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ParsedRowOutImpl implements _ParsedRowOut {
  const _$ParsedRowOutImpl({
    @JsonKey(readValue: _parsedRowValue) required this.date,
    @JsonKey(readValue: _parsedRowValue) required this.amount,
    @JsonKey(readValue: _parsedRowValue) this.currency = '',
    @JsonKey(readValue: _parsedRowValue) this.description = '',
    @JsonKey(readValue: _parsedRowValue) this.type = '',
    @JsonKey(readValue: _parsedRowValue) this.hash = '',
    @JsonKey(readValue: _parsedRowValue) this.comment = '',
    @JsonKey(readValue: _parsedRowValue) this.categoryName = '',
  });

  factory _$ParsedRowOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$ParsedRowOutImplFromJson(json);

  @override
  @JsonKey(readValue: _parsedRowValue)
  final int date;
  @override
  @JsonKey(readValue: _parsedRowValue)
  final double amount;
  @override
  @JsonKey(readValue: _parsedRowValue)
  final String currency;
  @override
  @JsonKey(readValue: _parsedRowValue)
  final String description;
  @override
  @JsonKey(readValue: _parsedRowValue)
  final String type;
  @override
  @JsonKey(readValue: _parsedRowValue)
  final String hash;
  @override
  @JsonKey(readValue: _parsedRowValue)
  final String comment;
  @override
  @JsonKey(readValue: _parsedRowValue)
  final String categoryName;

  @override
  String toString() {
    return 'ParsedRowOut(date: $date, amount: $amount, currency: $currency, description: $description, type: $type, hash: $hash, comment: $comment, categoryName: $categoryName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ParsedRowOutImpl &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.hash, hash) || other.hash == hash) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.categoryName, categoryName) ||
                other.categoryName == categoryName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    date,
    amount,
    currency,
    description,
    type,
    hash,
    comment,
    categoryName,
  );

  /// Create a copy of ParsedRowOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ParsedRowOutImplCopyWith<_$ParsedRowOutImpl> get copyWith =>
      __$$ParsedRowOutImplCopyWithImpl<_$ParsedRowOutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ParsedRowOutImplToJson(this);
  }
}

abstract class _ParsedRowOut implements ParsedRowOut {
  const factory _ParsedRowOut({
    @JsonKey(readValue: _parsedRowValue) required final int date,
    @JsonKey(readValue: _parsedRowValue) required final double amount,
    @JsonKey(readValue: _parsedRowValue) final String currency,
    @JsonKey(readValue: _parsedRowValue) final String description,
    @JsonKey(readValue: _parsedRowValue) final String type,
    @JsonKey(readValue: _parsedRowValue) final String hash,
    @JsonKey(readValue: _parsedRowValue) final String comment,
    @JsonKey(readValue: _parsedRowValue) final String categoryName,
  }) = _$ParsedRowOutImpl;

  factory _ParsedRowOut.fromJson(Map<String, dynamic> json) =
      _$ParsedRowOutImpl.fromJson;

  @override
  @JsonKey(readValue: _parsedRowValue)
  int get date;
  @override
  @JsonKey(readValue: _parsedRowValue)
  double get amount;
  @override
  @JsonKey(readValue: _parsedRowValue)
  String get currency;
  @override
  @JsonKey(readValue: _parsedRowValue)
  String get description;
  @override
  @JsonKey(readValue: _parsedRowValue)
  String get type;
  @override
  @JsonKey(readValue: _parsedRowValue)
  String get hash;
  @override
  @JsonKey(readValue: _parsedRowValue)
  String get comment;
  @override
  @JsonKey(readValue: _parsedRowValue)
  String get categoryName;

  /// Create a copy of ParsedRowOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ParsedRowOutImplCopyWith<_$ParsedRowOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ImportPreviewResponse _$ImportPreviewResponseFromJson(
  Map<String, dynamic> json,
) {
  return _ImportPreviewResponse.fromJson(json);
}

/// @nodoc
mixin _$ImportPreviewResponse {
  @JsonKey(name: 'total_rows')
  int get totalRows => throw _privateConstructorUsedError;
  List<ParsedRowOut> get rows => throw _privateConstructorUsedError;

  /// Serializes this ImportPreviewResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ImportPreviewResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ImportPreviewResponseCopyWith<ImportPreviewResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ImportPreviewResponseCopyWith<$Res> {
  factory $ImportPreviewResponseCopyWith(
    ImportPreviewResponse value,
    $Res Function(ImportPreviewResponse) then,
  ) = _$ImportPreviewResponseCopyWithImpl<$Res, ImportPreviewResponse>;
  @useResult
  $Res call({
    @JsonKey(name: 'total_rows') int totalRows,
    List<ParsedRowOut> rows,
  });
}

/// @nodoc
class _$ImportPreviewResponseCopyWithImpl<
  $Res,
  $Val extends ImportPreviewResponse
>
    implements $ImportPreviewResponseCopyWith<$Res> {
  _$ImportPreviewResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ImportPreviewResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? totalRows = null, Object? rows = null}) {
    return _then(
      _value.copyWith(
            totalRows: null == totalRows
                ? _value.totalRows
                : totalRows // ignore: cast_nullable_to_non_nullable
                      as int,
            rows: null == rows
                ? _value.rows
                : rows // ignore: cast_nullable_to_non_nullable
                      as List<ParsedRowOut>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ImportPreviewResponseImplCopyWith<$Res>
    implements $ImportPreviewResponseCopyWith<$Res> {
  factory _$$ImportPreviewResponseImplCopyWith(
    _$ImportPreviewResponseImpl value,
    $Res Function(_$ImportPreviewResponseImpl) then,
  ) = __$$ImportPreviewResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'total_rows') int totalRows,
    List<ParsedRowOut> rows,
  });
}

/// @nodoc
class __$$ImportPreviewResponseImplCopyWithImpl<$Res>
    extends
        _$ImportPreviewResponseCopyWithImpl<$Res, _$ImportPreviewResponseImpl>
    implements _$$ImportPreviewResponseImplCopyWith<$Res> {
  __$$ImportPreviewResponseImplCopyWithImpl(
    _$ImportPreviewResponseImpl _value,
    $Res Function(_$ImportPreviewResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ImportPreviewResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? totalRows = null, Object? rows = null}) {
    return _then(
      _$ImportPreviewResponseImpl(
        totalRows: null == totalRows
            ? _value.totalRows
            : totalRows // ignore: cast_nullable_to_non_nullable
                  as int,
        rows: null == rows
            ? _value._rows
            : rows // ignore: cast_nullable_to_non_nullable
                  as List<ParsedRowOut>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ImportPreviewResponseImpl implements _ImportPreviewResponse {
  const _$ImportPreviewResponseImpl({
    @JsonKey(name: 'total_rows') required this.totalRows,
    final List<ParsedRowOut> rows = const <ParsedRowOut>[],
  }) : _rows = rows;

  factory _$ImportPreviewResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ImportPreviewResponseImplFromJson(json);

  @override
  @JsonKey(name: 'total_rows')
  final int totalRows;
  final List<ParsedRowOut> _rows;
  @override
  @JsonKey()
  List<ParsedRowOut> get rows {
    if (_rows is EqualUnmodifiableListView) return _rows;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rows);
  }

  @override
  String toString() {
    return 'ImportPreviewResponse(totalRows: $totalRows, rows: $rows)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ImportPreviewResponseImpl &&
            (identical(other.totalRows, totalRows) ||
                other.totalRows == totalRows) &&
            const DeepCollectionEquality().equals(other._rows, _rows));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    totalRows,
    const DeepCollectionEquality().hash(_rows),
  );

  /// Create a copy of ImportPreviewResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ImportPreviewResponseImplCopyWith<_$ImportPreviewResponseImpl>
  get copyWith =>
      __$$ImportPreviewResponseImplCopyWithImpl<_$ImportPreviewResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ImportPreviewResponseImplToJson(this);
  }
}

abstract class _ImportPreviewResponse implements ImportPreviewResponse {
  const factory _ImportPreviewResponse({
    @JsonKey(name: 'total_rows') required final int totalRows,
    final List<ParsedRowOut> rows,
  }) = _$ImportPreviewResponseImpl;

  factory _ImportPreviewResponse.fromJson(Map<String, dynamic> json) =
      _$ImportPreviewResponseImpl.fromJson;

  @override
  @JsonKey(name: 'total_rows')
  int get totalRows;
  @override
  List<ParsedRowOut> get rows;

  /// Create a copy of ImportPreviewResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ImportPreviewResponseImplCopyWith<_$ImportPreviewResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ImportResult _$ImportResultFromJson(Map<String, dynamic> json) {
  return _ImportResult.fromJson(json);
}

/// @nodoc
mixin _$ImportResult {
  int get inserted => throw _privateConstructorUsedError;
  int get skipped => throw _privateConstructorUsedError;
  int get failed => throw _privateConstructorUsedError;

  /// Serializes this ImportResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ImportResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ImportResultCopyWith<ImportResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ImportResultCopyWith<$Res> {
  factory $ImportResultCopyWith(
    ImportResult value,
    $Res Function(ImportResult) then,
  ) = _$ImportResultCopyWithImpl<$Res, ImportResult>;
  @useResult
  $Res call({int inserted, int skipped, int failed});
}

/// @nodoc
class _$ImportResultCopyWithImpl<$Res, $Val extends ImportResult>
    implements $ImportResultCopyWith<$Res> {
  _$ImportResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ImportResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? inserted = null,
    Object? skipped = null,
    Object? failed = null,
  }) {
    return _then(
      _value.copyWith(
            inserted: null == inserted
                ? _value.inserted
                : inserted // ignore: cast_nullable_to_non_nullable
                      as int,
            skipped: null == skipped
                ? _value.skipped
                : skipped // ignore: cast_nullable_to_non_nullable
                      as int,
            failed: null == failed
                ? _value.failed
                : failed // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ImportResultImplCopyWith<$Res>
    implements $ImportResultCopyWith<$Res> {
  factory _$$ImportResultImplCopyWith(
    _$ImportResultImpl value,
    $Res Function(_$ImportResultImpl) then,
  ) = __$$ImportResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int inserted, int skipped, int failed});
}

/// @nodoc
class __$$ImportResultImplCopyWithImpl<$Res>
    extends _$ImportResultCopyWithImpl<$Res, _$ImportResultImpl>
    implements _$$ImportResultImplCopyWith<$Res> {
  __$$ImportResultImplCopyWithImpl(
    _$ImportResultImpl _value,
    $Res Function(_$ImportResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ImportResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? inserted = null,
    Object? skipped = null,
    Object? failed = null,
  }) {
    return _then(
      _$ImportResultImpl(
        inserted: null == inserted
            ? _value.inserted
            : inserted // ignore: cast_nullable_to_non_nullable
                  as int,
        skipped: null == skipped
            ? _value.skipped
            : skipped // ignore: cast_nullable_to_non_nullable
                  as int,
        failed: null == failed
            ? _value.failed
            : failed // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ImportResultImpl implements _ImportResult {
  const _$ImportResultImpl({
    this.inserted = 0,
    this.skipped = 0,
    this.failed = 0,
  });

  factory _$ImportResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$ImportResultImplFromJson(json);

  @override
  @JsonKey()
  final int inserted;
  @override
  @JsonKey()
  final int skipped;
  @override
  @JsonKey()
  final int failed;

  @override
  String toString() {
    return 'ImportResult(inserted: $inserted, skipped: $skipped, failed: $failed)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ImportResultImpl &&
            (identical(other.inserted, inserted) ||
                other.inserted == inserted) &&
            (identical(other.skipped, skipped) || other.skipped == skipped) &&
            (identical(other.failed, failed) || other.failed == failed));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, inserted, skipped, failed);

  /// Create a copy of ImportResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ImportResultImplCopyWith<_$ImportResultImpl> get copyWith =>
      __$$ImportResultImplCopyWithImpl<_$ImportResultImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ImportResultImplToJson(this);
  }
}

abstract class _ImportResult implements ImportResult {
  const factory _ImportResult({
    final int inserted,
    final int skipped,
    final int failed,
  }) = _$ImportResultImpl;

  factory _ImportResult.fromJson(Map<String, dynamic> json) =
      _$ImportResultImpl.fromJson;

  @override
  int get inserted;
  @override
  int get skipped;
  @override
  int get failed;

  /// Create a copy of ImportResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ImportResultImplCopyWith<_$ImportResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ImportBatchOut _$ImportBatchOutFromJson(Map<String, dynamic> json) {
  return _ImportBatchOut.fromJson(json);
}

/// @nodoc
mixin _$ImportBatchOut {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'filename')
  String get filename => throw _privateConstructorUsedError;
  @JsonKey(name: 'format')
  String get format => throw _privateConstructorUsedError;
  @JsonKey(name: 'rowCount')
  int get rowCount => throw _privateConstructorUsedError; // Backend sends a JSON number (int64 without `,string`); OpenAPI says
  // Int64String. Accept both.
  @JsonKey(name: 'importedAtMs', fromJson: _int64StringFromJson)
  String get importedAtMs => throw _privateConstructorUsedError;
  @JsonKey(name: 'notes')
  String get notes => throw _privateConstructorUsedError;

  /// Serializes this ImportBatchOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ImportBatchOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ImportBatchOutCopyWith<ImportBatchOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ImportBatchOutCopyWith<$Res> {
  factory $ImportBatchOutCopyWith(
    ImportBatchOut value,
    $Res Function(ImportBatchOut) then,
  ) = _$ImportBatchOutCopyWithImpl<$Res, ImportBatchOut>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'filename') String filename,
    @JsonKey(name: 'format') String format,
    @JsonKey(name: 'rowCount') int rowCount,
    @JsonKey(name: 'importedAtMs', fromJson: _int64StringFromJson)
    String importedAtMs,
    @JsonKey(name: 'notes') String notes,
  });
}

/// @nodoc
class _$ImportBatchOutCopyWithImpl<$Res, $Val extends ImportBatchOut>
    implements $ImportBatchOutCopyWith<$Res> {
  _$ImportBatchOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ImportBatchOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? filename = null,
    Object? format = null,
    Object? rowCount = null,
    Object? importedAtMs = null,
    Object? notes = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            filename: null == filename
                ? _value.filename
                : filename // ignore: cast_nullable_to_non_nullable
                      as String,
            format: null == format
                ? _value.format
                : format // ignore: cast_nullable_to_non_nullable
                      as String,
            rowCount: null == rowCount
                ? _value.rowCount
                : rowCount // ignore: cast_nullable_to_non_nullable
                      as int,
            importedAtMs: null == importedAtMs
                ? _value.importedAtMs
                : importedAtMs // ignore: cast_nullable_to_non_nullable
                      as String,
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
abstract class _$$ImportBatchOutImplCopyWith<$Res>
    implements $ImportBatchOutCopyWith<$Res> {
  factory _$$ImportBatchOutImplCopyWith(
    _$ImportBatchOutImpl value,
    $Res Function(_$ImportBatchOutImpl) then,
  ) = __$$ImportBatchOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'filename') String filename,
    @JsonKey(name: 'format') String format,
    @JsonKey(name: 'rowCount') int rowCount,
    @JsonKey(name: 'importedAtMs', fromJson: _int64StringFromJson)
    String importedAtMs,
    @JsonKey(name: 'notes') String notes,
  });
}

/// @nodoc
class __$$ImportBatchOutImplCopyWithImpl<$Res>
    extends _$ImportBatchOutCopyWithImpl<$Res, _$ImportBatchOutImpl>
    implements _$$ImportBatchOutImplCopyWith<$Res> {
  __$$ImportBatchOutImplCopyWithImpl(
    _$ImportBatchOutImpl _value,
    $Res Function(_$ImportBatchOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ImportBatchOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? filename = null,
    Object? format = null,
    Object? rowCount = null,
    Object? importedAtMs = null,
    Object? notes = null,
  }) {
    return _then(
      _$ImportBatchOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        filename: null == filename
            ? _value.filename
            : filename // ignore: cast_nullable_to_non_nullable
                  as String,
        format: null == format
            ? _value.format
            : format // ignore: cast_nullable_to_non_nullable
                  as String,
        rowCount: null == rowCount
            ? _value.rowCount
            : rowCount // ignore: cast_nullable_to_non_nullable
                  as int,
        importedAtMs: null == importedAtMs
            ? _value.importedAtMs
            : importedAtMs // ignore: cast_nullable_to_non_nullable
                  as String,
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
class _$ImportBatchOutImpl implements _ImportBatchOut {
  const _$ImportBatchOutImpl({
    required this.id,
    @JsonKey(name: 'filename') this.filename = '',
    @JsonKey(name: 'format') this.format = '',
    @JsonKey(name: 'rowCount') this.rowCount = 0,
    @JsonKey(name: 'importedAtMs', fromJson: _int64StringFromJson)
    this.importedAtMs = '0',
    @JsonKey(name: 'notes') this.notes = '',
  });

  factory _$ImportBatchOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$ImportBatchOutImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'filename')
  final String filename;
  @override
  @JsonKey(name: 'format')
  final String format;
  @override
  @JsonKey(name: 'rowCount')
  final int rowCount;
  // Backend sends a JSON number (int64 without `,string`); OpenAPI says
  // Int64String. Accept both.
  @override
  @JsonKey(name: 'importedAtMs', fromJson: _int64StringFromJson)
  final String importedAtMs;
  @override
  @JsonKey(name: 'notes')
  final String notes;

  @override
  String toString() {
    return 'ImportBatchOut(id: $id, filename: $filename, format: $format, rowCount: $rowCount, importedAtMs: $importedAtMs, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ImportBatchOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.filename, filename) ||
                other.filename == filename) &&
            (identical(other.format, format) || other.format == format) &&
            (identical(other.rowCount, rowCount) ||
                other.rowCount == rowCount) &&
            (identical(other.importedAtMs, importedAtMs) ||
                other.importedAtMs == importedAtMs) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    filename,
    format,
    rowCount,
    importedAtMs,
    notes,
  );

  /// Create a copy of ImportBatchOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ImportBatchOutImplCopyWith<_$ImportBatchOutImpl> get copyWith =>
      __$$ImportBatchOutImplCopyWithImpl<_$ImportBatchOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ImportBatchOutImplToJson(this);
  }
}

abstract class _ImportBatchOut implements ImportBatchOut {
  const factory _ImportBatchOut({
    required final String id,
    @JsonKey(name: 'filename') final String filename,
    @JsonKey(name: 'format') final String format,
    @JsonKey(name: 'rowCount') final int rowCount,
    @JsonKey(name: 'importedAtMs', fromJson: _int64StringFromJson)
    final String importedAtMs,
    @JsonKey(name: 'notes') final String notes,
  }) = _$ImportBatchOutImpl;

  factory _ImportBatchOut.fromJson(Map<String, dynamic> json) =
      _$ImportBatchOutImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'filename')
  String get filename;
  @override
  @JsonKey(name: 'format')
  String get format;
  @override
  @JsonKey(name: 'rowCount')
  int get rowCount; // Backend sends a JSON number (int64 without `,string`); OpenAPI says
  // Int64String. Accept both.
  @override
  @JsonKey(name: 'importedAtMs', fromJson: _int64StringFromJson)
  String get importedAtMs;
  @override
  @JsonKey(name: 'notes')
  String get notes;

  /// Create a copy of ImportBatchOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ImportBatchOutImplCopyWith<_$ImportBatchOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DeletedCount _$DeletedCountFromJson(Map<String, dynamic> json) {
  return _DeletedCount.fromJson(json);
}

/// @nodoc
mixin _$DeletedCount {
  int get deleted => throw _privateConstructorUsedError;

  /// Serializes this DeletedCount to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DeletedCount
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeletedCountCopyWith<DeletedCount> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeletedCountCopyWith<$Res> {
  factory $DeletedCountCopyWith(
    DeletedCount value,
    $Res Function(DeletedCount) then,
  ) = _$DeletedCountCopyWithImpl<$Res, DeletedCount>;
  @useResult
  $Res call({int deleted});
}

/// @nodoc
class _$DeletedCountCopyWithImpl<$Res, $Val extends DeletedCount>
    implements $DeletedCountCopyWith<$Res> {
  _$DeletedCountCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DeletedCount
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? deleted = null}) {
    return _then(
      _value.copyWith(
            deleted: null == deleted
                ? _value.deleted
                : deleted // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DeletedCountImplCopyWith<$Res>
    implements $DeletedCountCopyWith<$Res> {
  factory _$$DeletedCountImplCopyWith(
    _$DeletedCountImpl value,
    $Res Function(_$DeletedCountImpl) then,
  ) = __$$DeletedCountImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int deleted});
}

/// @nodoc
class __$$DeletedCountImplCopyWithImpl<$Res>
    extends _$DeletedCountCopyWithImpl<$Res, _$DeletedCountImpl>
    implements _$$DeletedCountImplCopyWith<$Res> {
  __$$DeletedCountImplCopyWithImpl(
    _$DeletedCountImpl _value,
    $Res Function(_$DeletedCountImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DeletedCount
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? deleted = null}) {
    return _then(
      _$DeletedCountImpl(
        deleted: null == deleted
            ? _value.deleted
            : deleted // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DeletedCountImpl implements _DeletedCount {
  const _$DeletedCountImpl({this.deleted = 0});

  factory _$DeletedCountImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeletedCountImplFromJson(json);

  @override
  @JsonKey()
  final int deleted;

  @override
  String toString() {
    return 'DeletedCount(deleted: $deleted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeletedCountImpl &&
            (identical(other.deleted, deleted) || other.deleted == deleted));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, deleted);

  /// Create a copy of DeletedCount
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeletedCountImplCopyWith<_$DeletedCountImpl> get copyWith =>
      __$$DeletedCountImplCopyWithImpl<_$DeletedCountImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeletedCountImplToJson(this);
  }
}

abstract class _DeletedCount implements DeletedCount {
  const factory _DeletedCount({final int deleted}) = _$DeletedCountImpl;

  factory _DeletedCount.fromJson(Map<String, dynamic> json) =
      _$DeletedCountImpl.fromJson;

  @override
  int get deleted;

  /// Create a copy of DeletedCount
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeletedCountImplCopyWith<_$DeletedCountImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ImportRuleOut _$ImportRuleOutFromJson(Map<String, dynamic> json) {
  return _ImportRuleOut.fromJson(json);
}

/// @nodoc
mixin _$ImportRuleOut {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'payeePattern')
  String get payeePattern => throw _privateConstructorUsedError;
  @JsonKey(name: 'categoryId')
  String? get categoryId => throw _privateConstructorUsedError;
  @JsonKey(name: 'priority')
  int get priority => throw _privateConstructorUsedError;

  /// Serializes this ImportRuleOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ImportRuleOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ImportRuleOutCopyWith<ImportRuleOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ImportRuleOutCopyWith<$Res> {
  factory $ImportRuleOutCopyWith(
    ImportRuleOut value,
    $Res Function(ImportRuleOut) then,
  ) = _$ImportRuleOutCopyWithImpl<$Res, ImportRuleOut>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'payeePattern') String payeePattern,
    @JsonKey(name: 'categoryId') String? categoryId,
    @JsonKey(name: 'priority') int priority,
  });
}

/// @nodoc
class _$ImportRuleOutCopyWithImpl<$Res, $Val extends ImportRuleOut>
    implements $ImportRuleOutCopyWith<$Res> {
  _$ImportRuleOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ImportRuleOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? payeePattern = null,
    Object? categoryId = freezed,
    Object? priority = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            payeePattern: null == payeePattern
                ? _value.payeePattern
                : payeePattern // ignore: cast_nullable_to_non_nullable
                      as String,
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            priority: null == priority
                ? _value.priority
                : priority // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ImportRuleOutImplCopyWith<$Res>
    implements $ImportRuleOutCopyWith<$Res> {
  factory _$$ImportRuleOutImplCopyWith(
    _$ImportRuleOutImpl value,
    $Res Function(_$ImportRuleOutImpl) then,
  ) = __$$ImportRuleOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'payeePattern') String payeePattern,
    @JsonKey(name: 'categoryId') String? categoryId,
    @JsonKey(name: 'priority') int priority,
  });
}

/// @nodoc
class __$$ImportRuleOutImplCopyWithImpl<$Res>
    extends _$ImportRuleOutCopyWithImpl<$Res, _$ImportRuleOutImpl>
    implements _$$ImportRuleOutImplCopyWith<$Res> {
  __$$ImportRuleOutImplCopyWithImpl(
    _$ImportRuleOutImpl _value,
    $Res Function(_$ImportRuleOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ImportRuleOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? payeePattern = null,
    Object? categoryId = freezed,
    Object? priority = null,
  }) {
    return _then(
      _$ImportRuleOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        payeePattern: null == payeePattern
            ? _value.payeePattern
            : payeePattern // ignore: cast_nullable_to_non_nullable
                  as String,
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        priority: null == priority
            ? _value.priority
            : priority // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ImportRuleOutImpl implements _ImportRuleOut {
  const _$ImportRuleOutImpl({
    required this.id,
    @JsonKey(name: 'payeePattern') required this.payeePattern,
    @JsonKey(name: 'categoryId') this.categoryId,
    @JsonKey(name: 'priority') this.priority = 0,
  });

  factory _$ImportRuleOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$ImportRuleOutImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'payeePattern')
  final String payeePattern;
  @override
  @JsonKey(name: 'categoryId')
  final String? categoryId;
  @override
  @JsonKey(name: 'priority')
  final int priority;

  @override
  String toString() {
    return 'ImportRuleOut(id: $id, payeePattern: $payeePattern, categoryId: $categoryId, priority: $priority)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ImportRuleOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.payeePattern, payeePattern) ||
                other.payeePattern == payeePattern) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.priority, priority) ||
                other.priority == priority));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, payeePattern, categoryId, priority);

  /// Create a copy of ImportRuleOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ImportRuleOutImplCopyWith<_$ImportRuleOutImpl> get copyWith =>
      __$$ImportRuleOutImplCopyWithImpl<_$ImportRuleOutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ImportRuleOutImplToJson(this);
  }
}

abstract class _ImportRuleOut implements ImportRuleOut {
  const factory _ImportRuleOut({
    required final String id,
    @JsonKey(name: 'payeePattern') required final String payeePattern,
    @JsonKey(name: 'categoryId') final String? categoryId,
    @JsonKey(name: 'priority') final int priority,
  }) = _$ImportRuleOutImpl;

  factory _ImportRuleOut.fromJson(Map<String, dynamic> json) =
      _$ImportRuleOutImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'payeePattern')
  String get payeePattern;
  @override
  @JsonKey(name: 'categoryId')
  String? get categoryId;
  @override
  @JsonKey(name: 'priority')
  int get priority;

  /// Create a copy of ImportRuleOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ImportRuleOutImplCopyWith<_$ImportRuleOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ImportRuleCreate _$ImportRuleCreateFromJson(Map<String, dynamic> json) {
  return _ImportRuleCreate.fromJson(json);
}

/// @nodoc
mixin _$ImportRuleCreate {
  @JsonKey(name: 'payeePattern')
  String get payeePattern => throw _privateConstructorUsedError;
  @JsonKey(name: 'categoryId')
  String? get categoryId => throw _privateConstructorUsedError;
  @JsonKey(name: 'priority')
  int get priority => throw _privateConstructorUsedError;

  /// Serializes this ImportRuleCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ImportRuleCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ImportRuleCreateCopyWith<ImportRuleCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ImportRuleCreateCopyWith<$Res> {
  factory $ImportRuleCreateCopyWith(
    ImportRuleCreate value,
    $Res Function(ImportRuleCreate) then,
  ) = _$ImportRuleCreateCopyWithImpl<$Res, ImportRuleCreate>;
  @useResult
  $Res call({
    @JsonKey(name: 'payeePattern') String payeePattern,
    @JsonKey(name: 'categoryId') String? categoryId,
    @JsonKey(name: 'priority') int priority,
  });
}

/// @nodoc
class _$ImportRuleCreateCopyWithImpl<$Res, $Val extends ImportRuleCreate>
    implements $ImportRuleCreateCopyWith<$Res> {
  _$ImportRuleCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ImportRuleCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? payeePattern = null,
    Object? categoryId = freezed,
    Object? priority = null,
  }) {
    return _then(
      _value.copyWith(
            payeePattern: null == payeePattern
                ? _value.payeePattern
                : payeePattern // ignore: cast_nullable_to_non_nullable
                      as String,
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            priority: null == priority
                ? _value.priority
                : priority // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ImportRuleCreateImplCopyWith<$Res>
    implements $ImportRuleCreateCopyWith<$Res> {
  factory _$$ImportRuleCreateImplCopyWith(
    _$ImportRuleCreateImpl value,
    $Res Function(_$ImportRuleCreateImpl) then,
  ) = __$$ImportRuleCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'payeePattern') String payeePattern,
    @JsonKey(name: 'categoryId') String? categoryId,
    @JsonKey(name: 'priority') int priority,
  });
}

/// @nodoc
class __$$ImportRuleCreateImplCopyWithImpl<$Res>
    extends _$ImportRuleCreateCopyWithImpl<$Res, _$ImportRuleCreateImpl>
    implements _$$ImportRuleCreateImplCopyWith<$Res> {
  __$$ImportRuleCreateImplCopyWithImpl(
    _$ImportRuleCreateImpl _value,
    $Res Function(_$ImportRuleCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ImportRuleCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? payeePattern = null,
    Object? categoryId = freezed,
    Object? priority = null,
  }) {
    return _then(
      _$ImportRuleCreateImpl(
        payeePattern: null == payeePattern
            ? _value.payeePattern
            : payeePattern // ignore: cast_nullable_to_non_nullable
                  as String,
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        priority: null == priority
            ? _value.priority
            : priority // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ImportRuleCreateImpl implements _ImportRuleCreate {
  const _$ImportRuleCreateImpl({
    @JsonKey(name: 'payeePattern') required this.payeePattern,
    @JsonKey(name: 'categoryId') this.categoryId,
    @JsonKey(name: 'priority') required this.priority,
  });

  factory _$ImportRuleCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$ImportRuleCreateImplFromJson(json);

  @override
  @JsonKey(name: 'payeePattern')
  final String payeePattern;
  @override
  @JsonKey(name: 'categoryId')
  final String? categoryId;
  @override
  @JsonKey(name: 'priority')
  final int priority;

  @override
  String toString() {
    return 'ImportRuleCreate(payeePattern: $payeePattern, categoryId: $categoryId, priority: $priority)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ImportRuleCreateImpl &&
            (identical(other.payeePattern, payeePattern) ||
                other.payeePattern == payeePattern) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.priority, priority) ||
                other.priority == priority));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, payeePattern, categoryId, priority);

  /// Create a copy of ImportRuleCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ImportRuleCreateImplCopyWith<_$ImportRuleCreateImpl> get copyWith =>
      __$$ImportRuleCreateImplCopyWithImpl<_$ImportRuleCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ImportRuleCreateImplToJson(this);
  }
}

abstract class _ImportRuleCreate implements ImportRuleCreate {
  const factory _ImportRuleCreate({
    @JsonKey(name: 'payeePattern') required final String payeePattern,
    @JsonKey(name: 'categoryId') final String? categoryId,
    @JsonKey(name: 'priority') required final int priority,
  }) = _$ImportRuleCreateImpl;

  factory _ImportRuleCreate.fromJson(Map<String, dynamic> json) =
      _$ImportRuleCreateImpl.fromJson;

  @override
  @JsonKey(name: 'payeePattern')
  String get payeePattern;
  @override
  @JsonKey(name: 'categoryId')
  String? get categoryId;
  @override
  @JsonKey(name: 'priority')
  int get priority;

  /// Create a copy of ImportRuleCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ImportRuleCreateImplCopyWith<_$ImportRuleCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ImportRuleCreated _$ImportRuleCreatedFromJson(Map<String, dynamic> json) {
  return _ImportRuleCreated.fromJson(json);
}

/// @nodoc
mixin _$ImportRuleCreated {
  String get id => throw _privateConstructorUsedError;

  /// Serializes this ImportRuleCreated to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ImportRuleCreated
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ImportRuleCreatedCopyWith<ImportRuleCreated> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ImportRuleCreatedCopyWith<$Res> {
  factory $ImportRuleCreatedCopyWith(
    ImportRuleCreated value,
    $Res Function(ImportRuleCreated) then,
  ) = _$ImportRuleCreatedCopyWithImpl<$Res, ImportRuleCreated>;
  @useResult
  $Res call({String id});
}

/// @nodoc
class _$ImportRuleCreatedCopyWithImpl<$Res, $Val extends ImportRuleCreated>
    implements $ImportRuleCreatedCopyWith<$Res> {
  _$ImportRuleCreatedCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ImportRuleCreated
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null}) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ImportRuleCreatedImplCopyWith<$Res>
    implements $ImportRuleCreatedCopyWith<$Res> {
  factory _$$ImportRuleCreatedImplCopyWith(
    _$ImportRuleCreatedImpl value,
    $Res Function(_$ImportRuleCreatedImpl) then,
  ) = __$$ImportRuleCreatedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id});
}

/// @nodoc
class __$$ImportRuleCreatedImplCopyWithImpl<$Res>
    extends _$ImportRuleCreatedCopyWithImpl<$Res, _$ImportRuleCreatedImpl>
    implements _$$ImportRuleCreatedImplCopyWith<$Res> {
  __$$ImportRuleCreatedImplCopyWithImpl(
    _$ImportRuleCreatedImpl _value,
    $Res Function(_$ImportRuleCreatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ImportRuleCreated
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null}) {
    return _then(
      _$ImportRuleCreatedImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ImportRuleCreatedImpl implements _ImportRuleCreated {
  const _$ImportRuleCreatedImpl({required this.id});

  factory _$ImportRuleCreatedImpl.fromJson(Map<String, dynamic> json) =>
      _$$ImportRuleCreatedImplFromJson(json);

  @override
  final String id;

  @override
  String toString() {
    return 'ImportRuleCreated(id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ImportRuleCreatedImpl &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id);

  /// Create a copy of ImportRuleCreated
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ImportRuleCreatedImplCopyWith<_$ImportRuleCreatedImpl> get copyWith =>
      __$$ImportRuleCreatedImplCopyWithImpl<_$ImportRuleCreatedImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ImportRuleCreatedImplToJson(this);
  }
}

abstract class _ImportRuleCreated implements ImportRuleCreated {
  const factory _ImportRuleCreated({required final String id}) =
      _$ImportRuleCreatedImpl;

  factory _ImportRuleCreated.fromJson(Map<String, dynamic> json) =
      _$ImportRuleCreatedImpl.fromJson;

  @override
  String get id;

  /// Create a copy of ImportRuleCreated
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ImportRuleCreatedImplCopyWith<_$ImportRuleCreatedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

StatsQuery _$StatsQueryFromJson(Map<String, dynamic> json) {
  return _StatsQuery.fromJson(json);
}

/// @nodoc
mixin _$StatsQuery {
  String get startTime => throw _privateConstructorUsedError;
  String get endTime => throw _privateConstructorUsedError;
  String? get accountId => throw _privateConstructorUsedError;
  String? get categoryId => throw _privateConstructorUsedError;
  List<String> get tagIds => throw _privateConstructorUsedError;
  TransactionType? get type => throw _privateConstructorUsedError;
  StatsGranularity? get granularity =>
      throw _privateConstructorUsedError; // Phase 21 (v2.3): forwarded to `/statistics/monthly`; 1..12 (default 1),
  // 0 = calendar January. UI uses this to compute fiscal-year buckets.
  int get fiscalYearStart => throw _privateConstructorUsedError;

  /// Serializes this StatsQuery to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StatsQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StatsQueryCopyWith<StatsQuery> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StatsQueryCopyWith<$Res> {
  factory $StatsQueryCopyWith(
    StatsQuery value,
    $Res Function(StatsQuery) then,
  ) = _$StatsQueryCopyWithImpl<$Res, StatsQuery>;
  @useResult
  $Res call({
    String startTime,
    String endTime,
    String? accountId,
    String? categoryId,
    List<String> tagIds,
    TransactionType? type,
    StatsGranularity? granularity,
    int fiscalYearStart,
  });
}

/// @nodoc
class _$StatsQueryCopyWithImpl<$Res, $Val extends StatsQuery>
    implements $StatsQueryCopyWith<$Res> {
  _$StatsQueryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StatsQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? startTime = null,
    Object? endTime = null,
    Object? accountId = freezed,
    Object? categoryId = freezed,
    Object? tagIds = null,
    Object? type = freezed,
    Object? granularity = freezed,
    Object? fiscalYearStart = null,
  }) {
    return _then(
      _value.copyWith(
            startTime: null == startTime
                ? _value.startTime
                : startTime // ignore: cast_nullable_to_non_nullable
                      as String,
            endTime: null == endTime
                ? _value.endTime
                : endTime // ignore: cast_nullable_to_non_nullable
                      as String,
            accountId: freezed == accountId
                ? _value.accountId
                : accountId // ignore: cast_nullable_to_non_nullable
                      as String?,
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            tagIds: null == tagIds
                ? _value.tagIds
                : tagIds // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            type: freezed == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as TransactionType?,
            granularity: freezed == granularity
                ? _value.granularity
                : granularity // ignore: cast_nullable_to_non_nullable
                      as StatsGranularity?,
            fiscalYearStart: null == fiscalYearStart
                ? _value.fiscalYearStart
                : fiscalYearStart // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StatsQueryImplCopyWith<$Res>
    implements $StatsQueryCopyWith<$Res> {
  factory _$$StatsQueryImplCopyWith(
    _$StatsQueryImpl value,
    $Res Function(_$StatsQueryImpl) then,
  ) = __$$StatsQueryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String startTime,
    String endTime,
    String? accountId,
    String? categoryId,
    List<String> tagIds,
    TransactionType? type,
    StatsGranularity? granularity,
    int fiscalYearStart,
  });
}

/// @nodoc
class __$$StatsQueryImplCopyWithImpl<$Res>
    extends _$StatsQueryCopyWithImpl<$Res, _$StatsQueryImpl>
    implements _$$StatsQueryImplCopyWith<$Res> {
  __$$StatsQueryImplCopyWithImpl(
    _$StatsQueryImpl _value,
    $Res Function(_$StatsQueryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StatsQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? startTime = null,
    Object? endTime = null,
    Object? accountId = freezed,
    Object? categoryId = freezed,
    Object? tagIds = null,
    Object? type = freezed,
    Object? granularity = freezed,
    Object? fiscalYearStart = null,
  }) {
    return _then(
      _$StatsQueryImpl(
        startTime: null == startTime
            ? _value.startTime
            : startTime // ignore: cast_nullable_to_non_nullable
                  as String,
        endTime: null == endTime
            ? _value.endTime
            : endTime // ignore: cast_nullable_to_non_nullable
                  as String,
        accountId: freezed == accountId
            ? _value.accountId
            : accountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        tagIds: null == tagIds
            ? _value._tagIds
            : tagIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        type: freezed == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as TransactionType?,
        granularity: freezed == granularity
            ? _value.granularity
            : granularity // ignore: cast_nullable_to_non_nullable
                  as StatsGranularity?,
        fiscalYearStart: null == fiscalYearStart
            ? _value.fiscalYearStart
            : fiscalYearStart // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StatsQueryImpl extends _StatsQuery {
  const _$StatsQueryImpl({
    this.startTime = '0',
    this.endTime = '0',
    this.accountId,
    this.categoryId,
    final List<String> tagIds = const <String>[],
    this.type,
    this.granularity,
    this.fiscalYearStart = 0,
  }) : _tagIds = tagIds,
       super._();

  factory _$StatsQueryImpl.fromJson(Map<String, dynamic> json) =>
      _$$StatsQueryImplFromJson(json);

  @override
  @JsonKey()
  final String startTime;
  @override
  @JsonKey()
  final String endTime;
  @override
  final String? accountId;
  @override
  final String? categoryId;
  final List<String> _tagIds;
  @override
  @JsonKey()
  List<String> get tagIds {
    if (_tagIds is EqualUnmodifiableListView) return _tagIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tagIds);
  }

  @override
  final TransactionType? type;
  @override
  final StatsGranularity? granularity;
  // Phase 21 (v2.3): forwarded to `/statistics/monthly`; 1..12 (default 1),
  // 0 = calendar January. UI uses this to compute fiscal-year buckets.
  @override
  @JsonKey()
  final int fiscalYearStart;

  @override
  String toString() {
    return 'StatsQuery(startTime: $startTime, endTime: $endTime, accountId: $accountId, categoryId: $categoryId, tagIds: $tagIds, type: $type, granularity: $granularity, fiscalYearStart: $fiscalYearStart)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StatsQueryImpl &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            const DeepCollectionEquality().equals(other._tagIds, _tagIds) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.granularity, granularity) ||
                other.granularity == granularity) &&
            (identical(other.fiscalYearStart, fiscalYearStart) ||
                other.fiscalYearStart == fiscalYearStart));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    startTime,
    endTime,
    accountId,
    categoryId,
    const DeepCollectionEquality().hash(_tagIds),
    type,
    granularity,
    fiscalYearStart,
  );

  /// Create a copy of StatsQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StatsQueryImplCopyWith<_$StatsQueryImpl> get copyWith =>
      __$$StatsQueryImplCopyWithImpl<_$StatsQueryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StatsQueryImplToJson(this);
  }
}

abstract class _StatsQuery extends StatsQuery {
  const factory _StatsQuery({
    final String startTime,
    final String endTime,
    final String? accountId,
    final String? categoryId,
    final List<String> tagIds,
    final TransactionType? type,
    final StatsGranularity? granularity,
    final int fiscalYearStart,
  }) = _$StatsQueryImpl;
  const _StatsQuery._() : super._();

  factory _StatsQuery.fromJson(Map<String, dynamic> json) =
      _$StatsQueryImpl.fromJson;

  @override
  String get startTime;
  @override
  String get endTime;
  @override
  String? get accountId;
  @override
  String? get categoryId;
  @override
  List<String> get tagIds;
  @override
  TransactionType? get type;
  @override
  StatsGranularity? get granularity; // Phase 21 (v2.3): forwarded to `/statistics/monthly`; 1..12 (default 1),
  // 0 = calendar January. UI uses this to compute fiscal-year buckets.
  @override
  int get fiscalYearStart;

  /// Create a copy of StatsQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StatsQueryImplCopyWith<_$StatsQueryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CategoryStatRow _$CategoryStatRowFromJson(Map<String, dynamic> json) {
  return _CategoryStatRow.fromJson(json);
}

/// @nodoc
mixin _$CategoryStatRow {
  @JsonKey(name: 'categoryId')
  String get categoryId => throw _privateConstructorUsedError;
  @JsonKey(name: 'categoryName')
  String get categoryName => throw _privateConstructorUsedError;
  @JsonKey(name: 'color')
  String get color => throw _privateConstructorUsedError;
  @JsonKey(name: 'amount')
  String get amount => throw _privateConstructorUsedError;
  @JsonKey(name: 'currency')
  String get currency => throw _privateConstructorUsedError;

  /// Serializes this CategoryStatRow to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CategoryStatRow
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CategoryStatRowCopyWith<CategoryStatRow> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoryStatRowCopyWith<$Res> {
  factory $CategoryStatRowCopyWith(
    CategoryStatRow value,
    $Res Function(CategoryStatRow) then,
  ) = _$CategoryStatRowCopyWithImpl<$Res, CategoryStatRow>;
  @useResult
  $Res call({
    @JsonKey(name: 'categoryId') String categoryId,
    @JsonKey(name: 'categoryName') String categoryName,
    @JsonKey(name: 'color') String color,
    @JsonKey(name: 'amount') String amount,
    @JsonKey(name: 'currency') String currency,
  });
}

/// @nodoc
class _$CategoryStatRowCopyWithImpl<$Res, $Val extends CategoryStatRow>
    implements $CategoryStatRowCopyWith<$Res> {
  _$CategoryStatRowCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CategoryStatRow
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categoryId = null,
    Object? categoryName = null,
    Object? color = null,
    Object? amount = null,
    Object? currency = null,
  }) {
    return _then(
      _value.copyWith(
            categoryId: null == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String,
            categoryName: null == categoryName
                ? _value.categoryName
                : categoryName // ignore: cast_nullable_to_non_nullable
                      as String,
            color: null == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
                      as String,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as String,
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
abstract class _$$CategoryStatRowImplCopyWith<$Res>
    implements $CategoryStatRowCopyWith<$Res> {
  factory _$$CategoryStatRowImplCopyWith(
    _$CategoryStatRowImpl value,
    $Res Function(_$CategoryStatRowImpl) then,
  ) = __$$CategoryStatRowImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'categoryId') String categoryId,
    @JsonKey(name: 'categoryName') String categoryName,
    @JsonKey(name: 'color') String color,
    @JsonKey(name: 'amount') String amount,
    @JsonKey(name: 'currency') String currency,
  });
}

/// @nodoc
class __$$CategoryStatRowImplCopyWithImpl<$Res>
    extends _$CategoryStatRowCopyWithImpl<$Res, _$CategoryStatRowImpl>
    implements _$$CategoryStatRowImplCopyWith<$Res> {
  __$$CategoryStatRowImplCopyWithImpl(
    _$CategoryStatRowImpl _value,
    $Res Function(_$CategoryStatRowImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CategoryStatRow
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categoryId = null,
    Object? categoryName = null,
    Object? color = null,
    Object? amount = null,
    Object? currency = null,
  }) {
    return _then(
      _$CategoryStatRowImpl(
        categoryId: null == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String,
        categoryName: null == categoryName
            ? _value.categoryName
            : categoryName // ignore: cast_nullable_to_non_nullable
                  as String,
        color: null == color
            ? _value.color
            : color // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as String,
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
class _$CategoryStatRowImpl implements _CategoryStatRow {
  const _$CategoryStatRowImpl({
    @JsonKey(name: 'categoryId') required this.categoryId,
    @JsonKey(name: 'categoryName') required this.categoryName,
    @JsonKey(name: 'color') this.color = '#9E9E9E',
    @JsonKey(name: 'amount') this.amount = '0',
    @JsonKey(name: 'currency') this.currency = '',
  });

  factory _$CategoryStatRowImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryStatRowImplFromJson(json);

  @override
  @JsonKey(name: 'categoryId')
  final String categoryId;
  @override
  @JsonKey(name: 'categoryName')
  final String categoryName;
  @override
  @JsonKey(name: 'color')
  final String color;
  @override
  @JsonKey(name: 'amount')
  final String amount;
  @override
  @JsonKey(name: 'currency')
  final String currency;

  @override
  String toString() {
    return 'CategoryStatRow(categoryId: $categoryId, categoryName: $categoryName, color: $color, amount: $amount, currency: $currency)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryStatRowImpl &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.categoryName, categoryName) ||
                other.categoryName == categoryName) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    categoryId,
    categoryName,
    color,
    amount,
    currency,
  );

  /// Create a copy of CategoryStatRow
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CategoryStatRowImplCopyWith<_$CategoryStatRowImpl> get copyWith =>
      __$$CategoryStatRowImplCopyWithImpl<_$CategoryStatRowImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CategoryStatRowImplToJson(this);
  }
}

abstract class _CategoryStatRow implements CategoryStatRow {
  const factory _CategoryStatRow({
    @JsonKey(name: 'categoryId') required final String categoryId,
    @JsonKey(name: 'categoryName') required final String categoryName,
    @JsonKey(name: 'color') final String color,
    @JsonKey(name: 'amount') final String amount,
    @JsonKey(name: 'currency') final String currency,
  }) = _$CategoryStatRowImpl;

  factory _CategoryStatRow.fromJson(Map<String, dynamic> json) =
      _$CategoryStatRowImpl.fromJson;

  @override
  @JsonKey(name: 'categoryId')
  String get categoryId;
  @override
  @JsonKey(name: 'categoryName')
  String get categoryName;
  @override
  @JsonKey(name: 'color')
  String get color;
  @override
  @JsonKey(name: 'amount')
  String get amount;
  @override
  @JsonKey(name: 'currency')
  String get currency;

  /// Create a copy of CategoryStatRow
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CategoryStatRowImplCopyWith<_$CategoryStatRowImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MonthlyTrendRow _$MonthlyTrendRowFromJson(Map<String, dynamic> json) {
  return _MonthlyTrendRow.fromJson(json);
}

/// @nodoc
mixin _$MonthlyTrendRow {
  @JsonKey(name: 'month')
  String get month => throw _privateConstructorUsedError;
  @JsonKey(name: 'income')
  String get income => throw _privateConstructorUsedError;
  @JsonKey(name: 'expense')
  String get expense => throw _privateConstructorUsedError;

  /// Serializes this MonthlyTrendRow to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MonthlyTrendRow
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MonthlyTrendRowCopyWith<MonthlyTrendRow> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MonthlyTrendRowCopyWith<$Res> {
  factory $MonthlyTrendRowCopyWith(
    MonthlyTrendRow value,
    $Res Function(MonthlyTrendRow) then,
  ) = _$MonthlyTrendRowCopyWithImpl<$Res, MonthlyTrendRow>;
  @useResult
  $Res call({
    @JsonKey(name: 'month') String month,
    @JsonKey(name: 'income') String income,
    @JsonKey(name: 'expense') String expense,
  });
}

/// @nodoc
class _$MonthlyTrendRowCopyWithImpl<$Res, $Val extends MonthlyTrendRow>
    implements $MonthlyTrendRowCopyWith<$Res> {
  _$MonthlyTrendRowCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MonthlyTrendRow
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? month = null,
    Object? income = null,
    Object? expense = null,
  }) {
    return _then(
      _value.copyWith(
            month: null == month
                ? _value.month
                : month // ignore: cast_nullable_to_non_nullable
                      as String,
            income: null == income
                ? _value.income
                : income // ignore: cast_nullable_to_non_nullable
                      as String,
            expense: null == expense
                ? _value.expense
                : expense // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MonthlyTrendRowImplCopyWith<$Res>
    implements $MonthlyTrendRowCopyWith<$Res> {
  factory _$$MonthlyTrendRowImplCopyWith(
    _$MonthlyTrendRowImpl value,
    $Res Function(_$MonthlyTrendRowImpl) then,
  ) = __$$MonthlyTrendRowImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'month') String month,
    @JsonKey(name: 'income') String income,
    @JsonKey(name: 'expense') String expense,
  });
}

/// @nodoc
class __$$MonthlyTrendRowImplCopyWithImpl<$Res>
    extends _$MonthlyTrendRowCopyWithImpl<$Res, _$MonthlyTrendRowImpl>
    implements _$$MonthlyTrendRowImplCopyWith<$Res> {
  __$$MonthlyTrendRowImplCopyWithImpl(
    _$MonthlyTrendRowImpl _value,
    $Res Function(_$MonthlyTrendRowImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MonthlyTrendRow
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? month = null,
    Object? income = null,
    Object? expense = null,
  }) {
    return _then(
      _$MonthlyTrendRowImpl(
        month: null == month
            ? _value.month
            : month // ignore: cast_nullable_to_non_nullable
                  as String,
        income: null == income
            ? _value.income
            : income // ignore: cast_nullable_to_non_nullable
                  as String,
        expense: null == expense
            ? _value.expense
            : expense // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MonthlyTrendRowImpl implements _MonthlyTrendRow {
  const _$MonthlyTrendRowImpl({
    @JsonKey(name: 'month') required this.month,
    @JsonKey(name: 'income') this.income = '0',
    @JsonKey(name: 'expense') this.expense = '0',
  });

  factory _$MonthlyTrendRowImpl.fromJson(Map<String, dynamic> json) =>
      _$$MonthlyTrendRowImplFromJson(json);

  @override
  @JsonKey(name: 'month')
  final String month;
  @override
  @JsonKey(name: 'income')
  final String income;
  @override
  @JsonKey(name: 'expense')
  final String expense;

  @override
  String toString() {
    return 'MonthlyTrendRow(month: $month, income: $income, expense: $expense)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MonthlyTrendRowImpl &&
            (identical(other.month, month) || other.month == month) &&
            (identical(other.income, income) || other.income == income) &&
            (identical(other.expense, expense) || other.expense == expense));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, month, income, expense);

  /// Create a copy of MonthlyTrendRow
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MonthlyTrendRowImplCopyWith<_$MonthlyTrendRowImpl> get copyWith =>
      __$$MonthlyTrendRowImplCopyWithImpl<_$MonthlyTrendRowImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MonthlyTrendRowImplToJson(this);
  }
}

abstract class _MonthlyTrendRow implements MonthlyTrendRow {
  const factory _MonthlyTrendRow({
    @JsonKey(name: 'month') required final String month,
    @JsonKey(name: 'income') final String income,
    @JsonKey(name: 'expense') final String expense,
  }) = _$MonthlyTrendRowImpl;

  factory _MonthlyTrendRow.fromJson(Map<String, dynamic> json) =
      _$MonthlyTrendRowImpl.fromJson;

  @override
  @JsonKey(name: 'month')
  String get month;
  @override
  @JsonKey(name: 'income')
  String get income;
  @override
  @JsonKey(name: 'expense')
  String get expense;

  /// Create a copy of MonthlyTrendRow
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MonthlyTrendRowImplCopyWith<_$MonthlyTrendRowImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AssetTrendPoint _$AssetTrendPointFromJson(Map<String, dynamic> json) {
  return _AssetTrendPoint.fromJson(json);
}

/// @nodoc
mixin _$AssetTrendPoint {
  @JsonKey(name: 'date')
  String get date => throw _privateConstructorUsedError;
  @JsonKey(name: 'accountId')
  String get accountId => throw _privateConstructorUsedError;
  @JsonKey(name: 'balance')
  String get balance => throw _privateConstructorUsedError;

  /// Serializes this AssetTrendPoint to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AssetTrendPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AssetTrendPointCopyWith<AssetTrendPoint> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AssetTrendPointCopyWith<$Res> {
  factory $AssetTrendPointCopyWith(
    AssetTrendPoint value,
    $Res Function(AssetTrendPoint) then,
  ) = _$AssetTrendPointCopyWithImpl<$Res, AssetTrendPoint>;
  @useResult
  $Res call({
    @JsonKey(name: 'date') String date,
    @JsonKey(name: 'accountId') String accountId,
    @JsonKey(name: 'balance') String balance,
  });
}

/// @nodoc
class _$AssetTrendPointCopyWithImpl<$Res, $Val extends AssetTrendPoint>
    implements $AssetTrendPointCopyWith<$Res> {
  _$AssetTrendPointCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AssetTrendPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? accountId = null,
    Object? balance = null,
  }) {
    return _then(
      _value.copyWith(
            date: null == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as String,
            accountId: null == accountId
                ? _value.accountId
                : accountId // ignore: cast_nullable_to_non_nullable
                      as String,
            balance: null == balance
                ? _value.balance
                : balance // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AssetTrendPointImplCopyWith<$Res>
    implements $AssetTrendPointCopyWith<$Res> {
  factory _$$AssetTrendPointImplCopyWith(
    _$AssetTrendPointImpl value,
    $Res Function(_$AssetTrendPointImpl) then,
  ) = __$$AssetTrendPointImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'date') String date,
    @JsonKey(name: 'accountId') String accountId,
    @JsonKey(name: 'balance') String balance,
  });
}

/// @nodoc
class __$$AssetTrendPointImplCopyWithImpl<$Res>
    extends _$AssetTrendPointCopyWithImpl<$Res, _$AssetTrendPointImpl>
    implements _$$AssetTrendPointImplCopyWith<$Res> {
  __$$AssetTrendPointImplCopyWithImpl(
    _$AssetTrendPointImpl _value,
    $Res Function(_$AssetTrendPointImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AssetTrendPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? accountId = null,
    Object? balance = null,
  }) {
    return _then(
      _$AssetTrendPointImpl(
        date: null == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as String,
        accountId: null == accountId
            ? _value.accountId
            : accountId // ignore: cast_nullable_to_non_nullable
                  as String,
        balance: null == balance
            ? _value.balance
            : balance // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AssetTrendPointImpl implements _AssetTrendPoint {
  const _$AssetTrendPointImpl({
    @JsonKey(name: 'date') required this.date,
    @JsonKey(name: 'accountId') required this.accountId,
    @JsonKey(name: 'balance') this.balance = '0',
  });

  factory _$AssetTrendPointImpl.fromJson(Map<String, dynamic> json) =>
      _$$AssetTrendPointImplFromJson(json);

  @override
  @JsonKey(name: 'date')
  final String date;
  @override
  @JsonKey(name: 'accountId')
  final String accountId;
  @override
  @JsonKey(name: 'balance')
  final String balance;

  @override
  String toString() {
    return 'AssetTrendPoint(date: $date, accountId: $accountId, balance: $balance)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AssetTrendPointImpl &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.balance, balance) || other.balance == balance));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, date, accountId, balance);

  /// Create a copy of AssetTrendPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AssetTrendPointImplCopyWith<_$AssetTrendPointImpl> get copyWith =>
      __$$AssetTrendPointImplCopyWithImpl<_$AssetTrendPointImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AssetTrendPointImplToJson(this);
  }
}

abstract class _AssetTrendPoint implements AssetTrendPoint {
  const factory _AssetTrendPoint({
    @JsonKey(name: 'date') required final String date,
    @JsonKey(name: 'accountId') required final String accountId,
    @JsonKey(name: 'balance') final String balance,
  }) = _$AssetTrendPointImpl;

  factory _AssetTrendPoint.fromJson(Map<String, dynamic> json) =
      _$AssetTrendPointImpl.fromJson;

  @override
  @JsonKey(name: 'date')
  String get date;
  @override
  @JsonKey(name: 'accountId')
  String get accountId;
  @override
  @JsonKey(name: 'balance')
  String get balance;

  /// Create a copy of AssetTrendPoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AssetTrendPointImplCopyWith<_$AssetTrendPointImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SankeyFlowRow _$SankeyFlowRowFromJson(Map<String, dynamic> json) {
  return _SankeyFlowRow.fromJson(json);
}

/// @nodoc
mixin _$SankeyFlowRow {
  @JsonKey(name: 'source')
  String get source => throw _privateConstructorUsedError;
  @JsonKey(name: 'target')
  String get target => throw _privateConstructorUsedError;
  @JsonKey(name: 'value')
  String get value => throw _privateConstructorUsedError;

  /// Serializes this SankeyFlowRow to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SankeyFlowRow
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SankeyFlowRowCopyWith<SankeyFlowRow> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SankeyFlowRowCopyWith<$Res> {
  factory $SankeyFlowRowCopyWith(
    SankeyFlowRow value,
    $Res Function(SankeyFlowRow) then,
  ) = _$SankeyFlowRowCopyWithImpl<$Res, SankeyFlowRow>;
  @useResult
  $Res call({
    @JsonKey(name: 'source') String source,
    @JsonKey(name: 'target') String target,
    @JsonKey(name: 'value') String value,
  });
}

/// @nodoc
class _$SankeyFlowRowCopyWithImpl<$Res, $Val extends SankeyFlowRow>
    implements $SankeyFlowRowCopyWith<$Res> {
  _$SankeyFlowRowCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SankeyFlowRow
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? source = null,
    Object? target = null,
    Object? value = null,
  }) {
    return _then(
      _value.copyWith(
            source: null == source
                ? _value.source
                : source // ignore: cast_nullable_to_non_nullable
                      as String,
            target: null == target
                ? _value.target
                : target // ignore: cast_nullable_to_non_nullable
                      as String,
            value: null == value
                ? _value.value
                : value // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SankeyFlowRowImplCopyWith<$Res>
    implements $SankeyFlowRowCopyWith<$Res> {
  factory _$$SankeyFlowRowImplCopyWith(
    _$SankeyFlowRowImpl value,
    $Res Function(_$SankeyFlowRowImpl) then,
  ) = __$$SankeyFlowRowImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'source') String source,
    @JsonKey(name: 'target') String target,
    @JsonKey(name: 'value') String value,
  });
}

/// @nodoc
class __$$SankeyFlowRowImplCopyWithImpl<$Res>
    extends _$SankeyFlowRowCopyWithImpl<$Res, _$SankeyFlowRowImpl>
    implements _$$SankeyFlowRowImplCopyWith<$Res> {
  __$$SankeyFlowRowImplCopyWithImpl(
    _$SankeyFlowRowImpl _value,
    $Res Function(_$SankeyFlowRowImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SankeyFlowRow
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? source = null,
    Object? target = null,
    Object? value = null,
  }) {
    return _then(
      _$SankeyFlowRowImpl(
        source: null == source
            ? _value.source
            : source // ignore: cast_nullable_to_non_nullable
                  as String,
        target: null == target
            ? _value.target
            : target // ignore: cast_nullable_to_non_nullable
                  as String,
        value: null == value
            ? _value.value
            : value // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SankeyFlowRowImpl implements _SankeyFlowRow {
  const _$SankeyFlowRowImpl({
    @JsonKey(name: 'source') required this.source,
    @JsonKey(name: 'target') required this.target,
    @JsonKey(name: 'value') this.value = '0',
  });

  factory _$SankeyFlowRowImpl.fromJson(Map<String, dynamic> json) =>
      _$$SankeyFlowRowImplFromJson(json);

  @override
  @JsonKey(name: 'source')
  final String source;
  @override
  @JsonKey(name: 'target')
  final String target;
  @override
  @JsonKey(name: 'value')
  final String value;

  @override
  String toString() {
    return 'SankeyFlowRow(source: $source, target: $target, value: $value)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SankeyFlowRowImpl &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.target, target) || other.target == target) &&
            (identical(other.value, value) || other.value == value));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, source, target, value);

  /// Create a copy of SankeyFlowRow
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SankeyFlowRowImplCopyWith<_$SankeyFlowRowImpl> get copyWith =>
      __$$SankeyFlowRowImplCopyWithImpl<_$SankeyFlowRowImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SankeyFlowRowImplToJson(this);
  }
}

abstract class _SankeyFlowRow implements SankeyFlowRow {
  const factory _SankeyFlowRow({
    @JsonKey(name: 'source') required final String source,
    @JsonKey(name: 'target') required final String target,
    @JsonKey(name: 'value') final String value,
  }) = _$SankeyFlowRowImpl;

  factory _SankeyFlowRow.fromJson(Map<String, dynamic> json) =
      _$SankeyFlowRowImpl.fromJson;

  @override
  @JsonKey(name: 'source')
  String get source;
  @override
  @JsonKey(name: 'target')
  String get target;
  @override
  @JsonKey(name: 'value')
  String get value;

  /// Create a copy of SankeyFlowRow
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SankeyFlowRowImplCopyWith<_$SankeyFlowRowImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

HeatmapDayRow _$HeatmapDayRowFromJson(Map<String, dynamic> json) {
  return _HeatmapDayRow.fromJson(json);
}

/// @nodoc
mixin _$HeatmapDayRow {
  @JsonKey(name: 'date')
  String get date => throw _privateConstructorUsedError;
  @JsonKey(name: 'count')
  int get count => throw _privateConstructorUsedError;
  @JsonKey(name: 'amount')
  String get amount => throw _privateConstructorUsedError;

  /// Serializes this HeatmapDayRow to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HeatmapDayRow
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HeatmapDayRowCopyWith<HeatmapDayRow> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HeatmapDayRowCopyWith<$Res> {
  factory $HeatmapDayRowCopyWith(
    HeatmapDayRow value,
    $Res Function(HeatmapDayRow) then,
  ) = _$HeatmapDayRowCopyWithImpl<$Res, HeatmapDayRow>;
  @useResult
  $Res call({
    @JsonKey(name: 'date') String date,
    @JsonKey(name: 'count') int count,
    @JsonKey(name: 'amount') String amount,
  });
}

/// @nodoc
class _$HeatmapDayRowCopyWithImpl<$Res, $Val extends HeatmapDayRow>
    implements $HeatmapDayRowCopyWith<$Res> {
  _$HeatmapDayRowCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HeatmapDayRow
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? count = null,
    Object? amount = null,
  }) {
    return _then(
      _value.copyWith(
            date: null == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as String,
            count: null == count
                ? _value.count
                : count // ignore: cast_nullable_to_non_nullable
                      as int,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$HeatmapDayRowImplCopyWith<$Res>
    implements $HeatmapDayRowCopyWith<$Res> {
  factory _$$HeatmapDayRowImplCopyWith(
    _$HeatmapDayRowImpl value,
    $Res Function(_$HeatmapDayRowImpl) then,
  ) = __$$HeatmapDayRowImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'date') String date,
    @JsonKey(name: 'count') int count,
    @JsonKey(name: 'amount') String amount,
  });
}

/// @nodoc
class __$$HeatmapDayRowImplCopyWithImpl<$Res>
    extends _$HeatmapDayRowCopyWithImpl<$Res, _$HeatmapDayRowImpl>
    implements _$$HeatmapDayRowImplCopyWith<$Res> {
  __$$HeatmapDayRowImplCopyWithImpl(
    _$HeatmapDayRowImpl _value,
    $Res Function(_$HeatmapDayRowImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HeatmapDayRow
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? count = null,
    Object? amount = null,
  }) {
    return _then(
      _$HeatmapDayRowImpl(
        date: null == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as String,
        count: null == count
            ? _value.count
            : count // ignore: cast_nullable_to_non_nullable
                  as int,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$HeatmapDayRowImpl implements _HeatmapDayRow {
  const _$HeatmapDayRowImpl({
    @JsonKey(name: 'date') required this.date,
    @JsonKey(name: 'count') this.count = 0,
    @JsonKey(name: 'amount') this.amount = '0',
  });

  factory _$HeatmapDayRowImpl.fromJson(Map<String, dynamic> json) =>
      _$$HeatmapDayRowImplFromJson(json);

  @override
  @JsonKey(name: 'date')
  final String date;
  @override
  @JsonKey(name: 'count')
  final int count;
  @override
  @JsonKey(name: 'amount')
  final String amount;

  @override
  String toString() {
    return 'HeatmapDayRow(date: $date, count: $count, amount: $amount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HeatmapDayRowImpl &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, date, count, amount);

  /// Create a copy of HeatmapDayRow
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HeatmapDayRowImplCopyWith<_$HeatmapDayRowImpl> get copyWith =>
      __$$HeatmapDayRowImplCopyWithImpl<_$HeatmapDayRowImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HeatmapDayRowImplToJson(this);
  }
}

abstract class _HeatmapDayRow implements HeatmapDayRow {
  const factory _HeatmapDayRow({
    @JsonKey(name: 'date') required final String date,
    @JsonKey(name: 'count') final int count,
    @JsonKey(name: 'amount') final String amount,
  }) = _$HeatmapDayRowImpl;

  factory _HeatmapDayRow.fromJson(Map<String, dynamic> json) =
      _$HeatmapDayRowImpl.fromJson;

  @override
  @JsonKey(name: 'date')
  String get date;
  @override
  @JsonKey(name: 'count')
  int get count;
  @override
  @JsonKey(name: 'amount')
  String get amount;

  /// Create a copy of HeatmapDayRow
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HeatmapDayRowImplCopyWith<_$HeatmapDayRowImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AmountsQueryRow _$AmountsQueryRowFromJson(Map<String, dynamic> json) {
  return _AmountsQueryRow.fromJson(json);
}

/// @nodoc
mixin _$AmountsQueryRow {
  @JsonKey(name: 'dimensionId')
  String get dimensionId => throw _privateConstructorUsedError;
  @JsonKey(name: 'dimensionName')
  String get dimensionName => throw _privateConstructorUsedError;
  @JsonKey(name: 'totalIncome')
  String get totalIncome => throw _privateConstructorUsedError;
  @JsonKey(name: 'totalExpense')
  String get totalExpense => throw _privateConstructorUsedError;
  @JsonKey(name: 'net')
  String get net => throw _privateConstructorUsedError;
  @JsonKey(name: 'transactionCount')
  int get transactionCount => throw _privateConstructorUsedError;

  /// Serializes this AmountsQueryRow to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AmountsQueryRow
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AmountsQueryRowCopyWith<AmountsQueryRow> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AmountsQueryRowCopyWith<$Res> {
  factory $AmountsQueryRowCopyWith(
    AmountsQueryRow value,
    $Res Function(AmountsQueryRow) then,
  ) = _$AmountsQueryRowCopyWithImpl<$Res, AmountsQueryRow>;
  @useResult
  $Res call({
    @JsonKey(name: 'dimensionId') String dimensionId,
    @JsonKey(name: 'dimensionName') String dimensionName,
    @JsonKey(name: 'totalIncome') String totalIncome,
    @JsonKey(name: 'totalExpense') String totalExpense,
    @JsonKey(name: 'net') String net,
    @JsonKey(name: 'transactionCount') int transactionCount,
  });
}

/// @nodoc
class _$AmountsQueryRowCopyWithImpl<$Res, $Val extends AmountsQueryRow>
    implements $AmountsQueryRowCopyWith<$Res> {
  _$AmountsQueryRowCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AmountsQueryRow
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dimensionId = null,
    Object? dimensionName = null,
    Object? totalIncome = null,
    Object? totalExpense = null,
    Object? net = null,
    Object? transactionCount = null,
  }) {
    return _then(
      _value.copyWith(
            dimensionId: null == dimensionId
                ? _value.dimensionId
                : dimensionId // ignore: cast_nullable_to_non_nullable
                      as String,
            dimensionName: null == dimensionName
                ? _value.dimensionName
                : dimensionName // ignore: cast_nullable_to_non_nullable
                      as String,
            totalIncome: null == totalIncome
                ? _value.totalIncome
                : totalIncome // ignore: cast_nullable_to_non_nullable
                      as String,
            totalExpense: null == totalExpense
                ? _value.totalExpense
                : totalExpense // ignore: cast_nullable_to_non_nullable
                      as String,
            net: null == net
                ? _value.net
                : net // ignore: cast_nullable_to_non_nullable
                      as String,
            transactionCount: null == transactionCount
                ? _value.transactionCount
                : transactionCount // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AmountsQueryRowImplCopyWith<$Res>
    implements $AmountsQueryRowCopyWith<$Res> {
  factory _$$AmountsQueryRowImplCopyWith(
    _$AmountsQueryRowImpl value,
    $Res Function(_$AmountsQueryRowImpl) then,
  ) = __$$AmountsQueryRowImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'dimensionId') String dimensionId,
    @JsonKey(name: 'dimensionName') String dimensionName,
    @JsonKey(name: 'totalIncome') String totalIncome,
    @JsonKey(name: 'totalExpense') String totalExpense,
    @JsonKey(name: 'net') String net,
    @JsonKey(name: 'transactionCount') int transactionCount,
  });
}

/// @nodoc
class __$$AmountsQueryRowImplCopyWithImpl<$Res>
    extends _$AmountsQueryRowCopyWithImpl<$Res, _$AmountsQueryRowImpl>
    implements _$$AmountsQueryRowImplCopyWith<$Res> {
  __$$AmountsQueryRowImplCopyWithImpl(
    _$AmountsQueryRowImpl _value,
    $Res Function(_$AmountsQueryRowImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AmountsQueryRow
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dimensionId = null,
    Object? dimensionName = null,
    Object? totalIncome = null,
    Object? totalExpense = null,
    Object? net = null,
    Object? transactionCount = null,
  }) {
    return _then(
      _$AmountsQueryRowImpl(
        dimensionId: null == dimensionId
            ? _value.dimensionId
            : dimensionId // ignore: cast_nullable_to_non_nullable
                  as String,
        dimensionName: null == dimensionName
            ? _value.dimensionName
            : dimensionName // ignore: cast_nullable_to_non_nullable
                  as String,
        totalIncome: null == totalIncome
            ? _value.totalIncome
            : totalIncome // ignore: cast_nullable_to_non_nullable
                  as String,
        totalExpense: null == totalExpense
            ? _value.totalExpense
            : totalExpense // ignore: cast_nullable_to_non_nullable
                  as String,
        net: null == net
            ? _value.net
            : net // ignore: cast_nullable_to_non_nullable
                  as String,
        transactionCount: null == transactionCount
            ? _value.transactionCount
            : transactionCount // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AmountsQueryRowImpl implements _AmountsQueryRow {
  const _$AmountsQueryRowImpl({
    @JsonKey(name: 'dimensionId') required this.dimensionId,
    @JsonKey(name: 'dimensionName') required this.dimensionName,
    @JsonKey(name: 'totalIncome') this.totalIncome = '0',
    @JsonKey(name: 'totalExpense') this.totalExpense = '0',
    @JsonKey(name: 'net') this.net = '0',
    @JsonKey(name: 'transactionCount') this.transactionCount = 0,
  });

  factory _$AmountsQueryRowImpl.fromJson(Map<String, dynamic> json) =>
      _$$AmountsQueryRowImplFromJson(json);

  @override
  @JsonKey(name: 'dimensionId')
  final String dimensionId;
  @override
  @JsonKey(name: 'dimensionName')
  final String dimensionName;
  @override
  @JsonKey(name: 'totalIncome')
  final String totalIncome;
  @override
  @JsonKey(name: 'totalExpense')
  final String totalExpense;
  @override
  @JsonKey(name: 'net')
  final String net;
  @override
  @JsonKey(name: 'transactionCount')
  final int transactionCount;

  @override
  String toString() {
    return 'AmountsQueryRow(dimensionId: $dimensionId, dimensionName: $dimensionName, totalIncome: $totalIncome, totalExpense: $totalExpense, net: $net, transactionCount: $transactionCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AmountsQueryRowImpl &&
            (identical(other.dimensionId, dimensionId) ||
                other.dimensionId == dimensionId) &&
            (identical(other.dimensionName, dimensionName) ||
                other.dimensionName == dimensionName) &&
            (identical(other.totalIncome, totalIncome) ||
                other.totalIncome == totalIncome) &&
            (identical(other.totalExpense, totalExpense) ||
                other.totalExpense == totalExpense) &&
            (identical(other.net, net) || other.net == net) &&
            (identical(other.transactionCount, transactionCount) ||
                other.transactionCount == transactionCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    dimensionId,
    dimensionName,
    totalIncome,
    totalExpense,
    net,
    transactionCount,
  );

  /// Create a copy of AmountsQueryRow
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AmountsQueryRowImplCopyWith<_$AmountsQueryRowImpl> get copyWith =>
      __$$AmountsQueryRowImplCopyWithImpl<_$AmountsQueryRowImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AmountsQueryRowImplToJson(this);
  }
}

abstract class _AmountsQueryRow implements AmountsQueryRow {
  const factory _AmountsQueryRow({
    @JsonKey(name: 'dimensionId') required final String dimensionId,
    @JsonKey(name: 'dimensionName') required final String dimensionName,
    @JsonKey(name: 'totalIncome') final String totalIncome,
    @JsonKey(name: 'totalExpense') final String totalExpense,
    @JsonKey(name: 'net') final String net,
    @JsonKey(name: 'transactionCount') final int transactionCount,
  }) = _$AmountsQueryRowImpl;

  factory _AmountsQueryRow.fromJson(Map<String, dynamic> json) =
      _$AmountsQueryRowImpl.fromJson;

  @override
  @JsonKey(name: 'dimensionId')
  String get dimensionId;
  @override
  @JsonKey(name: 'dimensionName')
  String get dimensionName;
  @override
  @JsonKey(name: 'totalIncome')
  String get totalIncome;
  @override
  @JsonKey(name: 'totalExpense')
  String get totalExpense;
  @override
  @JsonKey(name: 'net')
  String get net;
  @override
  @JsonKey(name: 'transactionCount')
  int get transactionCount;

  /// Create a copy of AmountsQueryRow
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AmountsQueryRowImplCopyWith<_$AmountsQueryRowImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ExplorerSettings _$ExplorerSettingsFromJson(Map<String, dynamic> json) {
  return _ExplorerSettings.fromJson(json);
}

/// @nodoc
mixin _$ExplorerSettings {
  @JsonKey(name: 'chartType')
  ExplorerChartType get chartType => throw _privateConstructorUsedError;
  @JsonKey(name: 'description')
  String? get description => throw _privateConstructorUsedError;
  @JsonKey(name: 'startTime')
  int? get startTime => throw _privateConstructorUsedError;
  @JsonKey(name: 'endTime')
  int? get endTime => throw _privateConstructorUsedError;
  @JsonKey(name: 'accountIds')
  List<String>? get accountIds => throw _privateConstructorUsedError;
  @JsonKey(name: 'categoryIds')
  List<String>? get categoryIds => throw _privateConstructorUsedError;
  @JsonKey(name: 'tagIds')
  List<String>? get tagIds => throw _privateConstructorUsedError;
  @JsonKey(name: 'type')
  TransactionType? get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'favorite')
  bool? get isFavorite => throw _privateConstructorUsedError;
  @JsonKey(name: 'pinned')
  bool? get isPinned => throw _privateConstructorUsedError;
  @JsonKey(name: 'shared')
  bool? get isShared => throw _privateConstructorUsedError;
  @JsonKey(name: 'accountScope')
  List<String>? get accountScope => throw _privateConstructorUsedError;

  /// Serializes this ExplorerSettings to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ExplorerSettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExplorerSettingsCopyWith<ExplorerSettings> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExplorerSettingsCopyWith<$Res> {
  factory $ExplorerSettingsCopyWith(
    ExplorerSettings value,
    $Res Function(ExplorerSettings) then,
  ) = _$ExplorerSettingsCopyWithImpl<$Res, ExplorerSettings>;
  @useResult
  $Res call({
    @JsonKey(name: 'chartType') ExplorerChartType chartType,
    @JsonKey(name: 'description') String? description,
    @JsonKey(name: 'startTime') int? startTime,
    @JsonKey(name: 'endTime') int? endTime,
    @JsonKey(name: 'accountIds') List<String>? accountIds,
    @JsonKey(name: 'categoryIds') List<String>? categoryIds,
    @JsonKey(name: 'tagIds') List<String>? tagIds,
    @JsonKey(name: 'type') TransactionType? type,
    @JsonKey(name: 'favorite') bool? isFavorite,
    @JsonKey(name: 'pinned') bool? isPinned,
    @JsonKey(name: 'shared') bool? isShared,
    @JsonKey(name: 'accountScope') List<String>? accountScope,
  });
}

/// @nodoc
class _$ExplorerSettingsCopyWithImpl<$Res, $Val extends ExplorerSettings>
    implements $ExplorerSettingsCopyWith<$Res> {
  _$ExplorerSettingsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExplorerSettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? chartType = null,
    Object? description = freezed,
    Object? startTime = freezed,
    Object? endTime = freezed,
    Object? accountIds = freezed,
    Object? categoryIds = freezed,
    Object? tagIds = freezed,
    Object? type = freezed,
    Object? isFavorite = freezed,
    Object? isPinned = freezed,
    Object? isShared = freezed,
    Object? accountScope = freezed,
  }) {
    return _then(
      _value.copyWith(
            chartType: null == chartType
                ? _value.chartType
                : chartType // ignore: cast_nullable_to_non_nullable
                      as ExplorerChartType,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            startTime: freezed == startTime
                ? _value.startTime
                : startTime // ignore: cast_nullable_to_non_nullable
                      as int?,
            endTime: freezed == endTime
                ? _value.endTime
                : endTime // ignore: cast_nullable_to_non_nullable
                      as int?,
            accountIds: freezed == accountIds
                ? _value.accountIds
                : accountIds // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            categoryIds: freezed == categoryIds
                ? _value.categoryIds
                : categoryIds // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            tagIds: freezed == tagIds
                ? _value.tagIds
                : tagIds // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            type: freezed == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as TransactionType?,
            isFavorite: freezed == isFavorite
                ? _value.isFavorite
                : isFavorite // ignore: cast_nullable_to_non_nullable
                      as bool?,
            isPinned: freezed == isPinned
                ? _value.isPinned
                : isPinned // ignore: cast_nullable_to_non_nullable
                      as bool?,
            isShared: freezed == isShared
                ? _value.isShared
                : isShared // ignore: cast_nullable_to_non_nullable
                      as bool?,
            accountScope: freezed == accountScope
                ? _value.accountScope
                : accountScope // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ExplorerSettingsImplCopyWith<$Res>
    implements $ExplorerSettingsCopyWith<$Res> {
  factory _$$ExplorerSettingsImplCopyWith(
    _$ExplorerSettingsImpl value,
    $Res Function(_$ExplorerSettingsImpl) then,
  ) = __$$ExplorerSettingsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'chartType') ExplorerChartType chartType,
    @JsonKey(name: 'description') String? description,
    @JsonKey(name: 'startTime') int? startTime,
    @JsonKey(name: 'endTime') int? endTime,
    @JsonKey(name: 'accountIds') List<String>? accountIds,
    @JsonKey(name: 'categoryIds') List<String>? categoryIds,
    @JsonKey(name: 'tagIds') List<String>? tagIds,
    @JsonKey(name: 'type') TransactionType? type,
    @JsonKey(name: 'favorite') bool? isFavorite,
    @JsonKey(name: 'pinned') bool? isPinned,
    @JsonKey(name: 'shared') bool? isShared,
    @JsonKey(name: 'accountScope') List<String>? accountScope,
  });
}

/// @nodoc
class __$$ExplorerSettingsImplCopyWithImpl<$Res>
    extends _$ExplorerSettingsCopyWithImpl<$Res, _$ExplorerSettingsImpl>
    implements _$$ExplorerSettingsImplCopyWith<$Res> {
  __$$ExplorerSettingsImplCopyWithImpl(
    _$ExplorerSettingsImpl _value,
    $Res Function(_$ExplorerSettingsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ExplorerSettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? chartType = null,
    Object? description = freezed,
    Object? startTime = freezed,
    Object? endTime = freezed,
    Object? accountIds = freezed,
    Object? categoryIds = freezed,
    Object? tagIds = freezed,
    Object? type = freezed,
    Object? isFavorite = freezed,
    Object? isPinned = freezed,
    Object? isShared = freezed,
    Object? accountScope = freezed,
  }) {
    return _then(
      _$ExplorerSettingsImpl(
        chartType: null == chartType
            ? _value.chartType
            : chartType // ignore: cast_nullable_to_non_nullable
                  as ExplorerChartType,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        startTime: freezed == startTime
            ? _value.startTime
            : startTime // ignore: cast_nullable_to_non_nullable
                  as int?,
        endTime: freezed == endTime
            ? _value.endTime
            : endTime // ignore: cast_nullable_to_non_nullable
                  as int?,
        accountIds: freezed == accountIds
            ? _value._accountIds
            : accountIds // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        categoryIds: freezed == categoryIds
            ? _value._categoryIds
            : categoryIds // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        tagIds: freezed == tagIds
            ? _value._tagIds
            : tagIds // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        type: freezed == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as TransactionType?,
        isFavorite: freezed == isFavorite
            ? _value.isFavorite
            : isFavorite // ignore: cast_nullable_to_non_nullable
                  as bool?,
        isPinned: freezed == isPinned
            ? _value.isPinned
            : isPinned // ignore: cast_nullable_to_non_nullable
                  as bool?,
        isShared: freezed == isShared
            ? _value.isShared
            : isShared // ignore: cast_nullable_to_non_nullable
                  as bool?,
        accountScope: freezed == accountScope
            ? _value._accountScope
            : accountScope // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ExplorerSettingsImpl extends _ExplorerSettings {
  const _$ExplorerSettingsImpl({
    @JsonKey(name: 'chartType') required this.chartType,
    @JsonKey(name: 'description') this.description,
    @JsonKey(name: 'startTime') this.startTime,
    @JsonKey(name: 'endTime') this.endTime,
    @JsonKey(name: 'accountIds') final List<String>? accountIds,
    @JsonKey(name: 'categoryIds') final List<String>? categoryIds,
    @JsonKey(name: 'tagIds') final List<String>? tagIds,
    @JsonKey(name: 'type') this.type,
    @JsonKey(name: 'favorite') this.isFavorite,
    @JsonKey(name: 'pinned') this.isPinned,
    @JsonKey(name: 'shared') this.isShared,
    @JsonKey(name: 'accountScope') final List<String>? accountScope,
  }) : _accountIds = accountIds,
       _categoryIds = categoryIds,
       _tagIds = tagIds,
       _accountScope = accountScope,
       super._();

  factory _$ExplorerSettingsImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExplorerSettingsImplFromJson(json);

  @override
  @JsonKey(name: 'chartType')
  final ExplorerChartType chartType;
  @override
  @JsonKey(name: 'description')
  final String? description;
  @override
  @JsonKey(name: 'startTime')
  final int? startTime;
  @override
  @JsonKey(name: 'endTime')
  final int? endTime;
  final List<String>? _accountIds;
  @override
  @JsonKey(name: 'accountIds')
  List<String>? get accountIds {
    final value = _accountIds;
    if (value == null) return null;
    if (_accountIds is EqualUnmodifiableListView) return _accountIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<String>? _categoryIds;
  @override
  @JsonKey(name: 'categoryIds')
  List<String>? get categoryIds {
    final value = _categoryIds;
    if (value == null) return null;
    if (_categoryIds is EqualUnmodifiableListView) return _categoryIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<String>? _tagIds;
  @override
  @JsonKey(name: 'tagIds')
  List<String>? get tagIds {
    final value = _tagIds;
    if (value == null) return null;
    if (_tagIds is EqualUnmodifiableListView) return _tagIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: 'type')
  final TransactionType? type;
  @override
  @JsonKey(name: 'favorite')
  final bool? isFavorite;
  @override
  @JsonKey(name: 'pinned')
  final bool? isPinned;
  @override
  @JsonKey(name: 'shared')
  final bool? isShared;
  final List<String>? _accountScope;
  @override
  @JsonKey(name: 'accountScope')
  List<String>? get accountScope {
    final value = _accountScope;
    if (value == null) return null;
    if (_accountScope is EqualUnmodifiableListView) return _accountScope;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'ExplorerSettings(chartType: $chartType, description: $description, startTime: $startTime, endTime: $endTime, accountIds: $accountIds, categoryIds: $categoryIds, tagIds: $tagIds, type: $type, isFavorite: $isFavorite, isPinned: $isPinned, isShared: $isShared, accountScope: $accountScope)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExplorerSettingsImpl &&
            (identical(other.chartType, chartType) ||
                other.chartType == chartType) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            const DeepCollectionEquality().equals(
              other._accountIds,
              _accountIds,
            ) &&
            const DeepCollectionEquality().equals(
              other._categoryIds,
              _categoryIds,
            ) &&
            const DeepCollectionEquality().equals(other._tagIds, _tagIds) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.isFavorite, isFavorite) ||
                other.isFavorite == isFavorite) &&
            (identical(other.isPinned, isPinned) ||
                other.isPinned == isPinned) &&
            (identical(other.isShared, isShared) ||
                other.isShared == isShared) &&
            const DeepCollectionEquality().equals(
              other._accountScope,
              _accountScope,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    chartType,
    description,
    startTime,
    endTime,
    const DeepCollectionEquality().hash(_accountIds),
    const DeepCollectionEquality().hash(_categoryIds),
    const DeepCollectionEquality().hash(_tagIds),
    type,
    isFavorite,
    isPinned,
    isShared,
    const DeepCollectionEquality().hash(_accountScope),
  );

  /// Create a copy of ExplorerSettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExplorerSettingsImplCopyWith<_$ExplorerSettingsImpl> get copyWith =>
      __$$ExplorerSettingsImplCopyWithImpl<_$ExplorerSettingsImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ExplorerSettingsImplToJson(this);
  }
}

abstract class _ExplorerSettings extends ExplorerSettings {
  const factory _ExplorerSettings({
    @JsonKey(name: 'chartType') required final ExplorerChartType chartType,
    @JsonKey(name: 'description') final String? description,
    @JsonKey(name: 'startTime') final int? startTime,
    @JsonKey(name: 'endTime') final int? endTime,
    @JsonKey(name: 'accountIds') final List<String>? accountIds,
    @JsonKey(name: 'categoryIds') final List<String>? categoryIds,
    @JsonKey(name: 'tagIds') final List<String>? tagIds,
    @JsonKey(name: 'type') final TransactionType? type,
    @JsonKey(name: 'favorite') final bool? isFavorite,
    @JsonKey(name: 'pinned') final bool? isPinned,
    @JsonKey(name: 'shared') final bool? isShared,
    @JsonKey(name: 'accountScope') final List<String>? accountScope,
  }) = _$ExplorerSettingsImpl;
  const _ExplorerSettings._() : super._();

  factory _ExplorerSettings.fromJson(Map<String, dynamic> json) =
      _$ExplorerSettingsImpl.fromJson;

  @override
  @JsonKey(name: 'chartType')
  ExplorerChartType get chartType;
  @override
  @JsonKey(name: 'description')
  String? get description;
  @override
  @JsonKey(name: 'startTime')
  int? get startTime;
  @override
  @JsonKey(name: 'endTime')
  int? get endTime;
  @override
  @JsonKey(name: 'accountIds')
  List<String>? get accountIds;
  @override
  @JsonKey(name: 'categoryIds')
  List<String>? get categoryIds;
  @override
  @JsonKey(name: 'tagIds')
  List<String>? get tagIds;
  @override
  @JsonKey(name: 'type')
  TransactionType? get type;
  @override
  @JsonKey(name: 'favorite')
  bool? get isFavorite;
  @override
  @JsonKey(name: 'pinned')
  bool? get isPinned;
  @override
  @JsonKey(name: 'shared')
  bool? get isShared;
  @override
  @JsonKey(name: 'accountScope')
  List<String>? get accountScope;

  /// Create a copy of ExplorerSettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExplorerSettingsImplCopyWith<_$ExplorerSettingsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ExplorerCreate _$ExplorerCreateFromJson(Map<String, dynamic> json) {
  return _ExplorerCreate.fromJson(json);
}

/// @nodoc
mixin _$ExplorerCreate {
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'settingsJson')
  String get settingsJson => throw _privateConstructorUsedError;
  @JsonKey(name: 'displayOrder')
  int get displayOrder => throw _privateConstructorUsedError;

  /// Serializes this ExplorerCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ExplorerCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExplorerCreateCopyWith<ExplorerCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExplorerCreateCopyWith<$Res> {
  factory $ExplorerCreateCopyWith(
    ExplorerCreate value,
    $Res Function(ExplorerCreate) then,
  ) = _$ExplorerCreateCopyWithImpl<$Res, ExplorerCreate>;
  @useResult
  $Res call({
    String name,
    @JsonKey(name: 'settingsJson') String settingsJson,
    @JsonKey(name: 'displayOrder') int displayOrder,
  });
}

/// @nodoc
class _$ExplorerCreateCopyWithImpl<$Res, $Val extends ExplorerCreate>
    implements $ExplorerCreateCopyWith<$Res> {
  _$ExplorerCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExplorerCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? settingsJson = null,
    Object? displayOrder = null,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            settingsJson: null == settingsJson
                ? _value.settingsJson
                : settingsJson // ignore: cast_nullable_to_non_nullable
                      as String,
            displayOrder: null == displayOrder
                ? _value.displayOrder
                : displayOrder // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ExplorerCreateImplCopyWith<$Res>
    implements $ExplorerCreateCopyWith<$Res> {
  factory _$$ExplorerCreateImplCopyWith(
    _$ExplorerCreateImpl value,
    $Res Function(_$ExplorerCreateImpl) then,
  ) = __$$ExplorerCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    @JsonKey(name: 'settingsJson') String settingsJson,
    @JsonKey(name: 'displayOrder') int displayOrder,
  });
}

/// @nodoc
class __$$ExplorerCreateImplCopyWithImpl<$Res>
    extends _$ExplorerCreateCopyWithImpl<$Res, _$ExplorerCreateImpl>
    implements _$$ExplorerCreateImplCopyWith<$Res> {
  __$$ExplorerCreateImplCopyWithImpl(
    _$ExplorerCreateImpl _value,
    $Res Function(_$ExplorerCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ExplorerCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? settingsJson = null,
    Object? displayOrder = null,
  }) {
    return _then(
      _$ExplorerCreateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        settingsJson: null == settingsJson
            ? _value.settingsJson
            : settingsJson // ignore: cast_nullable_to_non_nullable
                  as String,
        displayOrder: null == displayOrder
            ? _value.displayOrder
            : displayOrder // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ExplorerCreateImpl implements _ExplorerCreate {
  const _$ExplorerCreateImpl({
    required this.name,
    @JsonKey(name: 'settingsJson') required this.settingsJson,
    @JsonKey(name: 'displayOrder') required this.displayOrder,
  });

  factory _$ExplorerCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExplorerCreateImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey(name: 'settingsJson')
  final String settingsJson;
  @override
  @JsonKey(name: 'displayOrder')
  final int displayOrder;

  @override
  String toString() {
    return 'ExplorerCreate(name: $name, settingsJson: $settingsJson, displayOrder: $displayOrder)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExplorerCreateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.settingsJson, settingsJson) ||
                other.settingsJson == settingsJson) &&
            (identical(other.displayOrder, displayOrder) ||
                other.displayOrder == displayOrder));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, name, settingsJson, displayOrder);

  /// Create a copy of ExplorerCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExplorerCreateImplCopyWith<_$ExplorerCreateImpl> get copyWith =>
      __$$ExplorerCreateImplCopyWithImpl<_$ExplorerCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ExplorerCreateImplToJson(this);
  }
}

abstract class _ExplorerCreate implements ExplorerCreate {
  const factory _ExplorerCreate({
    required final String name,
    @JsonKey(name: 'settingsJson') required final String settingsJson,
    @JsonKey(name: 'displayOrder') required final int displayOrder,
  }) = _$ExplorerCreateImpl;

  factory _ExplorerCreate.fromJson(Map<String, dynamic> json) =
      _$ExplorerCreateImpl.fromJson;

  @override
  String get name;
  @override
  @JsonKey(name: 'settingsJson')
  String get settingsJson;
  @override
  @JsonKey(name: 'displayOrder')
  int get displayOrder;

  /// Create a copy of ExplorerCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExplorerCreateImplCopyWith<_$ExplorerCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ExplorerUpdate _$ExplorerUpdateFromJson(Map<String, dynamic> json) {
  return _ExplorerUpdate.fromJson(json);
}

/// @nodoc
mixin _$ExplorerUpdate {
  String? get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'settingsJson')
  String? get settingsJson => throw _privateConstructorUsedError;
  @JsonKey(name: 'displayOrder')
  int? get displayOrder => throw _privateConstructorUsedError;

  /// Serializes this ExplorerUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ExplorerUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExplorerUpdateCopyWith<ExplorerUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExplorerUpdateCopyWith<$Res> {
  factory $ExplorerUpdateCopyWith(
    ExplorerUpdate value,
    $Res Function(ExplorerUpdate) then,
  ) = _$ExplorerUpdateCopyWithImpl<$Res, ExplorerUpdate>;
  @useResult
  $Res call({
    String? name,
    @JsonKey(name: 'settingsJson') String? settingsJson,
    @JsonKey(name: 'displayOrder') int? displayOrder,
  });
}

/// @nodoc
class _$ExplorerUpdateCopyWithImpl<$Res, $Val extends ExplorerUpdate>
    implements $ExplorerUpdateCopyWith<$Res> {
  _$ExplorerUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExplorerUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? settingsJson = freezed,
    Object? displayOrder = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            settingsJson: freezed == settingsJson
                ? _value.settingsJson
                : settingsJson // ignore: cast_nullable_to_non_nullable
                      as String?,
            displayOrder: freezed == displayOrder
                ? _value.displayOrder
                : displayOrder // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ExplorerUpdateImplCopyWith<$Res>
    implements $ExplorerUpdateCopyWith<$Res> {
  factory _$$ExplorerUpdateImplCopyWith(
    _$ExplorerUpdateImpl value,
    $Res Function(_$ExplorerUpdateImpl) then,
  ) = __$$ExplorerUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? name,
    @JsonKey(name: 'settingsJson') String? settingsJson,
    @JsonKey(name: 'displayOrder') int? displayOrder,
  });
}

/// @nodoc
class __$$ExplorerUpdateImplCopyWithImpl<$Res>
    extends _$ExplorerUpdateCopyWithImpl<$Res, _$ExplorerUpdateImpl>
    implements _$$ExplorerUpdateImplCopyWith<$Res> {
  __$$ExplorerUpdateImplCopyWithImpl(
    _$ExplorerUpdateImpl _value,
    $Res Function(_$ExplorerUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ExplorerUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? settingsJson = freezed,
    Object? displayOrder = freezed,
  }) {
    return _then(
      _$ExplorerUpdateImpl(
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        settingsJson: freezed == settingsJson
            ? _value.settingsJson
            : settingsJson // ignore: cast_nullable_to_non_nullable
                  as String?,
        displayOrder: freezed == displayOrder
            ? _value.displayOrder
            : displayOrder // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ExplorerUpdateImpl implements _ExplorerUpdate {
  const _$ExplorerUpdateImpl({
    this.name,
    @JsonKey(name: 'settingsJson') this.settingsJson,
    @JsonKey(name: 'displayOrder') this.displayOrder,
  });

  factory _$ExplorerUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExplorerUpdateImplFromJson(json);

  @override
  final String? name;
  @override
  @JsonKey(name: 'settingsJson')
  final String? settingsJson;
  @override
  @JsonKey(name: 'displayOrder')
  final int? displayOrder;

  @override
  String toString() {
    return 'ExplorerUpdate(name: $name, settingsJson: $settingsJson, displayOrder: $displayOrder)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExplorerUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.settingsJson, settingsJson) ||
                other.settingsJson == settingsJson) &&
            (identical(other.displayOrder, displayOrder) ||
                other.displayOrder == displayOrder));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, name, settingsJson, displayOrder);

  /// Create a copy of ExplorerUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExplorerUpdateImplCopyWith<_$ExplorerUpdateImpl> get copyWith =>
      __$$ExplorerUpdateImplCopyWithImpl<_$ExplorerUpdateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ExplorerUpdateImplToJson(this);
  }
}

abstract class _ExplorerUpdate implements ExplorerUpdate {
  const factory _ExplorerUpdate({
    final String? name,
    @JsonKey(name: 'settingsJson') final String? settingsJson,
    @JsonKey(name: 'displayOrder') final int? displayOrder,
  }) = _$ExplorerUpdateImpl;

  factory _ExplorerUpdate.fromJson(Map<String, dynamic> json) =
      _$ExplorerUpdateImpl.fromJson;

  @override
  String? get name;
  @override
  @JsonKey(name: 'settingsJson')
  String? get settingsJson;
  @override
  @JsonKey(name: 'displayOrder')
  int? get displayOrder;

  /// Create a copy of ExplorerUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExplorerUpdateImplCopyWith<_$ExplorerUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ExplorerOut _$ExplorerOutFromJson(Map<String, dynamic> json) {
  return _ExplorerOut.fromJson(json);
}

/// @nodoc
mixin _$ExplorerOut {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'settingsJson')
  String get settingsJson => throw _privateConstructorUsedError;
  @JsonKey(name: 'displayOrder')
  int get displayOrder => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this ExplorerOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ExplorerOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExplorerOutCopyWith<ExplorerOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExplorerOutCopyWith<$Res> {
  factory $ExplorerOutCopyWith(
    ExplorerOut value,
    $Res Function(ExplorerOut) then,
  ) = _$ExplorerOutCopyWithImpl<$Res, ExplorerOut>;
  @useResult
  $Res call({
    String id,
    String name,
    @JsonKey(name: 'settingsJson') String settingsJson,
    @JsonKey(name: 'displayOrder') int displayOrder,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$ExplorerOutCopyWithImpl<$Res, $Val extends ExplorerOut>
    implements $ExplorerOutCopyWith<$Res> {
  _$ExplorerOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExplorerOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? settingsJson = null,
    Object? displayOrder = null,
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
            settingsJson: null == settingsJson
                ? _value.settingsJson
                : settingsJson // ignore: cast_nullable_to_non_nullable
                      as String,
            displayOrder: null == displayOrder
                ? _value.displayOrder
                : displayOrder // ignore: cast_nullable_to_non_nullable
                      as int,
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
abstract class _$$ExplorerOutImplCopyWith<$Res>
    implements $ExplorerOutCopyWith<$Res> {
  factory _$$ExplorerOutImplCopyWith(
    _$ExplorerOutImpl value,
    $Res Function(_$ExplorerOutImpl) then,
  ) = __$$ExplorerOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    @JsonKey(name: 'settingsJson') String settingsJson,
    @JsonKey(name: 'displayOrder') int displayOrder,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$ExplorerOutImplCopyWithImpl<$Res>
    extends _$ExplorerOutCopyWithImpl<$Res, _$ExplorerOutImpl>
    implements _$$ExplorerOutImplCopyWith<$Res> {
  __$$ExplorerOutImplCopyWithImpl(
    _$ExplorerOutImpl _value,
    $Res Function(_$ExplorerOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ExplorerOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? settingsJson = null,
    Object? displayOrder = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$ExplorerOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        settingsJson: null == settingsJson
            ? _value.settingsJson
            : settingsJson // ignore: cast_nullable_to_non_nullable
                  as String,
        displayOrder: null == displayOrder
            ? _value.displayOrder
            : displayOrder // ignore: cast_nullable_to_non_nullable
                  as int,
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
class _$ExplorerOutImpl extends _ExplorerOut {
  const _$ExplorerOutImpl({
    required this.id,
    required this.name,
    @JsonKey(name: 'settingsJson') required this.settingsJson,
    @JsonKey(name: 'displayOrder') required this.displayOrder,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
  }) : super._();

  factory _$ExplorerOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExplorerOutImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey(name: 'settingsJson')
  final String settingsJson;
  @override
  @JsonKey(name: 'displayOrder')
  final int displayOrder;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'ExplorerOut(id: $id, name: $name, settingsJson: $settingsJson, displayOrder: $displayOrder, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExplorerOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.settingsJson, settingsJson) ||
                other.settingsJson == settingsJson) &&
            (identical(other.displayOrder, displayOrder) ||
                other.displayOrder == displayOrder) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    settingsJson,
    displayOrder,
    createdAt,
    updatedAt,
  );

  /// Create a copy of ExplorerOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExplorerOutImplCopyWith<_$ExplorerOutImpl> get copyWith =>
      __$$ExplorerOutImplCopyWithImpl<_$ExplorerOutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ExplorerOutImplToJson(this);
  }
}

abstract class _ExplorerOut extends ExplorerOut {
  const factory _ExplorerOut({
    required final String id,
    required final String name,
    @JsonKey(name: 'settingsJson') required final String settingsJson,
    @JsonKey(name: 'displayOrder') required final int displayOrder,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
  }) = _$ExplorerOutImpl;
  const _ExplorerOut._() : super._();

  factory _ExplorerOut.fromJson(Map<String, dynamic> json) =
      _$ExplorerOutImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  @JsonKey(name: 'settingsJson')
  String get settingsJson;
  @override
  @JsonKey(name: 'displayOrder')
  int get displayOrder;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;

  /// Create a copy of ExplorerOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExplorerOutImplCopyWith<_$ExplorerOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FormatPreferences _$FormatPreferencesFromJson(Map<String, dynamic> json) {
  return _FormatPreferences.fromJson(json);
}

/// @nodoc
mixin _$FormatPreferences {
  @JsonKey(name: 'dateFormat')
  String get dateFormat => throw _privateConstructorUsedError;
  @JsonKey(name: 'timeFormat')
  TimeFormat get timeFormat => throw _privateConstructorUsedError;
  @JsonKey(name: 'numberFormat')
  String get numberFormat => throw _privateConstructorUsedError;
  @JsonKey(name: 'firstDayOfWeek')
  FirstDayOfWeek get firstDayOfWeek => throw _privateConstructorUsedError;
  @JsonKey(name: 'calendarSystem')
  CalendarSystem get calendarSystem => throw _privateConstructorUsedError;
  @JsonKey(name: 'decimalPrecision')
  int get decimalPrecision => throw _privateConstructorUsedError;
  @JsonKey(name: 'negativeFormat')
  NegativeFormat get negativeFormat => throw _privateConstructorUsedError;
  @JsonKey(name: 'fiscalYearStart')
  int get fiscalYearStart => throw _privateConstructorUsedError;

  /// Serializes this FormatPreferences to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FormatPreferences
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FormatPreferencesCopyWith<FormatPreferences> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FormatPreferencesCopyWith<$Res> {
  factory $FormatPreferencesCopyWith(
    FormatPreferences value,
    $Res Function(FormatPreferences) then,
  ) = _$FormatPreferencesCopyWithImpl<$Res, FormatPreferences>;
  @useResult
  $Res call({
    @JsonKey(name: 'dateFormat') String dateFormat,
    @JsonKey(name: 'timeFormat') TimeFormat timeFormat,
    @JsonKey(name: 'numberFormat') String numberFormat,
    @JsonKey(name: 'firstDayOfWeek') FirstDayOfWeek firstDayOfWeek,
    @JsonKey(name: 'calendarSystem') CalendarSystem calendarSystem,
    @JsonKey(name: 'decimalPrecision') int decimalPrecision,
    @JsonKey(name: 'negativeFormat') NegativeFormat negativeFormat,
    @JsonKey(name: 'fiscalYearStart') int fiscalYearStart,
  });
}

/// @nodoc
class _$FormatPreferencesCopyWithImpl<$Res, $Val extends FormatPreferences>
    implements $FormatPreferencesCopyWith<$Res> {
  _$FormatPreferencesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FormatPreferences
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dateFormat = null,
    Object? timeFormat = null,
    Object? numberFormat = null,
    Object? firstDayOfWeek = null,
    Object? calendarSystem = null,
    Object? decimalPrecision = null,
    Object? negativeFormat = null,
    Object? fiscalYearStart = null,
  }) {
    return _then(
      _value.copyWith(
            dateFormat: null == dateFormat
                ? _value.dateFormat
                : dateFormat // ignore: cast_nullable_to_non_nullable
                      as String,
            timeFormat: null == timeFormat
                ? _value.timeFormat
                : timeFormat // ignore: cast_nullable_to_non_nullable
                      as TimeFormat,
            numberFormat: null == numberFormat
                ? _value.numberFormat
                : numberFormat // ignore: cast_nullable_to_non_nullable
                      as String,
            firstDayOfWeek: null == firstDayOfWeek
                ? _value.firstDayOfWeek
                : firstDayOfWeek // ignore: cast_nullable_to_non_nullable
                      as FirstDayOfWeek,
            calendarSystem: null == calendarSystem
                ? _value.calendarSystem
                : calendarSystem // ignore: cast_nullable_to_non_nullable
                      as CalendarSystem,
            decimalPrecision: null == decimalPrecision
                ? _value.decimalPrecision
                : decimalPrecision // ignore: cast_nullable_to_non_nullable
                      as int,
            negativeFormat: null == negativeFormat
                ? _value.negativeFormat
                : negativeFormat // ignore: cast_nullable_to_non_nullable
                      as NegativeFormat,
            fiscalYearStart: null == fiscalYearStart
                ? _value.fiscalYearStart
                : fiscalYearStart // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FormatPreferencesImplCopyWith<$Res>
    implements $FormatPreferencesCopyWith<$Res> {
  factory _$$FormatPreferencesImplCopyWith(
    _$FormatPreferencesImpl value,
    $Res Function(_$FormatPreferencesImpl) then,
  ) = __$$FormatPreferencesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'dateFormat') String dateFormat,
    @JsonKey(name: 'timeFormat') TimeFormat timeFormat,
    @JsonKey(name: 'numberFormat') String numberFormat,
    @JsonKey(name: 'firstDayOfWeek') FirstDayOfWeek firstDayOfWeek,
    @JsonKey(name: 'calendarSystem') CalendarSystem calendarSystem,
    @JsonKey(name: 'decimalPrecision') int decimalPrecision,
    @JsonKey(name: 'negativeFormat') NegativeFormat negativeFormat,
    @JsonKey(name: 'fiscalYearStart') int fiscalYearStart,
  });
}

/// @nodoc
class __$$FormatPreferencesImplCopyWithImpl<$Res>
    extends _$FormatPreferencesCopyWithImpl<$Res, _$FormatPreferencesImpl>
    implements _$$FormatPreferencesImplCopyWith<$Res> {
  __$$FormatPreferencesImplCopyWithImpl(
    _$FormatPreferencesImpl _value,
    $Res Function(_$FormatPreferencesImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FormatPreferences
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dateFormat = null,
    Object? timeFormat = null,
    Object? numberFormat = null,
    Object? firstDayOfWeek = null,
    Object? calendarSystem = null,
    Object? decimalPrecision = null,
    Object? negativeFormat = null,
    Object? fiscalYearStart = null,
  }) {
    return _then(
      _$FormatPreferencesImpl(
        dateFormat: null == dateFormat
            ? _value.dateFormat
            : dateFormat // ignore: cast_nullable_to_non_nullable
                  as String,
        timeFormat: null == timeFormat
            ? _value.timeFormat
            : timeFormat // ignore: cast_nullable_to_non_nullable
                  as TimeFormat,
        numberFormat: null == numberFormat
            ? _value.numberFormat
            : numberFormat // ignore: cast_nullable_to_non_nullable
                  as String,
        firstDayOfWeek: null == firstDayOfWeek
            ? _value.firstDayOfWeek
            : firstDayOfWeek // ignore: cast_nullable_to_non_nullable
                  as FirstDayOfWeek,
        calendarSystem: null == calendarSystem
            ? _value.calendarSystem
            : calendarSystem // ignore: cast_nullable_to_non_nullable
                  as CalendarSystem,
        decimalPrecision: null == decimalPrecision
            ? _value.decimalPrecision
            : decimalPrecision // ignore: cast_nullable_to_non_nullable
                  as int,
        negativeFormat: null == negativeFormat
            ? _value.negativeFormat
            : negativeFormat // ignore: cast_nullable_to_non_nullable
                  as NegativeFormat,
        fiscalYearStart: null == fiscalYearStart
            ? _value.fiscalYearStart
            : fiscalYearStart // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FormatPreferencesImpl implements _FormatPreferences {
  const _$FormatPreferencesImpl({
    @JsonKey(name: 'dateFormat') required this.dateFormat,
    @JsonKey(name: 'timeFormat') required this.timeFormat,
    @JsonKey(name: 'numberFormat') required this.numberFormat,
    @JsonKey(name: 'firstDayOfWeek') required this.firstDayOfWeek,
    @JsonKey(name: 'calendarSystem') required this.calendarSystem,
    @JsonKey(name: 'decimalPrecision') this.decimalPrecision = 2,
    @JsonKey(name: 'negativeFormat') this.negativeFormat = NegativeFormat.minus,
    @JsonKey(name: 'fiscalYearStart') this.fiscalYearStart = 0,
  });

  factory _$FormatPreferencesImpl.fromJson(Map<String, dynamic> json) =>
      _$$FormatPreferencesImplFromJson(json);

  @override
  @JsonKey(name: 'dateFormat')
  final String dateFormat;
  @override
  @JsonKey(name: 'timeFormat')
  final TimeFormat timeFormat;
  @override
  @JsonKey(name: 'numberFormat')
  final String numberFormat;
  @override
  @JsonKey(name: 'firstDayOfWeek')
  final FirstDayOfWeek firstDayOfWeek;
  @override
  @JsonKey(name: 'calendarSystem')
  final CalendarSystem calendarSystem;
  @override
  @JsonKey(name: 'decimalPrecision')
  final int decimalPrecision;
  @override
  @JsonKey(name: 'negativeFormat')
  final NegativeFormat negativeFormat;
  @override
  @JsonKey(name: 'fiscalYearStart')
  final int fiscalYearStart;

  @override
  String toString() {
    return 'FormatPreferences(dateFormat: $dateFormat, timeFormat: $timeFormat, numberFormat: $numberFormat, firstDayOfWeek: $firstDayOfWeek, calendarSystem: $calendarSystem, decimalPrecision: $decimalPrecision, negativeFormat: $negativeFormat, fiscalYearStart: $fiscalYearStart)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FormatPreferencesImpl &&
            (identical(other.dateFormat, dateFormat) ||
                other.dateFormat == dateFormat) &&
            (identical(other.timeFormat, timeFormat) ||
                other.timeFormat == timeFormat) &&
            (identical(other.numberFormat, numberFormat) ||
                other.numberFormat == numberFormat) &&
            (identical(other.firstDayOfWeek, firstDayOfWeek) ||
                other.firstDayOfWeek == firstDayOfWeek) &&
            (identical(other.calendarSystem, calendarSystem) ||
                other.calendarSystem == calendarSystem) &&
            (identical(other.decimalPrecision, decimalPrecision) ||
                other.decimalPrecision == decimalPrecision) &&
            (identical(other.negativeFormat, negativeFormat) ||
                other.negativeFormat == negativeFormat) &&
            (identical(other.fiscalYearStart, fiscalYearStart) ||
                other.fiscalYearStart == fiscalYearStart));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    dateFormat,
    timeFormat,
    numberFormat,
    firstDayOfWeek,
    calendarSystem,
    decimalPrecision,
    negativeFormat,
    fiscalYearStart,
  );

  /// Create a copy of FormatPreferences
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FormatPreferencesImplCopyWith<_$FormatPreferencesImpl> get copyWith =>
      __$$FormatPreferencesImplCopyWithImpl<_$FormatPreferencesImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FormatPreferencesImplToJson(this);
  }
}

abstract class _FormatPreferences implements FormatPreferences {
  const factory _FormatPreferences({
    @JsonKey(name: 'dateFormat') required final String dateFormat,
    @JsonKey(name: 'timeFormat') required final TimeFormat timeFormat,
    @JsonKey(name: 'numberFormat') required final String numberFormat,
    @JsonKey(name: 'firstDayOfWeek')
    required final FirstDayOfWeek firstDayOfWeek,
    @JsonKey(name: 'calendarSystem')
    required final CalendarSystem calendarSystem,
    @JsonKey(name: 'decimalPrecision') final int decimalPrecision,
    @JsonKey(name: 'negativeFormat') final NegativeFormat negativeFormat,
    @JsonKey(name: 'fiscalYearStart') final int fiscalYearStart,
  }) = _$FormatPreferencesImpl;

  factory _FormatPreferences.fromJson(Map<String, dynamic> json) =
      _$FormatPreferencesImpl.fromJson;

  @override
  @JsonKey(name: 'dateFormat')
  String get dateFormat;
  @override
  @JsonKey(name: 'timeFormat')
  TimeFormat get timeFormat;
  @override
  @JsonKey(name: 'numberFormat')
  String get numberFormat;
  @override
  @JsonKey(name: 'firstDayOfWeek')
  FirstDayOfWeek get firstDayOfWeek;
  @override
  @JsonKey(name: 'calendarSystem')
  CalendarSystem get calendarSystem;
  @override
  @JsonKey(name: 'decimalPrecision')
  int get decimalPrecision;
  @override
  @JsonKey(name: 'negativeFormat')
  NegativeFormat get negativeFormat;
  @override
  @JsonKey(name: 'fiscalYearStart')
  int get fiscalYearStart;

  /// Create a copy of FormatPreferences
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FormatPreferencesImplCopyWith<_$FormatPreferencesImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

JsonRpcRequest _$JsonRpcRequestFromJson(Map<String, dynamic> json) {
  return _JsonRpcRequest.fromJson(json);
}

/// @nodoc
mixin _$JsonRpcRequest {
  String get jsonrpc => throw _privateConstructorUsedError;
  @JsonKey(includeIfNull: false)
  Object? get id => throw _privateConstructorUsedError;
  String get method => throw _privateConstructorUsedError;
  @JsonKey(includeIfNull: false)
  Map<String, dynamic>? get params => throw _privateConstructorUsedError;

  /// Serializes this JsonRpcRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of JsonRpcRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $JsonRpcRequestCopyWith<JsonRpcRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $JsonRpcRequestCopyWith<$Res> {
  factory $JsonRpcRequestCopyWith(
    JsonRpcRequest value,
    $Res Function(JsonRpcRequest) then,
  ) = _$JsonRpcRequestCopyWithImpl<$Res, JsonRpcRequest>;
  @useResult
  $Res call({
    String jsonrpc,
    @JsonKey(includeIfNull: false) Object? id,
    String method,
    @JsonKey(includeIfNull: false) Map<String, dynamic>? params,
  });
}

/// @nodoc
class _$JsonRpcRequestCopyWithImpl<$Res, $Val extends JsonRpcRequest>
    implements $JsonRpcRequestCopyWith<$Res> {
  _$JsonRpcRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of JsonRpcRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? jsonrpc = null,
    Object? id = freezed,
    Object? method = null,
    Object? params = freezed,
  }) {
    return _then(
      _value.copyWith(
            jsonrpc: null == jsonrpc
                ? _value.jsonrpc
                : jsonrpc // ignore: cast_nullable_to_non_nullable
                      as String,
            id: freezed == id ? _value.id : id,
            method: null == method
                ? _value.method
                : method // ignore: cast_nullable_to_non_nullable
                      as String,
            params: freezed == params
                ? _value.params
                : params // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$JsonRpcRequestImplCopyWith<$Res>
    implements $JsonRpcRequestCopyWith<$Res> {
  factory _$$JsonRpcRequestImplCopyWith(
    _$JsonRpcRequestImpl value,
    $Res Function(_$JsonRpcRequestImpl) then,
  ) = __$$JsonRpcRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String jsonrpc,
    @JsonKey(includeIfNull: false) Object? id,
    String method,
    @JsonKey(includeIfNull: false) Map<String, dynamic>? params,
  });
}

/// @nodoc
class __$$JsonRpcRequestImplCopyWithImpl<$Res>
    extends _$JsonRpcRequestCopyWithImpl<$Res, _$JsonRpcRequestImpl>
    implements _$$JsonRpcRequestImplCopyWith<$Res> {
  __$$JsonRpcRequestImplCopyWithImpl(
    _$JsonRpcRequestImpl _value,
    $Res Function(_$JsonRpcRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of JsonRpcRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? jsonrpc = null,
    Object? id = freezed,
    Object? method = null,
    Object? params = freezed,
  }) {
    return _then(
      _$JsonRpcRequestImpl(
        jsonrpc: null == jsonrpc
            ? _value.jsonrpc
            : jsonrpc // ignore: cast_nullable_to_non_nullable
                  as String,
        id: freezed == id ? _value.id : id,
        method: null == method
            ? _value.method
            : method // ignore: cast_nullable_to_non_nullable
                  as String,
        params: freezed == params
            ? _value._params
            : params // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$JsonRpcRequestImpl implements _JsonRpcRequest {
  const _$JsonRpcRequestImpl({
    this.jsonrpc = '2.0',
    @JsonKey(includeIfNull: false) this.id,
    required this.method,
    @JsonKey(includeIfNull: false) final Map<String, dynamic>? params,
  }) : _params = params;

  factory _$JsonRpcRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$JsonRpcRequestImplFromJson(json);

  @override
  @JsonKey()
  final String jsonrpc;
  @override
  @JsonKey(includeIfNull: false)
  final Object? id;
  @override
  final String method;
  final Map<String, dynamic>? _params;
  @override
  @JsonKey(includeIfNull: false)
  Map<String, dynamic>? get params {
    final value = _params;
    if (value == null) return null;
    if (_params is EqualUnmodifiableMapView) return _params;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'JsonRpcRequest(jsonrpc: $jsonrpc, id: $id, method: $method, params: $params)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$JsonRpcRequestImpl &&
            (identical(other.jsonrpc, jsonrpc) || other.jsonrpc == jsonrpc) &&
            const DeepCollectionEquality().equals(other.id, id) &&
            (identical(other.method, method) || other.method == method) &&
            const DeepCollectionEquality().equals(other._params, _params));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    jsonrpc,
    const DeepCollectionEquality().hash(id),
    method,
    const DeepCollectionEquality().hash(_params),
  );

  /// Create a copy of JsonRpcRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$JsonRpcRequestImplCopyWith<_$JsonRpcRequestImpl> get copyWith =>
      __$$JsonRpcRequestImplCopyWithImpl<_$JsonRpcRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$JsonRpcRequestImplToJson(this);
  }
}

abstract class _JsonRpcRequest implements JsonRpcRequest {
  const factory _JsonRpcRequest({
    final String jsonrpc,
    @JsonKey(includeIfNull: false) final Object? id,
    required final String method,
    @JsonKey(includeIfNull: false) final Map<String, dynamic>? params,
  }) = _$JsonRpcRequestImpl;

  factory _JsonRpcRequest.fromJson(Map<String, dynamic> json) =
      _$JsonRpcRequestImpl.fromJson;

  @override
  String get jsonrpc;
  @override
  @JsonKey(includeIfNull: false)
  Object? get id;
  @override
  String get method;
  @override
  @JsonKey(includeIfNull: false)
  Map<String, dynamic>? get params;

  /// Create a copy of JsonRpcRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$JsonRpcRequestImplCopyWith<_$JsonRpcRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

JsonRpcError _$JsonRpcErrorFromJson(Map<String, dynamic> json) {
  return _JsonRpcError.fromJson(json);
}

/// @nodoc
mixin _$JsonRpcError {
  int get code => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  Map<String, dynamic>? get data => throw _privateConstructorUsedError;

  /// Serializes this JsonRpcError to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of JsonRpcError
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $JsonRpcErrorCopyWith<JsonRpcError> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $JsonRpcErrorCopyWith<$Res> {
  factory $JsonRpcErrorCopyWith(
    JsonRpcError value,
    $Res Function(JsonRpcError) then,
  ) = _$JsonRpcErrorCopyWithImpl<$Res, JsonRpcError>;
  @useResult
  $Res call({int code, String message, Map<String, dynamic>? data});
}

/// @nodoc
class _$JsonRpcErrorCopyWithImpl<$Res, $Val extends JsonRpcError>
    implements $JsonRpcErrorCopyWith<$Res> {
  _$JsonRpcErrorCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of JsonRpcError
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? message = null,
    Object? data = freezed,
  }) {
    return _then(
      _value.copyWith(
            code: null == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as int,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            data: freezed == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$JsonRpcErrorImplCopyWith<$Res>
    implements $JsonRpcErrorCopyWith<$Res> {
  factory _$$JsonRpcErrorImplCopyWith(
    _$JsonRpcErrorImpl value,
    $Res Function(_$JsonRpcErrorImpl) then,
  ) = __$$JsonRpcErrorImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int code, String message, Map<String, dynamic>? data});
}

/// @nodoc
class __$$JsonRpcErrorImplCopyWithImpl<$Res>
    extends _$JsonRpcErrorCopyWithImpl<$Res, _$JsonRpcErrorImpl>
    implements _$$JsonRpcErrorImplCopyWith<$Res> {
  __$$JsonRpcErrorImplCopyWithImpl(
    _$JsonRpcErrorImpl _value,
    $Res Function(_$JsonRpcErrorImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of JsonRpcError
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? message = null,
    Object? data = freezed,
  }) {
    return _then(
      _$JsonRpcErrorImpl(
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as int,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        data: freezed == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$JsonRpcErrorImpl implements _JsonRpcError {
  const _$JsonRpcErrorImpl({
    required this.code,
    required this.message,
    final Map<String, dynamic>? data,
  }) : _data = data;

  factory _$JsonRpcErrorImpl.fromJson(Map<String, dynamic> json) =>
      _$$JsonRpcErrorImplFromJson(json);

  @override
  final int code;
  @override
  final String message;
  final Map<String, dynamic>? _data;
  @override
  Map<String, dynamic>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableMapView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'JsonRpcError(code: $code, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$JsonRpcErrorImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    code,
    message,
    const DeepCollectionEquality().hash(_data),
  );

  /// Create a copy of JsonRpcError
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$JsonRpcErrorImplCopyWith<_$JsonRpcErrorImpl> get copyWith =>
      __$$JsonRpcErrorImplCopyWithImpl<_$JsonRpcErrorImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$JsonRpcErrorImplToJson(this);
  }
}

abstract class _JsonRpcError implements JsonRpcError {
  const factory _JsonRpcError({
    required final int code,
    required final String message,
    final Map<String, dynamic>? data,
  }) = _$JsonRpcErrorImpl;

  factory _JsonRpcError.fromJson(Map<String, dynamic> json) =
      _$JsonRpcErrorImpl.fromJson;

  @override
  int get code;
  @override
  String get message;
  @override
  Map<String, dynamic>? get data;

  /// Create a copy of JsonRpcError
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$JsonRpcErrorImplCopyWith<_$JsonRpcErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

JsonRpcResponse _$JsonRpcResponseFromJson(Map<String, dynamic> json) {
  return _JsonRpcResponse.fromJson(json);
}

/// @nodoc
mixin _$JsonRpcResponse {
  String get jsonrpc => throw _privateConstructorUsedError;
  Object? get id => throw _privateConstructorUsedError;
  Map<String, dynamic>? get result => throw _privateConstructorUsedError;
  JsonRpcError? get error => throw _privateConstructorUsedError;

  /// Serializes this JsonRpcResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of JsonRpcResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $JsonRpcResponseCopyWith<JsonRpcResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $JsonRpcResponseCopyWith<$Res> {
  factory $JsonRpcResponseCopyWith(
    JsonRpcResponse value,
    $Res Function(JsonRpcResponse) then,
  ) = _$JsonRpcResponseCopyWithImpl<$Res, JsonRpcResponse>;
  @useResult
  $Res call({
    String jsonrpc,
    Object? id,
    Map<String, dynamic>? result,
    JsonRpcError? error,
  });

  $JsonRpcErrorCopyWith<$Res>? get error;
}

/// @nodoc
class _$JsonRpcResponseCopyWithImpl<$Res, $Val extends JsonRpcResponse>
    implements $JsonRpcResponseCopyWith<$Res> {
  _$JsonRpcResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of JsonRpcResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? jsonrpc = null,
    Object? id = freezed,
    Object? result = freezed,
    Object? error = freezed,
  }) {
    return _then(
      _value.copyWith(
            jsonrpc: null == jsonrpc
                ? _value.jsonrpc
                : jsonrpc // ignore: cast_nullable_to_non_nullable
                      as String,
            id: freezed == id ? _value.id : id,
            result: freezed == result
                ? _value.result
                : result // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
            error: freezed == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as JsonRpcError?,
          )
          as $Val,
    );
  }

  /// Create a copy of JsonRpcResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $JsonRpcErrorCopyWith<$Res>? get error {
    if (_value.error == null) {
      return null;
    }

    return $JsonRpcErrorCopyWith<$Res>(_value.error!, (value) {
      return _then(_value.copyWith(error: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$JsonRpcResponseImplCopyWith<$Res>
    implements $JsonRpcResponseCopyWith<$Res> {
  factory _$$JsonRpcResponseImplCopyWith(
    _$JsonRpcResponseImpl value,
    $Res Function(_$JsonRpcResponseImpl) then,
  ) = __$$JsonRpcResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String jsonrpc,
    Object? id,
    Map<String, dynamic>? result,
    JsonRpcError? error,
  });

  @override
  $JsonRpcErrorCopyWith<$Res>? get error;
}

/// @nodoc
class __$$JsonRpcResponseImplCopyWithImpl<$Res>
    extends _$JsonRpcResponseCopyWithImpl<$Res, _$JsonRpcResponseImpl>
    implements _$$JsonRpcResponseImplCopyWith<$Res> {
  __$$JsonRpcResponseImplCopyWithImpl(
    _$JsonRpcResponseImpl _value,
    $Res Function(_$JsonRpcResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of JsonRpcResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? jsonrpc = null,
    Object? id = freezed,
    Object? result = freezed,
    Object? error = freezed,
  }) {
    return _then(
      _$JsonRpcResponseImpl(
        jsonrpc: null == jsonrpc
            ? _value.jsonrpc
            : jsonrpc // ignore: cast_nullable_to_non_nullable
                  as String,
        id: freezed == id ? _value.id : id,
        result: freezed == result
            ? _value._result
            : result // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
        error: freezed == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as JsonRpcError?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$JsonRpcResponseImpl implements _JsonRpcResponse {
  const _$JsonRpcResponseImpl({
    this.jsonrpc = '2.0',
    required this.id,
    final Map<String, dynamic>? result,
    this.error,
  }) : _result = result;

  factory _$JsonRpcResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$JsonRpcResponseImplFromJson(json);

  @override
  @JsonKey()
  final String jsonrpc;
  @override
  final Object? id;
  final Map<String, dynamic>? _result;
  @override
  Map<String, dynamic>? get result {
    final value = _result;
    if (value == null) return null;
    if (_result is EqualUnmodifiableMapView) return _result;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  final JsonRpcError? error;

  @override
  String toString() {
    return 'JsonRpcResponse(jsonrpc: $jsonrpc, id: $id, result: $result, error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$JsonRpcResponseImpl &&
            (identical(other.jsonrpc, jsonrpc) || other.jsonrpc == jsonrpc) &&
            const DeepCollectionEquality().equals(other.id, id) &&
            const DeepCollectionEquality().equals(other._result, _result) &&
            (identical(other.error, error) || other.error == error));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    jsonrpc,
    const DeepCollectionEquality().hash(id),
    const DeepCollectionEquality().hash(_result),
    error,
  );

  /// Create a copy of JsonRpcResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$JsonRpcResponseImplCopyWith<_$JsonRpcResponseImpl> get copyWith =>
      __$$JsonRpcResponseImplCopyWithImpl<_$JsonRpcResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$JsonRpcResponseImplToJson(this);
  }
}

abstract class _JsonRpcResponse implements JsonRpcResponse {
  const factory _JsonRpcResponse({
    final String jsonrpc,
    required final Object? id,
    final Map<String, dynamic>? result,
    final JsonRpcError? error,
  }) = _$JsonRpcResponseImpl;

  factory _JsonRpcResponse.fromJson(Map<String, dynamic> json) =
      _$JsonRpcResponseImpl.fromJson;

  @override
  String get jsonrpc;
  @override
  Object? get id;
  @override
  Map<String, dynamic>? get result;
  @override
  JsonRpcError? get error;

  /// Create a copy of JsonRpcResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$JsonRpcResponseImplCopyWith<_$JsonRpcResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
