import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/templates_match_controller.dart';
import '../models/expenses_models.dart';

/// Paste-a-payee glass sheet (dialog on desktop): returns the matched
/// [TemplateOut] via `Navigator.pop` (or null if cancelled).
///
/// Phase 104 — UI-07.
Future<TemplateOut?> showExpensesTemplateMatchDialog(BuildContext context) {
  return showGlassSheet<TemplateOut>(
    context,
    title: AppLocalizations.of(context)!.expensesTemplateMatchTitle,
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
    final g = context.glass;

    final trimmed = _keyword.trim();
    final state = trimmed.isEmpty
        ? const TemplatesMatchState.initial()
        : ref.watch(templatesMatchControllerProvider(trimmed));

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HField(
          controller: _controller,
          autofocus: true,
          hint: l10n.expensesTemplateMatchHint,
          icon: Icons.search_rounded,
          onChanged: _onChanged,
          onSubmitted: (value) {
            _debounce?.cancel();
            setState(() => _keyword = value.trim());
          },
        ),
        const SizedBox(height: HoomiSpacing.md),
        SizedBox(height: 240, child: _buildBody(state, g, l10n)),
        const SizedBox(height: HoomiSpacing.sm),
        HButton.glass(
          full: true,
          onPressed: () => Navigator.pop(context),
          label: l10n.commonCancel,
        ),
      ],
    );
  }

  Widget _buildBody(
    TemplatesMatchState state,
    HoomiGlass g,
    AppLocalizations l10n,
  ) {
    switch (state.status) {
      case TemplatesMatchStatus.initial:
        return Center(
          child: Text(
            l10n.expensesTemplateMatchHint,
            style: hText(context, 14, color: g.inkMuted),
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
              style: hText(context, 14, color: g.inkMuted),
            ),
          );
        }
        return ListView.builder(
          itemCount: state.matches.length,
          itemBuilder: (context, i) {
            final tpl = state.matches[i];
            return HRow(
              divider: i > 0,
              title: Text(tpl.name),
              subtitle: Text(
                tpl.comment.isEmpty ? tpl.templateType : tpl.comment,
              ),
              trailing: Icon(Icons.chevron_right_rounded, color: g.inkMuted),
              onTap: () => Navigator.pop(context, tpl),
            );
          },
        );
    }
  }
}
