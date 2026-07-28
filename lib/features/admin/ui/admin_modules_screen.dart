import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/modules_controller.dart';
import '../models/admin_models.dart';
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
        onRefresh: notifier.load,
        errorMessage: state.sectionError == null
            ? null
            : l10n.adminModuleActionError,
        retryLabel: l10n.retry,
        onRetry: notifier.load,
        slivers: state.modules.when(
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
                    child: HoomiOneUiInteractionBlock(
                      padding: EdgeInsets.zero,
                      child: Column(
                        children: [
                          for (
                            var index = 0;
                            index < modules.length;
                            index++
                          ) ...[
                            _ModuleTile(
                              key: ValueKey(modules[index].id),
                              module: modules[index],
                              isToggling: state.actionId == modules[index].id,
                              onChanged: (enabled) => notifier.toggleModule(
                                modules[index].id,
                                enabled,
                              ),
                            ),
                            if (index != modules.length - 1)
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
    required this.onChanged,
  });

  final AppModule module;
  final bool isToggling;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SwitchListTile(
      title: Text(module.name, style: HoomiOneUi.mainList(context)),
      subtitle: Text(
        module.description,
        style: HoomiOneUi.subList(
          context,
        )?.copyWith(color: colorScheme.onSurfaceVariant),
      ),
      secondary: isToggling
          ? const SizedBox.square(
              dimension: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Icon(Icons.extension_outlined, color: colorScheme.onSurfaceVariant),
      value: module.enabled,
      onChanged: isToggling ? null : onChanged,
    );
  }
}
