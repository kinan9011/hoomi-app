import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/filter_controls.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/subscription_tiers_controller.dart';
import '../controllers/user_subscriptions_controller.dart';
import '../models/admin_models.dart';
import 'widgets/admin_feedback.dart';
import 'widgets/admin_search_field.dart';
import 'widgets/admin_section_body.dart';
import 'widgets/manage_subscription_dialog.dart';
import 'widgets/tier_form_dialog.dart';
import 'widgets/tier_list_tile.dart';
import 'widgets/user_tier_list_tile.dart';

enum _SubscriptionsView { tiers, users }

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
    extends ConsumerState<AdminSubscriptionsScreen> {
  _SubscriptionsView _view = _SubscriptionsView.tiers;

  Future<void> _refresh() => Future.wait([
    ref.read(subscriptionTiersControllerProvider.notifier).load(),
    ref.read(userSubscriptionsControllerProvider.notifier).load(),
  ]);

  Future<void> _openTierForm(AdminSubscriptionTier? existing) async {
    final l10n = AppLocalizations.of(context)!;
    final saved = await showAdminTierForm(context, existing: existing);
    if (!saved || !mounted) return;
    showAdminSnackBar(
      context,
      existing == null ? l10n.adminTierCreated : l10n.adminTierSaved,
    );
    // Tier names and active flags show on the users tab too.
    ref.read(userSubscriptionsControllerProvider.notifier).load();
  }

  Future<void> _manage(UserSubscription user) async {
    final l10n = AppLocalizations.of(context)!;
    final saved = await showManageSubscriptionDialog(
      context,
      user: user,
      assignableTiers: ref
          .read(subscriptionTiersControllerProvider)
          .assignableTiers,
    );
    if (saved && mounted) {
      showAdminSnackBar(context, l10n.adminSubscriptionUpdated);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final tiersState = ref.watch(subscriptionTiersControllerProvider);
    final usersState = ref.watch(userSubscriptionsControllerProvider);
    final showBulkBar =
        _view == _SubscriptionsView.users &&
        usersState.selectedUserIds.isNotEmpty;

    return Scaffold(
      // appBar: widget.showAppBar ? _buildAppBar(context) : null,
      // AdminShell owns the title and navigation.
      body: AdminSectionBody(
        title: l10n.adminSubscriptionsTitle,
        subtitle: l10n.adminSubscriptionsSubtitle,
        maxWidth: kAdminListMaxWidth,
        onRefresh: _refresh,
        slivers: [
          // The add button sits beside the view switch rather than in the
          // header: next to the large title it squeezes it on phones.
          SliverToBoxAdapter(
            child: LayoutBuilder(
              builder: (context, c) => Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: HoomiSpacing.sm,
                runSpacing: HoomiSpacing.sm,
                children: [
                  HoomiViewToggle<_SubscriptionsView>(
                    // Icon-only (with tooltips) when the labels would not fit.
                    showLabels:
                        c.maxWidth >= 340 && !HoomiOneUi.isLargeText(context),
                    selected: _view,
                    onChanged: (view) => setState(() => _view = view),
                    options: [
                      HoomiViewOption(
                        value: _SubscriptionsView.tiers,
                        icon: Icons.layers_outlined,
                        label: l10n.adminTiersTab,
                      ),
                      HoomiViewOption(
                        value: _SubscriptionsView.users,
                        icon: Icons.people_outline,
                        label: l10n.adminUsersTab,
                      ),
                    ],
                  ),
                  if (_view == _SubscriptionsView.tiers)
                    HButton(
                      onPressed: () => _openTierForm(null),
                      icon: Icons.add,
                      label: l10n.adminAddTier,
                    ),
                ],
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: HoomiSpacing.md)),
          ...switch (_view) {
            _SubscriptionsView.tiers => _tierSlivers(l10n, tiersState),
            _SubscriptionsView.users => _userSlivers(
              l10n,
              usersState,
              tiersState,
            ),
          },
        ],
      ),
      bottomNavigationBar: showBulkBar
          ? _BulkAssignBar(
              selectedCount: usersState.selectedUserIds.length,
              tiers: tiersState.assignableTiers,
              busy: usersState.isBusy,
            )
          : null,
    );
  }

  List<Widget> _tierSlivers(
    AppLocalizations l10n,
    SubscriptionTiersState state,
  ) {
    final notifier = ref.read(subscriptionTiersControllerProvider.notifier);
    return state.tiers.when(
      loading: () => const [
        SliverFillRemaining(hasScrollBody: false, child: LoadingView()),
      ],
      error: (_, _) => [
        SliverFillRemaining(
          hasScrollBody: false,
          child: ErrorView(
            message: l10n.adminTiersLoadError,
            retryLabel: l10n.retry,
            onRetry: notifier.load,
          ),
        ),
      ],
      data: (tiers) => tiers.isEmpty
          ? [
              SliverFillRemaining(
                hasScrollBody: false,
                child: EmptyStateView(
                  icon: Icons.layers_outlined,
                  title: l10n.adminTiersEmptyHeading,
                  subtitle: l10n.adminTiersEmptyBody,
                ),
              ),
            ]
          : [
              SliverList.separated(
                itemCount: tiers.length,
                itemBuilder: (_, i) => TierListTile(
                  key: ValueKey(tiers[i].id),
                  tier: tiers[i],
                  onEdit: () => _openTierForm(tiers[i]),
                ),
                separatorBuilder: (_, _) =>
                    const SizedBox(height: HoomiSpacing.sm),
              ),
            ],
    );
  }

  List<Widget> _userSlivers(
    AppLocalizations l10n,
    UserSubscriptionsState state,
    SubscriptionTiersState tiersState,
  ) {
    final notifier = ref.read(userSubscriptionsControllerProvider.notifier);
    final tiers = tiersState.tiers.valueOrNull ?? const [];
    final visible = state.visibleUsers;
    final allVisibleSelected =
        visible.isNotEmpty &&
        visible.every((u) => state.selectedUserIds.contains(u.userId));

    return [
      SliverToBoxAdapter(
        child: AdminSearchField(
          hintText: l10n.adminUsersSearch,
          initialValue: state.searchQuery,
          onChanged: notifier.setSearchQuery,
        ),
      ),
      const SliverToBoxAdapter(child: SizedBox(height: HoomiSpacing.sm)),
      ...state.users.when(
        loading: () => const [
          SliverFillRemaining(hasScrollBody: false, child: LoadingView()),
        ],
        error: (_, _) => [
          SliverFillRemaining(
            hasScrollBody: false,
            child: ErrorView(
              message: l10n.adminUserSubscriptionsLoadError,
              retryLabel: l10n.retry,
              onRetry: notifier.load,
            ),
          ),
        ],
        data: (users) => visible.isEmpty
            ? [
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: EmptyStateView(
                    icon: Icons.people_outline,
                    title: users.isEmpty
                        ? l10n.adminUsersTabEmptyHeading
                        : l10n.adminNoMatchesHeading,
                    subtitle: users.isEmpty
                        ? l10n.adminUsersTabEmptyBody
                        : l10n.adminUsersEmptyBody,
                  ),
                ),
              ]
            : [
                SliverToBoxAdapter(
                  child: Builder(
                    builder: (context) => CheckboxListTile(
                      value: allVisibleSelected,
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: EdgeInsets.zero,
                      onChanged: state.isBusy
                          ? null
                          : (_) => notifier.toggleSelectVisible(),
                      title: Text(l10n.adminSelectAllVisible),
                      subtitle: Text(
                        l10n.adminUsersCount(visible.length),
                        style: hText(context, 14, color: context.glass.inkSoft),
                      ),
                    ),
                  ),
                ),
                AdminCardSliver(
                  itemCount: visible.length,
                  itemBuilder: (_, i) => UserTierListTile(
                    key: ValueKey(visible[i].userId),
                    userSub: visible[i],
                    tiers: tiers,
                    onManage: () => _manage(visible[i]),
                  ),
                ),
              ],
      ),
    ];
  }
}

/// Bottom bar for giving every selected user one tier. Stacks vertically on
/// narrow windows and at large text sizes.
class _BulkAssignBar extends ConsumerStatefulWidget {
  const _BulkAssignBar({
    required this.selectedCount,
    required this.tiers,
    required this.busy,
  });

  final int selectedCount;
  final List<AdminSubscriptionTier> tiers;
  final bool busy;

  @override
  ConsumerState<_BulkAssignBar> createState() => _BulkAssignBarState();
}

class _BulkAssignBarState extends ConsumerState<_BulkAssignBar> {
  String? _tierId;

  Future<void> _apply() async {
    final l10n = AppLocalizations.of(context)!;
    final tier = widget.tiers.where((t) => t.id == _tierId).firstOrNull;
    if (tier == null || widget.busy) return;
    final count = widget.selectedCount;
    final confirmed = await confirmAdminAction(
      context,
      title: l10n.adminBulkAssignTitle(tier.name),
      body: l10n.adminBulkAssignBody(count),
      confirmLabel: l10n.adminApply,
    );
    if (!confirmed || !mounted) return;
    final failed = await ref
        .read(userSubscriptionsControllerProvider.notifier)
        .bulkAssign(tier.id);
    if (!mounted || failed == null) return;
    showAdminSnackBar(
      context,
      failed == 0
          ? l10n.adminBulkAssignDone(count)
          : l10n.adminBulkAssignPartial(failed),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final tierId = widget.tiers.any((t) => t.id == _tierId) ? _tierId : null;
    final busy = widget.busy;

    final selection = Row(
      children: [
        HIconButton(
          label: l10n.adminClearSelection,
          icon: Icons.close_rounded,
          onPressed: busy
              ? null
              : () => ref
                    .read(userSubscriptionsControllerProvider.notifier)
                    .clearSelection(),
        ),
        Expanded(
          child: Text(
            l10n.adminUsersSelected(widget.selectedCount),
            style: hText(context, 15, weight: FontWeight.w600),
          ),
        ),
      ],
    );
    final picker = DropdownButtonFormField<String>(
      initialValue: tierId,
      isExpanded: true,
      decoration: InputDecoration(labelText: l10n.adminAssignTier),
      items: [
        for (final tier in widget.tiers)
          DropdownMenuItem(
            value: tier.id,
            child: Text(tier.name, overflow: TextOverflow.ellipsis),
          ),
      ],
      onChanged: busy ? null : (value) => setState(() => _tierId = value),
    );
    final apply = HButton(
      onPressed: tierId != null && !busy ? _apply : null,
      loading: busy,
      label: l10n.adminApply,
    );

    return GlassSurface(
      decoration: g.bar,
      blur: g.barBlur,
      child: SafeArea(
        top: false,
        child: HoomiOneUiResponsiveContent(
          maxWidth: kAdminListMaxWidth,
          shrinkWrapHeight: true,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final stack =
                    constraints.maxWidth < 640 ||
                    HoomiOneUi.isLargeText(context);
                if (stack) {
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      selection,
                      const SizedBox(height: HoomiSpacing.sm),
                      picker,
                      const SizedBox(height: HoomiSpacing.sm),
                      apply,
                    ],
                  );
                }
                return Row(
                  children: [
                    Expanded(child: selection),
                    const SizedBox(width: HoomiSpacing.sm),
                    SizedBox(width: 240, child: picker),
                    const SizedBox(width: HoomiSpacing.sm),
                    apply,
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
