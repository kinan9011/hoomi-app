// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_list_out.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TransactionListOutImpl _$$TransactionListOutImplFromJson(
  Map<String, dynamic> json,
) => _$TransactionListOutImpl(
  transactions:
      (json['transactions'] as List<dynamic>?)
          ?.map((e) => TransactionOut.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <TransactionOut>[],
  totalCount: (json['totalCount'] as num?)?.toInt() ?? 0,
  totalIncome: json['totalIncome'] as String? ?? '0',
  totalExpense: json['totalExpense'] as String? ?? '0',
  totalNet: json['totalNet'] as String? ?? '0',
  page: (json['page'] as num?)?.toInt() ?? 1,
  pageSize: (json['pageSize'] as num?)?.toInt() ?? 25,
);

Map<String, dynamic> _$$TransactionListOutImplToJson(
  _$TransactionListOutImpl instance,
) => <String, dynamic>{
  'transactions': instance.transactions,
  'totalCount': instance.totalCount,
  'totalIncome': instance.totalIncome,
  'totalExpense': instance.totalExpense,
  'totalNet': instance.totalNet,
  'page': instance.page,
  'pageSize': instance.pageSize,
};
