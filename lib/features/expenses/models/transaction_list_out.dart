// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

import 'expenses_models.dart';

part 'transaction_list_out.freezed.dart';
part 'transaction_list_out.g.dart';

@freezed
abstract class TransactionListOut with _$TransactionListOut {
  const factory TransactionListOut({
    @Default(<TransactionOut>[]) List<TransactionOut> transactions,
    @Default(0) int totalCount,
    @Default('0') String totalIncome,
    @Default('0') String totalExpense,
    @Default('0') String totalNet,

    /// Income/expense/net per account currency (D5), minor units as strings.
    /// The legacy `total*` fields are filled only when this has one entry.
    @Default(<TransactionCurrencyTotal>[])
    List<TransactionCurrencyTotal> totals,
    @Default(1) int page,
    @Default(25) int pageSize,
  }) = _TransactionListOut;

  factory TransactionListOut.fromJson(Map<String, dynamic> json) =>
      _$TransactionListOutFromJson(json);
}

@freezed
abstract class TransactionCurrencyTotal with _$TransactionCurrencyTotal {
  const factory TransactionCurrencyTotal({
    @Default('') String currency,
    @Default('0') String income,
    @Default('0') String expense,
    @Default('0') String net,
  }) = _TransactionCurrencyTotal;

  factory TransactionCurrencyTotal.fromJson(Map<String, dynamic> json) =>
      _$TransactionCurrencyTotalFromJson(json);
}
