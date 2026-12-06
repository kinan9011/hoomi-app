// Model round-trip tests for wardrobe_planning_models.dart, using sanitized
// JSON samples transcribed from looks.md, rules.md, sets.md, calendar.md,
// and reports.md. Covers the Looks capitalized-field DTOs explicitly, per
// the Phase 0 blockers ledger.

import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_planning_models.dart';

void main() {
  group('Looks — snake_case DTOs (WR34)', () {
    test('WardrobeLookSaveResult (POST/PUT /looks) and its nested findings '
        'use snake_case keys', () {
      final result = WardrobeLookSaveResult.fromJson({
        'look': {'id': 'dd000001-0000-4000-8000-000000000001'},
        'items': [
          {
            'item_id': 'c9c9c9c9-0000-4000-8000-000000000002',
            'role': 'top',
            'slot': 'torso',
            'position': 0,
            'required': true,
          },
        ],
        'warnings': [],
        'blocks': [
          {
            'severity': 'block',
            'rule_id': 'ee000001-0000-4000-8000-000000000001',
            'subject_summary': 'formal vs activewear',
            'explanation': "these don't pair",
            'forced': false,
          },
        ],
      });

      expect(
        (result.look as Map)['id'],
        'dd000001-0000-4000-8000-000000000001',
      );
      expect(result.items.single.isRequired, isTrue);
      expect(result.blocks.single.severity, 'block');
      expect(
        result.blocks.single.ruleId,
        'ee000001-0000-4000-8000-000000000001',
      );

      final json = result.toJson();
      expect(json.containsKey('look'), isTrue);
      expect(json.containsKey('items'), isTrue);
      expect((json['blocks'] as List).single, {
        'severity': 'block',
        'rule_id': 'ee000001-0000-4000-8000-000000000001',
        'subject_summary': 'formal vs activewear',
        'explanation': "these don't pair",
        'forced': false,
        'code': null,
        'params': <String, dynamic>{},
      });
    });

    test('WardrobeLookDetail parses the snake_case look/items keys', () {
      final detail = WardrobeLookDetail.fromJson({
        'look': {
          'id': 'dd000001-0000-4000-8000-000000000001',
          'name': 'Casual Friday',
          'occasion': 'work',
        },
        'items': [
          {
            'item_id': 'c9c9c9c9-0000-4000-8000-000000000002',
            'role': 'footwear',
            'slot': '',
            'position': 2,
            'required': false,
          },
        ],
        'cover_url': '/photos/x',
        'item_covers': <String, String>{},
      });

      expect((detail.look as Map)['occasion'], 'work');
      expect(detail.items.single.role, 'footwear');
      expect(detail.items.single.position, 2);
      expect(detail.items.single.isRequired, isFalse);
    });

    test('WardrobeLookCloneResult (POST /looks/{id}/clone) uses '
        'new_look_id/items keys', () {
      final clone = WardrobeLookCloneResult.fromJson({
        'new_look_id': 'dd000002-0000-4000-8000-000000000002',
        'items': [
          {
            'item_id': 'c9c9c9c9-0000-4000-8000-000000000002',
            'role': 'top',
            'slot': 'torso',
            'position': 0,
            'required': true,
          },
        ],
      });

      expect(clone.newLookId, 'dd000002-0000-4000-8000-000000000002');
      expect(clone.items.single.slot, 'torso');
    });

    test('WardrobeLookBlockedBody parses the bespoke would_be_blocked 422 '
        'shape (looks.md)', () {
      final body = WardrobeLookBlockedBody.fromJson({
        'error': 'would_be_blocked',
        'message': 'save blocked by rule; pass force_save=true to override',
        'blocks': [
          {
            'severity': 'block',
            'rule_id': 'ee000001-0000-4000-8000-000000000001',
            'subject_summary': 'summary',
            'explanation': 'explanation',
            'forced': false,
          },
        ],
      });

      expect(body.error, 'would_be_blocked');
      expect(body.blocks.single.ruleId, 'ee000001-0000-4000-8000-000000000001');
    });

    test('WardrobeLookItem serializes isRequired back to the wire key '
        '"required" (avoiding the Dart keyword collision)', () {
      const item = WardrobeLookItem(
        itemId: 'i1',
        role: 'top',
        isRequired: true,
      );

      final json = item.toJson();
      expect(json['required'], true);
      expect(json.containsKey('is_required'), isFalse);

      final decoded = WardrobeLookItem.fromJson(json);
      expect(decoded.isRequired, isTrue);
    });

    test(
      'WardrobeLookDeleteResponse is a 200 body, not a 204 (unlike Items/Media)',
      () {
        final response = WardrobeLookDeleteResponse.fromJson({
          'deleted': true,
          'id': 'dd000001-0000-4000-8000-000000000001',
        });
        expect(response.deleted, isTrue);
      },
    );
  });

  group('Rules', () {
    test('a disabled rule has no "enabled" key (ent omitempty) and must '
        'decode as disabled, not enabled', () {
      final rule = WardrobeRule.fromJson({
        'id': 'ee000001-0000-4000-8000-000000000001',
        'group_id': 'a0a0a0a0-0000-4000-8000-000000000000',
        'kind': 'excludes',
        'subject_kind': 'item',
        'subject_value': 'c9c9c9c9-0000-4000-8000-000000000002',
        'target_kind': 'item',
        'target_value': 'c9c9c9c9-0000-4000-8000-000000000003',
        'severity': 'warning',
        'reason': 'Too similar',
      });
      expect(rule.enabled, isFalse);
      expect(
        WardrobeRule.fromJson({...rule.toJson(), 'enabled': true}).enabled,
        isTrue,
      );
    });

    test('WardrobeRule preserves the British "colour" spelling verbatim', () {
      final rule = WardrobeRule.fromJson({
        'id': 'ee000001-0000-4000-8000-000000000001',
        'group_id': 'a0a0a0a0-0000-4000-8000-000000000000',
        'kind': 'clashes_with',
        'subject_kind': 'colour',
        'subject_value': 'red',
        'target_kind': 'colour',
        'target_value': 'orange',
        'severity': 'warning',
        'reason': 'clash',
        'enabled': true,
      });

      expect(rule.subjectKind, 'colour');
      expect(rule.toJson()['subject_kind'], 'colour');
    });
  });

  group('Sets — non-functional stub (sets.md)', () {
    test('WardrobeSetsListResponse round-trips the always-empty stub body', () {
      final response = WardrobeSetsListResponse.fromJson({
        'sets': [],
        'note':
            'Set list reads from host Items.parent_item_id; landing in a host-side follow-up',
      });

      expect(response.sets, isEmpty);
      expect(response.note, isNotNull);
    });

    test('WardrobeSetMoveResponse round-trips the fake 202 accept body', () {
      final response = WardrobeSetMoveResponse.fromJson({
        'accepted': true,
        'parent_id': 'gg000001-0000-4000-8000-000000000001',
        'pending_host': 'locationsvc.MoveItem fan-out lands via host follow-up',
      });

      expect(response.accepted, isTrue);
    });
  });

  group('Calendar / plans', () {
    test('WardrobeCalendarDay uses date-only for `date` and RFC3339 for nested '
        'plans[].createdAt — two conventions in one response', () {
      final day = WardrobeCalendarDay.fromJson({
        'date': '2026-08-04',
        'plans': [
          {
            'id': 'hh000001-0000-4000-8000-000000000001',
            'look_id': 'dd000001-0000-4000-8000-000000000001',
            'look_name': 'Casual Friday',
            'note': 'team offsite',
            'created_at': '2026-07-20T10:00:00Z',
          },
        ],
        'actuals': [
          {
            'event_id': 'cc000001-0000-4000-8000-000000000001',
            'profile_id': '66666666-0000-4000-8000-000000000001',
            'item_id': 'c9c9c9c9-0000-4000-8000-000000000002',
            'item_name': 'Navy wool blazer',
            'item_type': 'clothing',
            'kind': 'manual',
          },
        ],
        'plan_states': [
          {
            'plan_id': 'hh000001-0000-4000-8000-000000000001',
            'state': 'matched',
          },
        ],
      });

      expect(day.date, DateTime(2026, 8, 4));
      expect(
        day.plans.single.createdAt,
        DateTime.parse('2026-07-20T10:00:00Z'),
      );
      expect(day.planStates.single.state, 'matched');

      final json = day.toJson();
      expect(json['date'], '2026-08-04');
      // toIso8601String() always includes milliseconds, even when zero —
      // matches the app-wide apiDateTime() convention (api_date.dart).
      expect(
        (json['plans'] as List).single['created_at'],
        '2026-07-20T10:00:00.000Z',
      );
    });

    test(
      'WardrobePlanCreateRequest sends plannedOn as date-only YYYY-MM-DD',
      () {
        final request = WardrobePlanCreateRequest(
          lookId: 'dd000001-0000-4000-8000-000000000001',
          plannedOn: DateTime(2026, 8, 4),
        );

        expect(request.toJson()['planned_on'], '2026-08-04');
      },
    );

    test('WardrobeCalendarMonthResponse embeds the shared Coverage shape', () {
      final response = WardrobeCalendarMonthResponse.fromJson({
        'month': '2026-08',
        'coverage': {
          'worn_at_least_once': 38,
          'never_worn': 4,
          'days_since_first_log': 210,
          'wears_last_30_days': 27,
          'gaps_in_last_90': 3,
          'stale': false,
          'logged_fraction': 0.83,
        },
        'days': [],
      });

      expect(response.coverage.loggedFraction, 0.83);
    });
  });

  group('Reports', () {
    test('WardrobeReport round-trips a candidate with all fields present', () {
      final report = WardrobeReport.fromJson({
        'verb': 'sell',
        'reason': '',
        'coverage': {
          'worn_at_least_once': 42,
          'never_worn': 8,
          'days_since_first_log': 120,
          'wears_last_30_days': 37,
          'gaps_in_last_90': 2,
          'stale': false,
          'logged_fraction': 0.84,
        },
        'candidates': [
          {
            'item_id': '8f14e45f-ceea-4b6d-8e0c-1a2b3c4d5e6f',
            'name': 'Wool Overcoat',
            'reason': 'Not worn in 180+ days, valued over 20.00',
            'metric': '28.40 per wear',
            'days_owned': 412,
            'wears': 3,
            'cost_per_wear_minor': 2840,
            'source_rule_id': null,
          },
        ],
      });

      expect(report.verb, 'sell');
      expect(report.candidates.single.metric, '28.40 per wear');
      expect(report.candidates.single.sourceRuleId, isNull);
    });

    test(
      'Report.reason at the top level is always empty (reserved, never rendered)',
      () {
        final report = WardrobeReport.fromJson({
          'verb': 'keep',
          'coverage': {'logged_fraction': 0.5},
          'candidates': <Map<String, dynamic>>[],
        });

        expect(report.reason, '');
      },
    );
  });
}
