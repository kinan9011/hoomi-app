// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

import 'expenses_models.dart';

part 'transaction_list_out.freezed.dart';
part 'transaction_list_out.g.dart';

@freezed
class TransactionListOut with _$TransactionListOut {
  const factory TransactionListOut({
    @Default(<TransactionOut>[]) List<TransactionOut> transactions,
    @Default(0) int totalCount,
    @Default('0') String totalIncome,
    @Default('0') String totalExpense,
    @Default('0') String totalNet,
    @Default(1) int page,
    @Default(25) int pageSize,
  }) = _TransactionListOut;

  factory TransactionListOut.fromJson(Map<String, dynamic> json) =>
      _$TransactionListOutFromJson(json);
}
