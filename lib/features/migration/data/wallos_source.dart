import '../../../core/api/api_date.dart';
import '../../../core/api/migration_api_paths.dart';
import '../models/migration_models.dart';
import 'live_source.dart';
import 'migration_repository.dart';
import 'source_error.dart';

/// Wallos subscriptions turned into the rows Hoomi's subscription import
/// takes, plus what could not be.
class WallosData {
  const WallosData({
    required this.rows,
    this.skipped = 0,
    this.errors = const [],
  });

  final List<Map<String, Object?>> rows;

  /// Inactive subscriptions.
  final int skipped;
  final List<String> errors;
}

/// Wallos: `GET /api/subscriptions/get_subscriptions.php?api_key=`.
class WallosSource implements LiveSource {
  const WallosSource();

  @override
  Future<Object> read(SourceCtx ctx) async {
    final query = {'api_key': ctx.key.trim()};
    final subs = await sourceGet(
      ctx,
      MigrationApiPaths.wallosSubscriptions,
      query: query,
    );
    final list = wallosList(subs, 'subscriptions');
    final currencies = await sourceGet(
      ctx,
      MigrationApiPaths.wallosCurrencies,
      query: query,
    );
    return wallosRows(list, wallosList(currencies, 'currencies'));
  }

  @override
  Map<LiveKind, int> counts(Object data) => {
    LiveKind.subscriptions: (data as WallosData).rows.length,
  };

  @override
  Future<ImportSummary> write(
    Object data,
    MigrationRepository repo,
    SourceCtx ctx,
  ) async {
    final d = data as WallosData;
    final have = await repo.subscriptionKeys(cancelToken: ctx.cancel);
    final fresh = <Map<String, Object?>>[];
    var duplicates = 0;
    for (final row in d.rows) {
      if (have.add(wallosKey('${row['name']}', '${row['currency']}'))) {
        fresh.add(row);
      } else {
        duplicates++;
      }
    }
    var imported = 0;
    final errors = [...d.errors];
    ctx.progress?.call(0, fresh.length);
    for (var i = 0; i < fresh.length; i += _chunk) {
      final end = i + _chunk > fresh.length ? fresh.length : i + _chunk;
      final res = await repo.commitSubscriptions(
        fresh.sublist(i, end),
        cancelToken: ctx.cancel,
      );
      imported += res.imported;
      errors.addAll(res.errors);
      ctx.progress?.call(end, fresh.length);
    }
    return ImportSummary(
      imported: imported,
      skipped: d.skipped + duplicates,
      errors: errors,
    );
  }

  /// Hoomi accepts 1..500 rows per commit.
  static const int _chunk = 500;
}

/// Dedup key shared with `MigrationRepository.subscriptionKeys`.
String wallosKey(String name, String currency) =>
    '${name.trim().toLowerCase()}|${currency.trim().toUpperCase()}';

/// The array under [field] of a Wallos reply. A reply with `success: false`
/// is a rejected key; anything else unexpected is "not Wallos".
List<Object?> wallosList(Object? reply, String field) {
  if (reply is Map) {
    if (reply['success'] == false) {
      throw const SourceException(SourceErrorKind.unauthorized);
    }
    final list = reply[field];
    if (list is List) return list;
  }
  throw const SourceException(SourceErrorKind.notRecognised);
}

/// Maps Wallos subscriptions to Hoomi subscription rows.
///
/// ponytail: Wallos cycle ids (1 day, 2 week, 3 month, 4 year) are from the
/// Wallos schema, unverified against a live server; month/year multiples
/// without a Hoomi cycle become `custom` with 30 / 365 days per unit.
WallosData wallosRows(List<Object?> subscriptions, List<Object?> currencies) {
  final codes = <String, String>{
    for (final c in currencies)
      if (c is Map && c['id'] != null && c['code'] != null)
        '${c['id']}': '${c['code']}',
  };
  final rows = <Map<String, Object?>>[];
  final errors = <String>[];
  var skipped = 0;
  for (final s in subscriptions) {
    if (s is! Map) continue;
    final name = '${s['name'] ?? ''}'.trim();
    if (name.isEmpty) continue;
    if ('${s['inactive']}' == '1') {
      skipped++;
      continue;
    }
    final code = codes['${s['currency_id']}'];
    final price = s['price'] is num
        ? (s['price'] as num).toDouble()
        : double.tryParse('${s['price']}'.replaceAll(',', '.'));
    final next = _date(s['next_payment']);
    final start = _date(s['start_date']);
    if (code == null || price == null || (next ?? start) == null) {
      errors.add('$name: missing price, currency or date');
      continue;
    }
    final (cycle, days) = wallosCycle(s['cycle'], s['frequency']);
    final category = '${s['category_name'] ?? ''}'.trim().toLowerCase();
    final url = '${s['url'] ?? ''}'.trim();
    final method = '${s['payment_method_name'] ?? ''}'.trim();
    rows.add({
      'name': name,
      'provider': '',
      'url': ?(url.isEmpty ? null : url),
      'category': (category.isEmpty || category == 'no category')
          ? 'other'
          : category,
      'amount': price,
      'currency': code,
      'billingCycle': cycle,
      'customDays': ?days,
      'nextBilling': apiDateWithMidnightUTC((next ?? start)!),
      'startedAt': apiDateWithMidnightUTC((start ?? next)!),
      'autoRenew': '${s['auto_renew']}' != '0',
      'paymentMethod': ?(method.isEmpty ? null : method),
      'contractDuration': '',
      'notes': '${s['notes'] ?? ''}',
      'tags': const <String>[],
      'visibility': 'home',
    });
  }
  return WallosData(rows: rows, skipped: skipped, errors: errors);
}

/// Wallos (cycle id or name, "every [frequency] cycles") → Hoomi
/// `(billingCycle, customDays)`.
(String, int?) wallosCycle(Object? cycle, Object? frequency) {
  final f = (int.tryParse('$frequency') ?? 1).clamp(1, 1000);
  final unit = switch ('$cycle'.trim().toLowerCase()) {
    '1' || 'daily' || 'day' => 1,
    '2' || 'weekly' || 'week' => 7,
    '3' || 'monthly' || 'month' => 30,
    '4' || 'yearly' || 'year' => 365,
    _ => 30,
  };
  return switch ((unit, f)) {
    (7, 1) || (1, 7) => ('weekly', null),
    (30, 1) => ('monthly', null),
    (30, 3) => ('quarterly', null),
    (30, 12) || (365, 1) => ('yearly', null),
    _ => ('custom', unit * f),
  };
}

DateTime? _date(Object? v) {
  final s = '${v ?? ''}'.trim();
  if (s.length < 10 || s.startsWith('0000')) return null;
  final d = DateTime.tryParse(s.substring(0, 10));
  return d == null ? null : DateTime.utc(d.year, d.month, d.day);
}
