import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' show Rect;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

/// Hands a generated report file to the user.
///
/// [origin] anchors the share popover on iPad (required there).
typedef ReportFileSharer =
    Future<void> Function(
      Uint8List bytes,
      String fileName, {
      required String mimeType,
      Rect? origin,
    });

/// Overridable in tests, where there is no share sheet.
final reportFileSharerProvider = Provider<ReportFileSharer>(
  (ref) => shareReportFile,
);

Future<void> shareReportFile(
  Uint8List bytes,
  String fileName, {
  required String mimeType,
  Rect? origin,
}) async {
  // Linux has no share sheet: save to Downloads and open the file instead.
  if (Platform.isLinux) {
    final dir = await getDownloadsDirectory() ?? await getTemporaryDirectory();
    final file = File('${dir.path}/$fileName');
    await file.writeAsBytes(bytes, flush: true);
    await launchUrl(Uri.file(file.path));
    return;
  }
  final dir = await getTemporaryDirectory();
  final file = File('${dir.path}/$fileName');
  await file.writeAsBytes(bytes, flush: true);
  await SharePlus.instance.share(
    ShareParams(
      files: [XFile(file.path, mimeType: mimeType)],
      sharePositionOrigin: origin,
    ),
  );
}

/// `hoomi-insurance-report-2026-10-13.pdf` — dated so repeated exports don't
/// overwrite each other in the user's downloads.
String reportFileName(String base, String extension, DateTime now) {
  String two(int v) => v.toString().padLeft(2, '0');
  return 'hoomi-$base-${now.year}-${two(now.month)}-${two(now.day)}.$extension';
}
