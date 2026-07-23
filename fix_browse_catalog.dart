import 'dart:io';

void main() {
  final file = File('lib/features/printing/data/printing_repository.dart');
  var content = file.readAsStringSync();
  
  final target = '''
    final raw = response.data;
    if (raw is Map<String, dynamic>) {
      return ExternalFilamentPage.fromJson(raw);
    }
''';
  
  final replacement = '''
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
  
  content = content.replaceFirst(target, replacement);
  file.writeAsStringSync(content);
}
