import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../items/data/items_repository.dart';
import '../../items/models/item_models.dart';
import '../models/scan_result.dart';

final scannerControllerProvider = Provider<ScannerController>((ref) {
  return ScannerController(ref.read(itemsRepositoryProvider));
});

class ScannerController {
  const ScannerController(this._repository);

  final ItemsRepository _repository;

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
        final item = await _repository.fetchItem(itemId);
        return ScanResult.hoomiMatch(item.id);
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
