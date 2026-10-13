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

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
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

class ExpensesEnvelopesScreen extends ConsumerWidget {
  const ExpensesEnvelopesScreen({super.key, this.showAppBar = false});

  final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(envelopesListControllerProvider);
    final controller = ref.read(envelopesListControllerProvider.notifier);
    final showArchived = state.statusFilter == 'archived';

    return Scaffold(
      appBar: showAppBar
          ? AppBar(title: Text(l10n.expensesEnvelopesTitle))
          : null,
      body: SafeArea(
        top: !showAppBar,
        child: Column(
          children: [
            SwitchListTile(
              title: Text(l10n.expensesEnvelopeShowArchived),
              value: showArchived,
              onChanged: (v) => controller.setStatusFilter(v ? 'archived' : ''),
            ),
            Expanded(child: _body(context, ref, state, l10n, controller)),
          ],
        ),
      ),
      floatingActionButton: showArchived
          ? null
          : FloatingActionButton(
              onPressed: () => _openCreate(context, controller),
              tooltip: l10n.expensesEnvelopesAdd,
              child: const Icon(Icons.add),
            ),
    );
  }

  Widget _body(
    BuildContext context,
    WidgetRef ref,
    EnvelopesListState state,
    AppLocalizations l10n,
    EnvelopesListController controller,
  ) {
    switch (state.status) {
      case EnvelopesListStatus.idle:
      case EnvelopesListStatus.loading:
        return const LoadingView();
      case EnvelopesListStatus.error:
        return ErrorView(
          message: l10n.expensesEnvelopesLoadError,
          onRetry: controller.load,
        );
      case EnvelopesListStatus.loaded:
        if (state.envelopes.isEmpty) {
          final archived = state.statusFilter == 'archived';
          return EmptyStateView(
            icon: Icons.savings_outlined,
            title: l10n.expensesEnvelopesEmpty,
            action: archived
                ? null
                : FilledButton.icon(
                    onPressed: () => _openCreate(context, controller),
                    icon: const Icon(Icons.add),
                    label: Text(l10n.expensesEnvelopesAdd),
                  ),
          );
        }
        return RefreshIndicator(
          onRefresh: controller.load,
          child: HoomiOneUiResponsiveContent(
            padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
            child: ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.only(
                top: HoomiSpacing.sm,
                // Clear the FAB.
                bottom: HoomiSpacing.xl * 3,
              ),
              itemCount: state.envelopes.length,
              separatorBuilder: (_, _) =>
                  const SizedBox(height: HoomiSpacing.sm),
              itemBuilder: (context, i) => _EnvelopeRow(
                envelope: state.envelopes[i],
                onChanged: controller.load,
              ),
            ),
          ),
        );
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

class _EnvelopeRow extends StatelessWidget {
  const _EnvelopeRow({required this.envelope, required this.onChanged});

  final EnvelopeOutV2 envelope;
  final Future<void> Function() onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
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

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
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
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      envelope.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  Text(
                    _formatCents(
                      envelope.currentBalance,
                      envelope.currency,
                      locale,
                    ),
                    style: theme.textTheme.titleSmall,
                  ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                subtitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall,
              ),
              if (target > 0) ...[
                const SizedBox(height: HoomiSpacing.sm),
                LinearProgressIndicator(
                  value: fraction,
                  semanticsLabel: l10n.expensesEnvelopeTargetAmount,
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  '${l10n.expensesEnvelopeTargetAmount}: '
                  '${_formatCents(envelope.targetAmount, envelope.currency, locale)}',
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ],
          ),
        ),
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
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();
    final dateFmt = DateFormat.yMMMd(locale);
    final state = ref.watch(envelopeFormControllerProvider(widget.editId));
    final saving = state.status == EnvelopeFormStatus.saving;
    final title = Text(
      _isEdit ? l10n.expensesEnvelopeFormEditTitle : l10n.expensesEnvelopesAdd,
    );

    if (_loadingExisting || (_isEdit && state.draft == null)) {
      // Keep the AppBar in loading/error states so Back always works.
      return Scaffold(
        appBar: AppBar(title: title),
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
      appBar: AppBar(title: title),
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
                  Container(
                    margin: const EdgeInsets.only(bottom: HoomiSpacing.md),
                    padding: const EdgeInsets.all(HoomiSpacing.sm),
                    decoration: BoxDecoration(
                      color: colors.dangerContainer,
                      borderRadius: BorderRadius.circular(HoomiSpacing.sm),
                    ),
                    child: Text(
                      l10n.expensesEnvelopeSaveError,
                      style: TextStyle(color: colors.danger),
                    ),
                  ),
                TextFormField(
                  controller: _name,
                  maxLength: 64,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    labelText: l10n.expensesEnvelopeFormNameLabel,
                    border: const OutlineInputBorder(),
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
                    border: const OutlineInputBorder(),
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
                  Text(
                    l10n.expensesEnvelopeFormNoAccounts,
                    style: TextStyle(color: colors.danger),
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
                      border: const OutlineInputBorder(),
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
                    border: const OutlineInputBorder(),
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
                    border: const OutlineInputBorder(),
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
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.expensesEnvelopeFormRolloverLabel),
                  value: _rolloverSurplus,
                  onChanged: (v) => setState(() => _rolloverSurplus = v),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                TextFormField(
                  controller: _notes,
                  maxLength: 1024,
                  decoration: InputDecoration(
                    labelText: l10n.expensesEnvelopeFormNotesLabel,
                    border: const OutlineInputBorder(),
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
      appBar: AppBar(
        title: Text(
          env?.name ?? l10n.expensesEnvelopesTitle,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: l10n.expensesEnvelopeFormEditTitle,
            onPressed: canMutate ? () => _openEdit(controller) : null,
          ),
          IconButton(
            icon: const Icon(Icons.archive_outlined),
            tooltip: l10n.expensesEnvelopeArchiveTitle,
            onPressed: canMutate
                ? () => _confirmArchive(context, controller)
                : null,
          ),
        ],
      ),
      body: SafeArea(child: _body(context, state, controller, locale, l10n)),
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
        return const LoadingView();
      case EnvelopeDetailSectionStatus.error:
        return ErrorView(
          message: l10n.expensesEnvelopeLoadError,
          onRetry: controller.load,
        );
      case EnvelopeDetailSectionStatus.loaded:
        final env = state.envelope!;
        final forecast = state.forecast;
        final eventFmt = DateFormat.yMMMd(locale).add_jm();
        return RefreshIndicator(
          onRefresh: () => controller.load(silent: true),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(HoomiSpacing.md),
            children: [
              _BalanceCard(env: env, locale: locale),
              const SizedBox(height: HoomiSpacing.md),
              if (forecast != null) ...[
                _SectionTitle(text: l10n.expensesEnvelopeForecastTitle),
                Wrap(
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
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    if (forecast.projectionDate != null)
                      Text(
                        l10n.expensesEnvelopeDueOn(
                          DateFormat.yMMMd(
                            locale,
                          ).format(forecast.projectionDate!),
                        ),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.md),
              ],
              _SectionTitle(text: l10n.expensesEnvelopeFundingEventsTitle),
              if (state.events.isEmpty)
                Text(l10n.expensesEnvelopeFundingEventsEmpty)
              else
                for (final e in state.events)
                  _FundingEventTile(
                    event: e,
                    currency: env.currency,
                    locale: locale,
                    dateFormat: eventFmt,
                  ),
            ],
          ),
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
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.expensesEnvelopeArchiveTitle),
        content: Text(l10n.expensesEnvelopeArchiveBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.commonCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.expensesEnvelopeArchiveCta),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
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
    final theme = Theme.of(context);
    final balance = int.tryParse(env.currentBalance) ?? 0;
    final target = int.tryParse(env.targetAmount) ?? 0;
    final fraction = target > 0 ? (balance / target).clamp(0.0, 1.0) : 0.0;
    final due = env.dueDate;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.expensesEnvelopeCurrentBalance,
              style: theme.textTheme.bodySmall,
            ),
            Text(
              _formatCents(env.currentBalance, env.currency, locale),
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            LinearProgressIndicator(
              value: fraction,
              semanticsLabel: l10n.expensesEnvelopeTargetAmount,
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              '${l10n.expensesEnvelopeTargetAmount}: '
              '${_formatCents(env.targetAmount, env.currency, locale)} · '
              '${l10n.expensesEnvelopeProgress((fraction * 100).round())}',
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              [
                _kindLabel(l10n, env.kind),
                '${_cadenceLabel(l10n, env.cadence)}: '
                    '${_formatCents(env.amountPerOccurrence, env.currency, locale)}',
                if (due != null)
                  l10n.expensesEnvelopeDueOn(
                    DateFormat.yMMMd(locale).format(due),
                  ),
              ].join(' · '),
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

class _FundingEventTile extends StatelessWidget {
  const _FundingEventTile({
    required this.event,
    required this.currency,
    required this.locale,
    required this.dateFormat,
  });

  final FundingEventOutV2 event;
  final String currency;
  final String locale;
  final DateFormat dateFormat;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final statusLabel = switch (event.status) {
      'applied' => l10n.expensesEnvelopeFundingEventApplied,
      'skipped' => l10n.expensesEnvelopeFundingEventSkipped,
      'pending' => l10n.expensesEnvelopeFundingEventPending,
      _ => event.status,
    };
    final when = event.occurredAt;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(_formatCents(event.amount, currency, locale)),
      subtitle: Text(
        when == null
            ? statusLabel
            : '$statusLabel · ${dateFormat.format(when.toLocal())}',
      ),
      leading: Icon(switch (event.status) {
        'applied' => Icons.check_circle_outline,
        'skipped' => Icons.skip_next_outlined,
        _ => Icons.schedule_outlined,
      }),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      child: Text(
        text,
        style: Theme.of(
          context,
        ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
      ),
    );
  }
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
        Text(label),
        const SizedBox(height: HoomiSpacing.xs),
        Wrap(
          spacing: HoomiSpacing.xs,
          runSpacing: HoomiSpacing.xs,
          children: [
            for (final o in options)
              ChoiceChip(
                label: Text(labelOf(o)),
                selected: o == value,
                onSelected: onChanged == null ? null : (_) => onChanged!(o),
              ),
          ],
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
          border: const OutlineInputBorder(),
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
