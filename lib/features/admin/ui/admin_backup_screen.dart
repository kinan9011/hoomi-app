import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/backup_controller.dart';
import '../models/admin_models.dart';
import 'widgets/schedule_dialog.dart';

class AdminBackupScreen extends ConsumerStatefulWidget {
  const AdminBackupScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  ConsumerState<AdminBackupScreen> createState() => _AdminBackupScreenState();
}

class _AdminBackupScreenState extends ConsumerState<AdminBackupScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // ---------------------------------------------------------------------------
  // Export
  // ---------------------------------------------------------------------------

  Future<void> _showExportDialog(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.adminBackupExport),
        content: Text(l10n.adminBackupExportConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.adminBackupExport),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await ref.read(backupControllerProvider.notifier).startExport(['all']);
    }
  }

  // ---------------------------------------------------------------------------
  // Import
  // ---------------------------------------------------------------------------

  Future<void> _showImportDialog(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    String? selectedFilePath;
    String? selectedFileName;
    String strategy = 'merge';

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) {
          Future<void> pickFile() async {
            final result = await FilePicker.platform.pickFiles(
              type: FileType.any,
              allowMultiple: false,
            );
            if (result != null && result.files.single.path != null) {
              setDialogState(() {
                selectedFilePath = result.files.single.path;
                selectedFileName = result.files.single.name;
              });
            }
          }

          return AlertDialog(
            title: Text(l10n.adminBackupImportTitle),
            content: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.sizeOf(ctx).width - 48 < 480
                    ? MediaQuery.sizeOf(ctx).width - 48
                    : 480,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(l10n.adminBackupImportBody),
                    const SizedBox(height: HoomiSpacing.md),
                    OutlinedButton.icon(
                      icon: const Icon(Icons.attach_file),
                      label: Text(
                        selectedFileName ?? l10n.adminBackupSelectFile,
                      ),
                      onPressed: pickFile,
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    DropdownButtonFormField<String>(
                      initialValue: 'merge',
                      decoration: InputDecoration(
                        labelText: l10n.adminBackupStrategy,
                      ),
                      items: [
                        DropdownMenuItem(
                          value: 'merge',
                          child: Text(l10n.adminBackupStrategyMerge),
                        ),
                        DropdownMenuItem(
                          value: 'replace',
                          child: Text(l10n.adminBackupStrategyReplace),
                        ),
                      ],
                      onChanged: (v) =>
                          setDialogState(() => strategy = v ?? 'merge'),
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text(l10n.cancel),
              ),
              FilledButton(
                onPressed: selectedFilePath == null
                    ? null
                    : () async {
                        Navigator.pop(ctx);
                        await ref
                            .read(backupControllerProvider.notifier)
                            .importBackup(selectedFilePath!, strategy);
                      },
                child: Text(l10n.adminBackupStartImport),
              ),
            ],
          );
        },
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Delete backup
  // ---------------------------------------------------------------------------

  Future<void> _confirmDeleteBackup(BuildContext context, String id) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.adminBackupDeleteTitle),
        content: Text(l10n.adminBackupDeleteBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).extension<HoomiColors>()?.danger,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.adminDelete),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await ref.read(backupControllerProvider.notifier).deleteBackup(id);
    }
  }

  // ---------------------------------------------------------------------------
  // Build
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(backupControllerProvider);

    return Scaffold(
      // appBar: widget.showAppBar ? _buildAppBar(context) : null,
      floatingActionButton: _tabController.index == 1
          ? FloatingActionButton.extended(
              onPressed: () => showDialog<void>(
                context: context,
                builder: (_) => const ScheduleDialog(),
              ),
              icon: const Icon(Icons.add),
              label: Text(l10n.adminBackupAddSchedule),
            )
          : null,
      body: SafeArea(
        child: Column(
          children: [
            if (state.sectionError != null)
              AuthErrorBanner(message: state.sectionError!),
            TabBar(
              controller: _tabController,
              tabs: [
                Tab(text: l10n.adminBackupFilesTab),
                Tab(text: l10n.adminBackupSchedulesTab),
              ],
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildFilesTab(context, state),
                  _buildSchedulesTab(context, state),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Files tab
  // ---------------------------------------------------------------------------

  Widget _buildFilesTab(BuildContext context, BackupState state) {
    final l10n = AppLocalizations.of(context)!;

    return Stack(
      children: [
        Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: HoomiSpacing.md,
                vertical: HoomiSpacing.sm,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  FilledButton.icon(
                    icon: const Icon(Icons.upload_outlined),
                    label: Text(l10n.adminBackupExport),
                    onPressed: state.isExporting
                        ? null
                        : () => _showExportDialog(context),
                  ),
                  OutlinedButton.icon(
                    icon: const Icon(Icons.download_outlined),
                    label: Text(l10n.adminBackupImport),
                    onPressed: state.isImporting
                        ? null
                        : () => _showImportDialog(context),
                  ),
                ],
              ),
            ),
            Expanded(
              child: state.backups.when(
                loading: () => const LoadingView(),
                error: (e, _) => ErrorView(message: e.toString()),
                data: (backups) => backups.isEmpty
                    ? EmptyStateView(
                        icon: Icons.backup_outlined,
                        title: l10n.adminBackupEmptyHeading,
                        subtitle: l10n.adminBackupEmptyBody,
                      )
                    : ListView.builder(
                        physics: const AlwaysScrollableScrollPhysics(),
                        itemCount: backups.length,
                        itemBuilder: (_, i) =>
                            _buildBackupTile(context, backups[i], state),
                      ),
              ),
            ),
          ],
        ),
        if (state.isExporting)
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _ExportProgressBanner(
              progress: state.jobProgress,
              label: l10n.adminBackupExporting,
            ),
          ),
      ],
    );
  }

  Widget _buildBackupTile(
    BuildContext context,
    BackupFile file,
    BackupState state,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    final hoomiColors = Theme.of(context).extension<HoomiColors>();
    final l10n = AppLocalizations.of(context)!;

    return ListTile(
      leading: Icon(
        Icons.folder_zip_outlined,
        color: colorScheme.onSurfaceVariant,
      ),
      title: Text(file.filename, style: Theme.of(context).textTheme.bodyLarge),
      subtitle: Text(
        '${_formatBytes(file.size)}  •  ${_formatDate(file.createdAt)}',
        style: Theme.of(
          context,
        ).textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.share_outlined),
            tooltip: l10n.adminBackupDownload,
            onPressed: () => Share.shareUri(Uri.parse(file.downloadUrl)),
          ),
          if (state.deletingId == file.id)
            const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          else
            IconButton(
              icon: Icon(Icons.delete_outline, color: hoomiColors?.danger),
              tooltip: l10n.adminDelete,
              onPressed: () => _confirmDeleteBackup(context, file.id),
            ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Schedules tab
  // ---------------------------------------------------------------------------

  Widget _buildSchedulesTab(BuildContext context, BackupState state) {
    final l10n = AppLocalizations.of(context)!;

    return RefreshIndicator(
      onRefresh: () =>
          ref.read(backupControllerProvider.notifier).loadSchedules(),
      child: state.schedules.when(
        loading: () => const LoadingView(),
        error: (e, _) => ErrorView(message: e.toString()),
        data: (schedules) => schedules.isEmpty
            ? EmptyStateView(
                icon: Icons.schedule_outlined,
                title: l10n.adminBackupAddSchedule,
                subtitle: l10n.adminBackupSchedulesTab,
              )
            : ListView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                itemCount: schedules.length,
                itemBuilder: (_, i) =>
                    _buildScheduleTile(context, schedules[i]),
              ),
      ),
    );
  }

  Widget _buildScheduleTile(BuildContext context, BackupSchedule s) {
    final l10n = AppLocalizations.of(context)!;
    final hoomiColors = Theme.of(context).extension<HoomiColors>();

    return ListTile(
      leading: const Icon(Icons.schedule_outlined),
      title: Text(s.label),
      subtitle: Text(
        s.nextRun != null ? _formatDate(s.nextRun!) : 'No next run',
      ),
      trailing: PopupMenuButton<String>(
        onSelected: (value) async {
          if (value == 'edit') {
            await showDialog<void>(
              context: context,
              builder: (_) => ScheduleDialog(existing: s),
            );
          } else if (value == 'delete') {
            await _confirmDeleteSchedule(context, s.id);
          }
        },
        itemBuilder: (_) => [
          PopupMenuItem(
            value: 'edit',
            child: Text(l10n.adminBackupEditSchedule),
          ),
          PopupMenuItem(
            value: 'delete',
            child: Text(
              l10n.adminDelete,
              style: TextStyle(color: hoomiColors?.danger),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmDeleteSchedule(BuildContext context, String id) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.adminBackupDeleteScheduleTitle),
        content: Text(l10n.adminBackupDeleteScheduleBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).extension<HoomiColors>()?.danger,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.adminDelete),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await ref.read(backupControllerProvider.notifier).deleteSchedule(id);
    }
  }

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------

  String _formatBytes(int bytes) {
    return '${(bytes / 1024 / 1024).toStringAsFixed(1)} MB';
  }

  String _formatDate(DateTime dt) {
    return dt.toString().substring(0, 16);
  }
}

// ---------------------------------------------------------------------------
// Private widget: _ExportProgressBanner
// ---------------------------------------------------------------------------

class _ExportProgressBanner extends StatelessWidget {
  const _ExportProgressBanner({required this.progress, required this.label});

  final double progress;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      color: colorScheme.surfaceContainerHighest,
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.sm,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  progress > 0 ? '${(progress * 100).toInt()}%' : label,
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: HoomiSpacing.xs),
                LinearProgressIndicator(value: progress > 0 ? progress : null),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
