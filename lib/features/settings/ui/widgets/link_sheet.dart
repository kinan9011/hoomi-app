import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/api/server_config_provider.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';

/// `<server>/<path>` on the server the app talks to. The Hoomi web app is
/// served from the same origin, so invite and share links open there.
String serverLink(WidgetRef ref, String path) {
  var base = ref.read(currentBaseUrlProvider).trim();
  while (base.endsWith('/')) {
    base = base.substring(0, base.length - 1);
  }
  return '$base/$path';
}

Future<void> copyLink(BuildContext context, String link, String copied) async {
  await Clipboard.setData(ClipboardData(text: link));
  if (!context.mounted) return;
  showHToast(context, copied);
}

/// Shows a freshly created link in a glass sheet with Share and Copy
/// actions.
Future<void> showLinkSheet(
  BuildContext context, {
  required String title,
  required String body,
  required String link,
  required String copiedMessage,
}) {
  return showGlassSheet<void>(
    context,
    title: title,
    builder: (sheetContext) {
      final l10n = AppLocalizations.of(sheetContext)!;
      final g = sheetContext.glass;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(body, style: hText(sheetContext, 15, color: g.inkSoft)),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: g.field,
              borderRadius: BorderRadius.circular(g.radius),
              border: Border.all(color: g.hair),
            ),
            // Links read left-to-right even in Arabic.
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: SelectableText(
                link,
                style: hText(
                  sheetContext,
                  14.5,
                ).copyWith(fontFamily: 'monospace'),
              ),
            ),
          ),
          const SizedBox(height: 18),
          HButton(
            full: true,
            icon: Icons.copy_rounded,
            label: l10n.copyLinkTooltip,
            onPressed: () async {
              await copyLink(sheetContext, link, copiedMessage);
              if (sheetContext.mounted) Navigator.of(sheetContext).pop();
            },
          ),
          const SizedBox(height: 8),
          HButton.glass(
            full: true,
            icon: Icons.share_outlined,
            label: l10n.settingsShareLink,
            onPressed: () => SharePlus.instance.share(
              ShareParams(text: link, subject: title),
            ),
          ),
        ],
      );
    },
  );
}
