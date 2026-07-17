import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/shopping_models.dart';
import 'shopping_repository.dart';

final shoppingListPreviewProvider = FutureProvider.autoDispose
    .family<List<ShoppingItemOut>, String>((ref, listId) async {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final repo = ref.read(shoppingRepositoryProvider);
      try {
        final items = await repo.fetchItems(listId, cancelToken: cancelToken);
        return items.take(5).toList(growable: false);
      } on DioException catch (e) {
        if (e.type == DioExceptionType.cancel) return const [];
        printError(e, null, '[shoppingListPreviewProvider] failed');
        rethrow;
      }
    });
