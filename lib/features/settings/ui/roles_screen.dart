import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/permissions/auth_user_permissions.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth_controller.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../controllers/roles_controller.dart';
import '../models/settings_models.dart';
import 'widgets/role_display.dart';
import 'widgets/role_list_tile.dart';
import 'widgets/settings_error_text.dart';

class RolesScreen extends ConsumerWidget {
  const RolesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(rolesControllerProvider);
    final notifier = ref.read(rolesControllerProvider.notifier);
    final user = ref.watch(authControllerProvider).user;
    final canCreate = user?.can('roles:create') ?? false;
    final canEdit = user?.can('roles:edit') ?? false;
    final canDelete = user?.can('roles:delete') ?? false;

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: canCreate
          ? HFab(
              label: l10n.roleCreate,
              onPressed: () => showRoleEditor(context),
            )
          : null,
      body: GlassScreen(
        top: shellTopBar(context),
        onRefresh: notifier.load,
        children: [
          BigTitle(
            title: l10n.rolesTitle,
            subtitle: canCreate || canEdit
                ? l10n.settingsRolesSystemHint
                : l10n.rolesManagePermissionHint,
          ),
          if (state.sectionError != null) ...[
            AuthErrorBanner(
              message: settingsErrorText(l10n, state.sectionError),
            ),
            const SizedBox(height: 12),
          ],
          ...state.roles.when(
            loading: () => [const SizedBox(height: 320, child: LoadingView())],
            error: (error, _) => [
              ErrorView(
                message: settingsErrorText(
                  l10n,
                  error,
                  fallback: l10n.rolesLoadError,
                ),
                onRetry: notifier.load,
              ),
            ],
            data: (roles) => [
              if (roles.isEmpty)
                EmptyStateView(
                  icon: Icons.shield_outlined,
                  title: l10n.rolesEmpty,
                  subtitle: l10n.rolesEmptyHint,
                )
              else
                GlassList(
                  children: [
                    for (final role in roles)
                      RoleListTile(
                        key: ValueKey(role.id),
                        role: role,
                        onEdit: canEdit
                            ? () => showRoleEditor(context, existing: role)
                            : null,
                        canDelete: canDelete,
                      ),
                  ],
                ),
              // Keeps the last row clear of the FAB.
              if (canCreate) const SizedBox(height: 72),
            ],
          ),
        ],
      ),
    );
  }

  /// Opens the create / edit sheet for a role (a system role's name is fixed).
  static Future<void> showRoleEditor(
    BuildContext context, {
    GroupRole? existing,
  }) {
    final l10n = AppLocalizations.of(context)!;
    return showGlassSheet<void>(
      context,
      title: existing == null ? l10n.roleCreateTitle : l10n.roleEditTitle,
      tall: true,
      builder: (_) => _RoleEditorSheet(existing: existing),
    );
  }
}

class _RoleEditorSheet extends ConsumerStatefulWidget {
  const _RoleEditorSheet({this.existing});

  final GroupRole? existing;

  @override
  ConsumerState<_RoleEditorSheet> createState() => _RoleEditorSheetState();
}

class _RoleEditorSheetState extends ConsumerState<_RoleEditorSheet> {
  final _formKey = GlobalKey<FormState>();
  late final _nameCtrl = TextEditingController(text: widget.existing?.name);
  late final _descCtrl = TextEditingController(
    text: widget.existing?.description,
  );
  late final Set<String> _selected = {...?widget.existing?.permissions};

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final notifier = ref.read(rolesControllerProvider.notifier);
    final existing = widget.existing;
    if (existing == null) {
      await notifier.createRole(
        _nameCtrl.text.trim(),
        _descCtrl.text.trim(),
        _selected.toList(),
      );
    } else {
      await notifier.updateRole(
        existing.id,
        _nameCtrl.text.trim(),
        _descCtrl.text.trim(),
        _selected.toList(),
      );
    }
    if (!mounted) return;
    final error = ref.read(rolesControllerProvider).sectionError;
    if (error == null) {
      Navigator.of(context).pop();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            settingsErrorText(AppLocalizations.of(context)!, error),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(rolesControllerProvider);
    final categories = state.permissions;
    final isSystem = widget.existing?.isSystem ?? false;

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _nameCtrl,
            // System roles are looked up by name: 403 system_role.
            readOnly: isSystem,
            decoration: InputDecoration(
              labelText: l10n.roleName,
              helperText: isSystem ? l10n.settingsSystemRoleNameHint : null,
            ),
            textInputAction: TextInputAction.next,
            maxLength: 64,
            validator: (value) => value == null || value.trim().isEmpty
                ? l10n.roleNameRequired
                : null,
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: _descCtrl,
            maxLines: 2,
            decoration: InputDecoration(labelText: l10n.roleDescription),
          ),
          const SizedBox(height: 18),
          Text(
            l10n.rolePermissions,
            style: hText(context, 14.5, weight: FontWeight.w800),
          ),
          for (final cat in categories)
            ExpansionTile(
              tilePadding: EdgeInsets.zero,
              shape: const Border(),
              collapsedShape: const Border(),
              title: Text(permissionCategoryName(l10n, cat.name)),
              subtitle: Text(
                l10n.rolePermissionsSelected(
                  cat.permissions.where(_selected.contains).length,
                  cat.permissions.length,
                ),
              ),
              children: [
                for (final perm in cat.permissions)
                  CheckboxListTile(
                    title: Text(permissionActionName(l10n, perm)),
                    value: _selected.contains(perm),
                    onChanged: (v) => setState(
                      () => v == true
                          ? _selected.add(perm)
                          : _selected.remove(perm),
                    ),
                    dense: true,
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
              ],
            ),
          const SizedBox(height: 18),
          HButton(
            full: true,
            loading: state.isSubmitting,
            label: widget.existing == null ? l10n.roleCreate : l10n.roleSave,
            onPressed: _save,
          ),
        ],
      ),
    );
  }
}
