import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/widgets/image_viewer/image_actions.dart';
import 'package:hoomi_app/core/widgets/image_viewer/viewer_image.dart';
import 'package:path/path.dart' as p;

void main() {
  late Directory tmp;

  setUp(() async {
    tmp = await Directory.systemTemp.createTemp('hoomi_image_actions_test_');
  });

  tearDown(() async {
    if (tmp.existsSync()) await tmp.delete(recursive: true);
  });

  ImageEditResult makeResult({
    required Uint8List original,
    required Uint8List cropped,
  }) {
    final originalFile = File(p.join(tmp.path, 'orig.jpg'));
    originalFile.writeAsBytesSync(original);
    final croppedFile = File(p.join(tmp.path, 'cropped.jpg'));
    croppedFile.writeAsBytesSync(cropped);
    return ImageEditResult.fromParts(
      croppedFile: croppedFile,
      canonicalFile: originalFile,
      originalBytes: original,
      heroTag: 'h',
      wasPrimary: false,
    );
  }

  test('apply overwrites the canonical file with cropped bytes', () async {
    final result = makeResult(
      original: Uint8List.fromList([0xFF, 0xD8, 0xE0]),
      cropped: Uint8List.fromList([0x01, 0x02, 0x03, 0x04]),
    );
    await result.apply();
    expect(await result.canonicalFile.readAsBytes(), [0x01, 0x02, 0x03, 0x04]);
    await result.dispose();
  });

  test('revert restores the bytes captured before the edit', () async {
    final result = makeResult(
      original: Uint8List.fromList([0xFF, 0xD8, 0xE0]),
      cropped: Uint8List.fromList([0x01, 0x02, 0x03, 0x04]),
    );
    await result.apply();
    expect(await result.canonicalFile.readAsBytes(), [0x01, 0x02, 0x03, 0x04]);
    await result.revert();
    expect(await result.canonicalFile.readAsBytes(), [0xFF, 0xD8, 0xE0]);
    await result.dispose();
  });
}
