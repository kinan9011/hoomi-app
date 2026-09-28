// Model round-trip tests for wardrobe_core_models.dart, using sanitized
// JSON samples transcribed from the Phase 0 fixtures (items.md, location.md,
// media.md, search.md, status_timeline.md, wear.md).

import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';

void main() {
  group('Items', () {
    test('WardrobeItem round-trips with a full purchase section', () {
      final json = {
        'id': 'c9c9c9c9-0000-4000-8000-000000000002',
        'group_id': 'a0a0a0a0-0000-4000-8000-000000000000',
        'name': 'Navy wool blazer',
        'description': 'Tailored, single-breasted',
        'attributes': {
          'wardrobe_type': 'clothing',
          'category': 'outerwear',
          'primary_color': 'navy',
          'secondary_colors': <String>[],
          'pattern': 'solid',
          'materials': ['wool'],
          'size_label': '40R',
          'size_system': 'us',
          'fit': 'tailored',
          'usage_frequency': 'monthly',
          'seasons': ['fall', 'winter'],
          'occasions': ['work'],
          'style_tags': ['formal'],
        },
        'long_tail': <String, dynamic>{},
        'purchase': {
          'purchase_date': '2025-11-02',
          'price_minor': 42000,
          'currency': 'USD',
          'discount_minor': 5000,
          'tax_minor': 3200,
          'shipping_minor': 0,
          'store': 'Nordstrom',
          'payment_method': 'credit_card',
          'order_number': 'NS-88213',
          'return_deadline': '2025-12-02',
          'warranty_expires': null,
          'return_status': 'none',
          'refund_minor': null,
        },
      };

      final item = WardrobeItem.fromJson(json);

      expect(item.name, 'Navy wool blazer');
      expect(item.attributes.wardrobeType, 'clothing');
      expect(item.attributes.secondaryColors, isEmpty);
      // Date-only fields parse to the calendar date, never an RFC3339
      // timestamp — no time-of-day/timezone shift.
      expect(item.purchase!.purchaseDate, DateTime(2025, 11, 2));
      expect(item.purchase!.returnDeadline, DateTime(2025, 12, 2));
      expect(item.purchase!.warrantyExpires, isNull);
      expect(item.purchase!.refundMinor, isNull);

      final roundTripped = item.toJson();
      expect(roundTripped['name'], 'Navy wool blazer');
      // wardrobe_type stays nested under attributes on the read-shape
      // round trip (distinct from the top-level write request shape).
      expect((roundTripped['attributes'] as Map)['wardrobe_type'], 'clothing');
      expect((roundTripped['purchase'] as Map)['purchase_date'], '2025-11-02');
      expect((roundTripped['purchase'] as Map)['warranty_expires'], isNull);
    });

    test(
      'purchase absent (null) means "no purchase row", distinct from {}',
      () {
        final withoutPurchase = WardrobeItem.fromJson({
          'id': 'i1',
          'group_id': 'g1',
          'name': 'T-shirt',
          'attributes': {'wardrobe_type': 'clothing'},
        });

        expect(withoutPurchase.purchase, isNull);
        expect(withoutPurchase.toJson()['purchase'], isNull);
      },
    );

    test('WardrobeItemWriteRequest puts wardrobe_type top-level, sibling to '
        'attributes — never nested inside it (the confirmed read/write DTO '
        'asymmetry from items.md)', () {
      const request = WardrobeItemWriteRequest(
        name: 'Navy wool blazer',
        wardrobeType: 'clothing',
        attributes: WardrobeItemAttributesInput(category: 'outerwear'),
      );

      final json = request.toJson();

      expect(json['wardrobe_type'], 'clothing');
      expect((json['attributes'] as Map).containsKey('wardrobe_type'), isFalse);

      final decoded = WardrobeItemWriteRequest.fromJson(json);
      expect(decoded, request);
    });

    test('long_tail round-trips as a free-form map', () {
      final item = WardrobeItem.fromJson({
        'id': 'i1',
        'group_id': 'g1',
        'name': 'Perfume',
        'attributes': {'wardrobe_type': 'perfume'},
        'long_tail': {'fragrance_concentration': 'eau_de_parfum'},
      });

      expect(item.longTail['fragrance_concentration'], 'eau_de_parfum');
    });
  });

  group('Media', () {
    test('WardrobePhoto round-trips all boolean flags and defaults', () {
      final photo = WardrobePhoto.fromJson({
        'id': '44444444-0000-4000-8000-000000000001',
        'attachment_id': '55555555-0000-4000-8000-000000000002',
        'photo_type': 'front',
        'ai_shareable': false,
        'private': false,
        'exportable': true,
        'is_cover': true,
        'sort_order': 0,
        'has_cutout': false,
        'cutout_discarded': false,
      });

      expect(photo.isCover, isTrue);
      expect(photo.toJson(), {
        'id': '44444444-0000-4000-8000-000000000001',
        'attachment_id': '55555555-0000-4000-8000-000000000002',
        'photo_type': 'front',
        'ai_shareable': false,
        'private': false,
        'exportable': true,
        'is_cover': true,
        'sort_order': 0,
        'has_cutout': false,
        'cutout_discarded': false,
      });
    });

    test('WardrobePhotoPatchRequest is all-or-nothing for the private/'
        'exportable/ai_shareable trio at the wire level (media.md blocker) — '
        'the model itself stays a plain nullable-field patch body', () {
      const request = WardrobePhotoPatchRequest(cover: true, private: true);
      final json = request.toJson();
      expect(json['cover'], true);
      expect(json['private'], true);
      expect(json['exportable'], isNull);
      expect(json['ai_shareable'], isNull);
    });
  });

  group('Location', () {
    test(
      'not-yet-placed shape decodes with placed:false and only the profile id',
      () {
        final current = WardrobeLocationCurrent.fromJson({
          'wardrobe_profile_id': '66666666-0000-4000-8000-000000000001',
          'placed': false,
        });

        expect(current.placed, isFalse);
        expect(current.pseudoLocation, isNull);
        expect(current.movedAt, isNull);
      },
    );

    test('placed shape omits the "placed" key entirely — defaults to true', () {
      final current = WardrobeLocationCurrent.fromJson({
        'wardrobe_profile_id': '66666666-0000-4000-8000-000000000001',
        'location_id': '77777777-0000-4000-8000-000000000002',
        'pseudo_location': 'none',
        'note': '',
        'moved_at': '2026-02-20T14:00:00Z',
      });

      expect(current.placed, isTrue);
      expect(current.locationId, '77777777-0000-4000-8000-000000000002');
      // moved_at is RFC3339, a distinct convention from Items' date-only
      // fields — verify it is not truncated to a calendar date.
      expect(current.movedAt, DateTime.parse('2026-02-20T14:00:00Z'));
    });
  });

  group('Search + saved views', () {
    test(
      'WardrobeSearchResponse round-trips hits and an opaque next_cursor',
      () {
        final response = WardrobeSearchResponse.fromJson({
          'hits': [
            {
              'item_id': 'c9c9c9c9-0000-4000-8000-000000000002',
              'name': 'Navy wool blazer',
              'wardrobe_type': 'clothing',
              'category': 'outerwear',
              'primary_color': 'navy',
              'score': 0.92,
              'highlight': 'Navy wool <em>blazer</em>',
            },
          ],
          'next_cursor':
              'eyJpIjoiYzljOWM5YzktMDAwMC00MDAwLTgwMDAtMDAwMDAwMDAwMDAyIn0',
        });

        expect(
          response.hits.single.itemId,
          'c9c9c9c9-0000-4000-8000-000000000002',
        );
        expect(
          response.toJson()['next_cursor'],
          'eyJpIjoiYzljOWM5YzktMDAwMC00MDAwLTgwMDAtMDAwMDAwMDAwMDAyIn0',
        );
      },
    );

    test('WardrobeSavedView round-trips an opaque filter_spec blob', () {
      final view = WardrobeSavedView.fromJson({
        'id': '99999999-0000-4000-8000-000000000001',
        'user_id': 'aaaaaaaa-0000-4000-8000-000000000002',
        'group_id': 'a0a0a0a0-0000-4000-8000-000000000000',
        'name': 'Machine washable, warm',
        'icon': 'washing-machine',
        'position': 0,
        'pinned': true,
        'filter_spec': {'wash_temp': 'wash_30'},
        'is_builtin': false,
      });

      expect(view.filterSpec['wash_temp'], 'wash_30');
      expect(view.toJson()['filter_spec'], {'wash_temp': 'wash_30'});
    });
  });

  group('Status / timeline', () {
    test('the first event has previous_status/reason/actor_id null', () {
      final timeline = WardrobeTimeline.fromJson({
        'events': [
          {
            'id': 'bb000000-0000-4000-8000-000000000000',
            'group_id': 'a0a0a0a0-0000-4000-8000-000000000000',
            'item_id': 'c9c9c9c9-0000-4000-8000-000000000002',
            'wardrobe_profile_id': '66666666-0000-4000-8000-000000000001',
            'status': 'owned',
            'previous_status': null,
            'source': 'create',
            'reason': null,
            'actor_id': null,
            'transitioned_at': '2026-08-04T12:00:00Z',
          },
        ],
        'current_status': 'owned',
        'valid_next_statuses': ['wishlist', 'ordered', 'archived'],
      });

      expect(timeline.events.single.previousStatus, isNull);
      expect(
        timeline.events.single.transitionedAt,
        DateTime.parse('2026-08-04T12:00:00Z'),
      );
      expect(timeline.validNextStatuses, ['wishlist', 'ordered', 'archived']);
    });
  });

  group('Wear', () {
    test('WardrobeLogWearResult round-trips the 201 full-event shape', () {
      final json = {
        'id': 'cc000001-0000-4000-8000-000000000001',
        'wardrobe_profile_id': '66666666-0000-4000-8000-000000000001',
        'worn_on': '2026-08-04T09:00:00Z',
        'occasion': 'work',
        'rating': 4,
        'kind': 'manual',
        'items': [
          {
            'item_id': 'c9c9c9c9-0000-4000-8000-000000000002',
            'item_name': 'Navy wool blazer',
            'item_type': 'clothing',
          },
        ],
      };

      final result = WardrobeLogWearResult.fromJson(json);

      expect(result.idempotent, isFalse);
      expect(result.event!.kind, 'manual');
      expect(result.event!.items.single.itemName, 'Navy wool blazer');
      expect(result.toJson()['id'], 'cc000001-0000-4000-8000-000000000001');
    });

    test(
      'WardrobeLogWearResult round-trips the 200 idempotent sentinel shape',
      () {
        final result = WardrobeLogWearResult.fromJson({'idempotent': true});

        expect(result.idempotent, isTrue);
        expect(result.event, isNull);
        expect(result.toJson(), {'idempotent': true});
      },
    );

    test(
      'WardrobeCostPerWearRow keeps price/currency/cost-per-wear absent, not zero, when unset',
      () {
        final row = WardrobeCostPerWearRow.fromJson({
          'profile_id': 'p1',
          'item_id': 'i1',
          'name': 'Unworn coat',
          'times_worn': 0,
        });

        expect(row.priceMinor, isNull);
        expect(row.currency, isNull);
        expect(row.costPerWearMinor, isNull);
      },
    );

    test('WardrobeCoverage round-trips the shared statsvc.Coverage shape', () {
      final coverage = WardrobeCoverage.fromJson({
        'worn_at_least_once': 38,
        'never_worn': 4,
        'days_since_first_log': 210,
        'wears_last_30_days': 27,
        'gaps_in_last_90': 3,
        'stale': false,
        'logged_fraction': 0.83,
      });

      expect(coverage.loggedFraction, 0.83);
      expect(coverage.toJson()['logged_fraction'], 0.83);
      // Digit-boundary regression: FieldRename.snake alone renders these as
      // wears_last30_days / gaps_in_last90, silently defaulting both to 0.
      expect(coverage.wearsLast30Days, 27);
      expect(coverage.gapsInLast90, 3);
      expect(coverage.toJson()['wears_last_30_days'], 27);
      expect(coverage.toJson()['gaps_in_last_90'], 3);
    });
  });

  group('Bulk operations (Wave 5)', () {
    test('WardrobeBulkResult round-trips applied/skipped/errors + undo', () {
      final result = WardrobeBulkResult.fromJson({
        'applied': ['item-1', 'item-2'],
        'skipped': [
          {'item_id': 'item-3', 'reason': 'not found or deleted'},
        ],
        'errors': <Map<String, dynamic>>[],
        'undo_id': 'aa000001-0000-4000-8000-000000000001',
        'undo_expires_at': '2026-09-28T09:00:10Z',
      });

      expect(result.applied, ['item-1', 'item-2']);
      expect(result.skipped.single.reason, 'not found or deleted');
      expect(result.hasUndo, isTrue);
    });

    test('WardrobeBulkResult.hasUndo is false for the backend\'s zero-value '
        'undoId (no items were applied)', () {
      final result = WardrobeBulkResult.fromJson({
        'applied': <String>[],
        'skipped': <Map<String, dynamic>>[],
        'errors': [
          {'item_id': 'item-1', 'reason': 'boom'},
        ],
        'undo_id': '00000000-0000-0000-0000-000000000000',
        'undo_expires_at': '0001-01-01T00:00:00Z',
      });

      expect(result.hasUndo, isFalse);
    });

    test('WardrobeBulkResult.hasUndo is false when undoId is absent', () {
      final result = WardrobeBulkResult.fromJson({
        'applied': ['item-1'],
      });

      expect(result.hasUndo, isFalse);
    });

    test('WardrobeBulkRequest serializes move args verbatim', () {
      const request = WardrobeBulkRequest(
        op: 'move',
        itemIds: ['item-1', 'item-2'],
        args: {
          'move': {'pseudo_location': 'laundry_basket'},
        },
      );

      expect(request.toJson(), {
        'op': 'move',
        'item_ids': ['item-1', 'item-2'],
        'args': {
          'move': {'pseudo_location': 'laundry_basket'},
        },
      });
    });
  });

  group('Style profile (Wave 5)', () {
    test('WardrobeStyleProfileResponse decodes the empty-profile shape', () {
      final response = WardrobeStyleProfileResponse.fromJson({
        'profile': <String, dynamic>{},
        'schema_version': '1.0.0',
        'empty': true,
      });

      expect(response.empty, isTrue);
      expect(response.display, isNull);
    });

    test(
      'WardrobeStyleProfileResponse decodes a populated profile + display',
      () {
        final response = WardrobeStyleProfileResponse.fromJson({
          'profile': {
            'counts': {
              'by_category': {'outerwear': 3},
            },
          },
          'schema_version': '1.0.0',
          'empty': false,
          'display': {
            'total_items': 42,
            'unused_30d': [
              {'item_id': 'item-1', 'name': 'Navy blazer'},
            ],
            'unused_90d': <Map<String, dynamic>>[],
          },
        });

        expect(response.empty, isFalse);
        expect(response.display!.totalItems, 42);
        expect(response.display!.unused30d.single.name, 'Navy blazer');
        expect(
          (response.profile['counts'] as Map<String, dynamic>)['by_category'],
          {'outerwear': 3},
        );
      },
    );
  });
}
