// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wardrobe_lifecycle_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WardrobeCare _$WardrobeCareFromJson(Map<String, dynamic> json) =>
    _WardrobeCare(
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

Map<String, dynamic> _$WardrobeCareToJson(_WardrobeCare instance) =>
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

_WardrobeCareUpdateRequest _$WardrobeCareUpdateRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeCareUpdateRequest(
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

Map<String, dynamic> _$WardrobeCareUpdateRequestToJson(
  _WardrobeCareUpdateRequest instance,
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

_WardrobeWashEvent _$WardrobeWashEventFromJson(Map<String, dynamic> json) =>
    _WardrobeWashEvent(
      id: json['id'] as String,
      createdAt: _dateTimeFromJson(json['created_at']),
      updatedAt: _dateTimeFromJson(json['updated_at']),
      groupId: json['group_id'] as String,
      itemId: json['item_id'] as String,
      wardrobeCareId: json['wardrobe_care_id'] as String,
      washedAt: _dateTimeFromJson(json['washed_at']),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$WardrobeWashEventToJson(_WardrobeWashEvent instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_at': _dateTimeToJson(instance.createdAt),
      'updated_at': _dateTimeToJson(instance.updatedAt),
      'group_id': instance.groupId,
      'item_id': instance.itemId,
      'wardrobe_care_id': instance.wardrobeCareId,
      'washed_at': _dateTimeToJson(instance.washedAt),
      'notes': instance.notes,
    };

_WardrobeWashEventCreateRequest _$WardrobeWashEventCreateRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeWashEventCreateRequest(
  washedAt: _nullableDateTimeFromJson(json['washed_at']),
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$WardrobeWashEventCreateRequestToJson(
  _WardrobeWashEventCreateRequest instance,
) => <String, dynamic>{
  'washed_at': _nullableDateTimeToJson(instance.washedAt),
  'notes': instance.notes,
};

_WardrobeWashEventsResponse _$WardrobeWashEventsResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeWashEventsResponse(
  events:
      (json['events'] as List<dynamic>?)
          ?.map((e) => WardrobeWashEvent.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeWashEvent>[],
);

Map<String, dynamic> _$WardrobeWashEventsResponseToJson(
  _WardrobeWashEventsResponse instance,
) => <String, dynamic>{
  'events': instance.events.map((e) => e.toJson()).toList(),
};

_WardrobeDamageNote _$WardrobeDamageNoteFromJson(Map<String, dynamic> json) =>
    _WardrobeDamageNote(
      id: json['id'] as String,
      createdAt: _dateTimeFromJson(json['created_at']),
      updatedAt: _dateTimeFromJson(json['updated_at']),
      groupId: json['group_id'] as String,
      itemId: json['item_id'] as String,
      note: json['note'] as String,
      notedAt: _dateTimeFromJson(json['noted_at']),
    );

Map<String, dynamic> _$WardrobeDamageNoteToJson(_WardrobeDamageNote instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_at': _dateTimeToJson(instance.createdAt),
      'updated_at': _dateTimeToJson(instance.updatedAt),
      'group_id': instance.groupId,
      'item_id': instance.itemId,
      'note': instance.note,
      'noted_at': _dateTimeToJson(instance.notedAt),
    };

_WardrobeDamageNoteCreateRequest _$WardrobeDamageNoteCreateRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeDamageNoteCreateRequest(
  note: json['note'] as String,
  notedAt: _nullableDateTimeFromJson(json['noted_at']),
);

Map<String, dynamic> _$WardrobeDamageNoteCreateRequestToJson(
  _WardrobeDamageNoteCreateRequest instance,
) => <String, dynamic>{
  'note': instance.note,
  'noted_at': _nullableDateTimeToJson(instance.notedAt),
};

_WardrobeDamageNotesResponse _$WardrobeDamageNotesResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeDamageNotesResponse(
  notes:
      (json['notes'] as List<dynamic>?)
          ?.map((e) => WardrobeDamageNote.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeDamageNote>[],
);

Map<String, dynamic> _$WardrobeDamageNotesResponseToJson(
  _WardrobeDamageNotesResponse instance,
) => <String, dynamic>{'notes': instance.notes.map((e) => e.toJson()).toList()};

_WardrobeCareSearchResponse _$WardrobeCareSearchResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeCareSearchResponse(
  itemIds:
      (json['item_ids'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
);

Map<String, dynamic> _$WardrobeCareSearchResponseToJson(
  _WardrobeCareSearchResponse instance,
) => <String, dynamic>{'item_ids': instance.itemIds};

_WardrobeLendingDetail _$WardrobeLendingDetailFromJson(
  Map<String, dynamic> json,
) => _WardrobeLendingDetail(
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

Map<String, dynamic> _$WardrobeLendingDetailToJson(
  _WardrobeLendingDetail instance,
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

_WardrobeLendOutRequest _$WardrobeLendOutRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeLendOutRequest(
  contact: json['contact'] as String?,
  lentOn: _nullableDateTimeFromJson(json['lent_on']),
  dueBack: _dateTimeFromJson(json['due_back']),
  conditionBefore: json['condition_before'] as String?,
  depositMinor: (json['deposit_minor'] as num?)?.toInt(),
  currency: json['currency'] as String?,
  notes: json['notes'] as String?,
  reminderDays: (json['reminder_days'] as num?)?.toInt(),
);

Map<String, dynamic> _$WardrobeLendOutRequestToJson(
  _WardrobeLendOutRequest instance,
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

_WardrobeLendOutResponse _$WardrobeLendOutResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeLendOutResponse(
  detail: WardrobeLendingDetail.fromJson(
    json['detail'] as Map<String, dynamic>,
  ),
  hostRecordId: json['host_record_id'] as String,
);

Map<String, dynamic> _$WardrobeLendOutResponseToJson(
  _WardrobeLendOutResponse instance,
) => <String, dynamic>{
  'detail': instance.detail.toJson(),
  'host_record_id': instance.hostRecordId,
};

_WardrobeLendReturnRequest _$WardrobeLendReturnRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeLendReturnRequest(
  lendingDetailId: json['lending_detail_id'] as String,
  hostRecordId: json['host_record_id'] as String,
  conditionAfter: json['condition_after'] as String?,
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$WardrobeLendReturnRequestToJson(
  _WardrobeLendReturnRequest instance,
) => <String, dynamic>{
  'lending_detail_id': instance.lendingDetailId,
  'host_record_id': instance.hostRecordId,
  'condition_after': instance.conditionAfter,
  'notes': instance.notes,
};

_WardrobeActiveLendingsResponse _$WardrobeActiveLendingsResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeActiveLendingsResponse(
  lendings:
      (json['lendings'] as List<dynamic>?)
          ?.map(
            (e) => WardrobeLendingDetail.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <WardrobeLendingDetail>[],
);

Map<String, dynamic> _$WardrobeActiveLendingsResponseToJson(
  _WardrobeActiveLendingsResponse instance,
) => <String, dynamic>{
  'lendings': instance.lendings.map((e) => e.toJson()).toList(),
};

_WardrobeBorrowingRecord _$WardrobeBorrowingRecordFromJson(
  Map<String, dynamic> json,
) => _WardrobeBorrowingRecord(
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

Map<String, dynamic> _$WardrobeBorrowingRecordToJson(
  _WardrobeBorrowingRecord instance,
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

_WardrobeBorrowRequest _$WardrobeBorrowRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeBorrowRequest(
  lenderName: json['lender_name'] as String,
  lenderContact: json['lender_contact'] as String?,
  borrowedAt: _nullableDateTimeFromJson(json['borrowed_at']),
  dueBackAt: _dateTimeFromJson(json['due_back_at']),
  description: json['description'] as String,
  serialOrPhotoUrl: json['serial_or_photo_url'] as String?,
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$WardrobeBorrowRequestToJson(
  _WardrobeBorrowRequest instance,
) => <String, dynamic>{
  'lender_name': instance.lenderName,
  'lender_contact': instance.lenderContact,
  'borrowed_at': _nullableDateTimeToJson(instance.borrowedAt),
  'due_back_at': _dateTimeToJson(instance.dueBackAt),
  'description': instance.description,
  'serial_or_photo_url': instance.serialOrPhotoUrl,
  'notes': instance.notes,
};

_WardrobeBorrowReturnRequest _$WardrobeBorrowReturnRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeBorrowReturnRequest(
  returnedAt: _nullableDateTimeFromJson(json['returned_at']),
);

Map<String, dynamic> _$WardrobeBorrowReturnRequestToJson(
  _WardrobeBorrowReturnRequest instance,
) => <String, dynamic>{
  'returned_at': _nullableDateTimeToJson(instance.returnedAt),
};

_WardrobeActiveBorrowingResponse _$WardrobeActiveBorrowingResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeActiveBorrowingResponse(
  borrowed:
      (json['borrowed'] as List<dynamic>?)
          ?.map(
            (e) => WardrobeBorrowingRecord.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <WardrobeBorrowingRecord>[],
);

Map<String, dynamic> _$WardrobeActiveBorrowingResponseToJson(
  _WardrobeActiveBorrowingResponse instance,
) => <String, dynamic>{
  'borrowed': instance.borrowed.map((e) => e.toJson()).toList(),
};
