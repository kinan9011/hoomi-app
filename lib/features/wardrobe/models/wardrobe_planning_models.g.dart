// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wardrobe_planning_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WardrobeLookItemImpl _$$WardrobeLookItemImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeLookItemImpl(
  itemId: json['item_id'] as String,
  role: json['role'] as String,
  slot: json['slot'] as String?,
  position: (json['position'] as num?)?.toInt() ?? 0,
  isRequired: json['required'] as bool? ?? false,
  available: json['available'] as bool?,
);

Map<String, dynamic> _$$WardrobeLookItemImplToJson(
  _$WardrobeLookItemImpl instance,
) => <String, dynamic>{
  'item_id': instance.itemId,
  'role': instance.role,
  'slot': instance.slot,
  'position': instance.position,
  'required': instance.isRequired,
  'available': instance.available,
};

_$WardrobeLookItemInputImpl _$$WardrobeLookItemInputImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeLookItemInputImpl(
  itemId: json['item_id'] as String,
  role: json['role'] as String?,
  slot: json['slot'] as String?,
  position: (json['position'] as num?)?.toInt(),
  isRequired: json['required'] as bool?,
);

Map<String, dynamic> _$$WardrobeLookItemInputImplToJson(
  _$WardrobeLookItemInputImpl instance,
) => <String, dynamic>{
  'item_id': instance.itemId,
  'role': instance.role,
  'slot': instance.slot,
  'position': instance.position,
  'required': instance.isRequired,
};

_$WardrobeRuleFindingImpl _$$WardrobeRuleFindingImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeRuleFindingImpl(
  severity: json['severity'] as String,
  ruleId: json['rule_id'] as String?,
  subjectSummary: json['subject_summary'] as String?,
  explanation: json['explanation'] as String?,
  forced: json['forced'] as bool? ?? false,
  code: json['code'] as String?,
  params: json['params'] as Map<String, dynamic>? ?? const <String, dynamic>{},
);

Map<String, dynamic> _$$WardrobeRuleFindingImplToJson(
  _$WardrobeRuleFindingImpl instance,
) => <String, dynamic>{
  'severity': instance.severity,
  'rule_id': instance.ruleId,
  'subject_summary': instance.subjectSummary,
  'explanation': instance.explanation,
  'forced': instance.forced,
  'code': instance.code,
  'params': instance.params,
};

_$WardrobeLookWriteRequestImpl _$$WardrobeLookWriteRequestImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeLookWriteRequestImpl(
  name: json['name'] as String,
  occasion: json['occasion'] as String?,
  season: json['season'] as String?,
  weather: json['weather'] as String?,
  dressCode: json['dress_code'] as String?,
  notes: json['notes'] as String?,
  rating: (json['rating'] as num?)?.toInt(),
  coverPhotoMetaId: json['cover_photo_meta_id'] as String?,
  items: (json['items'] as List<dynamic>?)
      ?.map((e) => WardrobeLookItemInput.fromJson(e as Map<String, dynamic>))
      .toList(),
  forceSave: json['force_save'] as bool?,
);

Map<String, dynamic> _$$WardrobeLookWriteRequestImplToJson(
  _$WardrobeLookWriteRequestImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'occasion': instance.occasion,
  'season': instance.season,
  'weather': instance.weather,
  'dress_code': instance.dressCode,
  'notes': instance.notes,
  'rating': instance.rating,
  'cover_photo_meta_id': instance.coverPhotoMetaId,
  if (instance.items?.map((e) => e.toJson()).toList() case final value?)
    'items': value,
  'force_save': instance.forceSave,
};

_$WardrobeLookSaveResultImpl _$$WardrobeLookSaveResultImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeLookSaveResultImpl(
  look: json['look'],
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => WardrobeLookItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeLookItem>[],
  warnings:
      (json['warnings'] as List<dynamic>?)
          ?.map((e) => WardrobeRuleFinding.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeRuleFinding>[],
  blocks:
      (json['blocks'] as List<dynamic>?)
          ?.map((e) => WardrobeRuleFinding.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeRuleFinding>[],
);

Map<String, dynamic> _$$WardrobeLookSaveResultImplToJson(
  _$WardrobeLookSaveResultImpl instance,
) => <String, dynamic>{
  'look': instance.look,
  'items': instance.items.map((e) => e.toJson()).toList(),
  'warnings': instance.warnings.map((e) => e.toJson()).toList(),
  'blocks': instance.blocks.map((e) => e.toJson()).toList(),
};

_$WardrobeLookBlockedBodyImpl _$$WardrobeLookBlockedBodyImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeLookBlockedBodyImpl(
  error: json['error'] as String,
  message: json['message'] as String?,
  blocks:
      (json['blocks'] as List<dynamic>?)
          ?.map((e) => WardrobeRuleFinding.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeRuleFinding>[],
);

Map<String, dynamic> _$$WardrobeLookBlockedBodyImplToJson(
  _$WardrobeLookBlockedBodyImpl instance,
) => <String, dynamic>{
  'error': instance.error,
  'message': instance.message,
  'blocks': instance.blocks.map((e) => e.toJson()).toList(),
};

_$WardrobeLookDetailImpl _$$WardrobeLookDetailImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeLookDetailImpl(
  look: json['look'],
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => WardrobeLookItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeLookItem>[],
);

Map<String, dynamic> _$$WardrobeLookDetailImplToJson(
  _$WardrobeLookDetailImpl instance,
) => <String, dynamic>{
  'look': instance.look,
  'items': instance.items.map((e) => e.toJson()).toList(),
};

_$WardrobeLookListResponseImpl _$$WardrobeLookListResponseImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeLookListResponseImpl(
  looks:
      (json['looks'] as List<dynamic>?)
          ?.map((e) => e as Map<String, dynamic>)
          .toList() ??
      const <WardrobeRawRow>[],
);

Map<String, dynamic> _$$WardrobeLookListResponseImplToJson(
  _$WardrobeLookListResponseImpl instance,
) => <String, dynamic>{'looks': instance.looks};

_$WardrobeLookDeleteResponseImpl _$$WardrobeLookDeleteResponseImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeLookDeleteResponseImpl(
  deleted: json['deleted'] as bool,
  id: json['id'] as String,
);

Map<String, dynamic> _$$WardrobeLookDeleteResponseImplToJson(
  _$WardrobeLookDeleteResponseImpl instance,
) => <String, dynamic>{'deleted': instance.deleted, 'id': instance.id};

_$WardrobeLookCloneResultImpl _$$WardrobeLookCloneResultImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeLookCloneResultImpl(
  newLookId: json['new_look_id'] as String,
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => WardrobeLookItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeLookItem>[],
);

Map<String, dynamic> _$$WardrobeLookCloneResultImplToJson(
  _$WardrobeLookCloneResultImpl instance,
) => <String, dynamic>{
  'new_look_id': instance.newLookId,
  'items': instance.items.map((e) => e.toJson()).toList(),
};

_$WardrobeLookSwapResponseImpl _$$WardrobeLookSwapResponseImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeLookSwapResponseImpl(
  swapped: json['swapped'] as bool,
  lookId: json['look_id'] as String,
  oldItemId: json['old_item_id'] as String,
  newItemId: json['new_item_id'] as String,
);

Map<String, dynamic> _$$WardrobeLookSwapResponseImplToJson(
  _$WardrobeLookSwapResponseImpl instance,
) => <String, dynamic>{
  'swapped': instance.swapped,
  'look_id': instance.lookId,
  'old_item_id': instance.oldItemId,
  'new_item_id': instance.newItemId,
};

_$WardrobeLookRemoveItemResponseImpl
_$$WardrobeLookRemoveItemResponseImplFromJson(Map<String, dynamic> json) =>
    _$WardrobeLookRemoveItemResponseImpl(
      removed: json['removed'] as bool,
      lookId: json['look_id'] as String,
      itemId: json['item_id'] as String,
    );

Map<String, dynamic> _$$WardrobeLookRemoveItemResponseImplToJson(
  _$WardrobeLookRemoveItemResponseImpl instance,
) => <String, dynamic>{
  'removed': instance.removed,
  'look_id': instance.lookId,
  'item_id': instance.itemId,
};

_$WardrobeRuleImpl _$$WardrobeRuleImplFromJson(Map<String, dynamic> json) =>
    _$WardrobeRuleImpl(
      id: json['id'] as String,
      groupId: json['group_id'] as String? ?? '',
      kind: json['kind'] as String,
      subjectKind: json['subject_kind'] as String,
      subjectValue: json['subject_value'] as String,
      targetKind: json['target_kind'] as String,
      targetValue: json['target_value'] as String,
      severity: json['severity'] as String,
      reason: json['reason'] as String? ?? '',
      enabled: json['enabled'] as bool? ?? false,
    );

Map<String, dynamic> _$$WardrobeRuleImplToJson(_$WardrobeRuleImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'group_id': instance.groupId,
      'kind': instance.kind,
      'subject_kind': instance.subjectKind,
      'subject_value': instance.subjectValue,
      'target_kind': instance.targetKind,
      'target_value': instance.targetValue,
      'severity': instance.severity,
      'reason': instance.reason,
      'enabled': instance.enabled,
    };

_$WardrobeRuleWriteRequestImpl _$$WardrobeRuleWriteRequestImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeRuleWriteRequestImpl(
  kind: json['kind'] as String,
  subjectKind: json['subject_kind'] as String,
  subjectValue: json['subject_value'] as String,
  targetKind: json['target_kind'] as String,
  targetValue: json['target_value'] as String,
  severity: json['severity'] as String,
  reason: json['reason'] as String,
  enabled: json['enabled'] as bool?,
);

Map<String, dynamic> _$$WardrobeRuleWriteRequestImplToJson(
  _$WardrobeRuleWriteRequestImpl instance,
) => <String, dynamic>{
  'kind': instance.kind,
  'subject_kind': instance.subjectKind,
  'subject_value': instance.subjectValue,
  'target_kind': instance.targetKind,
  'target_value': instance.targetValue,
  'severity': instance.severity,
  'reason': instance.reason,
  'enabled': instance.enabled,
};

_$WardrobeRulesListResponseImpl _$$WardrobeRulesListResponseImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeRulesListResponseImpl(
  rules:
      (json['rules'] as List<dynamic>?)
          ?.map((e) => WardrobeRule.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeRule>[],
);

Map<String, dynamic> _$$WardrobeRulesListResponseImplToJson(
  _$WardrobeRulesListResponseImpl instance,
) => <String, dynamic>{'rules': instance.rules.map((e) => e.toJson()).toList()};

_$WardrobeRuleDeleteResponseImpl _$$WardrobeRuleDeleteResponseImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeRuleDeleteResponseImpl(
  deleted: json['deleted'] as bool,
  id: json['id'] as String,
);

Map<String, dynamic> _$$WardrobeRuleDeleteResponseImplToJson(
  _$WardrobeRuleDeleteResponseImpl instance,
) => <String, dynamic>{'deleted': instance.deleted, 'id': instance.id};

_$WardrobeSetsListResponseImpl _$$WardrobeSetsListResponseImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeSetsListResponseImpl(
  sets: json['sets'] as List<dynamic>? ?? const <Object?>[],
  note: json['note'] as String?,
);

Map<String, dynamic> _$$WardrobeSetsListResponseImplToJson(
  _$WardrobeSetsListResponseImpl instance,
) => <String, dynamic>{'sets': instance.sets, 'note': instance.note};

_$WardrobeSetMoveResponseImpl _$$WardrobeSetMoveResponseImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeSetMoveResponseImpl(
  accepted: json['accepted'] as bool,
  parentId: json['parent_id'] as String,
  pendingHost: json['pending_host'] as String?,
);

Map<String, dynamic> _$$WardrobeSetMoveResponseImplToJson(
  _$WardrobeSetMoveResponseImpl instance,
) => <String, dynamic>{
  'accepted': instance.accepted,
  'parent_id': instance.parentId,
  'pending_host': instance.pendingHost,
};

_$WardrobeSetWearResponseImpl _$$WardrobeSetWearResponseImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeSetWearResponseImpl(
  accepted: json['accepted'] as bool,
  parentId: json['parent_id'] as String,
  pendingHost: json['pending_host'] as String?,
);

Map<String, dynamic> _$$WardrobeSetWearResponseImplToJson(
  _$WardrobeSetWearResponseImpl instance,
) => <String, dynamic>{
  'accepted': instance.accepted,
  'parent_id': instance.parentId,
  'pending_host': instance.pendingHost,
};

_$WardrobePlanEntryImpl _$$WardrobePlanEntryImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobePlanEntryImpl(
  id: json['id'] as String,
  lookId: json['look_id'] as String?,
  lookName: json['look_name'] as String?,
  note: json['note'] as String?,
  createdAt: _dateTimeFromJson(json['created_at']),
);

Map<String, dynamic> _$$WardrobePlanEntryImplToJson(
  _$WardrobePlanEntryImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'look_id': instance.lookId,
  'look_name': instance.lookName,
  'note': instance.note,
  'created_at': _dateTimeToJson(instance.createdAt),
};

_$WardrobeCalendarActualImpl _$$WardrobeCalendarActualImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeCalendarActualImpl(
  eventId: json['event_id'] as String,
  profileId: json['profile_id'] as String,
  itemId: json['item_id'] as String,
  itemName: json['item_name'] as String?,
  itemType: json['item_type'] as String?,
  kind: json['kind'] as String,
);

Map<String, dynamic> _$$WardrobeCalendarActualImplToJson(
  _$WardrobeCalendarActualImpl instance,
) => <String, dynamic>{
  'event_id': instance.eventId,
  'profile_id': instance.profileId,
  'item_id': instance.itemId,
  'item_name': instance.itemName,
  'item_type': instance.itemType,
  'kind': instance.kind,
};

_$WardrobeCalendarPlanStateImpl _$$WardrobeCalendarPlanStateImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeCalendarPlanStateImpl(
  planId: json['plan_id'] as String,
  state: json['state'] as String? ?? '',
);

Map<String, dynamic> _$$WardrobeCalendarPlanStateImplToJson(
  _$WardrobeCalendarPlanStateImpl instance,
) => <String, dynamic>{'plan_id': instance.planId, 'state': instance.state};

_$WardrobeCalendarDayImpl _$$WardrobeCalendarDayImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeCalendarDayImpl(
  date: _dateOnlyFromJson(json['date']),
  plans:
      (json['plans'] as List<dynamic>?)
          ?.map((e) => WardrobePlanEntry.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobePlanEntry>[],
  actuals:
      (json['actuals'] as List<dynamic>?)
          ?.map(
            (e) => WardrobeCalendarActual.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <WardrobeCalendarActual>[],
  planStates:
      (json['plan_states'] as List<dynamic>?)
          ?.map(
            (e) =>
                WardrobeCalendarPlanState.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <WardrobeCalendarPlanState>[],
);

Map<String, dynamic> _$$WardrobeCalendarDayImplToJson(
  _$WardrobeCalendarDayImpl instance,
) => <String, dynamic>{
  'date': _requiredDateOnlyToJson(instance.date),
  'plans': instance.plans.map((e) => e.toJson()).toList(),
  'actuals': instance.actuals.map((e) => e.toJson()).toList(),
  'plan_states': instance.planStates.map((e) => e.toJson()).toList(),
};

_$WardrobeCalendarMonthResponseImpl
_$$WardrobeCalendarMonthResponseImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeCalendarMonthResponseImpl(
  month: json['month'] as String,
  coverage: WardrobeCoverage.fromJson(json['coverage'] as Map<String, dynamic>),
  days:
      (json['days'] as List<dynamic>?)
          ?.map((e) => WardrobeCalendarDay.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeCalendarDay>[],
);

Map<String, dynamic> _$$WardrobeCalendarMonthResponseImplToJson(
  _$WardrobeCalendarMonthResponseImpl instance,
) => <String, dynamic>{
  'month': instance.month,
  'coverage': instance.coverage.toJson(),
  'days': instance.days.map((e) => e.toJson()).toList(),
};

_$WardrobePlanCreateRequestImpl _$$WardrobePlanCreateRequestImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobePlanCreateRequestImpl(
  lookId: json['look_id'] as String,
  plannedOn: _dateOnlyFromJson(json['planned_on']),
  note: json['note'] as String?,
);

Map<String, dynamic> _$$WardrobePlanCreateRequestImplToJson(
  _$WardrobePlanCreateRequestImpl instance,
) => <String, dynamic>{
  'look_id': instance.lookId,
  'planned_on': _requiredDateOnlyToJson(instance.plannedOn),
  'note': instance.note,
};

_$WardrobePlanUpdateRequestImpl _$$WardrobePlanUpdateRequestImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobePlanUpdateRequestImpl(
  lookId: json['look_id'] as String?,
  plannedOn: _nullableDateOnlyFromJson(json['planned_on']),
  note: json['note'] as String?,
);

Map<String, dynamic> _$$WardrobePlanUpdateRequestImplToJson(
  _$WardrobePlanUpdateRequestImpl instance,
) => <String, dynamic>{
  if (instance.lookId case final value?) 'look_id': value,
  if (_dateOnlyToJson(instance.plannedOn) case final value?)
    'planned_on': value,
  if (instance.note case final value?) 'note': value,
};

_$WardrobePlanDeleteResponseImpl _$$WardrobePlanDeleteResponseImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobePlanDeleteResponseImpl(
  deleted: json['deleted'] as bool,
  id: json['id'] as String,
);

Map<String, dynamic> _$$WardrobePlanDeleteResponseImplToJson(
  _$WardrobePlanDeleteResponseImpl instance,
) => <String, dynamic>{'deleted': instance.deleted, 'id': instance.id};

_$WardrobeReportCandidateImpl _$$WardrobeReportCandidateImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeReportCandidateImpl(
  itemId: json['item_id'] as String,
  name: json['name'] as String,
  reason: json['reason'] as String,
  metric: json['metric'] as String?,
  daysOwned: (json['days_owned'] as num?)?.toInt() ?? 0,
  wears: (json['wears'] as num?)?.toInt() ?? 0,
  costPerWearMinor: (json['cost_per_wear_minor'] as num?)?.toInt(),
  sourceRuleId: json['source_rule_id'] as String?,
  currency: json['currency'] as String?,
  code: json['code'] as String?,
  params: json['params'] as Map<String, dynamic>? ?? const <String, dynamic>{},
);

Map<String, dynamic> _$$WardrobeReportCandidateImplToJson(
  _$WardrobeReportCandidateImpl instance,
) => <String, dynamic>{
  'item_id': instance.itemId,
  'name': instance.name,
  'reason': instance.reason,
  'metric': instance.metric,
  'days_owned': instance.daysOwned,
  'wears': instance.wears,
  'cost_per_wear_minor': instance.costPerWearMinor,
  'source_rule_id': instance.sourceRuleId,
  'currency': instance.currency,
  'code': instance.code,
  'params': instance.params,
};

_$WardrobeReportImpl _$$WardrobeReportImplFromJson(Map<String, dynamic> json) =>
    _$WardrobeReportImpl(
      verb: json['verb'] as String,
      reason: json['reason'] as String? ?? '',
      coverage: WardrobeCoverage.fromJson(
        json['coverage'] as Map<String, dynamic>,
      ),
      candidates:
          (json['candidates'] as List<dynamic>?)
              ?.map(
                (e) =>
                    WardrobeReportCandidate.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <WardrobeReportCandidate>[],
    );

Map<String, dynamic> _$$WardrobeReportImplToJson(
  _$WardrobeReportImpl instance,
) => <String, dynamic>{
  'verb': instance.verb,
  'reason': instance.reason,
  'coverage': instance.coverage.toJson(),
  'candidates': instance.candidates.map((e) => e.toJson()).toList(),
};
