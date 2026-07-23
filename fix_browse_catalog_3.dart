import 'dart:io';

void main() {
  final file = File('lib/features/printing/data/printing_repository.dart');
  var content = file.readAsStringSync();
  
  final target = '''
    final items = _parseListOrEnvelope<ExternalFilament>(
      raw,
      ExternalFilament.fromJson,
    );
''';
  
  final replacement = '''
    final items = _parseListOrEnvelope<ExternalFilament>(
      raw,
      (json) {
        final map = Map<String, dynamic>.from(json);
        if (!map.containsKey('id') && map.containsKey('externalId')) {
          map['id'] = map['externalId'];
        }
        if (!map.containsKey('manufacturer') && map.containsKey('manufacturerName')) {
          map['manufacturer'] = map['manufacturerName'];
        }
        return ExternalFilament.fromJson(map);
      },
    );
''';
  
  content = content.replaceFirst(target, replacement);
  file.writeAsStringSync(content);
}
