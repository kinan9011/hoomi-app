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
    return 'AccountUpdate(name: $name, category: $category, accountType: $accountType, icon: $icon, color: $color, comment: $comment, hidden: $hidden, displayOrder: $displayOrder, status: $status)';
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
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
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
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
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
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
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
    @JsonKey(name: 'accountId') required this.accountId,
    @JsonKey(name: 'balance') this.balance = '0',
  });

  factory _$AccountBalanceOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$AccountBalanceOutImplFromJson(json);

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
    @JsonKey(name: 'accountId') required final String accountId,
    @JsonKey(name: 'balance') final String balance,
  }) = _$AccountBalanceOutImpl;

  factory _AccountBalanceOut.fromJson(Map<String, dynamic> json) =
      _$AccountBalanceOutImpl.fromJson;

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
  @JsonKey(name: 'parent_id')
  String? get parentId => throw _privateConstructorUsedError;
  String get color => throw _privateConstructorUsedError;
  String get icon => throw _privateConstructorUsedError;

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
    @JsonKey(name: 'parent_id') String? parentId,
    String color,
    String icon,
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
    @JsonKey(name: 'parent_id') String? parentId,
    String color,
    String icon,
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
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CategoryCreateImpl implements _CategoryCreate {
  const _$CategoryCreateImpl({
    required this.name,
    @JsonKey(name: 'parent_id') this.parentId,
    this.color = '#F44336',
    this.icon = 'category_outlined',
  });

  factory _$CategoryCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryCreateImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey(name: 'parent_id')
  final String? parentId;
  @override
  @JsonKey()
  final String color;
  @override
  @JsonKey()
  final String icon;

  @override
  String toString() {
    return 'CategoryCreate(name: $name, parentId: $parentId, color: $color, icon: $icon)';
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
            (identical(other.icon, icon) || other.icon == icon));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, parentId, color, icon);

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
    @JsonKey(name: 'parent_id') final String? parentId,
    final String color,
    final String icon,
  }) = _$CategoryCreateImpl;

  factory _CategoryCreate.fromJson(Map<String, dynamic> json) =
      _$CategoryCreateImpl.fromJson;

  @override
  String get name;
  @override
  @JsonKey(name: 'parent_id')
  String? get parentId;
  @override
  String get color;
  @override
  String get icon;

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
  @JsonKey(name: 'parent_id')
  String? get parentId => throw _privateConstructorUsedError;
  String? get color => throw _privateConstructorUsedError;
  String? get icon => throw _privateConstructorUsedError;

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
    @JsonKey(name: 'parent_id') String? parentId,
    String? color,
    String? icon,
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
    @JsonKey(name: 'parent_id') String? parentId,
    String? color,
    String? icon,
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
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CategoryUpdateImpl implements _CategoryUpdate {
  const _$CategoryUpdateImpl({
    this.name,
    @JsonKey(name: 'parent_id') this.parentId,
    this.color,
    this.icon,
  });

  factory _$CategoryUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryUpdateImplFromJson(json);

  @override
  final String? name;
  @override
  @JsonKey(name: 'parent_id')
  final String? parentId;
  @override
  final String? color;
  @override
  final String? icon;

  @override
  String toString() {
    return 'CategoryUpdate(name: $name, parentId: $parentId, color: $color, icon: $icon)';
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
            (identical(other.icon, icon) || other.icon == icon));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, parentId, color, icon);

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
    @JsonKey(name: 'parent_id') final String? parentId,
    final String? color,
    final String? icon,
  }) = _$CategoryUpdateImpl;

  factory _CategoryUpdate.fromJson(Map<String, dynamic> json) =
      _$CategoryUpdateImpl.fromJson;

  @override
  String? get name;
  @override
  @JsonKey(name: 'parent_id')
  String? get parentId;
  @override
  String? get color;
  @override
  String? get icon;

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
  @JsonKey(name: 'parent_id')
  String? get parentId => throw _privateConstructorUsedError;
  String get color => throw _privateConstructorUsedError;
  String get icon => throw _privateConstructorUsedError;
  @JsonKey(name: 'transaction_count')
  int get transactionCount => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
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
    @JsonKey(name: 'parent_id') String? parentId,
    String color,
    String icon,
    @JsonKey(name: 'transaction_count') int transactionCount,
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
    @JsonKey(name: 'parent_id') String? parentId,
    String color,
    String icon,
    @JsonKey(name: 'transaction_count') int transactionCount,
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
    @JsonKey(name: 'parent_id') this.parentId,
    this.color = '#F44336',
    this.icon = 'category_outlined',
    @JsonKey(name: 'transaction_count') this.transactionCount = 0,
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

  factory _$CategoryOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryOutImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey(name: 'parent_id')
  final String? parentId;
  @override
  @JsonKey()
  final String color;
  @override
  @JsonKey()
  final String icon;
  @override
  @JsonKey(name: 'transaction_count')
  final int transactionCount;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'CategoryOut(id: $id, name: $name, parentId: $parentId, color: $color, icon: $icon, transactionCount: $transactionCount, createdAt: $createdAt, updatedAt: $updatedAt)';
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
    @JsonKey(name: 'parent_id') final String? parentId,
    final String color,
    final String icon,
    @JsonKey(name: 'transaction_count') final int transactionCount,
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
  }) = _$CategoryOutImpl;

  factory _CategoryOut.fromJson(Map<String, dynamic> json) =
      _$CategoryOutImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  @JsonKey(name: 'parent_id')
  String? get parentId;
  @override
  String get color;
  @override
  String get icon;
  @override
  @JsonKey(name: 'transaction_count')
  int get transactionCount;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get updatedAt;

  /// Create a copy of CategoryOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CategoryOutImplCopyWith<_$CategoryOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TransactionOut _$TransactionOutFromJson(Map<String, dynamic> json) {
  return _TransactionOut.fromJson(json);
}

/// @nodoc
mixin _$TransactionOut {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'accountId')
  String get accountId => throw _privateConstructorUsedError;
  String get amount => throw _privateConstructorUsedError;
  TransactionType get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'categoryId')
  String? get categoryId => throw _privateConstructorUsedError;
  String get payee => throw _privateConstructorUsedError;
  String get comment => throw _privateConstructorUsedError;
  @JsonKey(name: 'sourceAccountId')
  String? get sourceAccountId => throw _privateConstructorUsedError;
  @JsonKey(name: 'destinationAccountId')
  String? get destinationAccountId => throw _privateConstructorUsedError;
  @JsonKey(name: 'destinationAmount')
  String? get destinationAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'rate')
  String? get rate => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get date => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt => throw _privateConstructorUsedError;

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
    @JsonKey(name: 'accountId') String accountId,
    String amount,
    TransactionType type,
    @JsonKey(name: 'categoryId') String? categoryId,
    String payee,
    String comment,
    @JsonKey(name: 'sourceAccountId') String? sourceAccountId,
    @JsonKey(name: 'destinationAccountId') String? destinationAccountId,
    @JsonKey(name: 'destinationAmount') String? destinationAmount,
    @JsonKey(name: 'rate') String? rate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? date,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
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
    Object? accountId = null,
    Object? amount = null,
    Object? type = null,
    Object? categoryId = freezed,
    Object? payee = null,
    Object? comment = null,
    Object? sourceAccountId = freezed,
    Object? destinationAccountId = freezed,
    Object? destinationAmount = freezed,
    Object? rate = freezed,
    Object? date = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            accountId: null == accountId
                ? _value.accountId
                : accountId // ignore: cast_nullable_to_non_nullable
                      as String,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as TransactionType,
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            payee: null == payee
                ? _value.payee
                : payee // ignore: cast_nullable_to_non_nullable
                      as String,
            comment: null == comment
                ? _value.comment
                : comment // ignore: cast_nullable_to_non_nullable
                      as String,
            sourceAccountId: freezed == sourceAccountId
                ? _value.sourceAccountId
                : sourceAccountId // ignore: cast_nullable_to_non_nullable
                      as String?,
            destinationAccountId: freezed == destinationAccountId
                ? _value.destinationAccountId
                : destinationAccountId // ignore: cast_nullable_to_non_nullable
                      as String?,
            destinationAmount: freezed == destinationAmount
                ? _value.destinationAmount
                : destinationAmount // ignore: cast_nullable_to_non_nullable
                      as String?,
            rate: freezed == rate
                ? _value.rate
                : rate // ignore: cast_nullable_to_non_nullable
                      as String?,
            date: freezed == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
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
    @JsonKey(name: 'accountId') String accountId,
    String amount,
    TransactionType type,
    @JsonKey(name: 'categoryId') String? categoryId,
    String payee,
    String comment,
    @JsonKey(name: 'sourceAccountId') String? sourceAccountId,
    @JsonKey(name: 'destinationAccountId') String? destinationAccountId,
    @JsonKey(name: 'destinationAmount') String? destinationAmount,
    @JsonKey(name: 'rate') String? rate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? date,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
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
    Object? accountId = null,
    Object? amount = null,
    Object? type = null,
    Object? categoryId = freezed,
    Object? payee = null,
    Object? comment = null,
    Object? sourceAccountId = freezed,
    Object? destinationAccountId = freezed,
    Object? destinationAmount = freezed,
    Object? rate = freezed,
    Object? date = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$TransactionOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        accountId: null == accountId
            ? _value.accountId
            : accountId // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as TransactionType,
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        payee: null == payee
            ? _value.payee
            : payee // ignore: cast_nullable_to_non_nullable
                  as String,
        comment: null == comment
            ? _value.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String,
        sourceAccountId: freezed == sourceAccountId
            ? _value.sourceAccountId
            : sourceAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        destinationAccountId: freezed == destinationAccountId
            ? _value.destinationAccountId
            : destinationAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        destinationAmount: freezed == destinationAmount
            ? _value.destinationAmount
            : destinationAmount // ignore: cast_nullable_to_non_nullable
                  as String?,
        rate: freezed == rate
            ? _value.rate
            : rate // ignore: cast_nullable_to_non_nullable
                  as String?,
        date: freezed == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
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
class _$TransactionOutImpl implements _TransactionOut {
  const _$TransactionOutImpl({
    required this.id,
    @JsonKey(name: 'accountId') required this.accountId,
    required this.amount,
    required this.type,
    @JsonKey(name: 'categoryId') this.categoryId,
    this.payee = '',
    this.comment = '',
    @JsonKey(name: 'sourceAccountId') this.sourceAccountId,
    @JsonKey(name: 'destinationAccountId') this.destinationAccountId,
    @JsonKey(name: 'destinationAmount') this.destinationAmount,
    @JsonKey(name: 'rate') this.rate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.date,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.createdAt,
  });

  factory _$TransactionOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransactionOutImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'accountId')
  final String accountId;
  @override
  final String amount;
  @override
  final TransactionType type;
  @override
  @JsonKey(name: 'categoryId')
  final String? categoryId;
  @override
  @JsonKey()
  final String payee;
  @override
  @JsonKey()
  final String comment;
  @override
  @JsonKey(name: 'sourceAccountId')
  final String? sourceAccountId;
  @override
  @JsonKey(name: 'destinationAccountId')
  final String? destinationAccountId;
  @override
  @JsonKey(name: 'destinationAmount')
  final String? destinationAmount;
  @override
  @JsonKey(name: 'rate')
  final String? rate;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? date;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? createdAt;

  @override
  String toString() {
    return 'TransactionOut(id: $id, accountId: $accountId, amount: $amount, type: $type, categoryId: $categoryId, payee: $payee, comment: $comment, sourceAccountId: $sourceAccountId, destinationAccountId: $destinationAccountId, destinationAmount: $destinationAmount, rate: $rate, date: $date, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransactionOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.payee, payee) || other.payee == payee) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.sourceAccountId, sourceAccountId) ||
                other.sourceAccountId == sourceAccountId) &&
            (identical(other.destinationAccountId, destinationAccountId) ||
                other.destinationAccountId == destinationAccountId) &&
            (identical(other.destinationAmount, destinationAmount) ||
                other.destinationAmount == destinationAmount) &&
            (identical(other.rate, rate) || other.rate == rate) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    accountId,
    amount,
    type,
    categoryId,
    payee,
    comment,
    sourceAccountId,
    destinationAccountId,
    destinationAmount,
    rate,
    date,
    createdAt,
  );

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
    @JsonKey(name: 'accountId') required final String accountId,
    required final String amount,
    required final TransactionType type,
    @JsonKey(name: 'categoryId') final String? categoryId,
    final String payee,
    final String comment,
    @JsonKey(name: 'sourceAccountId') final String? sourceAccountId,
    @JsonKey(name: 'destinationAccountId') final String? destinationAccountId,
    @JsonKey(name: 'destinationAmount') final String? destinationAmount,
    @JsonKey(name: 'rate') final String? rate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? date,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? createdAt,
  }) = _$TransactionOutImpl;

  factory _TransactionOut.fromJson(Map<String, dynamic> json) =
      _$TransactionOutImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'accountId')
  String get accountId;
  @override
  String get amount;
  @override
  TransactionType get type;
  @override
  @JsonKey(name: 'categoryId')
  String? get categoryId;
  @override
  String get payee;
  @override
  String get comment;
  @override
  @JsonKey(name: 'sourceAccountId')
  String? get sourceAccountId;
  @override
  @JsonKey(name: 'destinationAccountId')
  String? get destinationAccountId;
  @override
  @JsonKey(name: 'destinationAmount')
  String? get destinationAmount;
  @override
  @JsonKey(name: 'rate')
  String? get rate;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get date;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt;

  /// Create a copy of TransactionOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransactionOutImplCopyWith<_$TransactionOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TransactionCreate _$TransactionCreateFromJson(Map<String, dynamic> json) {
  return _TransactionCreate.fromJson(json);
}

/// @nodoc
mixin _$TransactionCreate {
  @JsonKey(name: 'accountId')
  String get accountId => throw _privateConstructorUsedError;
  String get amount => throw _privateConstructorUsedError;
  TransactionType get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'categoryId')
  String? get categoryId => throw _privateConstructorUsedError;
  String get payee => throw _privateConstructorUsedError;
  String get comment => throw _privateConstructorUsedError;
  @JsonKey(name: 'sourceAccountId')
  String? get sourceAccountId => throw _privateConstructorUsedError;
  @JsonKey(name: 'destinationAccountId')
  String? get destinationAccountId => throw _privateConstructorUsedError;
  @JsonKey(name: 'destinationAmount')
  String? get destinationAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'rate')
  String? get rate => throw _privateConstructorUsedError;
  DateTime? get date => throw _privateConstructorUsedError;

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
    @JsonKey(name: 'accountId') String accountId,
    String amount,
    TransactionType type,
    @JsonKey(name: 'categoryId') String? categoryId,
    String payee,
    String comment,
    @JsonKey(name: 'sourceAccountId') String? sourceAccountId,
    @JsonKey(name: 'destinationAccountId') String? destinationAccountId,
    @JsonKey(name: 'destinationAmount') String? destinationAmount,
    @JsonKey(name: 'rate') String? rate,
    DateTime? date,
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
    Object? accountId = null,
    Object? amount = null,
    Object? type = null,
    Object? categoryId = freezed,
    Object? payee = null,
    Object? comment = null,
    Object? sourceAccountId = freezed,
    Object? destinationAccountId = freezed,
    Object? destinationAmount = freezed,
    Object? rate = freezed,
    Object? date = freezed,
  }) {
    return _then(
      _value.copyWith(
            accountId: null == accountId
                ? _value.accountId
                : accountId // ignore: cast_nullable_to_non_nullable
                      as String,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as TransactionType,
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            payee: null == payee
                ? _value.payee
                : payee // ignore: cast_nullable_to_non_nullable
                      as String,
            comment: null == comment
                ? _value.comment
                : comment // ignore: cast_nullable_to_non_nullable
                      as String,
            sourceAccountId: freezed == sourceAccountId
                ? _value.sourceAccountId
                : sourceAccountId // ignore: cast_nullable_to_non_nullable
                      as String?,
            destinationAccountId: freezed == destinationAccountId
                ? _value.destinationAccountId
                : destinationAccountId // ignore: cast_nullable_to_non_nullable
                      as String?,
            destinationAmount: freezed == destinationAmount
                ? _value.destinationAmount
                : destinationAmount // ignore: cast_nullable_to_non_nullable
                      as String?,
            rate: freezed == rate
                ? _value.rate
                : rate // ignore: cast_nullable_to_non_nullable
                      as String?,
            date: freezed == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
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
    @JsonKey(name: 'accountId') String accountId,
    String amount,
    TransactionType type,
    @JsonKey(name: 'categoryId') String? categoryId,
    String payee,
    String comment,
    @JsonKey(name: 'sourceAccountId') String? sourceAccountId,
    @JsonKey(name: 'destinationAccountId') String? destinationAccountId,
    @JsonKey(name: 'destinationAmount') String? destinationAmount,
    @JsonKey(name: 'rate') String? rate,
    DateTime? date,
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
    Object? accountId = null,
    Object? amount = null,
    Object? type = null,
    Object? categoryId = freezed,
    Object? payee = null,
    Object? comment = null,
    Object? sourceAccountId = freezed,
    Object? destinationAccountId = freezed,
    Object? destinationAmount = freezed,
    Object? rate = freezed,
    Object? date = freezed,
  }) {
    return _then(
      _$TransactionCreateImpl(
        accountId: null == accountId
            ? _value.accountId
            : accountId // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as TransactionType,
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        payee: null == payee
            ? _value.payee
            : payee // ignore: cast_nullable_to_non_nullable
                  as String,
        comment: null == comment
            ? _value.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String,
        sourceAccountId: freezed == sourceAccountId
            ? _value.sourceAccountId
            : sourceAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        destinationAccountId: freezed == destinationAccountId
            ? _value.destinationAccountId
            : destinationAccountId // ignore: cast_nullable_to_non_nullable
                  as String?,
        destinationAmount: freezed == destinationAmount
            ? _value.destinationAmount
            : destinationAmount // ignore: cast_nullable_to_non_nullable
                  as String?,
        rate: freezed == rate
            ? _value.rate
            : rate // ignore: cast_nullable_to_non_nullable
                  as String?,
        date: freezed == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TransactionCreateImpl implements _TransactionCreate {
  const _$TransactionCreateImpl({
    @JsonKey(name: 'accountId') required this.accountId,
    required this.amount,
    required this.type,
    @JsonKey(name: 'categoryId') this.categoryId,
    this.payee = '',
    this.comment = '',
    @JsonKey(name: 'sourceAccountId') this.sourceAccountId,
    @JsonKey(name: 'destinationAccountId') this.destinationAccountId,
    @JsonKey(name: 'destinationAmount') this.destinationAmount,
    @JsonKey(name: 'rate') this.rate,
    this.date,
  });

  factory _$TransactionCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransactionCreateImplFromJson(json);

  @override
  @JsonKey(name: 'accountId')
  final String accountId;
  @override
  final String amount;
  @override
  final TransactionType type;
  @override
  @JsonKey(name: 'categoryId')
  final String? categoryId;
  @override
  @JsonKey()
  final String payee;
  @override
  @JsonKey()
  final String comment;
  @override
  @JsonKey(name: 'sourceAccountId')
  final String? sourceAccountId;
  @override
  @JsonKey(name: 'destinationAccountId')
  final String? destinationAccountId;
  @override
  @JsonKey(name: 'destinationAmount')
  final String? destinationAmount;
  @override
  @JsonKey(name: 'rate')
  final String? rate;
  @override
  final DateTime? date;

  @override
  String toString() {
    return 'TransactionCreate(accountId: $accountId, amount: $amount, type: $type, categoryId: $categoryId, payee: $payee, comment: $comment, sourceAccountId: $sourceAccountId, destinationAccountId: $destinationAccountId, destinationAmount: $destinationAmount, rate: $rate, date: $date)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransactionCreateImpl &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.payee, payee) || other.payee == payee) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.sourceAccountId, sourceAccountId) ||
                other.sourceAccountId == sourceAccountId) &&
            (identical(other.destinationAccountId, destinationAccountId) ||
                other.destinationAccountId == destinationAccountId) &&
            (identical(other.destinationAmount, destinationAmount) ||
                other.destinationAmount == destinationAmount) &&
            (identical(other.rate, rate) || other.rate == rate) &&
            (identical(other.date, date) || other.date == date));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    accountId,
    amount,
    type,
    categoryId,
    payee,
    comment,
    sourceAccountId,
    destinationAccountId,
    destinationAmount,
    rate,
    date,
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
    @JsonKey(name: 'accountId') required final String accountId,
    required final String amount,
    required final TransactionType type,
    @JsonKey(name: 'categoryId') final String? categoryId,
    final String payee,
    final String comment,
    @JsonKey(name: 'sourceAccountId') final String? sourceAccountId,
    @JsonKey(name: 'destinationAccountId') final String? destinationAccountId,
    @JsonKey(name: 'destinationAmount') final String? destinationAmount,
    @JsonKey(name: 'rate') final String? rate,
    final DateTime? date,
  }) = _$TransactionCreateImpl;

  factory _TransactionCreate.fromJson(Map<String, dynamic> json) =
      _$TransactionCreateImpl.fromJson;

  @override
  @JsonKey(name: 'accountId')
  String get accountId;
  @override
  String get amount;
  @override
  TransactionType get type;
  @override
  @JsonKey(name: 'categoryId')
  String? get categoryId;
  @override
  String get payee;
  @override
  String get comment;
  @override
  @JsonKey(name: 'sourceAccountId')
  String? get sourceAccountId;
  @override
  @JsonKey(name: 'destinationAccountId')
  String? get destinationAccountId;
  @override
  @JsonKey(name: 'destinationAmount')
  String? get destinationAmount;
  @override
  @JsonKey(name: 'rate')
  String? get rate;
  @override
  DateTime? get date;

  /// Create a copy of TransactionCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransactionCreateImplCopyWith<_$TransactionCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TransactionUpdate _$TransactionUpdateFromJson(Map<String, dynamic> json) {
  return _TransactionUpdate.fromJson(json);
}

/// @nodoc
mixin _$TransactionUpdate {
  String? get amount => throw _privateConstructorUsedError;
  TransactionType? get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'categoryId')
  String? get categoryId => throw _privateConstructorUsedError;
  String? get payee => throw _privateConstructorUsedError;
  String? get comment => throw _privateConstructorUsedError;
  DateTime? get date => throw _privateConstructorUsedError;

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
    String? amount,
    TransactionType? type,
    @JsonKey(name: 'categoryId') String? categoryId,
    String? payee,
    String? comment,
    DateTime? date,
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
    Object? amount = freezed,
    Object? type = freezed,
    Object? categoryId = freezed,
    Object? payee = freezed,
    Object? comment = freezed,
    Object? date = freezed,
  }) {
    return _then(
      _value.copyWith(
            amount: freezed == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as String?,
            type: freezed == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as TransactionType?,
            categoryId: freezed == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            payee: freezed == payee
                ? _value.payee
                : payee // ignore: cast_nullable_to_non_nullable
                      as String?,
            comment: freezed == comment
                ? _value.comment
                : comment // ignore: cast_nullable_to_non_nullable
                      as String?,
            date: freezed == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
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
    String? amount,
    TransactionType? type,
    @JsonKey(name: 'categoryId') String? categoryId,
    String? payee,
    String? comment,
    DateTime? date,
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
    Object? amount = freezed,
    Object? type = freezed,
    Object? categoryId = freezed,
    Object? payee = freezed,
    Object? comment = freezed,
    Object? date = freezed,
  }) {
    return _then(
      _$TransactionUpdateImpl(
        amount: freezed == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as String?,
        type: freezed == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as TransactionType?,
        categoryId: freezed == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        payee: freezed == payee
            ? _value.payee
            : payee // ignore: cast_nullable_to_non_nullable
                  as String?,
        comment: freezed == comment
            ? _value.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String?,
        date: freezed == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TransactionUpdateImpl implements _TransactionUpdate {
  const _$TransactionUpdateImpl({
    this.amount,
    this.type,
    @JsonKey(name: 'categoryId') this.categoryId,
    this.payee,
    this.comment,
    this.date,
  });

  factory _$TransactionUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransactionUpdateImplFromJson(json);

  @override
  final String? amount;
  @override
  final TransactionType? type;
  @override
  @JsonKey(name: 'categoryId')
  final String? categoryId;
  @override
  final String? payee;
  @override
  final String? comment;
  @override
  final DateTime? date;

  @override
  String toString() {
    return 'TransactionUpdate(amount: $amount, type: $type, categoryId: $categoryId, payee: $payee, comment: $comment, date: $date)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransactionUpdateImpl &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.payee, payee) || other.payee == payee) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.date, date) || other.date == date));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, amount, type, categoryId, payee, comment, date);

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
    final String? amount,
    final TransactionType? type,
    @JsonKey(name: 'categoryId') final String? categoryId,
    final String? payee,
    final String? comment,
    final DateTime? date,
  }) = _$TransactionUpdateImpl;

  factory _TransactionUpdate.fromJson(Map<String, dynamic> json) =
      _$TransactionUpdateImpl.fromJson;

  @override
  String? get amount;
  @override
  TransactionType? get type;
  @override
  @JsonKey(name: 'categoryId')
  String? get categoryId;
  @override
  String? get payee;
  @override
  String? get comment;
  @override
  DateTime? get date;

  /// Create a copy of TransactionUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransactionUpdateImplCopyWith<_$TransactionUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BudgetCreate _$BudgetCreateFromJson(Map<String, dynamic> json) {
  return _BudgetCreate.fromJson(json);
}

/// @nodoc
mixin _$BudgetCreate {
  @JsonKey(name: 'category_id')
  String get categoryId => throw _privateConstructorUsedError;
  BudgetPeriod get period => throw _privateConstructorUsedError;
  double get limit => throw _privateConstructorUsedError;
  @JsonKey(name: 'alert_threshold')
  double get alertThreshold => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get startDate => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get endDate => throw _privateConstructorUsedError;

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
    @JsonKey(name: 'category_id') String categoryId,
    BudgetPeriod period,
    double limit,
    @JsonKey(name: 'alert_threshold') double alertThreshold,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? endDate,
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
    Object? categoryId = null,
    Object? period = null,
    Object? limit = null,
    Object? alertThreshold = null,
    Object? startDate = freezed,
    Object? endDate = freezed,
  }) {
    return _then(
      _value.copyWith(
            categoryId: null == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String,
            period: null == period
                ? _value.period
                : period // ignore: cast_nullable_to_non_nullable
                      as BudgetPeriod,
            limit: null == limit
                ? _value.limit
                : limit // ignore: cast_nullable_to_non_nullable
                      as double,
            alertThreshold: null == alertThreshold
                ? _value.alertThreshold
                : alertThreshold // ignore: cast_nullable_to_non_nullable
                      as double,
            startDate: freezed == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            endDate: freezed == endDate
                ? _value.endDate
                : endDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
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
    @JsonKey(name: 'category_id') String categoryId,
    BudgetPeriod period,
    double limit,
    @JsonKey(name: 'alert_threshold') double alertThreshold,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? endDate,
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
    Object? categoryId = null,
    Object? period = null,
    Object? limit = null,
    Object? alertThreshold = null,
    Object? startDate = freezed,
    Object? endDate = freezed,
  }) {
    return _then(
      _$BudgetCreateImpl(
        categoryId: null == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String,
        period: null == period
            ? _value.period
            : period // ignore: cast_nullable_to_non_nullable
                  as BudgetPeriod,
        limit: null == limit
            ? _value.limit
            : limit // ignore: cast_nullable_to_non_nullable
                  as double,
        alertThreshold: null == alertThreshold
            ? _value.alertThreshold
            : alertThreshold // ignore: cast_nullable_to_non_nullable
                  as double,
        startDate: freezed == startDate
            ? _value.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        endDate: freezed == endDate
            ? _value.endDate
            : endDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BudgetCreateImpl implements _BudgetCreate {
  const _$BudgetCreateImpl({
    @JsonKey(name: 'category_id') required this.categoryId,
    required this.period,
    required this.limit,
    @JsonKey(name: 'alert_threshold') this.alertThreshold = 0.75,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.startDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.endDate,
  });

  factory _$BudgetCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$BudgetCreateImplFromJson(json);

  @override
  @JsonKey(name: 'category_id')
  final String categoryId;
  @override
  final BudgetPeriod period;
  @override
  final double limit;
  @override
  @JsonKey(name: 'alert_threshold')
  final double alertThreshold;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? startDate;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? endDate;

  @override
  String toString() {
    return 'BudgetCreate(categoryId: $categoryId, period: $period, limit: $limit, alertThreshold: $alertThreshold, startDate: $startDate, endDate: $endDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BudgetCreateImpl &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.period, period) || other.period == period) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.alertThreshold, alertThreshold) ||
                other.alertThreshold == alertThreshold) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    categoryId,
    period,
    limit,
    alertThreshold,
    startDate,
    endDate,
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
    @JsonKey(name: 'category_id') required final String categoryId,
    required final BudgetPeriod period,
    required final double limit,
    @JsonKey(name: 'alert_threshold') final double alertThreshold,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? startDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? endDate,
  }) = _$BudgetCreateImpl;

  factory _BudgetCreate.fromJson(Map<String, dynamic> json) =
      _$BudgetCreateImpl.fromJson;

  @override
  @JsonKey(name: 'category_id')
  String get categoryId;
  @override
  BudgetPeriod get period;
  @override
  double get limit;
  @override
  @JsonKey(name: 'alert_threshold')
  double get alertThreshold;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get startDate;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get endDate;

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
  BudgetPeriod? get period => throw _privateConstructorUsedError;
  double? get limit => throw _privateConstructorUsedError;
  @JsonKey(name: 'alert_threshold')
  double? get alertThreshold => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get startDate => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get endDate => throw _privateConstructorUsedError;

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
    BudgetPeriod? period,
    double? limit,
    @JsonKey(name: 'alert_threshold') double? alertThreshold,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? endDate,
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
    Object? period = freezed,
    Object? limit = freezed,
    Object? alertThreshold = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
  }) {
    return _then(
      _value.copyWith(
            period: freezed == period
                ? _value.period
                : period // ignore: cast_nullable_to_non_nullable
                      as BudgetPeriod?,
            limit: freezed == limit
                ? _value.limit
                : limit // ignore: cast_nullable_to_non_nullable
                      as double?,
            alertThreshold: freezed == alertThreshold
                ? _value.alertThreshold
                : alertThreshold // ignore: cast_nullable_to_non_nullable
                      as double?,
            startDate: freezed == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            endDate: freezed == endDate
                ? _value.endDate
                : endDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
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
    BudgetPeriod? period,
    double? limit,
    @JsonKey(name: 'alert_threshold') double? alertThreshold,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? endDate,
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
    Object? period = freezed,
    Object? limit = freezed,
    Object? alertThreshold = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
  }) {
    return _then(
      _$BudgetUpdateImpl(
        period: freezed == period
            ? _value.period
            : period // ignore: cast_nullable_to_non_nullable
                  as BudgetPeriod?,
        limit: freezed == limit
            ? _value.limit
            : limit // ignore: cast_nullable_to_non_nullable
                  as double?,
        alertThreshold: freezed == alertThreshold
            ? _value.alertThreshold
            : alertThreshold // ignore: cast_nullable_to_non_nullable
                  as double?,
        startDate: freezed == startDate
            ? _value.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        endDate: freezed == endDate
            ? _value.endDate
            : endDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BudgetUpdateImpl implements _BudgetUpdate {
  const _$BudgetUpdateImpl({
    this.period,
    this.limit,
    @JsonKey(name: 'alert_threshold') this.alertThreshold,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.startDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.endDate,
  });

  factory _$BudgetUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$BudgetUpdateImplFromJson(json);

  @override
  final BudgetPeriod? period;
  @override
  final double? limit;
  @override
  @JsonKey(name: 'alert_threshold')
  final double? alertThreshold;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? startDate;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? endDate;

  @override
  String toString() {
    return 'BudgetUpdate(period: $period, limit: $limit, alertThreshold: $alertThreshold, startDate: $startDate, endDate: $endDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BudgetUpdateImpl &&
            (identical(other.period, period) || other.period == period) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.alertThreshold, alertThreshold) ||
                other.alertThreshold == alertThreshold) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    period,
    limit,
    alertThreshold,
    startDate,
    endDate,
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
    final BudgetPeriod? period,
    final double? limit,
    @JsonKey(name: 'alert_threshold') final double? alertThreshold,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? startDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? endDate,
  }) = _$BudgetUpdateImpl;

  factory _BudgetUpdate.fromJson(Map<String, dynamic> json) =
      _$BudgetUpdateImpl.fromJson;

  @override
  BudgetPeriod? get period;
  @override
  double? get limit;
  @override
  @JsonKey(name: 'alert_threshold')
  double? get alertThreshold;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get startDate;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get endDate;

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
  @JsonKey(name: 'category_id')
  String get categoryId => throw _privateConstructorUsedError;
  BudgetPeriod get period => throw _privateConstructorUsedError;
  double get limit => throw _privateConstructorUsedError;
  @JsonKey(name: 'current_amount')
  double get currentAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'alert_threshold')
  double get alertThreshold => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get startDate => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get endDate => throw _privateConstructorUsedError;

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
    @JsonKey(name: 'category_id') String categoryId,
    BudgetPeriod period,
    double limit,
    @JsonKey(name: 'current_amount') double currentAmount,
    @JsonKey(name: 'alert_threshold') double alertThreshold,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? endDate,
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
    Object? categoryId = null,
    Object? period = null,
    Object? limit = null,
    Object? currentAmount = null,
    Object? alertThreshold = null,
    Object? startDate = freezed,
    Object? endDate = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            categoryId: null == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as String,
            period: null == period
                ? _value.period
                : period // ignore: cast_nullable_to_non_nullable
                      as BudgetPeriod,
            limit: null == limit
                ? _value.limit
                : limit // ignore: cast_nullable_to_non_nullable
                      as double,
            currentAmount: null == currentAmount
                ? _value.currentAmount
                : currentAmount // ignore: cast_nullable_to_non_nullable
                      as double,
            alertThreshold: null == alertThreshold
                ? _value.alertThreshold
                : alertThreshold // ignore: cast_nullable_to_non_nullable
                      as double,
            startDate: freezed == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            endDate: freezed == endDate
                ? _value.endDate
                : endDate // ignore: cast_nullable_to_non_nullable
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
    @JsonKey(name: 'category_id') String categoryId,
    BudgetPeriod period,
    double limit,
    @JsonKey(name: 'current_amount') double currentAmount,
    @JsonKey(name: 'alert_threshold') double alertThreshold,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? endDate,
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
    Object? categoryId = null,
    Object? period = null,
    Object? limit = null,
    Object? currentAmount = null,
    Object? alertThreshold = null,
    Object? startDate = freezed,
    Object? endDate = freezed,
  }) {
    return _then(
      _$BudgetOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        categoryId: null == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as String,
        period: null == period
            ? _value.period
            : period // ignore: cast_nullable_to_non_nullable
                  as BudgetPeriod,
        limit: null == limit
            ? _value.limit
            : limit // ignore: cast_nullable_to_non_nullable
                  as double,
        currentAmount: null == currentAmount
            ? _value.currentAmount
            : currentAmount // ignore: cast_nullable_to_non_nullable
                  as double,
        alertThreshold: null == alertThreshold
            ? _value.alertThreshold
            : alertThreshold // ignore: cast_nullable_to_non_nullable
                  as double,
        startDate: freezed == startDate
            ? _value.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        endDate: freezed == endDate
            ? _value.endDate
            : endDate // ignore: cast_nullable_to_non_nullable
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
    @JsonKey(name: 'category_id') required this.categoryId,
    required this.period,
    required this.limit,
    @JsonKey(name: 'current_amount') this.currentAmount = 0.0,
    @JsonKey(name: 'alert_threshold') this.alertThreshold = 0.75,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.startDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.endDate,
  });

  factory _$BudgetOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$BudgetOutImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'category_id')
  final String categoryId;
  @override
  final BudgetPeriod period;
  @override
  final double limit;
  @override
  @JsonKey(name: 'current_amount')
  final double currentAmount;
  @override
  @JsonKey(name: 'alert_threshold')
  final double alertThreshold;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? startDate;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? endDate;

  @override
  String toString() {
    return 'BudgetOut(id: $id, categoryId: $categoryId, period: $period, limit: $limit, currentAmount: $currentAmount, alertThreshold: $alertThreshold, startDate: $startDate, endDate: $endDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BudgetOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.period, period) || other.period == period) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.currentAmount, currentAmount) ||
                other.currentAmount == currentAmount) &&
            (identical(other.alertThreshold, alertThreshold) ||
                other.alertThreshold == alertThreshold) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    categoryId,
    period,
    limit,
    currentAmount,
    alertThreshold,
    startDate,
    endDate,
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
    @JsonKey(name: 'category_id') required final String categoryId,
    required final BudgetPeriod period,
    required final double limit,
    @JsonKey(name: 'current_amount') final double currentAmount,
    @JsonKey(name: 'alert_threshold') final double alertThreshold,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? startDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? endDate,
  }) = _$BudgetOutImpl;

  factory _BudgetOut.fromJson(Map<String, dynamic> json) =
      _$BudgetOutImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'category_id')
  String get categoryId;
  @override
  BudgetPeriod get period;
  @override
  double get limit;
  @override
  @JsonKey(name: 'current_amount')
  double get currentAmount;
  @override
  @JsonKey(name: 'alert_threshold')
  double get alertThreshold;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get startDate;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get endDate;

  /// Create a copy of BudgetOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BudgetOutImplCopyWith<_$BudgetOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
