import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/logging/logs.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/settings_card.dart';
import '../../../core/widgets/settings_tile.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/tools_controller.dart';

class ToolsScreen extends ConsumerWidget {
  const ToolsScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(toolsControllerProvider);
    final l10n = AppLocalizations.of(context)!;

    Widget sectionHeader(String label) => Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        0,
        HoomiSpacing.lg,
        0,
        HoomiSpacing.sm,
      ),
      child: SectionHeader(label: label),
    );

    return ResponsiveScaffold(
      // appBar: showAppBar ? _buildAppBar(context) : null,
      // When optional app bar support is enabled, keep this page title and
      // its actions single-source.
      appBar: AppBar(title: Text(l10n.toolsTile)),
      body: ListView(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        children: [
          if (state.sectionError != null)
            AuthErrorBanner(message: l10n.toolsOperationFailed),

          // Section: CSV Import / Export
          sectionHeader(l10n.toolsSectionCsv),
          SettingsCard(
            children: [
              SettingsTile(
                icon: Icons.upload_file_outlined,
                title: l10n.toolsCsvExport,
                subtitle: l10n.toolsCsvExportDescription,
                onTap: state.isSubmitting
                    ? null
                    : () => _onExportCsv(context, ref),
              ),
              SettingsTile(
                icon: Icons.download_outlined,
                title: l10n.toolsCsvImport,
                subtitle: l10n.toolsCsvImportDescription,
                onTap: state.isSubmitting
                    ? null
                    : () => _onImportCsv(context, ref),
              ),
            ],
          ),

          // Section: Backup
          sectionHeader(l10n.toolsSectionBackup),
          SettingsCard(
            children: [
              SettingsTile(
                icon: Icons.backup_outlined,
                title: l10n.toolsBackupExport,
                subtitle: l10n.toolsBackupExportDescription,
                onTap: state.isSubmitting
                    ? null
                    : () => _onExportBackup(context, ref),
              ),
              SettingsTile(
                icon: Icons.restore_outlined,
                title: l10n.toolsBackupImport,
                subtitle: l10n.toolsBackupImportDescription,
                onTap: state.isSubmitting
                    ? null
                    : () => _onImportBackup(context, ref),
              ),
            ],
          ),

          // Section: Utilities
          sectionHeader(l10n.toolsSectionUtilities),
          SettingsCard(
            children: [
              SettingsTile(
                icon: Icons.tag_outlined,
                title: l10n.toolsUtilityEnsureAssetIds,
                trailing: state.isSubmitting
                    ? const CircularProgressIndicator()
                    : null,
                onTap: state.isSubmitting
                    ? null
                    : () => _onEnsureAssetIds(context, ref),
              ),
              SettingsTile(
                icon: Icons.photo_outlined,
                title: l10n.toolsUtilitySetPrimaryPhotos,
                trailing: state.isSubmitting
                    ? const CircularProgressIndicator()
                    : null,
                onTap: state.isSubmitting
                    ? null
                    : () => _onSetPrimaryPhotos(context, ref),
              ),
              SettingsTile(
                icon: Icons.image_outlined,
                title: l10n.toolsUtilityCreateThumbnails,
                trailing: state.isSubmitting
                    ? const CircularProgressIndicator()
                    : null,
                onTap: state.isSubmitting
                    ? null
                    : () => _onCreateMissingThumbnails(context, ref),
              ),
              SettingsTile(
                icon: Icons.schedule_outlined,
                title: l10n.toolsUtilityZeroDatetimes,
                trailing: state.isSubmitting
                    ? const CircularProgressIndicator()
                    : null,
                onTap: state.isSubmitting
                    ? null
                    : () => _onZeroItemTimeFields(context, ref),
              ),
              SettingsTile(
                icon: Icons.numbers_outlined,
                title: l10n.toolsUtilityEnsureImportReferences,
                subtitle: l10n.toolsUtilityEnsureImportReferencesDescription,
                trailing: state.isSubmitting
                    ? const CircularProgressIndicator()
                    : null,
                onTap: state.isSubmitting
                    ? null
                    : () => _onEnsureImportRefs(context, ref),
              ),
            ],
          ),

          // Section: Danger Zone
          sectionHeader(l10n.toolsSectionDangerZone),
          SettingsCard(
            children: [
              SettingsTile(
                icon: Icons.delete_forever_outlined,
                title: l10n.toolsWipeTitle,
                subtitle: l10n.toolsWipeBody,
                isDestructive: true,
                onTap: state.isSubmitting
                    ? null
                    : () => _onWipeInventory(context, ref),
              ),
            ],
          ),

          if (state.isSubmitting)
            const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            ),
          const SizedBox(height: HoomiSpacing.xl),
        ],
      ),
    );
  }

  Future<void> _onExportCsv(BuildContext context, WidgetRef ref) async {
    final bytes = await ref.read(toolsControllerProvider.notifier).exportBackup(
      ['items'],
    );
    if (bytes == null) return;
    if (!context.mounted) return;
    File? tempFile;
    try {
      final dir = await getTemporaryDirectory();
      if (!context.mounted) return;
      tempFile = File('${dir.path}/hoomi-export.csv');
      await tempFile.writeAsBytes(bytes);
      if (!context.mounted) return;
      await Share.shareXFiles([XFile(tempFile.path)]);
    } catch (e) {
      printLog('[ToolsScreen] _onExportCsv: $e');
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.exportFailed)),
      );
    } finally {
      await tempFile?.delete().catchError((_) => File(''));
    }
  }

  Future<void> _onImportCsv(BuildContext context, WidgetRef ref) async {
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
    if (!context.mounted) return;

    final path = result.files.single.path!;
    if (!context.mounted) return;
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    final ok = await ref
        .read(toolsControllerProvider.notifier)
        .importBackup(File(path), 'merge');
    if (!context.mounted) return;
    Navigator.of(context, rootNavigator: true).pop();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(ok ? l10n.toolsCsvImportSuccess : l10n.toolsImportFailed),
      ),
    );
  }

  Future<void> _onExportBackup(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final modules = await showModalBottomSheet<List<String>>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const _BackupModuleSheet(),
    );
    if (modules == null) return;
    if (!context.mounted) return;

    final bytes = await ref
        .read(toolsControllerProvider.notifier)
        .exportBackup(modules);
    if (!context.mounted) return;
    if (bytes == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.toolsBackupExportFailed)));
      return;
    }

    File? tempFile;
    try {
      final dir = await getTemporaryDirectory();
      if (!context.mounted) return;
      tempFile = File('${dir.path}/hoomi-backup.zip');
      await tempFile.writeAsBytes(bytes);
      if (!context.mounted) return;
      await Share.shareXFiles([XFile(tempFile.path)]);
    } catch (e) {
      printLog('[ToolsScreen] _onExportBackup: $e');
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.toolsBackupExportFailed)));
    } finally {
      await tempFile?.delete().catchError((_) => File(''));
    }
  }

  Future<void> _onImportBackup(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['zip'],
    );
    if (result == null ||
        result.files.isEmpty ||
        result.files.single.path == null) {
      return;
    }
    if (!context.mounted) return;

    final path = result.files.single.path!;
    final strategy = await showModalBottomSheet<String>(
      context: context,
      builder: (_) => const _ImportStrategySheet(),
    );
    if (strategy == null) return;
    if (!context.mounted) return;

    final ok = await ref
        .read(toolsControllerProvider.notifier)
        .importBackup(File(path), strategy);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          ok ? l10n.toolsBackupImportSuccess : l10n.toolsImportFailed,
        ),
      ),
    );
  }

  Future<void> _onEnsureAssetIds(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await ref
        .read(toolsControllerProvider.notifier)
        .runEnsureAssetIds();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(ok ? l10n.toolsOperationDone : l10n.toolsOperationFailed),
      ),
    );
  }

  Future<void> _onSetPrimaryPhotos(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await ref
        .read(toolsControllerProvider.notifier)
        .runSetPrimaryPhotos();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(ok ? l10n.toolsOperationDone : l10n.toolsOperationFailed),
      ),
    );
  }

  Future<void> _onCreateMissingThumbnails(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await ref
        .read(toolsControllerProvider.notifier)
        .runCreateMissingThumbnails();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(ok ? l10n.toolsOperationDone : l10n.toolsOperationFailed),
      ),
    );
  }

  Future<void> _onZeroItemTimeFields(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await ref
        .read(toolsControllerProvider.notifier)
        .runZeroItemTimeFields();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(ok ? l10n.toolsOperationDone : l10n.toolsOperationFailed),
      ),
    );
  }

  Future<void> _onEnsureImportRefs(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await ref
        .read(toolsControllerProvider.notifier)
        .runEnsureImportRefs();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(ok ? l10n.toolsOperationDone : l10n.toolsOperationFailed),
      ),
    );
  }

  Future<void> _onWipeInventory(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => const _WipeConfirmDialog(),
    );
    if (confirm != true) return;
    if (!context.mounted) return;

    final ok = await ref
        .read(toolsControllerProvider.notifier)
        .wipeInventory('DELETE');
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(ok ? l10n.toolsWipeInventory : l10n.toolsWipeFailed),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Private sub-widgets
// ---------------------------------------------------------------------------

class _BackupModuleSheet extends StatefulWidget {
  const _BackupModuleSheet();

  @override
  State<_BackupModuleSheet> createState() => _BackupModuleSheetState();
}

class _BackupModuleSheetState extends State<_BackupModuleSheet> {
  static const _allModules = [
    'items',
    'locations',
    'maintenance',
    'templates',
    'custom_fields',
  ];

  late final Set<String> _selected = {..._allModules};

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            title: Text(
              l10n.toolsSelectModules,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            trailing: TextButton(
              onPressed: () => setState(() {
                _selected.length == _allModules.length
                    ? _selected.clear()
                    : _selected.addAll(_allModules);
              }),
              child: Text(
                _selected.length == _allModules.length
                    ? l10n.toolsDeselectAll
                    : l10n.toolsSelectAll,
              ),
            ),
          ),
          ..._allModules.map(
            (m) => CheckboxListTile(
              title: Text(m[0].toUpperCase() + m.substring(1)),
              value: _selected.contains(m),
              onChanged: (v) =>
                  setState(() => v! ? _selected.add(m) : _selected.remove(m)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: FilledButton(
              onPressed: _selected.isEmpty
                  ? null
                  : () => Navigator.pop(context, _selected.toList()),
              child: Text(l10n.toolsExport),
            ),
          ),
        ],
      ),
    );
  }
}

class _ImportStrategySheet extends StatefulWidget {
  const _ImportStrategySheet();

  @override
  State<_ImportStrategySheet> createState() => _ImportStrategySheetState();
}

class _ImportStrategySheetState extends State<_ImportStrategySheet> {
  String _strategy = 'merge';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final options = [
      ('merge', l10n.toolsImportStrategyMerge),
      ('replace', l10n.toolsImportStrategyReplace),
      ('skip', l10n.toolsImportStrategySkip),
    ];

    return SafeArea(
      child: RadioGroup<String>(
        groupValue: _strategy,
        onChanged: (v) => setState(() => _strategy = v!),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text(
                l10n.toolsImportStrategy,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            for (final entry in options)
              RadioListTile<String>(title: Text(entry.$2), value: entry.$1),
            Padding(
              padding: const EdgeInsets.all(16),
              child: FilledButton(
                onPressed: () => Navigator.pop(context, _strategy),
                child: Text(l10n.toolsContinue),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WipeConfirmDialog extends StatefulWidget {
  const _WipeConfirmDialog();

  @override
  State<_WipeConfirmDialog> createState() => _WipeConfirmDialogState();
}

class _WipeConfirmDialogState extends State<_WipeConfirmDialog> {
  final _ctrl = TextEditingController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(l10n.toolsWipeTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(l10n.toolsWipeBody),
          const SizedBox(height: 12),
          TextField(
            controller: _ctrl,
            decoration: InputDecoration(labelText: l10n.toolsWipeConfirmLabel),
            onChanged: (_) => setState(() {}),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: _ctrl.text == 'DELETE'
              ? () => Navigator.pop(context, true)
              : null,
          style: FilledButton.styleFrom(
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
          child: Text(l10n.toolsWipeConfirm),
        ),
      ],
    );
  }
}
