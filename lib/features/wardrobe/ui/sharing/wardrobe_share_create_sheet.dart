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

import '../../../../core/theme/hoomi_spacing.dart';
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
  final popped = await showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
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
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(AppLocalizations.of(context)!.wardrobeShareCreateError),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final token = _createdToken;
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsetsDirectional.fromSTEB(
          HoomiSpacing.md,
          0,
          HoomiSpacing.md,
          MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.md,
        ),
        child: token == null
            ? _buildForm(context)
            : _buildLinkReady(context, token),
      ),
    );
  }

  Widget _buildForm(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toString();

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.wardrobeShareCreateTitle(widget.itemIds.length),
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: HoomiSpacing.md),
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
        const SizedBox(height: HoomiSpacing.xs),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.event_outlined),
          title: Text(l10n.wardrobeShareExpiryLabel),
          subtitle: Text(
            _expiresOn == null
                ? l10n.wardrobeShareNeverExpires
                : l10n.wardrobeShareExpiresEndOfDay(
                    DateFormat.yMMMd(locale).format(_expiresOn!),
                  ),
          ),
          trailing: _expiresOn != null
              ? IconButton(
                  tooltip: l10n.wardrobeShareClearExpiry,
                  icon: const Icon(Icons.close),
                  onPressed: _submitting
                      ? null
                      : () => setState(() => _expiresOn = null),
                )
              : null,
          onTap: _submitting ? null : _pickExpiry,
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          value: _showDateAdded,
          onChanged: _submitting
              ? null
              : (value) => setState(() => _showDateAdded = value),
          title: Text(l10n.wardrobeShareShowDateAdded),
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          value: _showDescription,
          onChanged: _submitting
              ? null
              : (value) => setState(() => _showDescription = value),
          title: Text(l10n.wardrobeShareShowDescription),
        ),
        const SizedBox(height: HoomiSpacing.xs),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              Icons.visibility_outlined,
              size: 18,
              color: theme.colorScheme.onSurfaceVariant,
            ),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(
              child: Text(
                l10n.wardrobeShareWhatIsShared,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: HoomiSpacing.md),
        FilledButton(
          onPressed: _labelCtrl.text.trim().isEmpty || _submitting
              ? null
              : _submit,
          child: _submitting
              ? const SizedBox.square(
                  dimension: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(l10n.wardrobeShareCreateAction),
        ),
      ],
    );
  }

  Widget _buildLinkReady(BuildContext context, String token) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final link = wardrobeShareLinkFor(ref, token);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.wardrobeShareLinkReadyTitle,
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: HoomiSpacing.xs),
        Text(l10n.wardrobeShareLinkReadyBody(_labelCtrl.text.trim())),
        const SizedBox(height: HoomiSpacing.md),
        Container(
          padding: const EdgeInsets.all(HoomiSpacing.sm),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          ),
          // Links are always LTR, even in an Arabic UI.
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: SelectableText(link),
          ),
        ),
        const SizedBox(height: HoomiSpacing.md),
        OverflowBar(
          alignment: MainAxisAlignment.end,
          spacing: HoomiSpacing.sm,
          overflowSpacing: HoomiSpacing.sm,
          overflowAlignment: OverflowBarAlignment.end,
          children: [
            OutlinedButton.icon(
              onPressed: () => copyWardrobeShareLink(context, link),
              icon: const Icon(Icons.copy_outlined),
              label: Text(l10n.copyLinkTooltip),
            ),
            Builder(
              builder: (buttonContext) => OutlinedButton.icon(
                onPressed: () => shareWardrobeShareLink(buttonContext, link),
                icon: const Icon(Icons.share_outlined),
                label: Text(l10n.wardrobeShareShareLinkAction),
              ),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(token),
              child: Text(l10n.wardrobeImportSpreadsheetDoneAction),
            ),
          ],
        ),
      ],
    );
  }
}
