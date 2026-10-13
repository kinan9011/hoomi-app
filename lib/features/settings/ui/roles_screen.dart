import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/permissions/auth_user_permissions.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth_controller.dart';
import '../../auth/ui/auth_error_banner.dart';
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
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final state = ref.watch(rolesControllerProvider);
    final notifier = ref.read(rolesControllerProvider.notifier);
    final user = ref.watch(authControllerProvider).user;
    final canCreate = user?.can('roles:create') ?? false;
    final canEdit = user?.can('roles:edit') ?? false;
    final canDelete = user?.can('roles:delete') ?? false;

    return ResponsiveScaffold(
      appBar: AppBar(title: Text(l10n.rolesTitle)),
      floatingActionButton: canCreate
          ? FloatingActionButton.extended(
              onPressed: () => showRoleEditor(context),
              icon: const Icon(Icons.add),
              label: Text(l10n.roleCreate),
            )
          : null,
      body: Column(
        children: [
          if (state.sectionError != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                HoomiSpacing.md,
                HoomiSpacing.sm,
                HoomiSpacing.md,
                0,
              ),
              child: AuthErrorBanner(
                message: settingsErrorText(l10n, state.sectionError),
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              HoomiSpacing.md,
              HoomiSpacing.sm,
              HoomiSpacing.md,
              0,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.info_outline,
                  size: 16,
                  color: colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: HoomiSpacing.xs),
                Expanded(
                  child: Text(
                    canCreate || canEdit
                        ? l10n.settingsRolesSystemHint
                        : l10n.rolesManagePermissionHint,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: notifier.load,
              child: state.roles.when(
                loading: () => const LoadingView(),
                error: (error, _) => ErrorView(
                  message: settingsErrorText(
                    l10n,
                    error,
                    fallback: l10n.rolesLoadError,
                  ),
                  onRetry: notifier.load,
                ),
                data: (roles) {
                  if (roles.isEmpty) {
                    return EmptyStateView(
                      icon: Icons.shield_outlined,
                      title: l10n.rolesEmpty,
                      subtitle: l10n.rolesEmptyHint,
                    );
                  }
                  return ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: 96),
                    itemCount: roles.length,
                    itemBuilder: (_, i) => RoleListTile(
                      role: roles[i],
                      onEdit: canEdit
                          ? () => showRoleEditor(context, existing: roles[i])
                          : null,
                      canDelete: canDelete,
                    ),
                  );
                },
              ),
            ),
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
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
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
    final theme = Theme.of(context);
    final state = ref.watch(rolesControllerProvider);
    final categories = state.permissions;

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
              child: Semantics(
                header: true,
                child: Text(
                  widget.existing == null
                      ? l10n.roleCreateTitle
                      : l10n.roleEditTitle,
                  style: theme.textTheme.titleMedium,
                ),
              ),
            ),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                padding: const EdgeInsets.all(HoomiSpacing.md),
                children: [
                  TextFormField(
                    controller: _nameCtrl,
                    // System roles are looked up by name: 403 system_role.
                    readOnly: widget.existing?.isSystem ?? false,
                    decoration: InputDecoration(
                      labelText: l10n.roleName,
                      helperText: (widget.existing?.isSystem ?? false)
                          ? l10n.settingsSystemRoleNameHint
                          : null,
                    ),
                    textInputAction: TextInputAction.next,
                    maxLength: 64,
                    validator: (value) => value == null || value.trim().isEmpty
                        ? l10n.roleNameRequired
                        : null,
                  ),
                  TextFormField(
                    controller: _descCtrl,
                    maxLines: 2,
                    decoration: InputDecoration(
                      labelText: l10n.roleDescription,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  Text(l10n.rolePermissions, style: theme.textTheme.labelLarge),
                  for (final cat in categories)
                    ExpansionTile(
                      tilePadding: EdgeInsets.zero,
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
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                HoomiSpacing.md,
                HoomiSpacing.sm,
                HoomiSpacing.md,
                HoomiSpacing.md + MediaQuery.viewPaddingOf(context).bottom,
              ),
              child: FilledButton(
                onPressed: state.isSubmitting ? null : _save,
                child: state.isSubmitting
                    ? const SizedBox.square(
                        dimension: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(
                        widget.existing == null
                            ? l10n.roleCreate
                            : l10n.roleSave,
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
