import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/modules_controller.dart';
import '../models/admin_models.dart';
import 'widgets/admin_form_helpers.dart';
import 'widgets/admin_section_body.dart';

class AdminModulesScreen extends ConsumerWidget {
  const AdminModulesScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(modulesControllerProvider);
    final notifier = ref.read(modulesControllerProvider.notifier);

    return Scaffold(
      // appBar: showAppBar ? _buildAppBar(context) : null,
      body: AdminSectionBody(
        title: l10n.adminModulesTitle,
        subtitle: l10n.adminModulesSubtitle,
        maxWidth: 720,
        onRefresh: notifier.load,
        errorMessage: state.sectionError == null
            ? null
            : adminErrorText(
                l10n,
                state.sectionError,
                l10n.adminModuleActionError,
              ),
        retryLabel: l10n.retry,
        onRetry: notifier.load,
        slivers: state.modules.when(
          skipLoadingOnRefresh: true,
          loading: () => const [
            SliverFillRemaining(hasScrollBody: false, child: LoadingView()),
          ],
          error: (_, _) => [
            SliverFillRemaining(
              hasScrollBody: false,
              child: ErrorView(
                message: l10n.adminModulesLoadError,
                retryLabel: l10n.retry,
                onRetry: notifier.load,
              ),
            ),
          ],
          data: (modules) => modules.isEmpty
              ? [
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: EmptyStateView(
                      icon: Icons.view_module_outlined,
                      title: l10n.adminModulesEmptyHeading,
                      subtitle: l10n.adminModulesEmptyBody,
                    ),
                  ),
                ]
              : [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Text(
                        l10n.adminScopeActiveCollection,
                        style: HoomiOneUi.subList(context)?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: HoomiOneUiInteractionBlock(
                      padding: EdgeInsets.zero,
                      child: Column(
                        children: [
                          for (var i = 0; i < modules.length; i++) ...[
                            _ModuleTile(
                              key: ValueKey(modules[i].id),
                              module: modules[i],
                              isToggling: state.actionId == modules[i].id,
                              locked: state.actionId != null,
                              onChanged: (enabled) =>
                                  notifier.toggleModule(modules[i].id, enabled),
                            ),
                            if (i != modules.length - 1)
                              const Divider(height: 1),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
        ),
      ),
    );
  }
}

class _ModuleTile extends StatelessWidget {
  const _ModuleTile({
    super.key,
    required this.module,
    required this.isToggling,
    required this.locked,
    required this.onChanged,
  });

  final AppModule module;
  final bool isToggling;
  final bool locked;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final warningColor =
        theme.extension<HoomiColors>()?.warning ?? colorScheme.tertiary;
    final notes = <Widget>[
      if (module.critical)
        _Badge(
          icon: Icons.lock_outline,
          label: l10n.adminModuleRequired,
          color: colorScheme.onSurfaceVariant,
        ),
      if (!module.allowed)
        _Badge(
          icon: Icons.info_outline,
          label: l10n.adminModuleNotInPlan,
          color: module.warning ? warningColor : colorScheme.onSurfaceVariant,
        ),
    ];

    return MergeSemantics(
      child: SwitchListTile(
        isThreeLine: notes.isNotEmpty && module.description.isNotEmpty,
        title: Text(module.name, style: HoomiOneUi.mainList(context)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (module.description.isNotEmpty)
              Text(
                module.description,
                style: HoomiOneUi.subList(
                  context,
                )?.copyWith(color: colorScheme.onSurfaceVariant),
              ),
            if (notes.isNotEmpty) ...[
              const SizedBox(height: 4),
              Wrap(spacing: 12, runSpacing: 4, children: notes),
            ],
          ],
        ),
        secondary: isToggling
            ? const SizedBox.square(
                dimension: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : Icon(
                Icons.extension_outlined,
                color: module.enabled
                    ? colorScheme.primary
                    : colorScheme.onSurfaceVariant,
              ),
        value: module.enabled,
        onChanged: module.critical || locked ? null : onChanged,
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.icon, required this.label, required this.color});

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.labelMedium?.copyWith(color: color),
          ),
        ),
      ],
    );
  }
}
