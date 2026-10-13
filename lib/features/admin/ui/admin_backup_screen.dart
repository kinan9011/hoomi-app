import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/backup_controller.dart';
import '../models/admin_models.dart';
import 'widgets/admin_form_helpers.dart';
import 'widgets/admin_section_body.dart';
import 'widgets/schedule_dialog.dart';

/// Localized text for a failed backup action.
String backupErrorText(AppLocalizations l10n, Object? error) {
  if (error is ConflictException) return l10n.adminBackupJobRunning;
  if (error is ForbiddenException) return l10n.adminBackupOwnerOnly;
  if (error is InvalidBackupArchiveException) {
    return l10n.adminBackupInvalidArchive;
  }
  return adminErrorText(l10n, error, l10n.adminBackupActionError);
}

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
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this)
      ..addListener(_onTabChanged);
    ref.listenManual(backupControllerProvider.select((s) => s.finishedJob), (
      _,
      job,
    ) {
      if (job != null) _reportFinishedJob(job);
    });
  }

  @override
  void dispose() {
    _tabController
      ..removeListener(_onTabChanged)
      ..dispose();
    super.dispose();
  }

  void _onTabChanged() {
    if (mounted && !_tabController.indexIsChanging) setState(() {});
  }

  BackupController get _notifier => ref.read(backupControllerProvider.notifier);

  void _reportFinishedJob(BackupJob job) {
    final l10n = AppLocalizations.of(context)!;
    final isImport = job.type == 'import';
    final message = switch (job.status) {
      'completed' =>
        isImport ? l10n.adminBackupImportDone : l10n.adminBackupExportDone,
      'completed_with_warnings' => l10n.adminBackupJobWarnings,
      'unknown' => l10n.adminBackupJobUnknown,
      _ => l10n.adminBackupJobFailed,
    };
    showAdminSnack(context, message);
    _notifier.acknowledgeFinishedJob();
  }

  // ---------------------------------------------------------------------------
  // Export / import
  // ---------------------------------------------------------------------------

  Future<void> _export() async {
    final l10n = AppLocalizations.of(context)!;
    var includeAttachments = true;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          icon: const Icon(Icons.backup_outlined),
          title: Text(l10n.adminBackupExport),
          scrollable: true,
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l10n.adminBackupExportConfirmBody),
              const SizedBox(height: 8),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                value: includeAttachments,
                title: Text(l10n.adminBackupIncludeAttachments),
                onChanged: (v) =>
                    setDialogState(() => includeAttachments = v ?? true),
              ),
            ],
          ),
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
      ),
    );
    if (confirmed != true || !mounted) return;
    await _notifier.startExport(includeAttachments: includeAttachments);
  }

  Future<void> _import() async {
    final l10n = AppLocalizations.of(context)!;
    final request = await showDialog<_ImportRequest>(
      context: context,
      builder: (_) => const _ImportDialog(),
    );
    if (request == null || !mounted) return;
    if (request.strategy == BackupStrategy.cleanRestore) {
      final confirmed = await confirmAdminDanger(
        context,
        title: l10n.adminBackupRestoreConfirmTitle,
        body: l10n.adminBackupRestoreConfirmBody(request.filename),
        action: l10n.adminBackupRestoreConfirmAction,
      );
      if (!confirmed || !mounted) return;
    }
    await _notifier.importBackup(
      filePath: request.path,
      bytes: request.bytes,
      filename: request.filename,
      strategy: request.strategy,
    );
  }

  Future<void> _download(BackupFile file) async {
    final box = context.findRenderObject() as RenderBox?;
    final xfile = await _notifier.download(file);
    if (xfile == null || !mounted) return;
    await Share.shareXFiles(
      [xfile],
      sharePositionOrigin: box == null
          ? null
          : box.localToGlobal(Offset.zero) & box.size,
    );
  }

  Future<void> _deleteBackup(BackupFile file) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await confirmAdminDanger(
      context,
      title: l10n.adminBackupDeleteTitle,
      body: l10n.adminBackupDeleteBody,
      action: l10n.adminDelete,
      icon: Icons.delete_outline,
    );
    if (!confirmed || !mounted) return;
    final ok = await _notifier.deleteBackup(file.id);
    if (ok && mounted) showAdminSnack(context, l10n.adminBackupDeleted);
  }

  // ---------------------------------------------------------------------------
  // Schedules
  // ---------------------------------------------------------------------------

  Future<void> _editSchedule([BackupSchedule? existing]) async {
    final l10n = AppLocalizations.of(context)!;
    final saved = await showScheduleDialog(context, existing: existing);
    if (saved == true && mounted) {
      showAdminSnack(context, l10n.adminBackupScheduleSaved);
    }
  }

  Future<void> _deleteSchedule(BackupSchedule s) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await confirmAdminDanger(
      context,
      title: l10n.adminBackupDeleteScheduleTitle,
      body: l10n.adminBackupDeleteScheduleBody,
      action: l10n.adminDelete,
      icon: Icons.delete_outline,
    );
    if (!confirmed || !mounted) return;
    final ok = await _notifier.deleteSchedule(s.id);
    if (ok && mounted) showAdminSnack(context, l10n.adminBackupScheduleDeleted);
  }

  // ---------------------------------------------------------------------------
  // Build
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(backupControllerProvider);
    final isFiles = _tabController.index == 0;

    return Scaffold(
      // appBar: widget.showAppBar ? _buildAppBar(context) : null,
      body: AdminSectionBody(
        title: l10n.adminBackupTitle,
        subtitle: l10n.adminBackupSubtitle,
        maxWidth: 720,
        errorMessage: state.sectionError == null
            ? null
            : backupErrorText(l10n, state.sectionError),
        retryLabel: l10n.retry,
        onRetry: () {
          _notifier.clearError();
          _notifier.load();
        },
        onRefresh: isFiles ? _notifier.loadBackups : _notifier.loadSchedules,
        slivers: [
          SliverToBoxAdapter(
            child: TabBar(
              controller: _tabController,
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              tabs: [
                Tab(text: l10n.adminBackupFilesTab),
                Tab(text: l10n.adminBackupSchedulesTab),
              ],
            ),
          ),
          const SliverToBoxAdapter(
            child: SizedBox(height: HoomiOneUi.sectionSpacing),
          ),
          if (isFiles)
            ..._buildFilesTab(context, state)
          else
            ..._buildSchedulesTab(context, state),
        ],
      ),
    );
  }

  List<Widget> _buildFilesTab(BuildContext context, BackupState state) {
    final l10n = AppLocalizations.of(context)!;
    final busy = state.isJobRunning;

    return [
      SliverToBoxAdapter(
        child: HoomiOneUiFocusBlock(
          padding: const EdgeInsets.all(HoomiOneUi.internalPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.adminBackupActionsHint,
                style: HoomiOneUi.subList(context)?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  FilledButton.icon(
                    icon: const Icon(Icons.backup_outlined),
                    label: Text(l10n.adminBackupExport),
                    onPressed: busy ? null : _export,
                  ),
                  OutlinedButton.icon(
                    icon: const Icon(Icons.settings_backup_restore),
                    label: Text(l10n.adminBackupImport),
                    onPressed: busy ? null : _import,
                  ),
                ],
              ),
              if (busy) ...[
                const SizedBox(height: HoomiOneUi.internalPadding),
                _JobProgress(
                  state: state,
                  onCancel: state.activeJob == null
                      ? null
                      : _notifier.cancelActiveJob,
                ),
              ],
            ],
          ),
        ),
      ),
      const SliverToBoxAdapter(
        child: SizedBox(height: HoomiOneUi.sectionSpacing),
      ),
      ...state.backups.when(
        skipLoadingOnRefresh: true,
        loading: () => const [
          SliverToBoxAdapter(
            child: SizedBox(height: 160, child: LoadingView()),
          ),
        ],
        error: (_, _) => [
          SliverToBoxAdapter(
            child: ErrorView(
              message: l10n.adminBackupLoadError,
              retryLabel: l10n.retry,
              onRetry: _notifier.loadBackups,
            ),
          ),
        ],
        data: (backups) => backups.isEmpty
            ? [
                SliverToBoxAdapter(
                  child: EmptyStateView(
                    icon: Icons.backup_outlined,
                    title: l10n.adminBackupEmptyHeading,
                    subtitle: l10n.adminBackupEmptyBody,
                  ),
                ),
              ]
            : [
                SliverToBoxAdapter(
                  child: HoomiOneUiInteractionBlock(
                    padding: EdgeInsets.zero,
                    child: Column(
                      children: [
                        for (var i = 0; i < backups.length; i++) ...[
                          _BackupTile(
                            key: ValueKey(backups[i].id),
                            file: backups[i],
                            state: state,
                            onDownload: () => _download(backups[i]),
                            onDelete: () => _deleteBackup(backups[i]),
                          ),
                          if (i != backups.length - 1) const Divider(height: 1),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
      ),
    ];
  }

  List<Widget> _buildSchedulesTab(BuildContext context, BackupState state) {
    final l10n = AppLocalizations.of(context)!;
    final addButton = FilledButton.tonalIcon(
      icon: const Icon(Icons.add),
      label: Text(l10n.adminBackupAddSchedule),
      onPressed: state.isSubmitting ? null : () => _editSchedule(),
    );

    return state.schedules.when(
      skipLoadingOnRefresh: true,
      loading: () => const [
        SliverFillRemaining(hasScrollBody: false, child: LoadingView()),
      ],
      error: (_, _) => [
        SliverFillRemaining(
          hasScrollBody: false,
          child: ErrorView(
            message: l10n.adminBackupSchedulesLoadError,
            retryLabel: l10n.retry,
            onRetry: _notifier.loadSchedules,
          ),
        ),
      ],
      data: (schedules) => schedules.isEmpty
          ? [
              SliverFillRemaining(
                hasScrollBody: false,
                child: EmptyStateView(
                  icon: Icons.schedule_outlined,
                  title: l10n.adminBackupSchedulesEmptyHeading,
                  subtitle: l10n.adminBackupSchedulesEmptyBody,
                  action: addButton,
                ),
              ),
            ]
          : [
              SliverToBoxAdapter(
                child: Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: addButton,
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 12)),
              SliverToBoxAdapter(
                child: HoomiOneUiInteractionBlock(
                  padding: EdgeInsets.zero,
                  child: Column(
                    children: [
                      for (var i = 0; i < schedules.length; i++) ...[
                        _ScheduleTile(
                          key: ValueKey(schedules[i].id),
                          schedule: schedules[i],
                          busy: state.isSubmitting,
                          onToggle: (v) =>
                              _notifier.setScheduleEnabled(schedules[i], v),
                          onEdit: () => _editSchedule(schedules[i]),
                          onDelete: () => _deleteSchedule(schedules[i]),
                        ),
                        if (i != schedules.length - 1) const Divider(height: 1),
                      ],
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(
                    l10n.adminBackupDestinationsNote,
                    style: HoomiOneUi.subList(context)?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            ],
    );
  }
}

String _formatDate(BuildContext context, DateTime date) {
  final locale = AppLocalizations.of(context)!.localeName;
  return DateFormat.yMMMd(locale).add_Hm().format(date.toLocal());
}

String _formatBytes(BuildContext context, int bytes) {
  final l10n = AppLocalizations.of(context)!;
  final value = NumberFormat.decimalPatternDigits(
    locale: l10n.localeName,
    decimalDigits: 1,
  ).format(bytes / 1024 / 1024);
  return l10n.adminBackupSizeMegabytes(value);
}

class _JobProgress extends StatelessWidget {
  const _JobProgress({required this.state, required this.onCancel});

  final BackupState state;
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final job = state.activeJob;
    final fraction = state.jobProgress;
    final label = state.isExporting
        ? l10n.adminBackupExporting
        : l10n.adminBackupImporting;
    final percent = fraction > 0
        ? NumberFormat.percentPattern(l10n.localeName).format(fraction)
        : null;
    final module = job?.progress?['current_module'];

    return Semantics(
      container: true,
      liveRegion: true,
      label: percent == null ? label : '$label $percent',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  [label, ?percent, if (module is String) module].join(' · '),
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ),
              if (onCancel != null)
                TextButton(
                  onPressed: onCancel,
                  child: Text(l10n.adminBackupCancelJob),
                ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(value: fraction > 0 ? fraction : null),
        ],
      ),
    );
  }
}

class _BackupTile extends StatelessWidget {
  const _BackupTile({
    super.key,
    required this.file,
    required this.state,
    required this.onDownload,
    required this.onDelete,
  });

  final BackupFile file;
  final BackupState state;
  final VoidCallback onDownload;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final danger = theme.extension<HoomiColors>()?.danger ?? colorScheme.error;
    final isDeleting = state.deletingId == file.id;
    final isDownloading = state.downloadingId == file.id;
    final metadata = l10n.adminBackupFileMetadata(
      _formatBytes(context, file.size),
      _formatDate(context, file.createdAt),
    );

    return ListTile(
      minVerticalPadding: 12,
      leading: Icon(
        file.isScheduled ? Icons.schedule_outlined : Icons.folder_zip_outlined,
        color: colorScheme.onSurfaceVariant,
      ),
      title: Text(file.filename, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(
        file.isScheduled
            ? '$metadata · ${l10n.adminBackupScheduledBadge}'
            : metadata,
        style: theme.textTheme.bodySmall?.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isDownloading || isDeleting)
            const Padding(
              padding: EdgeInsets.all(12),
              child: SizedBox.square(
                dimension: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            )
          else
            IconButton(
              tooltip: l10n.adminBackupDownload,
              icon: Icon(kIsWeb ? Icons.download_outlined : Icons.ios_share),
              onPressed: state.downloadingId == null ? onDownload : null,
            ),
          IconButton(
            tooltip: l10n.adminDelete,
            icon: Icon(Icons.delete_outline, color: danger),
            onPressed: state.deletingId == null && !isDownloading
                ? onDelete
                : null,
          ),
        ],
      ),
    );
  }
}

class _ScheduleTile extends StatelessWidget {
  const _ScheduleTile({
    super.key,
    required this.schedule,
    required this.busy,
    required this.onToggle,
    required this.onEdit,
    required this.onDelete,
  });

  final BackupSchedule schedule;
  final bool busy;
  final ValueChanged<bool> onToggle;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final danger = theme.extension<HoomiColors>()?.danger ?? colorScheme.error;
    final lastRun = schedule.lastRunAt;
    final lines = [
      scheduleSummary(context, schedule),
      lastRun == null
          ? l10n.adminBackupNeverRun
          : l10n.adminBackupLastRun(_formatDate(context, lastRun)),
      l10n.adminBackupDestinationsCount(schedule.destinations.length),
    ];

    return ListTile(
      minVerticalPadding: 12,
      onTap: busy ? null : onEdit,
      leading: Icon(
        Icons.event_repeat_outlined,
        color: schedule.enabled
            ? colorScheme.primary
            : colorScheme.onSurfaceVariant,
      ),
      title: Text(schedule.name, maxLines: 2, overflow: TextOverflow.ellipsis),
      subtitle: Text(
        lines.join('\n'),
        style: theme.textTheme.bodySmall?.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
      ),
      isThreeLine: true,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            label: l10n.adminBackupScheduleEnabled,
            child: Switch(
              value: schedule.enabled,
              onChanged: busy ? null : onToggle,
            ),
          ),
          PopupMenuButton<String>(
            tooltip: l10n.moreOptions,
            enabled: !busy,
            onSelected: (v) => v == 'edit' ? onEdit() : onDelete(),
            itemBuilder: (_) => [
              PopupMenuItem(
                value: 'edit',
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.edit_outlined),
                  title: Text(l10n.adminBackupEditSchedule),
                ),
              ),
              PopupMenuItem(
                value: 'delete',
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(Icons.delete_outline, color: danger),
                  title: Text(
                    l10n.adminDelete,
                    style: TextStyle(color: danger),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ImportRequest {
  const _ImportRequest({
    required this.filename,
    required this.strategy,
    this.path,
    this.bytes,
  });

  final String filename;
  final String strategy;
  final String? path;
  final Uint8List? bytes;
}

class _ImportDialog extends StatefulWidget {
  const _ImportDialog();

  @override
  State<_ImportDialog> createState() => _ImportDialogState();
}

class _ImportDialogState extends State<_ImportDialog> {
  PlatformFile? _file;
  String _strategy = BackupStrategy.merge;

  Future<void> _pick() async {
    final l10n = AppLocalizations.of(context)!;
    FilePickerResult? result;
    try {
      result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: const ['zip'],
        withData: kIsWeb,
      );
    } catch (_) {
      result = null;
      if (mounted) showAdminSnack(context, l10n.adminFileUploadUnavailable);
    }
    if (!mounted || result == null || result.files.isEmpty) return;
    final file = result.files.single;
    if (file.path == null && file.bytes == null) {
      showAdminSnack(context, l10n.adminFileUploadUnavailable);
      return;
    }
    setState(() => _file = file);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final file = _file;

    return AlertDialog(
      icon: const Icon(Icons.settings_backup_restore),
      title: Text(l10n.adminBackupImportTitle),
      scrollable: true,
      content: SizedBox(
        width: 480,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.adminBackupImportBody),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              icon: const Icon(Icons.attach_file),
              label: Text(
                file?.name ?? l10n.adminBackupSelectFile,
                overflow: TextOverflow.ellipsis,
              ),
              onPressed: _pick,
            ),
            const SizedBox(height: 16),
            Text(
              l10n.adminBackupStrategy,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            RadioGroup<String>(
              groupValue: _strategy,
              onChanged: (v) => setState(() => _strategy = v ?? _strategy),
              child: Column(
                children: [
                  RadioListTile<String>(
                    contentPadding: EdgeInsets.zero,
                    value: BackupStrategy.merge,
                    title: Text(l10n.adminBackupStrategyMerge),
                    subtitle: Text(l10n.adminBackupStrategyMergeHelp),
                  ),
                  RadioListTile<String>(
                    contentPadding: EdgeInsets.zero,
                    value: BackupStrategy.cleanRestore,
                    title: Text(l10n.adminBackupStrategyReplace),
                    subtitle: Text(l10n.adminBackupStrategyReplaceHelp),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: file == null
              ? null
              : () => Navigator.pop(
                  context,
                  _ImportRequest(
                    filename: file.name,
                    strategy: _strategy,
                    path: kIsWeb ? null : file.path,
                    bytes: file.bytes,
                  ),
                ),
          child: Text(l10n.adminBackupStartImport),
        ),
      ],
    );
  }
}
