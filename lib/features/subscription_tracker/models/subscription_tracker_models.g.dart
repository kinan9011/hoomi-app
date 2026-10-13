// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_tracker_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TrackedSubscriptionCreateImpl _$$TrackedSubscriptionCreateImplFromJson(
  Map<String, dynamic> json,
) => _$TrackedSubscriptionCreateImpl(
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

Map<String, dynamic> _$$TrackedSubscriptionCreateImplToJson(
  _$TrackedSubscriptionCreateImpl instance,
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

_$TrackedSubscriptionUpdateImpl _$$TrackedSubscriptionUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$TrackedSubscriptionUpdateImpl(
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

Map<String, dynamic> _$$TrackedSubscriptionUpdateImplToJson(
  _$TrackedSubscriptionUpdateImpl instance,
) => <String, dynamic>{
  if (instance.name case final value?) 'name': value,
  if (instance.provider case final value?) 'provider': value,
  if (instance.url case final value?) 'url': value,
  if (instance.clearUrl case final value?) 'clearUrl': value,
  if (instance.icon case final value?) 'icon': value,
  if (instance.clearIcon case final value?) 'clearIcon': value,
  if (instance.category case final value?) 'category': value,
  if (_nullableDoubleToJson(instance.amount) case final value?) 'amount': value,
  if (instance.currency case final value?) 'currency': value,
  if (instance.billingCycle case final value?) 'billingCycle': value,
  if (instance.customDays case final value?) 'customDays': value,
  if (instance.clearCustomDays case final value?) 'clearCustomDays': value,
  if (nullableCalendarDateToJson(instance.nextBilling) case final value?)
    'nextBilling': value,
  if (nullableCalendarDateToJson(instance.startedAt) case final value?)
    'startedAt': value,
  if (instance.autoRenew case final value?) 'autoRenew': value,
  if (instance.paymentMethod case final value?) 'paymentMethod': value,
  if (instance.clearPaymentMethod case final value?)
    'clearPaymentMethod': value,
  if (instance.contractDuration case final value?) 'contractDuration': value,
  if (nullableCalendarDateToJson(instance.cancelBy) case final value?)
    'cancelBy': value,
  if (instance.clearCancelBy case final value?) 'clearCancelBy': value,
  if (instance.notes case final value?) 'notes': value,
  if (instance.tags case final value?) 'tags': value,
  if (_$SubscriptionVisibilityEnumMap[instance.visibility] case final value?)
    'visibility': value,
};

_$TrackedSubscriptionOutImpl _$$TrackedSubscriptionOutImplFromJson(
  Map<String, dynamic> json,
) => _$TrackedSubscriptionOutImpl(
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

Map<String, dynamic> _$$TrackedSubscriptionOutImplToJson(
  _$TrackedSubscriptionOutImpl instance,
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

_$TrackedSubscriptionPauseInputImpl
_$$TrackedSubscriptionPauseInputImplFromJson(Map<String, dynamic> json) =>
    _$TrackedSubscriptionPauseInputImpl(
      pauseUntil: nullableCalendarDateFromJson(json['pauseUntil']),
    );

Map<String, dynamic> _$$TrackedSubscriptionPauseInputImplToJson(
  _$TrackedSubscriptionPauseInputImpl instance,
) => <String, dynamic>{
  if (nullableCalendarDateToJson(instance.pauseUntil) case final value?)
    'pauseUntil': value,
};

_$PaginatedSubscriptionsImpl _$$PaginatedSubscriptionsImplFromJson(
  Map<String, dynamic> json,
) => _$PaginatedSubscriptionsImpl(
  data:
      (json['data'] as List<dynamic>?)
          ?.map(
            (e) => TrackedSubscriptionOut.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <TrackedSubscriptionOut>[],
  total: (json['total'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$PaginatedSubscriptionsImplToJson(
  _$PaginatedSubscriptionsImpl instance,
) => <String, dynamic>{'data': instance.data, 'total': instance.total};

_$SubscriptionTrackerStatsImpl _$$SubscriptionTrackerStatsImplFromJson(
  Map<String, dynamic> json,
) => _$SubscriptionTrackerStatsImpl(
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

Map<String, dynamic> _$$SubscriptionTrackerStatsImplToJson(
  _$SubscriptionTrackerStatsImpl instance,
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

_$CategoryTotalImpl _$$CategoryTotalImplFromJson(Map<String, dynamic> json) =>
    _$CategoryTotalImpl(
      category: json['category'] as String,
      currency: json['currency'] as String? ?? '',
      monthlyTotal: json['monthlyTotal'] == null
          ? 0
          : _doubleFromJson(json['monthlyTotal']),
      count: (json['count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$CategoryTotalImplToJson(_$CategoryTotalImpl instance) =>
    <String, dynamic>{
      'category': instance.category,
      'currency': instance.currency,
      'monthlyTotal': _doubleToJson(instance.monthlyTotal),
      'count': instance.count,
    };

_$CurrencyTotalImpl _$$CurrencyTotalImplFromJson(Map<String, dynamic> json) =>
    _$CurrencyTotalImpl(
      currency: json['currency'] as String,
      monthlyTotal: json['monthlyTotal'] == null
          ? 0
          : _doubleFromJson(json['monthlyTotal']),
      yearlyTotal: _nullableDoubleFromJson(json['yearlyTotal']),
      lastMonthTotal: _nullableDoubleFromJson(json['lastMonthTotal']),
      count: (json['count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$CurrencyTotalImplToJson(_$CurrencyTotalImpl instance) =>
    <String, dynamic>{
      'currency': instance.currency,
      'monthlyTotal': _doubleToJson(instance.monthlyTotal),
      'yearlyTotal': _nullableDoubleToJson(instance.yearlyTotal),
      'lastMonthTotal': _nullableDoubleToJson(instance.lastMonthTotal),
      'count': instance.count,
    };

_$MonthlySpendImpl _$$MonthlySpendImplFromJson(Map<String, dynamic> json) =>
    _$MonthlySpendImpl(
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

Map<String, dynamic> _$$MonthlySpendImplToJson(_$MonthlySpendImpl instance) =>
    <String, dynamic>{
      'month': instance.month,
      'total': _doubleToJson(instance.total),
      'byCurrency': instance.byCurrency.map((e) => e.toJson()).toList(),
    };

_$MonthlySpendAmountImpl _$$MonthlySpendAmountImplFromJson(
  Map<String, dynamic> json,
) => _$MonthlySpendAmountImpl(
  currency: json['currency'] as String,
  total: json['total'] == null ? 0 : _doubleFromJson(json['total']),
);

Map<String, dynamic> _$$MonthlySpendAmountImplToJson(
  _$MonthlySpendAmountImpl instance,
) => <String, dynamic>{
  'currency': instance.currency,
  'total': _doubleToJson(instance.total),
};

_$SubscriptionRenewalForecastImpl _$$SubscriptionRenewalForecastImplFromJson(
  Map<String, dynamic> json,
) => _$SubscriptionRenewalForecastImpl(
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

Map<String, dynamic> _$$SubscriptionRenewalForecastImplToJson(
  _$SubscriptionRenewalForecastImpl instance,
) => <String, dynamic>{
  'nextBilling': nullableCalendarDateToJson(instance.nextBilling),
  'daysUntil': instance.daysUntil,
  'monthlyAmount': _doubleToJson(instance.monthlyAmount),
  'annualizedAmount': _doubleToJson(instance.annualizedAmount),
  'currency': instance.currency,
};

_$SubscriptionPriceEventOutImpl _$$SubscriptionPriceEventOutImplFromJson(
  Map<String, dynamic> json,
) => _$SubscriptionPriceEventOutImpl(
  id: json['id'] as String,
  amount: json['amount'] == null ? 0 : _doubleFromJson(json['amount']),
  currency: json['currency'] as String? ?? 'USD',
  billingCycle: json['billingCycle'] as String? ?? 'monthly',
  customDays: (json['customDays'] as num?)?.toInt(),
  createdAt: _nullableDateTimeFromJsonLocal(json['createdAt']),
);

Map<String, dynamic> _$$SubscriptionPriceEventOutImplToJson(
  _$SubscriptionPriceEventOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'amount': _doubleToJson(instance.amount),
  'currency': instance.currency,
  'billingCycle': instance.billingCycle,
  'customDays': instance.customDays,
  'createdAt': apiDateTimeOrNull(instance.createdAt),
};

_$SubscriptionActivityEventOutImpl _$$SubscriptionActivityEventOutImplFromJson(
  Map<String, dynamic> json,
) => _$SubscriptionActivityEventOutImpl(
  id: json['id'] as String,
  eventType: json['eventType'] as String,
  message: json['message'] as String? ?? '',
  metadata: json['metadata'] == null
      ? const <String, dynamic>{}
      : _activityMetadataFromJson(json['metadata']),
  createdAt: _nullableDateTimeFromJsonLocal(json['createdAt']),
);

Map<String, dynamic> _$$SubscriptionActivityEventOutImplToJson(
  _$SubscriptionActivityEventOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'eventType': instance.eventType,
  'message': instance.message,
  'metadata': _activityMetadataToJson(instance.metadata),
  'createdAt': apiDateTimeOrNull(instance.createdAt),
};

_$SubscriptionDetailInsightsImpl _$$SubscriptionDetailInsightsImplFromJson(
  Map<String, dynamic> json,
) => _$SubscriptionDetailInsightsImpl(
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

Map<String, dynamic> _$$SubscriptionDetailInsightsImplToJson(
  _$SubscriptionDetailInsightsImpl instance,
) => <String, dynamic>{
  'renewalForecast': instance.renewalForecast,
  'cancelReminder': nullableCalendarDateToJson(instance.cancelReminder),
  'paymentHealth': instance.paymentHealth,
  'documents': instance.documents,
  'priceHistory': instance.priceHistory,
  'activity': instance.activity,
};

_$SubscriptionDocumentOutImpl _$$SubscriptionDocumentOutImplFromJson(
  Map<String, dynamic> json,
) => _$SubscriptionDocumentOutImpl(
  id: json['id'] as String,
  title: json['title'] as String,
  documentType: json['documentType'] as String? ?? 'document',
  url: json['url'] as String?,
  documentDate: nullableCalendarDateFromJson(json['documentDate']),
  notes: json['notes'] as String? ?? '',
);

Map<String, dynamic> _$$SubscriptionDocumentOutImplToJson(
  _$SubscriptionDocumentOutImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'documentType': instance.documentType,
  'url': instance.url,
  'documentDate': nullableCalendarDateToJson(instance.documentDate),
  'notes': instance.notes,
};

_$SubscriptionDocumentCreateImpl _$$SubscriptionDocumentCreateImplFromJson(
  Map<String, dynamic> json,
) => _$SubscriptionDocumentCreateImpl(
  title: json['title'] as String,
  documentType: json['documentType'] as String? ?? 'document',
  url: json['url'] as String?,
  documentDate: nullableCalendarDateFromJson(json['documentDate']),
  notes: json['notes'] as String? ?? '',
);

Map<String, dynamic> _$$SubscriptionDocumentCreateImplToJson(
  _$SubscriptionDocumentCreateImpl instance,
) => <String, dynamic>{
  'title': instance.title,
  'documentType': instance.documentType,
  'url': instance.url,
  'documentDate': nullableCalendarDateToJson(instance.documentDate),
  'notes': instance.notes,
};

_$SubscriptionDocumentsSummaryImpl _$$SubscriptionDocumentsSummaryImplFromJson(
  Map<String, dynamic> json,
) => _$SubscriptionDocumentsSummaryImpl(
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

Map<String, dynamic> _$$SubscriptionDocumentsSummaryImplToJson(
  _$SubscriptionDocumentsSummaryImpl instance,
) => <String, dynamic>{
  'count': instance.count,
  'latest': instance.latest,
  'documents': instance.documents,
};

_$SubscriptionRadarBucketImpl _$$SubscriptionRadarBucketImplFromJson(
  Map<String, dynamic> json,
) => _$SubscriptionRadarBucketImpl(
  days: (json['days'] as num?)?.toInt() ?? 0,
  count: (json['count'] as num?)?.toInt() ?? 0,
  byCurrency:
      (json['byCurrency'] as List<dynamic>?)
          ?.map((e) => CurrencyTotal.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CurrencyTotal>[],
);

Map<String, dynamic> _$$SubscriptionRadarBucketImplToJson(
  _$SubscriptionRadarBucketImpl instance,
) => <String, dynamic>{
  'days': instance.days,
  'count': instance.count,
  'byCurrency': instance.byCurrency,
};

_$SubscriptionPaymentExposureImpl _$$SubscriptionPaymentExposureImplFromJson(
  Map<String, dynamic> json,
) => _$SubscriptionPaymentExposureImpl(
  method: json['method'] as String? ?? '',
  count: (json['count'] as num?)?.toInt() ?? 0,
  monthlyTotal: json['monthlyTotal'] == null
      ? 0
      : _doubleFromJson(json['monthlyTotal']),
  percent: json['percent'] == null ? 0 : _doubleFromJson(json['percent']),
);

Map<String, dynamic> _$$SubscriptionPaymentExposureImplToJson(
  _$SubscriptionPaymentExposureImpl instance,
) => <String, dynamic>{
  'method': instance.method,
  'count': instance.count,
  'monthlyTotal': _doubleToJson(instance.monthlyTotal),
  'percent': _doubleToJson(instance.percent),
};

_$SubscriptionSavingsOpportunityImpl
_$$SubscriptionSavingsOpportunityImplFromJson(Map<String, dynamic> json) =>
    _$SubscriptionSavingsOpportunityImpl(
      key: json['key'] as String? ?? '',
      label: json['label'] as String? ?? '',
      estimatedAnnual: json['estimatedAnnual'] == null
          ? 0
          : _doubleFromJson(json['estimatedAnnual']),
      subscriptionId: json['subscriptionId'] as String?,
    );

Map<String, dynamic> _$$SubscriptionSavingsOpportunityImplToJson(
  _$SubscriptionSavingsOpportunityImpl instance,
) => <String, dynamic>{
  'key': instance.key,
  'label': instance.label,
  'estimatedAnnual': _doubleToJson(instance.estimatedAnnual),
  'subscriptionId': instance.subscriptionId,
};

_$SubscriptionContractEndingOutImpl
_$$SubscriptionContractEndingOutImplFromJson(Map<String, dynamic> json) =>
    _$SubscriptionContractEndingOutImpl(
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

Map<String, dynamic> _$$SubscriptionContractEndingOutImplToJson(
  _$SubscriptionContractEndingOutImpl instance,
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

_$SubscriptionDashboardInsightsImpl
_$$SubscriptionDashboardInsightsImplFromJson(Map<String, dynamic> json) =>
    _$SubscriptionDashboardInsightsImpl(
      renewalRadar:
          (json['renewalRadar'] as List<dynamic>?)
              ?.map(
                (e) =>
                    SubscriptionRadarBucket.fromJson(e as Map<String, dynamic>),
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
                (e) => SubscriptionPaymentExposure.fromJson(
                  e as Map<String, dynamic>,
                ),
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
                (e) =>
                    TrackedSubscriptionOut.fromJson(e as Map<String, dynamic>),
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
                (e) =>
                    TrackedSubscriptionOut.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <TrackedSubscriptionOut>[],
    );

Map<String, dynamic> _$$SubscriptionDashboardInsightsImplToJson(
  _$SubscriptionDashboardInsightsImpl instance,
) => <String, dynamic>{
  'renewalRadar': instance.renewalRadar,
  'spendTrend': instance.spendTrend,
  'paymentExposure': instance.paymentExposure,
  'savingsOpportunities': instance.savingsOpportunities,
  'cancellationDeadlines': instance.cancellationDeadlines,
  'contractsEnding': instance.contractsEnding,
  'pausedSubscriptions': instance.pausedSubscriptions,
};

_$SubscriptionCalendarOutImpl _$$SubscriptionCalendarOutImplFromJson(
  Map<String, dynamic> json,
) => _$SubscriptionCalendarOutImpl(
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

Map<String, dynamic> _$$SubscriptionCalendarOutImplToJson(
  _$SubscriptionCalendarOutImpl instance,
) => <String, dynamic>{'days': instance.days};

_$ManagedCategoryImpl _$$ManagedCategoryImplFromJson(
  Map<String, dynamic> json,
) => _$ManagedCategoryImpl(
  name: json['name'] as String,
  count: (json['count'] as num?)?.toInt() ?? 0,
  isCustom: json['isCustom'] as bool? ?? false,
  color: json['color'] as String? ?? '',
);

Map<String, dynamic> _$$ManagedCategoryImplToJson(
  _$ManagedCategoryImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'count': instance.count,
  'isCustom': instance.isCustom,
  'color': instance.color,
};

_$BudgetStatusOutImpl _$$BudgetStatusOutImplFromJson(
  Map<String, dynamic> json,
) => _$BudgetStatusOutImpl(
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

Map<String, dynamic> _$$BudgetStatusOutImplToJson(
  _$BudgetStatusOutImpl instance,
) => <String, dynamic>{
  'set': instance.set,
  'limit': _doubleToJson(instance.limit),
  'currency': instance.currency,
  'spent': _doubleToJson(instance.spent),
  'excludedCurrencies': instance.excludedCurrencies,
};

_$BudgetsStatusOutImpl _$$BudgetsStatusOutImplFromJson(
  Map<String, dynamic> json,
) => _$BudgetsStatusOutImpl(
  budgets:
      (json['budgets'] as List<dynamic>?)
          ?.map((e) => BudgetStatusOut.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <BudgetStatusOut>[],
);

Map<String, dynamic> _$$BudgetsStatusOutImplToJson(
  _$BudgetsStatusOutImpl instance,
) => <String, dynamic>{'budgets': instance.budgets};

_$BudgetSetInputImpl _$$BudgetSetInputImplFromJson(Map<String, dynamic> json) =>
    _$BudgetSetInputImpl(
      monthlyLimit: _doubleFromJson(json['monthlyLimit']),
      currency: json['currency'] as String,
    );

Map<String, dynamic> _$$BudgetSetInputImplToJson(
  _$BudgetSetInputImpl instance,
) => <String, dynamic>{
  'monthlyLimit': _doubleToJson(instance.monthlyLimit),
  'currency': instance.currency,
};

_$BudgetsSetInputImpl _$$BudgetsSetInputImplFromJson(
  Map<String, dynamic> json,
) => _$BudgetsSetInputImpl(
  budgets:
      (json['budgets'] as List<dynamic>?)
          ?.map((e) => BudgetSetInput.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <BudgetSetInput>[],
);

Map<String, dynamic> _$$BudgetsSetInputImplToJson(
  _$BudgetsSetInputImpl instance,
) => <String, dynamic>{'budgets': instance.budgets};

_$SubscriptionSavedViewImpl _$$SubscriptionSavedViewImplFromJson(
  Map<String, dynamic> json,
) => _$SubscriptionSavedViewImpl(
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

Map<String, dynamic> _$$SubscriptionSavedViewImplToJson(
  _$SubscriptionSavedViewImpl instance,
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

_$SubscriptionBulkReminderRequestImpl
_$$SubscriptionBulkReminderRequestImplFromJson(Map<String, dynamic> json) =>
    _$SubscriptionBulkReminderRequestImpl(
      subscriptionIds: (json['subscriptionIds'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      reminderAt: _nullableDateTimeFromJsonLocal(json['reminderAt']),
      note: json['note'] as String? ?? '',
    );

Map<String, dynamic> _$$SubscriptionBulkReminderRequestImplToJson(
  _$SubscriptionBulkReminderRequestImpl instance,
) => <String, dynamic>{
  'subscriptionIds': instance.subscriptionIds,
  'reminderAt': apiDateTimeOrNull(instance.reminderAt),
  'note': instance.note,
};

_$SubscriptionBulkReminderResponseImpl
_$$SubscriptionBulkReminderResponseImplFromJson(Map<String, dynamic> json) =>
    _$SubscriptionBulkReminderResponseImpl(
      count: (json['count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$SubscriptionBulkReminderResponseImplToJson(
  _$SubscriptionBulkReminderResponseImpl instance,
) => <String, dynamic>{'count': instance.count};

_$SubscriptionExportRequestImpl _$$SubscriptionExportRequestImplFromJson(
  Map<String, dynamic> json,
) => _$SubscriptionExportRequestImpl(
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

Map<String, dynamic> _$$SubscriptionExportRequestImplToJson(
  _$SubscriptionExportRequestImpl instance,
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

_$SubscriptionExportResponseImpl _$$SubscriptionExportResponseImplFromJson(
  Map<String, dynamic> json,
) => _$SubscriptionExportResponseImpl(
  filename: json['filename'] as String,
  mimeType: json['mimeType'] as String,
  content: json['content'] as String,
);

Map<String, dynamic> _$$SubscriptionExportResponseImplToJson(
  _$SubscriptionExportResponseImpl instance,
) => <String, dynamic>{
  'filename': instance.filename,
  'mimeType': instance.mimeType,
  'content': instance.content,
};

_$ImportPreviewImpl _$$ImportPreviewImplFromJson(
  Map<String, dynamic> json,
) => _$ImportPreviewImpl(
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

Map<String, dynamic> _$$ImportPreviewImplToJson(_$ImportPreviewImpl instance) =>
    <String, dynamic>{
      'headers': instance.headers,
      'rows': instance.rows,
      'totalRows': instance.totalRows,
      'autoMapping': instance.autoMapping,
    };

_$ImportErrorImpl _$$ImportErrorImplFromJson(Map<String, dynamic> json) =>
    _$ImportErrorImpl(
      row: (json['row'] as num).toInt(),
      message: json['message'] as String,
    );

Map<String, dynamic> _$$ImportErrorImplToJson(_$ImportErrorImpl instance) =>
    <String, dynamic>{'row': instance.row, 'message': instance.message};

_$SubscriptionsImportResultImpl _$$SubscriptionsImportResultImplFromJson(
  Map<String, dynamic> json,
) => _$SubscriptionsImportResultImpl(
  created: (json['created'] as num?)?.toInt() ?? 0,
  failed: (json['failed'] as num?)?.toInt() ?? 0,
  errors:
      (json['errors'] as List<dynamic>?)
          ?.map((e) => ImportError.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ImportError>[],
);

Map<String, dynamic> _$$SubscriptionsImportResultImplToJson(
  _$SubscriptionsImportResultImpl instance,
) => <String, dynamic>{
  'created': instance.created,
  'failed': instance.failed,
  'errors': instance.errors,
};
