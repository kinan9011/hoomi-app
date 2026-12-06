// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_list_out.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TransactionListOut {

 List<TransactionOut> get transactions; int get totalCount; String get totalIncome; String get totalExpense; String get totalNet;/// Income/expense/net per account currency (D5), minor units as strings.
/// The legacy `total*` fields are filled only when this has one entry.
 List<TransactionCurrencyTotal> get totals; int get page; int get pageSize;
/// Create a copy of TransactionListOut
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionListOutCopyWith<TransactionListOut> get copyWith => _$TransactionListOutCopyWithImpl<TransactionListOut>(this as TransactionListOut, _$identity);

  /// Serializes this TransactionListOut to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TransactionListOut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionListOut&&const DeepCollectionEquality().equals(other.transactions, _this.transactions)&&(identical(other.totalCount, _this.totalCount) || other.totalCount == _this.totalCount)&&(identical(other.totalIncome, _this.totalIncome) || other.totalIncome == _this.totalIncome)&&(identical(other.totalExpense, _this.totalExpense) || other.totalExpense == _this.totalExpense)&&(identical(other.totalNet, _this.totalNet) || other.totalNet == _this.totalNet)&&const DeepCollectionEquality().equals(other.totals, _this.totals)&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.pageSize, _this.pageSize) || other.pageSize == _this.pageSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TransactionListOut;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.transactions),_this.totalCount,_this.totalIncome,_this.totalExpense,_this.totalNet,const DeepCollectionEquality().hash(_this.totals),_this.page,_this.pageSize);
}

@override
String toString() {
  final _this = this as TransactionListOut;
  return 'TransactionListOut(transactions: ${_this.transactions}, totalCount: ${_this.totalCount}, totalIncome: ${_this.totalIncome}, totalExpense: ${_this.totalExpense}, totalNet: ${_this.totalNet}, totals: ${_this.totals}, page: ${_this.page}, pageSize: ${_this.pageSize})';
}


}

/// @nodoc
abstract mixin class $TransactionListOutCopyWith<$Res>  {
  factory $TransactionListOutCopyWith(TransactionListOut value, $Res Function(TransactionListOut) _then) = _$TransactionListOutCopyWithImpl;
@useResult
$Res call({
 List<TransactionOut> transactions, int totalCount, String totalIncome, String totalExpense, String totalNet, List<TransactionCurrencyTotal> totals, int page, int pageSize
});




}
/// @nodoc
class _$TransactionListOutCopyWithImpl<$Res>
    implements $TransactionListOutCopyWith<$Res> {
  _$TransactionListOutCopyWithImpl(this._self, this._then);

  final TransactionListOut _self;
  final $Res Function(TransactionListOut) _then;

/// Create a copy of TransactionListOut
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? transactions = null,Object? totalCount = null,Object? totalIncome = null,Object? totalExpense = null,Object? totalNet = null,Object? totals = null,Object? page = null,Object? pageSize = null,}) {
  return _then(TransactionListOut(
transactions: null == transactions ? _self.transactions : transactions // ignore: cast_nullable_to_non_nullable
as List<TransactionOut>,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,totalIncome: null == totalIncome ? _self.totalIncome : totalIncome // ignore: cast_nullable_to_non_nullable
as String,totalExpense: null == totalExpense ? _self.totalExpense : totalExpense // ignore: cast_nullable_to_non_nullable
as String,totalNet: null == totalNet ? _self.totalNet : totalNet // ignore: cast_nullable_to_non_nullable
as String,totals: null == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as List<TransactionCurrencyTotal>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionListOut].
extension TransactionListOutPatterns on TransactionListOut {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionListOut value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionListOut() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionListOut value)  $default,){
final _that = this;
switch (_that) {
case _TransactionListOut():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionListOut value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionListOut() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<TransactionOut> transactions,  int totalCount,  String totalIncome,  String totalExpense,  String totalNet,  List<TransactionCurrencyTotal> totals,  int page,  int pageSize)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionListOut() when $default != null:
return $default(_that.transactions,_that.totalCount,_that.totalIncome,_that.totalExpense,_that.totalNet,_that.totals,_that.page,_that.pageSize);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<TransactionOut> transactions,  int totalCount,  String totalIncome,  String totalExpense,  String totalNet,  List<TransactionCurrencyTotal> totals,  int page,  int pageSize)  $default,) {final _that = this;
switch (_that) {
case _TransactionListOut():
return $default(_that.transactions,_that.totalCount,_that.totalIncome,_that.totalExpense,_that.totalNet,_that.totals,_that.page,_that.pageSize);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<TransactionOut> transactions,  int totalCount,  String totalIncome,  String totalExpense,  String totalNet,  List<TransactionCurrencyTotal> totals,  int page,  int pageSize)?  $default,) {final _that = this;
switch (_that) {
case _TransactionListOut() when $default != null:
return $default(_that.transactions,_that.totalCount,_that.totalIncome,_that.totalExpense,_that.totalNet,_that.totals,_that.page,_that.pageSize);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TransactionListOut implements TransactionListOut {
  const _TransactionListOut({ List<TransactionOut> transactions = const <TransactionOut>[], this.totalCount = 0, this.totalIncome = '0', this.totalExpense = '0', this.totalNet = '0',  List<TransactionCurrencyTotal> totals = const <TransactionCurrencyTotal>[], this.page = 1, this.pageSize = 25}): _transactions = transactions,_totals = totals;
  factory _TransactionListOut.fromJson(Map<String, dynamic> json) => _$TransactionListOutFromJson(json);

 final  List<TransactionOut> _transactions;
@override@JsonKey() List<TransactionOut> get transactions {
  if (_transactions is EqualUnmodifiableListView) return _transactions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_transactions);
}

@override@JsonKey() final  int totalCount;
@override@JsonKey() final  String totalIncome;
@override@JsonKey() final  String totalExpense;
@override@JsonKey() final  String totalNet;
/// Income/expense/net per account currency (D5), minor units as strings.
/// The legacy `total*` fields are filled only when this has one entry.
 final  List<TransactionCurrencyTotal> _totals;
/// Income/expense/net per account currency (D5), minor units as strings.
/// The legacy `total*` fields are filled only when this has one entry.
@override@JsonKey() List<TransactionCurrencyTotal> get totals {
  if (_totals is EqualUnmodifiableListView) return _totals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_totals);
}

@override@JsonKey() final  int page;
@override@JsonKey() final  int pageSize;

/// Create a copy of TransactionListOut
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionListOutCopyWith<_TransactionListOut> get copyWith => __$TransactionListOutCopyWithImpl<_TransactionListOut>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TransactionListOutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionListOut&&const DeepCollectionEquality().equals(other.transactions, _transactions)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.totalIncome, totalIncome) || other.totalIncome == totalIncome)&&(identical(other.totalExpense, totalExpense) || other.totalExpense == totalExpense)&&(identical(other.totalNet, totalNet) || other.totalNet == totalNet)&&const DeepCollectionEquality().equals(other.totals, _totals)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_transactions),totalCount,totalIncome,totalExpense,totalNet,const DeepCollectionEquality().hash(_totals),page,pageSize);
}

@override
String toString() {
    return 'TransactionListOut(transactions: $transactions, totalCount: $totalCount, totalIncome: $totalIncome, totalExpense: $totalExpense, totalNet: $totalNet, totals: $totals, page: $page, pageSize: $pageSize)';
}


}

/// @nodoc
abstract mixin class _$TransactionListOutCopyWith<$Res> implements $TransactionListOutCopyWith<$Res> {
  factory _$TransactionListOutCopyWith(_TransactionListOut value, $Res Function(_TransactionListOut) _then) = __$TransactionListOutCopyWithImpl;
@override @useResult
$Res call({
 List<TransactionOut> transactions, int totalCount, String totalIncome, String totalExpense, String totalNet, List<TransactionCurrencyTotal> totals, int page, int pageSize
});




}
/// @nodoc
class __$TransactionListOutCopyWithImpl<$Res>
    implements _$TransactionListOutCopyWith<$Res> {
  __$TransactionListOutCopyWithImpl(this._self, this._then);

  final _TransactionListOut _self;
  final $Res Function(_TransactionListOut) _then;

/// Create a copy of TransactionListOut
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? transactions = null,Object? totalCount = null,Object? totalIncome = null,Object? totalExpense = null,Object? totalNet = null,Object? totals = null,Object? page = null,Object? pageSize = null,}) {
  return _then(_TransactionListOut(
transactions: null == transactions ? _self._transactions : transactions // ignore: cast_nullable_to_non_nullable
as List<TransactionOut>,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,totalIncome: null == totalIncome ? _self.totalIncome : totalIncome // ignore: cast_nullable_to_non_nullable
as String,totalExpense: null == totalExpense ? _self.totalExpense : totalExpense // ignore: cast_nullable_to_non_nullable
as String,totalNet: null == totalNet ? _self.totalNet : totalNet // ignore: cast_nullable_to_non_nullable
as String,totals: null == totals ? _self._totals : totals // ignore: cast_nullable_to_non_nullable
as List<TransactionCurrencyTotal>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$TransactionCurrencyTotal {

 String get currency; String get income; String get expense; String get net;
/// Create a copy of TransactionCurrencyTotal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionCurrencyTotalCopyWith<TransactionCurrencyTotal> get copyWith => _$TransactionCurrencyTotalCopyWithImpl<TransactionCurrencyTotal>(this as TransactionCurrencyTotal, _$identity);

  /// Serializes this TransactionCurrencyTotal to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TransactionCurrencyTotal;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionCurrencyTotal&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.income, _this.income) || other.income == _this.income)&&(identical(other.expense, _this.expense) || other.expense == _this.expense)&&(identical(other.net, _this.net) || other.net == _this.net));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TransactionCurrencyTotal;
  return Object.hash(runtimeType,_this.currency,_this.income,_this.expense,_this.net);
}

@override
String toString() {
  final _this = this as TransactionCurrencyTotal;
  return 'TransactionCurrencyTotal(currency: ${_this.currency}, income: ${_this.income}, expense: ${_this.expense}, net: ${_this.net})';
}


}

/// @nodoc
abstract mixin class $TransactionCurrencyTotalCopyWith<$Res>  {
  factory $TransactionCurrencyTotalCopyWith(TransactionCurrencyTotal value, $Res Function(TransactionCurrencyTotal) _then) = _$TransactionCurrencyTotalCopyWithImpl;
@useResult
$Res call({
 String currency, String income, String expense, String net
});




}
/// @nodoc
class _$TransactionCurrencyTotalCopyWithImpl<$Res>
    implements $TransactionCurrencyTotalCopyWith<$Res> {
  _$TransactionCurrencyTotalCopyWithImpl(this._self, this._then);

  final TransactionCurrencyTotal _self;
  final $Res Function(TransactionCurrencyTotal) _then;

/// Create a copy of TransactionCurrencyTotal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currency = null,Object? income = null,Object? expense = null,Object? net = null,}) {
  return _then(TransactionCurrencyTotal(
currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,income: null == income ? _self.income : income // ignore: cast_nullable_to_non_nullable
as String,expense: null == expense ? _self.expense : expense // ignore: cast_nullable_to_non_nullable
as String,net: null == net ? _self.net : net // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionCurrencyTotal].
extension TransactionCurrencyTotalPatterns on TransactionCurrencyTotal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionCurrencyTotal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionCurrencyTotal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionCurrencyTotal value)  $default,){
final _that = this;
switch (_that) {
case _TransactionCurrencyTotal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionCurrencyTotal value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionCurrencyTotal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String currency,  String income,  String expense,  String net)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionCurrencyTotal() when $default != null:
return $default(_that.currency,_that.income,_that.expense,_that.net);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String currency,  String income,  String expense,  String net)  $default,) {final _that = this;
switch (_that) {
case _TransactionCurrencyTotal():
return $default(_that.currency,_that.income,_that.expense,_that.net);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String currency,  String income,  String expense,  String net)?  $default,) {final _that = this;
switch (_that) {
case _TransactionCurrencyTotal() when $default != null:
return $default(_that.currency,_that.income,_that.expense,_that.net);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TransactionCurrencyTotal implements TransactionCurrencyTotal {
  const _TransactionCurrencyTotal({this.currency = '', this.income = '0', this.expense = '0', this.net = '0'});
  factory _TransactionCurrencyTotal.fromJson(Map<String, dynamic> json) => _$TransactionCurrencyTotalFromJson(json);

@override@JsonKey() final  String currency;
@override@JsonKey() final  String income;
@override@JsonKey() final  String expense;
@override@JsonKey() final  String net;

/// Create a copy of TransactionCurrencyTotal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionCurrencyTotalCopyWith<_TransactionCurrencyTotal> get copyWith => __$TransactionCurrencyTotalCopyWithImpl<_TransactionCurrencyTotal>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TransactionCurrencyTotalToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionCurrencyTotal&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.income, income) || other.income == income)&&(identical(other.expense, expense) || other.expense == expense)&&(identical(other.net, net) || other.net == net));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,currency,income,expense,net);
}

@override
String toString() {
    return 'TransactionCurrencyTotal(currency: $currency, income: $income, expense: $expense, net: $net)';
}


}

/// @nodoc
abstract mixin class _$TransactionCurrencyTotalCopyWith<$Res> implements $TransactionCurrencyTotalCopyWith<$Res> {
  factory _$TransactionCurrencyTotalCopyWith(_TransactionCurrencyTotal value, $Res Function(_TransactionCurrencyTotal) _then) = __$TransactionCurrencyTotalCopyWithImpl;
@override @useResult
$Res call({
 String currency, String income, String expense, String net
});




}
/// @nodoc
class __$TransactionCurrencyTotalCopyWithImpl<$Res>
    implements _$TransactionCurrencyTotalCopyWith<$Res> {
  __$TransactionCurrencyTotalCopyWithImpl(this._self, this._then);

  final _TransactionCurrencyTotal _self;
  final $Res Function(_TransactionCurrencyTotal) _then;

/// Create a copy of TransactionCurrencyTotal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currency = null,Object? income = null,Object? expense = null,Object? net = null,}) {
  return _then(_TransactionCurrencyTotal(
currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,income: null == income ? _self.income : income // ignore: cast_nullable_to_non_nullable
as String,expense: null == expense ? _self.expense : expense // ignore: cast_nullable_to_non_nullable
as String,net: null == net ? _self.net : net // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
