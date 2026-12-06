import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/auth_api_paths.dart';
import '../../../core/api/expenses_api_paths.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/items_api_paths.dart';
import '../../../core/api/locations_api_paths.dart';
import '../../../core/api/migration_api_paths.dart';
import '../../../core/api/pantry_api_paths.dart';
import '../../../core/api/subscription_tracker_api_paths.dart';
import '../models/migration_models.dart';

final migrationRepositoryProvider = Provider<MigrationRepository>(
  (ref) => MigrationRepository(ref.watch(dioProvider)),
);

/// Hoomi-side calls of the import flows. Uses core paths only, so the
/// migration feature does not depend on the items, printing or locations
/// features.
class MigrationRepository {
  const MigrationRepository(this._dio);

  final Dio _dio;

  /// Backend default `max_file_upload`.
  static const int defaultMaxUploadBytes = 10 * 1024 * 1024;

  /// `POST /items/import` with the CSV as multipart field `csv`.
  Future<ItemsImportResult> importItemsCsv(
    Uint8List csv, {
    String filename = 'homebox.csv',
    CancelToken? cancelToken,
  }) async {
    final res = await _guard(
      () => _dio.post<Object?>(
        ItemsApiPaths.itemsImport,
        data: FormData.fromMap({
          'csv': MultipartFile.fromBytes(csv, filename: filename),
        }),
        options: Options(
          sendTimeout: const Duration(minutes: 5),
          receiveTimeout: const Duration(minutes: 5),
        ),
        cancelToken: cancelToken,
      ),
    );
    return ItemsImportResult.fromResponse(res.data);
  }

  /// Titles of the files already attached to [itemId] (empty on failure), so
  /// a re-run does not attach the same photo twice.
  Future<Set<String>> attachmentTitles(String itemId) async {
    try {
      final res = await _dio.get<Object?>(ItemsApiPaths.item(itemId));
      final data = res.data;
      final list = data is Map ? data['attachments'] : null;
      return {
        if (list is List)
          for (final a in list)
            if (a is Map && a['title'] is String) a['title'] as String,
      };
    } catch (_) {
      return <String>{};
    }
  }

  /// Same multipart body as the item form's uploads.
  Future<void> uploadAttachment(
    String itemId, {
    required Uint8List bytes,
    required String name,
    required String type,
    required bool primary,
    CancelToken? cancelToken,
  }) => _guard(
    () => _dio.post<Object?>(
      ItemsApiPaths.itemAttachments(itemId),
      data: FormData.fromMap({
        'file': MultipartFile.fromBytes(bytes, filename: name),
        'name': name,
        'type': type,
        'primary': primary.toString(),
      }),
      options: Options(
        sendTimeout: const Duration(minutes: 3),
        receiveTimeout: const Duration(minutes: 3),
      ),
      cancelToken: cancelToken,
    ),
  );

  /// Server upload limit from `GET /status` (`maxUploadSizeMb`).
  Future<int> maxUploadBytes() async {
    try {
      final res = await _dio.get<Map<String, dynamic>>(AuthApiPaths.status);
      final mb = res.data?['maxUploadSizeMb'];
      if (mb is num && mb > 0) return (mb * 1024 * 1024).toInt();
    } catch (_) {}
    return defaultMaxUploadBytes;
  }

  /// Existing Hoomi locations (id and name).
  Future<List<({String id, String name})>> locations() async {
    final res = await _guard(
      () => _dio.get<Object?>(LocationsApiPaths.locations),
    );
    final data = res.data;
    final list = data is Map ? data['items'] : data;
    return [
      if (list is List)
        for (final l in list)
          if (l is Map && l['id'] is String && l['name'] is String)
            (id: l['id'] as String, name: l['name'] as String),
    ];
  }

  /// Creates a top-level location for printing spools; returns its id.
  Future<String> createPrintingLocation(String name) =>
      createLocation(name, 'printing');

  /// Creates a top-level location assigned to [module]; returns its id.
  Future<String> createLocation(
    String name,
    String module, {
    CancelToken? cancelToken,
  }) async {
    final res = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        LocationsApiPaths.locations,
        data: {
          'name': name,
          'description': '',
          'parentId': null,
          'itemTypes': <String>[],
          'assignedModules': <String>[module],
        },
        cancelToken: cancelToken,
      ),
    );
    final id = res.data?['id'];
    if (id is! String) throw StateError('location create returned no id');
    return id;
  }

  /// `POST /printing/import/spoolman`.
  Future<ImportSummary> importSpoolman(
    List<Map<String, dynamic>> spools,
    Map<String, String> locationMap, {
    CancelToken? cancelToken,
  }) async {
    final res = await _guard(
      () => _dio.post<Object?>(
        MigrationApiPaths.printingImportSpoolman,
        data: {'spools': spools, 'location_map': locationMap},
        options: Options(
          sendTimeout: const Duration(minutes: 5),
          receiveTimeout: const Duration(minutes: 5),
        ),
        cancelToken: cancelToken,
      ),
    );
    final data = res.data;
    return data is Map
        ? ImportSummary.fromJson(Map<String, dynamic>.from(data))
        : const ImportSummary();
  }

  /// `name|CURRENCY` of every subscription Hoomi already has (lower-cased
  /// name, upper-cased currency), so a re-run does not add them again.
  Future<Set<String>> subscriptionKeys({CancelToken? cancelToken}) async {
    const page = 100;
    final keys = <String>{};
    for (var offset = 0, guard = 0; guard < 100; guard++) {
      final res = await _guard(
        () => _dio.get<Object?>(
          SubscriptionTrackerApiPaths.subscriptions,
          queryParameters: {'limit': page, 'offset': offset},
          cancelToken: cancelToken,
        ),
      );
      final data = res.data;
      final list = data is Map ? data['data'] : null;
      if (list is! List || list.isEmpty) break;
      for (final s in list) {
        if (s is Map) {
          final name = '${s['name']}'.trim().toLowerCase();
          keys.add('$name|${'${s['currency']}'.trim().toUpperCase()}');
        }
      }
      offset += list.length;
      if (list.length < page) break;
    }
    return keys;
  }

  /// `POST /subscriptions/import/commit` for 1..500 rows in the create shape.
  /// Rows the server rejects come back as [ImportSummary.errors].
  Future<ImportSummary> commitSubscriptions(
    List<Map<String, Object?>> rows, {
    CancelToken? cancelToken,
  }) async {
    final res = await _guard(
      () => _dio.post<Object?>(
        SubscriptionTrackerApiPaths.importCommit,
        data: {'rows': rows},
        options: Options(
          sendTimeout: const Duration(minutes: 2),
          receiveTimeout: const Duration(minutes: 2),
        ),
        cancelToken: cancelToken,
      ),
    );
    final data = res.data;
    if (data is! Map) return const ImportSummary();
    final errs = data['errors'];
    return ImportSummary(
      imported: data['created'] is num ? (data['created'] as num).toInt() : 0,
      errors: [
        if (errs is List)
          for (final e in errs)
            if (e is Map)
              '${_rowName(rows, e['row'])}: ${e['message']}'
            else
              '$e',
      ],
    );
  }

  /// Hoomi expense accounts: lower-cased name → id.
  Future<Map<String, String>> expenseAccounts({
    CancelToken? cancelToken,
  }) async {
    final res = await _guard(
      () => _dio.get<Object?>(
        ExpensesApiPaths.accounts,
        cancelToken: cancelToken,
      ),
    );
    final data = res.data;
    final list = data is Map ? data['items'] : data;
    return {
      if (list is List)
        for (final a in list)
          if (a is Map && a['id'] is String && a['name'] is String)
            (a['name'] as String).trim().toLowerCase(): a['id'] as String,
    };
  }

  /// Creates a bank account for imported transactions; returns its id.
  Future<String> createExpenseAccount(
    String name,
    String currency, {
    CancelToken? cancelToken,
  }) async {
    final res = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ExpensesApiPaths.accounts,
        data: {
          'name': name,
          'category': 'checking_account',
          'accountType': 'single_account',
          'currency': currency.toLowerCase(),
        },
        cancelToken: cancelToken,
      ),
    );
    final id = res.data?['id'];
    if (id is! String) throw StateError('account create returned no id');
    return id;
  }

  /// Uploads [csv] to the expenses importer ([format] as in the expenses
  /// import screen) and waits for its job. Dedup and rollback are the
  /// backend's, per `import_hash` and batch.
  Future<ImportSummary> importExpensesCsv(
    Uint8List csv, {
    required String format,
    required String accountId,
    String filename = 'import.csv',
    CancelToken? cancelToken,
  }) async {
    final queued = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ExpensesApiPaths.importEnqueue,
        data: FormData.fromMap({
          'format': format,
          'account_id': accountId,
          'file': MultipartFile.fromBytes(csv, filename: filename),
        }),
        cancelToken: cancelToken,
      ),
    );
    final jobId = queued.data?['job_id'];
    if (jobId is! String) throw StateError('import returned no job id');
    // ponytail: 1 s polling, 10 min cap; the job runs server-side anyway.
    for (var i = 0; i < 600; i++) {
      await Future<void>.delayed(const Duration(seconds: 1));
      final res = await _guard(
        () => _dio.get<Map<String, dynamic>>(
          ExpensesApiPaths.importJob(jobId),
          cancelToken: cancelToken,
        ),
      );
      final job = res.data ?? const <String, dynamic>{};
      int n(String k) => job[k] is num ? (job[k] as num).toInt() : 0;
      switch (job['status']) {
        case 'completed':
          return ImportSummary(
            imported: n('inserted'),
            skipped: n('skipped'),
            errors: [if (n('failed') > 0) '${n('failed')} rows failed'],
          );
        case 'failed':
          throw StateError('${job['error_message'] ?? 'import failed'}');
      }
    }
    throw StateError('import job did not finish');
  }

  /// Lower-cased names of the recipes Hoomi already has.
  Future<Set<String>> recipeNames({CancelToken? cancelToken}) async {
    const page = 100;
    final names = <String>{};
    for (var p = 1; p <= 200; p++) {
      final res = await _guard(
        () => _dio.get<Object?>(
          PantryApiPaths.recipes,
          queryParameters: {'page': p, 'pageSize': page},
          cancelToken: cancelToken,
        ),
      );
      final data = res.data;
      final list = data is Map ? data['items'] : data;
      if (list is! List || list.isEmpty) break;
      for (final r in list) {
        if (r is Map && r['name'] is String) {
          names.add((r['name'] as String).trim().toLowerCase());
        }
      }
      // A plain array means the server ignored paging and sent everything.
      if (data is List || list.length < page) break;
    }
    return names;
  }

  /// `POST /recipes/import` (recipe, ingredients, steps and tags in one
  /// transaction); returns the new recipe id.
  Future<String> importRecipe(
    Map<String, Object?> body, {
    CancelToken? cancelToken,
  }) async {
    final res = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.recipeImport,
        data: body,
        cancelToken: cancelToken,
      ),
    );
    final id = res.data?['id'];
    if (id is! String) throw StateError('recipe import returned no id');
    return id;
  }

  /// Adds a photo to a recipe (multipart field `file`).
  Future<void> uploadRecipePhoto(
    String recipeId,
    Uint8List bytes,
    String name, {
    CancelToken? cancelToken,
  }) => _guard(
    () => _dio.post<Object?>(
      PantryApiPaths.recipePhotos(recipeId),
      data: FormData.fromMap({
        'file': MultipartFile.fromBytes(bytes, filename: name),
      }),
      options: Options(
        sendTimeout: const Duration(minutes: 2),
        receiveTimeout: const Duration(minutes: 2),
      ),
      cancelToken: cancelToken,
    ),
  );

  /// Food items: lower-cased name → id.
  Future<Map<String, String>> foodItemNames({CancelToken? cancelToken}) async {
    const page = 100;
    final out = <String, String>{};
    for (var offset = 0, guard = 0; guard < 500; guard++) {
      final res = await _guard(
        () => _dio.get<Object?>(
          PantryApiPaths.foodItems,
          queryParameters: {'limit': page, 'offset': offset},
          cancelToken: cancelToken,
        ),
      );
      final data = res.data;
      final list = data is Map ? data['items'] : null;
      if (list is! List || list.isEmpty) break;
      for (final f in list) {
        if (f is Map && f['id'] is String && f['name'] is String) {
          out[(f['name'] as String).trim().toLowerCase()] = f['id'] as String;
        }
      }
      offset += list.length;
      if (list.length < page) break;
    }
    return out;
  }

  /// Food categories: lower-cased name → id.
  Future<Map<String, String>> foodCategories({CancelToken? cancelToken}) =>
      _namedIds(PantryApiPaths.foodCategories, cancelToken);

  Future<String> createFoodCategory(String name, {CancelToken? cancelToken}) =>
      _create(PantryApiPaths.foodCategories, {
        'name': name,
        'description': '',
      }, cancelToken);

  /// `POST /food/items` (with its first batch); returns the item id.
  Future<String> createFoodItem(
    Map<String, Object?> body, {
    CancelToken? cancelToken,
  }) => _create(PantryApiPaths.foodItems, body, cancelToken);

  /// `POST /food/items/{id}/batches`.
  Future<void> addFoodBatch(
    String itemId,
    Map<String, Object?> body, {
    CancelToken? cancelToken,
  }) => _guard(
    () => _dio.post<Object?>(
      PantryApiPaths.foodItemBatches(itemId),
      data: body,
      cancelToken: cancelToken,
    ),
  );

  /// Shopping lists: lower-cased name → id.
  Future<Map<String, String>> shoppingLists({CancelToken? cancelToken}) =>
      _namedIds(PantryApiPaths.shoppingLists, cancelToken);

  Future<String> createShoppingList(String name, {CancelToken? cancelToken}) =>
      _create(PantryApiPaths.shoppingLists, {
        'name': name,
        'description': '',
        'defaultCategory': '',
        'isTemplate': false,
        'budget': 0,
      }, cancelToken);

  /// `POST /shopping/lists/{id}/items`.
  Future<void> addShoppingItem(
    String listId,
    Map<String, Object?> body, {
    CancelToken? cancelToken,
  }) => _guard(
    () => _dio.post<Object?>(
      PantryApiPaths.shoppingListItems(listId),
      data: body,
      cancelToken: cancelToken,
    ),
  );

  /// `{name, id}` rows of a list endpoint as lower-cased name → id.
  Future<Map<String, String>> _namedIds(
    String path,
    CancelToken? cancelToken,
  ) async {
    final res = await _guard(
      () => _dio.get<Object?>(path, cancelToken: cancelToken),
    );
    final data = res.data;
    final list = data is Map ? data['items'] : data;
    return {
      if (list is List)
        for (final e in list)
          if (e is Map && e['id'] is String && e['name'] is String)
            (e['name'] as String).trim().toLowerCase(): e['id'] as String,
    };
  }

  Future<String> _create(
    String path,
    Map<String, Object?> body,
    CancelToken? cancelToken,
  ) async {
    final res = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        path,
        data: body,
        cancelToken: cancelToken,
      ),
    );
    final id = res.data?['id'];
    if (id is! String) throw StateError('create returned no id');
    return id;
  }

  /// The server counts rows from 1.
  static String _rowName(List<Map<String, Object?>> rows, Object? row) {
    final i = row is num ? row.toInt() - 1 : -1;
    return i >= 0 && i < rows.length ? '${rows[i]['name']}' : '#$row';
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      final mapped = error.error;
      if (mapped is Exception) throw mapped;
      throw ApiErrorMapper.map(error);
    }
  }
}
