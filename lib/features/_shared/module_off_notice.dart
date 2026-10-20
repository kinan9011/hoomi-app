import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/routing/generated/manifest.dart';
import '../../l10n/app_localizations.dart';
import 'module_definitions.dart';

/// Shows a one-time snackbar explaining why the module guard redirected here
/// (`?moduleOff=<id>`), with a shortcut to turn the module on.
class ModuleOffNotice extends StatefulWidget {
  const ModuleOffNotice({
    super.key,
    required this.moduleId,
    required this.child,
  });

  final String? moduleId;
  final Widget child;

  @override
  State<ModuleOffNotice> createState() => _ModuleOffNoticeState();
}

class _ModuleOffNoticeState extends State<ModuleOffNotice> {
  @override
  void initState() {
    super.initState();
    final module = HoomiModule.values
        .where((m) => m.id == widget.moduleId)
        .firstOrNull;
    if (module == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      // The snackbar outlives this screen (tab switch); capture the router
      // now instead of reading a possibly unmounted context on tap.
      final router = GoRouter.of(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.moduleOffNotice(module.shortLabel(l10n))),
          action: SnackBarAction(
            label: l10n.moduleOffTurnOn,
            onPressed: () => router.push(Routes.settingsModules_),
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
