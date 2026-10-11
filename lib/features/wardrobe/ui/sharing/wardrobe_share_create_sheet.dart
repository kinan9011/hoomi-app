// Owner share create sheet (Wave 6) — recipient label + optional expiry +
// a single "show date added" toggle. Every other redaction flag is sent as
// strict (true); see shares.md — the backend has no server-side
// default-deny, so an omitted flag defaults to false (not redacted).

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/wardrobe_shares_controller.dart';

/// Shows the sheet and, on a successful create, returns the new share's
/// token (for the caller to build the share link and offer to copy/share).
Future<String?> showWardrobeShareCreateSheet(
  BuildContext context, {
  required List<String> itemIds,
}) {
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    builder: (_) => WardrobeShareCreateSheet(itemIds: itemIds),
  );
}

class WardrobeShareCreateSheet extends ConsumerStatefulWidget {
  const WardrobeShareCreateSheet({super.key, required this.itemIds});

  final List<String> itemIds;

  @override
  ConsumerState<WardrobeShareCreateSheet> createState() =>
      _WardrobeShareCreateSheetState();
}

class _WardrobeShareCreateSheetState
    extends ConsumerState<WardrobeShareCreateSheet> {
  final _labelCtrl = TextEditingController();
  DateTime? _expiresAt;
  bool _showDateAdded = false;
  bool _submitting = false;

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
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 30)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
    );
    if (picked != null) setState(() => _expiresAt = picked);
  }

  Future<void> _submit() async {
    final label = _labelCtrl.text.trim();
    if (label.isEmpty || _submitting) return;
    setState(() => _submitting = true);
    final token = await ref
        .read(wardrobeSharesControllerProvider.notifier)
        .createShare(
          itemIds: widget.itemIds,
          recipientLabel: label,
          expiresAt: _expiresAt,
          showDateAdded: _showDateAdded,
        );
    if (!mounted) return;
    if (token != null) {
      Navigator.of(context).pop(token);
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
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();

    return Padding(
      padding: EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.sm,
        HoomiSpacing.md,
        MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.md,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.wardrobeShareCreateTitle(widget.itemIds.length),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: HoomiSpacing.md),
          TextField(
            controller: _labelCtrl,
            autofocus: true,
            decoration: InputDecoration(
              labelText: l10n.wardrobeShareRecipientLabel,
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.event_outlined),
            title: Text(
              _expiresAt == null
                  ? l10n.wardrobeShareNoExpiry
                  : DateFormat.yMMMd(locale).format(_expiresAt!),
            ),
            trailing: _expiresAt != null
                ? IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => setState(() => _expiresAt = null),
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
          const SizedBox(height: HoomiSpacing.md),
          FilledButton(
            onPressed: _labelCtrl.text.trim().isEmpty || _submitting
                ? null
                : _submit,
            child: _submitting
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(l10n.wardrobeShareCreateAction),
          ),
        ],
      ),
    );
  }
}
