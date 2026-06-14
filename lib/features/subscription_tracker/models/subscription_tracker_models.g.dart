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
  nextBilling: DateTime.parse(json['nextBilling'] as String),
  startedAt: DateTime.parse(json['startedAt'] as String),
  autoRenew: json['autoRenew'] as bool? ?? true,
  paymentMethod: json['paymentMethod'] as String?,
  contractDuration: json['contractDuration'] as String? ?? '',
  cancelBy: _nullableDateTimeFromJson(json['cancelBy']),
  notes: json['notes'] as String? ?? '',
  visibility: json['visibility'] as String? ?? 'home',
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
  'nextBilling': instance.nextBilling.toIso8601String(),
  'startedAt': instance.startedAt.toIso8601String(),
  'autoRenew': instance.autoRenew,
  'paymentMethod': instance.paymentMethod,
  'contractDuration': instance.contractDuration,
  'cancelBy': _nullableDateTimeToJson(instance.cancelBy),
  'notes': instance.notes,
  'visibility': instance.visibility,
};

_$TrackedSubscriptionUpdateImpl _$$TrackedSubscriptionUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$TrackedSubscriptionUpdateImpl(
  name: json['name'] as String?,
  provider: json['provider'] as String?,
  url: json['url'] as String?,
  icon: json['icon'] as String?,
  category: json['category'] as String?,
  amount: _nullableDoubleFromJson(json['amount']),
  currency: json['currency'] as String?,
  billingCycle: json['billingCycle'] as String?,
  customDays: (json['customDays'] as num?)?.toInt(),
  nextBilling: json['nextBilling'] == null
      ? null
      : DateTime.parse(json['nextBilling'] as String),
  startedAt: json['startedAt'] == null
      ? null
      : DateTime.parse(json['startedAt'] as String),
  autoRenew: json['autoRenew'] as bool?,
  paymentMethod: json['paymentMethod'] as String?,
  contractDuration: json['contractDuration'] as String?,
  cancelBy: _nullableDateTimeFromJson(json['cancelBy']),
  notes: json['notes'] as String?,
  visibility: json['visibility'] as String?,
);

Map<String, dynamic> _$$TrackedSubscriptionUpdateImplToJson(
  _$TrackedSubscriptionUpdateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'provider': instance.provider,
  'url': instance.url,
  'icon': instance.icon,
  'category': instance.category,
  'amount': _nullableDoubleToJson(instance.amount),
  'currency': instance.currency,
  'billingCycle': instance.billingCycle,
  'customDays': instance.customDays,
  'nextBilling': instance.nextBilling?.toIso8601String(),
  'startedAt': instance.startedAt?.toIso8601String(),
  'autoRenew': instance.autoRenew,
  'paymentMethod': instance.paymentMethod,
  'contractDuration': instance.contractDuration,
  'cancelBy': _nullableDateTimeToJson(instance.cancelBy),
  'notes': instance.notes,
  'visibility': instance.visibility,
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
  currency: json['currency'] as String? ?? 'usd',
  billingCycle: json['billingCycle'] as String? ?? 'monthly',
  customDays: (json['customDays'] as num?)?.toInt(),
  nextBilling: DateTime.parse(json['nextBilling'] as String),
  startedAt: DateTime.parse(json['startedAt'] as String),
  cancelledAt: _nullableDateTimeFromJson(json['cancelledAt']),
  pausedAt: _nullableDateTimeFromJson(json['pausedAt']),
  pausedUntil: _nullableDateTimeFromJson(json['pausedUntil']),
  isPaused: json['isPaused'] as bool? ?? false,
  autoRenew: json['autoRenew'] as bool? ?? true,
  paymentMethod: json['paymentMethod'] as String?,
  contractDuration: json['contractDuration'] as String? ?? '',
  cancelBy: _nullableDateTimeFromJson(json['cancelBy']),
  notes: json['notes'] as String? ?? '',
  visibility: json['visibility'] as String? ?? 'home',
  monthlyAmount: json['monthlyAmount'] == null
      ? 0
      : _doubleFromJson(json['monthlyAmount']),
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
  updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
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
  'nextBilling': instance.nextBilling.toIso8601String(),
  'startedAt': instance.startedAt.toIso8601String(),
  'cancelledAt': _nullableDateTimeToJson(instance.cancelledAt),
  'pausedAt': _nullableDateTimeToJson(instance.pausedAt),
  'pausedUntil': _nullableDateTimeToJson(instance.pausedUntil),
  'isPaused': instance.isPaused,
  'autoRenew': instance.autoRenew,
  'paymentMethod': instance.paymentMethod,
  'contractDuration': instance.contractDuration,
  'cancelBy': _nullableDateTimeToJson(instance.cancelBy),
  'notes': instance.notes,
  'visibility': instance.visibility,
  'monthlyAmount': _doubleToJson(instance.monthlyAmount),
  'createdAt': _nullableDateTimeToJson(instance.createdAt),
  'updatedAt': _nullableDateTimeToJson(instance.updatedAt),
};

_$TrackedSubscriptionPauseInputImpl
_$$TrackedSubscriptionPauseInputImplFromJson(Map<String, dynamic> json) =>
    _$TrackedSubscriptionPauseInputImpl(
      pauseUntil: _nullableDateTimeFromJson(json['pauseUntil']),
    );

Map<String, dynamic> _$$TrackedSubscriptionPauseInputImplToJson(
  _$TrackedSubscriptionPauseInputImpl instance,
) => <String, dynamic>{
  'pauseUntil': _nullableDateTimeToJson(instance.pauseUntil),
};

_$SubscriptionTrackerStatsImpl _$$SubscriptionTrackerStatsImplFromJson(
  Map<String, dynamic> json,
) => _$SubscriptionTrackerStatsImpl(
  monthlyTotal: json['monthlyTotal'] == null
      ? 0
      : _doubleFromJson(json['monthlyTotal']),
  yearlyTotal: json['yearlyTotal'] == null
      ? 0
      : _doubleFromJson(json['yearlyTotal']),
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
      monthlyTotal: json['monthlyTotal'] == null
          ? 0
          : _doubleFromJson(json['monthlyTotal']),
      count: (json['count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$CategoryTotalImplToJson(_$CategoryTotalImpl instance) =>
    <String, dynamic>{
      'category': instance.category,
      'monthlyTotal': _doubleToJson(instance.monthlyTotal),
      'count': instance.count,
    };

_$CurrencyTotalImpl _$$CurrencyTotalImplFromJson(Map<String, dynamic> json) =>
    _$CurrencyTotalImpl(
      currency: json['currency'] as String,
      monthlyTotal: json['monthlyTotal'] == null
          ? 0
          : _doubleFromJson(json['monthlyTotal']),
      count: (json['count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$CurrencyTotalImplToJson(_$CurrencyTotalImpl instance) =>
    <String, dynamic>{
      'currency': instance.currency,
      'monthlyTotal': _doubleToJson(instance.monthlyTotal),
      'count': instance.count,
    };

_$MonthlySpendImpl _$$MonthlySpendImplFromJson(Map<String, dynamic> json) =>
    _$MonthlySpendImpl(
      month: json['month'] as String,
      total: json['total'] == null ? 0 : _doubleFromJson(json['total']),
    );

Map<String, dynamic> _$$MonthlySpendImplToJson(_$MonthlySpendImpl instance) =>
    <String, dynamic>{
      'month': instance.month,
      'total': _doubleToJson(instance.total),
    };
