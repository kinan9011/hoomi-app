import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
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
                      padding: const EdgeInsetsDirectional.only(
                        start: 4,
                        bottom: 12,
                      ),
                      child: Text(
                        l10n.adminScopeActiveCollection,
                        style: hText(context, 14, color: context.glass.inkSoft),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: GlassList(
                      children: [
                        for (final module in modules)
                          _ModuleTile(
                            key: ValueKey(module.id),
                            module: module,
                            isToggling: state.actionId == module.id,
                            locked: state.actionId != null,
                            onChanged: (enabled) =>
                                notifier.toggleModule(module.id, enabled),
                          ),
                      ],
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
    final g = context.glass;
    final canToggle = !module.critical && !locked;
    final notes = <Widget>[
      if (module.critical)
        HPill(label: l10n.adminModuleRequired, icon: Icons.lock_outline),
      if (!module.allowed)
        HPill(
          label: l10n.adminModuleNotInPlan,
          icon: Icons.info_outline,
          tone: module.warning ? HTone.warn : HTone.info,
        ),
    ];

    // With the switch shown it says the name, and the description and
    // notes follow as the hint, each read once. While toggling (spinner) the
    // row reads its own text.
    final hint = [
      module.description,
      if (module.critical) l10n.adminModuleRequired,
      if (!module.allowed) l10n.adminModuleNotInPlan,
    ].where((s) => s.isNotEmpty).join('\n');
    final readBySwitch = !isToggling;
    return MergeSemantics(
      child: Semantics(
        hint: readBySwitch && hint.isNotEmpty ? hint : null,
        child: HRow(
          leading: Opacity(
            opacity: module.enabled ? 1 : 0.55,
            child: ModIcon(
              hue: g.hue,
              icon: Icons.extension_outlined,
              size: 40,
            ),
          ),
          title: ExcludeSemantics(
            excluding: readBySwitch,
            child: Text(module.name),
          ),
          subtitle: ExcludeSemantics(
            excluding: readBySwitch,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (module.description.isNotEmpty) Text(module.description),
                if (notes.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Wrap(spacing: 8, runSpacing: 6, children: notes),
                ],
              ],
            ),
          ),
          onTap: canToggle ? () => onChanged(!module.enabled) : null,
          trailing: isToggling
              ? const SizedBox.square(
                  dimension: 44,
                  child: Padding(
                    padding: EdgeInsets.all(10),
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                )
              : HToggle(
                  value: module.enabled,
                  semanticLabel: module.name,
                  enabled: canToggle,
                  onChanged: onChanged,
                ),
        ),
      ),
    );
  }
}
