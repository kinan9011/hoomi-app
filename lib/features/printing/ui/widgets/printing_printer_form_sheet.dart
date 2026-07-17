import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/printing_printer_detail_controller.dart';
import '../../data/printing_printers_controller.dart';
import '../../data/printing_spools_controller.dart';
import '../../data/printing_repository.dart';
import '../../models/printing_models.dart';

/// Modal bottom sheet for creating or editing a Klipper/Moonraker printer.
///
/// Implements:
/// - Three-state apiKey picker (divergence #5): Keep / Set new / Clear.
/// - Explicit `clearActiveSpool: true` flag (divergence #6) for the
///   "Unassign" button.
/// - Restart banner shown only in edit mode (divergence #7+#19).
/// - Inline "Test connection" probe via POST /printers/test (divergence #4).
enum _ApiKeyMode { keep, set, clear }

class PrintingPrinterFormSheet extends ConsumerStatefulWidget {
  const PrintingPrinterFormSheet({super.key, this.existing});

  final PrinterOut? existing;

  @override
  ConsumerState<PrintingPrinterFormSheet> createState() =>
      _PrintingPrinterFormSheetState();
}

class _PrintingPrinterFormSheetState
    extends ConsumerState<PrintingPrinterFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _urlCtrl;
  late final TextEditingController _apiKeyCtrl;

  _ApiKeyMode _apiKeyMode = _ApiKeyMode.keep;
  String? _activeSpoolId;
  String? _activeSpoolName;
  bool _unassignRequested = false;
  late bool _enabled;
  bool _submitting = false;
  bool _testing = false;

  bool get _isEditing => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _nameCtrl = TextEditingController(text: e?.name ?? '');
    _urlCtrl = TextEditingController(text: e?.moonrakerUrl ?? '');
    _apiKeyCtrl = TextEditingController();
    _apiKeyMode = _ApiKeyMode.keep;
    _activeSpoolId = e?.activeSpoolId;
    _activeSpoolName = e?.activeSpoolName.isEmpty == false
        ? e?.activeSpoolName
        : null;
    _enabled = e?.enabled ?? true;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _urlCtrl.dispose();
    _apiKeyCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.92,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: colors.bgRaised,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(HoomiSpacing.radiusXl),
            ),
          ),
          child: SingleChildScrollView(
            controller: scrollController,
            padding: EdgeInsets.only(
              left: HoomiSpacing.md,
              right: HoomiSpacing.md,
              top: HoomiSpacing.md,
              bottom:
                  MediaQuery.of(context).viewInsets.bottom + HoomiSpacing.md,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Container(
                      width: 36,
                      height: 4,
                      decoration: BoxDecoration(
                        color: colors.inkMuted,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  Text(
                    _isEditing
                        ? l10n.printingPrinterFormEditTitle
                        : l10n.printingPrinterFormCreateTitle,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: colors.ink,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  if (_isEditing) ...[
                    _RestartBanner(message: l10n.printingPrinterRestartBanner),
                    const SizedBox(height: HoomiSpacing.md),
                  ],
                  TextFormField(
                    controller: _nameCtrl,
                    decoration: InputDecoration(
                      labelText: l10n.printingPrinterFieldName,
                      border: const OutlineInputBorder(),
                    ),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? l10n.printingPrinterNameRequired
                        : null,
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  TextFormField(
                    controller: _urlCtrl,
                    decoration: InputDecoration(
                      labelText: l10n.printingPrinterFieldUrl,
                      hintText: 'http://voron.local:7125',
                      border: const OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.url,
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return l10n.printingPrinterUrlRequired;
                      }
                      final t = v.trim();
                      // Accept any URL scheme: http(s):// and ws(s)://. The
                      // backend normalizes ws/wss to ws internally; the UI
                      // keeps the user's literal form.
                      if (!t.startsWith('http://') &&
                          !t.startsWith('https://') &&
                          !t.startsWith('ws://') &&
                          !t.startsWith('wss://')) {
                        return l10n.invalidServerUrlError;
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  if (_isEditing)
                    _buildApiKeyPicker(l10n, colors)
                  else
                    TextFormField(
                      controller: _apiKeyCtrl,
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: l10n.printingPrinterFieldApiKey,
                        hintText: l10n.printingPrinterApiKeySetHint,
                        border: const OutlineInputBorder(),
                      ),
                    ),
                  if (_isEditing && _apiKeyMode == _ApiKeyMode.set) ...[
                    const SizedBox(height: HoomiSpacing.sm),
                    TextFormField(
                      controller: _apiKeyCtrl,
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: l10n.printingPrinterFieldApiKey,
                        hintText: l10n.printingPrinterApiKeySetHint,
                        border: const OutlineInputBorder(),
                      ),
                    ),
                  ],
                  const SizedBox(height: HoomiSpacing.md),
                  _buildActiveSpoolSection(l10n, colors),
                  const SizedBox(height: HoomiSpacing.md),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(l10n.printingPrinterToggleMonitoring),
                    value: _enabled,
                    onChanged: (v) => setState(() => _enabled = v),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          icon: _testing
                              ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.wifi_tethering),
                          label: Text(l10n.printingPrinterTestConnectionButton),
                          onPressed: _testing
                              ? null
                              : () => _onTestConnection(l10n),
                        ),
                      ),
                      const SizedBox(width: HoomiSpacing.sm),
                      Expanded(
                        child: FilledButton(
                          onPressed: _submitting ? null : _onSubmit,
                          child: _submitting
                              ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : Text(l10n.save),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // ─── API key picker (divergence #5) ───────────────────────────────────────

  Widget _buildApiKeyPicker(AppLocalizations l10n, HoomiColors colors) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.printingPrinterFieldApiKey,
          style: Theme.of(
            context,
          ).textTheme.labelMedium?.copyWith(color: colors.inkMuted),
        ),
        const SizedBox(height: HoomiSpacing.xs),
        SegmentedButton<_ApiKeyMode>(
          segments: [
            ButtonSegment(
              value: _ApiKeyMode.keep,
              label: Text(l10n.printingPrinterApiKeyKeep),
            ),
            ButtonSegment(
              value: _ApiKeyMode.set,
              label: Text(l10n.printingPrinterApiKeySet),
            ),
            ButtonSegment(
              value: _ApiKeyMode.clear,
              label: Text(l10n.printingPrinterApiKeyClear),
            ),
          ],
          selected: {_apiKeyMode},
          onSelectionChanged: (sel) async {
            final next = sel.first;
            if (next == _ApiKeyMode.clear &&
                widget.existing?.hasApiKey == true) {
              final ok = await _confirmClearApiKey(l10n);
              if (!ok) return;
            }
            setState(() => _apiKeyMode = next);
          },
        ),
      ],
    );
  }

  Future<bool> _confirmClearApiKey(AppLocalizations l10n) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.printingPrinterApiKeyClearConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.printingPrinterApiKeyClear),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  // ─── Active spool picker (divergence #6) ──────────────────────────────────

  Widget _buildActiveSpoolSection(AppLocalizations l10n, HoomiColors colors) {
    final showUnassign = _activeSpoolId != null || _unassignRequested;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.printingPrinterFieldActiveSpool,
          style: Theme.of(
            context,
          ).textTheme.labelMedium?.copyWith(color: colors.inkMuted),
        ),
        const SizedBox(height: HoomiSpacing.xs),
        Container(
          padding: const EdgeInsets.all(HoomiSpacing.sm),
          decoration: BoxDecoration(
            color: colors.surface,
            border: Border.all(color: colors.hairline),
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
          ),
          child: Text(
            _unassignRequested
                ? l10n.printingPrinterNoActiveSpool
                : (_activeSpoolName ??
                      (_activeSpoolId ?? l10n.printingPrinterNoActiveSpool)),
          ),
        ),
        const SizedBox(height: HoomiSpacing.xs),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                icon: const Icon(Icons.inbox_outlined),
                label: Text(l10n.printingPrinterPickSpool),
                onPressed: () => _openSpoolPicker(l10n),
              ),
            ),
            const SizedBox(width: HoomiSpacing.sm),
            if (showUnassign)
              Expanded(
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.link_off),
                  label: Text(l10n.printingPrinterUnassignSpool),
                  onPressed: () => _onUnassign(l10n),
                ),
              ),
          ],
        ),
      ],
    );
  }

  Future<void> _openSpoolPicker(AppLocalizations l10n) async {
    // Ensure the spools list is loaded; ignore-cancel.
    final spoolsState = ref.read(printingSpoolsControllerProvider);
    if (spoolsState.allSpools.isEmpty &&
        spoolsState.status != PrintingSpoolsStatus.loaded) {
      // Trigger a non-blocking fetch — the dialog will read whichever
      // state we land on by the time the user makes a choice.
      await ref.read(printingSpoolsControllerProvider.notifier).refresh();
    }
    if (!mounted) return;
    final spools = ref.read(printingSpoolsControllerProvider).allSpools;
    if (!context.mounted) return;

    final picked = await showDialog<SpoolOut?>(
      context: context,
      builder: (dialogContext) {
        return SimpleDialog(
          title: Text(l10n.printingPrinterPickSpool),
          children: spools.isEmpty
              ? [
                  Padding(
                    padding: const EdgeInsets.all(HoomiSpacing.md),
                    child: Text(l10n.printingPrinterNoSpoolsAvailable),
                  ),
                ]
              : spools
                    .map(
                      (s) => SimpleDialogOption(
                        onPressed: () => Navigator.of(dialogContext).pop(s),
                        child: Text(
                          s.lotNumber?.isNotEmpty == true
                              ? '#${s.lotNumber}'
                              : s.id,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    )
                    .toList(),
        );
      },
    );

    if (picked != null) {
      setState(() {
        _activeSpoolId = picked.id;
        _activeSpoolName = picked.lotNumber ?? picked.id;
        _unassignRequested = false;
      });
    }
  }

  Future<void> _onUnassign(AppLocalizations l10n) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.printingPrinterUnassignSpool),
        content: Text(l10n.printingPrinterUnassignSpoolConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.printingPrinterUnassignSpool),
          ),
        ],
      ),
    );
    if (ok != true) return;
    setState(() {
      _unassignRequested = true;
      _activeSpoolId = null;
      _activeSpoolName = null;
    });
  }

  // ─── Test connection (divergence #4) ──────────────────────────────────────

  Future<void> _onTestConnection(AppLocalizations l10n) async {
    final url = _urlCtrl.text.trim();
    if (url.isEmpty) return;

    // SSRF preflight (divergence #4): reject loopback / link-local hosts
    // before hitting the backend, which would otherwise SSRF itself.
    final rejection = _ssrfPreflightRejection(url);
    if (rejection != null) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(rejection)));
      return;
    }

    final apiKey = _apiKeyMode == _ApiKeyMode.set
        ? _apiKeyCtrl.text.trim()
        : null;
    setState(() => _testing = true);
    try {
      final repo = ref.read(printingRepositoryProvider);
      final result = await repo.testPrinterConnection(url: url, apiKey: apiKey);
      if (!mounted) return;
      // divergence #4: success=false with HTTP 200 is a failure. Show the
      // verbatim message in a snackbar.
      final msg = result.success
          ? (result.version.isEmpty
                ? l10n.printingPrinterTestSuccessNoVersion
                : l10n.printingPrinterTestSuccess(result.version))
          : '${l10n.printingPrinterTestFailure}: ${result.message}';
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(msg)));
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_printerErrorMessage(l10n, error))),
      );
    } finally {
      if (mounted) setState(() => _testing = false);
    }
  }

  // ─── Save ─────────────────────────────────────────────────────────────────

  Future<void> _onSubmit() async {
    if (!_formKey.currentState!.validate()) return;
    final l10n = AppLocalizations.of(context)!;

    setState(() => _submitting = true);
    try {
      if (_isEditing) {
        final update = PrinterUpdate(
          name: _nameCtrl.text.trim(),
          moonrakerUrl: _urlCtrl.text.trim(),
          apiKey: _apiKeyMode == _ApiKeyMode.set ? _apiKeyCtrl.text.trim() : '',
          clearApiKey: _apiKeyMode == _ApiKeyMode.clear,
          activeSpoolId: _activeSpoolId,
          clearActiveSpool: _unassignRequested,
          enabled: _enabled,
        );
        final notifier = ref.read(
          printingPrinterDetailControllerProvider(widget.existing!.id).notifier,
        );
        await notifier.update(update);
      } else {
        final create = PrinterCreate(
          name: _nameCtrl.text.trim(),
          moonrakerUrl: _urlCtrl.text.trim(),
          apiKey: _apiKeyCtrl.text.trim(),
          activeSpoolId: _unassignRequested ? null : _activeSpoolId,
        );
        await ref
            .read(printingPrintersControllerProvider.notifier)
            // printerCreateToJson (called by the repository) omits empty
            // apiKey so the backend stores no key on create.
            .createPrinter(create);
      }
      if (!mounted) return;
      // Capture the parent ScaffoldMessenger before pop — sheet's own
      // context is gone once we pop.
      final messenger = ScaffoldMessenger.of(context);
      final successMsg = _isEditing
          ? l10n.printingPrinterUpdatedSnackbar
          : l10n.printingPrinterCreatedSnackbar;
      Navigator.of(context).pop();
      messenger
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(successMsg)));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.printingPrinterSaveErrorSnackbar)),
      );
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }
}

// ─── Internal: restart banner (divergence #7+#19) ─────────────────────────────

String _printerErrorMessage(AppLocalizations l10n, Object? error) {
  if (error is AppException) {
    return error.message;
  }
  return l10n.printingPrinterSaveErrorSnackbar;
}

/// Returns a localized rejection message if [url] targets a loopback or
/// link-local host (per divergence #4). Returns null if the URL is safe
/// to probe. Hostname comparisons are case-insensitive.
String? _ssrfPreflightRejection(String url) {
  final uri = Uri.tryParse(url);
  if (uri == null) return null;
  final host = uri.host;
  if (host.isEmpty) return null;
  final lower = host.toLowerCase();

  // Plain 'localhost' and any *.localhost subdomain (RFC 6761).
  if (lower == 'localhost' || lower.endsWith('.localhost')) {
    return 'Cannot test a printer on a loopback or link-local address';
  }

  // IPv4 literals — parse and inspect the first octet / ranges.
  final ipv4 = _parseIpv4(lower);
  if (ipv4 != null) {
    final a = ipv4[0];
    final b = ipv4[1];
    // 127.0.0.0/8 — loopback.
    if (a == 127) {
      return 'Cannot test a printer on a loopback or link-local address';
    }
    // 169.254.0.0/16 — link-local (includes 169.254.169.254 cloud metadata).
    if (a == 169 && b == 254) {
      return 'Cannot test a printer on a loopback or link-local address';
    }
  }

  // IPv6 — strip brackets if present.
  if (lower.startsWith('[') && lower.endsWith(']')) {
    final inner = lower.substring(1, lower.length - 1);
    if (inner == '::1' || inner == '::') {
      return 'Cannot test a printer on a loopback or link-local address';
    }
    // fe80::/10 — link-local IPv6.
    if (inner.startsWith('fe8') ||
        inner.startsWith('fe9') ||
        inner.startsWith('fea') ||
        inner.startsWith('feb')) {
      return 'Cannot test a printer on a loopback or link-local address';
    }
  }
  if (lower == '::1') {
    return 'Cannot test a printer on a loopback or link-local address';
  }

  return null;
}

/// Parses an IPv4 dotted-quad into four octets, or null on malformed input.
List<int>? _parseIpv4(String s) {
  final parts = s.split('.');
  if (parts.length != 4) return null;
  final out = <int>[];
  for (final p in parts) {
    if (p.isEmpty || p.length > 3) return null;
    final n = int.tryParse(p);
    if (n == null || n < 0 || n > 255) return null;
    out.add(n);
  }
  return out;
}

class _RestartBanner extends StatelessWidget {
  const _RestartBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.sm),
      decoration: BoxDecoration(
        color: colors.warning.withValues(alpha: 0.15),
        border: Border.all(color: colors.warning),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
      ),
      child: Row(
        children: [
          Icon(Icons.warning_amber_rounded, color: colors.warning),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Text(message, style: Theme.of(context).textTheme.bodySmall),
          ),
        ],
      ),
    );
  }
}
