import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/logging/logs.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../items/data/items_controller.dart';
import '../../shell/widgets/glass_top_bar.dart';
import 'widgets/settings_row_icon.dart';

class ImportsScreen extends ConsumerStatefulWidget {
  const ImportsScreen({super.key});

  @override
  ConsumerState<ImportsScreen> createState() => _ImportsScreenState();
}

class _ImportsScreenState extends ConsumerState<ImportsScreen> {
  bool _busy = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: shellTopBar(context),
        children: [
          BigTitle(title: l10n.importsTitle),
          _SectionCard(
            icon: Icons.download_outlined,
            title: l10n.importsExportTitle,
            description: l10n.importsExportDescription,
            actionLabel: l10n.importsExportAction,
            actionIcon: Icons.download_outlined,
            onPressed: _busy ? null : _onExport,
          ),
          const SizedBox(height: 12),
          _SectionCard(
            icon: Icons.upload_file_outlined,
            title: l10n.importsImportTitle,
            description: l10n.importsImportDescription,
            actionLabel: l10n.importsImportAction,
            actionIcon: Icons.upload_outlined,
            onPressed: _busy ? null : _onImport,
          ),
          if (_busy) ...[const SizedBox(height: 24), const LoadingView()],
          const SizedBox(height: 14),
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 4),
            child: Text(
              l10n.importsHint,
              style: hText(context, 13.5, color: g.inkSoft),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _onExport() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _busy = true);
    File? exportFile;
    try {
      final bytes = await ref
          .read(itemsControllerProvider.notifier)
          .exportItems();
      if (!mounted) return;
      final dir = await getTemporaryDirectory();
      exportFile = File('${dir.path}/hoomi-imports-export.csv');
      await exportFile.writeAsBytes(bytes, flush: true);
      if (!mounted) return;
      await Share.shareXFiles([XFile(exportFile.path)]);
      if (!mounted) return;
      showHToast(context, l10n.importsExportSuccess);
    } catch (e) {
      printLog('[ImportsScreen] _onExport: $e');
      if (!mounted) return;
      showHToast(context, l10n.importsExportError, icon: Icons.error_rounded);
    } finally {
      try {
        await exportFile?.delete();
      } catch (_) {}
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _onImport() async {
    final l10n = AppLocalizations.of(context)!;
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['csv'],
    );
    if (result == null ||
        result.files.isEmpty ||
        result.files.single.path == null) {
      return;
    }
    if (!mounted) return;

    final path = result.files.single.path!;
    setState(() => _busy = true);
    try {
      final count = await ref
          .read(itemsControllerProvider.notifier)
          .importItems(File(path));
      if (!mounted) return;
      ref.read(itemsControllerProvider.notifier).refresh();
      showHToast(context, l10n.importsImportSuccess(count));
    } catch (e) {
      printLog('[ImportsScreen] _onImport: $e');
      if (!mounted) return;
      showHToast(context, l10n.importsImportError, icon: Icons.error_rounded);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }
}

/// Glass card: icon square + title, description, tonal action.
class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.actionLabel,
    required this.actionIcon,
    required this.onPressed,
  });

  final IconData icon;
  final String title;
  final String description;
  final String actionLabel;
  final IconData actionIcon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              ExcludeSemantics(child: SettingsRowIcon(icon)),
              const SizedBox(width: 12),
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    title,
                    style: hText(context, 17, weight: FontWeight.w800),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(description, style: hText(context, 14.5, color: g.inkSoft)),
          const SizedBox(height: 14),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: HButton.tonal(
              icon: actionIcon,
              label: actionLabel,
              onPressed: onPressed,
            ),
          ),
        ],
      ),
    );
  }
}
