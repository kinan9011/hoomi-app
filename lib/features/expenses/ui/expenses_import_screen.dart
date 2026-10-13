import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/hoomi_data_table.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/meta_chip.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/account_list_controller.dart';
import '../data/category_list_controller.dart';
import '../data/clusters_controller.dart';
import '../data/expenses_repository.dart';
import '../data/import_batches_list_controller.dart';
import '../data/import_job_status_controller.dart';
import '../data/import_rules_list_controller.dart';
import '../data/transaction_list_controller.dart';
import '../models/expenses_models.dart';
import '../models/expenses_v23_models.dart';
import 'widgets/import_progress_card.dart';
import '../models/expenses_money.dart';

/// Backend upload ceiling (`http.MaxBytesReader(…, 35<<20)` on both
/// `/import/preview` and `/import`). Checked client-side so the user gets a
/// clear message instead of a generic 400.
const int kExpensesImportMaxBytes = 35 * 1024 * 1024;

/// Importer registry keys accepted by the backend (`importers.NewRegistry`).
/// `csv-generic` is omitted on purpose: it requires a column mapping and this
/// screen has no mapping step.
const List<String> kExpensesImportFormats = <String>[
  'csv-default',
  'ofx',
  'qfx',
  'qif',
  'iif',
  'camt',
  'mt940',
  'excel',
  'beancount',
  'gnucash',
  'firefly',
  'alipay-app',
  'alipay-web',
  'wechat',
  'feidee',
  'jdcom',
];

/// File extension → most likely importer. `txt` is accepted but has no
/// default because QIF, MT940 and Beancount all use it.
const Map<String, String?> _extensionFormats = <String, String?>{
  'csv': 'csv-default',
  'ofx': 'ofx',
  'qfx': 'qfx',
  'qif': 'qif',
  'iif': 'iif',
  'xml': 'camt',
  'camt': 'camt',
  'mt940': 'mt940',
  'sta': 'mt940',
  'xlsx': 'excel',
  'xls': 'excel',
  'beancount': 'beancount',
  'bean': 'beancount',
  'gnucash': 'gnucash',
  'json': 'firefly',
  'txt': null,
};

/// Maps a file name to its importer key. Returns `null` for unknown or
/// ambiguous extensions.
String? expensesImportFormatForFilename(String name) {
  final dot = name.lastIndexOf('.');
  if (dot < 0 || dot == name.length - 1) return null;
  return _extensionFormats[name.substring(dot + 1).toLowerCase()];
}

/// Whether [name] has an extension the backend importers can read.
bool expensesImportSupportsFilename(String name) {
  final dot = name.lastIndexOf('.');
  if (dot < 0 || dot == name.length - 1) return false;
  return _extensionFormats.containsKey(name.substring(dot + 1).toLowerCase());
}

String _formatLabel(String fmt, AppLocalizations l10n) => switch (fmt) {
  'csv-default' => l10n.expensesImportFormatCsvDefault,
  'ofx' => 'OFX',
  'qfx' => 'QFX',
  'qif' => 'QIF',
  'iif' => 'IIF',
  'camt' => 'CAMT (ISO 20022)',
  'mt940' => 'MT940',
  'excel' => 'Excel',
  'beancount' => 'Beancount',
  'gnucash' => 'GnuCash',
  'firefly' => 'Firefly III',
  'alipay-app' => 'Alipay (App)',
  'alipay-web' => 'Alipay (Web)',
  'wechat' => 'WeChat Pay',
  'feidee' => 'Feidee',
  'jdcom' => 'JD.com',
  _ => fmt,
};

String _formatBytes(int bytes) {
  if (bytes < 1024) return '$bytes B';
  if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(0)} KB';
  return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
}

/// Invalidate everything an import or rollback changes: the batch list, every
/// transaction list (all accounts) and account balances.
void _refreshAfterImportChange(WidgetRef ref) {
  ref.invalidate(importBatchesListControllerProvider);
  ref.invalidate(transactionListControllerProvider);
  ref.invalidate(accountListControllerProvider);
}

/// Screen widget for importing expenses (bank statements / CSV), managing
/// batches, and configuring payee rules.
class ExpensesImportScreen extends ConsumerStatefulWidget {
  /// Whether to show the top [AppBar]. Defaults to `false` when embedded.
  final bool showAppBar;

  const ExpensesImportScreen({super.key, this.showAppBar = false});

  @override
  ConsumerState<ExpensesImportScreen> createState() =>
      _ExpensesImportScreenState();
}

class _ExpensesImportScreenState extends ConsumerState<ExpensesImportScreen> {
  String? _format;
  String? _accountId;
  String? _pickedFilename;
  String? _pickedPath;
  int _pickedSize = 0;
  ImportPreviewResponse? _preview;
  bool _previewing = false;
  bool _enqueuing = false;
  String? _errorMessage;
  String? _activeJobId;

  bool get _busy => _previewing || _enqueuing;

  Future<void> _pickFile() async {
    final l10n = AppLocalizations.of(context)!;
    FilePickerResult? res;
    try {
      // FileType.any + our own extension check: custom extension filters
      // silently hide OFX/QIF files on Android (no registered MIME type).
      res = await FilePicker.platform.pickFiles(type: FileType.any);
    } on PlatformException catch (_) {
      if (!mounted) return;
      setState(() => _errorMessage = l10n.expensesImportFileReadError);
      return;
    }
    if (!mounted || res == null || res.files.isEmpty) return;
    final f = res.files.first;
    String? error;
    if (!expensesImportSupportsFilename(f.name)) {
      error = l10n.expensesImportUnsupportedFile;
    } else if (f.path == null) {
      error = l10n.expensesImportFileReadError;
    } else if (f.size <= 0) {
      error = l10n.expensesImportFileEmpty;
    } else if (f.size > kExpensesImportMaxBytes) {
      error = l10n.expensesImportFileTooLarge(35);
    }
    setState(() {
      _preview = null;
      _errorMessage = error;
      if (error != null) return;
      _pickedFilename = f.name;
      _pickedPath = f.path;
      _pickedSize = f.size;
      _format = expensesImportFormatForFilename(f.name) ?? _format;
    });
  }

  Future<void> _runPreview() async {
    final path = _pickedPath;
    final format = _format;
    final accountId = _accountId;
    if (_busy || path == null || format == null || accountId == null) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() {
      _previewing = true;
      _errorMessage = null;
      _preview = null;
    });
    try {
      final res = await ref
          .read(expensesRepositoryProvider)
          .importPreview(
            filePath: path,
            filename: _pickedFilename,
            format: format,
            accountId: accountId,
          );
      if (!mounted) return;
      setState(() {
        _preview = res;
        _previewing = false;
      });
    } catch (err) {
      if (!mounted) return;
      setState(() {
        _errorMessage = userErrorMessage(err, l10n.expensesImportPreviewError);
        _previewing = false;
      });
    }
  }

  Future<void> _enqueueImport() async {
    final path = _pickedPath;
    final format = _format;
    final accountId = _accountId;
    if (_busy || path == null || format == null || accountId == null) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() {
      _enqueuing = true;
      _errorMessage = null;
    });
    try {
      final res = await ref
          .read(expensesRepositoryProvider)
          .enqueueImport(
            filePath: path,
            filename: _pickedFilename,
            format: format,
            accountId: accountId,
          );
      if (!mounted) return;
      setState(() {
        _activeJobId = res.jobId;
        _enqueuing = false;
      });
    } catch (err) {
      if (!mounted) return;
      setState(() {
        _errorMessage = userErrorMessage(err, l10n.expensesImportConfirmError);
        _enqueuing = false;
      });
    }
  }

  /// Back to step 1 after a finished (or abandoned) import.
  void _reset() {
    setState(() {
      _activeJobId = null;
      _preview = null;
      _pickedFilename = null;
      _pickedPath = null;
      _pickedSize = 0;
      _errorMessage = null;
    });
  }

  Future<void> _downloadTemplate() async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    try {
      final repo = ref.read(expensesRepositoryProvider);
      final tpl = await repo.fetchImportTemplate();
      if (!mounted) return;
      if (tpl.isEmpty) {
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.expensesImportTemplateEmpty)),
        );
        return;
      }
      // Write the template to a temp CSV file and hand it to the OS share sheet
      // so the user can save it / open it in their spreadsheet app, matching
      // the Vue SettingsImportTab `handleDownloadTemplate` behaviour.
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/expenses_import_template.csv');
      await file.writeAsString(tpl, flush: true);
      await Share.shareXFiles([
        XFile(
          file.path,
          mimeType: 'text/csv',
          name: 'expenses_import_template.csv',
        ),
      ], subject: l10n.expensesImportTitle);
    } catch (err) {
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(content: Text(userErrorMessage(err, l10n.commonActionFailed))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final tabs = [
      Tab(text: l10n.expensesImportTabNew),
      Tab(text: l10n.expensesImportTabBatches),
      Tab(text: l10n.expensesImportTabRules),
      Tab(text: l10n.expensesImportTabClusters),
    ];

    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: widget.showAppBar
            ? AppBar(
                title: Text(l10n.expensesImportTitle),
                actions: [
                  IconButton(
                    tooltip: l10n.expensesImportTemplateDownload,
                    icon: const Icon(Icons.download_outlined),
                    onPressed: _downloadTemplate,
                  ),
                ],
                bottom: TabBar(isScrollable: true, tabs: tabs),
              )
            : null,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // When the app bar is shown, hide this page header so the title
              // and navigation action remain single-source.
              if (!widget.showAppBar)
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(
                    HoomiOneUi.minimumSideMargin,
                    HoomiSpacing.md,
                    HoomiOneUi.minimumSideMargin,
                    0,
                  ),
                  child: HoomiOneUiViewingHeader(
                    title: l10n.expensesImportTitle,
                    subtitle: l10n.expensesImportSubtitle,
                    action: IconButton(
                      tooltip: l10n.expensesImportTemplateDownload,
                      icon: const Icon(Icons.download_outlined),
                      onPressed: _downloadTemplate,
                    ),
                  ),
                ),
              if (!widget.showAppBar)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiOneUi.minimumSideMargin,
                    vertical: HoomiSpacing.sm,
                  ),
                  child: TabBar(
                    isScrollable: true,
                    tabAlignment: TabAlignment.start,
                    tabs: tabs,
                  ),
                ),
              Expanded(
                child: TabBarView(
                  children: [
                    _ImportWizardTab(
                      pickedFilename: _pickedFilename,
                      pickedSize: _pickedSize,
                      format: _format,
                      accountId: _accountId,
                      preview: _preview,
                      previewing: _previewing,
                      enqueuing: _enqueuing,
                      errorMessage: _errorMessage,
                      activeJobId: _activeJobId,
                      onPickFile: _pickFile,
                      onDownloadTemplate: _downloadTemplate,
                      onFormatChanged: (v) => setState(() {
                        _format = v;
                        _preview = null;
                      }),
                      onAccountIdChanged: (v) => setState(() {
                        _accountId = v;
                        _preview = null;
                      }),
                      onRunPreview: _runPreview,
                      onEnqueueImport: _enqueueImport,
                      onClearError: () => setState(() => _errorMessage = null),
                      onReset: _reset,
                    ),
                    const _BatchesTab(),
                    const _RulesTab(),
                    const _ClustersTab(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// IMPORT WIZARD TAB — 1. file · 2. account & format · 3. review · 4. import
// ─────────────────────────────────────────────────────────────────────────────

class _ImportWizardTab extends ConsumerWidget {
  const _ImportWizardTab({
    required this.pickedFilename,
    required this.pickedSize,
    required this.format,
    required this.accountId,
    required this.preview,
    required this.previewing,
    required this.enqueuing,
    required this.errorMessage,
    required this.activeJobId,
    required this.onPickFile,
    required this.onDownloadTemplate,
    required this.onFormatChanged,
    required this.onAccountIdChanged,
    required this.onRunPreview,
    required this.onEnqueueImport,
    required this.onClearError,
    required this.onReset,
  });

  final String? pickedFilename;
  final int pickedSize;
  final String? format;
  final String? accountId;
  final ImportPreviewResponse? preview;
  final bool previewing;
  final bool enqueuing;
  final String? errorMessage;
  final String? activeJobId;

  final VoidCallback onPickFile;
  final VoidCallback onDownloadTemplate;
  final ValueChanged<String> onFormatChanged;
  final ValueChanged<String?> onAccountIdChanged;
  final VoidCallback onRunPreview;
  final VoidCallback onEnqueueImport;
  final VoidCallback onClearError;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final accountsState = ref.watch(accountListControllerProvider);
    final accounts = accountsState.activeAccounts;

    // Auto-select the only account so first-time users skip a step.
    if (accountId == null && accounts.length == 1) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => onAccountIdChanged(accounts.first.id),
      );
    }

    final hasFile = pickedFilename != null;
    final ready = hasFile && accountId != null && format != null;
    final previewRows = preview?.totalRows ?? 0;
    final busy = previewing || enqueuing;

    return HoomiOneUiResponsiveContent(
      child: ListView(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiOneUi.minimumSideMargin,
          vertical: HoomiSpacing.md,
        ),
        children: [
          if (errorMessage != null) ...[
            _InlineError(message: errorMessage!, onDismiss: onClearError),
            const SizedBox(height: HoomiSpacing.md),
          ],
          if (activeJobId != null)
            _JobProgressSection(jobId: activeJobId!, onReset: onReset)
          else ...[
            // ── Step 1: file ─────────────────────────────────────────────────
            _StepBlock(
              step: 1,
              title: l10n.expensesImportStepFile,
              done: hasFile,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.expensesImportPickFileHint,
                    style: TextStyle(fontSize: 13, color: colors.inkMuted),
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  Wrap(
                    spacing: HoomiSpacing.sm,
                    runSpacing: HoomiSpacing.xs,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      FilledButton.icon(
                        onPressed: busy ? null : onPickFile,
                        icon: const Icon(Icons.upload_file_outlined),
                        label: Text(
                          hasFile
                              ? l10n.expensesImportChangeFile
                              : l10n.expensesImportPickFile,
                        ),
                      ),
                      TextButton.icon(
                        onPressed: onDownloadTemplate,
                        icon: const Icon(Icons.description_outlined),
                        label: Text(l10n.expensesImportTemplateDownload),
                      ),
                    ],
                  ),
                  if (hasFile) ...[
                    const SizedBox(height: HoomiSpacing.sm),
                    Row(
                      children: [
                        Icon(
                          Icons.insert_drive_file_outlined,
                          size: 18,
                          color: colors.inkMuted,
                        ),
                        const SizedBox(width: HoomiSpacing.xs),
                        Expanded(
                          child: Text(
                            pickedFilename!,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: colors.ink,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: HoomiSpacing.xs),
                        Text(
                          _formatBytes(pickedSize),
                          style: TextStyle(
                            fontSize: 12,
                            color: colors.inkMuted,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),

            // ── Step 2: account + format ─────────────────────────────────────
            _StepBlock(
              step: 2,
              title: l10n.expensesImportStepSettings,
              done: accountId != null && format != null,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _AccountField(
                    state: accountsState,
                    accounts: accounts,
                    accountId: accountId,
                    enabled: !busy,
                    onChanged: onAccountIdChanged,
                    onRetry: () =>
                        ref.read(accountListControllerProvider.notifier).load(),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  DropdownButtonFormField<String>(
                    key: const Key('importFormatDropdown'),
                    initialValue: format,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: l10n.expensesImportFormatLabel,
                      helperText: l10n.expensesImportFormatHelper,
                      helperMaxLines: 2,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          HoomiSpacing.radiusMd,
                        ),
                      ),
                    ),
                    items: [
                      for (final fmt in kExpensesImportFormats)
                        DropdownMenuItem<String>(
                          value: fmt,
                          child: Text(_formatLabel(fmt, l10n)),
                        ),
                    ],
                    onChanged: busy
                        ? null
                        : (v) {
                            if (v != null) onFormatChanged(v);
                          },
                  ),
                ],
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),

            // ── Step 3: review ───────────────────────────────────────────────
            _StepBlock(
              step: 3,
              title: l10n.expensesImportStepReview,
              done: preview != null && previewRows > 0,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (preview == null && !previewing)
                    Text(
                      ready
                          ? l10n.expensesImportReviewHint
                          : l10n.expensesImportEmptyPreview,
                      style: TextStyle(fontSize: 13, color: colors.inkMuted),
                    ),
                  if (previewing)
                    const Padding(
                      padding: EdgeInsets.all(HoomiSpacing.lg),
                      child: LoadingView(),
                    ),
                  if (preview != null && previewRows == 0)
                    Text(
                      l10n.expensesImportPreviewNoRows,
                      style: TextStyle(fontSize: 13, color: colors.warning),
                    ),
                  if (preview != null && previewRows > 0)
                    _PreviewTable(preview: preview!),
                  const SizedBox(height: HoomiSpacing.sm),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: FilledButton.tonalIcon(
                      onPressed: ready && !busy ? onRunPreview : null,
                      icon: const Icon(Icons.preview_outlined),
                      label: Text(l10n.expensesImportRunPreview),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),

            // ── Step 4: import ───────────────────────────────────────────────
            _StepBlock(
              step: 4,
              title: l10n.expensesImportStepImport,
              done: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.expensesImportStepImportHint,
                    style: TextStyle(fontSize: 13, color: colors.inkMuted),
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  FilledButton.icon(
                    key: const Key('importConfirmButton'),
                    // Import only after a successful, non-empty preview of the
                    // current file/account/format (the preview is cleared
                    // whenever one of them changes).
                    onPressed: ready && previewRows > 0 && !busy
                        ? onEnqueueImport
                        : null,
                    icon: enqueuing
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.download_done_outlined),
                    label: Text(
                      previewRows > 0
                          ? l10n.expensesImportRunConfirmCount(previewRows)
                          : l10n.expensesImportRunConfirm,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _StepBlock extends StatelessWidget {
  const _StepBlock({
    required this.step,
    required this.title,
    required this.done,
    required this.child,
  });

  final int step;
  final String title;
  final bool done;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return HoomiOneUiFocusBlock(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 12,
                backgroundColor: done ? colors.success : colors.accentSoft,
                child: done
                    ? Icon(Icons.check, size: 14, color: colors.surface)
                    : Text(
                        '$step',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: colors.accent,
                        ),
                      ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: colors.ink,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          child,
        ],
      ),
    );
  }
}

class _InlineError extends StatelessWidget {
  const _InlineError({required this.message, required this.onDismiss});

  final String message;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsetsDirectional.fromSTEB(
          HoomiSpacing.md,
          HoomiSpacing.xs,
          HoomiSpacing.xs,
          HoomiSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: colors.danger.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          border: Border.all(color: colors.danger.withValues(alpha: 0.4)),
        ),
        child: Row(
          children: [
            Icon(Icons.error_outline, color: colors.danger, size: 20),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(
              child: Text(
                message,
                style: TextStyle(color: colors.ink, fontSize: 13),
              ),
            ),
            IconButton(
              tooltip: l10n.commonClose,
              icon: const Icon(Icons.close, size: 18),
              onPressed: onDismiss,
            ),
          ],
        ),
      ),
    );
  }
}

class _AccountField extends StatelessWidget {
  const _AccountField({
    required this.state,
    required this.accounts,
    required this.accountId,
    required this.enabled,
    required this.onChanged,
    required this.onRetry,
  });

  final AccountListState state;
  final List<AccountOut> accounts;
  final String? accountId;
  final bool enabled;
  final ValueChanged<String?> onChanged;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    if (state.status == AccountListStatus.error && accounts.isEmpty) {
      return Row(
        children: [
          Expanded(
            child: Text(
              l10n.expensesImportAccountsLoadError,
              style: TextStyle(fontSize: 13, color: colors.danger),
            ),
          ),
          TextButton(onPressed: onRetry, child: Text(l10n.commonRetry)),
        ],
      );
    }
    final loading =
        state.status == AccountListStatus.loading ||
        state.status == AccountListStatus.initial;
    if (!loading && accounts.isEmpty) {
      return Text(
        l10n.expensesImportNoAccounts,
        style: TextStyle(fontSize: 13, color: colors.warning),
      );
    }
    final selected = accounts.any((a) => a.id == accountId) ? accountId : null;
    return DropdownButtonFormField<String>(
      key: const Key('importAccountDropdown'),
      initialValue: selected,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: l10n.expensesImportAccountLabel,
        helperText: l10n.expensesImportAccountHelper,
        helperMaxLines: 2,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        ),
        suffixIcon: loading
            ? const Padding(
                padding: EdgeInsets.all(HoomiSpacing.sm),
                child: SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              )
            : null,
      ),
      items: [
        for (final a in accounts)
          DropdownMenuItem<String>(
            value: a.id,
            child: Text(
              '${a.name} · ${a.currency.toUpperCase()}',
              overflow: TextOverflow.ellipsis,
            ),
          ),
      ],
      onChanged: enabled ? onChanged : null,
    );
  }
}

class _JobProgressSection extends ConsumerWidget {
  const _JobProgressSection({required this.jobId, required this.onReset});

  final String jobId;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final provider = importJobStatusControllerProvider(jobId);
    ref.listen<ImportJobPollState>(provider, (prev, next) {
      if (prev?.status != ImportJobPollStatus.completed &&
          next.status == ImportJobPollStatus.completed) {
        // New transactions exist now — refresh batches, lists and balances.
        _refreshAfterImportChange(ref);
      }
    });
    final pollState = ref.watch(provider);
    final controller = ref.read(provider.notifier);
    final terminal =
        pollState.status == ImportJobPollStatus.completed ||
        pollState.status == ImportJobPollStatus.cancelled;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ImportProgressCard(
          state: pollState,
          onRetry: controller.retry,
          onResume: controller.resume,
          onCancel: controller.cancel,
        ),
        const SizedBox(height: HoomiSpacing.sm),
        if (pollState.status == ImportJobPollStatus.completed)
          OutlinedButton.icon(
            onPressed: () => DefaultTabController.of(context).animateTo(1),
            icon: const Icon(Icons.history),
            label: Text(l10n.expensesImportViewBatches),
          ),
        TextButton(
          onPressed: onReset,
          child: Text(
            terminal ? l10n.expensesImportAnother : l10n.expensesImportDismiss,
          ),
        ),
      ],
    );
  }
}

class _PreviewTable extends StatelessWidget {
  const _PreviewTable({required this.preview});

  final ImportPreviewResponse preview;

  String _typeLabel(String type, AppLocalizations l10n) =>
      switch (type.toLowerCase()) {
        'income' => l10n.templatesFieldTypeIncome,
        'expense' => l10n.templatesFieldTypeExpense,
        'transfer' => l10n.templatesFieldTypeTransfer,
        _ => type,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();
    final dateFmt = DateFormat.yMMMd(locale);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
          child: Text(
            l10n.expensesImportPreviewSummary(
              preview.totalRows,
              preview.rows.length,
            ),
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: colors.onSurfaceVariant,
            ),
          ),
        ),
        HoomiDataTable(
          columns: [
            DataColumn(label: Text(l10n.expensesImportColumnDate)),
            DataColumn(label: Text(l10n.expensesImportColumnAmount)),
            DataColumn(label: Text(l10n.expensesImportColumnDescription)),
            DataColumn(label: Text(l10n.expensesImportColumnType)),
            DataColumn(label: Text(l10n.expensesImportColumnCategory)),
          ],
          rows: [
            for (final r in preview.rows)
              DataRow(
                cells: [
                  // Importers truncate to the UTC day; format in UTC so the
                  // date never shifts by one in negative-offset timezones.
                  DataCell(
                    Text(
                      dateFmt.format(
                        DateTime.fromMillisecondsSinceEpoch(
                          r.date,
                          isUtc: true,
                        ),
                      ),
                    ),
                  ),
                  DataCell(
                    Text(
                      // Wire amount is signed minor units (cents).
                      formatExpensesMoney(
                        context,
                        r.amount / 100,
                        currency: r.currency,
                      ),
                      style: TextStyle(
                        color: r.amount < 0 ? colors.danger : colors.success,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                  DataCell(
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 240),
                      child: Text(
                        r.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  DataCell(Text(_typeLabel(r.type, l10n))),
                  DataCell(Text(r.categoryName.isEmpty ? '—' : r.categoryName)),
                ],
              ),
          ],
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// BATCHES TAB
// ─────────────────────────────────────────────────────────────────────────────

class _BatchesTab extends ConsumerWidget {
  const _BatchesTab();

  Future<void> _confirmRollback(
    BuildContext context,
    WidgetRef ref,
    ImportBatchOut batch,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    await showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (ctx) => ConfirmDeleteSheet(
        icon: Icons.undo,
        title: l10n.expensesImportRollbackConfirm,
        description: l10n.expensesImportRollbackBody(
          batch.rowCount,
          batch.filename,
        ),
        destructiveLabel: l10n.expensesImportRollback,
        keepLabel: l10n.expensesImportRuleCancel,
        onConfirm: () async {
          if (!context.mounted) return;
          try {
            final res = await ref
                .read(importBatchesListControllerProvider.notifier)
                .rollback(batch.id);
            // The batch's transactions are gone — refresh lists + balances.
            if (context.mounted) _refreshAfterImportChange(ref);
            messenger.showSnackBar(
              SnackBar(
                content: Text(l10n.expensesImportRollbackDone(res.deleted)),
              ),
            );
          } catch (err) {
            messenger.showSnackBar(
              SnackBar(
                content: Text(userErrorMessage(err, l10n.commonActionFailed)),
              ),
            );
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(importBatchesListControllerProvider);
    final notifier = ref.read(importBatchesListControllerProvider.notifier);
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return HoomiOneUiResponsiveContent(
      child: Builder(
        builder: (context) {
          if (state.status == ImportBatchesListStatus.loading &&
              state.batches.isEmpty) {
            return const LoadingView();
          }
          if (state.status == ImportBatchesListStatus.error &&
              state.batches.isEmpty) {
            return Padding(
              padding: const EdgeInsets.all(HoomiOneUi.minimumSideMargin),
              child: ErrorView(
                message: l10n.expensesImportBatchesLoadError,
                onRetry: notifier.load,
              ),
            );
          }
          final batches = state.batches;
          if (batches.isEmpty) {
            return RefreshIndicator(
              onRefresh: notifier.load,
              child: ListView(
                children: [
                  EmptyStateView(
                    icon: Icons.history,
                    title: l10n.expensesImportBatchesEmpty,
                    subtitle: l10n.expensesImportBatchesEmptyBody,
                  ),
                ],
              ),
            );
          }

          final dateFmt = DateFormat.yMMMd(
            Localizations.localeOf(context).toString(),
          ).add_jm();

          return RefreshIndicator(
            onRefresh: notifier.load,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(
                horizontal: HoomiOneUi.minimumSideMargin,
                vertical: HoomiSpacing.md,
              ),
              itemCount: batches.length,
              separatorBuilder: (context, index) =>
                  const SizedBox(height: HoomiSpacing.sm),
              itemBuilder: (ctx, i) {
                final b = batches[i];
                return HoomiOneUiFocusBlock(
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    b.filename.isEmpty ? '—' : b.filename,
                                    style: HoomiOneUi.mainList(context),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const SizedBox(width: HoomiSpacing.sm),
                                HoomiStatusPill(
                                  label:
                                      l10n.expensesImportBatchStatusCompleted,
                                  color: colors.success,
                                ),
                              ],
                            ),
                            const SizedBox(height: HoomiSpacing.xs),
                            Text(
                              l10n.expensesImportBatchDetails(
                                _formatLabel(b.format, l10n),
                                b.rowCount,
                                dateFmt.format(b.importedAt),
                              ),
                              style: TextStyle(
                                fontSize: 13,
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                            if (b.notes.isNotEmpty)
                              Text(
                                b.notes,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: colors.inkMuted,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.undo, color: colors.danger),
                        tooltip: l10n.expensesImportRollback,
                        onPressed: () => _confirmRollback(context, ref, b),
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// RULES TAB
// ─────────────────────────────────────────────────────────────────────────────

class _RulesTab extends ConsumerWidget {
  const _RulesTab();

  Future<void> _openRuleSheet(
    BuildContext context,
    WidgetRef ref, [
    ImportRuleOut? rule,
  ]) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (ctx) => _RuleFormSheet(rule: rule),
    );
    if (saved == true) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesImportRuleSaved)),
      );
    }
  }

  Future<void> _confirmDeleteRule(
    BuildContext context,
    WidgetRef ref,
    ImportRuleOut rule,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    await showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (ctx) => ConfirmDeleteSheet(
        icon: Icons.delete_outline,
        title: l10n.expensesImportRuleDeleteConfirmTitle,
        description: l10n.expensesImportRuleDeleteConfirmBody,
        destructiveLabel: l10n.expensesImportRuleDelete,
        keepLabel: l10n.expensesImportRuleCancel,
        onConfirm: () async {
          try {
            if (!context.mounted) return;
            await ref
                .read(importRulesListControllerProvider.notifier)
                .delete(rule.id);
            messenger.showSnackBar(
              SnackBar(content: Text(l10n.expensesImportRuleDeleted)),
            );
          } catch (err) {
            messenger.showSnackBar(
              SnackBar(
                content: Text(userErrorMessage(err, l10n.commonActionFailed)),
              ),
            );
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(importRulesListControllerProvider);
    final categories = ref.watch(categoryListControllerProvider).categories;
    final categoryNames = {for (final c in categories) c.id: c.name};
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'expensesImportRuleFab',
        onPressed: () => _openRuleSheet(context, ref),
        icon: const Icon(Icons.add),
        label: Text(l10n.expensesImportRuleNew),
      ),
      body: HoomiOneUiResponsiveContent(
        child: Builder(
          builder: (context) {
            if (state.status == ImportRulesListStatus.loading &&
                state.rules.isEmpty) {
              return const LoadingView();
            }
            if (state.status == ImportRulesListStatus.error &&
                state.rules.isEmpty) {
              return Padding(
                padding: const EdgeInsets.all(HoomiOneUi.minimumSideMargin),
                child: ErrorView(
                  message: l10n.expensesImportRulesLoadError,
                  onRetry: () => ref
                      .read(importRulesListControllerProvider.notifier)
                      .load(),
                ),
              );
            }
            final rules = state.rules;
            if (rules.isEmpty) {
              return EmptyStateView(
                icon: Icons.rule_outlined,
                title: l10n.expensesImportRulesEmpty,
                subtitle: l10n.expensesImportRulesEmptyBody,
              );
            }

            return ListView.separated(
              // Bottom padding keeps the last row clear of the FAB.
              padding: const EdgeInsets.fromLTRB(
                HoomiOneUi.minimumSideMargin,
                HoomiSpacing.md,
                HoomiOneUi.minimumSideMargin,
                96,
              ),
              itemCount: rules.length,
              separatorBuilder: (context, index) =>
                  const SizedBox(height: HoomiSpacing.sm),
              itemBuilder: (ctx, i) {
                final r = rules[i];
                final category = r.categoryId == null
                    ? '—'
                    : (categoryNames[r.categoryId] ?? '—');
                return HoomiOneUiFocusBlock(
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              r.payeePattern,
                              style: HoomiOneUi.mainList(context),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: HoomiSpacing.xs),
                            Text(
                              l10n.expensesImportRuleDetails(
                                category,
                                r.priority,
                              ),
                              style: TextStyle(
                                fontSize: 13,
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.edit_outlined),
                        tooltip: l10n.expensesImportRuleEdit,
                        onPressed: () => _openRuleSheet(context, ref, r),
                      ),
                      IconButton(
                        icon: Icon(Icons.delete_outline, color: colors.danger),
                        tooltip: l10n.expensesImportRuleDelete,
                        onPressed: () => _confirmDeleteRule(context, ref, r),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class _RuleFormSheet extends ConsumerStatefulWidget {
  const _RuleFormSheet({this.rule});

  final ImportRuleOut? rule;

  @override
  ConsumerState<_RuleFormSheet> createState() => _RuleFormSheetState();
}

class _RuleFormSheetState extends ConsumerState<_RuleFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _payeeController;
  late final TextEditingController _priorityController;
  String? _categoryId;
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _payeeController = TextEditingController(
      text: widget.rule?.payeePattern ?? '',
    );
    _categoryId = widget.rule?.categoryId;
    _priorityController = TextEditingController(
      text: (widget.rule?.priority ?? 0).toString(),
    );
  }

  @override
  void dispose() {
    _payeeController.dispose();
    _priorityController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_busy || !_formKey.currentState!.validate()) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final notifier = ref.read(importRulesListControllerProvider.notifier);
      final req = ImportRuleCreate(
        payeePattern: _payeeController.text.trim(),
        categoryId: _categoryId,
        priority: int.tryParse(_priorityController.text.trim()) ?? 0,
      );
      if (widget.rule == null) {
        await notifier.create(req);
      } else {
        await notifier.update(widget.rule!.id, req);
      }
      if (mounted) Navigator.of(context).pop(true);
    } catch (err) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = userErrorMessage(err, l10n.expensesImportRuleSaveError);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final categories = ref.watch(categoryListControllerProvider).categories;
    final categoryValue = categories.any((c) => c.id == _categoryId)
        ? _categoryId
        : null;

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: HoomiOneUi.minimumSideMargin,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                HoomiOneUiFormSection(
                  title: widget.rule == null
                      ? l10n.expensesImportRuleNew
                      : l10n.expensesImportRuleEdit,
                  description: l10n.expensesImportRuleFormDescription,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextFormField(
                        controller: _payeeController,
                        autofocus: widget.rule == null,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          labelText: l10n.expensesImportRulePatternLabel,
                          hintText: l10n.expensesImportRulePatternHint,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(
                              HoomiSpacing.radiusMd,
                            ),
                          ),
                        ),
                        validator: (v) => v == null || v.trim().isEmpty
                            ? l10n.templatesToolsRulePatternRequired
                            : null,
                      ),
                      const SizedBox(height: HoomiSpacing.sm),
                      DropdownButtonFormField<String?>(
                        key: const Key('importRuleCategory'),
                        initialValue: categoryValue,
                        isExpanded: true,
                        decoration: InputDecoration(
                          labelText: l10n.expensesClusterAcceptCategoryLabel,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(
                              HoomiSpacing.radiusMd,
                            ),
                          ),
                        ),
                        items: [
                          const DropdownMenuItem<String?>(
                            value: null,
                            child: Text('—'),
                          ),
                          for (final c in categories)
                            DropdownMenuItem<String?>(
                              value: c.id,
                              child: Text(
                                c.name,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                        ],
                        onChanged: (v) => setState(() => _categoryId = v),
                      ),
                      const SizedBox(height: HoomiSpacing.sm),
                      TextFormField(
                        controller: _priorityController,
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.done,
                        onFieldSubmitted: (_) => _submit(),
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: InputDecoration(
                          labelText: l10n.expensesImportRulePriorityLabel,
                          helperText: l10n.expensesImportRulePriorityHelper,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(
                              HoomiSpacing.radiusMd,
                            ),
                          ),
                        ),
                      ),
                      if (_error != null) ...[
                        const SizedBox(height: HoomiSpacing.sm),
                        Text(
                          _error!,
                          style: TextStyle(color: colors.danger, fontSize: 13),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                HoomiOneUiSubmitBar(
                  submitLabel: l10n.expensesImportRuleSave,
                  cancelLabel: l10n.expensesImportRuleCancel,
                  isSubmitting: _busy,
                  onSubmit: _busy ? null : _submit,
                  onCancel: () => Navigator.of(context).pop(false),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// CLUSTERS TAB — merchant cluster review + normalization rules
// (Phase 23 — D-06 / D-07, mirrors the Vue SettingsImportTab Clusters surface)
// ─────────────────────────────────────────────────────────────────────────────

String _clusterStatusLabel(String status, AppLocalizations l10n) =>
    switch (status) {
      'pending' => l10n.expensesImportClustersStatusPending,
      'accepted' => l10n.expensesImportClustersStatusAccepted,
      'rejected' => l10n.expensesImportClustersStatusRejected,
      _ => status,
    };

class _ClustersTab extends ConsumerWidget {
  const _ClustersTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(clustersListControllerProvider);
    final controller = ref.read(clustersListControllerProvider.notifier);

    return HoomiOneUiResponsiveContent(
      child: RefreshIndicator(
        onRefresh: controller.load,
        child: ListView(
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiOneUi.minimumSideMargin,
            vertical: HoomiSpacing.md,
          ),
          children: [
            _ClustersHeader(state: state, controller: controller, l10n: l10n),
            const SizedBox(height: HoomiSpacing.md),
            _ClustersList(state: state, controller: controller),
            const SizedBox(height: HoomiSpacing.lg),
            const _NormalizationRulesSection(),
          ],
        ),
      ),
    );
  }
}

class _ClustersHeader extends StatelessWidget {
  const _ClustersHeader({
    required this.state,
    required this.controller,
    required this.l10n,
  });

  final ClustersListState state;
  final ClustersListController controller;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return HoomiOneUiFocusBlock(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.expensesImportClustersHeading,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: colors.ink,
                  ),
                ),
              ),
              IconButton(
                tooltip: l10n.expensesExchangeRateRefreshCta,
                icon: Icon(Icons.refresh, color: colors.accent),
                onPressed: () => controller.load(),
              ),
            ],
          ),
          Text(
            l10n.expensesImportClustersDescription,
            style: TextStyle(fontSize: 13, color: colors.inkMuted),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Wrap(
            spacing: HoomiSpacing.xs,
            runSpacing: HoomiSpacing.xs,
            children: [
              for (final s in const ['pending', 'accepted', 'rejected'])
                ChoiceChip(
                  label: Text(_clusterStatusLabel(s, l10n)),
                  selected: state.statusFilter == s,
                  onSelected: (_) => controller.setStatusFilter(s),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ClustersList extends ConsumerWidget {
  const _ClustersList({required this.state, required this.controller});

  final ClustersListState state;
  final ClustersListController controller;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    if (state.status == ClustersListStatus.loading && state.clusters.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(HoomiSpacing.lg),
        child: LoadingView(),
      );
    }
    if (state.status == ClustersListStatus.error && state.clusters.isEmpty) {
      return ErrorView(
        message: l10n.expensesImportClustersLoadError,
        onRetry: () => controller.load(),
      );
    }
    if (state.clusters.isEmpty) {
      return HoomiOneUiFocusBlock(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Text(
          l10n.expensesClustersEmpty,
          style: TextStyle(fontSize: 14, color: colors.inkMuted),
          textAlign: TextAlign.center,
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < state.clusters.length; i++) ...[
          if (i > 0) const SizedBox(height: HoomiSpacing.sm),
          _ClusterRow(cluster: state.clusters[i]),
        ],
      ],
    );
  }
}

class _ClusterRow extends ConsumerWidget {
  const _ClusterRow({required this.cluster});

  final MerchantClusterOut cluster;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final actionState = ref.watch(clusterActionControllerProvider);
    final isBusy = actionState.inFlightId == cluster.id;

    return HoomiOneUiFocusBlock(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            cluster.canonicalName.isNotEmpty
                ? cluster.canonicalName
                : l10n.expensesImportClustersNoCanonical,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: colors.ink,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Wrap(
            spacing: HoomiSpacing.sm,
            runSpacing: 4,
            children: [
              HoomiMetaChip(
                icon: Icons.people_outline,
                label:
                    '${cluster.memberCount} ${l10n.expensesImportClustersMembers}',
              ),
              HoomiMetaChip(
                icon: Icons.receipt_long_outlined,
                label: l10n.expensesImportClustersTransactions(
                  cluster.transactionCount,
                ),
              ),
              HoomiMetaChip(
                icon: Icons.flag_outlined,
                label: _clusterStatusLabel(cluster.status, l10n),
              ),
            ],
          ),
          if (cluster.sampleMerchants.isNotEmpty) ...[
            const SizedBox(height: HoomiSpacing.xs),
            Wrap(
              spacing: 4,
              runSpacing: 4,
              children: cluster.sampleMerchants
                  .take(5)
                  .map((s) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: colors.surface,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        s,
                        style: TextStyle(
                          fontSize: 11,
                          fontFamily: 'monospace',
                          color: colors.ink,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    );
                  })
                  .toList(growable: false),
            ),
          ],
          if (cluster.status == 'pending') ...[
            const SizedBox(height: HoomiSpacing.sm),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: isBusy ? null : () => _onReject(context, ref),
                  child: Text(l10n.expensesImportClustersReject),
                ),
                const SizedBox(width: HoomiSpacing.xs),
                FilledButton(
                  onPressed: isBusy ? null : () => _onAccept(context, ref),
                  child: Text(l10n.expensesImportClustersAccept),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _onAccept(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final accepted = await showDialog<(String, String?)>(
      context: context,
      builder: (ctx) => _ClusterAcceptDialog(cluster: cluster),
    );
    if (accepted == null) return;
    final result = await ref
        .read(clusterActionControllerProvider.notifier)
        .accept(
          cluster.id,
          canonicalName: accepted.$1,
          categoryId: accepted.$2,
        );
    if (result != null) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesImportClusterAcceptSuccess)),
      );
      await ref.read(clustersListControllerProvider.notifier).load();
      await ref.read(normalizationRulesControllerProvider.notifier).load();
    } else {
      final err = ref.read(clusterActionControllerProvider).lastError;
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            err == null
                ? l10n.commonActionFailed
                : userErrorMessage(err, l10n.commonActionFailed),
          ),
        ),
      );
    }
  }

  Future<void> _onReject(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final result = await ref
        .read(clusterActionControllerProvider.notifier)
        .reject(cluster.id);
    if (result != null) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesImportClusterRejectSuccess)),
      );
      await ref.read(clustersListControllerProvider.notifier).load();
    } else {
      final err = ref.read(clusterActionControllerProvider).lastError;
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            err == null
                ? l10n.commonActionFailed
                : userErrorMessage(err, l10n.commonActionFailed),
          ),
        ),
      );
    }
  }
}

class _ClusterAcceptDialog extends ConsumerStatefulWidget {
  const _ClusterAcceptDialog({required this.cluster});

  final MerchantClusterOut cluster;

  @override
  ConsumerState<_ClusterAcceptDialog> createState() =>
      _ClusterAcceptDialogState();
}

class _ClusterAcceptDialogState extends ConsumerState<_ClusterAcceptDialog> {
  late final TextEditingController _nameCtrl = TextEditingController(
    text: widget.cluster.canonicalName,
  );
  String? _categoryId;
  String? _nameError;

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    final name = _nameCtrl.text.trim();
    if (name.isEmpty) {
      setState(
        () => _nameError = AppLocalizations.of(
          context,
        )!.expensesClusterAcceptCanonicalNameRequired,
      );
      return;
    }
    Navigator.of(context).pop((name, _categoryId));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final categories = ref.watch(categoryListControllerProvider).categories;
    return AlertDialog(
      title: Text(l10n.expensesClusterAcceptTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nameCtrl,
              autofocus: true,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _submit(),
              decoration: InputDecoration(
                labelText: l10n.expensesClusterAcceptCanonicalNameLabel,
                errorText: _nameError,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            DropdownButtonFormField<String?>(
              initialValue: _categoryId,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: l10n.expensesClusterAcceptCategoryLabel,
                border: const OutlineInputBorder(),
              ),
              items: [
                const DropdownMenuItem<String?>(value: null, child: Text('—')),
                for (final c in categories)
                  DropdownMenuItem<String?>(
                    value: c.id,
                    child: Text(c.name, overflow: TextOverflow.ellipsis),
                  ),
              ],
              onChanged: (v) => setState(() => _categoryId = v),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.commonCancel),
        ),
        FilledButton(
          onPressed: _submit,
          child: Text(l10n.expensesImportClustersAccept),
        ),
      ],
    );
  }
}

class _NormalizationRulesSection extends ConsumerWidget {
  const _NormalizationRulesSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(normalizationRulesControllerProvider);
    final controller = ref.read(normalizationRulesControllerProvider.notifier);

    return HoomiOneUiFocusBlock(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.expensesImportNormalizationRulesHeading,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: colors.ink,
                  ),
                ),
              ),
              Flexible(
                child: Text(
                  l10n.expensesNormalizationRulesActiveToggle,
                  style: TextStyle(fontSize: 13, color: colors.inkMuted),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Switch(value: state.active, onChanged: controller.setActive),
            ],
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            l10n.expensesImportNormalizationRulesDescription,
            style: TextStyle(fontSize: 13, color: colors.inkMuted),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          if (state.status == NormalizationRulesStatus.loading)
            const Padding(
              padding: EdgeInsets.all(HoomiSpacing.lg),
              child: LoadingView(),
            )
          else if (state.status == NormalizationRulesStatus.error)
            ErrorView(
              message: l10n.expensesImportNormalizationRulesLoadError,
              onRetry: () => controller.load(),
            )
          else if (state.rules.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
              child: Text(
                l10n.expensesImportNormalizationRulesEmpty,
                style: TextStyle(fontSize: 14, color: colors.inkMuted),
                textAlign: TextAlign.center,
              ),
            )
          else
            HoomiDataTable(
              columns: [
                DataColumn(
                  label: Text(l10n.expensesNormalizationRulesColPattern),
                ),
                DataColumn(
                  label: Text(l10n.expensesNormalizationRulesColReplacement),
                ),
                DataColumn(
                  label: Text(l10n.expensesNormalizationRulesColTarget),
                ),
              ],
              rows: [
                for (final r in state.rules)
                  DataRow(
                    cells: [
                      DataCell(
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 220),
                          child: Text(
                            r.pattern.isEmpty ? '—' : r.pattern.join(', '),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                      DataCell(Text(r.replacement)),
                      DataCell(Text(r.targetField)),
                    ],
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
