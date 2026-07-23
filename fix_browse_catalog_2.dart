import 'dart:io';

void main() {
  final file = File('lib/features/printing/data/printing_repository.dart');
  var content = file.readAsStringSync();
  
  final target = '''
    final raw = response.data;
    if (raw is Map<String, dynamic>) {
      // Handle backend returning 'data', 'filaments', or 'results' instead of 'items'
      final map = Map<String, dynamic>.from(raw);
      if (!map.containsKey('items')) {
        map['items'] = map['data'] ?? map['filaments'] ?? map['results'] ?? [];
      }
      return ExternalFilamentPage.fromJson(map);
    }
''';
  
  final replacement = '''
    final raw = response.data;
    if (raw is Map<String, dynamic>) {
      final map = Map<String, dynamic>.from(raw);
      if (!map.containsKey('items')) {
        map['items'] = map['data'] ?? map['filaments'] ?? map['results'] ?? [];
      }
      // Ensure 'id' exists if 'externalId' is used by the backend
      if (map['items'] is List) {
        final items = map['items'] as List;
        for (var i = 0; i < items.length; i++) {
          if (items[i] is Map) {
            final item = Map<String, dynamic>.from(items[i]);
            if (!item.containsKey('id') && item.containsKey('externalId')) {
              item['id'] = item['externalId'];
            }
            if (!item.containsKey('manufacturer') && item.containsKey('manufacturerName')) {
              item['manufacturer'] = item['manufacturerName'];
            }
            items[i] = item;
          }
        }
      }
      return ExternalFilamentPage.fromJson(map);
    }
''';
  
  content = content.replaceFirst(target, replacement);
  file.writeAsStringSync(content);
}
