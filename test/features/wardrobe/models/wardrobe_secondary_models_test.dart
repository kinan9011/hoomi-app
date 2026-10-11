// Model serialization and data integrity tests for Phase 5:
// Trips, Wishlist, Resale, and Dedup.

import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_secondary_models.dart';

void main() {
  group('Trips Models', () {
    test('WardrobeTrip fromJson and toJson roundtrip', () {
      final json = {
        'id': 'trip-1',
        'created_at': '2026-06-01T10:00:00Z',
        'updated_at': '2026-06-01T10:00:00Z',
        'group_id': 'group-1',
        'destination': 'Paris',
        'start_date': '2026-07-01T00:00:00Z',
        'end_date': '2026-07-10T00:00:00Z',
        'luggage_capacity': 'carry_on',
        'laundry_available': true,
        'notes': 'Summer vacation',
        'packed_count': 3,
        'missing_count': 1,
        'returned_count': 0,
      };

      final trip = WardrobeTrip.fromJson(json);
      expect(trip.id, 'trip-1');
      expect(trip.destination, 'Paris');
      expect(trip.luggageCapacity, 'carry_on');
      expect(trip.laundryAvailable, isTrue);
      expect(trip.packedCount, 3);
      expect(trip.missingCount, 1);

      final serialized = trip.toJson();
      expect(serialized['id'], 'trip-1');
      expect(serialized['destination'], 'Paris');
      expect(serialized['laundry_available'], isTrue);
    });

    test('WardrobeTripWriteRequest toJson produces correct payload', () {
      final req = WardrobeTripWriteRequest(
        destination: 'Tokyo',
        startDate: DateTime.utc(2026, 9, 1),
        endDate: DateTime.utc(2026, 9, 15),
        luggageCapacity: 'large',
        laundryAvailable: false,
        notes: 'Business trip',
      );

      final json = req.toJson();
      expect(json['destination'], 'Tokyo');
      expect(json['luggage_capacity'], 'large');
      expect(json['laundry_available'], isFalse);
      expect(json['start_date'], '2026-09-01T00:00:00.000Z');
      expect(json['end_date'], '2026-09-15T00:00:00.000Z');
    });

    test('WardrobePackListItem state updates', () {
      const item = WardrobePackListItem(
        id: 'p1',
        tripId: 't1',
        itemId: 'i1',
        state: 'planned',
        source: 'manual',
      );
      final updated = item.copyWith(state: 'packed');
      expect(updated.state, 'packed');
      expect(updated.id, 'p1');
    });
  });

  group('Wishlist Models', () {
    test('WardrobeWishlistItem fromJson and toJson roundtrip', () {
      final json = {
        'id': 'wish-1',
        'created_at': '2026-05-01T10:00:00Z',
        'updated_at': '2026-05-01T10:00:00Z',
        'group_id': 'group-1',
        'product': 'Classic Trench Coat',
        'url': 'https://example.com/trench',
        'target_price_minor': 19900,
        'currency': 'EUR',
        'priority': 'high',
        'reason': 'Autumn layer',
        'availability': 'in_stock',
      };

      final item = WardrobeWishlistItem.fromJson(json);
      expect(item.id, 'wish-1');
      expect(item.product, 'Classic Trench Coat');
      expect(item.targetPriceMinor, 19900);
      expect(item.priority, 'high');
      expect(item.fulfilledAt, isNull);

      final serialized = item.toJson();
      expect(serialized['id'], 'wish-1');
      expect(serialized['priority'], 'high');
    });

    test('WardrobeWishlistWriteRequest toJson produces correct wire shape', () {
      const req = WardrobeWishlistWriteRequest(
        product: 'Leather Boots',
        targetPriceMinor: 15000,
        currency: 'USD',
        priority: 'medium',
        desiredSize: '42',
      );

      final json = req.toJson();
      expect(json['product'], 'Leather Boots');
      expect(json['target_price_minor'], 15000);
      expect(json['desired_size'], '42');
    });

    test('WardrobeWishlistFulfillRequest encodes source_item_id', () {
      const req = WardrobeWishlistFulfillRequest(sourceItemId: 'item-100');
      final json = req.toJson();
      expect(json['source_item_id'], 'item-100');
    });
  });

  group('Resale Models', () {
    test('WardrobeResaleListing fromJson and toJson roundtrip', () {
      final json = {
        'id': 'resale-1',
        'created_at': '2026-05-01T10:00:00Z',
        'updated_at': '2026-05-01T10:00:00Z',
        'group_id': 'group-1',
        'item_id': 'item-1',
        'title': 'Vintage Wool Blazer',
        'platform': 'grailed',
        'listing_url': 'https://grailed.com/listings/123',
        'initial_asking_price_minor': 15000,
        'current_asking_price_minor': 12000,
        'min_price_minor': 8000,
        'currency': 'USD',
        'status': 'listed',
      };

      final listing = WardrobeResaleListing.fromJson(json);
      expect(listing.id, 'resale-1');
      expect(listing.title, 'Vintage Wool Blazer');
      expect(listing.platform, 'grailed');
      expect(listing.currentAskingPriceMinor, 12000);
      expect(listing.minPriceMinor, 8000);
      expect(listing.status, 'listed');

      final serialized = listing.toJson();
      expect(serialized['id'], 'resale-1');
      expect(serialized['platform'], 'grailed');
    });

    test('WardrobeResaleMarkSoldRequest encodes force_sell flag', () {
      const req = WardrobeResaleMarkSoldRequest(
        salePriceMinor: 6000,
        feesMinor: 600,
        buyer: 'john_doe',
        forceSell: true,
      );

      final json = req.toJson();
      expect(json['sale_price_minor'], 6000);
      expect(json['fees_minor'], 600);
      expect(json['force_sell'], isTrue);
      expect(json['buyer'], 'john_doe');
    });

    test('WardrobeResaleMarkSoldResponse parses below-floor warnings', () {
      final json = {
        'listing': {
          'id': 'resale-1',
          'group_id': 'g1',
          'item_id': 'i1',
          'status': 'listed',
          'created_at': '2026-05-01T10:00:00Z',
          'updated_at': '2026-05-01T10:00:00Z',
        },
        'warnings': [
          {
            'code': 'below_floor',
            'message': 'Net proceeds are below minimum price',
            'net_minor': 5400,
            'min_minor': 8000,
          },
        ],
      };

      final res = WardrobeResaleMarkSoldResponse.fromJson(json);
      expect(res.warnings.length, 1);
      expect(res.warnings.first.code, 'below_floor');
      expect(res.warnings.first.netMinor, 5400);
      expect(res.warnings.first.minMinor, 8000);
    });
  });

  group('Dedup Models', () {
    test('WardrobeDedupMatch parses candidate item and match signals', () {
      final json = {
        'candidate_id': 'item-99',
        'candidate_name': 'Blue Silk Shirt',
        'signal_kind': 'exact',
        'evidence': [
          {
            'key': 'barcode',
            'canonical': '123456789012',
            'on_source': '123456789012',
            'on_match': '123456789012',
          },
        ],
        'is_dismissed': false,
        'detected_at': '2026-05-01T10:00:00Z',
      };

      final match = WardrobeDedupMatch.fromJson(json);
      expect(match.candidateId, 'item-99');
      expect(match.candidateName, 'Blue Silk Shirt');
      expect(match.signalKind, 'exact');
      expect(match.evidence.length, 1);
      expect(match.evidence.first.key, 'barcode');
      expect(match.isDismissed, isFalse);
    });

    test('WardrobeDedupFlagStatus parses kill-switch enabled flag', () {
      final json = {
        'enabled': true,
        'qualifies_to_enable': true,
        'last_precision': 0.98,
        'last_recall': 0.95,
      };

      final status = WardrobeDedupFlagStatus.fromJson(json);
      expect(status.enabled, isTrue);
      expect(status.qualifiesToEnable, isTrue);
      expect(status.lastPrecision, 0.98);
      expect(status.lastRecall, 0.95);
    });
  });
}
