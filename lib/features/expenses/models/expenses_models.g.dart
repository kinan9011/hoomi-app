// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expenses_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WalletCreateImpl _$$WalletCreateImplFromJson(Map<String, dynamic> json) =>
    _$WalletCreateImpl(
      name: json['name'] as String,
      currency: json['currency'] as String,
      notes: json['notes'] as String? ?? '',
    );

Map<String, dynamic> _$$WalletCreateImplToJson(_$WalletCreateImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'currency': instance.currency,
      'notes': instance.notes,
    };

_$WalletUpdateImpl _$$WalletUpdateImplFromJson(Map<String, dynamic> json) =>
    _$WalletUpdateImpl(
      name: json['name'] as String?,
      currency: json['currency'] as String?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$$WalletUpdateImplToJson(_$WalletUpdateImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'currency': instance.currency,
      'notes': instance.notes,
    };

_$WalletOutImpl _$$WalletOutImplFromJson(Map<String, dynamic> json) =>
    _$WalletOutImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      currency: json['currency'] as String,
      balance: (json['balance'] as num?)?.toDouble() ?? 0.0,
      isArchived: json['is_archived'] as bool? ?? false,
      notes: json['notes'] as String? ?? '',
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
    );

Map<String, dynamic> _$$WalletOutImplToJson(_$WalletOutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'currency': instance.currency,
      'balance': instance.balance,
      'is_archived': instance.isArchived,
      'notes': instance.notes,
      'createdAt': _nullableDateTimeToJson(instance.createdAt),
      'updatedAt': _nullableDateTimeToJson(instance.updatedAt),
    };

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
      walletId: json['wallet_id'] as String,
      amount: (json['amount'] as num).toDouble(),
      type: $enumDecode(_$TransactionTypeEnumMap, json['type']),
      categoryId: json['category_id'] as String?,
      payee: json['payee'] as String? ?? '',
      notes: json['notes'] as String? ?? '',
      attachmentUrl: json['attachment_url'] as String?,
      destWalletId: json['dest_wallet_id'] as String?,
      destAmount: (json['dest_amount'] as num?)?.toDouble(),
      fxRate: (json['fx_rate'] as num?)?.toDouble(),
      date: _nullableDateTimeFromJson(json['date']),
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
    );

Map<String, dynamic> _$$TransactionOutImplToJson(
  _$TransactionOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'wallet_id': instance.walletId,
  'amount': instance.amount,
  'type': _$TransactionTypeEnumMap[instance.type]!,
  'category_id': instance.categoryId,
  'payee': instance.payee,
  'notes': instance.notes,
  'attachment_url': instance.attachmentUrl,
  'dest_wallet_id': instance.destWalletId,
  'dest_amount': instance.destAmount,
  'fx_rate': instance.fxRate,
  'date': _nullableDateTimeToJson(instance.date),
  'createdAt': _nullableDateTimeToJson(instance.createdAt),
};

const _$TransactionTypeEnumMap = {
  TransactionType.income: 'income',
  TransactionType.expense: 'expense',
  TransactionType.transfer: 'transfer',
  TransactionType.fxTransfer: 'fx_transfer',
};

_$TransactionCreateImpl _$$TransactionCreateImplFromJson(
  Map<String, dynamic> json,
) => _$TransactionCreateImpl(
  walletId: json['wallet_id'] as String,
  amount: (json['amount'] as num).toDouble(),
  type: $enumDecode(_$TransactionTypeEnumMap, json['type']),
  categoryId: json['category_id'] as String?,
  payee: json['payee'] as String? ?? '',
  notes: json['notes'] as String? ?? '',
  date: json['date'] == null ? null : DateTime.parse(json['date'] as String),
);

Map<String, dynamic> _$$TransactionCreateImplToJson(
  _$TransactionCreateImpl instance,
) => <String, dynamic>{
  'wallet_id': instance.walletId,
  'amount': instance.amount,
  'type': _$TransactionTypeEnumMap[instance.type]!,
  'category_id': instance.categoryId,
  'payee': instance.payee,
  'notes': instance.notes,
  'date': instance.date?.toIso8601String(),
};

_$TransactionUpdateImpl _$$TransactionUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$TransactionUpdateImpl(
  amount: (json['amount'] as num?)?.toDouble(),
  type: $enumDecodeNullable(_$TransactionTypeEnumMap, json['type']),
  categoryId: json['category_id'] as String?,
  payee: json['payee'] as String?,
  notes: json['notes'] as String?,
  attachmentUrl: json['attachment_url'] as String?,
  date: json['date'] == null ? null : DateTime.parse(json['date'] as String),
);

Map<String, dynamic> _$$TransactionUpdateImplToJson(
  _$TransactionUpdateImpl instance,
) => <String, dynamic>{
  'amount': instance.amount,
  'type': _$TransactionTypeEnumMap[instance.type],
  'category_id': instance.categoryId,
  'payee': instance.payee,
  'notes': instance.notes,
  'attachment_url': instance.attachmentUrl,
  'date': instance.date?.toIso8601String(),
};

_$FxTransferCreateImpl _$$FxTransferCreateImplFromJson(
  Map<String, dynamic> json,
) => _$FxTransferCreateImpl(
  sourceWalletId: json['source_wallet_id'] as String,
  destWalletId: json['dest_wallet_id'] as String,
  sourceAmount: (json['source_amount'] as num).toDouble(),
  destAmount: (json['dest_amount'] as num).toDouble(),
  fxRate: (json['fx_rate'] as num).toDouble(),
  notes: json['notes'] as String? ?? '',
  date: json['date'] == null ? null : DateTime.parse(json['date'] as String),
);

Map<String, dynamic> _$$FxTransferCreateImplToJson(
  _$FxTransferCreateImpl instance,
) => <String, dynamic>{
  'source_wallet_id': instance.sourceWalletId,
  'dest_wallet_id': instance.destWalletId,
  'source_amount': instance.sourceAmount,
  'dest_amount': instance.destAmount,
  'fx_rate': instance.fxRate,
  'notes': instance.notes,
  'date': instance.date?.toIso8601String(),
};

_$BudgetCreateImpl _$$BudgetCreateImplFromJson(Map<String, dynamic> json) =>
    _$BudgetCreateImpl(
      categoryId: json['category_id'] as String,
      period: $enumDecode(_$BudgetPeriodEnumMap, json['period']),
      limit: (json['limit'] as num).toDouble(),
      alertThreshold: (json['alert_threshold'] as num?)?.toDouble() ?? 0.75,
      startDate: _nullableDateTimeFromJson(json['start_date']),
      endDate: _nullableDateTimeFromJson(json['end_date']),
    );

Map<String, dynamic> _$$BudgetCreateImplToJson(_$BudgetCreateImpl instance) =>
    <String, dynamic>{
      'category_id': instance.categoryId,
      'period': _$BudgetPeriodEnumMap[instance.period]!,
      'limit': instance.limit,
      'alert_threshold': instance.alertThreshold,
      'start_date': _nullableDateTimeToJson(instance.startDate),
      'end_date': _nullableDateTimeToJson(instance.endDate),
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
      startDate: _nullableDateTimeFromJson(json['start_date']),
      endDate: _nullableDateTimeFromJson(json['end_date']),
    );

Map<String, dynamic> _$$BudgetUpdateImplToJson(_$BudgetUpdateImpl instance) =>
    <String, dynamic>{
      'period': _$BudgetPeriodEnumMap[instance.period],
      'limit': instance.limit,
      'alert_threshold': instance.alertThreshold,
      'start_date': _nullableDateTimeToJson(instance.startDate),
      'end_date': _nullableDateTimeToJson(instance.endDate),
    };

_$BudgetOutImpl _$$BudgetOutImplFromJson(Map<String, dynamic> json) =>
    _$BudgetOutImpl(
      id: json['id'] as String,
      categoryId: json['category_id'] as String,
      period: $enumDecode(_$BudgetPeriodEnumMap, json['period']),
      limit: (json['limit'] as num).toDouble(),
      currentAmount: (json['current_amount'] as num?)?.toDouble() ?? 0.0,
      alertThreshold: (json['alert_threshold'] as num?)?.toDouble() ?? 0.75,
      startDate: _nullableDateTimeFromJson(json['start_date']),
      endDate: _nullableDateTimeFromJson(json['end_date']),
    );

Map<String, dynamic> _$$BudgetOutImplToJson(_$BudgetOutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category_id': instance.categoryId,
      'period': _$BudgetPeriodEnumMap[instance.period]!,
      'limit': instance.limit,
      'current_amount': instance.currentAmount,
      'alert_threshold': instance.alertThreshold,
      'start_date': _nullableDateTimeToJson(instance.startDate),
      'end_date': _nullableDateTimeToJson(instance.endDate),
    };

_$RecurringRuleCreateImpl _$$RecurringRuleCreateImplFromJson(
  Map<String, dynamic> json,
) => _$RecurringRuleCreateImpl(
  walletId: json['wallet_id'] as String,
  amount: (json['amount'] as num).toDouble(),
  type: $enumDecode(_$TransactionTypeEnumMap, json['type']),
  categoryId: json['category_id'] as String?,
  schedule: $enumDecode(_$RecurringScheduleEnumMap, json['schedule']),
  payee: json['payee'] as String? ?? '',
  notes: json['notes'] as String? ?? '',
);

Map<String, dynamic> _$$RecurringRuleCreateImplToJson(
  _$RecurringRuleCreateImpl instance,
) => <String, dynamic>{
  'wallet_id': instance.walletId,
  'amount': instance.amount,
  'type': _$TransactionTypeEnumMap[instance.type]!,
  'category_id': instance.categoryId,
  'schedule': _$RecurringScheduleEnumMap[instance.schedule]!,
  'payee': instance.payee,
  'notes': instance.notes,
};

const _$RecurringScheduleEnumMap = {
  RecurringSchedule.daily: 'daily',
  RecurringSchedule.weekly: 'weekly',
  RecurringSchedule.monthly: 'monthly',
  RecurringSchedule.yearly: 'yearly',
};

_$RecurringRuleUpdateImpl _$$RecurringRuleUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$RecurringRuleUpdateImpl(
  amount: (json['amount'] as num?)?.toDouble(),
  type: $enumDecodeNullable(_$TransactionTypeEnumMap, json['type']),
  categoryId: json['category_id'] as String?,
  schedule: $enumDecodeNullable(_$RecurringScheduleEnumMap, json['schedule']),
  payee: json['payee'] as String?,
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$$RecurringRuleUpdateImplToJson(
  _$RecurringRuleUpdateImpl instance,
) => <String, dynamic>{
  'amount': instance.amount,
  'type': _$TransactionTypeEnumMap[instance.type],
  'category_id': instance.categoryId,
  'schedule': _$RecurringScheduleEnumMap[instance.schedule],
  'payee': instance.payee,
  'notes': instance.notes,
};

_$RecurringRuleOutImpl _$$RecurringRuleOutImplFromJson(
  Map<String, dynamic> json,
) => _$RecurringRuleOutImpl(
  id: json['id'] as String,
  walletId: json['wallet_id'] as String,
  amount: (json['amount'] as num).toDouble(),
  type: $enumDecode(_$TransactionTypeEnumMap, json['type']),
  categoryId: json['category_id'] as String?,
  schedule: $enumDecode(_$RecurringScheduleEnumMap, json['schedule']),
  payee: json['payee'] as String? ?? '',
  notes: json['notes'] as String? ?? '',
  nextRunDate: _nullableDateTimeFromJson(json['next_run_date']),
  isPaused: json['is_paused'] as bool? ?? false,
);

Map<String, dynamic> _$$RecurringRuleOutImplToJson(
  _$RecurringRuleOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'wallet_id': instance.walletId,
  'amount': instance.amount,
  'type': _$TransactionTypeEnumMap[instance.type]!,
  'category_id': instance.categoryId,
  'schedule': _$RecurringScheduleEnumMap[instance.schedule]!,
  'payee': instance.payee,
  'notes': instance.notes,
  'next_run_date': _nullableDateTimeToJson(instance.nextRunDate),
  'is_paused': instance.isPaused,
};

_$DebtCreateImpl _$$DebtCreateImplFromJson(Map<String, dynamic> json) =>
    _$DebtCreateImpl(
      counterparty: json['counterparty'] as String,
      amount: (json['amount'] as num).toDouble(),
      currency: json['currency'] as String,
      direction: $enumDecode(_$DebtDirectionEnumMap, json['direction']),
      dueDate: _nullableDateTimeFromJson(json['due_date']),
      notes: json['notes'] as String? ?? '',
    );

Map<String, dynamic> _$$DebtCreateImplToJson(_$DebtCreateImpl instance) =>
    <String, dynamic>{
      'counterparty': instance.counterparty,
      'amount': instance.amount,
      'currency': instance.currency,
      'direction': _$DebtDirectionEnumMap[instance.direction]!,
      'due_date': _nullableDateTimeToJson(instance.dueDate),
      'notes': instance.notes,
    };

const _$DebtDirectionEnumMap = {
  DebtDirection.iOwe: 'i_owe',
  DebtDirection.owedToMe: 'owed_to_me',
};

_$DebtUpdateImpl _$$DebtUpdateImplFromJson(Map<String, dynamic> json) =>
    _$DebtUpdateImpl(
      counterparty: json['counterparty'] as String?,
      amount: (json['amount'] as num?)?.toDouble(),
      currency: json['currency'] as String?,
      direction: $enumDecodeNullable(_$DebtDirectionEnumMap, json['direction']),
      dueDate: _nullableDateTimeFromJson(json['due_date']),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$$DebtUpdateImplToJson(_$DebtUpdateImpl instance) =>
    <String, dynamic>{
      'counterparty': instance.counterparty,
      'amount': instance.amount,
      'currency': instance.currency,
      'direction': _$DebtDirectionEnumMap[instance.direction],
      'due_date': _nullableDateTimeToJson(instance.dueDate),
      'notes': instance.notes,
    };

_$DebtOutImpl _$$DebtOutImplFromJson(Map<String, dynamic> json) =>
    _$DebtOutImpl(
      id: json['id'] as String,
      counterparty: json['counterparty'] as String,
      amount: (json['amount'] as num).toDouble(),
      currency: json['currency'] as String,
      direction: $enumDecode(_$DebtDirectionEnumMap, json['direction']),
      isPaid: json['is_paid'] as bool? ?? false,
      dueDate: _nullableDateTimeFromJson(json['due_date']),
      settledAt: _nullableDateTimeFromJson(json['settled_at']),
      notes: json['notes'] as String? ?? '',
    );

Map<String, dynamic> _$$DebtOutImplToJson(_$DebtOutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'counterparty': instance.counterparty,
      'amount': instance.amount,
      'currency': instance.currency,
      'direction': _$DebtDirectionEnumMap[instance.direction]!,
      'is_paid': instance.isPaid,
      'due_date': _nullableDateTimeToJson(instance.dueDate),
      'settled_at': _nullableDateTimeToJson(instance.settledAt),
      'notes': instance.notes,
    };

_$FinanceEventCreateImpl _$$FinanceEventCreateImplFromJson(
  Map<String, dynamic> json,
) => _$FinanceEventCreateImpl(
  name: json['name'] as String,
  description: json['description'] as String? ?? '',
  startDate: _nullableDateTimeFromJson(json['start_date']),
  endDate: _nullableDateTimeFromJson(json['end_date']),
);

Map<String, dynamic> _$$FinanceEventCreateImplToJson(
  _$FinanceEventCreateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
  'start_date': _nullableDateTimeToJson(instance.startDate),
  'end_date': _nullableDateTimeToJson(instance.endDate),
};

_$FinanceEventUpdateImpl _$$FinanceEventUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$FinanceEventUpdateImpl(
  name: json['name'] as String?,
  description: json['description'] as String?,
  startDate: _nullableDateTimeFromJson(json['start_date']),
  endDate: _nullableDateTimeFromJson(json['end_date']),
);

Map<String, dynamic> _$$FinanceEventUpdateImplToJson(
  _$FinanceEventUpdateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
  'start_date': _nullableDateTimeToJson(instance.startDate),
  'end_date': _nullableDateTimeToJson(instance.endDate),
};

_$FinanceEventOutImpl _$$FinanceEventOutImplFromJson(
  Map<String, dynamic> json,
) => _$FinanceEventOutImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String? ?? '',
  startDate: _nullableDateTimeFromJson(json['start_date']),
  endDate: _nullableDateTimeFromJson(json['end_date']),
  totalSpend: (json['total_spend'] as num?)?.toDouble() ?? 0.0,
);

Map<String, dynamic> _$$FinanceEventOutImplToJson(
  _$FinanceEventOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'start_date': _nullableDateTimeToJson(instance.startDate),
  'end_date': _nullableDateTimeToJson(instance.endDate),
  'total_spend': instance.totalSpend,
};
