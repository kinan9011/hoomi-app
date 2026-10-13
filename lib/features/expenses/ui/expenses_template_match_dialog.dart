import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/templates_match_controller.dart';
import '../models/expenses_models.dart';

/// Paste-a-payee dialog: returns the matched [TemplateOut] via
/// `Navigator.pop` (or null if cancelled).
///
/// Phase 104 — UI-07.
Future<TemplateOut?> showExpensesTemplateMatchDialog(BuildContext context) {
  return showDialog<TemplateOut>(
    context: context,
    builder: (_) => const _ExpensesTemplateMatchDialog(),
  );
}

class _ExpensesTemplateMatchDialog extends ConsumerStatefulWidget {
  const _ExpensesTemplateMatchDialog();

  @override
  ConsumerState<_ExpensesTemplateMatchDialog> createState() =>
      _ExpensesTemplateMatchDialogState();
}

class _ExpensesTemplateMatchDialogState
    extends ConsumerState<_ExpensesTemplateMatchDialog> {
  final _controller = TextEditingController();
  String _keyword = '';
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  /// Debounced so a pasted / typed payee triggers one search, not one per
  /// keystroke.
  void _onChanged(String value) {
    final next = value.trim();
    _debounce?.cancel();
    if (next == _keyword) return;
    _debounce = Timer(const Duration(milliseconds: 300), () {
      if (mounted) setState(() => _keyword = next);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    final trimmed = _keyword.trim();
    final state = trimmed.isEmpty
        ? const TemplatesMatchState.initial()
        : ref.watch(templatesMatchControllerProvider(trimmed));

    return AlertDialog(
      title: Text(l10n.expensesTemplateMatchTitle),
      content: SizedBox(
        width: double.maxFinite,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _controller,
              autofocus: true,
              decoration: InputDecoration(
                hintText: l10n.expensesTemplateMatchHint,
              ),
              onChanged: _onChanged,
              textInputAction: TextInputAction.search,
              onSubmitted: (value) {
                _debounce?.cancel();
                setState(() => _keyword = value.trim());
              },
            ),
            const SizedBox(height: HoomiSpacing.md),
            SizedBox(height: 240, child: _buildBody(state, colors, l10n)),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.commonCancel),
        ),
      ],
    );
  }

  Widget _buildBody(
    TemplatesMatchState state,
    HoomiColors colors,
    AppLocalizations l10n,
  ) {
    switch (state.status) {
      case TemplatesMatchStatus.initial:
        return Center(
          child: Text(
            l10n.expensesTemplateMatchHint,
            style: TextStyle(color: colors.inkMuted),
          ),
        );
      case TemplatesMatchStatus.loading:
        return const LoadingView();
      case TemplatesMatchStatus.error:
        return ErrorView(
          message: l10n.expensesTemplateMatchLoadError,
          onRetry: () => ref
              .read(templatesMatchControllerProvider(_keyword.trim()).notifier)
              .match(),
          retryLabel: l10n.commonRetry,
        );
      case TemplatesMatchStatus.loaded:
        if (state.matches.isEmpty) {
          return Center(
            child: Text(
              l10n.expensesTemplateMatchEmpty,
              style: TextStyle(color: colors.inkMuted),
            ),
          );
        }
        return ListView.separated(
          itemCount: state.matches.length,
          separatorBuilder: (_, _) => const Divider(height: 1),
          itemBuilder: (context, i) {
            final tpl = state.matches[i];
            return ListTile(
              title: Text(tpl.name, overflow: TextOverflow.ellipsis),
              subtitle: Text(
                tpl.comment.isEmpty ? tpl.templateType : tpl.comment,
              ),
              onTap: () => Navigator.pop(context, tpl),
            );
          },
        );
    }
  }
}
