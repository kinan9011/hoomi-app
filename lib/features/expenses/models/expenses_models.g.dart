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
      parentAccountId: json['parentAccountId'] as String?,
      currency: json['currency'] as String?,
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
      'parentAccountId': instance.parentAccountId,
      'currency': instance.currency,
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
      'createdAt': apiDateTimeOrNull(instance.createdAt),
      'updatedAt': apiDateTimeOrNull(instance.updatedAt),
    };

_$AccountBalanceOutImpl _$$AccountBalanceOutImplFromJson(
  Map<String, dynamic> json,
) => _$AccountBalanceOutImpl(
  accountId: json['accountId'] as String? ?? '',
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
      parentId: json['parentCategoryId'] as String?,
      color: json['color'] as String? ?? '#F44336',
      icon: json['icon'] as String? ?? 'category_outlined',
      categoryType: json['categoryType'] as String?,
    );

Map<String, dynamic> _$$CategoryCreateImplToJson(
  _$CategoryCreateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'parentCategoryId': instance.parentId,
  'color': instance.color,
  'icon': instance.icon,
  'categoryType': instance.categoryType,
};

_$CategoryUpdateImpl _$$CategoryUpdateImplFromJson(Map<String, dynamic> json) =>
    _$CategoryUpdateImpl(
      name: json['name'] as String?,
      parentId: json['parentCategoryId'] as String?,
      color: json['color'] as String?,
      icon: json['icon'] as String?,
      categoryType: json['categoryType'] as String?,
    );

Map<String, dynamic> _$$CategoryUpdateImplToJson(
  _$CategoryUpdateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'parentCategoryId': instance.parentId,
  'color': instance.color,
  'icon': instance.icon,
  'categoryType': instance.categoryType,
};

_$CategoryOutImpl _$$CategoryOutImplFromJson(Map<String, dynamic> json) =>
    _$CategoryOutImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      parentId: json['parentCategoryId'] as String?,
      color: json['color'] as String? ?? '#F44336',
      icon: json['icon'] as String? ?? 'category_outlined',
      transactionCount: (json['transactionCount'] as num?)?.toInt() ?? 0,
      categoryType: json['categoryType'] as String?,
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
    );

Map<String, dynamic> _$$CategoryOutImplToJson(_$CategoryOutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'parentCategoryId': instance.parentId,
      'color': instance.color,
      'icon': instance.icon,
      'transactionCount': instance.transactionCount,
      'categoryType': instance.categoryType,
      'createdAt': apiDateTimeOrNull(instance.createdAt),
      'updatedAt': apiDateTimeOrNull(instance.updatedAt),
    };

_$TagOutImpl _$$TagOutImplFromJson(Map<String, dynamic> json) => _$TagOutImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  color: json['color'] as String? ?? '#9E9E9E',
  displayOrder: (json['displayOrder'] as num?)?.toInt() ?? 0,
  hidden: json['hidden'] as bool? ?? false,
  deleted: json['deleted'] as bool? ?? false,
  tagGroupId: json['tagGroupId'] as String?,
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
);

Map<String, dynamic> _$$TagOutImplToJson(_$TagOutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'color': instance.color,
      'displayOrder': instance.displayOrder,
      'hidden': instance.hidden,
      'deleted': instance.deleted,
      'tagGroupId': instance.tagGroupId,
      'createdAt': apiDateTimeOrNull(instance.createdAt),
      'updatedAt': apiDateTimeOrNull(instance.updatedAt),
    };

_$AssignTagsRequestImpl _$$AssignTagsRequestImplFromJson(
  Map<String, dynamic> json,
) => _$AssignTagsRequestImpl(
  tagIds:
      (json['tagIds'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
);

Map<String, dynamic> _$$AssignTagsRequestImplToJson(
  _$AssignTagsRequestImpl instance,
) => <String, dynamic>{'tagIds': instance.tagIds};

_$TagGroupCreateImpl _$$TagGroupCreateImplFromJson(Map<String, dynamic> json) =>
    _$TagGroupCreateImpl(
      name: json['name'] as String,
      displayOrder: (json['displayOrder'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$TagGroupCreateImplToJson(
  _$TagGroupCreateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'displayOrder': instance.displayOrder,
};

_$TagGroupUpdateImpl _$$TagGroupUpdateImplFromJson(Map<String, dynamic> json) =>
    _$TagGroupUpdateImpl(
      name: json['name'] as String?,
      displayOrder: (json['displayOrder'] as num?)?.toInt(),
      hidden: json['hidden'] as bool?,
    );

Map<String, dynamic> _$$TagGroupUpdateImplToJson(
  _$TagGroupUpdateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'displayOrder': instance.displayOrder,
  'hidden': instance.hidden,
};

_$TagGroupOutImpl _$$TagGroupOutImplFromJson(Map<String, dynamic> json) =>
    _$TagGroupOutImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      displayOrder: (json['displayOrder'] as num?)?.toInt() ?? 0,
      hidden: json['hidden'] as bool? ?? false,
      deleted: json['deleted'] as bool? ?? false,
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
    );

Map<String, dynamic> _$$TagGroupOutImplToJson(_$TagGroupOutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'displayOrder': instance.displayOrder,
      'hidden': instance.hidden,
      'deleted': instance.deleted,
      'createdAt': apiDateTimeOrNull(instance.createdAt),
      'updatedAt': apiDateTimeOrNull(instance.updatedAt),
    };

_$TagCreateImpl _$$TagCreateImplFromJson(Map<String, dynamic> json) =>
    _$TagCreateImpl(
      name: json['name'] as String,
      color: json['color'] as String? ?? '#9E9E9E',
      displayOrder: (json['displayOrder'] as num?)?.toInt() ?? 0,
      tagGroupId: json['tagGroupId'] as String?,
    );

Map<String, dynamic> _$$TagCreateImplToJson(_$TagCreateImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'color': instance.color,
      'displayOrder': instance.displayOrder,
      'tagGroupId': instance.tagGroupId,
    };

_$TagUpdateImpl _$$TagUpdateImplFromJson(Map<String, dynamic> json) =>
    _$TagUpdateImpl(
      name: json['name'] as String?,
      color: json['color'] as String?,
      displayOrder: (json['displayOrder'] as num?)?.toInt(),
      hidden: json['hidden'] as bool?,
      tagGroupId: json['tagGroupId'] as String?,
    );

Map<String, dynamic> _$$TagUpdateImplToJson(_$TagUpdateImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'color': instance.color,
      'displayOrder': instance.displayOrder,
      'hidden': instance.hidden,
      'tagGroupId': instance.tagGroupId,
    };

_$ReorderItemImpl _$$ReorderItemImplFromJson(Map<String, dynamic> json) =>
    _$ReorderItemImpl(
      id: json['id'] as String,
      displayOrder: (json['displayOrder'] as num).toInt(),
    );

Map<String, dynamic> _$$ReorderItemImplToJson(_$ReorderItemImpl instance) =>
    <String, dynamic>{'id': instance.id, 'displayOrder': instance.displayOrder};

_$ReorderRequestImpl _$$ReorderRequestImplFromJson(Map<String, dynamic> json) =>
    _$ReorderRequestImpl(
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => ReorderItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ReorderItem>[],
    );

Map<String, dynamic> _$$ReorderRequestImplToJson(
  _$ReorderRequestImpl instance,
) => <String, dynamic>{'items': instance.items};

_$TemplateCreateImpl _$$TemplateCreateImplFromJson(
  Map<String, dynamic> json,
) => _$TemplateCreateImpl(
  name: json['name'] as String,
  templateType: json['templateType'] as String? ?? 'scheduled',
  transactionType:
      $enumDecodeNullable(_$TransactionTypeEnumMap, json['transactionType']) ??
      TransactionType.expense,
  accountId: json['accountId'] as String?,
  categoryId: json['categoryId'] as String?,
  amount: json['amount'] as String? ?? '0',
  relatedAccountId: json['relatedAccountId'] as String?,
  relatedAccountAmount: json['relatedAccountAmount'] as String? ?? '0',
  comment: json['comment'] as String? ?? '',
  scheduleType: $enumDecode(_$ScheduleTypeEnumMap, json['scheduleType']),
  scheduleInterval: (json['scheduleInterval'] as num).toInt(),
  scheduleNextTime: json['scheduleNextTime'] as String,
  autoExecute: json['autoExecute'] as bool? ?? false,
  isActive: json['isActive'] as bool? ?? true,
  scheduleDaysOfWeek: json['scheduleDaysOfWeek'] as String? ?? '',
  scheduleDayOfMonth: (json['scheduleDayOfMonth'] as num?)?.toInt(),
  scheduleMonthAnchor: (json['scheduleMonthAnchor'] as num?)?.toInt(),
  scheduleDayAnchor: (json['scheduleDayAnchor'] as num?)?.toInt(),
  scheduleTimezone: json['scheduleTimezone'] as String? ?? '',
  scheduleStartDate: (json['scheduleStartDate'] as num?)?.toInt() ?? 0,
  scheduleEndDate: (json['scheduleEndDate'] as num?)?.toInt() ?? 0,
  scheduleOccurrenceCount: (json['scheduleOccurrenceCount'] as num?)?.toInt(),
);

Map<String, dynamic> _$$TemplateCreateImplToJson(
  _$TemplateCreateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'templateType': instance.templateType,
  'transactionType': _$TransactionTypeEnumMap[instance.transactionType]!,
  'accountId': instance.accountId,
  'categoryId': instance.categoryId,
  'amount': instance.amount,
  'relatedAccountId': instance.relatedAccountId,
  'relatedAccountAmount': instance.relatedAccountAmount,
  'comment': instance.comment,
  'scheduleType': _$ScheduleTypeEnumMap[instance.scheduleType]!,
  'scheduleInterval': instance.scheduleInterval,
  'scheduleNextTime': instance.scheduleNextTime,
  'autoExecute': instance.autoExecute,
  'isActive': instance.isActive,
  'scheduleDaysOfWeek': instance.scheduleDaysOfWeek,
  'scheduleDayOfMonth': instance.scheduleDayOfMonth,
  'scheduleMonthAnchor': instance.scheduleMonthAnchor,
  'scheduleDayAnchor': instance.scheduleDayAnchor,
  'scheduleTimezone': instance.scheduleTimezone,
  'scheduleStartDate': instance.scheduleStartDate,
  'scheduleEndDate': instance.scheduleEndDate,
  'scheduleOccurrenceCount': instance.scheduleOccurrenceCount,
};

const _$TransactionTypeEnumMap = {
  TransactionType.income: 'income',
  TransactionType.expense: 'expense',
  TransactionType.transfer: 'transfer',
  TransactionType.modifyBalance: 'modify_balance',
};

const _$ScheduleTypeEnumMap = {
  ScheduleType.daily: 'daily',
  ScheduleType.weekly: 'weekly',
  ScheduleType.monthly: 'monthly',
  ScheduleType.yearly: 'yearly',
  ScheduleType.everyNdays: 'every-n-days',
};

_$TemplateUpdateImpl _$$TemplateUpdateImplFromJson(Map<String, dynamic> json) =>
    _$TemplateUpdateImpl(
      name: json['name'] as String?,
      transactionType: $enumDecodeNullable(
        _$TransactionTypeEnumMap,
        json['transactionType'],
      ),
      accountId: json['accountId'] as String?,
      categoryId: json['categoryId'] as String?,
      amount: json['amount'] as String?,
      relatedAccountId: json['relatedAccountId'] as String?,
      relatedAccountAmount: json['relatedAccountAmount'] as String?,
      comment: json['comment'] as String?,
      scheduleType: $enumDecodeNullable(
        _$ScheduleTypeEnumMap,
        json['scheduleType'],
      ),
      scheduleInterval: (json['scheduleInterval'] as num?)?.toInt(),
      scheduleNextTime: json['scheduleNextTime'] as String?,
      autoExecute: json['autoExecute'] as bool?,
      isActive: json['isActive'] as bool?,
      scheduleDaysOfWeek: json['scheduleDaysOfWeek'] as String?,
      scheduleDayOfMonth: (json['scheduleDayOfMonth'] as num?)?.toInt(),
      scheduleMonthAnchor: (json['scheduleMonthAnchor'] as num?)?.toInt(),
      scheduleDayAnchor: (json['scheduleDayAnchor'] as num?)?.toInt(),
      scheduleTimezone: json['scheduleTimezone'] as String?,
      scheduleStartDate: (json['scheduleStartDate'] as num?)?.toInt(),
      scheduleEndDate: (json['scheduleEndDate'] as num?)?.toInt(),
      scheduleOccurrenceCount: (json['scheduleOccurrenceCount'] as num?)
          ?.toInt(),
    );

Map<String, dynamic> _$$TemplateUpdateImplToJson(
  _$TemplateUpdateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'transactionType': _$TransactionTypeEnumMap[instance.transactionType],
  'accountId': instance.accountId,
  'categoryId': instance.categoryId,
  'amount': instance.amount,
  'relatedAccountId': instance.relatedAccountId,
  'relatedAccountAmount': instance.relatedAccountAmount,
  'comment': instance.comment,
  'scheduleType': _$ScheduleTypeEnumMap[instance.scheduleType],
  'scheduleInterval': instance.scheduleInterval,
  'scheduleNextTime': instance.scheduleNextTime,
  'autoExecute': instance.autoExecute,
  'isActive': instance.isActive,
  'scheduleDaysOfWeek': instance.scheduleDaysOfWeek,
  'scheduleDayOfMonth': instance.scheduleDayOfMonth,
  'scheduleMonthAnchor': instance.scheduleMonthAnchor,
  'scheduleDayAnchor': instance.scheduleDayAnchor,
  'scheduleTimezone': instance.scheduleTimezone,
  'scheduleStartDate': instance.scheduleStartDate,
  'scheduleEndDate': instance.scheduleEndDate,
  'scheduleOccurrenceCount': instance.scheduleOccurrenceCount,
};

_$TemplateOutImpl _$$TemplateOutImplFromJson(
  Map<String, dynamic> json,
) => _$TemplateOutImpl(
  id: json['id'] as String,
  groupId: json['groupId'] as String,
  templateType: json['templateType'] as String? ?? '',
  name: json['name'] as String,
  transactionType:
      $enumDecodeNullable(_$TransactionTypeEnumMap, json['transactionType']) ??
      TransactionType.expense,
  accountId: json['accountId'] as String?,
  categoryId: json['categoryId'] as String?,
  amount: json['amount'] as String? ?? '0',
  relatedAccountId: json['relatedAccountId'] as String?,
  relatedAccountAmount: json['relatedAccountAmount'] as String? ?? '0',
  comment: json['comment'] as String? ?? '',
  scheduleType: $enumDecode(_$ScheduleTypeEnumMap, json['scheduleType']),
  scheduleInterval: (json['scheduleInterval'] as num).toInt(),
  scheduleNextTime: json['scheduleNextTime'] as String,
  lastPostedAt: json['lastPostedAt'] as String? ?? '',
  autoExecute: json['autoExecute'] as bool? ?? false,
  isActive: json['isActive'] as bool? ?? true,
  scheduleDaysOfWeek: json['scheduleDaysOfWeek'] as String? ?? '',
  scheduleDayOfMonth: (json['scheduleDayOfMonth'] as num?)?.toInt() ?? 0,
  scheduleMonthAnchor: (json['scheduleMonthAnchor'] as num?)?.toInt() ?? 0,
  scheduleDayAnchor: (json['scheduleDayAnchor'] as num?)?.toInt() ?? 0,
  scheduleTimezone: json['scheduleTimezone'] as String? ?? '',
  scheduleStartDate: (json['scheduleStartDate'] as num?)?.toInt() ?? 0,
  scheduleEndDate: (json['scheduleEndDate'] as num?)?.toInt() ?? 0,
  scheduleOccurrenceCount:
      (json['scheduleOccurrenceCount'] as num?)?.toInt() ?? 0,
  tagIds:
      (json['tagIds'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
);

Map<String, dynamic> _$$TemplateOutImplToJson(_$TemplateOutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'groupId': instance.groupId,
      'templateType': instance.templateType,
      'name': instance.name,
      'transactionType': _$TransactionTypeEnumMap[instance.transactionType]!,
      'accountId': instance.accountId,
      'categoryId': instance.categoryId,
      'amount': instance.amount,
      'relatedAccountId': instance.relatedAccountId,
      'relatedAccountAmount': instance.relatedAccountAmount,
      'comment': instance.comment,
      'scheduleType': _$ScheduleTypeEnumMap[instance.scheduleType]!,
      'scheduleInterval': instance.scheduleInterval,
      'scheduleNextTime': instance.scheduleNextTime,
      'lastPostedAt': instance.lastPostedAt,
      'autoExecute': instance.autoExecute,
      'isActive': instance.isActive,
      'scheduleDaysOfWeek': instance.scheduleDaysOfWeek,
      'scheduleDayOfMonth': instance.scheduleDayOfMonth,
      'scheduleMonthAnchor': instance.scheduleMonthAnchor,
      'scheduleDayAnchor': instance.scheduleDayAnchor,
      'scheduleTimezone': instance.scheduleTimezone,
      'scheduleStartDate': instance.scheduleStartDate,
      'scheduleEndDate': instance.scheduleEndDate,
      'scheduleOccurrenceCount': instance.scheduleOccurrenceCount,
      'tagIds': instance.tagIds,
      'createdAt': apiDateTimeOrNull(instance.createdAt),
      'updatedAt': apiDateTimeOrNull(instance.updatedAt),
    };

_$TransactionSplitLineImpl _$$TransactionSplitLineImplFromJson(
  Map<String, dynamic> json,
) => _$TransactionSplitLineImpl(
  categoryId: json['categoryId'] as String?,
  amount: json['amount'] as String? ?? '0',
);

Map<String, dynamic> _$$TransactionSplitLineImplToJson(
  _$TransactionSplitLineImpl instance,
) => <String, dynamic>{
  'categoryId': instance.categoryId,
  'amount': instance.amount,
};

_$TransactionCreateImpl _$$TransactionCreateImplFromJson(
  Map<String, dynamic> json,
) => _$TransactionCreateImpl(
  type: $enumDecode(_$TransactionTypeEnumMap, json['type']),
  accountId: json['accountId'] as String,
  destAccountId: json['destAccountId'] as String?,
  categoryId: json['categoryId'] as String?,
  amount: json['amount'] as String,
  destAmount: json['destAmount'] as String? ?? '0',
  transactionTime: json['transactionTime'] as String? ?? '0',
  timezoneUtcOffset: (json['timezoneUtcOffset'] as num?)?.toInt() ?? 0,
  comment: json['comment'] as String? ?? '',
  hideAmount: json['hideAmount'] as bool? ?? false,
  scheduledCreated: json['scheduledCreated'] as bool? ?? false,
  geoLongitude: (json['geoLongitude'] as num?)?.toDouble(),
  geoLatitude: (json['geoLatitude'] as num?)?.toDouble(),
  locationName: json['locationName'] as String?,
  merchant: json['merchant'] as String? ?? '',
  status: $enumDecodeNullable(_$TransactionStatusEnumMap, json['status']),
  referenceId: json['referenceId'] as String?,
  batchId: json['batchId'] as String?,
);

Map<String, dynamic> _$$TransactionCreateImplToJson(
  _$TransactionCreateImpl instance,
) => <String, dynamic>{
  'type': _$TransactionTypeEnumMap[instance.type]!,
  'accountId': instance.accountId,
  'destAccountId': instance.destAccountId,
  'categoryId': instance.categoryId,
  'amount': instance.amount,
  'destAmount': instance.destAmount,
  'transactionTime': instance.transactionTime,
  'timezoneUtcOffset': instance.timezoneUtcOffset,
  'comment': instance.comment,
  'hideAmount': instance.hideAmount,
  'scheduledCreated': instance.scheduledCreated,
  'geoLongitude': instance.geoLongitude,
  'geoLatitude': instance.geoLatitude,
  'locationName': instance.locationName,
  'merchant': instance.merchant,
  'status': _$TransactionStatusEnumMap[instance.status],
  'referenceId': instance.referenceId,
  'batchId': instance.batchId,
};

const _$TransactionStatusEnumMap = {
  TransactionStatus.cleared: 'cleared',
  TransactionStatus.pending: 'pending',
  TransactionStatus.reconciled: 'reconciled',
};

_$TransactionCreateWithSplitsImpl _$$TransactionCreateWithSplitsImplFromJson(
  Map<String, dynamic> json,
) => _$TransactionCreateWithSplitsImpl(
  type: $enumDecode(_$TransactionTypeEnumMap, json['type']),
  accountId: json['accountId'] as String,
  destAccountId: json['destAccountId'] as String?,
  categoryId: json['categoryId'] as String?,
  amount: json['amount'] as String,
  destAmount: json['destAmount'] as String? ?? '0',
  transactionTime: json['transactionTime'] as String? ?? '0',
  timezoneUtcOffset: (json['timezoneUtcOffset'] as num?)?.toInt() ?? 0,
  comment: json['comment'] as String? ?? '',
  hideAmount: json['hideAmount'] as bool? ?? false,
  scheduledCreated: json['scheduledCreated'] as bool? ?? false,
  geoLongitude: (json['geoLongitude'] as num?)?.toDouble(),
  geoLatitude: (json['geoLatitude'] as num?)?.toDouble(),
  locationName: json['locationName'] as String?,
  merchant: json['merchant'] as String? ?? '',
  status: $enumDecodeNullable(_$TransactionStatusEnumMap, json['status']),
  referenceId: json['referenceId'] as String?,
  batchId: json['batchId'] as String?,
  splits:
      (json['splits'] as List<dynamic>?)
          ?.map((e) => TransactionSplitLine.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <TransactionSplitLine>[],
);

Map<String, dynamic> _$$TransactionCreateWithSplitsImplToJson(
  _$TransactionCreateWithSplitsImpl instance,
) => <String, dynamic>{
  'type': _$TransactionTypeEnumMap[instance.type]!,
  'accountId': instance.accountId,
  'destAccountId': instance.destAccountId,
  'categoryId': instance.categoryId,
  'amount': instance.amount,
  'destAmount': instance.destAmount,
  'transactionTime': instance.transactionTime,
  'timezoneUtcOffset': instance.timezoneUtcOffset,
  'comment': instance.comment,
  'hideAmount': instance.hideAmount,
  'scheduledCreated': instance.scheduledCreated,
  'geoLongitude': instance.geoLongitude,
  'geoLatitude': instance.geoLatitude,
  'locationName': instance.locationName,
  'merchant': instance.merchant,
  'status': _$TransactionStatusEnumMap[instance.status],
  'referenceId': instance.referenceId,
  'batchId': instance.batchId,
  'splits': instance.splits,
};

_$TransactionUpdateImpl _$$TransactionUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$TransactionUpdateImpl(
  accountId: json['accountId'] as String?,
  destAccountId: json['destAccountId'] as String?,
  categoryId: json['categoryId'] as String?,
  amount: json['amount'] as String?,
  destAmount: json['destAmount'] as String?,
  transactionTime: json['transactionTime'] as String?,
  timezoneUtcOffset: (json['timezoneUtcOffset'] as num?)?.toInt(),
  comment: json['comment'] as String?,
  hideAmount: json['hideAmount'] as bool?,
  geoLongitude: (json['geoLongitude'] as num?)?.toDouble(),
  geoLatitude: (json['geoLatitude'] as num?)?.toDouble(),
  locationName: json['locationName'] as String?,
  merchant: json['merchant'] as String?,
  status: $enumDecodeNullable(_$TransactionStatusEnumMap, json['status']),
  referenceId: json['referenceId'] as String?,
);

Map<String, dynamic> _$$TransactionUpdateImplToJson(
  _$TransactionUpdateImpl instance,
) => <String, dynamic>{
  'accountId': instance.accountId,
  'destAccountId': instance.destAccountId,
  'categoryId': instance.categoryId,
  'amount': instance.amount,
  'destAmount': instance.destAmount,
  'transactionTime': instance.transactionTime,
  'timezoneUtcOffset': instance.timezoneUtcOffset,
  'comment': instance.comment,
  'hideAmount': instance.hideAmount,
  'geoLongitude': instance.geoLongitude,
  'geoLatitude': instance.geoLatitude,
  'locationName': instance.locationName,
  'merchant': instance.merchant,
  'status': _$TransactionStatusEnumMap[instance.status],
  'referenceId': instance.referenceId,
};

_$TransactionOutImpl _$$TransactionOutImplFromJson(Map<String, dynamic> json) =>
    _$TransactionOutImpl(
      id: json['id'] as String,
      type: $enumDecode(_$TransactionTypeEnumMap, json['type']),
      accountId: json['accountId'] as String,
      destAccountId: json['destAccountId'] as String?,
      categoryId: json['categoryId'] as String?,
      amount: json['amount'] as String,
      destAmount: json['destAmount'] as String? ?? '0',
      transactionTime: json['transactionTime'] as String? ?? '0',
      timezoneUtcOffset: (json['timezoneUtcOffset'] as num?)?.toInt() ?? 0,
      comment: json['comment'] as String? ?? '',
      hideAmount: json['hideAmount'] as bool? ?? false,
      scheduledCreated: json['scheduledCreated'] as bool? ?? false,
      relatedId: json['relatedId'] as String?,
      geoLongitude: (json['geoLongitude'] as num?)?.toDouble(),
      geoLatitude: (json['geoLatitude'] as num?)?.toDouble(),
      locationName: json['locationName'] as String?,
      merchant: json['merchant'] as String? ?? '',
      status:
          $enumDecodeNullable(_$TransactionStatusEnumMap, json['status']) ??
          TransactionStatus.cleared,
      exchangeRate: json['exchangeRate'] as String? ?? '1',
      referenceId: json['referenceId'] as String?,
      tags:
          (json['tags'] as List<dynamic>?)
              ?.map((e) => TagOut.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <TagOut>[],
      splitLines:
          (json['splitLines'] as List<dynamic>?)
              ?.map(
                (e) => TransactionSplitLine.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <TransactionSplitLine>[],
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
    );

Map<String, dynamic> _$$TransactionOutImplToJson(
  _$TransactionOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'type': _$TransactionTypeEnumMap[instance.type]!,
  'accountId': instance.accountId,
  'destAccountId': instance.destAccountId,
  'categoryId': instance.categoryId,
  'amount': instance.amount,
  'destAmount': instance.destAmount,
  'transactionTime': instance.transactionTime,
  'timezoneUtcOffset': instance.timezoneUtcOffset,
  'comment': instance.comment,
  'hideAmount': instance.hideAmount,
  'scheduledCreated': instance.scheduledCreated,
  'relatedId': instance.relatedId,
  'geoLongitude': instance.geoLongitude,
  'geoLatitude': instance.geoLatitude,
  'locationName': instance.locationName,
  'merchant': instance.merchant,
  'status': _$TransactionStatusEnumMap[instance.status]!,
  'exchangeRate': instance.exchangeRate,
  'referenceId': instance.referenceId,
  'tags': instance.tags,
  'splitLines': instance.splitLines,
  'createdAt': apiDateTimeOrNull(instance.createdAt),
  'updatedAt': apiDateTimeOrNull(instance.updatedAt),
};

_$CalendarOutImpl _$$CalendarOutImplFromJson(Map<String, dynamic> json) =>
    _$CalendarOutImpl(
      days:
          (json['days'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(
              k,
              (e as List<dynamic>)
                  .map(
                    (e) => TransactionOut.fromJson(e as Map<String, dynamic>),
                  )
                  .toList(),
            ),
          ) ??
          const <String, List<TransactionOut>>{},
    );

Map<String, dynamic> _$$CalendarOutImplToJson(_$CalendarOutImpl instance) =>
    <String, dynamic>{'days': instance.days};

_$TransactionMapPointImpl _$$TransactionMapPointImplFromJson(
  Map<String, dynamic> json,
) => _$TransactionMapPointImpl(
  id: json['id'] as String,
  transactionTime: json['transactionTime'] as String? ?? '0',
  amount: json['amount'] as String? ?? '0',
  comment: json['comment'] as String? ?? '',
  geoLongitude: (json['geoLongitude'] as num?)?.toDouble() ?? 0.0,
  geoLatitude: (json['geoLatitude'] as num?)?.toDouble() ?? 0.0,
  locationName: json['locationName'] as String? ?? '',
  type:
      $enumDecodeNullable(_$TransactionTypeEnumMap, json['type']) ??
      TransactionType.expense,
  categoryName: json['category_name'] as String? ?? '',
);

Map<String, dynamic> _$$TransactionMapPointImplToJson(
  _$TransactionMapPointImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'transactionTime': instance.transactionTime,
  'amount': instance.amount,
  'comment': instance.comment,
  'geoLongitude': instance.geoLongitude,
  'geoLatitude': instance.geoLatitude,
  'locationName': instance.locationName,
  'type': _$TransactionTypeEnumMap[instance.type]!,
  'category_name': instance.categoryName,
};

_$DuplicateCheckOutImpl _$$DuplicateCheckOutImplFromJson(
  Map<String, dynamic> json,
) => _$DuplicateCheckOutImpl(
  isDuplicate: json['isDuplicate'] as bool? ?? false,
  existingTransactionId: json['existingTransactionId'] as String?,
);

Map<String, dynamic> _$$DuplicateCheckOutImplToJson(
  _$DuplicateCheckOutImpl instance,
) => <String, dynamic>{
  'isDuplicate': instance.isDuplicate,
  'existingTransactionId': instance.existingTransactionId,
};

_$SetLocationRequestImpl _$$SetLocationRequestImplFromJson(
  Map<String, dynamic> json,
) => _$SetLocationRequestImpl(
  geoLongitude: (json['geoLongitude'] as num).toDouble(),
  geoLatitude: (json['geoLatitude'] as num).toDouble(),
  locationName: json['locationName'] as String,
);

Map<String, dynamic> _$$SetLocationRequestImplToJson(
  _$SetLocationRequestImpl instance,
) => <String, dynamic>{
  'geoLongitude': instance.geoLongitude,
  'geoLatitude': instance.geoLatitude,
  'locationName': instance.locationName,
};

_$BatchDeleteRequestImpl _$$BatchDeleteRequestImplFromJson(
  Map<String, dynamic> json,
) => _$BatchDeleteRequestImpl(
  ids:
      (json['ids'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
);

Map<String, dynamic> _$$BatchDeleteRequestImplToJson(
  _$BatchDeleteRequestImpl instance,
) => <String, dynamic>{'ids': instance.ids};

_$PictureOutImpl _$$PictureOutImplFromJson(Map<String, dynamic> json) =>
    _$PictureOutImpl(
      id: json['id'] as String,
      transactionId: json['transactionId'] as String,
      groupId: json['groupId'] as String,
      storageBackend: json['storageBackend'] as String? ?? '',
      storagePath: json['storagePath'] as String? ?? '',
      originalFilename: json['originalFilename'] as String? ?? '',
      fileSize: json['fileSize'] as String? ?? '0',
      mimeType: json['mimeType'] as String? ?? '',
      deleted: json['deleted'] as bool? ?? false,
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
    );

Map<String, dynamic> _$$PictureOutImplToJson(_$PictureOutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'transactionId': instance.transactionId,
      'groupId': instance.groupId,
      'storageBackend': instance.storageBackend,
      'storagePath': instance.storagePath,
      'originalFilename': instance.originalFilename,
      'fileSize': instance.fileSize,
      'mimeType': instance.mimeType,
      'deleted': instance.deleted,
      'createdAt': apiDateTimeOrNull(instance.createdAt),
      'updatedAt': apiDateTimeOrNull(instance.updatedAt),
    };

_$ReceiptResultImpl _$$ReceiptResultImplFromJson(Map<String, dynamic> json) =>
    _$ReceiptResultImpl(
      amount: json['amount'] as String? ?? '0',
      currency: json['currency'] as String? ?? '',
      merchant: json['merchant'] as String? ?? '',
      date: json['date'] as String? ?? '',
      categoryHint: json['categoryHint'] as String? ?? '',
      confidence: (json['confidence'] as num?)?.toDouble() ?? 0.0,
      taxAmount: json['taxAmount'] as String?,
    );

Map<String, dynamic> _$$ReceiptResultImplToJson(_$ReceiptResultImpl instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'currency': instance.currency,
      'merchant': instance.merchant,
      'date': instance.date,
      'categoryHint': instance.categoryHint,
      'confidence': instance.confidence,
      'taxAmount': instance.taxAmount,
    };

_$BudgetCreateImpl _$$BudgetCreateImplFromJson(Map<String, dynamic> json) =>
    _$BudgetCreateImpl(
      name: json['name'] as String,
      categoryId: json['categoryId'] as String?,
      walletId: json['walletId'] as String?,
      amount: (json['amount'] as num).toDouble(),
      currency: json['currency'] as String,
      periodStart: json['periodStart'] as String,
      periodEnd: json['periodEnd'] as String,
      repeatCycle: $enumDecode(_$RepeatCycleEnumMap, json['repeatCycle']),
      rollover: json['rollover'] as bool,
    );

Map<String, dynamic> _$$BudgetCreateImplToJson(_$BudgetCreateImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'categoryId': instance.categoryId,
      'walletId': instance.walletId,
      'amount': instance.amount,
      'currency': instance.currency,
      'periodStart': instance.periodStart,
      'periodEnd': instance.periodEnd,
      'repeatCycle': _$RepeatCycleEnumMap[instance.repeatCycle]!,
      'rollover': instance.rollover,
    };

const _$RepeatCycleEnumMap = {
  RepeatCycle.none: 'none',
  RepeatCycle.weekly: 'weekly',
  RepeatCycle.monthly: 'monthly',
  RepeatCycle.quarterly: 'quarterly',
  RepeatCycle.yearly: 'yearly',
};

_$BudgetUpdateImpl _$$BudgetUpdateImplFromJson(Map<String, dynamic> json) =>
    _$BudgetUpdateImpl(
      name: json['name'] as String?,
      categoryId: json['categoryId'] as String?,
      walletId: json['walletId'] as String?,
      amount: (json['amount'] as num?)?.toDouble(),
      currency: json['currency'] as String?,
      periodStart: json['periodStart'] as String?,
      periodEnd: json['periodEnd'] as String?,
      repeatCycle: $enumDecodeNullable(
        _$RepeatCycleEnumMap,
        json['repeatCycle'],
      ),
      rollover: json['rollover'] as bool?,
    );

Map<String, dynamic> _$$BudgetUpdateImplToJson(_$BudgetUpdateImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'categoryId': instance.categoryId,
      'walletId': instance.walletId,
      'amount': instance.amount,
      'currency': instance.currency,
      'periodStart': instance.periodStart,
      'periodEnd': instance.periodEnd,
      'repeatCycle': _$RepeatCycleEnumMap[instance.repeatCycle],
      'rollover': instance.rollover,
    };

_$BudgetOutImpl _$$BudgetOutImplFromJson(Map<String, dynamic> json) =>
    _$BudgetOutImpl(
      id: json['id'] as String,
      groupId: json['groupId'] as String,
      name: json['name'] as String,
      categoryId: json['categoryId'] as String?,
      walletId: json['walletId'] as String?,
      amount: (json['amount'] as num).toDouble(),
      currency: json['currency'] as String,
      periodStart: json['periodStart'] as String,
      periodEnd: json['periodEnd'] as String,
      repeatCycle: $enumDecode(_$RepeatCycleEnumMap, json['repeatCycle']),
      rollover: json['rollover'] as bool,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$BudgetOutImplToJson(_$BudgetOutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'groupId': instance.groupId,
      'name': instance.name,
      'categoryId': instance.categoryId,
      'walletId': instance.walletId,
      'amount': instance.amount,
      'currency': instance.currency,
      'periodStart': instance.periodStart,
      'periodEnd': instance.periodEnd,
      'repeatCycle': _$RepeatCycleEnumMap[instance.repeatCycle]!,
      'rollover': instance.rollover,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_$BudgetProgressOutImpl _$$BudgetProgressOutImplFromJson(
  Map<String, dynamic> json,
) => _$BudgetProgressOutImpl(
  spent: json['spent'] as String,
  limit: json['limit'] as String,
  percent: (json['percent'] as num).toDouble(),
  remaining: json['remaining'] as String,
  currency: json['currency'] as String,
  periodStart: json['periodStart'] as String,
  periodEnd: json['periodEnd'] as String,
);

Map<String, dynamic> _$$BudgetProgressOutImplToJson(
  _$BudgetProgressOutImpl instance,
) => <String, dynamic>{
  'spent': instance.spent,
  'limit': instance.limit,
  'percent': instance.percent,
  'remaining': instance.remaining,
  'currency': instance.currency,
  'periodStart': instance.periodStart,
  'periodEnd': instance.periodEnd,
};

_$ExchangeRateOutImpl _$$ExchangeRateOutImplFromJson(
  Map<String, dynamic> json,
) => _$ExchangeRateOutImpl(
  fromCurrency: json['from_currency'] as String,
  toCurrency: json['to_currency'] as String,
  rate: json['rate'] as String,
  sourceName: json['source_name'] as String,
  fetchedAtMs: (json['fetched_at_ms'] as num).toInt(),
  isCustom: json['is_custom'] as bool,
);

Map<String, dynamic> _$$ExchangeRateOutImplToJson(
  _$ExchangeRateOutImpl instance,
) => <String, dynamic>{
  'from_currency': instance.fromCurrency,
  'to_currency': instance.toCurrency,
  'rate': instance.rate,
  'source_name': instance.sourceName,
  'fetched_at_ms': instance.fetchedAtMs,
  'is_custom': instance.isCustom,
};

_$RateFetchResultImpl _$$RateFetchResultImplFromJson(
  Map<String, dynamic> json,
) => _$RateFetchResultImpl(
  source: json['source'] as String,
  count: (json['count'] as num).toInt(),
  error: json['error'] as String?,
);

Map<String, dynamic> _$$RateFetchResultImplToJson(
  _$RateFetchResultImpl instance,
) => <String, dynamic>{
  'source': instance.source,
  'count': instance.count,
  'error': instance.error,
};

_$SetExchangeRateRequestImpl _$$SetExchangeRateRequestImplFromJson(
  Map<String, dynamic> json,
) => _$SetExchangeRateRequestImpl(rate: json['rate'] as String);

Map<String, dynamic> _$$SetExchangeRateRequestImplToJson(
  _$SetExchangeRateRequestImpl instance,
) => <String, dynamic>{'rate': instance.rate};

_$ExchangeRateHistoryQueryImpl _$$ExchangeRateHistoryQueryImplFromJson(
  Map<String, dynamic> json,
) => _$ExchangeRateHistoryQueryImpl(
  fromCurrency: json['fromCurrency'] as String,
  toCurrency: json['toCurrency'] as String,
  range:
      $enumDecodeNullable(_$ExchangeRateHistoryRangeEnumMap, json['range']) ??
      ExchangeRateHistoryRange.d7,
);

Map<String, dynamic> _$$ExchangeRateHistoryQueryImplToJson(
  _$ExchangeRateHistoryQueryImpl instance,
) => <String, dynamic>{
  'fromCurrency': instance.fromCurrency,
  'toCurrency': instance.toCurrency,
  'range': _$ExchangeRateHistoryRangeEnumMap[instance.range]!,
};

const _$ExchangeRateHistoryRangeEnumMap = {
  ExchangeRateHistoryRange.h24: '24H',
  ExchangeRateHistoryRange.d7: '7D',
  ExchangeRateHistoryRange.d30: '30D',
  ExchangeRateHistoryRange.d90: '90D',
  ExchangeRateHistoryRange.y1: '1Y',
};

_$RateHistoryOutImpl _$$RateHistoryOutImplFromJson(Map<String, dynamic> json) =>
    _$RateHistoryOutImpl(
      id: json['id'] as String,
      rate: _flexibleIntFromJson(json['rate']),
      sourceName: json['sourceName'] as String,
      fetchedAtMs: _flexibleIntFromJson(json['fetchedAtMs']),
      deltaPct: (json['deltaPct'] as num).toDouble(),
    );

Map<String, dynamic> _$$RateHistoryOutImplToJson(
  _$RateHistoryOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'rate': instance.rate,
  'sourceName': instance.sourceName,
  'fetchedAtMs': instance.fetchedAtMs,
  'deltaPct': instance.deltaPct,
};

_$ParsedRowOutImpl _$$ParsedRowOutImplFromJson(Map<String, dynamic> json) =>
    _$ParsedRowOutImpl(
      date: (_parsedRowValue(json, 'date') as num).toInt(),
      amount: (_parsedRowValue(json, 'amount') as num).toDouble(),
      currency: _parsedRowValue(json, 'currency') as String? ?? '',
      description: _parsedRowValue(json, 'description') as String? ?? '',
      type: _parsedRowValue(json, 'type') as String? ?? '',
      hash: _parsedRowValue(json, 'hash') as String? ?? '',
      comment: _parsedRowValue(json, 'comment') as String? ?? '',
      categoryName: _parsedRowValue(json, 'categoryName') as String? ?? '',
    );

Map<String, dynamic> _$$ParsedRowOutImplToJson(_$ParsedRowOutImpl instance) =>
    <String, dynamic>{
      'date': instance.date,
      'amount': instance.amount,
      'currency': instance.currency,
      'description': instance.description,
      'type': instance.type,
      'hash': instance.hash,
      'comment': instance.comment,
      'categoryName': instance.categoryName,
    };

_$ImportPreviewResponseImpl _$$ImportPreviewResponseImplFromJson(
  Map<String, dynamic> json,
) => _$ImportPreviewResponseImpl(
  totalRows: (json['total_rows'] as num).toInt(),
  rows:
      (json['rows'] as List<dynamic>?)
          ?.map((e) => ParsedRowOut.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ParsedRowOut>[],
);

Map<String, dynamic> _$$ImportPreviewResponseImplToJson(
  _$ImportPreviewResponseImpl instance,
) => <String, dynamic>{'total_rows': instance.totalRows, 'rows': instance.rows};

_$ImportResultImpl _$$ImportResultImplFromJson(Map<String, dynamic> json) =>
    _$ImportResultImpl(
      inserted: (json['inserted'] as num?)?.toInt() ?? 0,
      skipped: (json['skipped'] as num?)?.toInt() ?? 0,
      failed: (json['failed'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$ImportResultImplToJson(_$ImportResultImpl instance) =>
    <String, dynamic>{
      'inserted': instance.inserted,
      'skipped': instance.skipped,
      'failed': instance.failed,
    };

_$ImportBatchOutImpl _$$ImportBatchOutImplFromJson(Map<String, dynamic> json) =>
    _$ImportBatchOutImpl(
      id: json['id'] as String,
      filename: json['filename'] as String? ?? '',
      format: json['format'] as String? ?? '',
      rowCount: (json['rowCount'] as num?)?.toInt() ?? 0,
      importedAtMs: json['importedAtMs'] == null
          ? '0'
          : _int64StringFromJson(json['importedAtMs']),
      notes: json['notes'] as String? ?? '',
    );

Map<String, dynamic> _$$ImportBatchOutImplToJson(
  _$ImportBatchOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'filename': instance.filename,
  'format': instance.format,
  'rowCount': instance.rowCount,
  'importedAtMs': instance.importedAtMs,
  'notes': instance.notes,
};

_$DeletedCountImpl _$$DeletedCountImplFromJson(Map<String, dynamic> json) =>
    _$DeletedCountImpl(deleted: (json['deleted'] as num?)?.toInt() ?? 0);

Map<String, dynamic> _$$DeletedCountImplToJson(_$DeletedCountImpl instance) =>
    <String, dynamic>{'deleted': instance.deleted};

_$ImportRuleOutImpl _$$ImportRuleOutImplFromJson(Map<String, dynamic> json) =>
    _$ImportRuleOutImpl(
      id: json['id'] as String,
      payeePattern: json['payeePattern'] as String,
      categoryId: json['categoryId'] as String?,
      priority: (json['priority'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$ImportRuleOutImplToJson(_$ImportRuleOutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'payeePattern': instance.payeePattern,
      'categoryId': instance.categoryId,
      'priority': instance.priority,
    };

_$ImportRuleCreateImpl _$$ImportRuleCreateImplFromJson(
  Map<String, dynamic> json,
) => _$ImportRuleCreateImpl(
  payeePattern: json['payeePattern'] as String,
  categoryId: json['categoryId'] as String?,
  priority: (json['priority'] as num).toInt(),
);

Map<String, dynamic> _$$ImportRuleCreateImplToJson(
  _$ImportRuleCreateImpl instance,
) => <String, dynamic>{
  'payeePattern': instance.payeePattern,
  'categoryId': instance.categoryId,
  'priority': instance.priority,
};

_$ImportRuleCreatedImpl _$$ImportRuleCreatedImplFromJson(
  Map<String, dynamic> json,
) => _$ImportRuleCreatedImpl(id: json['id'] as String);

Map<String, dynamic> _$$ImportRuleCreatedImplToJson(
  _$ImportRuleCreatedImpl instance,
) => <String, dynamic>{'id': instance.id};

_$StatsQueryImpl _$$StatsQueryImplFromJson(Map<String, dynamic> json) =>
    _$StatsQueryImpl(
      startTime: json['startTime'] as String? ?? '0',
      endTime: json['endTime'] as String? ?? '0',
      accountId: json['accountId'] as String?,
      categoryId: json['categoryId'] as String?,
      tagIds:
          (json['tagIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      type: $enumDecodeNullable(_$TransactionTypeEnumMap, json['type']),
      granularity: $enumDecodeNullable(
        _$StatsGranularityEnumMap,
        json['granularity'],
      ),
      fiscalYearStart: (json['fiscalYearStart'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$StatsQueryImplToJson(_$StatsQueryImpl instance) =>
    <String, dynamic>{
      'startTime': instance.startTime,
      'endTime': instance.endTime,
      'accountId': instance.accountId,
      'categoryId': instance.categoryId,
      'tagIds': instance.tagIds,
      'type': _$TransactionTypeEnumMap[instance.type],
      'granularity': _$StatsGranularityEnumMap[instance.granularity],
      'fiscalYearStart': instance.fiscalYearStart,
    };

const _$StatsGranularityEnumMap = {
  StatsGranularity.daily: 'daily',
  StatsGranularity.weekly: 'weekly',
  StatsGranularity.monthly: 'monthly',
};

_$CategoryStatRowImpl _$$CategoryStatRowImplFromJson(
  Map<String, dynamic> json,
) => _$CategoryStatRowImpl(
  categoryId: json['categoryId'] as String,
  categoryName: json['categoryName'] as String,
  color: json['color'] as String? ?? '#9E9E9E',
  amount: json['amount'] as String? ?? '0',
  currency: json['currency'] as String? ?? '',
);

Map<String, dynamic> _$$CategoryStatRowImplToJson(
  _$CategoryStatRowImpl instance,
) => <String, dynamic>{
  'categoryId': instance.categoryId,
  'categoryName': instance.categoryName,
  'color': instance.color,
  'amount': instance.amount,
  'currency': instance.currency,
};

_$MonthlyTrendRowImpl _$$MonthlyTrendRowImplFromJson(
  Map<String, dynamic> json,
) => _$MonthlyTrendRowImpl(
  month: json['month'] as String,
  income: json['income'] as String? ?? '0',
  expense: json['expense'] as String? ?? '0',
);

Map<String, dynamic> _$$MonthlyTrendRowImplToJson(
  _$MonthlyTrendRowImpl instance,
) => <String, dynamic>{
  'month': instance.month,
  'income': instance.income,
  'expense': instance.expense,
};

_$AssetTrendPointImpl _$$AssetTrendPointImplFromJson(
  Map<String, dynamic> json,
) => _$AssetTrendPointImpl(
  date: json['date'] as String,
  accountId: json['accountId'] as String,
  balance: json['balance'] as String? ?? '0',
);

Map<String, dynamic> _$$AssetTrendPointImplToJson(
  _$AssetTrendPointImpl instance,
) => <String, dynamic>{
  'date': instance.date,
  'accountId': instance.accountId,
  'balance': instance.balance,
};

_$SankeyFlowRowImpl _$$SankeyFlowRowImplFromJson(Map<String, dynamic> json) =>
    _$SankeyFlowRowImpl(
      source: json['source'] as String,
      target: json['target'] as String,
      value: json['value'] as String? ?? '0',
    );

Map<String, dynamic> _$$SankeyFlowRowImplToJson(_$SankeyFlowRowImpl instance) =>
    <String, dynamic>{
      'source': instance.source,
      'target': instance.target,
      'value': instance.value,
    };

_$HeatmapDayRowImpl _$$HeatmapDayRowImplFromJson(Map<String, dynamic> json) =>
    _$HeatmapDayRowImpl(
      date: json['date'] as String,
      count: (json['count'] as num?)?.toInt() ?? 0,
      amount: json['amount'] as String? ?? '0',
    );

Map<String, dynamic> _$$HeatmapDayRowImplToJson(_$HeatmapDayRowImpl instance) =>
    <String, dynamic>{
      'date': instance.date,
      'count': instance.count,
      'amount': instance.amount,
    };

_$AmountsQueryRowImpl _$$AmountsQueryRowImplFromJson(
  Map<String, dynamic> json,
) => _$AmountsQueryRowImpl(
  dimensionId: json['dimensionId'] as String,
  dimensionName: json['dimensionName'] as String,
  totalIncome: json['totalIncome'] as String? ?? '0',
  totalExpense: json['totalExpense'] as String? ?? '0',
  net: json['net'] as String? ?? '0',
  transactionCount: (json['transactionCount'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$AmountsQueryRowImplToJson(
  _$AmountsQueryRowImpl instance,
) => <String, dynamic>{
  'dimensionId': instance.dimensionId,
  'dimensionName': instance.dimensionName,
  'totalIncome': instance.totalIncome,
  'totalExpense': instance.totalExpense,
  'net': instance.net,
  'transactionCount': instance.transactionCount,
};

_$ExplorerSettingsImpl _$$ExplorerSettingsImplFromJson(
  Map<String, dynamic> json,
) => _$ExplorerSettingsImpl(
  chartType: $enumDecode(_$ExplorerChartTypeEnumMap, json['chartType']),
  description: json['description'] as String?,
  startTime: (json['startTime'] as num?)?.toInt(),
  endTime: (json['endTime'] as num?)?.toInt(),
  accountIds: (json['accountIds'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  categoryIds: (json['categoryIds'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  tagIds: (json['tagIds'] as List<dynamic>?)?.map((e) => e as String).toList(),
  type: $enumDecodeNullable(_$TransactionTypeEnumMap, json['type']),
  isFavorite: json['favorite'] as bool?,
  isPinned: json['pinned'] as bool?,
  isShared: json['shared'] as bool?,
  accountScope: (json['accountScope'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$$ExplorerSettingsImplToJson(
  _$ExplorerSettingsImpl instance,
) => <String, dynamic>{
  'chartType': _$ExplorerChartTypeEnumMap[instance.chartType]!,
  'description': instance.description,
  'startTime': instance.startTime,
  'endTime': instance.endTime,
  'accountIds': instance.accountIds,
  'categoryIds': instance.categoryIds,
  'tagIds': instance.tagIds,
  'type': _$TransactionTypeEnumMap[instance.type],
  'favorite': instance.isFavorite,
  'pinned': instance.isPinned,
  'shared': instance.isShared,
  'accountScope': instance.accountScope,
};

const _$ExplorerChartTypeEnumMap = {
  ExplorerChartType.category: 'category',
  ExplorerChartType.trend: 'trend',
  ExplorerChartType.asset: 'asset',
  ExplorerChartType.sankey: 'sankey',
  ExplorerChartType.heatmap: 'heatmap',
};

_$ExplorerCreateImpl _$$ExplorerCreateImplFromJson(Map<String, dynamic> json) =>
    _$ExplorerCreateImpl(
      name: json['name'] as String,
      settingsJson: json['settingsJson'] as String,
      displayOrder: (json['displayOrder'] as num).toInt(),
    );

Map<String, dynamic> _$$ExplorerCreateImplToJson(
  _$ExplorerCreateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'settingsJson': instance.settingsJson,
  'displayOrder': instance.displayOrder,
};

_$ExplorerUpdateImpl _$$ExplorerUpdateImplFromJson(Map<String, dynamic> json) =>
    _$ExplorerUpdateImpl(
      name: json['name'] as String?,
      settingsJson: json['settingsJson'] as String?,
      displayOrder: (json['displayOrder'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$ExplorerUpdateImplToJson(
  _$ExplorerUpdateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'settingsJson': instance.settingsJson,
  'displayOrder': instance.displayOrder,
};

_$ExplorerOutImpl _$$ExplorerOutImplFromJson(Map<String, dynamic> json) =>
    _$ExplorerOutImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      settingsJson: json['settingsJson'] as String,
      displayOrder: (json['displayOrder'] as num).toInt(),
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
    );

Map<String, dynamic> _$$ExplorerOutImplToJson(_$ExplorerOutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'settingsJson': instance.settingsJson,
      'displayOrder': instance.displayOrder,
      'createdAt': apiDateTimeOrNull(instance.createdAt),
      'updatedAt': apiDateTimeOrNull(instance.updatedAt),
    };

_$FormatPreferencesImpl _$$FormatPreferencesImplFromJson(
  Map<String, dynamic> json,
) => _$FormatPreferencesImpl(
  dateFormat: json['dateFormat'] as String,
  timeFormat: $enumDecode(_$TimeFormatEnumMap, json['timeFormat']),
  numberFormat: json['numberFormat'] as String,
  firstDayOfWeek: $enumDecode(_$FirstDayOfWeekEnumMap, json['firstDayOfWeek']),
  calendarSystem: $enumDecode(_$CalendarSystemEnumMap, json['calendarSystem']),
  decimalPrecision: (json['decimalPrecision'] as num?)?.toInt() ?? 2,
  negativeFormat:
      $enumDecodeNullable(_$NegativeFormatEnumMap, json['negativeFormat']) ??
      NegativeFormat.minus,
  fiscalYearStart: (json['fiscalYearStart'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$FormatPreferencesImplToJson(
  _$FormatPreferencesImpl instance,
) => <String, dynamic>{
  'dateFormat': instance.dateFormat,
  'timeFormat': _$TimeFormatEnumMap[instance.timeFormat]!,
  'numberFormat': instance.numberFormat,
  'firstDayOfWeek': _$FirstDayOfWeekEnumMap[instance.firstDayOfWeek]!,
  'calendarSystem': _$CalendarSystemEnumMap[instance.calendarSystem]!,
  'decimalPrecision': instance.decimalPrecision,
  'negativeFormat': _$NegativeFormatEnumMap[instance.negativeFormat]!,
  'fiscalYearStart': instance.fiscalYearStart,
};

const _$TimeFormatEnumMap = {TimeFormat.h12: '12h', TimeFormat.h24: '24h'};

const _$FirstDayOfWeekEnumMap = {
  FirstDayOfWeek.sunday: 0,
  FirstDayOfWeek.monday: 1,
};

const _$CalendarSystemEnumMap = {
  CalendarSystem.gregorian: 'gregorian',
  CalendarSystem.jalali: 'jalali',
  CalendarSystem.lunarAnnotation: 'lunar-annotation',
};

const _$NegativeFormatEnumMap = {
  NegativeFormat.minus: 'minus',
  NegativeFormat.parens: 'parens',
  NegativeFormat.none: '',
};

_$JsonRpcRequestImpl _$$JsonRpcRequestImplFromJson(Map<String, dynamic> json) =>
    _$JsonRpcRequestImpl(
      jsonrpc: json['jsonrpc'] as String? ?? '2.0',
      id: json['id'],
      method: json['method'] as String,
      params: json['params'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$JsonRpcRequestImplToJson(
  _$JsonRpcRequestImpl instance,
) => <String, dynamic>{
  'jsonrpc': instance.jsonrpc,
  if (instance.id case final value?) 'id': value,
  'method': instance.method,
  if (instance.params case final value?) 'params': value,
};

_$JsonRpcErrorImpl _$$JsonRpcErrorImplFromJson(Map<String, dynamic> json) =>
    _$JsonRpcErrorImpl(
      code: (json['code'] as num).toInt(),
      message: json['message'] as String,
      data: json['data'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$JsonRpcErrorImplToJson(_$JsonRpcErrorImpl instance) =>
    <String, dynamic>{
      'code': instance.code,
      'message': instance.message,
      'data': instance.data,
    };

_$JsonRpcResponseImpl _$$JsonRpcResponseImplFromJson(
  Map<String, dynamic> json,
) => _$JsonRpcResponseImpl(
  jsonrpc: json['jsonrpc'] as String? ?? '2.0',
  id: json['id'],
  result: json['result'] as Map<String, dynamic>?,
  error: json['error'] == null
      ? null
      : JsonRpcError.fromJson(json['error'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$JsonRpcResponseImplToJson(
  _$JsonRpcResponseImpl instance,
) => <String, dynamic>{
  'jsonrpc': instance.jsonrpc,
  'id': instance.id,
  'result': instance.result,
  'error': instance.error,
};
