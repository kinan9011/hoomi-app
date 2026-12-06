import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/generated/manifest.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth_controller.dart';
import 'currencies_controller.dart';

/// Post-auth gate that fetches [currenciesControllerProvider] before letting
/// the user into the rest of the app: [LoadingView] while it loads, an
/// [ErrorView] with Retry plus a ghost Sign out on failure.
class CurrenciesBootstrapScreen extends ConsumerStatefulWidget {
  const CurrenciesBootstrapScreen({super.key});

  @override
  ConsumerState<CurrenciesBootstrapScreen> createState() =>
      _CurrenciesBootstrapScreenState();
}

class _CurrenciesBootstrapScreenState
    extends ConsumerState<CurrenciesBootstrapScreen> {
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _run());
  }

  Future<void> _run() async {
    final ok = await ref.read(currenciesControllerProvider.notifier).refresh();
    if (!mounted) return;
    if (ok) {
      // Resume the deep link the auth redirect parked in `from`; the redirect
      // re-checks it on the way.
      context.go(
        GoRouterState.of(context).uri.queryParameters['from'] ??
            Routes.dashboard_,
      );
    } else {
      setState(() => _failed = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (!_failed) {
      return Scaffold(
        body: SafeArea(
          child: LoadingView(message: l10n.currenciesBootstrapLoading),
        ),
      );
    }
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ErrorView(
                message:
                    '${l10n.currenciesBootstrapErrorTitle}\n'
                    '${l10n.currenciesBootstrapErrorBody}',
                onRetry: () {
                  setState(() => _failed = false);
                  _run();
                },
              ),
            ),
            // Without this a dead server traps the user here: signing out is
            // the only way to reach the server URL field on the login screen.
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
              child: HButton.ghost(
                key: const Key('currencies.bootstrap.signOut'),
                icon: Icons.logout_rounded,
                label: l10n.signOut,
                onPressed: () =>
                    ref.read(authControllerProvider.notifier).logout(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
