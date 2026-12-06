// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analytics_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TagStat _$TagStatFromJson(Map<String, dynamic> json) => _TagStat(
  id: json['id'] as String,
  name: json['name'] as String,
  total: (json['total'] as num).toDouble(),
);

Map<String, dynamic> _$TagStatToJson(_TagStat instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'total': instance.total,
};

_LocationStat _$LocationStatFromJson(Map<String, dynamic> json) =>
    _LocationStat(
      id: json['id'] as String,
      name: json['name'] as String,
      total: (json['total'] as num).toDouble(),
    );

Map<String, dynamic> _$LocationStatToJson(_LocationStat instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'total': instance.total,
    };

_ValueOverTimeEntry _$ValueOverTimeEntryFromJson(Map<String, dynamic> json) =>
    _ValueOverTimeEntry(
      date: _nullableDateTimeFromJson(json['date']),
      value: (json['value'] as num).toDouble(),
      name: json['name'] as String,
    );

Map<String, dynamic> _$ValueOverTimeEntryToJson(_ValueOverTimeEntry instance) =>
    <String, dynamic>{
      'date': apiDateOnlyOrNull(instance.date),
      'value': instance.value,
      'name': instance.name,
    };

_ValueOverTime _$ValueOverTimeFromJson(Map<String, dynamic> json) =>
    _ValueOverTime(
      priceAtStart: (json['valueAtStart'] as num).toDouble(),
      priceAtEnd: (json['valueAtEnd'] as num).toDouble(),
      start: _nullableDateTimeFromJson(json['start']),
      end: _nullableDateTimeFromJson(json['end']),
      entries:
          (json['entries'] as List<dynamic>?)
              ?.map(
                (e) => ValueOverTimeEntry.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
    );

Map<String, dynamic> _$ValueOverTimeToJson(_ValueOverTime instance) =>
    <String, dynamic>{
      'valueAtStart': instance.priceAtStart,
      'valueAtEnd': instance.priceAtEnd,
      'start': apiDateOnlyOrNull(instance.start),
      'end': apiDateOnlyOrNull(instance.end),
      'entries': instance.entries,
    };

_MaintenanceCostByPeriod _$MaintenanceCostByPeriodFromJson(
  Map<String, dynamic> json,
) => _MaintenanceCostByPeriod(
  period: json['period'] as String,
  total: (json['total'] as num).toDouble(),
);

Map<String, dynamic> _$MaintenanceCostByPeriodToJson(
  _MaintenanceCostByPeriod instance,
) => <String, dynamic>{'period': instance.period, 'total': instance.total};

_LendingSummary _$LendingSummaryFromJson(Map<String, dynamic> json) =>
    _LendingSummary(
      id: json['id'] as String,
      itemId: json['itemId'] as String,
      borrowerName: json['borrowerName'] as String,
      lentDate: _nullableDateTimeFromJson(json['lentDate']),
      expectedReturnDate: _nullableDateTimeFromJson(json['expectedReturnDate']),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$LendingSummaryToJson(_LendingSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'itemId': instance.itemId,
      'borrowerName': instance.borrowerName,
      'lentDate': apiDateOnlyOrNull(instance.lentDate),
      'expectedReturnDate': apiDateOnlyOrNull(instance.expectedReturnDate),
      'notes': instance.notes,
    };

_ActiveLendingResponse _$ActiveLendingResponseFromJson(
  Map<String, dynamic> json,
) => _ActiveLendingResponse(
  count: (json['count'] as num).toInt(),
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => LendingSummary.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$ActiveLendingResponseToJson(
  _ActiveLendingResponse instance,
) => <String, dynamic>{'count': instance.count, 'items': instance.items};
