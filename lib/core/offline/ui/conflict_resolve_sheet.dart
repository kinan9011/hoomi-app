import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/app_localizations.dart';
import '../../theme/hoomi_glass.dart';
import '../../widgets/glass/glass.dart';
import '../conflict_entity_specs.dart';
import '../conflict_resolution_service.dart';
import '../conflict_review_providers.dart';

/// Opens the resolve sheet for the pending conflict [summary].
Future<void> showConflictResolveSheet(
  BuildContext context,
  ConflictRecordSummary summary,
) {
  final l10n = AppLocalizations.of(context)!;
  return showGlassSheet<void>(
    context,
    title: l10n.conflictResolveTitle,
    tall: true,
    builder: (_) => ConflictResolveSheet(summary: summary),
  );
}

/// What a pending conflict asks of the user.
enum _ConflictShape {
  /// A queued edit the server rejected as stale: keep mine / server / merge.
  edit,

  /// A queued delete of something the server changed meanwhile.
  delete,

  /// A queued edit of something the server deleted: recreate / discard.
  gone,
}

/// Glass sheet showing how a queued write differs from the server's current
/// copy and letting the user keep their side, the server's, or a per-field
/// mix. For a deleted entity it offers Recreate / Discard instead.
///
/// Lives in core: every module that queues versioned writes shares it.
class ConflictResolveSheet extends ConsumerStatefulWidget {
  const ConflictResolveSheet({super.key, required this.summary});

  final ConflictRecordSummary summary;

  @override
  ConsumerState<ConflictResolveSheet> createState() =>
      _ConflictResolveSheetState();
}

class _ConflictResolveSheetState extends ConsumerState<ConflictResolveSheet> {
  late final Map<String, dynamic> _payload;
  late final Map<String, dynamic>? _current;
  late final _ConflictShape _shape;
  late final ConflictEntitySpec _spec;
  late final List<ConflictFieldDiff> _diffs;
  final Map<String, ConflictPick> _picks = {};
  bool _busy = false;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    final s = widget.summary;
    _payload = _decode(s.localSnapshotJson) ?? const {};
    _current = _decode(s.serverSnapshotJson);
    _spec = conflictSpecFor(s.entityType);
    final operation = _payload['operation'];
    _shape = _current == null
        ? _ConflictShape.gone
        : operation == 'delete'
        ? _ConflictShape.delete
        : _ConflictShape.edit;
    _diffs = _shape == _ConflictShape.edit
        ? diffConflict(
            entityType: s.entityType,
            request: _spec.requestOf(_payload),
            current: _current!,
          )
        : const [];
    for (final d in _diffs) {
      _picks[d.key] = ConflictPick.mine;
    }
  }

  static Map<String, dynamic>? _decode(String? json) {
    if (json == null || json.isEmpty) return null;
    try {
      final decoded = jsonDecode(json);
      return decoded is Map ? Map<String, dynamic>.from(decoded) : null;
    } catch (_) {
      return null;
    }
  }

  Future<void> _resolve(ConflictChoice choice) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _failed = false;
    });
    try {
      await resolveConflict(
        ref,
        widget.summary.id,
        choice,
        picks: choice == ConflictChoice.merge ? _picks : const {},
      );
      if (mounted) Navigator.of(context).maybePop();
    } catch (_) {
      if (mounted) {
        setState(() {
          _busy = false;
          _failed = true;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final name = widget.summary.entityName ?? l10n.conflictUnnamedEntity;
    final intro = switch (_shape) {
      _ConflictShape.edit => l10n.conflictResolveIntro,
      _ConflictShape.delete => l10n.conflictResolveDeleteIntro,
      _ConflictShape.gone => l10n.conflictResolveGoneIntro,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          name,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: hText(context, 17, weight: FontWeight.w700),
        ),
        const SizedBox(height: 6),
        Text(intro, style: hText(context, 14, color: g.inkSoft)),
        if (_shape == _ConflictShape.edit) ...[
          const SizedBox(height: 14),
          if (_diffs.isEmpty)
            Text(
              l10n.conflictResolveNoDiff,
              style: hText(context, 14, color: g.inkSoft),
            )
          else
            for (final diff in _diffs) ...[
              _FieldDiffCard(
                diff: diff,
                pick: _picks[diff.key] ?? ConflictPick.mine,
                enabled: !_busy,
                onPick: (p) => setState(() => _picks[diff.key] = p),
              ),
              const SizedBox(height: 10),
            ],
        ],
        if (_failed) ...[
          const SizedBox(height: 4),
          Semantics(
            liveRegion: true,
            child: Text(
              l10n.conflictResolveError,
              style: hText(context, 13.5, color: g.danger.fg),
            ),
          ),
        ],
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            if (_shape == _ConflictShape.gone) ...[
              if (_spec.canRecreate)
                HButton(
                  icon: Icons.add_circle_outline_rounded,
                  label: l10n.conflictRecreate,
                  loading: _busy,
                  onPressed: _busy
                      ? null
                      : () => _resolve(ConflictChoice.recreate),
                ),
              HButton.danger(
                icon: Icons.delete_outline_rounded,
                label: l10n.conflictDiscard,
                onPressed: _busy
                    ? null
                    : () => _resolve(ConflictChoice.discard),
              ),
            ] else ...[
              HButton(
                icon: Icons.phone_android_rounded,
                label: l10n.conflictKeepMine,
                loading: _busy,
                onPressed: _busy
                    ? null
                    : () => _resolve(ConflictChoice.keepMine),
              ),
              HButton.tonal(
                icon: Icons.cloud_done_outlined,
                label: l10n.conflictKeepServer,
                onPressed: _busy
                    ? null
                    : () => _resolve(ConflictChoice.keepServer),
              ),
              if (_diffs.length > 1)
                HButton.glass(
                  icon: Icons.merge_type_rounded,
                  label: l10n.conflictMerge,
                  onPressed: _busy
                      ? null
                      : () => _resolve(ConflictChoice.merge),
                ),
            ],
          ],
        ),
      ],
    );
  }
}

/// One differing field: both values and a Mine / Server toggle.
class _FieldDiffCard extends StatelessWidget {
  const _FieldDiffCard({
    required this.diff,
    required this.pick,
    required this.enabled,
    required this.onPick,
  });

  final ConflictFieldDiff diff;
  final ConflictPick pick;
  final bool enabled;
  final ValueChanged<ConflictPick> onPick;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return GlassCard(
      flat: true,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            conflictFieldLabel(diff.key),
            style: hText(context, 14, weight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          _ValueLine(
            label: l10n.conflictFieldMine,
            value: conflictValueText(diff.mine, l10n.conflictFieldEmpty),
            selected: pick == ConflictPick.mine,
          ),
          const SizedBox(height: 6),
          _ValueLine(
            label: l10n.conflictFieldServer,
            value: conflictValueText(diff.server, l10n.conflictFieldEmpty),
            selected: pick == ConflictPick.server,
          ),
          const SizedBox(height: 10),
          IgnorePointer(
            ignoring: !enabled,
            child: Opacity(
              opacity: enabled ? 1 : 0.5,
              child: HSeg<ConflictPick>(
                options: [
                  HSegOption(
                    value: ConflictPick.mine,
                    label: l10n.conflictFieldMine,
                  ),
                  HSegOption(
                    value: ConflictPick.server,
                    label: l10n.conflictFieldServer,
                  ),
                ],
                value: pick,
                onChanged: onPick,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ValueLine extends StatelessWidget {
  const _ValueLine({
    required this.label,
    required this.value,
    required this.selected,
  });

  final String label;
  final String value;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Semantics(
      container: true,
      selected: selected,
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: '$label: ',
              style: hText(
                context,
                13,
                weight: FontWeight.w700,
                color: selected ? g.accentText : g.inkSoft,
              ),
            ),
            TextSpan(
              text: value,
              style: hText(
                context,
                13.5,
                weight: selected ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ],
        ),
        maxLines: 4,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

/// `locationId` -> `Location`, `default_quantity` -> `Default quantity`.
String conflictFieldLabel(String key) {
  var k = key.replaceAllMapped(
    RegExp(r'([a-z0-9])([A-Z])'),
    (m) => '${m[1]} ${m[2]}',
  );
  k = k.replaceAll('_', ' ').trim();
  k = k.replaceFirst(RegExp(r'\s(ids?|Ids?)$'), '');
  if (k.isEmpty) return key;
  return k[0].toUpperCase() + k.substring(1).toLowerCase();
}

/// Compact, human-readable text of a JSON value for the diff.
String conflictValueText(Object? value, String empty) {
  if (value == null || (value is String && value.isEmpty)) return empty;
  if (value is List && value.isEmpty) return empty;
  if (value is List) {
    return value.map((e) => conflictValueText(e, empty)).join(', ');
  }
  if (value is Map) {
    for (final k in const ['name', 'title', 'label']) {
      final v = value[k];
      if (v is String && v.isNotEmpty) return v;
    }
    return jsonEncode(value);
  }
  return value.toString();
}
