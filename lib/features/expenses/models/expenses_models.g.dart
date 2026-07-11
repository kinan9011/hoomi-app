// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expenses_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AccountCreateImpl _$$AccountCreateImplFromJson(Map<String, dynamic> json) =>
    _$AccountCreateImpl(
      name: json['name'] as String,
      category: json['category'] as String? ?? '',
      accountType: json['accountType'] as String? ?? '',
      parentAccountId: json['parentAccountId'] as String?,
      currency: json['currency'] as String? ?? 'eur',
      icon: json['icon'] as String? ?? '0',
      color: json['color'] as String? ?? '#9E9E9E',
      initialBalance: json['initialBalance'] as String? ?? '0',
      comment: json['comment'] as String? ?? '',
      status: $enumDecodeNullable(_$AccountStatusEnumMap, json['status']),
    );

Map<String, dynamic> _$$AccountCreateImplToJson(_$AccountCreateImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'category': instance.category,
      'accountType': instance.accountType,
      'parentAccountId': instance.parentAccountId,
      'currency': instance.currency,
      'icon': instance.icon,
      'color': instance.color,
      'initialBalance': instance.initialBalance,
      'comment': instance.comment,
      'status': _$AccountStatusEnumMap[instance.status],
    };

const _$AccountStatusEnumMap = {
  AccountStatus.active: 'active',
  AccountStatus.archived: 'archived',
  AccountStatus.closed: 'closed',
};

_$AccountUpdateImpl _$$AccountUpdateImplFromJson(Map<String, dynamic> json) =>
    _$AccountUpdateImpl(
      name: json['name'] as String?,
      category: json['category'] as String?,
      accountType: json['accountType'] as String?,
      icon: json['icon'] as String?,
      color: json['color'] as String?,
      comment: json['comment'] as String?,
      hidden: json['hidden'] as bool?,
      displayOrder: (json['displayOrder'] as num?)?.toInt(),
      status: $enumDecodeNullable(_$AccountStatusEnumMap, json['status']),
    );

Map<String, dynamic> _$$AccountUpdateImplToJson(_$AccountUpdateImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'category': instance.category,
      'accountType': instance.accountType,
      'icon': instance.icon,
      'color': instance.color,
      'comment': instance.comment,
      'hidden': instance.hidden,
      'displayOrder': instance.displayOrder,
      'status': _$AccountStatusEnumMap[instance.status],
    };

_$AccountOutImpl _$$AccountOutImplFromJson(Map<String, dynamic> json) =>
    _$AccountOutImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      category: json['category'] as String? ?? '',
      accountType: json['accountType'] as String? ?? '',
      parentAccountId: json['parentAccountId'] as String?,
      currency: json['currency'] as String? ?? 'eur',
      balance: json['balance'] as String? ?? '0',
      icon: json['icon'] as String? ?? '0',
      color: json['color'] as String? ?? '#9E9E9E',
      comment: json['comment'] as String? ?? '',
      displayOrder: (json['displayOrder'] as num?)?.toInt() ?? 0,
      hidden: json['hidden'] as bool? ?? false,
      deleted: json['deleted'] as bool? ?? false,
      status:
          $enumDecodeNullable(_$AccountStatusEnumMap, json['status']) ??
          AccountStatus.active,
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
    );

Map<String, dynamic> _$$AccountOutImplToJson(_$AccountOutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'category': instance.category,
      'accountType': instance.accountType,
      'parentAccountId': instance.parentAccountId,
      'currency': instance.currency,
      'balance': instance.balance,
      'icon': instance.icon,
      'color': instance.color,
      'comment': instance.comment,
      'displayOrder': instance.displayOrder,
      'hidden': instance.hidden,
      'deleted': instance.deleted,
      'status': _$AccountStatusEnumMap[instance.status]!,
      'createdAt': _nullableDateTimeToJson(instance.createdAt),
      'updatedAt': _nullableDateTimeToJson(instance.updatedAt),
    };

_$AccountBalanceOutImpl _$$AccountBalanceOutImplFromJson(
  Map<String, dynamic> json,
) => _$AccountBalanceOutImpl(
  accountId: json['accountId'] as String,
  balance: json['balance'] as String? ?? '0',
);

Map<String, dynamic> _$$AccountBalanceOutImplToJson(
  _$AccountBalanceOutImpl instance,
) => <String, dynamic>{
  'accountId': instance.accountId,
  'balance': instance.balance,
};

_$MoveTransactionsRequestImpl _$$MoveTransactionsRequestImplFromJson(
  Map<String, dynamic> json,
) => _$MoveTransactionsRequestImpl(
  targetAccountId: json['targetAccountId'] as String,
);

Map<String, dynamic> _$$MoveTransactionsRequestImplToJson(
  _$MoveTransactionsRequestImpl instance,
) => <String, dynamic>{'targetAccountId': instance.targetAccountId};

_$ReconciliationRowImpl _$$ReconciliationRowImplFromJson(
  Map<String, dynamic> json,
) => _$ReconciliationRowImpl(
  id: json['id'] as String,
  transactionTime: json['transactionTime'] as String? ?? '0',
  amount: json['amount'] as String? ?? '0',
  runningBalance: json['runningBalance'] as String? ?? '0',
  comment: json['comment'] as String? ?? '',
);

Map<String, dynamic> _$$ReconciliationRowImplToJson(
  _$ReconciliationRowImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'transactionTime': instance.transactionTime,
  'amount': instance.amount,
  'runningBalance': instance.runningBalance,
  'comment': instance.comment,
};

_$ReconciliationStatementImpl _$$ReconciliationStatementImplFromJson(
  Map<String, dynamic> json,
) => _$ReconciliationStatementImpl(
  accountId: json['accountId'] as String,
  rows:
      (json['rows'] as List<dynamic>?)
          ?.map((e) => ReconciliationRow.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ReconciliationRow>[],
);

Map<String, dynamic> _$$ReconciliationStatementImplToJson(
  _$ReconciliationStatementImpl instance,
) => <String, dynamic>{'accountId': instance.accountId, 'rows': instance.rows};

_$CategoryCreateImpl _$$CategoryCreateImplFromJson(Map<String, dynamic> json) =>
    _$CategoryCreateImpl(
      name: json['name'] as String,
      parentId: json['parent_id'] as String?,
      color: json['color'] as String? ?? '#F44336',
      icon: json['icon'] as String? ?? 'category_outlined',
    );

Map<String, dynamic> _$$CategoryCreateImplToJson(
  _$CategoryCreateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'parent_id': instance.parentId,
  'color': instance.color,
  'icon': instance.icon,
};

_$CategoryUpdateImpl _$$CategoryUpdateImplFromJson(Map<String, dynamic> json) =>
    _$CategoryUpdateImpl(
      name: json['name'] as String?,
      parentId: json['parent_id'] as String?,
      color: json['color'] as String?,
      icon: json['icon'] as String?,
    );

Map<String, dynamic> _$$CategoryUpdateImplToJson(
  _$CategoryUpdateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'parent_id': instance.parentId,
  'color': instance.color,
  'icon': instance.icon,
};

_$CategoryOutImpl _$$CategoryOutImplFromJson(Map<String, dynamic> json) =>
    _$CategoryOutImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      parentId: json['parent_id'] as String?,
      color: json['color'] as String? ?? '#F44336',
      icon: json['icon'] as String? ?? 'category_outlined',
      transactionCount: (json['transaction_count'] as num?)?.toInt() ?? 0,
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
    );

Map<String, dynamic> _$$CategoryOutImplToJson(_$CategoryOutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'parent_id': instance.parentId,
      'color': instance.color,
      'icon': instance.icon,
      'transaction_count': instance.transactionCount,
      'createdAt': _nullableDateTimeToJson(instance.createdAt),
      'updatedAt': _nullableDateTimeToJson(instance.updatedAt),
    };

_$TransactionOutImpl _$$TransactionOutImplFromJson(Map<String, dynamic> json) =>
    _$TransactionOutImpl(
      id: json['id'] as String,
      accountId: json['accountId'] as String,
      amount: json['amount'] as String,
      type: $enumDecode(_$TransactionTypeEnumMap, json['type']),
      categoryId: json['categoryId'] as String?,
      payee: json['payee'] as String? ?? '',
      comment: json['comment'] as String? ?? '',
      sourceAccountId: json['sourceAccountId'] as String?,
      destinationAccountId: json['destinationAccountId'] as String?,
      destinationAmount: json['destinationAmount'] as String?,
      rate: json['rate'] as String?,
      date: _nullableDateTimeFromJson(json['date']),
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
    );

Map<String, dynamic> _$$TransactionOutImplToJson(
  _$TransactionOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'accountId': instance.accountId,
  'amount': instance.amount,
  'type': _$TransactionTypeEnumMap[instance.type]!,
  'categoryId': instance.categoryId,
  'payee': instance.payee,
  'comment': instance.comment,
  'sourceAccountId': instance.sourceAccountId,
  'destinationAccountId': instance.destinationAccountId,
  'destinationAmount': instance.destinationAmount,
  'rate': instance.rate,
  'date': _nullableDateTimeToJson(instance.date),
  'createdAt': _nullableDateTimeToJson(instance.createdAt),
};

const _$TransactionTypeEnumMap = {
  TransactionType.income: 'income',
  TransactionType.expense: 'expense',
  TransactionType.transfer: 'transfer',
};

_$TransactionCreateImpl _$$TransactionCreateImplFromJson(
  Map<String, dynamic> json,
) => _$TransactionCreateImpl(
  accountId: json['accountId'] as String,
  amount: json['amount'] as String,
  type: $enumDecode(_$TransactionTypeEnumMap, json['type']),
  categoryId: json['categoryId'] as String?,
  payee: json['payee'] as String? ?? '',
  comment: json['comment'] as String? ?? '',
  sourceAccountId: json['sourceAccountId'] as String?,
  destinationAccountId: json['destinationAccountId'] as String?,
  destinationAmount: json['destinationAmount'] as String?,
  rate: json['rate'] as String?,
  date: json['date'] == null ? null : DateTime.parse(json['date'] as String),
);

Map<String, dynamic> _$$TransactionCreateImplToJson(
  _$TransactionCreateImpl instance,
) => <String, dynamic>{
  'accountId': instance.accountId,
  'amount': instance.amount,
  'type': _$TransactionTypeEnumMap[instance.type]!,
  'categoryId': instance.categoryId,
  'payee': instance.payee,
  'comment': instance.comment,
  'sourceAccountId': instance.sourceAccountId,
  'destinationAccountId': instance.destinationAccountId,
  'destinationAmount': instance.destinationAmount,
  'rate': instance.rate,
  'date': instance.date?.toIso8601String(),
};

_$TransactionUpdateImpl _$$TransactionUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$TransactionUpdateImpl(
  amount: json['amount'] as String?,
  type: $enumDecodeNullable(_$TransactionTypeEnumMap, json['type']),
  categoryId: json['categoryId'] as String?,
  payee: json['payee'] as String?,
  comment: json['comment'] as String?,
  date: json['date'] == null ? null : DateTime.parse(json['date'] as String),
);

Map<String, dynamic> _$$TransactionUpdateImplToJson(
  _$TransactionUpdateImpl instance,
) => <String, dynamic>{
  'amount': instance.amount,
  'type': _$TransactionTypeEnumMap[instance.type],
  'categoryId': instance.categoryId,
  'payee': instance.payee,
  'comment': instance.comment,
  'date': instance.date?.toIso8601String(),
};

_$BudgetCreateImpl _$$BudgetCreateImplFromJson(Map<String, dynamic> json) =>
    _$BudgetCreateImpl(
      categoryId: json['category_id'] as String,
      period: $enumDecode(_$BudgetPeriodEnumMap, json['period']),
      limit: (json['limit'] as num).toDouble(),
      alertThreshold: (json['alert_threshold'] as num?)?.toDouble() ?? 0.75,
      startDate: _nullableDateTimeFromJson(json['startDate']),
      endDate: _nullableDateTimeFromJson(json['endDate']),
    );

Map<String, dynamic> _$$BudgetCreateImplToJson(_$BudgetCreateImpl instance) =>
    <String, dynamic>{
      'category_id': instance.categoryId,
      'period': _$BudgetPeriodEnumMap[instance.period]!,
      'limit': instance.limit,
      'alert_threshold': instance.alertThreshold,
      'startDate': _nullableDateTimeToJson(instance.startDate),
      'endDate': _nullableDateTimeToJson(instance.endDate),
    };

const _$BudgetPeriodEnumMap = {
  BudgetPeriod.monthly: 'monthly',
  BudgetPeriod.weekly: 'weekly',
  BudgetPeriod.custom: 'custom',
};

_$BudgetUpdateImpl _$$BudgetUpdateImplFromJson(Map<String, dynamic> json) =>
    _$BudgetUpdateImpl(
      period: $enumDecodeNullable(_$BudgetPeriodEnumMap, json['period']),
      limit: (json['limit'] as num?)?.toDouble(),
      alertThreshold: (json['alert_threshold'] as num?)?.toDouble(),
      startDate: _nullableDateTimeFromJson(json['startDate']),
      endDate: _nullableDateTimeFromJson(json['endDate']),
    );

Map<String, dynamic> _$$BudgetUpdateImplToJson(_$BudgetUpdateImpl instance) =>
    <String, dynamic>{
      'period': _$BudgetPeriodEnumMap[instance.period],
      'limit': instance.limit,
      'alert_threshold': instance.alertThreshold,
      'startDate': _nullableDateTimeToJson(instance.startDate),
      'endDate': _nullableDateTimeToJson(instance.endDate),
    };

_$BudgetOutImpl _$$BudgetOutImplFromJson(Map<String, dynamic> json) =>
    _$BudgetOutImpl(
      id: json['id'] as String,
      categoryId: json['category_id'] as String,
      period: $enumDecode(_$BudgetPeriodEnumMap, json['period']),
      limit: (json['limit'] as num).toDouble(),
      currentAmount: (json['current_amount'] as num?)?.toDouble() ?? 0.0,
      alertThreshold: (json['alert_threshold'] as num?)?.toDouble() ?? 0.75,
      startDate: _nullableDateTimeFromJson(json['startDate']),
      endDate: _nullableDateTimeFromJson(json['endDate']),
    );

Map<String, dynamic> _$$BudgetOutImplToJson(_$BudgetOutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category_id': instance.categoryId,
      'period': _$BudgetPeriodEnumMap[instance.period]!,
      'limit': instance.limit,
      'current_amount': instance.currentAmount,
      'alert_threshold': instance.alertThreshold,
      'startDate': _nullableDateTimeToJson(instance.startDate),
      'endDate': _nullableDateTimeToJson(instance.endDate),
    };
