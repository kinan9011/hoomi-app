import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'cached_reports_repository.dart';
import 'cached_reports_repository_provider.dart';
import 'reports_repository.dart';

/// Resolves the most-recently-cached report timestamp for the staleness pill.
///
/// Returns the timestamp of the most recent report (insurance or BoM), or
/// `null` if nothing has been cached yet.
final reportsStalenessProvider = FutureProvider<DateTime?>((ref) async {
  final repo = ref.watch(cachedReportsRepositoryProvider);
  if (repo is! CachedReportsRepository) return null;
  final insurance = await repo.lastFetchedAtFor('report_insurance');
  final bom = await repo.lastFetchedAtFor('report_bom');
  if (insurance == null) return bom;
  if (bom == null) return insurance;
  return insurance.isAfter(bom) ? insurance : bom;
});
