import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/routing/generated/manifest.dart';

/// Routes that were `redirect_to` aliases before the redesign, or whose
/// placeholder screen was removed on purpose.
const _baselineRedirects = {
  'recipesCategories', // placeholder screen removed (store review)
  'shoppingNew',
  'shoppingStoreNew',
  'subscriptionTrackerCalendar',
  'subscriptionsAllLegacy',
  'subscriptionsExpensesLegacy',
  'subscriptionsLegacy',
};

void main() {
  final baseline = File(
    'test/redesign/route_ids_baseline.txt',
  ).readAsLinesSync().map((l) => l.trim()).where((l) => l.isNotEmpty).toSet();

  test('baseline snapshot is intact', () {
    expect(
      baseline,
      hasLength(204),
      reason:
          'route_ids_baseline.txt is the pre-redesign snapshot; never edit it',
    );
  });

  test('no route id from the pre-redesign baseline is removed', () {
    final current = routeManifest.map((r) => r.id).toSet();
    expect(
      baseline.difference(current),
      isEmpty,
      reason: 'Never delete a route id (00-overview.md, Global Constraints)',
    );
  });

  test('no baseline screen route was turned into a redirect', () {
    final redirected = routeManifest
        .where((r) => r.redirectTo != null && baseline.contains(r.id))
        .map((r) => r.id)
        .toSet();
    expect(
      redirected.difference(_baselineRedirects),
      isEmpty,
      reason: 'A redirect drops the screen; restyle it instead',
    );
  });
}
