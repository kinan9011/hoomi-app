import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'features/auth/auth_controller.dart';
import 'features/payments/data/payment_repository.dart';
import 'features/payments/data/subscription_status_notifier.dart';
import 'features/payments/models/subscription_models.dart';
import 'core/logging/logs.dart';
import 'core/routing/app_router.dart';
import 'features/settings/data/locale_notifier.dart';
import 'core/theme/appearance_notifier.dart';
import 'l10n/app_localizations.dart';
import 'core/theme/app_theme.dart';
import 'core/network/network_banner.dart';

class HoomiApp extends ConsumerStatefulWidget {
  const HoomiApp({super.key});

  @override
  ConsumerState<HoomiApp> createState() => _HoomiAppState();
}

class _HoomiAppState extends ConsumerState<HoomiApp>
    with WidgetsBindingObserver {
  static const _kSessionTimeoutKey = 'last_active_timestamp';
  static const _kTimeoutMs = 15 * 60 * 1000;

  final _appLinks = AppLinks();
  StreamSubscription<Uri>? _deepLinkSub;
  late final PaymentRepository _paymentRepository;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _paymentRepository = ref.read(paymentRepositoryProvider);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializePayments();
      _initializeDeepLinks();
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      _writeTimestamp();
    } else if (state == AppLifecycleState.resumed) {
      _checkSessionTimeout();
    }
  }

  Future<void> _writeTimestamp() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(
      _kSessionTimeoutKey,
      DateTime.now().millisecondsSinceEpoch,
    );
  }

  Future<void> _checkSessionTimeout() async {
    final authStatus = ref.read(authControllerProvider).status;
    if (authStatus != AuthStatus.authenticated) return;

    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getInt(_kSessionTimeoutKey);
    if (stored == null) return;

    final elapsed = DateTime.now().millisecondsSinceEpoch - stored;
    if (elapsed > _kTimeoutMs) {
      await ref.read(authControllerProvider.notifier).logout();
    }
  }

  Future<void> _initializePayments() async {
    final notifier = ref.read(subscriptionStatusNotifierProvider.notifier);
    _paymentRepository.initIAP(notifier);
  }

  Future<void> _initializeDeepLinks() async {
    try {
      final initial = await _appLinks.getInitialLink();
      if (initial != null) {
        await _handleDeepLink(initial);
      }
      _deepLinkSub = _appLinks.uriLinkStream.listen((uri) {
        _handleDeepLink(uri);
      });
    } on MissingPluginException {
      // Widget tests and unsupported shells do not register app_links.
    } catch (e) {
      printLog('[App] deep linking init error: $e');
    }
  }

  Future<void> _handleDeepLink(Uri uri) async {
    printLog('[App] deep link: $uri');
    if (!mounted || uri.scheme != 'hoomi') {
      return;
    }

    final router = ref.read(goRouterProvider);

    switch (uri.host) {
      case 'subscription':
        if (uri.path != '/confirm') {
          printLog('[App] unhandled subscription path: ${uri.path}');
          return;
        }
        final notifier = ref.read(subscriptionStatusNotifierProvider.notifier);
        await notifier.refresh();

        if (!mounted) return;

        final l10n = AppLocalizations.of(context)!;
        final status = ref.read(subscriptionStatusNotifierProvider).valueOrNull;
        final tier = _tierLabel(l10n, status?.tier ?? SubscriptionTier.premium);

        router.go(AppRoutes.dashboard);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.payDeepLinkSuccessToast(tier))));

      case 'items':
        if (uri.pathSegments.isEmpty) {
          printLog('[App] deep link items: missing id');
          return;
        }
        final id = uri.pathSegments.first;
        router.go(AppRoutes.itemDetail(id));

      case 'locations':
        if (uri.pathSegments.isEmpty) {
          printLog('[App] deep link locations: missing id');
          return;
        }
        final locationId = uri.pathSegments.first;
        router.go(AppRoutes.locationDetail(locationId));

      case 'shared':
        if (uri.pathSegments.isEmpty) {
          printLog('[App] deep link shared: missing token');
          return;
        }
        final token = uri.pathSegments.first;
        router.go('${AppRoutes.sharedView}/$token');

      default:
        printLog('[App] unhandled deep link host: ${uri.host}');
    }
  }

  String _tierLabel(AppLocalizations l10n, SubscriptionTier tier) {
    switch (tier) {
      case SubscriptionTier.free:
        return l10n.payTierFree;
      case SubscriptionTier.premium:
        return l10n.payTierPremium;
      case SubscriptionTier.selfHost:
        return l10n.payTierSelfHost;
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _deepLinkSub?.cancel();
    _paymentRepository.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(goRouterProvider);
    final appearance = ref.watch(appearanceNotifierProvider);
    final locale = ref.watch(localeNotifierProvider);

    return NetworkBanner(
      child: MaterialApp.router(
        onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
        theme: AppTheme.buildTheme(state: appearance, brightness: Brightness.light),
        darkTheme: AppTheme.buildTheme(state: appearance, brightness: Brightness.dark),
        themeMode: appearance.themeMode,
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    );
  }
}
