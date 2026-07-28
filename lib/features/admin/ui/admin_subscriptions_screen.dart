import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/logging/logs.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/subscription_tiers_controller.dart';
import '../controllers/user_subscriptions_controller.dart';
import '../models/admin_models.dart';
import 'widgets/tier_list_tile.dart';
import 'widgets/user_tier_list_tile.dart';

class AdminSubscriptionsScreen extends ConsumerStatefulWidget {
  const AdminSubscriptionsScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  ConsumerState<AdminSubscriptionsScreen> createState() =>
      _AdminSubscriptionsScreenState();
}

class _AdminSubscriptionsScreenState
    extends ConsumerState<AdminSubscriptionsScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  late ScrollController _usersScrollController;
  String? _bulkTierId;
  bool _isBulkApplying = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      if (mounted) setState(() {});
    });
    _usersScrollController = ScrollController()..addListener(_onUsersScroll);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _usersScrollController.dispose();
    super.dispose();
  }

  void _onUsersScroll() {
    if (_usersScrollController.position.extentAfter < 200) {
      ref.read(userSubscriptionsControllerProvider.notifier).loadMore();
    }
  }

  Future<void> _openTierDialog(
    BuildContext context,
    AdminSubscriptionTier? existing,
  ) async {
    await showDialog<void>(
      context: context,
      builder: (ctx) => _TierDialog(existing: existing),
    );
  }

  Future<void> _applyBulk() async {
    final tierId = _bulkTierId;
    if (tierId == null || _isBulkApplying) return;
    final selectedIds = ref
        .read(userSubscriptionsControllerProvider)
        .selectedUserIds;
    setState(() => _isBulkApplying = true);
    try {
      await ref
          .read(userSubscriptionsControllerProvider.notifier)
          .bulkAssign(selectedIds.toList(), tierId);
    } finally {
      if (mounted) setState(() => _isBulkApplying = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      // appBar: widget.showAppBar ? _buildAppBar(context) : null,
      // AdminShell owns the title and navigation. Keep the tab control below
      // single-source if optional app bar support is enabled.
      body: SafeArea(
        top: false,
        child: HoomiOneUiResponsiveContent(
          child: Column(
            children: [
              HoomiOneUiViewingHeader(
                title: l10n.adminSubscriptionsTitle,
                subtitle: l10n.adminSubscriptionsSubtitle,
              ),
              TabBar(
                controller: _tabController,
                tabs: [
                  Tab(text: l10n.adminTiersTab),
                  Tab(text: l10n.adminUsersTab),
                ],
              ),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [_buildTiersTab(context), _buildUsersTab(context)],
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: _tabController.index == 0
          ? FloatingActionButton(
              onPressed: () => _openTierDialog(context, null),
              child: const Icon(Icons.add),
            )
          : null,
    );
  }

  Widget _buildTiersTab(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(subscriptionTiersControllerProvider);

    return Column(
      children: [
        if (state.sectionError != null)
          HoomiInlineErrorBanner(
            message: l10n.adminTierActionError,
            retryLabel: l10n.retry,
            onRetry: () =>
                ref.read(subscriptionTiersControllerProvider.notifier).load(),
          ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () async =>
                ref.read(subscriptionTiersControllerProvider.notifier).load(),
            child: state.tiers.when(
              loading: () => const LoadingView(),
              error: (_, _) => ErrorView(
                message: l10n.adminTiersLoadError,
                retryLabel: l10n.retry,
                onRetry: () => ref
                    .read(subscriptionTiersControllerProvider.notifier)
                    .load(),
              ),
              data: (tiers) {
                if (tiers.isEmpty) {
                  return EmptyStateView(
                    icon: Icons.layers_outlined,
                    title: l10n.adminTiersEmptyHeading,
                    subtitle: l10n.adminTiersEmptyBody,
                  );
                }
                return ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: tiers.length,
                  itemBuilder: (_, i) => TierListTile(
                    tier: tiers[i],
                    onEdit: () => _openTierDialog(context, tiers[i]),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildUsersTab(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(userSubscriptionsControllerProvider);
    final hoomiColors = Theme.of(context).extension<HoomiColors>();
    final colorScheme = Theme.of(context).colorScheme;

    final surfaceVariantColor =
        hoomiColors?.surfaceVariant ?? colorScheme.surfaceContainerHighest;
    final outlineVariantColor =
        hoomiColors?.outlineVariant ?? colorScheme.outlineVariant;

    return Stack(
      children: [
        Column(
          children: [
            if (state.sectionError != null)
              HoomiInlineErrorBanner(
                message: l10n.adminUserSubscriptionActionError,
                retryLabel: l10n.retry,
                onRetry: () => ref
                    .read(userSubscriptionsControllerProvider.notifier)
                    .load(),
              ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async => ref
                    .read(userSubscriptionsControllerProvider.notifier)
                    .load(),
                child: state.users.when(
                  loading: () => const LoadingView(),
                  error: (_, _) => ErrorView(
                    message: l10n.adminUserSubscriptionsLoadError,
                    retryLabel: l10n.retry,
                    onRetry: () => ref
                        .read(userSubscriptionsControllerProvider.notifier)
                        .load(),
                  ),
                  data: (users) {
                    if (users.isEmpty) {
                      return EmptyStateView(
                        icon: Icons.people_outline,
                        title: l10n.adminUsersTabEmptyHeading,
                        subtitle: l10n.adminUsersTabEmptyBody,
                      );
                    }
                    return ListView.builder(
                      controller: _usersScrollController,
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: EdgeInsets.only(
                        bottom: state.selectedUserIds.isNotEmpty ? 200 : 24,
                      ),
                      itemCount: users.length + (state.isLoadingMore ? 1 : 0),
                      itemBuilder: (_, i) {
                        if (i == users.length) {
                          return const SizedBox(
                            height: 56,
                            child: Center(child: CircularProgressIndicator()),
                          );
                        }
                        return UserTierListTile(
                          userSub: users[i],
                          tiers: state.tiers,
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
        // Bulk action bar
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: AnimatedSize(
            duration: HoomiOneUi.motionDuration(
              context,
              const Duration(milliseconds: 200),
            ),
            child: state.selectedUserIds.isEmpty
                ? const SizedBox.shrink()
                : Material(
                    color: surfaceVariantColor,
                    shape: Border(top: BorderSide(color: outlineVariantColor)),
                    child: SafeArea(
                      top: false,
                      child: _buildBulkBar(context, l10n, state, colorScheme),
                    ),
                  ),
          ),
        ),
      ],
    );
  }

  Widget _buildBulkBar(
    BuildContext context,
    AppLocalizations l10n,
    UserSubscriptionsState state,
    ColorScheme colorScheme,
  ) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final stack =
            constraints.maxWidth < 720 || HoomiOneUi.isLargeText(context);
        final selection = Row(
          children: [
            IconButton(
              tooltip: l10n.cancel,
              icon: const Icon(Icons.close),
              onPressed: _isBulkApplying
                  ? null
                  : () => ref
                        .read(userSubscriptionsControllerProvider.notifier)
                        .clearSelection(),
            ),
            Expanded(
              child: Text(
                l10n.adminUsersSelected(state.selectedUserIds.length),
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
          ],
        );
        final tierPicker = DropdownButtonFormField<String>(
          initialValue:
              _bulkTierId != null &&
                  state.tiers.any((tier) => tier.id == _bulkTierId)
              ? _bulkTierId
              : null,
          decoration: InputDecoration(labelText: l10n.adminAssignTier),
          items: state.tiers
              .map(
                (tier) =>
                    DropdownMenuItem(value: tier.id, child: Text(tier.name)),
              )
              .toList(),
          onChanged: _isBulkApplying
              ? null
              : (value) => setState(() => _bulkTierId = value),
        );
        final apply = FilledButton(
          onPressed: _bulkTierId != null && !_isBulkApplying
              ? _applyBulk
              : null,
          child: _isBulkApplying
              ? const SizedBox.square(
                  dimension: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(l10n.adminApply),
        );

        return Padding(
          padding: const EdgeInsets.all(HoomiSpacing.sm),
          child: stack
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    selection,
                    const SizedBox(height: HoomiSpacing.sm),
                    tierPicker,
                    const SizedBox(height: HoomiSpacing.sm),
                    apply,
                  ],
                )
              : Row(
                  children: [
                    Expanded(child: selection),
                    SizedBox(width: 240, child: tierPicker),
                    const SizedBox(width: HoomiSpacing.sm),
                    apply,
                  ],
                ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Private dialog: Add / Edit tier
// ---------------------------------------------------------------------------

class _TierDialog extends ConsumerStatefulWidget {
  const _TierDialog({this.existing});

  final AdminSubscriptionTier? existing;

  @override
  ConsumerState<_TierDialog> createState() => _TierDialogState();
}

class _TierDialogState extends ConsumerState<_TierDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _limitsCtrl;
  late final TextEditingController _priceCtrl;
  late final TextEditingController _stripeLinkCtrl;
  String? _limitsError;

  @override
  void initState() {
    super.initState();
    final t = widget.existing;
    _nameCtrl = TextEditingController(text: t?.name ?? '');
    _limitsCtrl = TextEditingController(
      text: t != null && t.limits.isNotEmpty ? jsonEncode(t.limits) : '',
    );
    _priceCtrl = TextEditingController(
      text: t != null ? t.price.toStringAsFixed(2) : '',
    );
    _stripeLinkCtrl = TextEditingController(text: t?.stripeLink ?? '');
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _limitsCtrl.dispose();
    _priceCtrl.dispose();
    _stripeLinkCtrl.dispose();
    super.dispose();
  }

  Future<void> _save(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _limitsError = null);

    // Parse limits JSON (T-27-06-01 mitigation)
    Map<String, dynamic> limits = {};
    final limitsText = _limitsCtrl.text.trim();
    if (limitsText.isNotEmpty) {
      try {
        final decoded = jsonDecode(limitsText);
        if (decoded is Map<String, dynamic>) {
          limits = decoded;
        } else {
          setState(() => _limitsError = l10n.adminTierLimitsObjectError);
          return;
        }
      } catch (e) {
        printLog('[AdminSubscriptionsScreen] _save limits JSON: $e');
        setState(() => _limitsError = l10n.adminTierLimitsJsonError);
        return;
      }
    }

    if (!_formKey.currentState!.validate()) return;

    final price = NumberFormat.decimalPattern(
      l10n.localeName,
    ).parse(_priceCtrl.text.trim()).toDouble();
    final stripeLink = _stripeLinkCtrl.text.trim();

    final input = SubscriptionTierInput(
      name: _nameCtrl.text.trim(),
      limits: limits,
      price: price,
      stripeLink: stripeLink.isEmpty ? null : stripeLink,
    );

    final notifier = ref.read(subscriptionTiersControllerProvider.notifier);
    if (widget.existing != null) {
      await notifier.updateTier(widget.existing!.id, input);
    } else {
      await notifier.createTier(input);
    }

    if (!context.mounted) return;
    final error = ref.read(subscriptionTiersControllerProvider).sectionError;
    if (error == null) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(subscriptionTiersControllerProvider);
    final isSubmitting = state.isSubmitting;
    final isEdit = widget.existing != null;

    return AlertDialog(
      title: Text(isEdit ? l10n.adminEditTier : l10n.adminAddTier),
      content: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width - 48 < 480
              ? MediaQuery.sizeOf(context).width - 48
              : 480,
        ),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _nameCtrl,
                  decoration: InputDecoration(labelText: l10n.adminTierName),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? l10n.requiredFieldError
                      : null,
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  controller: _limitsCtrl,
                  decoration: InputDecoration(
                    labelText: l10n.adminTierLimits,
                    hintText: l10n.adminTierLimitsHint,
                    errorText: _limitsError,
                  ),
                  maxLines: 4,
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  controller: _priceCtrl,
                  decoration: InputDecoration(labelText: l10n.adminTierPrice),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  validator: (v) {
                    num? value;
                    try {
                      value = NumberFormat.decimalPattern(
                        l10n.localeName,
                      ).parse(v?.trim() ?? '');
                    } on FormatException {
                      value = null;
                    }
                    if (value == null || value < 0) {
                      return l10n.nonNegativeNumberError;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  controller: _stripeLinkCtrl,
                  decoration: InputDecoration(
                    labelText: l10n.adminTierStripeLink,
                  ),
                  keyboardType: TextInputType.url,
                  textInputAction: TextInputAction.done,
                  validator: (value) {
                    final normalized = value?.trim() ?? '';
                    if (normalized.isEmpty) return null;
                    final uri = Uri.tryParse(normalized);
                    if (uri == null ||
                        uri.host.isEmpty ||
                        !uri.isScheme('https')) {
                      return l10n.validHttpsUrlError;
                    }
                    return null;
                  },
                  onFieldSubmitted: (_) => isSubmitting ? null : _save(context),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: isSubmitting ? null : () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: isSubmitting ? null : () => _save(context),
          child: isSubmitting
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(l10n.adminSaveChanges),
        ),
      ],
    );
  }
}
