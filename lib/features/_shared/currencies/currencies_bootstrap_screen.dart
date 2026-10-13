import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/generated/manifest.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth_controller.dart';
import 'currencies_controller.dart';

/// Post-auth gate that fetches [currenciesControllerProvider] before letting
/// the user into the rest of the app. Renders a retry screen on failure.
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
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(HoomiSpacing.lg),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: _failed
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.cloud_off_outlined,
                          size: 48,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        Text(
                          l10n.currenciesBootstrapErrorTitle,
                          style: theme.textTheme.titleMedium,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: HoomiSpacing.sm),
                        Text(
                          l10n.currenciesBootstrapErrorBody,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: HoomiSpacing.lg),
                        FilledButton.icon(
                          key: const Key('currencies.bootstrap.retry'),
                          onPressed: () {
                            setState(() => _failed = false);
                            _run();
                          },
                          icon: const Icon(Icons.refresh),
                          label: Text(l10n.commonRetry),
                        ),
                        const SizedBox(height: HoomiSpacing.sm),
                        // Without this a dead server traps the user here:
                        // signing out is the only way to reach the server
                        // URL field on the login screen.
                        TextButton(
                          key: const Key('currencies.bootstrap.signOut'),
                          onPressed: () => ref
                              .read(authControllerProvider.notifier)
                              .logout(),
                          child: Text(l10n.signOut),
                        ),
                      ],
                    )
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const CircularProgressIndicator(),
                        const SizedBox(height: HoomiSpacing.md),
                        Text(
                          l10n.currenciesBootstrapLoading,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
