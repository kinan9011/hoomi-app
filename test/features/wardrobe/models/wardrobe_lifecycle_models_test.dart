// Model round-trip tests for wardrobe_lifecycle_models.dart, using
// sanitized JSON samples transcribed from care.md and lending.md.

import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_lifecycle_models.dart';

void main() {
  group('Care', () {
    test(
      'WardrobeCare round-trips every independently-nullable enum field',
      () {
        final care = WardrobeCare.fromJson({
          'id': 'b1c2d3e4-0001-4a00-8000-000000000001',
          'created_at': '2026-01-05T09:00:00Z',
          'updated_at': '2026-02-01T10:15:00Z',
          'group_id': 'a0a0a0a0-0000-4000-8000-000000000000',
          'item_id': 'c9c9c9c9-0000-4000-8000-000000000002',
          'wash_temp': 'wash_30',
          'wash_process': 'wash_gentle',
          'bleach': 'bleach_none',
          'dry': 'dry_tumble',
          'iron': 'iron_low',
          'professional_care': 'prof_none',
          'symbol_standard': 'iso_3758',
          'interval_days': 14,
          'last_washed_at': '2026-02-01T10:00:00Z',
          'times_washed': 3,
          'next_reminder_at': '2026-03-01T00:00:00Z',
        });

        expect(care.washTemp, 'wash_30');
        expect(care.timesWashed, 3);
        expect(care.lastWashedAt, DateTime.parse('2026-02-01T10:00:00Z'));

        final json = care.toJson();
        expect(json['wash_temp'], 'wash_30');
        expect(json['times_washed'], 3);
      },
    );

    test('WardrobeWashEvent notes is nullable on read', () {
      final event = WardrobeWashEvent.fromJson({
        'id': 'd4d4d4d4-0000-4000-8000-000000000003',
        'created_at': '2026-02-01T10:00:00Z',
        'updated_at': '2026-02-01T10:00:00Z',
        'group_id': 'a0a0a0a0-0000-4000-8000-000000000000',
        'item_id': 'c9c9c9c9-0000-4000-8000-000000000002',
        'wardrobe_care_id': 'b1c2d3e4-0001-4a00-8000-000000000001',
        'washed_at': '2026-02-01T10:00:00Z',
        'notes': null,
      });

      expect(event.notes, isNull);
    });

    test('WardrobeDamageNote requires note + noted_at', () {
      final note = WardrobeDamageNote.fromJson({
        'id': 'e5e5e5e5-0000-4000-8000-000000000004',
        'created_at': '2026-02-10T08:30:00Z',
        'updated_at': '2026-02-10T08:30:00Z',
        'group_id': 'a0a0a0a0-0000-4000-8000-000000000000',
        'item_id': 'c9c9c9c9-0000-4000-8000-000000000002',
        'note': 'Small tear on left cuff, pre-existing',
        'noted_at': '2026-02-10T08:30:00Z',
      });

      expect(note.note, 'Small tear on left cuff, pre-existing');
      // toIso8601String() always includes milliseconds, even when zero —
      // matches the app-wide apiDateTime() convention (api_date.dart).
      expect(note.toJson()['noted_at'], '2026-02-10T08:30:00.000Z');
    });

    test(
      'WardrobeCareSearchResponse decodes a bare item-id list, no card data',
      () {
        final response = WardrobeCareSearchResponse.fromJson({
          'item_ids': [
            'c9c9c9c9-0000-4000-8000-000000000002',
            'f6f6f6f6-0000-4000-8000-000000000005',
          ],
        });

        expect(response.itemIds, hasLength(2));
      },
    );
  });

  group('Lending / borrowing', () {
    test(
      'WardrobeLendOutResponse round-trips the nested detail + sibling-'
      'echoed host_record_id (the only nested+echoed shape in this scope)',
      () {
        final response = WardrobeLendOutResponse.fromJson({
          'detail': {
            'id': '11111111-0000-4000-8000-000000000001',
            'created_at': '2026-02-15T12:00:00Z',
            'updated_at': '2026-02-15T12:00:00Z',
            'group_id': 'a0a0a0a0-0000-4000-8000-000000000000',
            'item_id': 'c9c9c9c9-0000-4000-8000-000000000002',
            'host_lending_record_id': '22222222-0000-4000-8000-000000000002',
            'deposit_minor': 5000,
            'currency': 'USD',
            'condition_before': 'good',
            'condition_after': null,
            'condition_notes': 'Lent to a friend for a wedding',
            'reminder_days': 3,
            'next_reminder_at': '2026-02-27T00:00:00Z',
          },
          'host_record_id': '22222222-0000-4000-8000-000000000002',
        });

        expect(response.detail.hostLendingRecordId, response.hostRecordId);
        expect(response.detail.conditionAfter, isNull);
        expect(response.detail.depositMinor, 5000);
      },
    );

    test('WardrobeBorrowingRecord has no item_id field at all — borrowed items '
        'never appear in the owned item list (lending.md design note)', () {
      final record = WardrobeBorrowingRecord.fromJson({
        'id': '33333333-0000-4000-8000-000000000003',
        'created_at': '2026-03-01T09:00:00Z',
        'updated_at': '2026-03-01T09:00:00Z',
        'group_id': 'a0a0a0a0-0000-4000-8000-000000000000',
        'lender_name': 'Alex Rivera',
        'lender_contact': 'alex@example.com',
        'borrowed_at': '2026-03-01T09:00:00Z',
        'due_back_at': '2026-03-15T09:00:00Z',
        'returned_at': null,
        'description': 'Black leather jacket, size M',
        'serial_or_photo_url': null,
        'notes': 'Return before her trip',
      });

      expect(record.returnedAt, isNull);
      final json = record.toJson();
      expect(json.containsKey('item_id'), isFalse);
    });

    test(
      'WardrobeActiveLendingsResponse decodes the {"lendings": [...]} envelope',
      () {
        final response = WardrobeActiveLendingsResponse.fromJson({
          'lendings': [],
        });
        expect(response.lendings, isEmpty);
      },
    );

    test(
      'WardrobeActiveBorrowingResponse decodes the {"borrowed": [...]} envelope',
      () {
        final response = WardrobeActiveBorrowingResponse.fromJson({
          'borrowed': [],
        });
        expect(response.borrowed, isEmpty);
      },
    );
  });

  group('WardrobeLendingDetail.dueBack', () {
    WardrobeLendingDetail lending({DateTime? reminder, int? days}) =>
        WardrobeLendingDetail(
          id: 'l1',
          createdAt: DateTime.utc(2026),
          updatedAt: DateTime.utc(2026),
          groupId: 'g',
          itemId: 'i',
          hostLendingRecordId: 'h',
          nextReminderAt: reminder,
          reminderDays: days,
        );

    test('is next_reminder_at + reminder_days (the backend stores the '
        'reminder, not the due date)', () {
      final detail = WardrobeLendingDetail.fromJson({
        'id': 'l1',
        'created_at': '2026-02-15T12:00:00Z',
        'updated_at': '2026-02-15T12:00:00Z',
        'group_id': 'g',
        'item_id': 'i',
        'host_lending_record_id': 'h',
        'reminder_days': 5,
        'next_reminder_at': '2026-02-22T23:00:00Z',
      });
      expect(detail.dueBack, DateTime.utc(2026, 2, 27, 23));
    });

    test('falls back to the server default of 3 days', () {
      expect(
        lending(reminder: DateTime.utc(2026, 3, 1)).dueBack,
        DateTime.utc(2026, 3, 4),
      );
      expect(
        lending(reminder: DateTime.utc(2026, 3, 1), days: 0).dueBack,
        DateTime.utc(2026, 3, 4),
      );
    });

    test('is null once returned (next_reminder_at cleared)', () {
      expect(lending(days: 3).dueBack, isNull);
    });
  });
}
