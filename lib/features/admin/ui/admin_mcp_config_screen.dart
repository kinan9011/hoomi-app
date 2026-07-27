import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../../settings/data/settings_repository.dart';
import '../../settings/models/mcp_models.dart';

class AdminMcpConfigScreen extends ConsumerStatefulWidget {
  const AdminMcpConfigScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  ConsumerState<AdminMcpConfigScreen> createState() =>
      _AdminMcpConfigScreenState();
}

class _AdminMcpConfigScreenState extends ConsumerState<AdminMcpConfigScreen> {
  McpConfig? _config;
  bool _isLoading = true;
  bool _isSaving = false;
  String? _loadError;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _isLoading = true;
      _loadError = null;
    });
    try {
      final loaded = await ref.read(settingsRepositoryProvider).getMcpConfig();
      if (!mounted) return;
      setState(() {
        _config = loaded;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loadError = AppLocalizations.of(context)!.mcpConfigLoadError;
        _isLoading = false;
      });
    }
  }

  Future<void> _save() async {
    final cfg = _config;
    if (cfg == null) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() => _isSaving = true);
    try {
      final updated = await ref
          .read(settingsRepositoryProvider)
          .updateMcpConfig(cfg);
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.mcpConfigSaved)));
      setState(() {
        _config = updated;
        _isSaving = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _isSaving = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.mcpConfigSaveError)));
    }
  }

  String _accessLabel(String level, AppLocalizations l10n) {
    switch (level) {
      case 'write':
        return l10n.mcpConfigAccessWrite;
      case 'admin':
        return l10n.mcpConfigAccessAdmin;
      case 'read':
      default:
        return l10n.mcpConfigAccessRead;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final cfg = _config;

    return Scaffold(
      // appBar: widget.showAppBar ? _buildAppBar(context) : null,
      // AdminShell currently owns the page title and navigation. A future
      // optional app bar must not duplicate the save action below.
      bottomNavigationBar: HoomiOneUiBottomActionBar(
        child: FilledButton(
          onPressed: cfg == null || _isLoading || _isSaving ? null : _save,
          child: _isSaving
              ? const SizedBox.square(
                  dimension: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(l10n.save),
        ),
      ),
      body: SafeArea(
        child: _isLoading
            ? const LoadingView()
            : _loadError != null || cfg == null
            ? Column(
                children: [
                  if (_loadError != null) AuthErrorBanner(message: _loadError!),
                  Padding(
                    padding: const EdgeInsets.all(HoomiSpacing.md),
                    child: FilledButton(
                      onPressed: _load,
                      child: Text(l10n.retry),
                    ),
                  ),
                ],
              )
            : ListView(
                padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
                children: [
                  SwitchListTile(
                    title: Text(l10n.mcpConfigEnabled),
                    value: cfg.enabled,
                    onChanged: (v) =>
                        setState(() => _config = cfg.copyWith(enabled: v)),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: HoomiSpacing.md,
                      vertical: HoomiSpacing.sm,
                    ),
                    child: Text(
                      l10n.mcpConfigAccessLevel,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: HoomiSpacing.md,
                    ),
                    child: DropdownButtonFormField<String>(
                      initialValue: cfg.accessLevel,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                      ),
                      items:
                          const [
                                {'value': 'read', 'key': 'accessRead'},
                                {'value': 'write', 'key': 'accessWrite'},
                                {'value': 'admin', 'key': 'accessAdmin'},
                              ]
                              .map(
                                (e) => DropdownMenuItem<String>(
                                  value: e['value'],
                                  child: Text(_accessLabel(e['value']!, l10n)),
                                ),
                              )
                              .toList(),
                      onChanged: (v) {
                        if (v == null) return;
                        setState(() => _config = cfg.copyWith(accessLevel: v));
                      },
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  SwitchListTile(
                    title: Text(l10n.mcpConfigAdminOperations),
                    value: cfg.adminOperations,
                    onChanged: (v) => setState(
                      () => _config = cfg.copyWith(adminOperations: v),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
