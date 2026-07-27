import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/modules_controller.dart';
import '../models/admin_models.dart';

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

    return Scaffold(
      // appBar: showAppBar ? _buildAppBar(context) : null,
      body: SafeArea(
        child: Column(
          children: [
            if (state.sectionError != null)
              AuthErrorBanner(message: state.sectionError!),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async =>
                    ref.read(modulesControllerProvider.notifier).load(),
                child: state.modules.when(
                  loading: () => const LoadingView(),
                  error: (e, _) =>
                      ErrorView(message: l10n.adminModulesLoadError),
                  data: (modules) {
                    if (modules.isEmpty) {
                      return EmptyStateView(
                        icon: Icons.view_module_outlined,
                        title: l10n.adminModulesEmptyHeading,
                        subtitle: l10n.adminModulesEmptyBody,
                      );
                    }
                    return ListView.builder(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.symmetric(
                        vertical: HoomiSpacing.sm,
                      ),
                      itemCount: modules.length,
                      itemBuilder: (_, i) => _ModuleTile(module: modules[i]),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ModuleTile extends ConsumerWidget {
  const _ModuleTile({required this.module});

  final AppModule module;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(modulesControllerProvider);
    final isToggling = state.actionId == module.id;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.xs,
      ),
      child: SwitchListTile(
        title: Text(
          module.name,
          style: theme.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          module.description,
          style: theme.textTheme.bodySmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        secondary: isToggling
            ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : Icon(
                Icons.extension_outlined,
                color: colorScheme.onSurfaceVariant,
              ),
        value: module.enabled,
        activeThumbColor: colorScheme.primary,
        onChanged: isToggling
            ? null
            : (v) => ref
                  .read(modulesControllerProvider.notifier)
                  .toggleModule(module.id, v),
      ),
    );
  }
}
