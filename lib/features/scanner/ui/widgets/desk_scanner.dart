import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import 'scan_result_view.dart';
import 'scan_top_bar.dart';
import 'scan_type_code_sheet.dart';

/// App deep link that opens the scanner (`hoomi://scan`, handled in
/// `app.dart`). The desk scanner's phone card encodes it as a QR code.
const String kScannerDeepLink = 'hoomi://scan';

/// Desktop / no-camera scanner (`DeskScanner`, `hoomi-screens1.jsx:213-238`):
/// "Type the code" card with the inline result row, and "Scan with your
/// phone" card with a real QR code for [kScannerDeepLink] plus "Use this
/// computer's camera".
class DeskScanner extends StatefulWidget {
  const DeskScanner({
    super.key,
    required this.onLookup,
    required this.onClose,
    required this.onUseCamera,
    required this.closeTooltip,
  });

  /// Resolves a typed code; `null` when it already acted.
  final Future<ScanResultView?> Function(String code) onLookup;
  final VoidCallback onClose;
  final VoidCallback onUseCamera;
  final String closeTooltip;

  @override
  State<DeskScanner> createState() => _DeskScannerState();
}

class _DeskScannerState extends State<DeskScanner> {
  final _code = TextEditingController();
  bool _busy = false;
  bool _empty = false;
  ScanResultView? _result;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _look() async {
    if (_busy) return;
    final code = _code.text.trim();
    if (code.isEmpty) {
      setState(() => _empty = true);
      return;
    }
    setState(() {
      _busy = true;
      _result = null;
    });
    ScanResultView? result;
    try {
      result = await widget.onLookup(code);
    } finally {
      if (mounted) {
        setState(() {
          _busy = false;
          _result = result;
        });
      }
    }
  }

  Future<void> _run(ScanResultAction action) async {
    await action.run?.call();
    if (mounted) setState(() => _result = null);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final typeCard = _TypeCard(
      controller: _code,
      busy: _busy,
      empty: _empty,
      onChanged: () {
        if (_empty) setState(() => _empty = false);
      },
      onLook: _look,
      result: _result?.withHandler(_run, inline: true),
    );
    final phoneCard = _PhoneCard(onUseCamera: widget.onUseCamera);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        bottomBar: false,
        top: ScanTopBar(
          onClose: widget.onClose,
          closeTooltip: widget.closeTooltip,
        ),
        children: [
          BigTitle(title: l10n.scanDeskTitle, subtitle: l10n.scanDeskSubtitle),
          LayoutBuilder(
            builder: (context, c) {
              if (c.maxWidth < 760) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [typeCard, const SizedBox(height: 16), phoneCard],
                );
              }
              // Design grid: 1.3fr 1fr, gap 16.
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 13, child: typeCard),
                  const SizedBox(width: 16),
                  Expanded(flex: 10, child: phoneCard),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _TypeCard extends StatelessWidget {
  const _TypeCard({
    required this.controller,
    required this.busy,
    required this.empty,
    required this.onChanged,
    required this.onLook,
    required this.result,
  });

  final TextEditingController controller;
  final bool busy;
  final bool empty;
  final VoidCallback onChanged;
  final VoidCallback onLook;
  final ScanResultView? result;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final field = HField(
      controller: controller,
      autofocus: true,
      icon: Icons.qr_code_2_rounded,
      hint: l10n.scanTypePlaceholder,
      onChanged: (_) => onChanged(),
      onSubmitted: (_) => onLook(),
    );
    final button = HButton(
      icon: busy ? Icons.hourglass_top_rounded : Icons.search_rounded,
      label: l10n.desktopLookupButton,
      onPressed: busy ? null : onLook,
    );
    return GlassCard(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.scanTypeTitle,
            style: hText(context, 18, weight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.scanTypeBody,
            style: hText(context, 14.5, color: g.inkSoft),
          ),
          const SizedBox(height: 14),
          LayoutBuilder(
            builder: (context, c) {
              final scale = MediaQuery.textScalerOf(context).scale(1);
              if (c.maxWidth / scale < 380) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [field, const SizedBox(height: 10), button],
                );
              }
              return Row(
                children: [
                  Expanded(child: field),
                  const SizedBox(width: 10),
                  button,
                ],
              );
            },
          ),
          if (empty) ...[
            const SizedBox(height: 8),
            ScanFieldError(l10n.desktopLookupEmptyValidation),
          ],
          if (result != null) ...[const SizedBox(height: 16), result!],
        ],
      ),
    );
  }
}

class _PhoneCard extends StatelessWidget {
  const _PhoneCard({required this.onUseCamera});

  final VoidCallback onUseCamera;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    return GlassCard(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.scanPhoneTitle,
            style: hText(context, 18, weight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.scanPhoneBody,
            style: hText(context, 14.5, color: g.inkSoft),
          ),
          const SizedBox(height: 14),
          Center(
            // Always dark-on-white so any phone camera can read it.
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(g.radius),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: QrImageView(
                  data: kScannerDeepLink,
                  size: 156,
                  padding: EdgeInsets.zero,
                  backgroundColor: Colors.white,
                  semanticsLabel: l10n.scanPhoneQrSemantic,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          HButton.glass(
            icon: Icons.videocam_rounded,
            label: l10n.scanUseThisCamera,
            full: true,
            onPressed: onUseCamera,
          ),
        ],
      ),
    );
  }
}
