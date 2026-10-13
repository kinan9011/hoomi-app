import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/permissions/auth_user_permissions.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/settings_card.dart';
import '../../../core/widgets/settings_tile.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth_controller.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/tools_controller.dart';
import 'widgets/settings_error_text.dart';

class ToolsScreen extends ConsumerWidget {
  const ToolsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(toolsControllerProvider);
    final l10n = AppLocalizations.of(context)!;
    final user = ref.watch(authControllerProvider).user;
    final canEdit = user?.can('items:edit') ?? false;
    // Wiping needs the collection's Owner role (403 owner_required).
    final canWipe = user?.isCollectionOwner ?? false;
    final canBackup =
        (user?.isSuperuser ?? false) || (user?.can('backups:view') ?? false);

    Widget sectionHeader(String label) => Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.xs,
        HoomiSpacing.lg,
        HoomiSpacing.xs,
        HoomiSpacing.sm,
      ),
      child: SectionHeader(label: label),
    );

    Widget utility(
      ToolsAction action,
      IconData icon,
      String title,
      String body,
    ) {
      final running = state.running == action;
      return SettingsTile(
        icon: icon,
        title: title,
        subtitle: body,
        trailing: running
            ? const SizedBox.square(
                dimension: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : null,
        onTap: state.isSubmitting
            ? null
            : () => _runUtility(context, ref, action, title, body),
      );
    }

    return ResponsiveScaffold(
      appBar: AppBar(title: Text(l10n.toolsTile)),
      body: ListView(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        children: [
          if (state.sectionError != null)
            AuthErrorBanner(
              message: settingsErrorText(
                l10n,
                state.sectionError,
                fallback: l10n.toolsOperationFailed,
              ),
            ),

          sectionHeader(l10n.toolsSectionData),
          SettingsCard(
            children: [
              SettingsTile(
                icon: Icons.swap_vert,
                title: l10n.importsTitle,
                subtitle: l10n.toolsCsvExportDescription,
                onTap: () => context.push(Routes.settingsImports_),
              ),
              if (canBackup)
                SettingsTile(
                  icon: Icons.backup_outlined,
                  title: l10n.adminBackupTitle,
                  subtitle: l10n.toolsBackupExportDescription,
                  onTap: () => context.push(Routes.adminBackup_),
                ),
            ],
          ),

          if (canEdit) ...[
            sectionHeader(l10n.toolsSectionUtilities),
            SettingsCard(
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
            sectionHeader(l10n.toolsSectionDangerZone),
            SettingsCard(
              children: [
                SettingsTile(
                  icon: Icons.delete_forever_outlined,
                  title: l10n.toolsWipeTitle,
                  subtitle: l10n.toolsWipeBody,
                  isDestructive: true,
                  trailing: state.running == ToolsAction.wipeInventory
                      ? const SizedBox.square(
                          dimension: 24,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : null,
                  onTap: state.isSubmitting
                      ? null
                      : () => _onWipeInventory(context, ref),
                ),
              ],
            ),
          ],
          const SizedBox(height: HoomiSpacing.xl),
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
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(body),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.toolsRun),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    final count = await ref.read(toolsControllerProvider.notifier).run(action);
    if (count == null) return; // the error banner explains it
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.toolsActionResult(count))),
    );
  }

  Future<void> _onWipeInventory(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final options = await showDialog<_WipeOptions>(
      context: context,
      builder: (_) => const _WipeConfirmDialog(),
    );
    if (options == null || !context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    final count = await ref
        .read(toolsControllerProvider.notifier)
        .wipeInventory(
          'DELETE',
          wipeTags: options.tags,
          wipeLocations: options.locations,
          wipeMaintenance: options.maintenance,
        );
    if (count == null) return;
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.toolsWipeResult(count))),
    );
  }
}

class _WipeOptions {
  const _WipeOptions(this.tags, this.locations, this.maintenance);
  final bool tags;
  final bool locations;
  final bool maintenance;
}

class _WipeConfirmDialog extends StatefulWidget {
  const _WipeConfirmDialog();

  @override
  State<_WipeConfirmDialog> createState() => _WipeConfirmDialogState();
}

class _WipeConfirmDialogState extends State<_WipeConfirmDialog> {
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
    final colorScheme = Theme.of(context).colorScheme;
    CheckboxListTile option(String label, bool value, ValueChanged<bool> set) =>
        CheckboxListTile(
          contentPadding: EdgeInsets.zero,
          dense: true,
          controlAffinity: ListTileControlAffinity.leading,
          title: Text(label),
          value: value,
          onChanged: (v) => setState(() => set(v ?? false)),
        );

    return AlertDialog(
      icon: Icon(Icons.warning_amber_rounded, color: colorScheme.error),
      title: Text(l10n.toolsWipeTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.toolsWipeDialogBody),
            const SizedBox(height: HoomiSpacing.sm),
            option(l10n.toolsWipeAlsoTags, _tags, (v) => _tags = v),
            option(
              l10n.toolsWipeAlsoLocations,
              _locations,
              (v) => _locations = v,
            ),
            option(
              l10n.toolsWipeAlsoMaintenance,
              _maintenance,
              (v) => _maintenance = v,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: _ctrl,
              autocorrect: false,
              decoration: InputDecoration(
                labelText: l10n.toolsWipeConfirmLabel,
              ),
              onChanged: (_) => setState(() {}),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: _ctrl.text.trim() == 'DELETE'
              ? () => Navigator.pop(
                  context,
                  _WipeOptions(_tags, _locations, _maintenance),
                )
              : null,
          style: FilledButton.styleFrom(
            backgroundColor: colorScheme.error,
            foregroundColor: colorScheme.onError,
          ),
          child: Text(l10n.toolsWipeConfirm),
        ),
      ],
    );
  }
}
