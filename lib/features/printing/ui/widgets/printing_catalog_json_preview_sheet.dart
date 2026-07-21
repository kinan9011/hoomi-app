import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';

/// Outcome of an URL validation attempt.
sealed class PrintingCatalogUrlValidation {
  const PrintingCatalogUrlValidation();
}

class PrintingCatalogUrlValid extends PrintingCatalogUrlValidation {
  const PrintingCatalogUrlValid();
}

class PrintingCatalogUrlInvalid extends PrintingCatalogUrlValidation {
  const PrintingCatalogUrlInvalid(this.reason);
  final String reason;
}

/// Client-side URL validator. Backend (`v1/printing/external/json/preview`)
/// remains the authoritative source for DNS, redirects, and SSRF — but we
/// reject obvious bad inputs early so users get instant feedback.
PrintingCatalogUrlValidation validatePrintingCatalogJsonUrl(String raw) {
  final url = raw.trim();
  if (url.isEmpty) {
    return const PrintingCatalogUrlInvalid('empty');
  }
  final uri = Uri.tryParse(url);
  if (uri == null) return const PrintingCatalogUrlInvalid('parse');
  if (uri.scheme != 'https') return const PrintingCatalogUrlInvalid('scheme');
  if (uri.userInfo.isNotEmpty) {
    return const PrintingCatalogUrlInvalid('credentials');
  }
  final host = uri.host.toLowerCase();
  if (host.isEmpty) return const PrintingCatalogUrlInvalid('host');
  if (host == 'localhost' ||
      host == '::1' ||
      host.endsWith('.localhost') ||
      host.endsWith('.local')) {
    return const PrintingCatalogUrlInvalid('localhost');
  }
  // IPv4 literals and obvious IPv6 brackets.
  final ipv4 = RegExp(r'^(\d{1,3}\.){3}\d{1,3}$');
  if (ipv4.hasMatch(host)) {
    final parts = host.split('.').map(int.parse).toList();
    final a = parts[0];
    final b = parts[1];
    final isPrivate = a == 10 ||
        (a == 172 && b >= 16 && b <= 31) ||
        (a == 192 && b == 168) ||
        a == 127 ||
        (a == 169 && b == 254) ||
        a == 0;
    if (isPrivate) return const PrintingCatalogUrlInvalid('private_ip');
  }
  if (host.startsWith('[') && host.endsWith(']')) {
    // IPv6 literal — backend enforces uniqueness / scope-id; we accept
    // the wire shape and let the backend reject.
    return const PrintingCatalogUrlValid();
  }
  if (host.startsWith('fe80:') ||
      host.startsWith('fc') ||
      host.startsWith('fd')) {
    return const PrintingCatalogUrlInvalid('link_local_or_ula');
  }
  return const PrintingCatalogUrlValid();
}

class PrintingCatalogJsonPreviewSheet extends StatefulWidget {
  const PrintingCatalogJsonPreviewSheet({
    super.key,
    required this.onSubmit,
    this.isSubmitting = false,
    this.error,
  });

  final Future<void> Function(String url) onSubmit;
  final bool isSubmitting;
  final Object? error;

  @override
  State<PrintingCatalogJsonPreviewSheet> createState() =>
      _PrintingCatalogJsonPreviewSheetState();
}

class _PrintingCatalogJsonPreviewSheetState
    extends State<PrintingCatalogJsonPreviewSheet> {
  final _controller = TextEditingController();
  String? _validationError;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;
    final result = validatePrintingCatalogJsonUrl(_controller.text);
    switch (result) {
      case PrintingCatalogUrlInvalid(:final reason):
        setState(() {
          _validationError = switch (reason) {
            'empty' => l10n.printingCatalogJsonPreviewInvalidUrl,
            'parse' => l10n.printingCatalogJsonPreviewInvalidUrl,
            'scheme' => l10n.printingCatalogJsonPreviewInvalidUrl,
            'credentials' => l10n.printingCatalogJsonPreviewInvalidUrl,
            'host' => l10n.printingCatalogJsonPreviewInvalidUrl,
            'localhost' => l10n.printingCatalogJsonPreviewInvalidUrl,
            'private_ip' => l10n.printingCatalogJsonPreviewInvalidUrl,
            'link_local_or_ula' => l10n.printingCatalogJsonPreviewInvalidUrl,
            _ => l10n.printingCatalogJsonPreviewInvalidUrl,
          };
        });
        return;
      case PrintingCatalogUrlValid():
        setState(() => _validationError = null);
        await widget.onSubmit(_controller.text.trim());
      // ignore: no_default_cases
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final insetBottom = MediaQuery.viewInsetsOf(context).bottom;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.md,
        HoomiSpacing.md,
        insetBottom + HoomiSpacing.md,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.printingCatalogJsonPreviewTitle,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.close),
              ),
            ],
          ),
          TextField(
            controller: _controller,
            enabled: !widget.isSubmitting,
            keyboardType: TextInputType.url,
            inputFormatters: [
              FilteringTextInputFormatter.deny(RegExp(r'\s')),
            ],
            decoration: InputDecoration(
              labelText: l10n.printingCatalogJsonPreviewUrlLabel,
              border: const OutlineInputBorder(),
              errorText: _validationError,
            ),
          ),
          if (widget.error != null) ...[
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.printingCatalogJsonPreviewLoadFailed(
                widget.error.toString(),
              ),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: colors.inkMuted,
              ),
            ),
          ],
          const SizedBox(height: HoomiSpacing.md),
          FilledButton(
            onPressed: widget.isSubmitting ? null : _submit,
            child: widget.isSubmitting
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(l10n.printingCatalogJsonPreviewSubmit),
          ),
        ],
      ),
    );
  }
}
