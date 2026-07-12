import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/logging/logs.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/tools_controller.dart';

class ToolsScreen extends ConsumerWidget {
  const ToolsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(toolsControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Tools')),
      body: ListView(
        children: [
          if (state.sectionError != null)
            AuthErrorBanner(message: state.sectionError!),
          // Section: CSV Import / Export
          const _SectionHeader(title: 'CSV Import / Export'),
          ListTile(
            leading: const Icon(Icons.upload_file_outlined),
            title: const Text('Export as CSV'),
            subtitle: const Text('Download items as a spreadsheet'),
            onTap:
                state.isSubmitting ? null : () => _onExportCsv(context, ref),
          ),
          ListTile(
            leading: const Icon(Icons.download_outlined),
            title: const Text('Import from CSV'),
            subtitle: const Text('Upload a CSV to add items'),
            onTap:
                state.isSubmitting ? null : () => _onImportCsv(context, ref),
          ),
          const Divider(),
          // Section: Backup
          const _SectionHeader(title: 'Backup'),
          ListTile(
            leading: const Icon(Icons.backup_outlined),
            title: const Text('Export Full Backup'),
            subtitle: const Text('Download all data as a backup file'),
            onTap:
                state.isSubmitting
                    ? null
                    : () => _onExportBackup(context, ref),
          ),
          ListTile(
            leading: const Icon(Icons.restore_outlined),
            title: const Text('Import Backup'),
            subtitle: const Text('Restore from a backup file'),
            onTap:
                state.isSubmitting
                    ? null
                    : () => _onImportBackup(context, ref),
          ),
          const Divider(),
          // Section: Utilities
          const _SectionHeader(title: 'Utilities'),
          ListTile(
            leading: const Icon(Icons.tag_outlined),
            title: const Text('Ensure Asset IDs'),
            trailing:
                state.isSubmitting ? const CircularProgressIndicator() : null,
            onTap:
                state.isSubmitting
                    ? null
                    : () => _onEnsureAssetIds(context, ref),
          ),
          ListTile(
            leading: const Icon(Icons.photo_outlined),
            title: const Text('Set Primary Photos'),
            trailing:
                state.isSubmitting ? const CircularProgressIndicator() : null,
            onTap:
                state.isSubmitting
                    ? null
                    : () => _onSetPrimaryPhotos(context, ref),
          ),
          ListTile(
            leading: const Icon(Icons.image_outlined),
            title: const Text('Create Missing Thumbnails'),
            trailing:
                state.isSubmitting ? const CircularProgressIndicator() : null,
            onTap:
                state.isSubmitting
                    ? null
                    : () => _onCreateMissingThumbnails(context, ref),
          ),
          ListTile(
            leading: const Icon(Icons.schedule_outlined),
            title: const Text('Zero Item Time Fields'),
            trailing:
                state.isSubmitting ? const CircularProgressIndicator() : null,
            onTap:
                state.isSubmitting
                    ? null
                    : () => _onZeroItemTimeFields(context, ref),
          ),
          ListTile(
            leading: const Icon(Icons.numbers_outlined),
            title: const Text('Ensure Import References'),
            subtitle: const Text('Backfill missing import source IDs'),
            trailing:
                state.isSubmitting ? const CircularProgressIndicator() : null,
            onTap:
                state.isSubmitting
                    ? null
                    : () => _onEnsureImportRefs(context, ref),
          ),
          const Divider(),
          // Section: Danger Zone
          const _SectionHeader(title: 'Danger Zone'),
          ListTile(
            leading: Icon(
              Icons.delete_forever_outlined,
              color: Theme.of(context).colorScheme.error,
            ),
            title: Text(
              'Wipe Inventory',
              style: TextStyle(
                color: Theme.of(context).colorScheme.error,
              ),
            ),
            subtitle: const Text('Permanently delete all items'),
            onTap:
                state.isSubmitting
                    ? null
                    : () => _onWipeInventory(context, ref),
          ),
          if (state.isSubmitting)
            const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
    );
  }

  Future<void> _onExportCsv(BuildContext context, WidgetRef ref) async {
    final bytes = await ref
        .read(toolsControllerProvider.notifier)
        .exportBackup(['items']);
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
        const SnackBar(content: Text('Export failed.')),
      );
    } finally {
      await tempFile?.delete().catchError((_) => File(''));
    }
  }

  Future<void> _onImportCsv(BuildContext context, WidgetRef ref) async {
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
      builder:
          (_) => const Center(child: CircularProgressIndicator()),
    );

    final ok = await ref
        .read(toolsControllerProvider.notifier)
        .importBackup(File(path), 'merge');
    if (!context.mounted) return;
    Navigator.of(context, rootNavigator: true).pop();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          ok ? 'CSV imported successfully.' : 'Import failed.',
        ),
      ),
    );
  }

  Future<void> _onExportBackup(BuildContext context, WidgetRef ref) async {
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
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Backup export failed.')),
      );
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
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Backup export failed.')),
      );
    } finally {
      await tempFile?.delete().catchError((_) => File(''));
    }
  }

  Future<void> _onImportBackup(BuildContext context, WidgetRef ref) async {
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
          ok ? 'Backup imported successfully.' : 'Import failed.',
        ),
      ),
    );
  }

  Future<void> _onEnsureAssetIds(BuildContext context, WidgetRef ref) async {
    final ok = await ref
        .read(toolsControllerProvider.notifier)
        .runEnsureAssetIds();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(ok ? 'Done.' : 'Operation failed.')),
    );
  }

  Future<void> _onSetPrimaryPhotos(BuildContext context, WidgetRef ref) async {
    final ok = await ref
        .read(toolsControllerProvider.notifier)
        .runSetPrimaryPhotos();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(ok ? 'Done.' : 'Operation failed.')),
    );
  }

  Future<void> _onCreateMissingThumbnails(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final ok = await ref
        .read(toolsControllerProvider.notifier)
        .runCreateMissingThumbnails();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(ok ? 'Done.' : 'Operation failed.')),
    );
  }

  Future<void> _onZeroItemTimeFields(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final ok = await ref
        .read(toolsControllerProvider.notifier)
        .runZeroItemTimeFields();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(ok ? 'Done.' : 'Operation failed.')),
    );
  }

  Future<void> _onEnsureImportRefs(BuildContext context, WidgetRef ref) async {
    final ok = await ref
        .read(toolsControllerProvider.notifier)
        .runEnsureImportRefs();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(ok ? 'Done.' : 'Operation failed.')),
    );
  }

  Future<void> _onWipeInventory(BuildContext context, WidgetRef ref) async {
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
        content: Text(ok ? 'Inventory wiped.' : 'Wipe failed.'),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Private sub-widgets
// ---------------------------------------------------------------------------

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Text(
        title,
        style: theme.textTheme.labelMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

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
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            title: const Text(
              'Select Modules',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            trailing: TextButton(
              onPressed: () => setState(() {
                _selected.length == _allModules.length
                    ? _selected.clear()
                    : _selected.addAll(_allModules);
              }),
              child: Text(
                _selected.length == _allModules.length
                    ? 'Deselect All'
                    : 'Select All',
              ),
            ),
          ),
          ..._allModules.map(
            (m) => CheckboxListTile(
              title: Text(m[0].toUpperCase() + m.substring(1)),
              value: _selected.contains(m),
              onChanged:
                  (v) => setState(
                    () => v! ? _selected.add(m) : _selected.remove(m),
                  ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: FilledButton(
              onPressed:
                  _selected.isEmpty
                      ? null
                      : () => Navigator.pop(context, _selected.toList()),
              child: const Text('Export'),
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

  static const _options = [
    ('merge', 'Merge — add new, keep existing'),
    ('replace', 'Replace — overwrite all data'),
    ('skip', 'Skip duplicates — only add new'),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: RadioGroup<String>(
        groupValue: _strategy,
        onChanged: (v) => setState(() => _strategy = v!),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const ListTile(
              title: Text(
                'Import Strategy',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            for (final entry in _options)
              RadioListTile<String>(
                title: Text(entry.$2),
                value: entry.$1,
              ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: FilledButton(
                onPressed: () => Navigator.pop(context, _strategy),
                child: const Text('Continue'),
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
    return AlertDialog(
      title: const Text('Wipe Inventory'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'This will permanently delete ALL items. Type DELETE to confirm.',
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _ctrl,
            decoration: const InputDecoration(labelText: 'Type DELETE'),
            onChanged: (_) => setState(() {}),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed:
              _ctrl.text == 'DELETE'
                  ? () => Navigator.pop(context, true)
                  : null,
          style: FilledButton.styleFrom(
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
          child: const Text('Wipe'),
        ),
      ],
    );
  }
}
