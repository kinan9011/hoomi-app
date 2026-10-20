// Phase 24 (v2.3) — Envelope budgeting UI.
//
// Three screens:
//   - ExpensesEnvelopesScreen        : list with archived toggle
//   - ExpensesEnvelopeFormScreen     : create + edit form
//   - ExpensesEnvelopeDetailScreen   : balance card + forecast badge +
//                                      funding events timeline
//
// Money on the wire is int64 cents (FLUTTER_HANDOFF_v2.3 §money); the UI
// reads and writes major units.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/envelopes_controller.dart';
import '../models/expenses_models.dart';
import '../models/expenses_v23_models.dart';
import 'widgets/projected_status_badge.dart';
import '../models/expenses_money.dart';

// ─── Money helpers ───────────────────────────────────────────────────────────

/// Formats an int64-cents wire string in [currency] for [locale].
String _formatCents(String cents, String currency, String locale) {
  final code = currency.trim().toUpperCase();
  final fmt = NumberFormat.simpleCurrency(
    locale: locale,
    name: code.isEmpty ? null : code,
  );
  return fmt.format((int.tryParse(cents) ?? 0) / 100);
}

/// Parses a user-typed major-unit amount ("12.5", "12,50", "1 200") to cents.
/// Returns null when empty/invalid.
int? _parseMajorToCents(String text) {
  final v = parseExpensesAmount(text);
  return v == null ? null : (v * 100).round();
}

/// Cents wire string → editable major-unit text ("12.50" → "12.5").
String _centsToInput(String cents) {
  final v = (int.tryParse(cents) ?? 0) / 100;
  if (v == 0) return '';
  return v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(2);
}

String _kindLabel(AppLocalizations l10n, String kind) => kind == 'goal'
    ? l10n.expensesEnvelopeKindGoal
    : l10n.expensesEnvelopeKindExpense;

String _cadenceLabel(AppLocalizations l10n, String cadence) =>
    switch (cadence) {
      'monthly' => l10n.expensesEnvelopeCadenceMonthly,
      'biweekly' => l10n.expensesEnvelopeCadenceBiweekly,
      'weekly' => l10n.expensesEnvelopeCadenceWeekly,
      _ => cadence,
    };

// ─── List ────────────────────────────────────────────────────────────────────

/// Envelopes list (List pattern): archived toggle, one glass card per
/// envelope with its balance and target progress.
class ExpensesEnvelopesScreen extends ConsumerWidget {
  const ExpensesEnvelopesScreen({super.key, this.showAppBar = false});

  /// Draws its own glass top bar (the routed screen has no shell bar).
  final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(envelopesListControllerProvider);
    final controller = ref.read(envelopesListControllerProvider.notifier);
    final showArchived = state.statusFilter == 'archived';
    void setArchived(bool v) => controller.setStatusFilter(v ? 'archived' : '');

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: showArchived
          ? null
          : HFab(
              label: l10n.expensesEnvelopesAdd,
              onPressed: () => _openCreate(context, controller),
            ),
      body: GlassScreen(
        top: showAppBar ? shellTopBar(context) : null,
        onRefresh: controller.load,
        children: [
          BigTitle(
            title: l10n.expensesEnvelopesTitle,
            subtitle: state.status == EnvelopesListStatus.loaded
                ? l10n.moneyEnvelopesCount(state.envelopes.length)
                : null,
            module: HoomiModule.expenses,
          ),
          GlassList(
            children: [
              HRow(
                title: Text(l10n.expensesEnvelopeShowArchived),
                onTap: () => setArchived(!showArchived),
                trailing: HToggle(
                  value: showArchived,
                  onChanged: setArchived,
                  semanticLabel: l10n.expensesEnvelopeShowArchived,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ..._body(context, state, l10n, controller),
          // Keeps the last card clear of the floating Add button.
          if (!showArchived) const SizedBox(height: 72),
        ],
      ),
    );
  }

  List<Widget> _body(
    BuildContext context,
    EnvelopesListState state,
    AppLocalizations l10n,
    EnvelopesListController controller,
  ) {
    switch (state.status) {
      case EnvelopesListStatus.idle:
      case EnvelopesListStatus.loading:
        return const [_StateBox(child: LoadingView())];
      case EnvelopesListStatus.error:
        return [
          _StateBox(
            child: ErrorView(
              message: l10n.expensesEnvelopesLoadError,
              onRetry: controller.load,
            ),
          ),
        ];
      case EnvelopesListStatus.loaded:
        if (state.envelopes.isEmpty) {
          final archived = state.statusFilter == 'archived';
          return [
            EmptyStateView(
              icon: Icons.savings_outlined,
              title: l10n.expensesEnvelopesEmpty,
              action: archived
                  ? null
                  : HButton(
                      onPressed: () => _openCreate(context, controller),
                      icon: Icons.add_rounded,
                      label: l10n.expensesEnvelopesAdd,
                    ),
            ),
          ];
        }
        return [
          for (final envelope in state.envelopes)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _EnvelopeRow(
                envelope: envelope,
                onChanged: controller.load,
              ),
            ),
        ];
    }
  }

  Future<void> _openCreate(
    BuildContext context,
    EnvelopesListController controller,
  ) async {
    final saved = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => const ExpensesEnvelopeFormScreen()),
    );
    if (saved == true) await controller.load();
  }
}

/// Loading / error body with room to centre in, below the title.
class _StateBox extends StatelessWidget {
  const _StateBox({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: const BoxConstraints(minHeight: 320),
    child: child,
  );
}

class _EnvelopeRow extends StatelessWidget {
  const _EnvelopeRow({required this.envelope, required this.onChanged});

  final EnvelopeOutV2 envelope;
  final Future<void> Function() onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final locale = Localizations.localeOf(context).toString();
    final balance = int.tryParse(envelope.currentBalance) ?? 0;
    final target = int.tryParse(envelope.targetAmount) ?? 0;
    final fraction = target > 0 ? (balance / target).clamp(0.0, 1.0) : 0.0;
    final archived = envelope.status == 'archived';
    final due = envelope.dueDate;
    final subtitle = [
      _kindLabel(l10n, envelope.kind),
      _cadenceLabel(l10n, envelope.cadence),
      if (due != null)
        l10n.expensesEnvelopeDueOn(DateFormat.yMMMd(locale).format(due)),
      if (envelope.status == 'completed') l10n.expensesEnvelopeStatusCompleted,
    ].join(' · ');

    return GlassCard(
      // GET /envelopes/{id} 404s for archived envelopes — nothing to open.
      onTap: archived
          ? null
          : () async {
              await Navigator.of(context).push<void>(
                MaterialPageRoute(
                  builder: (_) =>
                      ExpensesEnvelopeDetailScreen(envelopeId: envelope.id),
                ),
              );
              // Balance/name may have changed (edit, archive, new funding).
              await onChanged();
            },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  envelope.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: hText(context, 16, weight: FontWeight.w700),
                ),
              ),
              const SizedBox(width: 12),
              Flexible(
                child: Text(
                  _formatCents(
                    envelope.currentBalance,
                    envelope.currency,
                    locale,
                  ),
                  textAlign: TextAlign.end,
                  style: hText(context, 16, weight: FontWeight.w800),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: hText(context, 14, color: g.inkSoft),
          ),
          if (target > 0) ...[
            const SizedBox(height: 12),
            HBar(
              value: fraction,
              hue: HoomiModule.expenses.hue,
              semanticLabel: l10n.expensesEnvelopeTargetAmount,
            ),
            const SizedBox(height: 6),
            Text(
              '${l10n.expensesEnvelopeTargetAmount}: '
              '${_formatCents(envelope.targetAmount, envelope.currency, locale)}',
              style: hText(context, 13, color: g.inkSoft),
            ),
          ],
        ],
      ),
    );
  }
}

// ─── Form ────────────────────────────────────────────────────────────────────

/// Pops `true` after a successful save.
class ExpensesEnvelopeFormScreen extends ConsumerStatefulWidget {
  const ExpensesEnvelopeFormScreen({super.key, this.editId});
  final String? editId;

  @override
  ConsumerState<ExpensesEnvelopeFormScreen> createState() =>
      _ExpensesEnvelopeFormScreenState();
}

class _ExpensesEnvelopeFormScreenState
    extends ConsumerState<ExpensesEnvelopeFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _target = TextEditingController();
  final _currency = TextEditingController(text: 'EUR');
  final _notes = TextEditingController();
  final _amountPerOccurrence = TextEditingController();
  String? _fundingAccountId;
  String _kind = 'expense';
  String _cadence = 'monthly';
  DateTime? _dueDate;
  DateTime? _startDate;
  bool _rolloverSurplus = false;
  bool _dueDateMissing = false;
  bool _loadingExisting = false;

  bool get _isEdit => widget.editId != null;

  @override
  void initState() {
    super.initState();
    if (_isEdit) {
      _loadingExisting = true;
      WidgetsBinding.instance.addPostFrameCallback((_) => _loadExisting());
    }
  }

  Future<void> _loadExisting() async {
    if (!mounted) return;
    setState(() => _loadingExisting = true);
    final provider = envelopeFormControllerProvider(widget.editId);
    await ref.read(provider.notifier).loadExisting(widget.editId!);
    if (!mounted) return;
    final draft = ref.read(provider).draft;
    setState(() {
      _loadingExisting = false;
      if (draft == null) return;
      _name.text = draft.name;
      _target.text = _centsToInput(draft.targetAmount);
      _currency.text = draft.currency.toUpperCase();
      _fundingAccountId = draft.fundingAccountId.isEmpty
          ? null
          : draft.fundingAccountId;
      _notes.text = draft.notes;
      _kind = draft.kind;
      _cadence = draft.cadence;
      _amountPerOccurrence.text = _centsToInput(draft.amountPerOccurrence);
      _dueDate = draft.dueDate;
      _startDate = draft.startDate;
      _rolloverSurplus = draft.rolloverSurplus;
    });
  }

  @override
  void dispose() {
    _name.dispose();
    _target.dispose();
    _currency.dispose();
    _notes.dispose();
    _amountPerOccurrence.dispose();
    super.dispose();
  }

  String? _amountValidator(String? v, AppLocalizations l10n) {
    final cents = _parseMajorToCents(v ?? '');
    return (cents == null || cents <= 0)
        ? l10n.expensesEnvelopeFormAmountInvalid
        : null;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final locale = Localizations.localeOf(context).toString();
    final dateFmt = DateFormat.yMMMd(locale);
    final state = ref.watch(envelopeFormControllerProvider(widget.editId));
    final saving = state.status == EnvelopeFormStatus.saving;
    final topBar = shellTopBar(
      context,
      title: _isEdit
          ? l10n.expensesEnvelopeFormEditTitle
          : l10n.expensesEnvelopesAdd,
      leading: TopBarLeading.close,
      actions: const [],
    );

    if (_loadingExisting || (_isEdit && state.draft == null)) {
      // Keep the top bar in loading/error states so Close always works.
      return Scaffold(
        backgroundColor: Colors.transparent,
        appBar: topBar,
        body: SafeArea(
          child: _loadingExisting
              ? const LoadingView()
              : ErrorView(
                  message: l10n.expensesEnvelopeLoadError,
                  onRetry: _loadExisting,
                ),
        ),
      );
    }

    final accountsAsync = ref.watch(envelopeFundingAccountsProvider);
    final accounts = accountsAsync.valueOrNull ?? const <AccountOut>[];

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: topBar,
      bottomNavigationBar: HoomiOneUiSubmitBar(
        isSubmitting: saving,
        submitLabel: l10n.commonSave,
        cancelLabel: l10n.commonCancel,
        onCancel: saving ? null : () => Navigator.of(context).maybePop(),
        onSubmit: saving ? null : _submit,
      ),
      body: SafeArea(
        child: HoomiOneUiResponsiveContent(
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              children: [
                if (state.status == EnvelopeFormStatus.error)
                  HBanner(
                    tone: HTone.danger,
                    icon: Icons.error_outline_rounded,
                    title: l10n.expensesEnvelopeSaveError,
                    margin: const EdgeInsets.only(bottom: HoomiSpacing.md),
                  ),
                TextFormField(
                  controller: _name,
                  maxLength: 64,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    labelText: l10n.expensesEnvelopeFormNameLabel,
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? l10n.expensesEnvelopeFormValidationRequired
                      : null,
                ),
                const SizedBox(height: HoomiSpacing.sm),
                _EnumChoice<String>(
                  label: l10n.expensesEnvelopeFormKindLabel,
                  value: _kind,
                  options: const ['goal', 'expense'],
                  labelOf: (v) => _kindLabel(l10n, v),
                  // The backend can't change an envelope's kind after create.
                  onChanged: _isEdit ? null : (v) => setState(() => _kind = v),
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  controller: _target,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,\s]')),
                  ],
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    labelText: l10n.expensesEnvelopeFormTargetAmountLabel,
                    suffixText: _currency.text.toUpperCase(),
                  ),
                  validator: (v) => _amountValidator(v, l10n),
                ),
                const SizedBox(height: HoomiSpacing.md),
                if (accountsAsync.hasError)
                  ErrorView(
                    message: l10n.expensesEnvelopeLoadError,
                    onRetry: () =>
                        ref.invalidate(envelopeFundingAccountsProvider),
                  )
                else if (accountsAsync.isLoading && accounts.isEmpty)
                  const LinearProgressIndicator()
                else if (accounts.isEmpty)
                  Row(
                    children: [
                      Icon(Icons.error_outline_rounded, color: g.danger.fg),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          l10n.expensesEnvelopeFormNoAccounts,
                          style: hText(context, 14, color: g.danger.fg),
                        ),
                      ),
                    ],
                  )
                else
                  DropdownButtonFormField<String>(
                    initialValue: accounts.any((a) => a.id == _fundingAccountId)
                        ? _fundingAccountId
                        : null,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText:
                          l10n.expensesEnvelopeFormFundingAccountPickerLabel,
                    ),
                    items: [
                      for (final a in accounts)
                        DropdownMenuItem(
                          value: a.id,
                          child: Text(
                            '${a.name} (${a.currency.toUpperCase()})',
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                    ],
                    validator: (v) => v == null
                        ? l10n.expensesEnvelopeFormValidationRequired
                        : null,
                    onChanged: (v) {
                      final account = accounts
                          .where((a) => a.id == v)
                          .firstOrNull;
                      setState(() {
                        _fundingAccountId = v;
                        // The envelope tracks money of its funding account.
                        if (account != null && account.currency.isNotEmpty) {
                          _currency.text = account.currency.toUpperCase();
                        }
                      });
                    },
                  ),
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  controller: _currency,
                  maxLength: 3,
                  textCapitalization: TextCapitalization.characters,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp('[A-Za-z]')),
                  ],
                  decoration: InputDecoration(
                    labelText: l10n.expensesEnvelopeFormCurrencyLabel,
                  ),
                  onChanged: (_) => setState(() {}),
                  validator: (v) => (v == null || v.trim().length != 3)
                      ? l10n.expensesEnvelopeFormValidationRequired
                      : null,
                ),
                const SizedBox(height: HoomiSpacing.sm),
                _EnumChoice<String>(
                  label: l10n.expensesEnvelopeFormCadenceLabel,
                  value: _cadence,
                  options: const ['monthly', 'biweekly', 'weekly'],
                  labelOf: (v) => _cadenceLabel(l10n, v),
                  onChanged: (v) => setState(() => _cadence = v),
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  controller: _amountPerOccurrence,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,\s]')),
                  ],
                  decoration: InputDecoration(
                    labelText:
                        l10n.expensesEnvelopeFormAmountPerOccurrenceLabel,
                    suffixText: _currency.text.toUpperCase(),
                  ),
                  validator: (v) => _amountValidator(v, l10n),
                ),
                const SizedBox(height: HoomiSpacing.md),
                _DatePickerField(
                  label: l10n.expensesEnvelopeFormDueDateLabel,
                  value: _dueDate,
                  formatter: dateFmt,
                  errorText: _dueDateMissing
                      ? l10n.expensesEnvelopeFormDueDateRequired
                      : null,
                  onChanged: (d) => setState(() {
                    _dueDate = d;
                    _dueDateMissing = false;
                  }),
                ),
                // PATCH ignores startDate, so it is only editable on create.
                if (!_isEdit) ...[
                  const SizedBox(height: HoomiSpacing.md),
                  _DatePickerField(
                    label: l10n.expensesEnvelopeFormStartDateLabel,
                    value: _startDate,
                    formatter: dateFmt,
                    onChanged: (d) => setState(() => _startDate = d),
                    onClear: () => setState(() => _startDate = null),
                    clearTooltip: l10n.expensesTransactionsAllClear,
                  ),
                ],
                const SizedBox(height: HoomiSpacing.sm),
                HRow(
                  title: Text(l10n.expensesEnvelopeFormRolloverLabel),
                  onTap: () =>
                      setState(() => _rolloverSurplus = !_rolloverSurplus),
                  trailing: HToggle(
                    value: _rolloverSurplus,
                    onChanged: (v) => setState(() => _rolloverSurplus = v),
                    semanticLabel: l10n.expensesEnvelopeFormRolloverLabel,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                TextFormField(
                  controller: _notes,
                  maxLength: 1024,
                  decoration: InputDecoration(
                    labelText: l10n.expensesEnvelopeFormNotesLabel,
                  ),
                  maxLines: 3,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;
    final valid = _formKey.currentState?.validate() ?? false;
    setState(() => _dueDateMissing = _dueDate == null);
    if (!valid || _dueDate == null) return;
    final controller = ref.read(
      envelopeFormControllerProvider(widget.editId).notifier,
    );
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final result = await controller.submit(
      name: _name.text.trim(),
      kind: _kind,
      targetAmount: _parseMajorToCents(_target.text)!.toString(),
      currency: _currency.text.trim().toUpperCase(),
      fundingAccountId: _fundingAccountId,
      dueDate: _dueDate,
      cadence: _cadence,
      amountPerOccurrence: _parseMajorToCents(
        _amountPerOccurrence.text,
      )!.toString(),
      startDate: _isEdit ? null : _startDate,
      rolloverSurplus: _rolloverSurplus,
      notes: _notes.text.trim(),
    );
    if (!mounted) return;
    if (result != null) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesEnvelopeSavedSuccess)),
      );
      navigator.pop(true);
    }
  }
}

// ─── Detail ──────────────────────────────────────────────────────────────────

class ExpensesEnvelopeDetailScreen extends ConsumerStatefulWidget {
  const ExpensesEnvelopeDetailScreen({super.key, required this.envelopeId});

  final String envelopeId;

  @override
  ConsumerState<ExpensesEnvelopeDetailScreen> createState() =>
      _ExpensesEnvelopeDetailScreenState();
}

class _ExpensesEnvelopeDetailScreenState
    extends ConsumerState<ExpensesEnvelopeDetailScreen> {
  bool _archiving = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final provider = envelopeDetailControllerProvider(widget.envelopeId);
    final state = ref.watch(provider);
    final controller = ref.read(provider.notifier);
    final env = state.envelope;
    final canMutate = env != null && env.status != 'archived' && !_archiving;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: shellTopBar(
          context,
          actions: [
            HIconButton(
              icon: Icons.edit_outlined,
              label: l10n.expensesEnvelopeFormEditTitle,
              onPressed: canMutate ? () => _openEdit(controller) : null,
            ),
            HIconButton(
              icon: Icons.archive_outlined,
              label: l10n.expensesEnvelopeArchiveTitle,
              onPressed: canMutate
                  ? () => _confirmArchive(context, controller)
                  : null,
            ),
          ],
        ),
        onRefresh: state.status == EnvelopeDetailSectionStatus.loaded
            ? () => controller.load(silent: true)
            : null,
        children: [_body(context, state, controller, locale, l10n)],
      ),
    );
  }

  Widget _body(
    BuildContext context,
    EnvelopeDetailState state,
    EnvelopeDetailController controller,
    String locale,
    AppLocalizations l10n,
  ) {
    switch (state.status) {
      case EnvelopeDetailSectionStatus.idle:
      case EnvelopeDetailSectionStatus.loading:
        return const _StateBox(child: LoadingView());
      case EnvelopeDetailSectionStatus.error:
        return _StateBox(
          child: ErrorView(
            message: l10n.expensesEnvelopeLoadError,
            onRetry: controller.load,
          ),
        );
      case EnvelopeDetailSectionStatus.loaded:
        final env = state.envelope!;
        final forecast = state.forecast;
        final dateFmt = DateFormat.yMMMd(locale);
        final eventFmt = DateFormat.yMMMd(locale).add_jm();
        final due = env.dueDate;
        return DetailLayout(
          hero: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              HeroTitle(title: env.name, subtitle: _kindLabel(l10n, env.kind)),
              const SizedBox(height: 16),
              _BalanceCard(env: env, locale: locale),
            ],
          ),
          body: [
            const SizedBox(height: 16),
            HFacts(
              facts: [
                HFact(
                  label: l10n.expensesEnvelopeFormCadenceLabel,
                  value:
                      '${_cadenceLabel(l10n, env.cadence)}: '
                      '${_formatCents(env.amountPerOccurrence, env.currency, locale)}',
                  icon: Icons.event_repeat_rounded,
                ),
                HFact(
                  label: l10n.expensesEnvelopeFormDueDateLabel,
                  value: due == null ? null : dateFmt.format(due),
                  icon: Icons.event_outlined,
                ),
              ],
            ),
            if (forecast != null) ...[
              SecTitle(title: l10n.expensesEnvelopeForecastTitle),
              GlassCard(
                child: Wrap(
                  spacing: HoomiSpacing.sm,
                  runSpacing: HoomiSpacing.xs,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    ProjectedStatusBadge(status: forecast.projectedStatus),
                    Text(
                      _formatCents(
                        forecast.projectedBalance,
                        env.currency,
                        locale,
                      ),
                      style: hText(context, 18, weight: FontWeight.w800),
                    ),
                    if (forecast.projectionDate != null)
                      Text(
                        l10n.expensesEnvelopeDueOn(
                          dateFmt.format(forecast.projectionDate!),
                        ),
                        style: hText(context, 14, color: context.glass.inkSoft),
                      ),
                  ],
                ),
              ),
            ],
            SecTitle(title: l10n.expensesEnvelopeFundingEventsTitle),
            if (state.events.isEmpty)
              GlassCard(child: Text(l10n.expensesEnvelopeFundingEventsEmpty))
            else
              HHistory(
                rows: [
                  for (final e in state.events)
                    _fundingEventRow(l10n, e, env.currency, locale, eventFmt),
                ],
              ),
          ],
        );
    }
  }

  Future<void> _openEdit(EnvelopeDetailController controller) async {
    final saved = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => ExpensesEnvelopeFormScreen(editId: widget.envelopeId),
      ),
    );
    if (saved == true) await controller.load(silent: true);
  }

  Future<void> _confirmArchive(
    BuildContext context,
    EnvelopeDetailController controller,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final confirmed = await ConfirmDeleteSheet.show(
      context,
      icon: Icons.archive_outlined,
      title: l10n.expensesEnvelopeArchiveTitle,
      description: l10n.expensesEnvelopeArchiveBody,
      destructiveLabel: l10n.expensesEnvelopeArchiveCta,
      keepLabel: l10n.commonCancel,
    );
    if (!confirmed || !mounted) return;
    setState(() => _archiving = true);
    final archived = await controller.archive();
    if (!mounted) return;
    setState(() => _archiving = false);
    if (archived != null) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesEnvelopeArchivedSuccess)),
      );
      navigator.pop();
    } else {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesEnvelopeArchiveError)),
      );
    }
  }
}

// ─── Shared widgets ──────────────────────────────────────────────────────────

class _BalanceCard extends StatelessWidget {
  const _BalanceCard({required this.env, required this.locale});

  final EnvelopeOutV2 env;
  final String locale;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final balance = int.tryParse(env.currentBalance) ?? 0;
    final target = int.tryParse(env.targetAmount) ?? 0;
    final fraction = target > 0 ? (balance / target).clamp(0.0, 1.0) : 0.0;
    return GlassCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.expensesEnvelopeCurrentBalance,
            style: hText(context, 14, color: g.inkSoft),
          ),
          const SizedBox(height: 4),
          Text(
            _formatCents(env.currentBalance, env.currency, locale),
            style: hText(
              context,
              40,
              weight: FontWeight.w800,
              letterSpacing: -1,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 14),
          HBar(
            value: fraction,
            hue: HoomiModule.expenses.hue,
            semanticLabel: l10n.expensesEnvelopeTargetAmount,
          ),
          const SizedBox(height: 8),
          Text(
            '${l10n.expensesEnvelopeTargetAmount}: '
            '${_formatCents(env.targetAmount, env.currency, locale)} · '
            '${l10n.expensesEnvelopeProgress((fraction * 100).round())}',
            style: hText(context, 13, color: g.inkSoft),
          ),
        ],
      ),
    );
  }
}

HHistoryRow _fundingEventRow(
  AppLocalizations l10n,
  FundingEventOutV2 event,
  String currency,
  String locale,
  DateFormat dateFormat,
) {
  final statusLabel = switch (event.status) {
    'applied' => l10n.expensesEnvelopeFundingEventApplied,
    'skipped' => l10n.expensesEnvelopeFundingEventSkipped,
    'pending' => l10n.expensesEnvelopeFundingEventPending,
    _ => event.status,
  };
  final when = event.occurredAt;
  return HHistoryRow(
    icon: switch (event.status) {
      'applied' => Icons.check_circle_outline,
      'skipped' => Icons.skip_next_outlined,
      _ => Icons.schedule_outlined,
    },
    title: _formatCents(event.amount, currency, locale),
    subtitle: when == null
        ? statusLabel
        : '$statusLabel · ${dateFormat.format(when.toLocal())}',
  );
}

class _EnumChoice<T> extends StatelessWidget {
  const _EnumChoice({
    required this.label,
    required this.value,
    required this.options,
    required this.labelOf,
    required this.onChanged,
  });

  final String label;
  final T value;
  final List<T> options;
  final String Function(T) labelOf;

  /// null = read-only (chips render disabled).
  final ValueChanged<T>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: hText(context, 14.5, weight: FontWeight.w800)),
        const SizedBox(height: HoomiSpacing.sm),
        // Read-only (edit of the kind): dimmed, not tappable.
        Opacity(
          opacity: onChanged == null ? 0.6 : 1,
          child: Wrap(
            spacing: HoomiSpacing.sm,
            runSpacing: HoomiSpacing.sm,
            children: [
              for (final o in options)
                HChip(
                  label: labelOf(o),
                  selected: o == value,
                  onTap: onChanged == null ? null : () => onChanged!(o),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DatePickerField extends StatelessWidget {
  const _DatePickerField({
    required this.label,
    required this.value,
    required this.formatter,
    required this.onChanged,
    this.errorText,
    this.onClear,
    this.clearTooltip,
  });

  final String label;
  final DateTime? value;
  final DateFormat formatter;
  final ValueChanged<DateTime?> onChanged;
  final String? errorText;
  final VoidCallback? onClear;
  final String? clearTooltip;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        final now = DateTime.now();
        final firstDate = DateTime(2000);
        final lastDate = DateTime(2100);
        var initial = value ?? now;
        if (initial.isBefore(firstDate)) initial = firstDate;
        if (initial.isAfter(lastDate)) initial = lastDate;
        final picked = await showDatePicker(
          context: context,
          firstDate: firstDate,
          lastDate: lastDate,
          initialDate: initial,
        );
        if (picked != null) onChanged(picked);
      },
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          errorText: errorText,
          suffixIcon: value != null && onClear != null
              ? IconButton(
                  tooltip: clearTooltip,
                  icon: const Icon(Icons.clear),
                  onPressed: onClear,
                )
              : const Icon(Icons.event_outlined),
        ),
        child: Text(value == null ? '—' : formatter.format(value!)),
      ),
    );
  }
}
