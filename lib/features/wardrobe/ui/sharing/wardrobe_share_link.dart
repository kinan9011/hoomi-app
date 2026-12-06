// Public wardrobe share link helpers. The link opens the web viewer at
// `<server>/wardrobe/share/<token>` (the Hoomi web frontend's public page,
// `frontend/pages/wardrobe/share/[token]`); inside the app the same token
// resolves through `hoomi://wardrobe/shares/<token>` ->
// `/shared/wardrobe/:token`.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/api/server_config_provider.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';

/// `https://host/` + token -> `https://host/wardrobe/share/<token>`.
String wardrobeShareLink(String baseUrl, String token) {
  var base = baseUrl.trim();
  while (base.endsWith('/')) {
    base = base.substring(0, base.length - 1);
  }
  return '$base/wardrobe/share/$token';
}

/// The share link for [token] on the server the app is talking to.
String wardrobeShareLinkFor(WidgetRef ref, String token) =>
    wardrobeShareLink(ref.read(currentBaseUrlProvider), token);

Future<void> copyWardrobeShareLink(BuildContext context, String link) async {
  final message = AppLocalizations.of(context)!.shareLinkCopied;
  await Clipboard.setData(ClipboardData(text: link));
  if (context.mounted) showHToast(context, message);
}

/// Opens the system share sheet for [link]. On platforms without one
/// (Linux desktop) it falls back to copying the link.
Future<void> shareWardrobeShareLink(BuildContext context, String link) async {
  final box = context.findRenderObject() as RenderBox?;
  final origin = box != null && box.hasSize
      ? box.localToGlobal(Offset.zero) & box.size
      : null;
  try {
    await SharePlus.instance.share(
      ShareParams(text: link, sharePositionOrigin: origin),
    );
  } on Object {
    if (context.mounted) await copyWardrobeShareLink(context, link);
  }
}
