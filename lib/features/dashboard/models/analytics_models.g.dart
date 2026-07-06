// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analytics_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TagStatImpl _$$TagStatImplFromJson(Map<String, dynamic> json) =>
    _$TagStatImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      total: (json['total'] as num).toDouble(),
    );

Map<String, dynamic> _$$TagStatImplToJson(_$TagStatImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'total': instance.total,
    };

_$LocationStatImpl _$$LocationStatImplFromJson(Map<String, dynamic> json) =>
    _$LocationStatImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      total: (json['total'] as num).toDouble(),
    );

Map<String, dynamic> _$$LocationStatImplToJson(_$LocationStatImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'total': instance.total,
    };

_$ValueOverTimeEntryImpl _$$ValueOverTimeEntryImplFromJson(
  Map<String, dynamic> json,
) => _$ValueOverTimeEntryImpl(
  date: _nullableDateTimeFromJson(json['date']),
  value: (json['value'] as num).toDouble(),
  name: json['name'] as String,
);

Map<String, dynamic> _$$ValueOverTimeEntryImplToJson(
  _$ValueOverTimeEntryImpl instance,
) => <String, dynamic>{
  'date': _nullableDateTimeToJson(instance.date),
  'value': instance.value,
  'name': instance.name,
};

_$ValueOverTimeImpl _$$ValueOverTimeImplFromJson(Map<String, dynamic> json) =>
    _$ValueOverTimeImpl(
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

Map<String, dynamic> _$$ValueOverTimeImplToJson(_$ValueOverTimeImpl instance) =>
    <String, dynamic>{
      'valueAtStart': instance.priceAtStart,
      'valueAtEnd': instance.priceAtEnd,
      'start': _nullableDateTimeToJson(instance.start),
      'end': _nullableDateTimeToJson(instance.end),
      'entries': instance.entries,
    };

_$MaintenanceCostByPeriodImpl _$$MaintenanceCostByPeriodImplFromJson(
  Map<String, dynamic> json,
) => _$MaintenanceCostByPeriodImpl(
  period: json['period'] as String,
  total: (json['total'] as num).toDouble(),
);

Map<String, dynamic> _$$MaintenanceCostByPeriodImplToJson(
  _$MaintenanceCostByPeriodImpl instance,
) => <String, dynamic>{'period': instance.period, 'total': instance.total};

_$LendingSummaryImpl _$$LendingSummaryImplFromJson(Map<String, dynamic> json) =>
    _$LendingSummaryImpl(
      id: json['id'] as String,
      itemId: json['itemId'] as String,
      borrowerName: json['borrowerName'] as String,
      lentDate: _nullableDateTimeFromJson(json['lentDate']),
      expectedReturnDate: _nullableDateTimeFromJson(json['expectedReturnDate']),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$$LendingSummaryImplToJson(
  _$LendingSummaryImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'itemId': instance.itemId,
  'borrowerName': instance.borrowerName,
  'lentDate': _nullableDateTimeToJson(instance.lentDate),
  'expectedReturnDate': _nullableDateTimeToJson(instance.expectedReturnDate),
  'notes': instance.notes,
};

_$ActiveLendingResponseImpl _$$ActiveLendingResponseImplFromJson(
  Map<String, dynamic> json,
) => _$ActiveLendingResponseImpl(
  count: (json['count'] as num).toInt(),
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => LendingSummary.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$ActiveLendingResponseImplToJson(
  _$ActiveLendingResponseImpl instance,
) => <String, dynamic>{'count': instance.count, 'items': instance.items};
