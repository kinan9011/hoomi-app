import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/expenses_repository.dart';
import '../data/expenses_templates_page_controller.dart';
import '../models/expenses_models.dart';
import 'widgets/expenses_template_form_sheet.dart';

/// Routed create / edit page for a template (`/expenses/templates/create`,
/// `/expenses/templates/:templateId/edit`).
///
/// Hosts the same [TemplateFormSheet] the templates screen opens as a bottom
/// sheet, so deep links get the full form (accounts, categories, schedule,
/// tags) with identical validation and money-unit handling instead of a
/// second, divergent form.
class ExpensesTemplateFormScreen extends ConsumerStatefulWidget {
  const ExpensesTemplateFormScreen({
    super.key,
    this.templateId,
    this.showAppBar = true,
  });

  final String? templateId;
  final bool showAppBar;

  @override
  ConsumerState<ExpensesTemplateFormScreen> createState() =>
      _ExpensesTemplateFormScreenState();
}

class _ExpensesTemplateFormScreenState
    extends ConsumerState<ExpensesTemplateFormScreen> {
  TemplateOut? _existing;
  bool _loadingExisting = false;
  bool _loadFailed = false;
  bool _initialized = false;

  bool get _isEdit => widget.templateId != null;

  @override
  void initState() {
    super.initState();
    // Lookup data (accounts, categories, tags) lives in the page controller;
    // load it when the page is opened directly via a deep link.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final state = ref.read(templatesPageControllerProvider);
      if (state.accounts.isEmpty && !state.loading) {
        ref.read(templatesPageControllerProvider.notifier).load();
      }
    });
    if (_isEdit) _loadExisting();
    _initialized = true;
  }

  Future<void> _loadExisting() async {
    final cached = ref
        .read(templatesPageControllerProvider)
        .templates
        .where((t) => t.id == widget.templateId)
        .firstOrNull;
    if (cached != null) {
      _existing = cached;
      return;
    }
    // Called from initState (before the first build) and from Retry.
    _loadingExisting = true;
    _loadFailed = false;
    if (_initialized) setState(() {});
    try {
      final tpl = await ref
          .read(expensesRepositoryProvider)
          .fetchTemplate(widget.templateId!);
      if (!mounted) return;
      setState(() {
        _existing = tpl;
        _loadingExisting = false;
      });
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[TemplateFormScreen] loadExisting failed');
      setState(() {
        _loadingExisting = false;
        _loadFailed = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final title = _isEdit ? l10n.templatesEditTitle : l10n.templatesCreateTitle;

    final Widget body;
    if (_loadingExisting) {
      body = const LoadingView();
    } else if (_isEdit && (_loadFailed || _existing == null)) {
      body = ErrorView(
        message: l10n.templatesLoadError,
        onRetry: _loadExisting,
      );
    } else {
      body = HoomiOneUiResponsiveContent(
        maxWidth: HoomiOneUi.formMaxContentWidth,
        child: TemplateFormSheet(template: _existing, showTitle: false),
      );
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      // Keep the bar in loading / error states too so the user can leave.
      appBar: widget.showAppBar
          ? shellTopBar(
              context,
              title: title,
              leading: TopBarLeading.close,
              actions: const [],
            )
          : null,
      body: SafeArea(top: !widget.showAppBar, child: body),
    );
  }
}
