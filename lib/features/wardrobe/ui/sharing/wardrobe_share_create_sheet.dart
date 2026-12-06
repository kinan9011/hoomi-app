// Owner share create sheet (Wave 6) — recipient label + optional expiry +
// "show date added" and "show description" toggles (WR54: the server now
// hides the description under `redact_internal_notes`). Every other
// redaction flag is sent as strict (true).
//
// On success the sheet switches to a "link ready" step with Copy and
// Share actions. It resolves with the new share's token whether it is
// closed with Done or swiped away.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/wardrobe_shares_controller.dart';
import 'wardrobe_share_link.dart';

/// Backend `recipient_label` column limit (`sharesvc` schema, max 200).
const int kWardrobeShareRecipientMaxLength = 200;

/// The share stays valid through the whole picked local day: the expiry
/// sent is the last second of [day] in the device's time zone.
DateTime wardrobeShareExpiryEndOfDay(DateTime day) =>
    DateTime(day.year, day.month, day.day, 23, 59, 59);

/// Shows the sheet and, on a successful create, returns the new share's
/// token — also when the "link ready" step is swiped or tapped away. The
/// sheet itself already offers to copy/share the link.
Future<String?> showWardrobeShareCreateSheet(
  BuildContext context, {
  required List<String> itemIds,
}) async {
  String? created;
  final popped = await showGlassSheet<String>(
    context,
    title: AppLocalizations.of(
      context,
    )!.wardrobeShareCreateTitle(itemIds.length),
    builder: (_) => WardrobeShareCreateSheet(
      itemIds: itemIds,
      onCreated: (token) => created = token,
    ),
  );
  return popped ?? created;
}

class WardrobeShareCreateSheet extends ConsumerStatefulWidget {
  const WardrobeShareCreateSheet({
    super.key,
    required this.itemIds,
    this.onCreated,
  });

  final List<String> itemIds;

  /// Called once the share exists, before the "link ready" step shows.
  final ValueChanged<String>? onCreated;

  @override
  ConsumerState<WardrobeShareCreateSheet> createState() =>
      _WardrobeShareCreateSheetState();
}

class _WardrobeShareCreateSheetState
    extends ConsumerState<WardrobeShareCreateSheet> {
  final _labelCtrl = TextEditingController();
  DateTime? _expiresOn;
  bool _showDateAdded = false;
  bool _showDescription = false;
  bool _submitting = false;
  String? _createdToken;

  @override
  void initState() {
    super.initState();
    _labelCtrl.addListener(_onLabelChanged);
  }

  void _onLabelChanged() => setState(() {});

  @override
  void dispose() {
    _labelCtrl.removeListener(_onLabelChanged);
    _labelCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickExpiry() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final picked = await showDatePicker(
      context: context,
      initialDate: _expiresOn ?? today.add(const Duration(days: 30)),
      firstDate: today,
      lastDate: today.add(const Duration(days: 365 * 5)),
    );
    if (picked != null) setState(() => _expiresOn = picked);
  }

  Future<void> _submit() async {
    final label = _labelCtrl.text.trim();
    if (label.isEmpty || _submitting) return;
    setState(() => _submitting = true);
    final expiresOn = _expiresOn;
    final token = await ref
        .read(wardrobeSharesControllerProvider.notifier)
        .createShare(
          itemIds: widget.itemIds,
          recipientLabel: label,
          expiresAt: expiresOn == null
              ? null
              : wardrobeShareExpiryEndOfDay(expiresOn),
          showDateAdded: _showDateAdded,
          showDescription: _showDescription,
        );
    if (token != null) widget.onCreated?.call(token);
    if (!mounted) return;
    if (token != null) {
      setState(() {
        _submitting = false;
        _createdToken = token;
      });
      return;
    }
    setState(() => _submitting = false);
    showHToast(
      context,
      AppLocalizations.of(context)!.wardrobeShareCreateError,
      icon: Icons.error_outline_rounded,
    );
  }

  /// Content only: [showWardrobeShareCreateSheet] draws the glass frame
  /// (title "Share N items", close, keyboard inset).
  @override
  Widget build(BuildContext context) {
    final token = _createdToken;
    return token == null
        ? _buildForm(context)
        : _buildLinkReady(context, token);
  }

  Widget _buildForm(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final locale = Localizations.localeOf(context).toString();

    Widget toggle(String label, bool value, ValueChanged<bool> onChanged) =>
        HRow(
          divider: true,
          title: Text(label),
          onTap: _submitting ? null : () => onChanged(!value),
          trailing: IgnorePointer(
            ignoring: _submitting,
            child: HToggle(
              value: value,
              semanticLabel: label,
              onChanged: onChanged,
            ),
          ),
        );

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _labelCtrl,
          autofocus: true,
          enabled: !_submitting,
          maxLength: kWardrobeShareRecipientMaxLength,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => _submit(),
          decoration: InputDecoration(
            labelText: l10n.wardrobeShareRecipientLabel,
            hintText: l10n.wardrobeShareRecipientHint,
          ),
        ),
        const SizedBox(height: 8),
        HRow(
          leading: Icon(Icons.event_outlined, color: g.inkMuted),
          title: Text(l10n.wardrobeShareExpiryLabel),
          subtitle: Text(
            _expiresOn == null
                ? l10n.wardrobeShareNeverExpires
                : l10n.wardrobeShareExpiresEndOfDay(
                    DateFormat.yMMMd(locale).format(_expiresOn!),
                  ),
          ),
          trailing: _expiresOn != null
              ? HIconButton(
                  icon: Icons.close_rounded,
                  label: l10n.wardrobeShareClearExpiry,
                  onPressed: _submitting
                      ? null
                      : () => setState(() => _expiresOn = null),
                )
              : null,
          onTap: _submitting ? null : _pickExpiry,
        ),
        toggle(
          l10n.wardrobeShareShowDateAdded,
          _showDateAdded,
          (value) => setState(() => _showDateAdded = value),
        ),
        toggle(
          l10n.wardrobeShareShowDescription,
          _showDescription,
          (value) => setState(() => _showDescription = value),
        ),
        const SizedBox(height: 12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.visibility_outlined, size: 18, color: g.inkMuted),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                l10n.wardrobeShareWhatIsShared,
                style: hText(context, 13.5, color: g.inkSoft),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        HButton(
          full: true,
          label: l10n.wardrobeShareCreateAction,
          loading: _submitting,
          onPressed: _labelCtrl.text.trim().isEmpty || _submitting
              ? null
              : _submit,
        ),
      ],
    );
  }

  Widget _buildLinkReady(BuildContext context, String token) {
    final l10n = AppLocalizations.of(context)!;
    final link = wardrobeShareLinkFor(ref, token);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HBanner(
          tone: HTone.ok,
          icon: Icons.check_circle_rounded,
          title: l10n.wardrobeShareLinkReadyTitle,
          subtitle: l10n.wardrobeShareLinkReadyBody(_labelCtrl.text.trim()),
          margin: EdgeInsets.zero,
        ),
        const SizedBox(height: 12),
        GlassCard(
          padding: const EdgeInsets.all(12),
          // Links are always LTR, even in an Arabic UI.
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: SelectableText(link, style: hText(context, 14)),
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          alignment: WrapAlignment.end,
          spacing: 8,
          runSpacing: 8,
          children: [
            HButton.glass(
              icon: Icons.copy_outlined,
              label: l10n.copyLinkTooltip,
              onPressed: () => copyWardrobeShareLink(context, link),
            ),
            Builder(
              builder: (buttonContext) => HButton.glass(
                icon: Icons.share_outlined,
                label: l10n.wardrobeShareShareLinkAction,
                onPressed: () => shareWardrobeShareLink(buttonContext, link),
              ),
            ),
            HButton(
              label: l10n.wardrobeImportSpreadsheetDoneAction,
              onPressed: () => Navigator.of(context).pop(token),
            ),
          ],
        ),
      ],
    );
  }
}
