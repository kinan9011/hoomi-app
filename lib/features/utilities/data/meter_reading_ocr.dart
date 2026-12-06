import 'package:flutter/foundation.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

/// On-device OCR is only available through ML Kit on Android and iOS.
bool get meterOcrSupported =>
    !kIsWeb &&
    (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS);

/// Runs ML Kit on the photo at [path] and returns the most likely meter
/// reading ("12345.67"), or null when no number was found.
Future<String?> readMeterValue(String path) async {
  final recognizer = TextRecognizer();
  try {
    final text = await recognizer.processImage(InputImage.fromFilePath(path));
    return pickMeterValue([
      for (final block in text.blocks)
        for (final line in block.lines)
          (text: line.text, height: line.boundingBox.height),
    ]);
  } finally {
    await recognizer.close();
  }
}

final _digitGap = RegExp(r'(?<=\d)\s+(?=\d)');
final _number = RegExp(r'\d+(?:[.,]\d+)?');

/// Picks the reading from OCR lines: the counter is the largest print on a
/// meter face, so the tallest line wins; ties go to the number with more
/// digits. Spaced drum digits ("0 1 2 3") are joined first.
// ponytail: height heuristic, add a crop/guide overlay if serial numbers win.
@visibleForTesting
String? pickMeterValue(List<({String text, double height})> lines) {
  String? best;
  var bestHeight = -1.0;
  for (final line in lines) {
    for (final m in _number.allMatches(line.text.replaceAll(_digitGap, ''))) {
      final value = m.group(0)!.replaceAll(',', '.');
      final taller = line.height > bestHeight;
      final sameHeightLonger =
          line.height == bestHeight && value.length > best!.length;
      if (taller || sameHeightLonger) {
        best = value;
        bestHeight = line.height;
      }
    }
  }
  return best;
}
