import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/api/server_config_provider.dart';
import '../../../../core/theme/hoomi_spacing.dart';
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
  final messenger = ScaffoldMessenger.of(context);
  await Clipboard.setData(ClipboardData(text: link));
  messenger.showSnackBar(SnackBar(content: Text(copied)));
}

/// Shows a freshly created link with Copy and Share actions.
Future<void> showLinkSheet(
  BuildContext context, {
  required String title,
  required String body,
  required String link,
  required String copiedMessage,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (sheetContext) {
      final l10n = AppLocalizations.of(sheetContext)!;
      final theme = Theme.of(sheetContext);
      return SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          HoomiSpacing.md,
          0,
          HoomiSpacing.md,
          HoomiSpacing.lg + MediaQuery.viewPaddingOf(sheetContext).bottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: Text(title, style: theme.textTheme.titleMedium),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              body,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Container(
              padding: const EdgeInsets.all(HoomiSpacing.sm),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              ),
              // Links read left-to-right even in Arabic.
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: SelectableText(
                  link,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontFamily: 'monospace',
                  ),
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Wrap(
              spacing: HoomiSpacing.sm,
              runSpacing: HoomiSpacing.sm,
              alignment: WrapAlignment.end,
              children: [
                OutlinedButton.icon(
                  onPressed: () => Share.share(link, subject: title),
                  icon: const Icon(Icons.share_outlined),
                  label: Text(l10n.settingsShareLink),
                ),
                FilledButton.icon(
                  onPressed: () async {
                    await copyLink(sheetContext, link, copiedMessage);
                    if (sheetContext.mounted) Navigator.of(sheetContext).pop();
                  },
                  icon: const Icon(Icons.copy_outlined),
                  label: Text(l10n.copyLinkTooltip),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
}
