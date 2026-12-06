import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/hoomi_data_table.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/meta_chip.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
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
  'moneylover',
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
  final ext = name.substring(dot + 1).toLowerCase();
  // Money Lover exports are plain CSV, told apart only by their file name.
  if (ext == 'csv' && _moneyLoverName.hasMatch(name)) return 'moneylover';
  return _extensionFormats[ext];
}

final RegExp _moneyLoverName = RegExp(
  r'money[\s_-]*lover',
  caseSensitive: false,
);

/// Whether [name] has an extension the backend importers can read.
bool expensesImportSupportsFilename(String name) {
  final dot = name.lastIndexOf('.');
  if (dot < 0 || dot == name.length - 1) return false;
  return _extensionFormats.containsKey(name.substring(dot + 1).toLowerCase());
}

String _formatLabel(String fmt, AppLocalizations l10n) => switch (fmt) {
  'csv-default' => l10n.expensesImportFormatCsvDefault,
  'moneylover' => 'Money Lover',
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

  /// Importer key preselected in the format dropdown (e.g. `moneylover` from
  /// the import hub). A picked file's extension may still refine it.
  final String? initialFormat;

  const ExpensesImportScreen({
    super.key,
    this.showAppBar = false,
    this.initialFormat,
  });

  @override
  ConsumerState<ExpensesImportScreen> createState() =>
      _ExpensesImportScreenState();
}

class _ExpensesImportScreenState extends ConsumerState<ExpensesImportScreen> {
  late String? _format = kExpensesImportFormats.contains(widget.initialFormat)
      ? widget.initialFormat
      : null;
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
    final PlatformFile? picked;
    try {
      // FileType.any + our own extension check: custom extension filters
      // silently hide OFX/QIF files on Android (no registered MIME type).
      picked = await FilePicker.pickFile(type: FileType.any);
    } on PlatformException catch (_) {
      if (!mounted) return;
      setState(() => _errorMessage = l10n.expensesImportFileReadError);
      return;
    }
    if (!mounted || picked == null) return;
    final f = picked;
    final size = await f.length() ?? 0;
    if (!mounted) return;
    String? error;
    if (!expensesImportSupportsFilename(f.name)) {
      error = l10n.expensesImportUnsupportedFile;
    } else if (f.path == null) {
      error = l10n.expensesImportFileReadError;
    } else if (size <= 0) {
      error = l10n.expensesImportFileEmpty;
    } else if (size > kExpensesImportMaxBytes) {
      error = l10n.expensesImportFileTooLarge(35);
    }
    setState(() {
      _preview = null;
      _errorMessage = error;
      if (error != null) return;
      _pickedFilename = f.name;
      _pickedPath = f.path;
      _pickedSize = size;
      final detected = expensesImportFormatForFilename(f.name);
      // A plain .csv keeps a preset Money Lover / Firefly III format.
      _format =
          (_format == 'moneylover' || _format == 'firefly') &&
              detected == 'csv-default'
          ? _format
          : detected ?? _format;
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
      await SharePlus.instance.share(
        ShareParams(
          files: [
            XFile(
              file.path,
              mimeType: 'text/csv',
              name: 'expenses_import_template.csv',
            ),
          ],
          subject: l10n.expensesImportTitle,
        ),
      );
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

    final g = context.glass;

    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (widget.showAppBar) shellTopBar(context),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(
                16,
                widget.showAppBar ? 0 : 12 + MediaQuery.paddingOf(context).top,
                16,
                0,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: BigTitle(
                      title: l10n.expensesImportTitle,
                      subtitle: l10n.expensesImportSubtitle,
                      module: HoomiModule.expenses,
                    ),
                  ),
                  HIconButton(
                    icon: Icons.download_rounded,
                    label: l10n.expensesImportTemplateDownload,
                    onPressed: _downloadTemplate,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TabBar(
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                labelColor: g.ink,
                unselectedLabelColor: g.inkSoft,
                labelStyle: hText(context, 15, weight: FontWeight.w800),
                unselectedLabelStyle: hText(
                  context,
                  15,
                  weight: FontWeight.w600,
                ),
                indicatorColor: g.accent,
                dividerColor: g.hair,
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
    final g = context.glass;
    final hint = hText(context, 14, color: g.inkSoft);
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
                  Text(l10n.expensesImportPickFileHint, style: hint),
                  const SizedBox(height: HoomiSpacing.sm),
                  Wrap(
                    spacing: HoomiSpacing.sm,
                    runSpacing: HoomiSpacing.xs,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      HButton(
                        icon: Icons.upload_file_outlined,
                        label: hasFile
                            ? l10n.expensesImportChangeFile
                            : l10n.expensesImportPickFile,
                        onPressed: busy ? null : onPickFile,
                      ),
                      HButton.ghost(
                        icon: Icons.description_outlined,
                        label: l10n.expensesImportTemplateDownload,
                        onPressed: onDownloadTemplate,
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
                          color: g.inkMuted,
                        ),
                        const SizedBox(width: HoomiSpacing.xs),
                        Expanded(
                          child: Text(
                            pickedFilename!,
                            style: hText(context, 14, weight: FontWeight.w700),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: HoomiSpacing.xs),
                        Text(
                          _formatBytes(pickedSize),
                          style: hText(context, 12, color: g.inkMuted),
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
                      style: hint,
                    ),
                  if (previewing)
                    const Padding(
                      padding: EdgeInsets.all(HoomiSpacing.lg),
                      child: LoadingView(),
                    ),
                  if (preview != null && previewRows == 0)
                    Text(
                      l10n.expensesImportPreviewNoRows,
                      style: hText(context, 14, color: g.warn.fg),
                    ),
                  if (preview != null && previewRows > 0)
                    _PreviewTable(preview: preview!),
                  const SizedBox(height: HoomiSpacing.sm),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: HButton.tonal(
                      icon: Icons.preview_outlined,
                      label: l10n.expensesImportRunPreview,
                      onPressed: ready && !busy ? onRunPreview : null,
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
                  Text(l10n.expensesImportStepImportHint, style: hint),
                  const SizedBox(height: HoomiSpacing.sm),
                  HButton(
                    key: const Key('importConfirmButton'),
                    full: true,
                    icon: Icons.download_done_outlined,
                    loading: enqueuing,
                    label: previewRows > 0
                        ? l10n.expensesImportRunConfirmCount(previewRows)
                        : l10n.expensesImportRunConfirm,
                    // Import only after a successful, non-empty preview of the
                    // current file/account/format (the preview is cleared
                    // whenever one of them changes).
                    onPressed: ready && previewRows > 0 && !busy
                        ? onEnqueueImport
                        : null,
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
    final g = context.glass;
    final tone = done ? g.ok : g.modTone(HoomiModule.expenses.hue);
    return HoomiOneUiFocusBlock(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: tone.bg,
                  shape: BoxShape.circle,
                ),
                child: done
                    ? Icon(Icons.check_rounded, size: 16, color: tone.fg)
                    : Text(
                        '$step',
                        style: hText(
                          context,
                          13,
                          weight: FontWeight.w800,
                          color: tone.fg,
                        ),
                      ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Text(
                  title,
                  style: hText(context, 16, weight: FontWeight.w800),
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
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    // HBanner look (danger tone) with a dismiss button.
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
          color: g.danger.bg,
          borderRadius: BorderRadius.circular(g.radius),
        ),
        child: Row(
          children: [
            Icon(Icons.error_rounded, color: g.danger.fg, size: 22),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(
              child: Text(
                message,
                style: hText(
                  context,
                  14,
                  weight: FontWeight.w600,
                  color: g.danger.fg,
                ),
              ),
            ),
            HIconButton(
              icon: Icons.close_rounded,
              label: l10n.commonClose,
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
    final g = context.glass;
    if (state.status == AccountListStatus.error && accounts.isEmpty) {
      return Row(
        children: [
          Expanded(
            child: Text(
              l10n.expensesImportAccountsLoadError,
              style: hText(context, 14, color: g.danger.fg),
            ),
          ),
          HButton.ghost(
            small: true,
            label: l10n.commonRetry,
            onPressed: onRetry,
          ),
        ],
      );
    }
    final loading =
        state.status == AccountListStatus.loading ||
        state.status == AccountListStatus.initial;
    if (!loading && accounts.isEmpty) {
      return Text(
        l10n.expensesImportNoAccounts,
        style: hText(context, 14, color: g.warn.fg),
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
          HButton.glass(
            full: true,
            icon: Icons.history_rounded,
            label: l10n.expensesImportViewBatches,
            onPressed: () => DefaultTabController.of(context).animateTo(1),
          ),
        const SizedBox(height: HoomiSpacing.xs),
        HButton.ghost(
          full: true,
          label: terminal
              ? l10n.expensesImportAnother
              : l10n.expensesImportDismiss,
          onPressed: onReset,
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
    final g = context.glass;
    final locale = Localizations.localeOf(context).toString();
    final dateFmt = DateFormat.yMMMd(locale);
    // Design sign (`eur(n, sign)`): U+2212 minus for money out, + for in.
    String signed(num minor, String currency) {
      final text = formatExpensesMoney(
        context,
        minor.abs() / 100,
        currency: currency,
      );
      return minor < 0 ? '\u2212$text' : (minor > 0 ? '+$text' : text);
    }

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
            style: hText(
              context,
              13,
              weight: FontWeight.w700,
              color: g.inkSoft,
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
                      signed(r.amount, r.currency),
                      style: TextStyle(
                        color: r.amount < 0 ? g.danger.fg : g.ok.fg,
                        fontWeight: FontWeight.w700,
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
    final g = context.glass;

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
                                HPill(
                                  icon: Icons.check_rounded,
                                  label:
                                      l10n.expensesImportBatchStatusCompleted,
                                  tone: HTone.ok,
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
                              style: hText(context, 14, color: g.inkSoft),
                            ),
                            if (b.notes.isNotEmpty)
                              Text(
                                b.notes,
                                style: hText(context, 13, color: g.inkMuted),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(width: HoomiSpacing.sm),
                      HIconButton(
                        icon: Icons.undo_rounded,
                        label: l10n.expensesImportRollback,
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
    final saved = await showGlassSheet<bool>(
      context,
      title: rule == null
          ? l10n.expensesImportRuleNew
          : l10n.expensesImportRuleEdit,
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
    final g = context.glass;

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: HFab(
        label: l10n.expensesImportRuleNew,
        onPressed: () => _openRuleSheet(context, ref),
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
                              style: hText(context, 14, color: g.inkSoft),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: HoomiSpacing.sm),
                      HIconButton(
                        icon: Icons.edit_rounded,
                        label: l10n.expensesImportRuleEdit,
                        onPressed: () => _openRuleSheet(context, ref, r),
                      ),
                      const SizedBox(width: 4),
                      HIconButton(
                        icon: Icons.delete_rounded,
                        label: l10n.expensesImportRuleDelete,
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
    final g = context.glass;
    final categories = ref.watch(categoryListControllerProvider).categories;
    final categoryValue = categories.any((c) => c.id == _categoryId)
        ? _categoryId
        : null;

    // Inside a glass sheet: it scrolls and owns the title, so this is a
    // plain form column.
    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.expensesImportRuleFormDescription,
            style: hText(context, 14, color: g.inkSoft),
          ),
          const SizedBox(height: HoomiSpacing.md),
          TextFormField(
            controller: _payeeController,
            autofocus: widget.rule == null,
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(
              labelText: l10n.expensesImportRulePatternLabel,
              hintText: l10n.expensesImportRulePatternHint,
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
          const SizedBox(height: HoomiSpacing.sm),
          TextFormField(
            controller: _priorityController,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) => _submit(),
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(
              labelText: l10n.expensesImportRulePriorityLabel,
              helperText: l10n.expensesImportRulePriorityHelper,
            ),
          ),
          if (_error != null) ...[
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              _error!,
              style: hText(
                context,
                14,
                weight: FontWeight.w600,
                color: g.danger.fg,
              ),
            ),
          ],
          const SizedBox(height: HoomiSpacing.lg),
          HButton(
            full: true,
            label: l10n.expensesImportRuleSave,
            loading: _busy,
            onPressed: _busy ? null : _submit,
          ),
          const SizedBox(height: HoomiSpacing.sm),
          HButton.glass(
            full: true,
            label: l10n.expensesImportRuleCancel,
            onPressed: () => Navigator.of(context).pop(false),
          ),
        ],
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
    final g = context.glass;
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
                  style: hText(context, 17, weight: FontWeight.w800),
                ),
              ),
              HIconButton(
                icon: Icons.refresh_rounded,
                label: l10n.expensesExchangeRateRefreshCta,
                onPressed: () => controller.load(),
              ),
            ],
          ),
          Text(
            l10n.expensesImportClustersDescription,
            style: hText(context, 14, color: g.inkSoft),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final s in const ['pending', 'accepted', 'rejected'])
                HChip(
                  label: _clusterStatusLabel(s, l10n),
                  selected: state.statusFilter == s,
                  onTap: () => controller.setStatusFilter(s),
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
    final g = context.glass;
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
          style: hText(context, 15, color: g.inkSoft),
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
            style: hText(context, 16, weight: FontWeight.w700),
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
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final m in cluster.sampleMerchants.take(5))
                  HPill(label: m),
              ],
            ),
          ],
          if (cluster.status == 'pending') ...[
            const SizedBox(height: HoomiSpacing.sm),
            Wrap(
              alignment: WrapAlignment.end,
              spacing: 8,
              runSpacing: 8,
              children: [
                HButton.glass(
                  small: true,
                  label: l10n.expensesImportClustersReject,
                  onPressed: isBusy ? null : () => _onReject(context, ref),
                ),
                HButton(
                  small: true,
                  icon: Icons.check_rounded,
                  label: l10n.expensesImportClustersAccept,
                  loading: isBusy,
                  onPressed: isBusy ? null : () => _onAccept(context, ref),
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
    final accepted = await showGlassSheet<(String, String?)>(
      context,
      title: l10n.expensesClusterAcceptTitle,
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
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _nameCtrl,
          autofocus: true,
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => _submit(),
          decoration: InputDecoration(
            labelText: l10n.expensesClusterAcceptCanonicalNameLabel,
            errorText: _nameError,
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        DropdownButtonFormField<String?>(
          initialValue: _categoryId,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: l10n.expensesClusterAcceptCategoryLabel,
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
        const SizedBox(height: HoomiSpacing.lg),
        HButton(
          full: true,
          label: l10n.expensesImportClustersAccept,
          onPressed: _submit,
        ),
        const SizedBox(height: HoomiSpacing.sm),
        HButton.ghost(
          full: true,
          label: l10n.commonCancel,
          onPressed: () => Navigator.of(context).pop(),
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
    final g = context.glass;
    final state = ref.watch(normalizationRulesControllerProvider);
    final controller = ref.read(normalizationRulesControllerProvider.notifier);

    return HoomiOneUiFocusBlock(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.expensesImportNormalizationRulesHeading,
            style: hText(context, 17, weight: FontWeight.w800),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            l10n.expensesImportNormalizationRulesDescription,
            style: hText(context, 14, color: g.inkSoft),
          ),
          // The whole row toggles (label + switch).
          HRow(
            title: Text(l10n.expensesNormalizationRulesActiveToggle),
            onTap: () => controller.setActive(!state.active),
            trailing: HToggle(
              value: state.active,
              onChanged: controller.setActive,
              semanticLabel: l10n.expensesNormalizationRulesActiveToggle,
            ),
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
                style: hText(context, 15, color: g.inkSoft),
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
