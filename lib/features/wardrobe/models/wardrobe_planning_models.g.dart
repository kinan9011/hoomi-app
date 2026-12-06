// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wardrobe_planning_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WardrobeLookItem _$WardrobeLookItemFromJson(Map<String, dynamic> json) =>
    _WardrobeLookItem(
      itemId: json['item_id'] as String,
      role: json['role'] as String,
      slot: json['slot'] as String?,
      position: (json['position'] as num?)?.toInt() ?? 0,
      isRequired: json['required'] as bool? ?? false,
      available: json['available'] as bool?,
    );

Map<String, dynamic> _$WardrobeLookItemToJson(_WardrobeLookItem instance) =>
    <String, dynamic>{
      'item_id': instance.itemId,
      'role': instance.role,
      'slot': instance.slot,
      'position': instance.position,
      'required': instance.isRequired,
      'available': instance.available,
    };

_WardrobeLookItemInput _$WardrobeLookItemInputFromJson(
  Map<String, dynamic> json,
) => _WardrobeLookItemInput(
  itemId: json['item_id'] as String,
  role: json['role'] as String?,
  slot: json['slot'] as String?,
  position: (json['position'] as num?)?.toInt(),
  isRequired: json['required'] as bool?,
);

Map<String, dynamic> _$WardrobeLookItemInputToJson(
  _WardrobeLookItemInput instance,
) => <String, dynamic>{
  'item_id': instance.itemId,
  'role': instance.role,
  'slot': instance.slot,
  'position': instance.position,
  'required': instance.isRequired,
};

_WardrobeRuleFinding _$WardrobeRuleFindingFromJson(Map<String, dynamic> json) =>
    _WardrobeRuleFinding(
      severity: json['severity'] as String,
      ruleId: json['rule_id'] as String?,
      subjectSummary: json['subject_summary'] as String?,
      explanation: json['explanation'] as String?,
      forced: json['forced'] as bool? ?? false,
      code: json['code'] as String?,
      params:
          json['params'] as Map<String, dynamic>? ?? const <String, dynamic>{},
    );

Map<String, dynamic> _$WardrobeRuleFindingToJson(
  _WardrobeRuleFinding instance,
) => <String, dynamic>{
  'severity': instance.severity,
  'rule_id': instance.ruleId,
  'subject_summary': instance.subjectSummary,
  'explanation': instance.explanation,
  'forced': instance.forced,
  'code': instance.code,
  'params': instance.params,
};

_WardrobeLookWriteRequest _$WardrobeLookWriteRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeLookWriteRequest(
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

Map<String, dynamic> _$WardrobeLookWriteRequestToJson(
  _WardrobeLookWriteRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'occasion': instance.occasion,
  'season': instance.season,
  'weather': instance.weather,
  'dress_code': instance.dressCode,
  'notes': instance.notes,
  'rating': instance.rating,
  'cover_photo_meta_id': instance.coverPhotoMetaId,
  'items': ?instance.items?.map((e) => e.toJson()).toList(),
  'force_save': instance.forceSave,
};

_WardrobeLookSaveResult _$WardrobeLookSaveResultFromJson(
  Map<String, dynamic> json,
) => _WardrobeLookSaveResult(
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

Map<String, dynamic> _$WardrobeLookSaveResultToJson(
  _WardrobeLookSaveResult instance,
) => <String, dynamic>{
  'look': instance.look,
  'items': instance.items.map((e) => e.toJson()).toList(),
  'warnings': instance.warnings.map((e) => e.toJson()).toList(),
  'blocks': instance.blocks.map((e) => e.toJson()).toList(),
};

_WardrobeLookBlockedBody _$WardrobeLookBlockedBodyFromJson(
  Map<String, dynamic> json,
) => _WardrobeLookBlockedBody(
  error: json['error'] as String,
  message: json['message'] as String?,
  blocks:
      (json['blocks'] as List<dynamic>?)
          ?.map((e) => WardrobeRuleFinding.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeRuleFinding>[],
);

Map<String, dynamic> _$WardrobeLookBlockedBodyToJson(
  _WardrobeLookBlockedBody instance,
) => <String, dynamic>{
  'error': instance.error,
  'message': instance.message,
  'blocks': instance.blocks.map((e) => e.toJson()).toList(),
};

_WardrobeLookDetail _$WardrobeLookDetailFromJson(Map<String, dynamic> json) =>
    _WardrobeLookDetail(
      look: json['look'],
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => WardrobeLookItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <WardrobeLookItem>[],
    );

Map<String, dynamic> _$WardrobeLookDetailToJson(_WardrobeLookDetail instance) =>
    <String, dynamic>{
      'look': instance.look,
      'items': instance.items.map((e) => e.toJson()).toList(),
    };

_WardrobeLookListResponse _$WardrobeLookListResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeLookListResponse(
  looks:
      (json['looks'] as List<dynamic>?)
          ?.map((e) => e as Map<String, dynamic>)
          .toList() ??
      const <WardrobeRawRow>[],
);

Map<String, dynamic> _$WardrobeLookListResponseToJson(
  _WardrobeLookListResponse instance,
) => <String, dynamic>{'looks': instance.looks};

_WardrobeLookDeleteResponse _$WardrobeLookDeleteResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeLookDeleteResponse(
  deleted: json['deleted'] as bool,
  id: json['id'] as String,
);

Map<String, dynamic> _$WardrobeLookDeleteResponseToJson(
  _WardrobeLookDeleteResponse instance,
) => <String, dynamic>{'deleted': instance.deleted, 'id': instance.id};

_WardrobeLookCloneResult _$WardrobeLookCloneResultFromJson(
  Map<String, dynamic> json,
) => _WardrobeLookCloneResult(
  newLookId: json['new_look_id'] as String,
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => WardrobeLookItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeLookItem>[],
);

Map<String, dynamic> _$WardrobeLookCloneResultToJson(
  _WardrobeLookCloneResult instance,
) => <String, dynamic>{
  'new_look_id': instance.newLookId,
  'items': instance.items.map((e) => e.toJson()).toList(),
};

_WardrobeLookSwapResponse _$WardrobeLookSwapResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeLookSwapResponse(
  swapped: json['swapped'] as bool,
  lookId: json['look_id'] as String,
  oldItemId: json['old_item_id'] as String,
  newItemId: json['new_item_id'] as String,
);

Map<String, dynamic> _$WardrobeLookSwapResponseToJson(
  _WardrobeLookSwapResponse instance,
) => <String, dynamic>{
  'swapped': instance.swapped,
  'look_id': instance.lookId,
  'old_item_id': instance.oldItemId,
  'new_item_id': instance.newItemId,
};

_WardrobeLookRemoveItemResponse _$WardrobeLookRemoveItemResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeLookRemoveItemResponse(
  removed: json['removed'] as bool,
  lookId: json['look_id'] as String,
  itemId: json['item_id'] as String,
);

Map<String, dynamic> _$WardrobeLookRemoveItemResponseToJson(
  _WardrobeLookRemoveItemResponse instance,
) => <String, dynamic>{
  'removed': instance.removed,
  'look_id': instance.lookId,
  'item_id': instance.itemId,
};

_WardrobeRule _$WardrobeRuleFromJson(Map<String, dynamic> json) =>
    _WardrobeRule(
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

Map<String, dynamic> _$WardrobeRuleToJson(_WardrobeRule instance) =>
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

_WardrobeRuleWriteRequest _$WardrobeRuleWriteRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeRuleWriteRequest(
  kind: json['kind'] as String,
  subjectKind: json['subject_kind'] as String,
  subjectValue: json['subject_value'] as String,
  targetKind: json['target_kind'] as String,
  targetValue: json['target_value'] as String,
  severity: json['severity'] as String,
  reason: json['reason'] as String,
  enabled: json['enabled'] as bool?,
);

Map<String, dynamic> _$WardrobeRuleWriteRequestToJson(
  _WardrobeRuleWriteRequest instance,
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

_WardrobeRulesListResponse _$WardrobeRulesListResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeRulesListResponse(
  rules:
      (json['rules'] as List<dynamic>?)
          ?.map((e) => WardrobeRule.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeRule>[],
);

Map<String, dynamic> _$WardrobeRulesListResponseToJson(
  _WardrobeRulesListResponse instance,
) => <String, dynamic>{'rules': instance.rules.map((e) => e.toJson()).toList()};

_WardrobeRuleDeleteResponse _$WardrobeRuleDeleteResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeRuleDeleteResponse(
  deleted: json['deleted'] as bool,
  id: json['id'] as String,
);

Map<String, dynamic> _$WardrobeRuleDeleteResponseToJson(
  _WardrobeRuleDeleteResponse instance,
) => <String, dynamic>{'deleted': instance.deleted, 'id': instance.id};

_WardrobeSetsListResponse _$WardrobeSetsListResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeSetsListResponse(
  sets: json['sets'] as List<dynamic>? ?? const <Object?>[],
  note: json['note'] as String?,
);

Map<String, dynamic> _$WardrobeSetsListResponseToJson(
  _WardrobeSetsListResponse instance,
) => <String, dynamic>{'sets': instance.sets, 'note': instance.note};

_WardrobeSetMoveResponse _$WardrobeSetMoveResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeSetMoveResponse(
  accepted: json['accepted'] as bool,
  parentId: json['parent_id'] as String,
  pendingHost: json['pending_host'] as String?,
);

Map<String, dynamic> _$WardrobeSetMoveResponseToJson(
  _WardrobeSetMoveResponse instance,
) => <String, dynamic>{
  'accepted': instance.accepted,
  'parent_id': instance.parentId,
  'pending_host': instance.pendingHost,
};

_WardrobeSetWearResponse _$WardrobeSetWearResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeSetWearResponse(
  accepted: json['accepted'] as bool,
  parentId: json['parent_id'] as String,
  pendingHost: json['pending_host'] as String?,
);

Map<String, dynamic> _$WardrobeSetWearResponseToJson(
  _WardrobeSetWearResponse instance,
) => <String, dynamic>{
  'accepted': instance.accepted,
  'parent_id': instance.parentId,
  'pending_host': instance.pendingHost,
};

_WardrobePlanEntry _$WardrobePlanEntryFromJson(Map<String, dynamic> json) =>
    _WardrobePlanEntry(
      id: json['id'] as String,
      lookId: json['look_id'] as String?,
      lookName: json['look_name'] as String?,
      note: json['note'] as String?,
      createdAt: _dateTimeFromJson(json['created_at']),
    );

Map<String, dynamic> _$WardrobePlanEntryToJson(_WardrobePlanEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'look_id': instance.lookId,
      'look_name': instance.lookName,
      'note': instance.note,
      'created_at': _dateTimeToJson(instance.createdAt),
    };

_WardrobeCalendarActual _$WardrobeCalendarActualFromJson(
  Map<String, dynamic> json,
) => _WardrobeCalendarActual(
  eventId: json['event_id'] as String,
  profileId: json['profile_id'] as String,
  itemId: json['item_id'] as String,
  itemName: json['item_name'] as String?,
  itemType: json['item_type'] as String?,
  kind: json['kind'] as String,
);

Map<String, dynamic> _$WardrobeCalendarActualToJson(
  _WardrobeCalendarActual instance,
) => <String, dynamic>{
  'event_id': instance.eventId,
  'profile_id': instance.profileId,
  'item_id': instance.itemId,
  'item_name': instance.itemName,
  'item_type': instance.itemType,
  'kind': instance.kind,
};

_WardrobeCalendarPlanState _$WardrobeCalendarPlanStateFromJson(
  Map<String, dynamic> json,
) => _WardrobeCalendarPlanState(
  planId: json['plan_id'] as String,
  state: json['state'] as String? ?? '',
);

Map<String, dynamic> _$WardrobeCalendarPlanStateToJson(
  _WardrobeCalendarPlanState instance,
) => <String, dynamic>{'plan_id': instance.planId, 'state': instance.state};

_WardrobeCalendarDay _$WardrobeCalendarDayFromJson(
  Map<String, dynamic> json,
) => _WardrobeCalendarDay(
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

Map<String, dynamic> _$WardrobeCalendarDayToJson(
  _WardrobeCalendarDay instance,
) => <String, dynamic>{
  'date': _requiredDateOnlyToJson(instance.date),
  'plans': instance.plans.map((e) => e.toJson()).toList(),
  'actuals': instance.actuals.map((e) => e.toJson()).toList(),
  'plan_states': instance.planStates.map((e) => e.toJson()).toList(),
};

_WardrobeCalendarMonthResponse _$WardrobeCalendarMonthResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeCalendarMonthResponse(
  month: json['month'] as String,
  coverage: WardrobeCoverage.fromJson(json['coverage'] as Map<String, dynamic>),
  days:
      (json['days'] as List<dynamic>?)
          ?.map((e) => WardrobeCalendarDay.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WardrobeCalendarDay>[],
);

Map<String, dynamic> _$WardrobeCalendarMonthResponseToJson(
  _WardrobeCalendarMonthResponse instance,
) => <String, dynamic>{
  'month': instance.month,
  'coverage': instance.coverage.toJson(),
  'days': instance.days.map((e) => e.toJson()).toList(),
};

_WardrobePlanCreateRequest _$WardrobePlanCreateRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobePlanCreateRequest(
  lookId: json['look_id'] as String,
  plannedOn: _dateOnlyFromJson(json['planned_on']),
  note: json['note'] as String?,
);

Map<String, dynamic> _$WardrobePlanCreateRequestToJson(
  _WardrobePlanCreateRequest instance,
) => <String, dynamic>{
  'look_id': instance.lookId,
  'planned_on': _requiredDateOnlyToJson(instance.plannedOn),
  'note': instance.note,
};

_WardrobePlanUpdateRequest _$WardrobePlanUpdateRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobePlanUpdateRequest(
  lookId: json['look_id'] as String?,
  plannedOn: _nullableDateOnlyFromJson(json['planned_on']),
  note: json['note'] as String?,
);

Map<String, dynamic> _$WardrobePlanUpdateRequestToJson(
  _WardrobePlanUpdateRequest instance,
) => <String, dynamic>{
  'look_id': ?instance.lookId,
  'planned_on': ?_dateOnlyToJson(instance.plannedOn),
  'note': ?instance.note,
};

_WardrobePlanDeleteResponse _$WardrobePlanDeleteResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobePlanDeleteResponse(
  deleted: json['deleted'] as bool,
  id: json['id'] as String,
);

Map<String, dynamic> _$WardrobePlanDeleteResponseToJson(
  _WardrobePlanDeleteResponse instance,
) => <String, dynamic>{'deleted': instance.deleted, 'id': instance.id};

_WardrobeReportCandidate _$WardrobeReportCandidateFromJson(
  Map<String, dynamic> json,
) => _WardrobeReportCandidate(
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

Map<String, dynamic> _$WardrobeReportCandidateToJson(
  _WardrobeReportCandidate instance,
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

_WardrobeReport _$WardrobeReportFromJson(Map<String, dynamic> json) =>
    _WardrobeReport(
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

Map<String, dynamic> _$WardrobeReportToJson(_WardrobeReport instance) =>
    <String, dynamic>{
      'verb': instance.verb,
      'reason': instance.reason,
      'coverage': instance.coverage.toJson(),
      'candidates': instance.candidates.map((e) => e.toJson()).toList(),
    };
