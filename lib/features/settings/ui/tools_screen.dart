import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/permissions/auth_user_permissions.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth_controller.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../../auth/ui/auth_fields.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../controllers/tools_controller.dart';
import 'widgets/settings_error_text.dart';
import 'widgets/settings_row_icon.dart';

/// Tools hub (Hub pattern): import/export/backup links, maintenance
/// utilities and the owner-only wipe, each a `GlassList` of rows. Utilities
/// and the wipe ask in a glass sheet first.
class ToolsScreen extends ConsumerWidget {
  const ToolsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(toolsControllerProvider);
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final user = ref.watch(authControllerProvider).user;
    final canEdit = user?.can('items:edit') ?? false;
    // Wiping needs the collection's Owner role (403 owner_required).
    final canWipe = user?.isCollectionOwner ?? false;
    final canBackup =
        (user?.isSuperuser ?? false) || (user?.can('backups:view') ?? false);

    Widget spinner() => const SizedBox.square(
      dimension: 24,
      child: CircularProgressIndicator(strokeWidth: 2),
    );

    Widget link(IconData icon, String title, String body, VoidCallback onTap) =>
        HRow(
          leading: SettingsRowIcon(icon),
          title: Text(title),
          subtitle: Text(body),
          trailing: ExcludeSemantics(
            child: Icon(Icons.chevron_right_rounded, color: g.inkMuted),
          ),
          onTap: onTap,
        );

    Widget utility(
      ToolsAction action,
      IconData icon,
      String title,
      String body,
    ) => HRow(
      leading: SettingsRowIcon(icon),
      title: Text(title),
      subtitle: Text(body),
      trailing: state.running == action ? spinner() : null,
      onTap: state.isSubmitting
          ? null
          : () => _runUtility(context, ref, action, title, body),
    );

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: shellTopBar(context),
        children: [
          BigTitle(title: l10n.toolsTile),
          if (state.sectionError != null)
            AuthErrorBanner(
              message: settingsErrorText(
                l10n,
                state.sectionError,
                fallback: l10n.toolsOperationFailed,
              ),
            ),

          SecTitle(title: l10n.toolsSectionData),
          GlassList(
            children: [
              link(
                Icons.swap_vert_rounded,
                l10n.importsTitle,
                l10n.toolsCsvExportDescription,
                () => context.push(Routes.settingsImports_),
              ),
              link(
                Icons.move_down_rounded,
                l10n.migrationHubTitle,
                l10n.migrationSettingsSubtitle,
                () => context.push(Routes.importHub_),
              ),
              if (canBackup)
                link(
                  Icons.backup_outlined,
                  l10n.adminBackupTitle,
                  l10n.toolsBackupExportDescription,
                  () => context.push(Routes.adminBackup_),
                ),
            ],
          ),

          if (canEdit) ...[
            SecTitle(title: l10n.toolsSectionUtilities),
            GlassList(
              children: [
                utility(
                  ToolsAction.ensureAssetIds,
                  Icons.tag_outlined,
                  l10n.toolsUtilityEnsureAssetIds,
                  l10n.toolsUtilityEnsureAssetIdsDescription,
                ),
                utility(
                  ToolsAction.setPrimaryPhotos,
                  Icons.photo_outlined,
                  l10n.toolsUtilitySetPrimaryPhotos,
                  l10n.toolsUtilitySetPrimaryPhotosDescription,
                ),
                utility(
                  ToolsAction.createMissingThumbnails,
                  Icons.image_outlined,
                  l10n.toolsUtilityCreateThumbnails,
                  l10n.toolsUtilityCreateThumbnailsDescription,
                ),
                utility(
                  ToolsAction.zeroItemTimeFields,
                  Icons.schedule_outlined,
                  l10n.toolsUtilityZeroDatetimes,
                  l10n.toolsUtilityZeroDatetimesDescription,
                ),
                utility(
                  ToolsAction.ensureImportRefs,
                  Icons.numbers_outlined,
                  l10n.toolsUtilityEnsureImportReferences,
                  l10n.toolsUtilityEnsureImportReferencesDescription,
                ),
              ],
            ),
          ],

          if (canWipe) ...[
            SecTitle(title: l10n.toolsSectionDangerZone),
            GlassList(
              children: [
                HRow(
                  leading: const SettingsRowIcon(
                    Icons.delete_forever_outlined,
                    danger: true,
                  ),
                  title: Text(
                    l10n.toolsWipeTitle,
                    style: TextStyle(color: g.danger.fg),
                  ),
                  subtitle: Text(l10n.toolsWipeBody),
                  trailing: state.running == ToolsAction.wipeInventory
                      ? spinner()
                      : null,
                  onTap: state.isSubmitting
                      ? null
                      : () => _onWipeInventory(context, ref),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _runUtility(
    BuildContext context,
    WidgetRef ref,
    ToolsAction action,
    String title,
    String body,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showGlassSheet<bool>(
      context,
      title: title,
      builder: (ctx) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(body, style: hText(ctx, 15, color: ctx.glass.inkSoft)),
          const SizedBox(height: 18),
          HButton(
            full: true,
            label: l10n.toolsRun,
            onPressed: () => Navigator.pop(ctx, true),
          ),
          const SizedBox(height: 8),
          HButton.ghost(
            full: true,
            label: l10n.cancel,
            onPressed: () => Navigator.pop(ctx, false),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    final count = await ref.read(toolsControllerProvider.notifier).run(action);
    if (count == null || !context.mounted) return; // the banner explains it
    showHToast(context, l10n.toolsActionResult(count));
  }

  Future<void> _onWipeInventory(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final options = await showGlassSheet<_WipeOptions>(
      context,
      title: l10n.toolsWipeTitle,
      builder: (_) => const _WipeSheet(),
    );
    if (options == null || !context.mounted) return;
    final count = await ref
        .read(toolsControllerProvider.notifier)
        .wipeInventory(
          'DELETE',
          wipeTags: options.tags,
          wipeLocations: options.locations,
          wipeMaintenance: options.maintenance,
        );
    if (count == null || !context.mounted) return;
    showHToast(context, l10n.toolsWipeResult(count));
  }
}

class _WipeOptions {
  const _WipeOptions(this.tags, this.locations, this.maintenance);
  final bool tags;
  final bool locations;
  final bool maintenance;
}

/// Wipe confirmation: the explanation, three optional extras and a typed
/// DELETE that unlocks the red button.
class _WipeSheet extends StatefulWidget {
  const _WipeSheet();

  @override
  State<_WipeSheet> createState() => _WipeSheetState();
}

class _WipeSheetState extends State<_WipeSheet> {
  final _ctrl = TextEditingController();
  bool _tags = false;
  bool _locations = false;
  bool _maintenance = false;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    Widget option(String label, bool value, ValueChanged<bool> set, bool top) =>
        HRow(
          divider: top,
          title: Text(label),
          trailing: HToggle(
            value: value,
            semanticLabel: label,
            onChanged: (v) => setState(() => set(v)),
          ),
          onTap: () => setState(() => set(!value)),
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ExcludeSemantics(
              child: SettingsRowIcon(Icons.warning_amber_rounded, danger: true),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                l10n.toolsWipeDialogBody,
                style: hText(context, 15, color: g.inkSoft),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        option(l10n.toolsWipeAlsoTags, _tags, (v) => _tags = v, false),
        option(
          l10n.toolsWipeAlsoLocations,
          _locations,
          (v) => _locations = v,
          true,
        ),
        option(
          l10n.toolsWipeAlsoMaintenance,
          _maintenance,
          (v) => _maintenance = v,
          true,
        ),
        const SizedBox(height: 12),
        AuthFieldLabel(l10n.toolsWipeConfirmLabel),
        TextField(
          controller: _ctrl,
          autocorrect: false,
          style: authFieldStyle(context),
          decoration: authFieldDecoration(context),
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 18),
        HButton.danger(
          full: true,
          label: l10n.toolsWipeConfirm,
          onPressed: _ctrl.text.trim() == 'DELETE'
              ? () => Navigator.pop(
                  context,
                  _WipeOptions(_tags, _locations, _maintenance),
                )
              : null,
        ),
        const SizedBox(height: 8),
        HButton.ghost(
          full: true,
          label: l10n.cancel,
          onPressed: () => Navigator.pop(context),
        ),
      ],
    );
  }
}
