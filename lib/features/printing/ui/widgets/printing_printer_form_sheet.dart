import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/printing_printer_detail_controller.dart';
import '../../data/printing_printers_controller.dart';
import '../../data/printing_repository.dart';
import '../../models/printing_models.dart';
import 'printing_spool_picker_sheet.dart';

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
  late final TextEditingController _serialCtrl;

  late PrinterKind _kind;
  // Server-side 422 messages, shown inline until the field is edited.
  String? _serialError;
  String? _urlError;
  String? _kindError;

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
    _serialCtrl = TextEditingController(text: e?.deviceSerial ?? '');
    _kind = e?.kind ?? PrinterKind.moonraker;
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
    _serialCtrl.dispose();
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
        // Material, not a coloured Container: the SwitchListTile below paints
        // its ink on the nearest Material (Flutter 3.47 asserts otherwise).
        return Material(
          color: colors.bgRaised,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(HoomiSpacing.radiusXl),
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
                    inputFormatters: [LengthLimitingTextInputFormatter(255)],
                    decoration: InputDecoration(
                      labelText: l10n.printingPrinterFieldName,
                      border: const OutlineInputBorder(),
                    ),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? l10n.printingPrinterNameRequired
                        : null,
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  DropdownButtonFormField<PrinterKind>(
                    initialValue: _kind,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: l10n.printingPrinterFieldKind,
                      errorText: _kindError,
                      border: const OutlineInputBorder(),
                    ),
                    items: [
                      for (final k in PrinterKind.values)
                        DropdownMenuItem(
                          value: k,
                          child: Text(printingPrinterKindLabel(l10n, k)),
                        ),
                    ],
                    onChanged: (k) {
                      if (k == null) return;
                      setState(() {
                        _kind = k;
                        _kindError = null;
                        _urlError = null;
                        _serialError = null;
                      });
                    },
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  TextFormField(
                    controller: _urlCtrl,
                    decoration: InputDecoration(
                      labelText: _kindUsesUrl
                          ? l10n.printingPrinterFieldUrl
                          : l10n.printingPrinterFieldAddress,
                      hintText: switch (_kind) {
                        PrinterKind.moonraker => 'http://voron.local:7125',
                        PrinterKind.octoprint => 'http://octopi.local',
                        PrinterKind.prusalink => 'http://192.168.1.101',
                        PrinterKind.bambu => '192.168.1.60',
                        PrinterKind.sdcp => '192.168.1.70',
                      },
                      errorText: _urlError,
                      border: const OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.url,
                    inputFormatters: [LengthLimitingTextInputFormatter(512)],
                    onChanged: (_) {
                      if (_urlError != null) setState(() => _urlError = null);
                    },
                    validator: (v) => _kindUsesUrl
                        ? _validateUrl(v, l10n)
                        : _validateHost(v, l10n),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  if (_kind == PrinterKind.bambu ||
                      _kind == PrinterKind.sdcp) ...[
                    TextFormField(
                      controller: _serialCtrl,
                      decoration: InputDecoration(
                        labelText: _kind == PrinterKind.bambu
                            ? l10n.printingPrinterFieldSerialBambu
                            : l10n.printingPrinterFieldSerialSdcp,
                        hintText: _kind == PrinterKind.bambu
                            ? '01P00A123456789'
                            : null,
                        helperText: _kind == PrinterKind.sdcp
                            ? l10n.printingPrinterSerialHintSdcp
                            : null,
                        helperMaxLines: 4,
                        errorText: _serialError,
                        border: const OutlineInputBorder(),
                      ),
                      inputFormatters: [LengthLimitingTextInputFormatter(64)],
                      onChanged: (_) {
                        if (_serialError != null) {
                          setState(() => _serialError = null);
                        }
                      },
                      validator: (v) =>
                          _kind == PrinterKind.bambu &&
                              (v == null || v.trim().isEmpty)
                          ? l10n.printingPrinterSerialRequired
                          : null,
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                  ],
                  if (_kindHasKey) ...[
                    if (_isEditing)
                      _buildApiKeyPicker(l10n, colors)
                    else
                      TextFormField(
                        controller: _apiKeyCtrl,
                        obscureText: true,
                        decoration: _apiKeyDecoration(l10n),
                      ),
                  ],
                  if (_kindHasKey &&
                      _isEditing &&
                      _apiKeyMode == _ApiKeyMode.set) ...[
                    const SizedBox(height: HoomiSpacing.sm),
                    TextFormField(
                      controller: _apiKeyCtrl,
                      obscureText: true,
                      decoration: _apiKeyDecoration(l10n),
                    ),
                  ],
                  if (_kindHasKey) const SizedBox(height: HoomiSpacing.md),
                  // Bambu charges each filament to the spool in its AMS tray
                  // (slots sheet); a single "active spool" does not apply.
                  if (_kind != PrinterKind.bambu) ...[
                    _buildActiveSpoolSection(l10n, colors),
                    const SizedBox(height: HoomiSpacing.md),
                  ],
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(l10n.printingPrinterToggleMonitoring),
                    value: _enabled,
                    onChanged: (v) => setState(() => _enabled = v),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  // Stacked full-width buttons: long German/Arabic labels
                  // were squeezed into half-width columns on phones.
                  OutlinedButton.icon(
                    icon: _testing
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.wifi_tethering),
                    label: Text(l10n.printingPrinterTestConnectionButton),
                    onPressed: _testing ? null : () => _onTestConnection(l10n),
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  FilledButton(
                    onPressed: _submitting ? null : _onSubmit,
                    child: _submitting
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(l10n.save),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // ─── Per-kind field rules ─────────────────────────────────────────────────

  /// Moonraker/OctoPrint/PrusaLink take a full URL; Bambu/SDCP a bare IP.
  bool get _kindUsesUrl =>
      _kind == PrinterKind.moonraker ||
      _kind == PrinterKind.octoprint ||
      _kind == PrinterKind.prusalink;

  /// SDCP has no login: the key field and its chips are hidden.
  bool get _kindHasKey => _kind != PrinterKind.sdcp;

  InputDecoration _apiKeyDecoration(AppLocalizations l10n) {
    final (label, helper) = switch (_kind) {
      PrinterKind.bambu => (
        l10n.printingPrinterFieldAccessCode,
        l10n.printingPrinterKeyHintBambu,
      ),
      PrinterKind.octoprint => (
        l10n.printingPrinterFieldApiKey,
        l10n.printingPrinterKeyHintOctoprint,
      ),
      PrinterKind.prusalink => (
        l10n.printingPrinterFieldApiKeyOrLogin,
        l10n.printingPrinterKeyHintPrusalink,
      ),
      _ => (l10n.printingPrinterFieldApiKey, null),
    };
    return InputDecoration(
      labelText: label,
      hintText: l10n.printingPrinterApiKeySetHint,
      helperText: helper,
      helperMaxLines: 4,
      border: const OutlineInputBorder(),
    );
  }

  // ─── API key picker (divergence #5) ───────────────────────────────────────

  Widget _buildApiKeyPicker(AppLocalizations l10n, HoomiColors colors) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _kind == PrinterKind.bambu
              ? l10n.printingPrinterFieldAccessCode
              : l10n.printingPrinterFieldApiKey,
          style: Theme.of(
            context,
          ).textTheme.labelMedium?.copyWith(color: colors.inkMuted),
        ),
        const SizedBox(height: HoomiSpacing.xs),
        // Wrap of chips instead of a SegmentedButton: three long labels
        // ("Vorhandenen behalten", …) wrapped letter-by-letter on phones.
        Wrap(
          spacing: HoomiSpacing.sm,
          runSpacing: HoomiSpacing.xs,
          children: [
            for (final (mode, label) in [
              (_ApiKeyMode.keep, l10n.printingPrinterApiKeyKeep),
              (_ApiKeyMode.set, l10n.printingPrinterApiKeySet),
              (_ApiKeyMode.clear, l10n.printingPrinterApiKeyClear),
            ])
              ChoiceChip(
                label: Text(label),
                selected: _apiKeyMode == mode,
                onSelected: (_) async {
                  if (mode == _apiKeyMode) return;
                  if (mode == _ApiKeyMode.clear &&
                      widget.existing?.hasApiKey == true) {
                    final ok = await _confirmClearApiKey(l10n);
                    if (!ok || !mounted) return;
                  }
                  setState(() => _apiKeyMode = mode);
                },
              ),
          ],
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
        Wrap(
          spacing: HoomiSpacing.sm,
          runSpacing: HoomiSpacing.xs,
          children: [
            OutlinedButton.icon(
              icon: const Icon(Icons.inbox_outlined),
              label: Text(l10n.printingPrinterPickSpool),
              onPressed: () => _openSpoolPicker(l10n),
            ),
            if (showUnassign)
              OutlinedButton.icon(
                icon: const Icon(Icons.link_off),
                label: Text(l10n.printingPrinterUnassignSpool),
                onPressed: () => _onUnassign(l10n),
              ),
          ],
        ),
      ],
    );
  }

  Future<void> _openSpoolPicker(AppLocalizations l10n) async {
    final choice = await showPrintingSpoolPickerSheet(
      context,
      ref,
      currentId: _activeSpoolId,
    );
    final picked = choice?.spool;
    if (picked != null && mounted) {
      setState(() {
        _activeSpoolId = picked.id;
        _activeSpoolName = printingSpoolLabel(picked);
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
    if (ok != true || !mounted) return;
    setState(() {
      _unassignRequested = true;
      _activeSpoolId = null;
      _activeSpoolName = null;
    });
  }

  // ─── Test connection (divergence #4) ──────────────────────────────────────

  Future<void> _onTestConnection(AppLocalizations l10n) async {
    final url = _urlCtrl.text.trim();
    // SSRF preflight (divergence #4): reject loopback / link-local hosts
    // before hitting the backend, which would otherwise SSRF itself.
    final rejection =
        (_kindUsesUrl ? _validateUrl(url, l10n) : _validateHost(url, l10n)) ??
        (_isLoopbackOrLinkLocal(url)
            ? l10n.printingPrinterTestLoopbackRejected
            : null);
    if (rejection != null) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(rejection)));
      return;
    }

    final needsKey =
        _kindHasKey && (!_isEditing || _apiKeyMode == _ApiKeyMode.set);
    final apiKey = needsKey ? _apiKeyCtrl.text.trim() : null;
    if (_kind == PrinterKind.bambu && _serialCtrl.text.trim().isEmpty) {
      setState(() => _serialError = l10n.printingPrinterSerialRequired);
      return;
    }
    setState(() => _testing = true);
    try {
      final repo = ref.read(printingRepositoryProvider);
      final result = await repo.testPrinterConnection(
        url: url,
        apiKey: apiKey,
        kind: _kind,
        deviceSerial: _serialCtrl.text,
      );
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

  /// Maps a 422 [ValidationException] onto the serial / address / kind
  /// fields. Returns false when nothing could be shown inline.
  bool _showFieldErrors(Object error) {
    final ex = error is DioException ? error.error : error;
    if (ex is! ValidationException) return false;
    String? first(String field) {
      final errors = ex.fieldErrors[field];
      return errors == null || errors.isEmpty ? null : errors.first;
    }

    var serial = first('deviceSerial');
    final url = first('moonrakerUrl');
    final kind = first('kind');
    // A bare message (no `fields`) still names the serial for Bambu.
    if (serial == null &&
        url == null &&
        kind == null &&
        ex.message.contains('deviceSerial')) {
      serial = ex.message;
    }
    if (serial == null && url == null && kind == null) return false;
    setState(() {
      _serialError = serial;
      _urlError = url;
      _kindError = kind;
    });
    return true;
  }

  Future<void> _onSubmit() async {
    if (!_formKey.currentState!.validate()) return;
    final l10n = AppLocalizations.of(context)!;

    setState(() => _submitting = true);
    try {
      if (_isEditing) {
        final existing = widget.existing!;
        final hasSerial =
            _kind == PrinterKind.bambu || _kind == PrinterKind.sdcp;
        final oldSerial = existing.deviceSerial ?? '';
        final newSerial = _serialCtrl.text.trim();
        final update = PrinterUpdate(
          name: _nameCtrl.text.trim(),
          moonrakerUrl: _urlCtrl.text.trim(),
          kind: _kind == existing.kind ? null : _kind,
          // Leaving bambu/sdcp must clear the stored serial ('' not null).
          deviceSerial: hasSerial
              ? (newSerial == oldSerial ? null : newSerial)
              : (oldSerial.isNotEmpty ? '' : null),
          apiKey: _kindHasKey && _apiKeyMode == _ApiKeyMode.set
              ? _apiKeyCtrl.text.trim()
              : '',
          clearApiKey: _kindHasKey && _apiKeyMode == _ApiKeyMode.clear,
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
          kind: _kind,
          deviceSerial: _kind == PrinterKind.bambu || _kind == PrinterKind.sdcp
              ? _serialCtrl.text.trim()
              : null,
          apiKey: _kindHasKey ? _apiKeyCtrl.text.trim() : '',
          activeSpoolId: _unassignRequested ? null : _activeSpoolId,
          enabled: _enabled,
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
    } catch (error) {
      if (!mounted) return;
      // 422 field errors go inline; anything else is a generic snackbar.
      if (_showFieldErrors(error)) return;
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

/// Bambu / SDCP take a bare IP or host name; scheme and port are ignored by
/// the server, so only reject empty or whitespace-containing input.
String? _validateHost(String? v, AppLocalizations l10n) {
  final t = v?.trim() ?? '';
  if (t.isEmpty) return l10n.printingPrinterUrlRequired;
  if (RegExp(r'\s').hasMatch(t)) return l10n.printingPrinterAddressInvalid;
  return null;
}

/// Display name of a printer software kind.
String printingPrinterKindLabel(AppLocalizations l10n, PrinterKind kind) =>
    switch (kind) {
      PrinterKind.moonraker => l10n.printingPrinterKindMoonraker,
      PrinterKind.octoprint => l10n.printingPrinterKindOctoprint,
      PrinterKind.prusalink => l10n.printingPrinterKindPrusalink,
      PrinterKind.bambu => l10n.printingPrinterKindBambu,
      PrinterKind.sdcp => l10n.printingPrinterKindSdcp,
    };

String? _validateUrl(String? v, AppLocalizations l10n) {
  final t = v?.trim() ?? '';
  if (t.isEmpty) return l10n.printingPrinterUrlRequired;
  // Accept http(s):// and ws(s)://. The backend normalizes ws/wss to ws
  // internally; the UI keeps the user's literal form.
  final uri = Uri.tryParse(t);
  const schemes = {'http', 'https', 'ws', 'wss'};
  if (uri == null || !schemes.contains(uri.scheme) || uri.host.isEmpty) {
    return l10n.printingPrinterUrlInvalid;
  }
  return null;
}

/// True if [url] targets a loopback or link-local host (divergence #4).
/// Hostname comparisons are case-insensitive.
bool _isLoopbackOrLinkLocal(String url) {
  // Bambu / SDCP addresses are bare hosts ("192.168.1.60"): give them a
  // scheme so Uri extracts the host.
  final lower =
      Uri.tryParse(
        url.contains('://') ? url : 'http://$url',
      )?.host.toLowerCase() ??
      '';
  if (lower.isEmpty) return false;

  // Plain 'localhost' and any *.localhost subdomain (RFC 6761).
  if (lower == 'localhost' || lower.endsWith('.localhost')) return true;

  // IPv4 literals: 127.0.0.0/8 loopback, 169.254.0.0/16 link-local
  // (includes 169.254.169.254 cloud metadata).
  final ipv4 = _parseIpv4(lower);
  if (ipv4 != null) {
    if (ipv4[0] == 127) return true;
    if (ipv4[0] == 169 && ipv4[1] == 254) return true;
  }

  // IPv6 — Uri.host drops the brackets. ::1 loopback, fe80::/10 link-local.
  final inner = lower.startsWith('[') && lower.endsWith(']')
      ? lower.substring(1, lower.length - 1)
      : lower;
  if (inner == '::1' || inner == '::') return true;
  return inner.startsWith('fe8') ||
      inner.startsWith('fe9') ||
      inner.startsWith('fea') ||
      inner.startsWith('feb');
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
