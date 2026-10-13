// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wardrobe_lifecycle_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WardrobeCareImpl _$$WardrobeCareImplFromJson(Map<String, dynamic> json) =>
    _$WardrobeCareImpl(
      id: json['id'] as String,
      createdAt: _dateTimeFromJson(json['created_at']),
      updatedAt: _dateTimeFromJson(json['updated_at']),
      groupId: json['group_id'] as String,
      itemId: json['item_id'] as String,
      washTemp: json['wash_temp'] as String?,
      washProcess: json['wash_process'] as String?,
      bleach: json['bleach'] as String?,
      dry: json['dry'] as String?,
      iron: json['iron'] as String?,
      professionalCare: json['professional_care'] as String?,
      symbolStandard: json['symbol_standard'] as String?,
      intervalDays: (json['interval_days'] as num?)?.toInt(),
      lastWashedAt: _nullableDateTimeFromJson(json['last_washed_at']),
      timesWashed: (json['times_washed'] as num?)?.toInt() ?? 0,
      nextReminderAt: _nullableDateTimeFromJson(json['next_reminder_at']),
    );

Map<String, dynamic> _$$WardrobeCareImplToJson(_$WardrobeCareImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_at': _dateTimeToJson(instance.createdAt),
      'updated_at': _dateTimeToJson(instance.updatedAt),
      'group_id': instance.groupId,
      'item_id': instance.itemId,
      'wash_temp': instance.washTemp,
      'wash_process': instance.washProcess,
      'bleach': instance.bleach,
      'dry': instance.dry,
      'iron': instance.iron,
      'professional_care': instance.professionalCare,
      'symbol_standard': instance.symbolStandard,
      'interval_days': instance.intervalDays,
      'last_washed_at': _nullableDateTimeToJson(instance.lastWashedAt),
      'times_washed': instance.timesWashed,
      'next_reminder_at': _nullableDateTimeToJson(instance.nextReminderAt),
    };

_$WardrobeCareUpdateRequestImpl _$$WardrobeCareUpdateRequestImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeCareUpdateRequestImpl(
  washTemp: json['wash_temp'] as String?,
  washProcess: json['wash_process'] as String?,
  bleach: json['bleach'] as String?,
  dry: json['dry'] as String?,
  iron: json['iron'] as String?,
  professionalCare: json['professional_care'] as String?,
  symbolStandard: json['symbol_standard'] as String?,
  intervalDays: (json['interval_days'] as num?)?.toInt(),
  nextReminderAt: _nullableDateTimeFromJson(json['next_reminder_at']),
);

Map<String, dynamic> _$$WardrobeCareUpdateRequestImplToJson(
  _$WardrobeCareUpdateRequestImpl instance,
) => <String, dynamic>{
  'wash_temp': instance.washTemp,
  'wash_process': instance.washProcess,
  'bleach': instance.bleach,
  'dry': instance.dry,
  'iron': instance.iron,
  'professional_care': instance.professionalCare,
  'symbol_standard': instance.symbolStandard,
  'interval_days': instance.intervalDays,
  'next_reminder_at': _nullableDateTimeToJson(instance.nextReminderAt),
};

_$WardrobeWashEventImpl _$$WardrobeWashEventImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeWashEventImpl(
  id: json['id'] as String,
  createdAt: _dateTimeFromJson(json['created_at']),
  updatedAt: _dateTimeFromJson(json['updated_at']),
  groupId: json['group_id'] as String,
  itemId: json['item_id'] as String,
  wardrobeCareId: json['wardrobe_care_id'] as String,
  washedAt: _dateTimeFromJson(json['washed_at']),
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$$WardrobeWashEventImplToJson(
  _$WardrobeWashEventImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'created_at': _dateTimeToJson(instance.createdAt),
  'updated_at': _dateTimeToJson(instance.updatedAt),
  'group_id': instance.groupId,
  'item_id': instance.itemId,
  'wardrobe_care_id': instance.wardrobeCareId,
  'washed_at': _dateTimeToJson(instance.washedAt),
  'notes': instance.notes,
};

_$WardrobeWashEventCreateRequestImpl
_$$WardrobeWashEventCreateRequestImplFromJson(Map<String, dynamic> json) =>
    _$WardrobeWashEventCreateRequestImpl(
      washedAt: _nullableDateTimeFromJson(json['washed_at']),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$$WardrobeWashEventCreateRequestImplToJson(
  _$WardrobeWashEventCreateRequestImpl instance,
) => <String, dynamic>{
  'washed_at': _nullableDateTimeToJson(instance.washedAt),
  'notes': instance.notes,
};

_$WardrobeWashEventsResponseImpl _$$WardrobeWashEventsResponseImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeWashEventsResponseImpl(
  events:
      (json['events'] as List<dynamic>?)
          ?.map((e) => WardrobeWashEvent.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeWashEvent>[],
);

Map<String, dynamic> _$$WardrobeWashEventsResponseImplToJson(
  _$WardrobeWashEventsResponseImpl instance,
) => <String, dynamic>{
  'events': instance.events.map((e) => e.toJson()).toList(),
};

_$WardrobeDamageNoteImpl _$$WardrobeDamageNoteImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeDamageNoteImpl(
  id: json['id'] as String,
  createdAt: _dateTimeFromJson(json['created_at']),
  updatedAt: _dateTimeFromJson(json['updated_at']),
  groupId: json['group_id'] as String,
  itemId: json['item_id'] as String,
  note: json['note'] as String,
  notedAt: _dateTimeFromJson(json['noted_at']),
);

Map<String, dynamic> _$$WardrobeDamageNoteImplToJson(
  _$WardrobeDamageNoteImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'created_at': _dateTimeToJson(instance.createdAt),
  'updated_at': _dateTimeToJson(instance.updatedAt),
  'group_id': instance.groupId,
  'item_id': instance.itemId,
  'note': instance.note,
  'noted_at': _dateTimeToJson(instance.notedAt),
};

_$WardrobeDamageNoteCreateRequestImpl
_$$WardrobeDamageNoteCreateRequestImplFromJson(Map<String, dynamic> json) =>
    _$WardrobeDamageNoteCreateRequestImpl(
      note: json['note'] as String,
      notedAt: _nullableDateTimeFromJson(json['noted_at']),
    );

Map<String, dynamic> _$$WardrobeDamageNoteCreateRequestImplToJson(
  _$WardrobeDamageNoteCreateRequestImpl instance,
) => <String, dynamic>{
  'note': instance.note,
  'noted_at': _nullableDateTimeToJson(instance.notedAt),
};

_$WardrobeDamageNotesResponseImpl _$$WardrobeDamageNotesResponseImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeDamageNotesResponseImpl(
  notes:
      (json['notes'] as List<dynamic>?)
          ?.map((e) => WardrobeDamageNote.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeDamageNote>[],
);

Map<String, dynamic> _$$WardrobeDamageNotesResponseImplToJson(
  _$WardrobeDamageNotesResponseImpl instance,
) => <String, dynamic>{'notes': instance.notes.map((e) => e.toJson()).toList()};

_$WardrobeCareSearchResponseImpl _$$WardrobeCareSearchResponseImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeCareSearchResponseImpl(
  itemIds:
      (json['item_ids'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
);

Map<String, dynamic> _$$WardrobeCareSearchResponseImplToJson(
  _$WardrobeCareSearchResponseImpl instance,
) => <String, dynamic>{'item_ids': instance.itemIds};

_$WardrobeLendingDetailImpl _$$WardrobeLendingDetailImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeLendingDetailImpl(
  id: json['id'] as String,
  createdAt: _dateTimeFromJson(json['created_at']),
  updatedAt: _dateTimeFromJson(json['updated_at']),
  groupId: json['group_id'] as String,
  itemId: json['item_id'] as String,
  hostLendingRecordId: json['host_lending_record_id'] as String,
  depositMinor: (json['deposit_minor'] as num?)?.toInt(),
  currency: json['currency'] as String?,
  conditionBefore: json['condition_before'] as String?,
  conditionAfter: json['condition_after'] as String?,
  conditionNotes: json['condition_notes'] as String?,
  reminderDays: (json['reminder_days'] as num?)?.toInt(),
  nextReminderAt: _nullableDateTimeFromJson(json['next_reminder_at']),
  storedDueBack: _nullableDateTimeFromJson(json['due_back']),
  contact: json['contact'] as String?,
  returnNotes: json['return_notes'] as String?,
);

Map<String, dynamic> _$$WardrobeLendingDetailImplToJson(
  _$WardrobeLendingDetailImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'created_at': _dateTimeToJson(instance.createdAt),
  'updated_at': _dateTimeToJson(instance.updatedAt),
  'group_id': instance.groupId,
  'item_id': instance.itemId,
  'host_lending_record_id': instance.hostLendingRecordId,
  'deposit_minor': instance.depositMinor,
  'currency': instance.currency,
  'condition_before': instance.conditionBefore,
  'condition_after': instance.conditionAfter,
  'condition_notes': instance.conditionNotes,
  'reminder_days': instance.reminderDays,
  'next_reminder_at': _nullableDateTimeToJson(instance.nextReminderAt),
  'due_back': _nullableDateTimeToJson(instance.storedDueBack),
  'contact': instance.contact,
  'return_notes': instance.returnNotes,
};

_$WardrobeLendOutRequestImpl _$$WardrobeLendOutRequestImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeLendOutRequestImpl(
  contact: json['contact'] as String?,
  lentOn: _nullableDateTimeFromJson(json['lent_on']),
  dueBack: _dateTimeFromJson(json['due_back']),
  conditionBefore: json['condition_before'] as String?,
  depositMinor: (json['deposit_minor'] as num?)?.toInt(),
  currency: json['currency'] as String?,
  notes: json['notes'] as String?,
  reminderDays: (json['reminder_days'] as num?)?.toInt(),
);

Map<String, dynamic> _$$WardrobeLendOutRequestImplToJson(
  _$WardrobeLendOutRequestImpl instance,
) => <String, dynamic>{
  'contact': instance.contact,
  'lent_on': _nullableDateTimeToJson(instance.lentOn),
  'due_back': _dateTimeToJson(instance.dueBack),
  'condition_before': instance.conditionBefore,
  'deposit_minor': instance.depositMinor,
  'currency': instance.currency,
  'notes': instance.notes,
  'reminder_days': instance.reminderDays,
};

_$WardrobeLendOutResponseImpl _$$WardrobeLendOutResponseImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeLendOutResponseImpl(
  detail: WardrobeLendingDetail.fromJson(
    json['detail'] as Map<String, dynamic>,
  ),
  hostRecordId: json['host_record_id'] as String,
);

Map<String, dynamic> _$$WardrobeLendOutResponseImplToJson(
  _$WardrobeLendOutResponseImpl instance,
) => <String, dynamic>{
  'detail': instance.detail.toJson(),
  'host_record_id': instance.hostRecordId,
};

_$WardrobeLendReturnRequestImpl _$$WardrobeLendReturnRequestImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeLendReturnRequestImpl(
  lendingDetailId: json['lending_detail_id'] as String,
  hostRecordId: json['host_record_id'] as String,
  conditionAfter: json['condition_after'] as String?,
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$$WardrobeLendReturnRequestImplToJson(
  _$WardrobeLendReturnRequestImpl instance,
) => <String, dynamic>{
  'lending_detail_id': instance.lendingDetailId,
  'host_record_id': instance.hostRecordId,
  'condition_after': instance.conditionAfter,
  'notes': instance.notes,
};

_$WardrobeActiveLendingsResponseImpl
_$$WardrobeActiveLendingsResponseImplFromJson(Map<String, dynamic> json) =>
    _$WardrobeActiveLendingsResponseImpl(
      lendings:
          (json['lendings'] as List<dynamic>?)
              ?.map(
                (e) =>
                    WardrobeLendingDetail.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <WardrobeLendingDetail>[],
    );

Map<String, dynamic> _$$WardrobeActiveLendingsResponseImplToJson(
  _$WardrobeActiveLendingsResponseImpl instance,
) => <String, dynamic>{
  'lendings': instance.lendings.map((e) => e.toJson()).toList(),
};

_$WardrobeBorrowingRecordImpl _$$WardrobeBorrowingRecordImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeBorrowingRecordImpl(
  id: json['id'] as String,
  createdAt: _dateTimeFromJson(json['created_at']),
  updatedAt: _dateTimeFromJson(json['updated_at']),
  groupId: json['group_id'] as String,
  lenderName: json['lender_name'] as String,
  lenderContact: json['lender_contact'] as String?,
  borrowedAt: _dateTimeFromJson(json['borrowed_at']),
  dueBackAt: _dateTimeFromJson(json['due_back_at']),
  returnedAt: _nullableDateTimeFromJson(json['returned_at']),
  description: json['description'] as String,
  serialOrPhotoUrl: json['serial_or_photo_url'] as String?,
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$$WardrobeBorrowingRecordImplToJson(
  _$WardrobeBorrowingRecordImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'created_at': _dateTimeToJson(instance.createdAt),
  'updated_at': _dateTimeToJson(instance.updatedAt),
  'group_id': instance.groupId,
  'lender_name': instance.lenderName,
  'lender_contact': instance.lenderContact,
  'borrowed_at': _dateTimeToJson(instance.borrowedAt),
  'due_back_at': _dateTimeToJson(instance.dueBackAt),
  'returned_at': _nullableDateTimeToJson(instance.returnedAt),
  'description': instance.description,
  'serial_or_photo_url': instance.serialOrPhotoUrl,
  'notes': instance.notes,
};

_$WardrobeBorrowRequestImpl _$$WardrobeBorrowRequestImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeBorrowRequestImpl(
  lenderName: json['lender_name'] as String,
  lenderContact: json['lender_contact'] as String?,
  borrowedAt: _nullableDateTimeFromJson(json['borrowed_at']),
  dueBackAt: _dateTimeFromJson(json['due_back_at']),
  description: json['description'] as String,
  serialOrPhotoUrl: json['serial_or_photo_url'] as String?,
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$$WardrobeBorrowRequestImplToJson(
  _$WardrobeBorrowRequestImpl instance,
) => <String, dynamic>{
  'lender_name': instance.lenderName,
  'lender_contact': instance.lenderContact,
  'borrowed_at': _nullableDateTimeToJson(instance.borrowedAt),
  'due_back_at': _dateTimeToJson(instance.dueBackAt),
  'description': instance.description,
  'serial_or_photo_url': instance.serialOrPhotoUrl,
  'notes': instance.notes,
};

_$WardrobeBorrowReturnRequestImpl _$$WardrobeBorrowReturnRequestImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeBorrowReturnRequestImpl(
  returnedAt: _nullableDateTimeFromJson(json['returned_at']),
);

Map<String, dynamic> _$$WardrobeBorrowReturnRequestImplToJson(
  _$WardrobeBorrowReturnRequestImpl instance,
) => <String, dynamic>{
  'returned_at': _nullableDateTimeToJson(instance.returnedAt),
};

_$WardrobeActiveBorrowingResponseImpl
_$$WardrobeActiveBorrowingResponseImplFromJson(Map<String, dynamic> json) =>
    _$WardrobeActiveBorrowingResponseImpl(
      borrowed:
          (json['borrowed'] as List<dynamic>?)
              ?.map(
                (e) =>
                    WardrobeBorrowingRecord.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <WardrobeBorrowingRecord>[],
    );

Map<String, dynamic> _$$WardrobeActiveBorrowingResponseImplToJson(
  _$WardrobeActiveBorrowingResponseImpl instance,
) => <String, dynamic>{
  'borrowed': instance.borrowed.map((e) => e.toJson()).toList(),
};
