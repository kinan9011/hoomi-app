import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/ui/auth_error_banner.dart';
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
    if (tierId == null) return;
    final selectedIds = ref
        .read(userSubscriptionsControllerProvider)
        .selectedUserIds;
    await ref
        .read(userSubscriptionsControllerProvider.notifier)
        .bulkAssign(selectedIds.toList(), tierId);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      // appBar: widget.showAppBar ? _buildAppBar(context) : null,
      // AdminShell owns the title and navigation. Keep the tab control below
      // single-source if optional app bar support is enabled.
      body: SafeArea(
        child: Column(
          children: [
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
          AuthErrorBanner(message: state.sectionError!),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () async =>
                ref.read(subscriptionTiersControllerProvider.notifier).load(),
            child: state.tiers.when(
              loading: () => const LoadingView(),
              error: (e, _) => ErrorView(message: l10n.adminTiersLoadError),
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
              AuthErrorBanner(message: state.sectionError!),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async => ref
                    .read(userSubscriptionsControllerProvider.notifier)
                    .load(),
                child: state.users.when(
                  loading: () => const LoadingView(),
                  error: (e, _) =>
                      ErrorView(message: l10n.adminUserSubscriptionsLoadError),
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
                      padding: const EdgeInsets.only(bottom: 80),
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
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: state.selectedUserIds.isNotEmpty ? 64.0 : 0.0,
            decoration: BoxDecoration(
              color: surfaceVariantColor,
              border: Border(top: BorderSide(color: outlineVariantColor)),
            ),
            child: state.selectedUserIds.isNotEmpty
                ? _buildBulkBar(context, l10n, state, colorScheme)
                : const SizedBox.shrink(),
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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => ref
                .read(userSubscriptionsControllerProvider.notifier)
                .clearSelection(),
          ),
          Text(
            l10n.adminUsersSelected(state.selectedUserIds.length),
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const Spacer(),
          DropdownButton<String>(
            value:
                _bulkTierId != null &&
                    state.tiers.any((t) => t.id == _bulkTierId)
                ? _bulkTierId
                : null,
            hint: Text(l10n.adminAssignTier),
            items: state.tiers
                .map(
                  (t) => DropdownMenuItem<String>(
                    value: t.id,
                    child: Text(t.name),
                  ),
                )
                .toList(),
            onChanged: (v) => setState(() => _bulkTierId = v),
          ),
          const SizedBox(width: HoomiSpacing.sm),
          FilledButton(
            onPressed: _bulkTierId != null ? _applyBulk : null,
            child: Text(l10n.adminApply),
          ),
          const SizedBox(width: HoomiSpacing.md),
        ],
      ),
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

    final price = double.parse(_priceCtrl.text.trim());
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
                    final value = double.tryParse(v?.trim() ?? '');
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
