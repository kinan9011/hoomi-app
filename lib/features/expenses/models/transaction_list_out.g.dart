// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_list_out.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TransactionListOut _$TransactionListOutFromJson(Map<String, dynamic> json) =>
    _TransactionListOut(
      transactions:
          (json['transactions'] as List<dynamic>?)
              ?.map((e) => TransactionOut.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <TransactionOut>[],
      totalCount: (json['totalCount'] as num?)?.toInt() ?? 0,
      totalIncome: json['totalIncome'] as String? ?? '0',
      totalExpense: json['totalExpense'] as String? ?? '0',
      totalNet: json['totalNet'] as String? ?? '0',
      totals:
          (json['totals'] as List<dynamic>?)
              ?.map(
                (e) => TransactionCurrencyTotal.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList() ??
          const <TransactionCurrencyTotal>[],
      page: (json['page'] as num?)?.toInt() ?? 1,
      pageSize: (json['pageSize'] as num?)?.toInt() ?? 25,
    );

Map<String, dynamic> _$TransactionListOutToJson(_TransactionListOut instance) =>
    <String, dynamic>{
      'transactions': instance.transactions,
      'totalCount': instance.totalCount,
      'totalIncome': instance.totalIncome,
      'totalExpense': instance.totalExpense,
      'totalNet': instance.totalNet,
      'totals': instance.totals,
      'page': instance.page,
      'pageSize': instance.pageSize,
    };

_TransactionCurrencyTotal _$TransactionCurrencyTotalFromJson(
  Map<String, dynamic> json,
) => _TransactionCurrencyTotal(
  currency: json['currency'] as String? ?? '',
  income: json['income'] as String? ?? '0',
  expense: json['expense'] as String? ?? '0',
  net: json['net'] as String? ?? '0',
);

Map<String, dynamic> _$TransactionCurrencyTotalToJson(
  _TransactionCurrencyTotal instance,
) => <String, dynamic>{
  'currency': instance.currency,
  'income': instance.income,
  'expense': instance.expense,
  'net': instance.net,
};
