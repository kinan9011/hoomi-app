// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expenses_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AccountCreate _$AccountCreateFromJson(Map<String, dynamic> json) =>
    _AccountCreate(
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

Map<String, dynamic> _$AccountCreateToJson(_AccountCreate instance) =>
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

_AccountUpdate _$AccountUpdateFromJson(Map<String, dynamic> json) =>
    _AccountUpdate(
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

Map<String, dynamic> _$AccountUpdateToJson(_AccountUpdate instance) =>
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

_AccountOut _$AccountOutFromJson(Map<String, dynamic> json) => _AccountOut(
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

Map<String, dynamic> _$AccountOutToJson(_AccountOut instance) =>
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

_AccountBalanceOut _$AccountBalanceOutFromJson(Map<String, dynamic> json) =>
    _AccountBalanceOut(
      accountId: json['accountId'] as String? ?? '',
      balance: json['balance'] as String? ?? '0',
    );

Map<String, dynamic> _$AccountBalanceOutToJson(_AccountBalanceOut instance) =>
    <String, dynamic>{
      'accountId': instance.accountId,
      'balance': instance.balance,
    };

_MoveTransactionsRequest _$MoveTransactionsRequestFromJson(
  Map<String, dynamic> json,
) => _MoveTransactionsRequest(
  targetAccountId: json['targetAccountId'] as String,
);

Map<String, dynamic> _$MoveTransactionsRequestToJson(
  _MoveTransactionsRequest instance,
) => <String, dynamic>{'targetAccountId': instance.targetAccountId};

_ReconciliationRow _$ReconciliationRowFromJson(Map<String, dynamic> json) =>
    _ReconciliationRow(
      id: json['id'] as String,
      transactionTime: json['transactionTime'] as String? ?? '0',
      amount: json['amount'] as String? ?? '0',
      runningBalance: json['runningBalance'] as String? ?? '0',
      comment: json['comment'] as String? ?? '',
    );

Map<String, dynamic> _$ReconciliationRowToJson(_ReconciliationRow instance) =>
    <String, dynamic>{
      'id': instance.id,
      'transactionTime': instance.transactionTime,
      'amount': instance.amount,
      'runningBalance': instance.runningBalance,
      'comment': instance.comment,
    };

_ReconciliationStatement _$ReconciliationStatementFromJson(
  Map<String, dynamic> json,
) => _ReconciliationStatement(
  accountId: json['accountId'] as String,
  rows:
      (json['rows'] as List<dynamic>?)
          ?.map((e) => ReconciliationRow.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ReconciliationRow>[],
);

Map<String, dynamic> _$ReconciliationStatementToJson(
  _ReconciliationStatement instance,
) => <String, dynamic>{'accountId': instance.accountId, 'rows': instance.rows};

_CategoryCreate _$CategoryCreateFromJson(Map<String, dynamic> json) =>
    _CategoryCreate(
      name: json['name'] as String,
      parentId: json['parentCategoryId'] as String?,
      color: json['color'] as String? ?? '#F44336',
      icon: json['icon'] as String? ?? 'category_outlined',
      categoryType: json['categoryType'] as String?,
    );

Map<String, dynamic> _$CategoryCreateToJson(_CategoryCreate instance) =>
    <String, dynamic>{
      'name': instance.name,
      'parentCategoryId': instance.parentId,
      'color': instance.color,
      'icon': instance.icon,
      'categoryType': instance.categoryType,
    };

_CategoryUpdate _$CategoryUpdateFromJson(Map<String, dynamic> json) =>
    _CategoryUpdate(
      name: json['name'] as String?,
      parentId: json['parentCategoryId'] as String?,
      color: json['color'] as String?,
      icon: json['icon'] as String?,
      categoryType: json['categoryType'] as String?,
    );

Map<String, dynamic> _$CategoryUpdateToJson(_CategoryUpdate instance) =>
    <String, dynamic>{
      'name': instance.name,
      'parentCategoryId': instance.parentId,
      'color': instance.color,
      'icon': instance.icon,
      'categoryType': instance.categoryType,
    };

_CategoryOut _$CategoryOutFromJson(Map<String, dynamic> json) => _CategoryOut(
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

Map<String, dynamic> _$CategoryOutToJson(_CategoryOut instance) =>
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

_TagOut _$TagOutFromJson(Map<String, dynamic> json) => _TagOut(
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

Map<String, dynamic> _$TagOutToJson(_TagOut instance) => <String, dynamic>{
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

_AssignTagsRequest _$AssignTagsRequestFromJson(Map<String, dynamic> json) =>
    _AssignTagsRequest(
      tagIds:
          (json['tagIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$AssignTagsRequestToJson(_AssignTagsRequest instance) =>
    <String, dynamic>{'tagIds': instance.tagIds};

_TagGroupCreate _$TagGroupCreateFromJson(Map<String, dynamic> json) =>
    _TagGroupCreate(
      name: json['name'] as String,
      displayOrder: (json['displayOrder'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$TagGroupCreateToJson(_TagGroupCreate instance) =>
    <String, dynamic>{
      'name': instance.name,
      'displayOrder': instance.displayOrder,
    };

_TagGroupUpdate _$TagGroupUpdateFromJson(Map<String, dynamic> json) =>
    _TagGroupUpdate(
      name: json['name'] as String?,
      displayOrder: (json['displayOrder'] as num?)?.toInt(),
      hidden: json['hidden'] as bool?,
    );

Map<String, dynamic> _$TagGroupUpdateToJson(_TagGroupUpdate instance) =>
    <String, dynamic>{
      'name': instance.name,
      'displayOrder': instance.displayOrder,
      'hidden': instance.hidden,
    };

_TagGroupOut _$TagGroupOutFromJson(Map<String, dynamic> json) => _TagGroupOut(
  id: json['id'] as String,
  name: json['name'] as String,
  displayOrder: (json['displayOrder'] as num?)?.toInt() ?? 0,
  hidden: json['hidden'] as bool? ?? false,
  deleted: json['deleted'] as bool? ?? false,
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
);

Map<String, dynamic> _$TagGroupOutToJson(_TagGroupOut instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'displayOrder': instance.displayOrder,
      'hidden': instance.hidden,
      'deleted': instance.deleted,
      'createdAt': apiDateTimeOrNull(instance.createdAt),
      'updatedAt': apiDateTimeOrNull(instance.updatedAt),
    };

_TagCreate _$TagCreateFromJson(Map<String, dynamic> json) => _TagCreate(
  name: json['name'] as String,
  color: json['color'] as String? ?? '#9E9E9E',
  displayOrder: (json['displayOrder'] as num?)?.toInt() ?? 0,
  tagGroupId: json['tagGroupId'] as String?,
);

Map<String, dynamic> _$TagCreateToJson(_TagCreate instance) =>
    <String, dynamic>{
      'name': instance.name,
      'color': instance.color,
      'displayOrder': instance.displayOrder,
      'tagGroupId': instance.tagGroupId,
    };

_TagUpdate _$TagUpdateFromJson(Map<String, dynamic> json) => _TagUpdate(
  name: json['name'] as String?,
  color: json['color'] as String?,
  displayOrder: (json['displayOrder'] as num?)?.toInt(),
  hidden: json['hidden'] as bool?,
  tagGroupId: json['tagGroupId'] as String?,
);

Map<String, dynamic> _$TagUpdateToJson(_TagUpdate instance) =>
    <String, dynamic>{
      'name': instance.name,
      'color': instance.color,
      'displayOrder': instance.displayOrder,
      'hidden': instance.hidden,
      'tagGroupId': instance.tagGroupId,
    };

_ReorderItem _$ReorderItemFromJson(Map<String, dynamic> json) => _ReorderItem(
  id: json['id'] as String,
  displayOrder: (json['displayOrder'] as num).toInt(),
);

Map<String, dynamic> _$ReorderItemToJson(_ReorderItem instance) =>
    <String, dynamic>{'id': instance.id, 'displayOrder': instance.displayOrder};

_ReorderRequest _$ReorderRequestFromJson(Map<String, dynamic> json) =>
    _ReorderRequest(
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => ReorderItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ReorderItem>[],
    );

Map<String, dynamic> _$ReorderRequestToJson(_ReorderRequest instance) =>
    <String, dynamic>{'items': instance.items};

_TemplateCreate _$TemplateCreateFromJson(
  Map<String, dynamic> json,
) => _TemplateCreate(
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

Map<String, dynamic> _$TemplateCreateToJson(_TemplateCreate instance) =>
    <String, dynamic>{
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

_TemplateUpdate _$TemplateUpdateFromJson(Map<String, dynamic> json) =>
    _TemplateUpdate(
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

Map<String, dynamic> _$TemplateUpdateToJson(_TemplateUpdate instance) =>
    <String, dynamic>{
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

_TemplateOut _$TemplateOutFromJson(Map<String, dynamic> json) => _TemplateOut(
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

Map<String, dynamic> _$TemplateOutToJson(_TemplateOut instance) =>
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

_TransactionSplitLine _$TransactionSplitLineFromJson(
  Map<String, dynamic> json,
) => _TransactionSplitLine(
  categoryId: json['categoryId'] as String?,
  amount: json['amount'] as String? ?? '0',
);

Map<String, dynamic> _$TransactionSplitLineToJson(
  _TransactionSplitLine instance,
) => <String, dynamic>{
  'categoryId': instance.categoryId,
  'amount': instance.amount,
};

_TransactionCreate _$TransactionCreateFromJson(Map<String, dynamic> json) =>
    _TransactionCreate(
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

Map<String, dynamic> _$TransactionCreateToJson(_TransactionCreate instance) =>
    <String, dynamic>{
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

_TransactionCreateWithSplits _$TransactionCreateWithSplitsFromJson(
  Map<String, dynamic> json,
) => _TransactionCreateWithSplits(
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

Map<String, dynamic> _$TransactionCreateWithSplitsToJson(
  _TransactionCreateWithSplits instance,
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

_TransactionUpdate _$TransactionUpdateFromJson(Map<String, dynamic> json) =>
    _TransactionUpdate(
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

Map<String, dynamic> _$TransactionUpdateToJson(_TransactionUpdate instance) =>
    <String, dynamic>{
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

_TransactionOut _$TransactionOutFromJson(Map<String, dynamic> json) =>
    _TransactionOut(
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

Map<String, dynamic> _$TransactionOutToJson(_TransactionOut instance) =>
    <String, dynamic>{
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

_CalendarOut _$CalendarOutFromJson(Map<String, dynamic> json) => _CalendarOut(
  days:
      (json['days'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(
          k,
          (e as List<dynamic>)
              .map((e) => TransactionOut.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      ) ??
      const <String, List<TransactionOut>>{},
);

Map<String, dynamic> _$CalendarOutToJson(_CalendarOut instance) =>
    <String, dynamic>{'days': instance.days};

_TransactionMapPoint _$TransactionMapPointFromJson(Map<String, dynamic> json) =>
    _TransactionMapPoint(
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

Map<String, dynamic> _$TransactionMapPointToJson(
  _TransactionMapPoint instance,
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

_DuplicateCheckOut _$DuplicateCheckOutFromJson(Map<String, dynamic> json) =>
    _DuplicateCheckOut(
      isDuplicate: json['isDuplicate'] as bool? ?? false,
      existingTransactionId: json['existingTransactionId'] as String?,
    );

Map<String, dynamic> _$DuplicateCheckOutToJson(_DuplicateCheckOut instance) =>
    <String, dynamic>{
      'isDuplicate': instance.isDuplicate,
      'existingTransactionId': instance.existingTransactionId,
    };

_SetLocationRequest _$SetLocationRequestFromJson(Map<String, dynamic> json) =>
    _SetLocationRequest(
      geoLongitude: (json['geoLongitude'] as num).toDouble(),
      geoLatitude: (json['geoLatitude'] as num).toDouble(),
      locationName: json['locationName'] as String,
    );

Map<String, dynamic> _$SetLocationRequestToJson(_SetLocationRequest instance) =>
    <String, dynamic>{
      'geoLongitude': instance.geoLongitude,
      'geoLatitude': instance.geoLatitude,
      'locationName': instance.locationName,
    };

_BatchDeleteRequest _$BatchDeleteRequestFromJson(Map<String, dynamic> json) =>
    _BatchDeleteRequest(
      ids:
          (json['ids'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const <String>[],
    );

Map<String, dynamic> _$BatchDeleteRequestToJson(_BatchDeleteRequest instance) =>
    <String, dynamic>{'ids': instance.ids};

_PictureOut _$PictureOutFromJson(Map<String, dynamic> json) => _PictureOut(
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

Map<String, dynamic> _$PictureOutToJson(_PictureOut instance) =>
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

_ReceiptResult _$ReceiptResultFromJson(Map<String, dynamic> json) =>
    _ReceiptResult(
      amount: json['amount'] as String? ?? '0',
      currency: json['currency'] as String? ?? '',
      merchant: json['merchant'] as String? ?? '',
      date: json['date'] as String? ?? '',
      categoryHint: json['categoryHint'] as String? ?? '',
      confidence: (json['confidence'] as num?)?.toDouble() ?? 0.0,
      taxAmount: json['taxAmount'] as String?,
    );

Map<String, dynamic> _$ReceiptResultToJson(_ReceiptResult instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'currency': instance.currency,
      'merchant': instance.merchant,
      'date': instance.date,
      'categoryHint': instance.categoryHint,
      'confidence': instance.confidence,
      'taxAmount': instance.taxAmount,
    };

_BudgetCreate _$BudgetCreateFromJson(Map<String, dynamic> json) =>
    _BudgetCreate(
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

Map<String, dynamic> _$BudgetCreateToJson(_BudgetCreate instance) =>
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

_BudgetUpdate _$BudgetUpdateFromJson(Map<String, dynamic> json) =>
    _BudgetUpdate(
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

Map<String, dynamic> _$BudgetUpdateToJson(_BudgetUpdate instance) =>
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

_BudgetOut _$BudgetOutFromJson(Map<String, dynamic> json) => _BudgetOut(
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

Map<String, dynamic> _$BudgetOutToJson(_BudgetOut instance) =>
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

_BudgetProgressOut _$BudgetProgressOutFromJson(Map<String, dynamic> json) =>
    _BudgetProgressOut(
      spent: json['spent'] as String,
      limit: json['limit'] as String,
      percent: (json['percent'] as num).toDouble(),
      remaining: json['remaining'] as String,
      currency: json['currency'] as String,
      periodStart: json['periodStart'] as String,
      periodEnd: json['periodEnd'] as String,
    );

Map<String, dynamic> _$BudgetProgressOutToJson(_BudgetProgressOut instance) =>
    <String, dynamic>{
      'spent': instance.spent,
      'limit': instance.limit,
      'percent': instance.percent,
      'remaining': instance.remaining,
      'currency': instance.currency,
      'periodStart': instance.periodStart,
      'periodEnd': instance.periodEnd,
    };

_ExchangeRateOut _$ExchangeRateOutFromJson(Map<String, dynamic> json) =>
    _ExchangeRateOut(
      fromCurrency: json['from_currency'] as String,
      toCurrency: json['to_currency'] as String,
      rate: json['rate'] as String,
      sourceName: json['source_name'] as String,
      fetchedAtMs: (json['fetched_at_ms'] as num).toInt(),
      isCustom: json['is_custom'] as bool,
    );

Map<String, dynamic> _$ExchangeRateOutToJson(_ExchangeRateOut instance) =>
    <String, dynamic>{
      'from_currency': instance.fromCurrency,
      'to_currency': instance.toCurrency,
      'rate': instance.rate,
      'source_name': instance.sourceName,
      'fetched_at_ms': instance.fetchedAtMs,
      'is_custom': instance.isCustom,
    };

_RateFetchResult _$RateFetchResultFromJson(Map<String, dynamic> json) =>
    _RateFetchResult(
      source: json['source'] as String,
      count: (json['count'] as num).toInt(),
      error: json['error'] as String?,
    );

Map<String, dynamic> _$RateFetchResultToJson(_RateFetchResult instance) =>
    <String, dynamic>{
      'source': instance.source,
      'count': instance.count,
      'error': instance.error,
    };

_SetExchangeRateRequest _$SetExchangeRateRequestFromJson(
  Map<String, dynamic> json,
) => _SetExchangeRateRequest(rate: json['rate'] as String);

Map<String, dynamic> _$SetExchangeRateRequestToJson(
  _SetExchangeRateRequest instance,
) => <String, dynamic>{'rate': instance.rate};

_ExchangeRateHistoryQuery _$ExchangeRateHistoryQueryFromJson(
  Map<String, dynamic> json,
) => _ExchangeRateHistoryQuery(
  fromCurrency: json['fromCurrency'] as String,
  toCurrency: json['toCurrency'] as String,
  range:
      $enumDecodeNullable(_$ExchangeRateHistoryRangeEnumMap, json['range']) ??
      ExchangeRateHistoryRange.d7,
);

Map<String, dynamic> _$ExchangeRateHistoryQueryToJson(
  _ExchangeRateHistoryQuery instance,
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

_RateHistoryOut _$RateHistoryOutFromJson(Map<String, dynamic> json) =>
    _RateHistoryOut(
      id: json['id'] as String,
      rate: _flexibleIntFromJson(json['rate']),
      sourceName: json['sourceName'] as String,
      fetchedAtMs: _flexibleIntFromJson(json['fetchedAtMs']),
      deltaPct: (json['deltaPct'] as num).toDouble(),
    );

Map<String, dynamic> _$RateHistoryOutToJson(_RateHistoryOut instance) =>
    <String, dynamic>{
      'id': instance.id,
      'rate': instance.rate,
      'sourceName': instance.sourceName,
      'fetchedAtMs': instance.fetchedAtMs,
      'deltaPct': instance.deltaPct,
    };

_ParsedRowOut _$ParsedRowOutFromJson(Map<String, dynamic> json) =>
    _ParsedRowOut(
      date: (_parsedRowValue(json, 'date') as num).toInt(),
      amount: (_parsedRowValue(json, 'amount') as num).toDouble(),
      currency: _parsedRowValue(json, 'currency') as String? ?? '',
      description: _parsedRowValue(json, 'description') as String? ?? '',
      type: _parsedRowValue(json, 'type') as String? ?? '',
      hash: _parsedRowValue(json, 'hash') as String? ?? '',
      comment: _parsedRowValue(json, 'comment') as String? ?? '',
      categoryName: _parsedRowValue(json, 'categoryName') as String? ?? '',
    );

Map<String, dynamic> _$ParsedRowOutToJson(_ParsedRowOut instance) =>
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

_ImportPreviewResponse _$ImportPreviewResponseFromJson(
  Map<String, dynamic> json,
) => _ImportPreviewResponse(
  totalRows: (json['total_rows'] as num).toInt(),
  rows:
      (json['rows'] as List<dynamic>?)
          ?.map((e) => ParsedRowOut.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ParsedRowOut>[],
);

Map<String, dynamic> _$ImportPreviewResponseToJson(
  _ImportPreviewResponse instance,
) => <String, dynamic>{'total_rows': instance.totalRows, 'rows': instance.rows};

_ImportResult _$ImportResultFromJson(Map<String, dynamic> json) =>
    _ImportResult(
      inserted: (json['inserted'] as num?)?.toInt() ?? 0,
      skipped: (json['skipped'] as num?)?.toInt() ?? 0,
      failed: (json['failed'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$ImportResultToJson(_ImportResult instance) =>
    <String, dynamic>{
      'inserted': instance.inserted,
      'skipped': instance.skipped,
      'failed': instance.failed,
    };

_ImportBatchOut _$ImportBatchOutFromJson(Map<String, dynamic> json) =>
    _ImportBatchOut(
      id: json['id'] as String,
      filename: json['filename'] as String? ?? '',
      format: json['format'] as String? ?? '',
      rowCount: (json['rowCount'] as num?)?.toInt() ?? 0,
      importedAtMs: json['importedAtMs'] == null
          ? '0'
          : _int64StringFromJson(json['importedAtMs']),
      notes: json['notes'] as String? ?? '',
    );

Map<String, dynamic> _$ImportBatchOutToJson(_ImportBatchOut instance) =>
    <String, dynamic>{
      'id': instance.id,
      'filename': instance.filename,
      'format': instance.format,
      'rowCount': instance.rowCount,
      'importedAtMs': instance.importedAtMs,
      'notes': instance.notes,
    };

_DeletedCount _$DeletedCountFromJson(Map<String, dynamic> json) =>
    _DeletedCount(deleted: (json['deleted'] as num?)?.toInt() ?? 0);

Map<String, dynamic> _$DeletedCountToJson(_DeletedCount instance) =>
    <String, dynamic>{'deleted': instance.deleted};

_ImportRuleOut _$ImportRuleOutFromJson(Map<String, dynamic> json) =>
    _ImportRuleOut(
      id: json['id'] as String,
      payeePattern: json['payeePattern'] as String,
      categoryId: json['categoryId'] as String?,
      priority: (json['priority'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$ImportRuleOutToJson(_ImportRuleOut instance) =>
    <String, dynamic>{
      'id': instance.id,
      'payeePattern': instance.payeePattern,
      'categoryId': instance.categoryId,
      'priority': instance.priority,
    };

_ImportRuleCreate _$ImportRuleCreateFromJson(Map<String, dynamic> json) =>
    _ImportRuleCreate(
      payeePattern: json['payeePattern'] as String,
      categoryId: json['categoryId'] as String?,
      priority: (json['priority'] as num).toInt(),
    );

Map<String, dynamic> _$ImportRuleCreateToJson(_ImportRuleCreate instance) =>
    <String, dynamic>{
      'payeePattern': instance.payeePattern,
      'categoryId': instance.categoryId,
      'priority': instance.priority,
    };

_ImportRuleCreated _$ImportRuleCreatedFromJson(Map<String, dynamic> json) =>
    _ImportRuleCreated(id: json['id'] as String);

Map<String, dynamic> _$ImportRuleCreatedToJson(_ImportRuleCreated instance) =>
    <String, dynamic>{'id': instance.id};

_StatsQuery _$StatsQueryFromJson(Map<String, dynamic> json) => _StatsQuery(
  startTime: json['startTime'] as String? ?? '0',
  endTime: json['endTime'] as String? ?? '0',
  accountId: json['accountId'] as String?,
  categoryId: json['categoryId'] as String?,
  tagIds:
      (json['tagIds'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  type: $enumDecodeNullable(_$TransactionTypeEnumMap, json['type']),
  granularity: $enumDecodeNullable(
    _$StatsGranularityEnumMap,
    json['granularity'],
  ),
  fiscalYearStart: (json['fiscalYearStart'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$StatsQueryToJson(_StatsQuery instance) =>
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

_CategoryStatRow _$CategoryStatRowFromJson(Map<String, dynamic> json) =>
    _CategoryStatRow(
      categoryId: json['categoryId'] as String,
      categoryName: json['categoryName'] as String,
      color: json['color'] as String? ?? '#9E9E9E',
      amount: json['amount'] as String? ?? '0',
      currency: json['currency'] as String? ?? '',
    );

Map<String, dynamic> _$CategoryStatRowToJson(_CategoryStatRow instance) =>
    <String, dynamic>{
      'categoryId': instance.categoryId,
      'categoryName': instance.categoryName,
      'color': instance.color,
      'amount': instance.amount,
      'currency': instance.currency,
    };

_MonthlyTrendRow _$MonthlyTrendRowFromJson(Map<String, dynamic> json) =>
    _MonthlyTrendRow(
      month: json['month'] as String,
      income: json['income'] as String? ?? '0',
      expense: json['expense'] as String? ?? '0',
    );

Map<String, dynamic> _$MonthlyTrendRowToJson(_MonthlyTrendRow instance) =>
    <String, dynamic>{
      'month': instance.month,
      'income': instance.income,
      'expense': instance.expense,
    };

_AssetTrendPoint _$AssetTrendPointFromJson(Map<String, dynamic> json) =>
    _AssetTrendPoint(
      date: json['date'] as String,
      accountId: json['accountId'] as String,
      balance: json['balance'] as String? ?? '0',
    );

Map<String, dynamic> _$AssetTrendPointToJson(_AssetTrendPoint instance) =>
    <String, dynamic>{
      'date': instance.date,
      'accountId': instance.accountId,
      'balance': instance.balance,
    };

_SankeyFlowRow _$SankeyFlowRowFromJson(Map<String, dynamic> json) =>
    _SankeyFlowRow(
      source: json['source'] as String,
      target: json['target'] as String,
      value: json['value'] as String? ?? '0',
    );

Map<String, dynamic> _$SankeyFlowRowToJson(_SankeyFlowRow instance) =>
    <String, dynamic>{
      'source': instance.source,
      'target': instance.target,
      'value': instance.value,
    };

_HeatmapDayRow _$HeatmapDayRowFromJson(Map<String, dynamic> json) =>
    _HeatmapDayRow(
      date: json['date'] as String,
      count: (json['count'] as num?)?.toInt() ?? 0,
      amount: json['amount'] as String? ?? '0',
    );

Map<String, dynamic> _$HeatmapDayRowToJson(_HeatmapDayRow instance) =>
    <String, dynamic>{
      'date': instance.date,
      'count': instance.count,
      'amount': instance.amount,
    };

_AmountsQueryRow _$AmountsQueryRowFromJson(Map<String, dynamic> json) =>
    _AmountsQueryRow(
      dimensionId: json['dimensionId'] as String,
      dimensionName: json['dimensionName'] as String,
      totalIncome: json['totalIncome'] as String? ?? '0',
      totalExpense: json['totalExpense'] as String? ?? '0',
      net: json['net'] as String? ?? '0',
      transactionCount: (json['transactionCount'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$AmountsQueryRowToJson(_AmountsQueryRow instance) =>
    <String, dynamic>{
      'dimensionId': instance.dimensionId,
      'dimensionName': instance.dimensionName,
      'totalIncome': instance.totalIncome,
      'totalExpense': instance.totalExpense,
      'net': instance.net,
      'transactionCount': instance.transactionCount,
    };

_ExplorerSettings _$ExplorerSettingsFromJson(Map<String, dynamic> json) =>
    _ExplorerSettings(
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
      tagIds: (json['tagIds'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      type: $enumDecodeNullable(_$TransactionTypeEnumMap, json['type']),
      isFavorite: json['favorite'] as bool?,
      isPinned: json['pinned'] as bool?,
      isShared: json['shared'] as bool?,
      accountScope: (json['accountScope'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$ExplorerSettingsToJson(_ExplorerSettings instance) =>
    <String, dynamic>{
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

_ExplorerCreate _$ExplorerCreateFromJson(Map<String, dynamic> json) =>
    _ExplorerCreate(
      name: json['name'] as String,
      settingsJson: json['settingsJson'] as String,
      displayOrder: (json['displayOrder'] as num).toInt(),
    );

Map<String, dynamic> _$ExplorerCreateToJson(_ExplorerCreate instance) =>
    <String, dynamic>{
      'name': instance.name,
      'settingsJson': instance.settingsJson,
      'displayOrder': instance.displayOrder,
    };

_ExplorerUpdate _$ExplorerUpdateFromJson(Map<String, dynamic> json) =>
    _ExplorerUpdate(
      name: json['name'] as String?,
      settingsJson: json['settingsJson'] as String?,
      displayOrder: (json['displayOrder'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ExplorerUpdateToJson(_ExplorerUpdate instance) =>
    <String, dynamic>{
      'name': instance.name,
      'settingsJson': instance.settingsJson,
      'displayOrder': instance.displayOrder,
    };

_ExplorerOut _$ExplorerOutFromJson(Map<String, dynamic> json) => _ExplorerOut(
  id: json['id'] as String,
  name: json['name'] as String,
  settingsJson: json['settingsJson'] as String,
  displayOrder: (json['displayOrder'] as num).toInt(),
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
);

Map<String, dynamic> _$ExplorerOutToJson(_ExplorerOut instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'settingsJson': instance.settingsJson,
      'displayOrder': instance.displayOrder,
      'createdAt': apiDateTimeOrNull(instance.createdAt),
      'updatedAt': apiDateTimeOrNull(instance.updatedAt),
    };

_FormatPreferences _$FormatPreferencesFromJson(
  Map<String, dynamic> json,
) => _FormatPreferences(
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

Map<String, dynamic> _$FormatPreferencesToJson(_FormatPreferences instance) =>
    <String, dynamic>{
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

_JsonRpcRequest _$JsonRpcRequestFromJson(Map<String, dynamic> json) =>
    _JsonRpcRequest(
      jsonrpc: json['jsonrpc'] as String? ?? '2.0',
      id: json['id'],
      method: json['method'] as String,
      params: json['params'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$JsonRpcRequestToJson(_JsonRpcRequest instance) =>
    <String, dynamic>{
      'jsonrpc': instance.jsonrpc,
      'id': ?instance.id,
      'method': instance.method,
      'params': ?instance.params,
    };

_JsonRpcError _$JsonRpcErrorFromJson(Map<String, dynamic> json) =>
    _JsonRpcError(
      code: (json['code'] as num).toInt(),
      message: json['message'] as String,
      data: json['data'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$JsonRpcErrorToJson(_JsonRpcError instance) =>
    <String, dynamic>{
      'code': instance.code,
      'message': instance.message,
      'data': instance.data,
    };

_JsonRpcResponse _$JsonRpcResponseFromJson(Map<String, dynamic> json) =>
    _JsonRpcResponse(
      jsonrpc: json['jsonrpc'] as String? ?? '2.0',
      id: json['id'],
      result: json['result'] as Map<String, dynamic>?,
      error: json['error'] == null
          ? null
          : JsonRpcError.fromJson(json['error'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$JsonRpcResponseToJson(_JsonRpcResponse instance) =>
    <String, dynamic>{
      'jsonrpc': instance.jsonrpc,
      'id': instance.id,
      'result': instance.result,
      'error': instance.error,
    };
