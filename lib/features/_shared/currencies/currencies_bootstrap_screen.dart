import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/generated/manifest.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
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
      context.go(Routes.dashboard_);
    } else {
      setState(() => _failed = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.lg),
          child: Center(
            child: _failed
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l10n.currenciesBootstrapErrorTitle,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: HoomiSpacing.sm),
                      Text(
                        l10n.currenciesBootstrapErrorBody,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: HoomiSpacing.md),
                      FilledButton(
                        key: const Key('currencies.bootstrap.retry'),
                        onPressed: () {
                          setState(() => _failed = false);
                          _run();
                        },
                        child: Text(l10n.commonRetry),
                      ),
                    ],
                  )
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const CircularProgressIndicator(),
                      const SizedBox(height: HoomiSpacing.md),
                      Text(l10n.currenciesBootstrapLoading),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
