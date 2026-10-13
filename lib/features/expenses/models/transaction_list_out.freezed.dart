// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_list_out.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TransactionListOut _$TransactionListOutFromJson(Map<String, dynamic> json) {
  return _TransactionListOut.fromJson(json);
}

/// @nodoc
mixin _$TransactionListOut {
  List<TransactionOut> get transactions => throw _privateConstructorUsedError;
  int get totalCount => throw _privateConstructorUsedError;
  String get totalIncome => throw _privateConstructorUsedError;
  String get totalExpense => throw _privateConstructorUsedError;
  String get totalNet => throw _privateConstructorUsedError;

  /// Income/expense/net per account currency (D5), minor units as strings.
  /// The legacy `total*` fields are filled only when this has one entry.
  List<TransactionCurrencyTotal> get totals =>
      throw _privateConstructorUsedError;
  int get page => throw _privateConstructorUsedError;
  int get pageSize => throw _privateConstructorUsedError;

  /// Serializes this TransactionListOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TransactionListOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TransactionListOutCopyWith<TransactionListOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransactionListOutCopyWith<$Res> {
  factory $TransactionListOutCopyWith(
    TransactionListOut value,
    $Res Function(TransactionListOut) then,
  ) = _$TransactionListOutCopyWithImpl<$Res, TransactionListOut>;
  @useResult
  $Res call({
    List<TransactionOut> transactions,
    int totalCount,
    String totalIncome,
    String totalExpense,
    String totalNet,
    List<TransactionCurrencyTotal> totals,
    int page,
    int pageSize,
  });
}

/// @nodoc
class _$TransactionListOutCopyWithImpl<$Res, $Val extends TransactionListOut>
    implements $TransactionListOutCopyWith<$Res> {
  _$TransactionListOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransactionListOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? transactions = null,
    Object? totalCount = null,
    Object? totalIncome = null,
    Object? totalExpense = null,
    Object? totalNet = null,
    Object? totals = null,
    Object? page = null,
    Object? pageSize = null,
  }) {
    return _then(
      _value.copyWith(
            transactions: null == transactions
                ? _value.transactions
                : transactions // ignore: cast_nullable_to_non_nullable
                      as List<TransactionOut>,
            totalCount: null == totalCount
                ? _value.totalCount
                : totalCount // ignore: cast_nullable_to_non_nullable
                      as int,
            totalIncome: null == totalIncome
                ? _value.totalIncome
                : totalIncome // ignore: cast_nullable_to_non_nullable
                      as String,
            totalExpense: null == totalExpense
                ? _value.totalExpense
                : totalExpense // ignore: cast_nullable_to_non_nullable
                      as String,
            totalNet: null == totalNet
                ? _value.totalNet
                : totalNet // ignore: cast_nullable_to_non_nullable
                      as String,
            totals: null == totals
                ? _value.totals
                : totals // ignore: cast_nullable_to_non_nullable
                      as List<TransactionCurrencyTotal>,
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
abstract class _$$TransactionListOutImplCopyWith<$Res>
    implements $TransactionListOutCopyWith<$Res> {
  factory _$$TransactionListOutImplCopyWith(
    _$TransactionListOutImpl value,
    $Res Function(_$TransactionListOutImpl) then,
  ) = __$$TransactionListOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<TransactionOut> transactions,
    int totalCount,
    String totalIncome,
    String totalExpense,
    String totalNet,
    List<TransactionCurrencyTotal> totals,
    int page,
    int pageSize,
  });
}

/// @nodoc
class __$$TransactionListOutImplCopyWithImpl<$Res>
    extends _$TransactionListOutCopyWithImpl<$Res, _$TransactionListOutImpl>
    implements _$$TransactionListOutImplCopyWith<$Res> {
  __$$TransactionListOutImplCopyWithImpl(
    _$TransactionListOutImpl _value,
    $Res Function(_$TransactionListOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransactionListOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? transactions = null,
    Object? totalCount = null,
    Object? totalIncome = null,
    Object? totalExpense = null,
    Object? totalNet = null,
    Object? totals = null,
    Object? page = null,
    Object? pageSize = null,
  }) {
    return _then(
      _$TransactionListOutImpl(
        transactions: null == transactions
            ? _value._transactions
            : transactions // ignore: cast_nullable_to_non_nullable
                  as List<TransactionOut>,
        totalCount: null == totalCount
            ? _value.totalCount
            : totalCount // ignore: cast_nullable_to_non_nullable
                  as int,
        totalIncome: null == totalIncome
            ? _value.totalIncome
            : totalIncome // ignore: cast_nullable_to_non_nullable
                  as String,
        totalExpense: null == totalExpense
            ? _value.totalExpense
            : totalExpense // ignore: cast_nullable_to_non_nullable
                  as String,
        totalNet: null == totalNet
            ? _value.totalNet
            : totalNet // ignore: cast_nullable_to_non_nullable
                  as String,
        totals: null == totals
            ? _value._totals
            : totals // ignore: cast_nullable_to_non_nullable
                  as List<TransactionCurrencyTotal>,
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
class _$TransactionListOutImpl implements _TransactionListOut {
  const _$TransactionListOutImpl({
    final List<TransactionOut> transactions = const <TransactionOut>[],
    this.totalCount = 0,
    this.totalIncome = '0',
    this.totalExpense = '0',
    this.totalNet = '0',
    final List<TransactionCurrencyTotal> totals =
        const <TransactionCurrencyTotal>[],
    this.page = 1,
    this.pageSize = 25,
  }) : _transactions = transactions,
       _totals = totals;

  factory _$TransactionListOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransactionListOutImplFromJson(json);

  final List<TransactionOut> _transactions;
  @override
  @JsonKey()
  List<TransactionOut> get transactions {
    if (_transactions is EqualUnmodifiableListView) return _transactions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_transactions);
  }

  @override
  @JsonKey()
  final int totalCount;
  @override
  @JsonKey()
  final String totalIncome;
  @override
  @JsonKey()
  final String totalExpense;
  @override
  @JsonKey()
  final String totalNet;

  /// Income/expense/net per account currency (D5), minor units as strings.
  /// The legacy `total*` fields are filled only when this has one entry.
  final List<TransactionCurrencyTotal> _totals;

  /// Income/expense/net per account currency (D5), minor units as strings.
  /// The legacy `total*` fields are filled only when this has one entry.
  @override
  @JsonKey()
  List<TransactionCurrencyTotal> get totals {
    if (_totals is EqualUnmodifiableListView) return _totals;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_totals);
  }

  @override
  @JsonKey()
  final int page;
  @override
  @JsonKey()
  final int pageSize;

  @override
  String toString() {
    return 'TransactionListOut(transactions: $transactions, totalCount: $totalCount, totalIncome: $totalIncome, totalExpense: $totalExpense, totalNet: $totalNet, totals: $totals, page: $page, pageSize: $pageSize)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransactionListOutImpl &&
            const DeepCollectionEquality().equals(
              other._transactions,
              _transactions,
            ) &&
            (identical(other.totalCount, totalCount) ||
                other.totalCount == totalCount) &&
            (identical(other.totalIncome, totalIncome) ||
                other.totalIncome == totalIncome) &&
            (identical(other.totalExpense, totalExpense) ||
                other.totalExpense == totalExpense) &&
            (identical(other.totalNet, totalNet) ||
                other.totalNet == totalNet) &&
            const DeepCollectionEquality().equals(other._totals, _totals) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_transactions),
    totalCount,
    totalIncome,
    totalExpense,
    totalNet,
    const DeepCollectionEquality().hash(_totals),
    page,
    pageSize,
  );

  /// Create a copy of TransactionListOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransactionListOutImplCopyWith<_$TransactionListOutImpl> get copyWith =>
      __$$TransactionListOutImplCopyWithImpl<_$TransactionListOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TransactionListOutImplToJson(this);
  }
}

abstract class _TransactionListOut implements TransactionListOut {
  const factory _TransactionListOut({
    final List<TransactionOut> transactions,
    final int totalCount,
    final String totalIncome,
    final String totalExpense,
    final String totalNet,
    final List<TransactionCurrencyTotal> totals,
    final int page,
    final int pageSize,
  }) = _$TransactionListOutImpl;

  factory _TransactionListOut.fromJson(Map<String, dynamic> json) =
      _$TransactionListOutImpl.fromJson;

  @override
  List<TransactionOut> get transactions;
  @override
  int get totalCount;
  @override
  String get totalIncome;
  @override
  String get totalExpense;
  @override
  String get totalNet;

  /// Income/expense/net per account currency (D5), minor units as strings.
  /// The legacy `total*` fields are filled only when this has one entry.
  @override
  List<TransactionCurrencyTotal> get totals;
  @override
  int get page;
  @override
  int get pageSize;

  /// Create a copy of TransactionListOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransactionListOutImplCopyWith<_$TransactionListOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TransactionCurrencyTotal _$TransactionCurrencyTotalFromJson(
  Map<String, dynamic> json,
) {
  return _TransactionCurrencyTotal.fromJson(json);
}

/// @nodoc
mixin _$TransactionCurrencyTotal {
  String get currency => throw _privateConstructorUsedError;
  String get income => throw _privateConstructorUsedError;
  String get expense => throw _privateConstructorUsedError;
  String get net => throw _privateConstructorUsedError;

  /// Serializes this TransactionCurrencyTotal to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TransactionCurrencyTotal
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TransactionCurrencyTotalCopyWith<TransactionCurrencyTotal> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransactionCurrencyTotalCopyWith<$Res> {
  factory $TransactionCurrencyTotalCopyWith(
    TransactionCurrencyTotal value,
    $Res Function(TransactionCurrencyTotal) then,
  ) = _$TransactionCurrencyTotalCopyWithImpl<$Res, TransactionCurrencyTotal>;
  @useResult
  $Res call({String currency, String income, String expense, String net});
}

/// @nodoc
class _$TransactionCurrencyTotalCopyWithImpl<
  $Res,
  $Val extends TransactionCurrencyTotal
>
    implements $TransactionCurrencyTotalCopyWith<$Res> {
  _$TransactionCurrencyTotalCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransactionCurrencyTotal
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currency = null,
    Object? income = null,
    Object? expense = null,
    Object? net = null,
  }) {
    return _then(
      _value.copyWith(
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            income: null == income
                ? _value.income
                : income // ignore: cast_nullable_to_non_nullable
                      as String,
            expense: null == expense
                ? _value.expense
                : expense // ignore: cast_nullable_to_non_nullable
                      as String,
            net: null == net
                ? _value.net
                : net // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TransactionCurrencyTotalImplCopyWith<$Res>
    implements $TransactionCurrencyTotalCopyWith<$Res> {
  factory _$$TransactionCurrencyTotalImplCopyWith(
    _$TransactionCurrencyTotalImpl value,
    $Res Function(_$TransactionCurrencyTotalImpl) then,
  ) = __$$TransactionCurrencyTotalImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String currency, String income, String expense, String net});
}

/// @nodoc
class __$$TransactionCurrencyTotalImplCopyWithImpl<$Res>
    extends
        _$TransactionCurrencyTotalCopyWithImpl<
          $Res,
          _$TransactionCurrencyTotalImpl
        >
    implements _$$TransactionCurrencyTotalImplCopyWith<$Res> {
  __$$TransactionCurrencyTotalImplCopyWithImpl(
    _$TransactionCurrencyTotalImpl _value,
    $Res Function(_$TransactionCurrencyTotalImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TransactionCurrencyTotal
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currency = null,
    Object? income = null,
    Object? expense = null,
    Object? net = null,
  }) {
    return _then(
      _$TransactionCurrencyTotalImpl(
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        income: null == income
            ? _value.income
            : income // ignore: cast_nullable_to_non_nullable
                  as String,
        expense: null == expense
            ? _value.expense
            : expense // ignore: cast_nullable_to_non_nullable
                  as String,
        net: null == net
            ? _value.net
            : net // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TransactionCurrencyTotalImpl implements _TransactionCurrencyTotal {
  const _$TransactionCurrencyTotalImpl({
    this.currency = '',
    this.income = '0',
    this.expense = '0',
    this.net = '0',
  });

  factory _$TransactionCurrencyTotalImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransactionCurrencyTotalImplFromJson(json);

  @override
  @JsonKey()
  final String currency;
  @override
  @JsonKey()
  final String income;
  @override
  @JsonKey()
  final String expense;
  @override
  @JsonKey()
  final String net;

  @override
  String toString() {
    return 'TransactionCurrencyTotal(currency: $currency, income: $income, expense: $expense, net: $net)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransactionCurrencyTotalImpl &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.income, income) || other.income == income) &&
            (identical(other.expense, expense) || other.expense == expense) &&
            (identical(other.net, net) || other.net == net));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, currency, income, expense, net);

  /// Create a copy of TransactionCurrencyTotal
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransactionCurrencyTotalImplCopyWith<_$TransactionCurrencyTotalImpl>
  get copyWith =>
      __$$TransactionCurrencyTotalImplCopyWithImpl<
        _$TransactionCurrencyTotalImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TransactionCurrencyTotalImplToJson(this);
  }
}

abstract class _TransactionCurrencyTotal implements TransactionCurrencyTotal {
  const factory _TransactionCurrencyTotal({
    final String currency,
    final String income,
    final String expense,
    final String net,
  }) = _$TransactionCurrencyTotalImpl;

  factory _TransactionCurrencyTotal.fromJson(Map<String, dynamic> json) =
      _$TransactionCurrencyTotalImpl.fromJson;

  @override
  String get currency;
  @override
  String get income;
  @override
  String get expense;
  @override
  String get net;

  /// Create a copy of TransactionCurrencyTotal
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransactionCurrencyTotalImplCopyWith<_$TransactionCurrencyTotalImpl>
  get copyWith => throw _privateConstructorUsedError;
}
