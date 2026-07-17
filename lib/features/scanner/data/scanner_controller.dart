import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../items/data/items_repository.dart';
import '../../items/models/item_models.dart';
import '../models/scan_result.dart';

final scannerControllerProvider = Provider<ScannerController>((ref) {
  final cancelToken = CancelToken();
  ref.onDispose(cancelToken.cancel);
  return ScannerController(ref.read(itemsRepositoryProvider), cancelToken);
});

class ScannerController {
  const ScannerController(this._repository, this._cancelToken);

  final ItemsRepository _repository;
  final CancelToken _cancelToken;

  Future<ScanResult> processRawValue(String rawValue) async {
    final trimmed = rawValue.trim();
    if (trimmed.isEmpty) {
      return const ScanResult.unknown();
    }

    final uri = Uri.tryParse(trimmed);
    if (uri != null &&
        uri.scheme == 'hoomi' &&
        uri.host == 'item' &&
        uri.pathSegments.isNotEmpty) {
      final itemId = uri.pathSegments.first;
      try {
        final item = await _repository.fetchItem(
          itemId,
          cancelToken: _cancelToken,
        );
        return ScanResult.hoomiMatch(item.id);
      } on DioException catch (e) {
        if (e.type == DioExceptionType.cancel) rethrow;
        printLog('[ScannerController] fetchItem failed: $e');
        return ScanResult.notFound(trimmed);
      } catch (e) {
        printLog('[ScannerController] fetchItem failed: $e');
        return ScanResult.notFound(trimmed);
      }
    }

    if (!_looksLikeBarcode(trimmed)) {
      return const ScanResult.unknown();
    }

    final page = await _repository.fetchItems(
      ItemsQuery(search: trimmed, pageSize: 100),
      cancelToken: _cancelToken,
    );
    for (final item in page.items) {
      if (item.barcode == trimmed) {
        return ScanResult.barcodeMatch(item.id, trimmed);
      }
    }

    return ScanResult.notFound(trimmed);
  }

  bool _looksLikeBarcode(String value) {
    final normalized = value.replaceAll(RegExp(r'[\s-]'), '');
    return RegExp(r'^[A-Za-z0-9]{8,}$').hasMatch(normalized);
  }
}
