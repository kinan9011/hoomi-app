import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/custom_headers.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';

/// Opens the editor for the optional custom server headers.
Future<void> showCustomHeadersSheet(BuildContext context) {
  return showGlassSheet<void>(
    context,
    title: AppLocalizations.of(context)!.customHeaders,
    tall: true,
    builder: (_) => const CustomHeadersSheet(),
  );
}

/// Short label for a row / button: "None" or "2 headers".
String customHeadersSummary(AppLocalizations l10n, int count) =>
    count == 0 ? l10n.customHeadersNone : l10n.customHeadersCount(count);

class _Row {
  _Row([String name = '', String value = ''])
    : name = TextEditingController(text: name),
      value = TextEditingController(text: value);

  final TextEditingController name;
  final TextEditingController value;

  bool get isBlank => name.text.trim().isEmpty && value.text.trim().isEmpty;
}

class CustomHeadersSheet extends ConsumerStatefulWidget {
  const CustomHeadersSheet({super.key});

  @override
  ConsumerState<CustomHeadersSheet> createState() => _CustomHeadersSheetState();
}

class _CustomHeadersSheetState extends ConsumerState<CustomHeadersSheet> {
  late final List<_Row> _rows = [
    for (final e in ref.read(customHeadersProvider).entries)
      _Row(e.key, e.value),
    if (ref.read(customHeadersProvider).isEmpty) _Row(),
  ];
  bool _show = false;
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    for (final r in _rows) {
      r.name.dispose();
      r.value.dispose();
    }
    super.dispose();
  }

  /// Parsed headers, or null (with [_error] set) when a row is invalid.
  Map<String, String>? _validate(AppLocalizations l10n) {
    final headers = <String, String>{};
    final seen = <String>{};
    for (final r in _rows) {
      if (r.isBlank) continue;
      final name = r.name.text.trim();
      final value = r.value.text.trim();
      final nameError = validateHeaderName(name);
      if (nameError == HeaderNameError.reserved) {
        _error = l10n.customHeaderReserved(name);
      } else if (nameError != null) {
        _error = l10n.customHeaderNameInvalid(name);
      } else if (!seen.add(name.toLowerCase())) {
        _error = l10n.customHeaderDuplicate(name);
      } else if (!isValidHeaderValue(value)) {
        _error = l10n.customHeaderValueInvalid(name);
      }
      if (_error != null) return null;
      headers[name] = value;
    }
    return headers;
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _error = null);
    final headers = _validate(l10n);
    if (headers == null) {
      setState(() {});
      return;
    }
    setState(() => _saving = true);
    // Taken before the await: the sheet's context goes away with the pop.
    final navigator = Navigator.of(context);
    await ref.read(customHeadersProvider.notifier).save(headers);
    if (!mounted) return;
    navigator.pop();
    showHToast(navigator.context, l10n.customHeadersSaved);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.customHeadersHelp,
          style: hText(context, 15, color: g.inkSoft, height: 1.4),
        ),
        const SizedBox(height: 14),
        for (var i = 0; i < _rows.length; i++) ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  children: [
                    HField(
                      key: ValueKey('customHeaderName$i'),
                      controller: _rows[i].name,
                      icon: Icons.label_outline_rounded,
                      hint: l10n.customHeaderName,
                      keyboardType: TextInputType.visiblePassword,
                      textInputAction: TextInputAction.next,
                      enabled: !_saving,
                    ),
                    const SizedBox(height: 8),
                    HField(
                      key: ValueKey('customHeaderValue$i'),
                      controller: _rows[i].value,
                      icon: Icons.key_rounded,
                      hint: l10n.customHeaderValue,
                      obscureText: !_show,
                      textInputAction: TextInputAction.next,
                      enabled: !_saving,
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: l10n.customHeadersRemove,
                onPressed: _saving
                    ? null
                    : () => setState(() {
                        final r = _rows.removeAt(i);
                        r.name.dispose();
                        r.value.dispose();
                      }),
                icon: Icon(Icons.delete_outline_rounded, color: g.inkMuted),
              ),
            ],
          ),
          const SizedBox(height: 14),
        ],
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            HButton.glass(
              icon: Icons.add_rounded,
              label: l10n.customHeadersAdd,
              small: true,
              onPressed: _saving
                  ? null
                  : () => setState(() => _rows.add(_Row())),
            ),
            HButton.ghost(
              icon: _show
                  ? Icons.visibility_off_rounded
                  : Icons.visibility_rounded,
              label: _show ? l10n.customHeadersHide : l10n.customHeadersShow,
              small: true,
              onPressed: () => setState(() => _show = !_show),
            ),
          ],
        ),
        if (_error != null) ...[
          const SizedBox(height: 10),
          Semantics(
            liveRegion: true,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.error_rounded, size: 20, color: g.danger.fg),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _error!,
                    style: hText(context, 14.5, color: g.danger.fg),
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 18),
        HButton(
          key: const ValueKey('customHeadersSave'),
          full: true,
          icon: Icons.check_rounded,
          label: l10n.commonSave,
          loading: _saving,
          onPressed: _saving ? null : _save,
        ),
      ],
    );
  }
}
