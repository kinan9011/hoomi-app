import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:share_plus/share_plus.dart';
import '../models/subscription_tracker_models.dart';

Future<void> exportAndSaveFile(SubscriptionExportResponse response) async {
  final bytes = utf8.encode(response.content);
  final xfile = XFile.fromData(
    Uint8List.fromList(bytes),
    mimeType: response.mimeType,
    name: response.filename,
  );
  await SharePlus.instance.share(ShareParams(files: [xfile]));
}
