// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_tracker_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TrackedSubscriptionCreate _$TrackedSubscriptionCreateFromJson(
  Map<String, dynamic> json,
) => _TrackedSubscriptionCreate(
  name: json['name'] as String,
  provider: json['provider'] as String? ?? '',
  url: json['url'] as String?,
  icon: json['icon'] as String?,
  category: json['category'] as String,
  amount: _doubleFromJson(json['amount']),
  currency: json['currency'] as String,
  billingCycle: json['billingCycle'] as String,
  customDays: (json['customDays'] as num?)?.toInt(),
  nextBilling: calendarDateFromJson(json['nextBilling']),
  startedAt: calendarDateFromJson(json['startedAt']),
  autoRenew: json['autoRenew'] as bool? ?? true,
  paymentMethod: json['paymentMethod'] as String?,
  contractDuration: json['contractDuration'] as String? ?? '',
  cancelBy: nullableCalendarDateFromJson(json['cancelBy']),
  notes: json['notes'] as String? ?? '',
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  visibility:
      $enumDecodeNullable(
        _$SubscriptionVisibilityEnumMap,
        json['visibility'],
        unknownValue: SubscriptionVisibility.home,
      ) ??
      SubscriptionVisibility.home,
);

Map<String, dynamic> _$TrackedSubscriptionCreateToJson(
  _TrackedSubscriptionCreate instance,
) => <String, dynamic>{
  'name': instance.name,
  'provider': instance.provider,
  'url': instance.url,
  'icon': instance.icon,
  'category': instance.category,
  'amount': _doubleToJson(instance.amount),
  'currency': instance.currency,
  'billingCycle': instance.billingCycle,
  'customDays': instance.customDays,
  'nextBilling': calendarDateToJson(instance.nextBilling),
  'startedAt': calendarDateToJson(instance.startedAt),
  'autoRenew': instance.autoRenew,
  'paymentMethod': instance.paymentMethod,
  'contractDuration': instance.contractDuration,
  'cancelBy': nullableCalendarDateToJson(instance.cancelBy),
  'notes': instance.notes,
  'tags': instance.tags,
  'visibility': _$SubscriptionVisibilityEnumMap[instance.visibility]!,
};

const _$SubscriptionVisibilityEnumMap = {
  SubscriptionVisibility.home: 'home',
  SubscriptionVisibility.hidden: 'hidden',
};

_TrackedSubscriptionUpdate _$TrackedSubscriptionUpdateFromJson(
  Map<String, dynamic> json,
) => _TrackedSubscriptionUpdate(
  name: json['name'] as String?,
  provider: json['provider'] as String?,
  url: json['url'] as String?,
  clearUrl: json['clearUrl'] as bool?,
  icon: json['icon'] as String?,
  clearIcon: json['clearIcon'] as bool?,
  category: json['category'] as String?,
  amount: _nullableDoubleFromJson(json['amount']),
  currency: json['currency'] as String?,
  billingCycle: json['billingCycle'] as String?,
  customDays: (json['customDays'] as num?)?.toInt(),
  clearCustomDays: json['clearCustomDays'] as bool?,
  nextBilling: nullableCalendarDateFromJson(json['nextBilling']),
  startedAt: nullableCalendarDateFromJson(json['startedAt']),
  autoRenew: json['autoRenew'] as bool?,
  paymentMethod: json['paymentMethod'] as String?,
  clearPaymentMethod: json['clearPaymentMethod'] as bool?,
  contractDuration: json['contractDuration'] as String?,
  cancelBy: nullableCalendarDateFromJson(json['cancelBy']),
  clearCancelBy: json['clearCancelBy'] as bool?,
  notes: json['notes'] as String?,
  tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
  visibility: $enumDecodeNullable(
    _$SubscriptionVisibilityEnumMap,
    json['visibility'],
    unknownValue: SubscriptionVisibility.home,
  ),
);

Map<String, dynamic> _$TrackedSubscriptionUpdateToJson(
  _TrackedSubscriptionUpdate instance,
) => <String, dynamic>{
  'name': ?instance.name,
  'provider': ?instance.provider,
  'url': ?instance.url,
  'clearUrl': ?instance.clearUrl,
  'icon': ?instance.icon,
  'clearIcon': ?instance.clearIcon,
  'category': ?instance.category,
  'amount': ?_nullableDoubleToJson(instance.amount),
  'currency': ?instance.currency,
  'billingCycle': ?instance.billingCycle,
  'customDays': ?instance.customDays,
  'clearCustomDays': ?instance.clearCustomDays,
  'nextBilling': ?nullableCalendarDateToJson(instance.nextBilling),
  'startedAt': ?nullableCalendarDateToJson(instance.startedAt),
  'autoRenew': ?instance.autoRenew,
  'paymentMethod': ?instance.paymentMethod,
  'clearPaymentMethod': ?instance.clearPaymentMethod,
  'contractDuration': ?instance.contractDuration,
  'cancelBy': ?nullableCalendarDateToJson(instance.cancelBy),
  'clearCancelBy': ?instance.clearCancelBy,
  'notes': ?instance.notes,
  'tags': ?instance.tags,
  'visibility': ?_$SubscriptionVisibilityEnumMap[instance.visibility],
};

_TrackedSubscriptionOut _$TrackedSubscriptionOutFromJson(
  Map<String, dynamic> json,
) => _TrackedSubscriptionOut(
  id: json['id'] as String,
  name: json['name'] as String,
  provider: json['provider'] as String? ?? '',
  url: json['url'] as String?,
  icon: json['icon'] as String?,
  category: json['category'] as String,
  amount: _doubleFromJson(json['amount']),
  currency: json['currency'] as String? ?? 'USD',
  billingCycle: json['billingCycle'] as String? ?? 'monthly',
  customDays: (json['customDays'] as num?)?.toInt(),
  nextBilling: calendarDateFromJson(json['nextBilling']),
  startedAt: calendarDateFromJson(json['startedAt']),
  cancelledAt: _nullableDateTimeFromJsonLocal(json['cancelledAt']),
  pausedAt: _nullableDateTimeFromJsonLocal(json['pausedAt']),
  pausedUntil: nullableCalendarDateFromJson(json['pausedUntil']),
  isPaused: json['isPaused'] as bool? ?? false,
  autoRenew: json['autoRenew'] as bool? ?? true,
  paymentMethod: json['paymentMethod'] as String?,
  contractDuration: json['contractDuration'] as String? ?? '',
  cancelBy: nullableCalendarDateFromJson(json['cancelBy']),
  notes: json['notes'] as String? ?? '',
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  visibility:
      $enumDecodeNullable(
        _$SubscriptionVisibilityEnumMap,
        json['visibility'],
        unknownValue: SubscriptionVisibility.home,
      ) ??
      SubscriptionVisibility.home,
  monthlyAmount: json['monthlyAmount'] == null
      ? 0
      : _doubleFromJson(json['monthlyAmount']),
  createdAt: _nullableDateTimeFromJsonLocal(json['createdAt']),
  updatedAt: _nullableDateTimeFromJsonLocal(json['updatedAt']),
);

Map<String, dynamic> _$TrackedSubscriptionOutToJson(
  _TrackedSubscriptionOut instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'provider': instance.provider,
  'url': instance.url,
  'icon': instance.icon,
  'category': instance.category,
  'amount': _doubleToJson(instance.amount),
  'currency': instance.currency,
  'billingCycle': instance.billingCycle,
  'customDays': instance.customDays,
  'nextBilling': calendarDateToJson(instance.nextBilling),
  'startedAt': calendarDateToJson(instance.startedAt),
  'cancelledAt': apiDateTimeOrNull(instance.cancelledAt),
  'pausedAt': apiDateTimeOrNull(instance.pausedAt),
  'pausedUntil': nullableCalendarDateToJson(instance.pausedUntil),
  'isPaused': instance.isPaused,
  'autoRenew': instance.autoRenew,
  'paymentMethod': instance.paymentMethod,
  'contractDuration': instance.contractDuration,
  'cancelBy': nullableCalendarDateToJson(instance.cancelBy),
  'notes': instance.notes,
  'tags': instance.tags,
  'visibility': _$SubscriptionVisibilityEnumMap[instance.visibility]!,
  'monthlyAmount': _doubleToJson(instance.monthlyAmount),
  'createdAt': apiDateTimeOrNull(instance.createdAt),
  'updatedAt': apiDateTimeOrNull(instance.updatedAt),
};

_TrackedSubscriptionPauseInput _$TrackedSubscriptionPauseInputFromJson(
  Map<String, dynamic> json,
) => _TrackedSubscriptionPauseInput(
  pauseUntil: nullableCalendarDateFromJson(json['pauseUntil']),
);

Map<String, dynamic> _$TrackedSubscriptionPauseInputToJson(
  _TrackedSubscriptionPauseInput instance,
) => <String, dynamic>{
  'pauseUntil': ?nullableCalendarDateToJson(instance.pauseUntil),
};

_PaginatedSubscriptions _$PaginatedSubscriptionsFromJson(
  Map<String, dynamic> json,
) => _PaginatedSubscriptions(
  data:
      (json['data'] as List<dynamic>?)
          ?.map(
            (e) => TrackedSubscriptionOut.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <TrackedSubscriptionOut>[],
  total: (json['total'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$PaginatedSubscriptionsToJson(
  _PaginatedSubscriptions instance,
) => <String, dynamic>{'data': instance.data, 'total': instance.total};

_SubscriptionTrackerStats _$SubscriptionTrackerStatsFromJson(
  Map<String, dynamic> json,
) => _SubscriptionTrackerStats(
  monthlyTotal: json['monthlyTotal'] == null
      ? 0
      : _doubleFromJson(json['monthlyTotal']),
  yearlyTotal: json['yearlyTotal'] == null
      ? 0
      : _doubleFromJson(json['yearlyTotal']),
  primaryCurrency: json['primaryCurrency'] as String?,
  lastMonthTotal: json['lastMonthTotal'] == null
      ? 0
      : _doubleFromJson(json['lastMonthTotal']),
  nextPayment: json['nextPayment'] == null
      ? null
      : TrackedSubscriptionOut.fromJson(
          json['nextPayment'] as Map<String, dynamic>,
        ),
  byCategory:
      (json['byCategory'] as List<dynamic>?)
          ?.map((e) => CategoryTotal.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CategoryTotal>[],
  byCurrency:
      (json['byCurrency'] as List<dynamic>?)
          ?.map((e) => CurrencyTotal.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CurrencyTotal>[],
  activeCount: (json['activeCount'] as num?)?.toInt() ?? 0,
  cancelledCount: (json['cancelledCount'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$SubscriptionTrackerStatsToJson(
  _SubscriptionTrackerStats instance,
) => <String, dynamic>{
  'monthlyTotal': _doubleToJson(instance.monthlyTotal),
  'yearlyTotal': _doubleToJson(instance.yearlyTotal),
  'primaryCurrency': instance.primaryCurrency,
  'lastMonthTotal': _doubleToJson(instance.lastMonthTotal),
  'nextPayment': instance.nextPayment?.toJson(),
  'byCategory': instance.byCategory.map((e) => e.toJson()).toList(),
  'byCurrency': instance.byCurrency.map((e) => e.toJson()).toList(),
  'activeCount': instance.activeCount,
  'cancelledCount': instance.cancelledCount,
};

_CategoryTotal _$CategoryTotalFromJson(Map<String, dynamic> json) =>
    _CategoryTotal(
      category: json['category'] as String,
      currency: json['currency'] as String? ?? '',
      monthlyTotal: json['monthlyTotal'] == null
          ? 0
          : _doubleFromJson(json['monthlyTotal']),
      count: (json['count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$CategoryTotalToJson(_CategoryTotal instance) =>
    <String, dynamic>{
      'category': instance.category,
      'currency': instance.currency,
      'monthlyTotal': _doubleToJson(instance.monthlyTotal),
      'count': instance.count,
    };

_CurrencyTotal _$CurrencyTotalFromJson(Map<String, dynamic> json) =>
    _CurrencyTotal(
      currency: json['currency'] as String,
      monthlyTotal: json['monthlyTotal'] == null
          ? 0
          : _doubleFromJson(json['monthlyTotal']),
      yearlyTotal: _nullableDoubleFromJson(json['yearlyTotal']),
      lastMonthTotal: _nullableDoubleFromJson(json['lastMonthTotal']),
      count: (json['count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$CurrencyTotalToJson(_CurrencyTotal instance) =>
    <String, dynamic>{
      'currency': instance.currency,
      'monthlyTotal': _doubleToJson(instance.monthlyTotal),
      'yearlyTotal': _nullableDoubleToJson(instance.yearlyTotal),
      'lastMonthTotal': _nullableDoubleToJson(instance.lastMonthTotal),
      'count': instance.count,
    };

_MonthlySpend _$MonthlySpendFromJson(Map<String, dynamic> json) =>
    _MonthlySpend(
      month: json['month'] as String,
      total: json['total'] == null ? 0 : _doubleFromJson(json['total']),
      byCurrency:
          (json['byCurrency'] as List<dynamic>?)
              ?.map(
                (e) => MonthlySpendAmount.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <MonthlySpendAmount>[],
    );

Map<String, dynamic> _$MonthlySpendToJson(_MonthlySpend instance) =>
    <String, dynamic>{
      'month': instance.month,
      'total': _doubleToJson(instance.total),
      'byCurrency': instance.byCurrency.map((e) => e.toJson()).toList(),
    };

_MonthlySpendAmount _$MonthlySpendAmountFromJson(Map<String, dynamic> json) =>
    _MonthlySpendAmount(
      currency: json['currency'] as String,
      total: json['total'] == null ? 0 : _doubleFromJson(json['total']),
    );

Map<String, dynamic> _$MonthlySpendAmountToJson(_MonthlySpendAmount instance) =>
    <String, dynamic>{
      'currency': instance.currency,
      'total': _doubleToJson(instance.total),
    };

_SubscriptionRenewalForecast _$SubscriptionRenewalForecastFromJson(
  Map<String, dynamic> json,
) => _SubscriptionRenewalForecast(
  nextBilling: nullableCalendarDateFromJson(json['nextBilling']),
  daysUntil: (json['daysUntil'] as num?)?.toInt() ?? 0,
  monthlyAmount: json['monthlyAmount'] == null
      ? 0
      : _doubleFromJson(json['monthlyAmount']),
  annualizedAmount: json['annualizedAmount'] == null
      ? 0
      : _doubleFromJson(json['annualizedAmount']),
  currency: json['currency'] as String?,
);

Map<String, dynamic> _$SubscriptionRenewalForecastToJson(
  _SubscriptionRenewalForecast instance,
) => <String, dynamic>{
  'nextBilling': nullableCalendarDateToJson(instance.nextBilling),
  'daysUntil': instance.daysUntil,
  'monthlyAmount': _doubleToJson(instance.monthlyAmount),
  'annualizedAmount': _doubleToJson(instance.annualizedAmount),
  'currency': instance.currency,
};

_SubscriptionPriceEventOut _$SubscriptionPriceEventOutFromJson(
  Map<String, dynamic> json,
) => _SubscriptionPriceEventOut(
  id: json['id'] as String,
  amount: json['amount'] == null ? 0 : _doubleFromJson(json['amount']),
  currency: json['currency'] as String? ?? 'USD',
  billingCycle: json['billingCycle'] as String? ?? 'monthly',
  customDays: (json['customDays'] as num?)?.toInt(),
  createdAt: _nullableDateTimeFromJsonLocal(json['createdAt']),
);

Map<String, dynamic> _$SubscriptionPriceEventOutToJson(
  _SubscriptionPriceEventOut instance,
) => <String, dynamic>{
  'id': instance.id,
  'amount': _doubleToJson(instance.amount),
  'currency': instance.currency,
  'billingCycle': instance.billingCycle,
  'customDays': instance.customDays,
  'createdAt': apiDateTimeOrNull(instance.createdAt),
};

_SubscriptionActivityEventOut _$SubscriptionActivityEventOutFromJson(
  Map<String, dynamic> json,
) => _SubscriptionActivityEventOut(
  id: json['id'] as String,
  eventType: json['eventType'] as String,
  message: json['message'] as String? ?? '',
  metadata: json['metadata'] == null
      ? const <String, dynamic>{}
      : _activityMetadataFromJson(json['metadata']),
  createdAt: _nullableDateTimeFromJsonLocal(json['createdAt']),
);

Map<String, dynamic> _$SubscriptionActivityEventOutToJson(
  _SubscriptionActivityEventOut instance,
) => <String, dynamic>{
  'id': instance.id,
  'eventType': instance.eventType,
  'message': instance.message,
  'metadata': _activityMetadataToJson(instance.metadata),
  'createdAt': apiDateTimeOrNull(instance.createdAt),
};

_SubscriptionDetailInsights _$SubscriptionDetailInsightsFromJson(
  Map<String, dynamic> json,
) => _SubscriptionDetailInsights(
  renewalForecast: json['renewalForecast'] == null
      ? const SubscriptionRenewalForecast()
      : SubscriptionRenewalForecast.fromJson(
          json['renewalForecast'] as Map<String, dynamic>,
        ),
  cancelReminder: nullableCalendarDateFromJson(json['cancelReminder']),
  paymentHealth: json['paymentHealth'] as String? ?? '',
  documents: json['documents'] == null
      ? const SubscriptionDocumentsSummary()
      : SubscriptionDocumentsSummary.fromJson(
          json['documents'] as Map<String, dynamic>,
        ),
  priceHistory:
      (json['priceHistory'] as List<dynamic>?)
          ?.map(
            (e) =>
                SubscriptionPriceEventOut.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <SubscriptionPriceEventOut>[],
  activity:
      (json['activity'] as List<dynamic>?)
          ?.map(
            (e) => SubscriptionActivityEventOut.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList() ??
      const <SubscriptionActivityEventOut>[],
);

Map<String, dynamic> _$SubscriptionDetailInsightsToJson(
  _SubscriptionDetailInsights instance,
) => <String, dynamic>{
  'renewalForecast': instance.renewalForecast,
  'cancelReminder': nullableCalendarDateToJson(instance.cancelReminder),
  'paymentHealth': instance.paymentHealth,
  'documents': instance.documents,
  'priceHistory': instance.priceHistory,
  'activity': instance.activity,
};

_SubscriptionDocumentOut _$SubscriptionDocumentOutFromJson(
  Map<String, dynamic> json,
) => _SubscriptionDocumentOut(
  id: json['id'] as String,
  title: json['title'] as String,
  documentType: json['documentType'] as String? ?? 'document',
  url: json['url'] as String?,
  documentDate: nullableCalendarDateFromJson(json['documentDate']),
  notes: json['notes'] as String? ?? '',
);

Map<String, dynamic> _$SubscriptionDocumentOutToJson(
  _SubscriptionDocumentOut instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'documentType': instance.documentType,
  'url': instance.url,
  'documentDate': nullableCalendarDateToJson(instance.documentDate),
  'notes': instance.notes,
};

_SubscriptionDocumentCreate _$SubscriptionDocumentCreateFromJson(
  Map<String, dynamic> json,
) => _SubscriptionDocumentCreate(
  title: json['title'] as String,
  documentType: json['documentType'] as String? ?? 'document',
  url: json['url'] as String?,
  documentDate: nullableCalendarDateFromJson(json['documentDate']),
  notes: json['notes'] as String? ?? '',
);

Map<String, dynamic> _$SubscriptionDocumentCreateToJson(
  _SubscriptionDocumentCreate instance,
) => <String, dynamic>{
  'title': instance.title,
  'documentType': instance.documentType,
  'url': instance.url,
  'documentDate': nullableCalendarDateToJson(instance.documentDate),
  'notes': instance.notes,
};

_SubscriptionDocumentsSummary _$SubscriptionDocumentsSummaryFromJson(
  Map<String, dynamic> json,
) => _SubscriptionDocumentsSummary(
  count: (json['count'] as num?)?.toInt() ?? 0,
  latest: json['latest'] == null
      ? null
      : SubscriptionDocumentOut.fromJson(
          json['latest'] as Map<String, dynamic>,
        ),
  documents:
      (json['documents'] as List<dynamic>?)
          ?.map(
            (e) => SubscriptionDocumentOut.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <SubscriptionDocumentOut>[],
);

Map<String, dynamic> _$SubscriptionDocumentsSummaryToJson(
  _SubscriptionDocumentsSummary instance,
) => <String, dynamic>{
  'count': instance.count,
  'latest': instance.latest,
  'documents': instance.documents,
};

_SubscriptionRadarBucket _$SubscriptionRadarBucketFromJson(
  Map<String, dynamic> json,
) => _SubscriptionRadarBucket(
  days: (json['days'] as num?)?.toInt() ?? 0,
  count: (json['count'] as num?)?.toInt() ?? 0,
  byCurrency:
      (json['byCurrency'] as List<dynamic>?)
          ?.map((e) => CurrencyTotal.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CurrencyTotal>[],
);

Map<String, dynamic> _$SubscriptionRadarBucketToJson(
  _SubscriptionRadarBucket instance,
) => <String, dynamic>{
  'days': instance.days,
  'count': instance.count,
  'byCurrency': instance.byCurrency,
};

_SubscriptionPaymentExposure _$SubscriptionPaymentExposureFromJson(
  Map<String, dynamic> json,
) => _SubscriptionPaymentExposure(
  method: json['method'] as String? ?? '',
  count: (json['count'] as num?)?.toInt() ?? 0,
  monthlyTotal: json['monthlyTotal'] == null
      ? 0
      : _doubleFromJson(json['monthlyTotal']),
  percent: json['percent'] == null ? 0 : _doubleFromJson(json['percent']),
);

Map<String, dynamic> _$SubscriptionPaymentExposureToJson(
  _SubscriptionPaymentExposure instance,
) => <String, dynamic>{
  'method': instance.method,
  'count': instance.count,
  'monthlyTotal': _doubleToJson(instance.monthlyTotal),
  'percent': _doubleToJson(instance.percent),
};

_SubscriptionSavingsOpportunity _$SubscriptionSavingsOpportunityFromJson(
  Map<String, dynamic> json,
) => _SubscriptionSavingsOpportunity(
  key: json['key'] as String? ?? '',
  label: json['label'] as String? ?? '',
  estimatedAnnual: json['estimatedAnnual'] == null
      ? 0
      : _doubleFromJson(json['estimatedAnnual']),
  subscriptionId: json['subscriptionId'] as String?,
);

Map<String, dynamic> _$SubscriptionSavingsOpportunityToJson(
  _SubscriptionSavingsOpportunity instance,
) => <String, dynamic>{
  'key': instance.key,
  'label': instance.label,
  'estimatedAnnual': _doubleToJson(instance.estimatedAnnual),
  'subscriptionId': instance.subscriptionId,
};

_SubscriptionContractEndingOut _$SubscriptionContractEndingOutFromJson(
  Map<String, dynamic> json,
) => _SubscriptionContractEndingOut(
  id: json['id'] as String,
  name: json['name'] as String,
  provider: json['provider'] as String? ?? '',
  url: json['url'] as String?,
  icon: json['icon'] as String?,
  category: json['category'] as String,
  amount: _doubleFromJson(json['amount']),
  currency: json['currency'] as String? ?? 'USD',
  billingCycle: json['billingCycle'] as String? ?? 'monthly',
  customDays: (json['customDays'] as num?)?.toInt(),
  nextBilling: calendarDateFromJson(json['nextBilling']),
  startedAt: calendarDateFromJson(json['startedAt']),
  cancelledAt: _nullableDateTimeFromJsonLocal(json['cancelledAt']),
  pausedAt: _nullableDateTimeFromJsonLocal(json['pausedAt']),
  pausedUntil: nullableCalendarDateFromJson(json['pausedUntil']),
  isPaused: json['isPaused'] as bool? ?? false,
  autoRenew: json['autoRenew'] as bool? ?? true,
  paymentMethod: json['paymentMethod'] as String?,
  contractDuration: json['contractDuration'] as String? ?? '',
  cancelBy: nullableCalendarDateFromJson(json['cancelBy']),
  notes: json['notes'] as String? ?? '',
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  visibility:
      $enumDecodeNullable(
        _$SubscriptionVisibilityEnumMap,
        json['visibility'],
        unknownValue: SubscriptionVisibility.home,
      ) ??
      SubscriptionVisibility.home,
  monthlyAmount: json['monthlyAmount'] == null
      ? 0
      : _doubleFromJson(json['monthlyAmount']),
  createdAt: _nullableDateTimeFromJsonLocal(json['createdAt']),
  updatedAt: _nullableDateTimeFromJsonLocal(json['updatedAt']),
  contractEndDate: nullableCalendarDateFromJson(json['contractEndDate']),
);

Map<String, dynamic> _$SubscriptionContractEndingOutToJson(
  _SubscriptionContractEndingOut instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'provider': instance.provider,
  'url': instance.url,
  'icon': instance.icon,
  'category': instance.category,
  'amount': _doubleToJson(instance.amount),
  'currency': instance.currency,
  'billingCycle': instance.billingCycle,
  'customDays': instance.customDays,
  'nextBilling': calendarDateToJson(instance.nextBilling),
  'startedAt': calendarDateToJson(instance.startedAt),
  'cancelledAt': apiDateTimeOrNull(instance.cancelledAt),
  'pausedAt': apiDateTimeOrNull(instance.pausedAt),
  'pausedUntil': nullableCalendarDateToJson(instance.pausedUntil),
  'isPaused': instance.isPaused,
  'autoRenew': instance.autoRenew,
  'paymentMethod': instance.paymentMethod,
  'contractDuration': instance.contractDuration,
  'cancelBy': nullableCalendarDateToJson(instance.cancelBy),
  'notes': instance.notes,
  'tags': instance.tags,
  'visibility': _$SubscriptionVisibilityEnumMap[instance.visibility]!,
  'monthlyAmount': _doubleToJson(instance.monthlyAmount),
  'createdAt': apiDateTimeOrNull(instance.createdAt),
  'updatedAt': apiDateTimeOrNull(instance.updatedAt),
  'contractEndDate': nullableCalendarDateToJson(instance.contractEndDate),
};

_SubscriptionDashboardInsights _$SubscriptionDashboardInsightsFromJson(
  Map<String, dynamic> json,
) => _SubscriptionDashboardInsights(
  renewalRadar:
      (json['renewalRadar'] as List<dynamic>?)
          ?.map(
            (e) => SubscriptionRadarBucket.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <SubscriptionRadarBucket>[],
  spendTrend:
      (json['spendTrend'] as List<dynamic>?)
          ?.map((e) => MonthlySpend.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <MonthlySpend>[],
  paymentExposure:
      (json['paymentExposure'] as List<dynamic>?)
          ?.map(
            (e) =>
                SubscriptionPaymentExposure.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <SubscriptionPaymentExposure>[],
  savingsOpportunities:
      (json['savingsOpportunities'] as List<dynamic>?)
          ?.map(
            (e) => SubscriptionSavingsOpportunity.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList() ??
      const <SubscriptionSavingsOpportunity>[],
  cancellationDeadlines:
      (json['cancellationDeadlines'] as List<dynamic>?)
          ?.map(
            (e) => TrackedSubscriptionOut.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <TrackedSubscriptionOut>[],
  contractsEnding:
      (json['contractsEnding'] as List<dynamic>?)
          ?.map(
            (e) => SubscriptionContractEndingOut.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList() ??
      const <SubscriptionContractEndingOut>[],
  pausedSubscriptions:
      (json['pausedSubscriptions'] as List<dynamic>?)
          ?.map(
            (e) => TrackedSubscriptionOut.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <TrackedSubscriptionOut>[],
);

Map<String, dynamic> _$SubscriptionDashboardInsightsToJson(
  _SubscriptionDashboardInsights instance,
) => <String, dynamic>{
  'renewalRadar': instance.renewalRadar,
  'spendTrend': instance.spendTrend,
  'paymentExposure': instance.paymentExposure,
  'savingsOpportunities': instance.savingsOpportunities,
  'cancellationDeadlines': instance.cancellationDeadlines,
  'contractsEnding': instance.contractsEnding,
  'pausedSubscriptions': instance.pausedSubscriptions,
};

_SubscriptionCalendarOut _$SubscriptionCalendarOutFromJson(
  Map<String, dynamic> json,
) => _SubscriptionCalendarOut(
  days:
      (json['days'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(
          k,
          (e as List<dynamic>)
              .map(
                (e) =>
                    TrackedSubscriptionOut.fromJson(e as Map<String, dynamic>),
              )
              .toList(),
        ),
      ) ??
      const <String, List<TrackedSubscriptionOut>>{},
);

Map<String, dynamic> _$SubscriptionCalendarOutToJson(
  _SubscriptionCalendarOut instance,
) => <String, dynamic>{'days': instance.days};

_ManagedCategory _$ManagedCategoryFromJson(Map<String, dynamic> json) =>
    _ManagedCategory(
      name: json['name'] as String,
      count: (json['count'] as num?)?.toInt() ?? 0,
      isCustom: json['isCustom'] as bool? ?? false,
      color: json['color'] as String? ?? '',
    );

Map<String, dynamic> _$ManagedCategoryToJson(_ManagedCategory instance) =>
    <String, dynamic>{
      'name': instance.name,
      'count': instance.count,
      'isCustom': instance.isCustom,
      'color': instance.color,
    };

_BudgetStatusOut _$BudgetStatusOutFromJson(Map<String, dynamic> json) =>
    _BudgetStatusOut(
      set: json['set'] as bool? ?? false,
      limit: json['limit'] == null ? 0 : _doubleFromJson(json['limit']),
      currency: json['currency'] as String? ?? 'USD',
      spent: json['spent'] == null ? 0 : _doubleFromJson(json['spent']),
      excludedCurrencies:
          (json['excludedCurrencies'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$BudgetStatusOutToJson(_BudgetStatusOut instance) =>
    <String, dynamic>{
      'set': instance.set,
      'limit': _doubleToJson(instance.limit),
      'currency': instance.currency,
      'spent': _doubleToJson(instance.spent),
      'excludedCurrencies': instance.excludedCurrencies,
    };

_BudgetsStatusOut _$BudgetsStatusOutFromJson(Map<String, dynamic> json) =>
    _BudgetsStatusOut(
      budgets:
          (json['budgets'] as List<dynamic>?)
              ?.map((e) => BudgetStatusOut.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <BudgetStatusOut>[],
    );

Map<String, dynamic> _$BudgetsStatusOutToJson(_BudgetsStatusOut instance) =>
    <String, dynamic>{'budgets': instance.budgets};

_BudgetSetInput _$BudgetSetInputFromJson(Map<String, dynamic> json) =>
    _BudgetSetInput(
      monthlyLimit: _doubleFromJson(json['monthlyLimit']),
      currency: json['currency'] as String,
    );

Map<String, dynamic> _$BudgetSetInputToJson(_BudgetSetInput instance) =>
    <String, dynamic>{
      'monthlyLimit': _doubleToJson(instance.monthlyLimit),
      'currency': instance.currency,
    };

_BudgetsSetInput _$BudgetsSetInputFromJson(Map<String, dynamic> json) =>
    _BudgetsSetInput(
      budgets:
          (json['budgets'] as List<dynamic>?)
              ?.map((e) => BudgetSetInput.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <BudgetSetInput>[],
    );

Map<String, dynamic> _$BudgetsSetInputToJson(_BudgetsSetInput instance) =>
    <String, dynamic>{'budgets': instance.budgets};

_SubscriptionSavedView _$SubscriptionSavedViewFromJson(
  Map<String, dynamic> json,
) => _SubscriptionSavedView(
  key: json['key'] as String,
  label: json['label'] as String,
  search: json['search'] as String? ?? '',
  category: json['category'] as String? ?? '',
  status: json['status'] as String? ?? 'all',
  due: json['due'] as String? ?? '',
  risk: json['risk'] as bool? ?? false,
  sortKey: json['sortKey'] as String? ?? 'nextBilling',
  sortAsc: json['sortAsc'] as bool? ?? true,
);

Map<String, dynamic> _$SubscriptionSavedViewToJson(
  _SubscriptionSavedView instance,
) => <String, dynamic>{
  'key': instance.key,
  'label': instance.label,
  'search': instance.search,
  'category': instance.category,
  'status': instance.status,
  'due': instance.due,
  'risk': instance.risk,
  'sortKey': instance.sortKey,
  'sortAsc': instance.sortAsc,
};

_SubscriptionBulkReminderRequest _$SubscriptionBulkReminderRequestFromJson(
  Map<String, dynamic> json,
) => _SubscriptionBulkReminderRequest(
  subscriptionIds: (json['subscriptionIds'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  reminderAt: _nullableDateTimeFromJsonLocal(json['reminderAt']),
  note: json['note'] as String? ?? '',
);

Map<String, dynamic> _$SubscriptionBulkReminderRequestToJson(
  _SubscriptionBulkReminderRequest instance,
) => <String, dynamic>{
  'subscriptionIds': instance.subscriptionIds,
  'reminderAt': apiDateTimeOrNull(instance.reminderAt),
  'note': instance.note,
};

_SubscriptionBulkReminderResponse _$SubscriptionBulkReminderResponseFromJson(
  Map<String, dynamic> json,
) => _SubscriptionBulkReminderResponse(
  count: (json['count'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$SubscriptionBulkReminderResponseToJson(
  _SubscriptionBulkReminderResponse instance,
) => <String, dynamic>{'count': instance.count};

_SubscriptionExportRequest _$SubscriptionExportRequestFromJson(
  Map<String, dynamic> json,
) => _SubscriptionExportRequest(
  format:
      $enumDecodeNullable(_$SubscriptionExportFormatEnumMap, json['format']) ??
      SubscriptionExportFormat.csv,
  presetKey: json['presetKey'] as String?,
  subscriptionIds:
      (json['subscriptionIds'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  search: json['search'] as String?,
  category: json['category'] as String?,
  status: json['status'] as String?,
  due: json['due'] as String?,
  risk: json['risk'] as bool?,
);

Map<String, dynamic> _$SubscriptionExportRequestToJson(
  _SubscriptionExportRequest instance,
) => <String, dynamic>{
  'format': _$SubscriptionExportFormatEnumMap[instance.format]!,
  'presetKey': instance.presetKey,
  'subscriptionIds': instance.subscriptionIds,
  'search': instance.search,
  'category': instance.category,
  'status': instance.status,
  'due': instance.due,
  'risk': instance.risk,
};

const _$SubscriptionExportFormatEnumMap = {
  SubscriptionExportFormat.csv: 'csv',
  SubscriptionExportFormat.json: 'json',
};

_SubscriptionExportResponse _$SubscriptionExportResponseFromJson(
  Map<String, dynamic> json,
) => _SubscriptionExportResponse(
  filename: json['filename'] as String,
  mimeType: json['mimeType'] as String,
  content: json['content'] as String,
);

Map<String, dynamic> _$SubscriptionExportResponseToJson(
  _SubscriptionExportResponse instance,
) => <String, dynamic>{
  'filename': instance.filename,
  'mimeType': instance.mimeType,
  'content': instance.content,
};

_ImportPreview _$ImportPreviewFromJson(
  Map<String, dynamic> json,
) => _ImportPreview(
  headers:
      (json['headers'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  rows:
      (json['rows'] as List<dynamic>?)
          ?.map((e) => (e as List<dynamic>).map((e) => e as String).toList())
          .toList() ??
      const <List<String>>[],
  totalRows: (json['totalRows'] as num?)?.toInt() ?? 0,
  autoMapping:
      (json['autoMapping'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      const <String, String>{},
);

Map<String, dynamic> _$ImportPreviewToJson(_ImportPreview instance) =>
    <String, dynamic>{
      'headers': instance.headers,
      'rows': instance.rows,
      'totalRows': instance.totalRows,
      'autoMapping': instance.autoMapping,
    };

_ImportError _$ImportErrorFromJson(Map<String, dynamic> json) => _ImportError(
  row: (json['row'] as num).toInt(),
  message: json['message'] as String,
);

Map<String, dynamic> _$ImportErrorToJson(_ImportError instance) =>
    <String, dynamic>{'row': instance.row, 'message': instance.message};

_SubscriptionsImportResult _$SubscriptionsImportResultFromJson(
  Map<String, dynamic> json,
) => _SubscriptionsImportResult(
  created: (json['created'] as num?)?.toInt() ?? 0,
  failed: (json['failed'] as num?)?.toInt() ?? 0,
  errors:
      (json['errors'] as List<dynamic>?)
          ?.map((e) => ImportError.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ImportError>[],
);

Map<String, dynamic> _$SubscriptionsImportResultToJson(
  _SubscriptionsImportResult instance,
) => <String, dynamic>{
  'created': instance.created,
  'failed': instance.failed,
  'errors': instance.errors,
};
