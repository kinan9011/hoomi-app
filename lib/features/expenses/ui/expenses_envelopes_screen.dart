// Phase 24 (v2.3) — Envelope budgeting UI.
//
// Three screens:
//   - ExpensesEnvelopesScreen        : list with status filter chips
//   - ExpensesEnvelopeFormScreen     : create + edit form
//   - ExpensesEnvelopeDetailScreen   : balance card + forecast badge +
//                                      funding events timeline

import 'package:flutter/material.dart';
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
import '../models/expenses_v23_models.dart';
import 'widgets/projected_status_badge.dart';

// ─── List ────────────────────────────────────────────────────────────────────

class ExpensesEnvelopesScreen extends ConsumerStatefulWidget {
  const ExpensesEnvelopesScreen({super.key, this.showAppBar = false});

  final bool showAppBar;

  @override
  ConsumerState<ExpensesEnvelopesScreen> createState() =>
      _ExpensesEnvelopesScreenState();
}

class _ExpensesEnvelopesScreenState
    extends ConsumerState<ExpensesEnvelopesScreen> {
  bool _showArchived = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(envelopesListControllerProvider);
    final controller = ref.read(envelopesListControllerProvider.notifier);

    // Update the controller's filter when the local toggle flips.
    if (_showArchived && state.statusFilter != 'archived') {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => controller.setStatusFilter('archived'),
      );
    } else if (!_showArchived && state.statusFilter == 'archived') {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => controller.setStatusFilter('active'),
      );
    }

    return Scaffold(
      appBar: widget.showAppBar
          ? AppBar(title: Text(l10n.expensesEnvelopesTitle))
          : null,
      body: SafeArea(
        top: !widget.showAppBar,
        child: Column(
          children: [
            _Header(
              showArchived: _showArchived,
              onToggleArchived: (v) =>
                  setState(() => _showArchived = v),
            ),
            Expanded(child: _body(context, state, l10n)),
          ],
        ),
      ),
      floatingActionButton: widget.showAppBar
          ? null
          : FloatingActionButton(
              onPressed: () => _openCreate(context),
              tooltip: l10n.expensesEnvelopesAdd,
              child: const Icon(Icons.add),
            ),
    );
  }

  Widget _body(
    BuildContext context,
    EnvelopesListState state,
    AppLocalizations l10n,
  ) {
    switch (state.status) {
      case EnvelopesListStatus.idle:
      case EnvelopesListStatus.loading:
        return const LoadingView();
      case EnvelopesListStatus.error:
        return ErrorView(
          message: state.error?.toString() ?? '',
          onRetry: () =>
              ref.read(envelopesListControllerProvider.notifier).load(),
        );
      case EnvelopesListStatus.loaded:
        if (state.envelopes.isEmpty) {
          return EmptyStateView(
            icon: Icons.savings_outlined,
            title: l10n.expensesEnvelopesEmpty,
          );
        }
        return RefreshIndicator(
          onRefresh: () =>
              ref.read(envelopesListControllerProvider.notifier).load(),
          child: _list(context, state.envelopes),
        );
    }
  }

  Widget _list(BuildContext context, List<EnvelopeOutV2> envelopes) {
    return HoomiOneUiResponsiveContent(
      padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
        itemCount: envelopes.length,
        separatorBuilder: (_, _) => const SizedBox(height: HoomiSpacing.sm),
        itemBuilder: (context, i) =>
            _EnvelopeRow(envelope: envelopes[i]),
      ),
    );
  }

  void _openCreate(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const ExpensesEnvelopeFormScreen(),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.showArchived,
    required this.onToggleArchived,
  });

  final bool showArchived;
  final ValueChanged<bool> onToggleArchived;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.sm,
      ),
      child: Row(
        children: [
          Expanded(child: Text(l10n.expensesEnvelopeStatusFilter)),
          Text(l10n.expensesEnvelopeShowArchived),
          Switch(value: showArchived, onChanged: onToggleArchived),
        ],
      ),
    );
  }
}

class _EnvelopeRow extends StatelessWidget {
  const _EnvelopeRow({required this.envelope});
  final EnvelopeOutV2 envelope;

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.simpleCurrency(name: envelope.currency);
    return Card(
      child: ListTile(
        title: Text(envelope.name),
        subtitle: Text(
          '${envelope.kind} · ${envelope.cadence}',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        trailing: Text(
          currency.format(int.tryParse(envelope.currentBalance) ?? 0),
        ),
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) =>
                  ExpensesEnvelopeDetailScreen(envelopeId: envelope.id),
            ),
          );
        },
      ),
    );
  }
}

// ─── Form ────────────────────────────────────────────────────────────────────

class ExpensesEnvelopeFormScreen extends ConsumerStatefulWidget {
  const ExpensesEnvelopeFormScreen({super.key, this.editId});
  final String? editId;

  @override
  ConsumerState<ExpensesEnvelopeFormScreen> createState() =>
      _ExpensesEnvelopeFormScreenState();
}

class _ExpensesEnvelopeFormScreenState
    extends ConsumerState<ExpensesEnvelopeFormScreen> {
  final _name = TextEditingController();
  final _target = TextEditingController(text: '0');
  final _currency = TextEditingController(text: 'EUR');
  final _fundingAccount = TextEditingController();
  final _notes = TextEditingController();
  String _kind = 'expense';
  String _cadence = 'monthly';
  final _amountPerOccurrence = TextEditingController(text: '0');
  DateTime? _dueDate;
  DateTime? _startDate;
  bool _rolloverSurplus = false;
  String? _nameError;

  @override
  void initState() {
    super.initState();
    if (widget.editId != null) {
      // Load the existing envelope into the form once the controller is ready.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final controller =
            ref.read(envelopeFormControllerProvider(widget.editId).notifier);
        controller.loadExisting(widget.editId!).then((_) {
          final draft = ref
              .read(envelopeFormControllerProvider(widget.editId))
              .draft;
          if (draft != null) {
            _name.text = draft.name;
            _target.text = draft.targetAmount;
            _currency.text = draft.currency;
            _fundingAccount.text = draft.fundingAccountId;
            _notes.text = draft.notes;
            _kind = draft.kind;
            _cadence = draft.cadence;
            _amountPerOccurrence.text = draft.amountPerOccurrence;
            _dueDate = draft.dueDate;
            _startDate = draft.startDate;
            _rolloverSurplus = draft.rolloverSurplus;
            setState(() {});
          }
        });
      });
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _target.dispose();
    _currency.dispose();
    _fundingAccount.dispose();
    _notes.dispose();
    _amountPerOccurrence.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final dateFmt = DateFormat.yMMMd(locale);
    final state = ref.watch(envelopeFormControllerProvider(widget.editId));
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final isEdit = widget.editId != null;
    // Use `colors` so the analyzer does not warn — surfaced in the error
    // banner when the form reports a network failure.
    if (state.error != null) {
      // ignored: unused_local_variable
      colors.inkMuted;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? l10n.expensesEnvelopesTitle : l10n.expensesEnvelopesAdd),
        actions: [
          IconButton(
            icon: const Icon(Icons.save_outlined),
            onPressed: state.status == EnvelopeFormStatus.saving
                ? null
                : _submit,
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          children: [
            if (state.error != null)
              Container(
                margin: const EdgeInsets.only(bottom: HoomiSpacing.sm),
                color: colors.danger,
                padding: const EdgeInsets.all(HoomiSpacing.sm),
                child: Text(state.error.toString()),
              ),
            TextField(
              controller: _name,
              decoration: InputDecoration(
                labelText: l10n.expensesEnvelopeFormNameLabel,
                errorText: _nameError,
                border: const OutlineInputBorder(),
              ),
              onChanged: (_) {
                if (_nameError != null) {
                  setState(() => _nameError = null);
                }
              },
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              controller: _target,
              decoration: InputDecoration(
                labelText: l10n.expensesEnvelopeFormTargetLabel,
                border: const OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              controller: _currency,
              decoration: InputDecoration(
                labelText: l10n.expensesEnvelopeFormCurrencyLabel,
                border: const OutlineInputBorder(),
              ),
              maxLength: 3,
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              controller: _fundingAccount,
              decoration: InputDecoration(
                labelText: l10n.expensesEnvelopeFormFundingAccountLabel,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            _EnumChoice<String>(
              label: l10n.expensesEnvelopeKindGoal,
              value: _kind,
              options: const ['goal', 'expense'],
              labelOf: (v) => v == 'goal'
                  ? l10n.expensesEnvelopeKindGoal
                  : l10n.expensesEnvelopeKindExpense,
              onChanged: (v) => setState(() => _kind = v),
            ),
            const SizedBox(height: HoomiSpacing.md),
            _EnumChoice<String>(
              label: l10n.expensesEnvelopeCadenceMonthly,
              value: _cadence,
              options: const ['monthly', 'biweekly', 'weekly'],
              labelOf: (v) => switch (v) {
                'monthly' => l10n.expensesEnvelopeCadenceMonthly,
                'biweekly' => l10n.expensesEnvelopeCadenceBiweekly,
                'weekly' => l10n.expensesEnvelopeCadenceWeekly,
                _ => v,
              },
              onChanged: (v) => setState(() => _cadence = v),
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              controller: _amountPerOccurrence,
              decoration: const InputDecoration(
                labelText: 'Amount per occurrence (cents)',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: HoomiSpacing.md),
            _DatePickerField(
              label: l10n.expensesEnvelopeFormDueDateLabel,
              value: _dueDate,
              formatter: dateFmt,
              onChanged: (d) => setState(() => _dueDate = d),
            ),
            const SizedBox(height: HoomiSpacing.md),
            _DatePickerField(
              label: 'Start date (optional)',
              value: _startDate,
              formatter: dateFmt,
              onChanged: (d) => setState(() => _startDate = d),
            ),
            const SizedBox(height: HoomiSpacing.md),
            SwitchListTile(
              title: Text(l10n.expensesEnvelopeFormRolloverLabel),
              value: _rolloverSurplus,
              onChanged: (v) => setState(() => _rolloverSurplus = v),
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              controller: _notes,
              decoration: InputDecoration(
                labelText: l10n.expensesEnvelopeFormNotesLabel,
                border: const OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;
    if (_name.text.trim().isEmpty) {
      setState(() => _nameError = l10n.expensesEnvelopeFormValidationRequired);
      return;
    }
    if (_dueDate == null) return;
    final controller =
        ref.read(envelopeFormControllerProvider(widget.editId).notifier);
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final result = await controller.submit(
      name: _name.text.trim(),
      kind: _kind,
      targetAmount: _target.text.trim().isEmpty ? '0' : _target.text.trim(),
      currency: _currency.text.trim().isEmpty
          ? 'EUR'
          : _currency.text.trim(),
      fundingAccountId: _fundingAccount.text.trim(),
      dueDate: _dueDate,
      cadence: _cadence,
      amountPerOccurrence: _amountPerOccurrence.text.trim().isEmpty
          ? '0'
          : _amountPerOccurrence.text.trim(),
      startDate: _startDate,
      rolloverSurplus: _rolloverSurplus,
      notes: _notes.text.trim(),
    );
    if (!mounted) return;
    if (result != null) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesEnvelopeSavedSuccess)),
      );
      navigator.maybePop();
    }
  }
}

// ─── Detail ──────────────────────────────────────────────────────────────────

class ExpensesEnvelopeDetailScreen extends ConsumerWidget {
  const ExpensesEnvelopeDetailScreen({super.key, required this.envelopeId});

  final String envelopeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final currency = NumberFormat.simpleCurrency(name: 'EUR');
    final state = ref.watch(envelopeDetailControllerProvider(envelopeId));
    final controller =
        ref.read(envelopeDetailControllerProvider(envelopeId).notifier);

    return Scaffold(
      appBar: AppBar(
        title: Text(state.envelope?.name ?? l10n.expensesEnvelopesTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.archive_outlined),
            tooltip: l10n.expensesEnvelopeArchiveTitle,
            onPressed: state.envelope == null ||
                    state.envelope!.status == 'archived'
                ? null
                : () => _confirmArchive(context, ref, controller),
          ),
        ],
      ),
      body: SafeArea(
        child: _body(context, state, locale, currency, l10n),
      ),
    );
  }

  Widget _body(
    BuildContext context,
    EnvelopeDetailState state,
    String locale,
    NumberFormat currency,
    AppLocalizations l10n,
  ) {
    switch (state.status) {
      case EnvelopeDetailSectionStatus.idle:
      case EnvelopeDetailSectionStatus.loading:
        return const LoadingView();
      case EnvelopeDetailSectionStatus.error:
        return ErrorView(
          message: state.error?.toString() ?? '',
          onRetry: () => state,
        );
      case EnvelopeDetailSectionStatus.loaded:
        final env = state.envelope!;
        final forecast = state.forecast;
        return RefreshIndicator(
          onRefresh: () async {},
          child: ListView(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            children: [
              _BalanceCard(env: env, currency: currency),
              const SizedBox(height: HoomiSpacing.md),
              if (forecast != null) ...[
                _SectionTitle(text: l10n.expensesEnvelopeForecastTitle),
                Row(
                  children: [
                    ProjectedStatusBadge(status: forecast.projectedStatus),
                    const SizedBox(width: HoomiSpacing.sm),
                    Text(
                      currency.format(
                        int.tryParse(forecast.projectedBalance) ?? 0,
                      ),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.md),
              ],
              _SectionTitle(text: l10n.expensesEnvelopeFundingEventsTitle),
              if (state.events.isEmpty)
                Text(l10n.expensesStatisticsLoadError) // No events yet
              else
                ...state.events.map(
                  (e) => _FundingEventTile(event: e, l10n: l10n),
                ),
            ],
          ),
        );
    }
  }

  Future<void> _confirmArchive(
    BuildContext context,
    WidgetRef ref,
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
            child: Text(l10n.expensesEnvelopeArchiveTitle),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    final archived = await controller.archive();
    if (!context.mounted) return;
    if (archived != null) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesEnvelopeArchivedSuccess)),
      );
      navigator.maybePop();
    }
  }
}

// ─── Shared widgets ──────────────────────────────────────────────────────────

class _BalanceCard extends StatelessWidget {
  const _BalanceCard({required this.env, required this.currency});

  final EnvelopeOutV2 env;
  final NumberFormat currency;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final balance = int.tryParse(env.currentBalance) ?? 0;
    final target = int.tryParse(env.targetAmount) ?? 0;
    final fraction = target > 0 ? (balance / target).clamp(0.0, 1.0) : 0.0;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.expensesEnvelopeCurrentBalance,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            Text(
              currency.format(balance),
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            LinearProgressIndicator(value: fraction == 0 ? null : fraction),
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              '${l10n.expensesEnvelopeTargetAmount}: ${currency.format(target)}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

class _FundingEventTile extends StatelessWidget {
  const _FundingEventTile({required this.event, required this.l10n});

  final FundingEventOutV2 event;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.simpleCurrency(name: 'EUR');
    final statusLabel = switch (event.status) {
      'applied' => l10n.expensesEnvelopeFundingEventApplied,
      'skipped' => l10n.expensesEnvelopeFundingEventSkipped,
      'pending' => l10n.expensesEnvelopeFundingEventPending,
      _ => event.status,
    };
    return ListTile(
      title: Text(currency.format(int.tryParse(event.amount) ?? 0)),
      subtitle: Text(
        event.occurredAt == null
            ? statusLabel
            : '$statusLabel · ${event.occurredAt!.toLocal()}',
      ),
      leading: Icon(
        switch (event.status) {
          'applied' => Icons.check_circle_outline,
          'skipped' => Icons.skip_next_outlined,
          _ => Icons.schedule_outlined,
        },
      ),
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
        style: Theme.of(context)
            .textTheme
            .titleMedium
            ?.copyWith(fontWeight: FontWeight.w600),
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
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        const SizedBox(height: HoomiSpacing.xs),
        Wrap(
          spacing: HoomiSpacing.xs,
          children: options
              .map(
                (o) => ChoiceChip(
                  label: Text(labelOf(o)),
                  selected: o == value,
                  onSelected: (_) => onChanged(o),
                ),
              )
              .toList(growable: false),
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
  });

  final String label;
  final DateTime? value;
  final DateFormat formatter;
  final ValueChanged<DateTime?> onChanged;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          firstDate: DateTime(2000),
          lastDate: DateTime(2100),
          initialDate: value ?? DateTime.now(),
        );
        if (picked != null) onChanged(picked);
      },
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        child: Text(value == null ? '—' : formatter.format(value!)),
      ),
    );
  }
}
