import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import 'package:flutter_quill/flutter_quill.dart';

import 'core/notifications/notification_service.dart';
import 'core/offline/client_id_generator.dart';
import 'core/offline/pending_sync_exception.dart';
import 'features/payments/data/payment_repository.dart';
import 'features/payments/data/subscription_status_notifier.dart';
import 'features/payments/models/subscription_models.dart';
import 'features/printing/data/printing_qr_parser.dart';
import 'core/logging/logs.dart';
import 'core/routing/app_router.dart';
import 'features/settings/data/locale_notifier.dart';
import 'core/theme/appearance_notifier.dart';
import 'l10n/app_localizations.dart';
import 'core/theme/app_theme.dart';
import 'core/network/network_banner.dart';
import 'core/env.dart';

class HoomiApp extends ConsumerStatefulWidget {
  const HoomiApp({super.key});

  @override
  ConsumerState<HoomiApp> createState() => _HoomiAppState();
}

class _HoomiAppState extends ConsumerState<HoomiApp> {
  final _appLinks = AppLinks();
  StreamSubscription<Uri>? _deepLinkSub;
  late final PaymentRepository _paymentRepository;

  @override
  void initState() {
    super.initState();
    _paymentRepository = ref.read(paymentRepositoryProvider);
    NotificationService.instance.onNotificationTap = _handleNotificationRoute;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializePayments();
      _initializeDeepLinks();
      final pending = NotificationService.instance.consumePendingRoute();
      if (pending != null) _handleNotificationRoute(pending);
    });
  }

  /// Wave 4: routes a tapped notification (local — pantry expiry, wardrobe
  /// lending due; or FCM) to its target screen.
  void _handleNotificationRoute(String route) {
    if (!mounted) return;
    ref.read(goRouterProvider).push(route);
  }

  Future<void> _initializePayments() async {
    if (!Env.paymentsEnabled) return;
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
    if (uri.scheme.toLowerCase() == 'web+hoomi') {
      final id = extractSpoolUuid(uri.toString());
      if (id == null) {
        printLog('[App] unhandled web+hoomi payload: $uri');
        return;
      }
      if (!mounted) return;
      ref.read(goRouterProvider).go(Routes.printingSpoolDetail_(id: id));
      return;
    }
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

        router.go(Routes.dashboard_);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.payDeepLinkSuccessToast(tier))),
        );

      case 'items':
        if (uri.pathSegments.isEmpty) {
          printLog('[App] deep link items: missing id');
          return;
        }
        final id = uri.pathSegments.first;
        if (ClientIdGenerator.isClientId(id)) {
          printLog('[App] deep link items: client- id blocked ($id)');
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(PendingSyncException(id).toString())),
          );
          return;
        }
        router.go(Routes.itemsDetail_(id: id));

      case 'locations':
        if (uri.pathSegments.isEmpty) {
          printLog('[App] deep link locations: missing id');
          return;
        }
        final locationId = uri.pathSegments.first;
        router.go(Routes.locationDetail_(id: locationId));

      case 'shared':
        if (uri.pathSegments.isEmpty) {
          printLog('[App] deep link shared: missing token');
          return;
        }
        final token = uri.pathSegments.first;
        router.go('${Routes.sharedView_}/$token');

      case 'wardrobe':
        // hoomi://wardrobe/shares/<token> — routed under /shared so the
        // existing unauthenticated-route bypass in auth_redirect.dart
        // covers it with no changes there.
        if (uri.pathSegments.length < 2 || uri.pathSegments[0] != 'shares') {
          printLog('[App] unhandled wardrobe deep link path: ${uri.path}');
          return;
        }
        final token = uri.pathSegments[1];
        router.go('${Routes.sharedView_}/wardrobe/$token');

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
    _deepLinkSub?.cancel();
    _paymentRepository.dispose();
    if (identical(
      NotificationService.instance.onNotificationTap,
      _handleNotificationRoute,
    )) {
      NotificationService.instance.onNotificationTap = null;
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(goRouterProvider);
    final appearance = ref.watch(appearanceNotifierProvider);
    final locale = ref.watch(localeNotifierProvider);

    return NetworkBanner(
      onOpenDiagnostics: () {
        // Phase 164 OFFUX-03 — the pending/error banner taps land here.
        // Push (not go) so the user returns to whatever screen they were on.
        final router = ref.read(goRouterProvider);
        router.push(Routes.syncDiagnostics_);
      },
      child: MaterialApp.router(
        onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
        theme: AppTheme.buildTheme(
          state: appearance,
          brightness: Brightness.light,
        ),
        darkTheme: AppTheme.buildTheme(
          state: appearance,
          brightness: Brightness.dark,
        ),
        themeMode: appearance.themeMode,
        locale: locale,
        localizationsDelegates: const [
          ...AppLocalizations.localizationsDelegates,
          FlutterQuillLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        debugShowCheckedModeBanner: false,
        routerConfig: router,
      ),
    );
  }
}
