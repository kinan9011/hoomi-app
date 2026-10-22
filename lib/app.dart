import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:go_router/go_router.dart';

import 'core/notifications/notification_service.dart';
import 'core/offline/client_id_generator.dart';
import 'core/offline/ui/conflict_review_sheet.dart';
import 'core/offline/pending_sync_exception.dart';
import 'core/api/dio_provider.dart';
import 'features/auth/auth_controller.dart';
import 'features/auth/data/social_login.dart';
import 'features/dashboard/ui/widgets/no_home_sheets.dart';
import 'features/notifications/controllers/notifications_controller.dart';
import 'features/profile/data/auth_link_flow.dart';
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
import 'core/widgets/glass/glass_background.dart';
import 'core/env.dart';
import 'core/force_update/force_update_dialog.dart';
import 'core/force_update/force_update_provider.dart';
import 'core/privacy/privacy_consent.dart';
import 'core/privacy/privacy_consent_prompt.dart';

class HoomiApp extends ConsumerStatefulWidget {
  const HoomiApp({super.key});

  @override
  ConsumerState<HoomiApp> createState() => _HoomiAppState();
}

class _HoomiAppState extends ConsumerState<HoomiApp> {
  final _appLinks = AppLinks();
  StreamSubscription<Uri>? _deepLinkSub;
  late final PaymentRepository _paymentRepository;
  GoRouter? _observedRouter;
  bool _consentPromptOpen = false;

  @override
  void initState() {
    super.initState();
    _paymentRepository = ref.read(paymentRepositoryProvider);
    // One-time privacy prompt: after sign-in, once the user is past
    // onboarding. Re-checked on every auth / navigation change (no timers).
    ref.listenManual(goRouterProvider, (previous, next) {
      previous?.routerDelegate.removeListener(_maybeAskPrivacyConsent);
      next.routerDelegate.addListener(_maybeAskPrivacyConsent);
      _observedRouter = next;
    }, fireImmediately: true);
    ref.listenManual(
      authControllerProvider.select((s) => s.status),
      (_, _) => _maybeAskPrivacyConsent(),
      fireImmediately: true,
    );
    NotificationService.instance.onNotificationTap = _handleNotificationRoute;
    NotificationService.instance.onPushReceived = _refreshNotifications;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializePayments();
      _initializeDeepLinks();
      final pending = NotificationService.instance.consumePendingRoute();
      if (pending != null) _handleNotificationRoute(pending);
    });
  }

  void _maybeAskPrivacyConsent() {
    if (!mounted || _consentPromptOpen) return;
    if (ref.read(authControllerProvider).status != AuthStatus.authenticated) {
      return;
    }
    if (ref.read(privacyConsentProvider).decided) return;
    final router = ref.read(goRouterProvider);
    final path = router.routerDelegate.currentConfiguration.uri.path;
    if (path.startsWith(Routes.onboarding_)) return;
    _consentPromptOpen = true;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // The router's own navigator: this widget sits above it.
      final navContext = router.routerDelegate.navigatorKey.currentContext;
      if (!mounted ||
          navContext == null ||
          !navContext.mounted ||
          ref.read(privacyConsentProvider).decided) {
        _consentPromptOpen = false;
        return;
      }
      try {
        await showPrivacyConsentPrompt(navContext, ref);
      } finally {
        _consentPromptOpen = false;
      }
    });
  }

  /// Wave 4: routes a tapped notification (local — pantry expiry, wardrobe
  /// lending due; or FCM) to its target screen.
  void _handleNotificationRoute(String route) {
    if (!mounted) return;
    ref.read(goRouterProvider).push(route);
  }

  void _refreshNotifications() {
    if (!mounted) return;
    ref.read(notificationsControllerProvider.notifier).refresh();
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
    final scheme = uri.scheme.toLowerCase();
    if (scheme == 'https' || scheme == 'http') {
      if (mounted) _handleWebLink(uri);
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

      case 'items' || 'item': // singular: legacy in-app QR labels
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

      case 'locations' || 'location': // singular: location QR labels
        if (uri.pathSegments.isEmpty) {
          printLog('[App] deep link locations: missing id');
          return;
        }
        final locationId = uri.pathSegments.first;
        router.go(Routes.locationDetail_(id: locationId));

      case 'scan': // desk scanner's "Scan with your phone" QR code
        router.go(Routes.scan_);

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

      case 'auth':
        // Provider sign-in (A1) and account linking (PR6) return here.
        unawaited(closeAuthBrowser());
        switch (uri.path) {
          case '/callback':
            await ref
                .read(authControllerProvider.notifier)
                .completeSocialLogin(uri);
          case '/linked':
            await ref.read(authLinkFlowProvider.notifier).complete(uri);
          default:
            printLog('[App] unhandled auth deep link path: ${uri.path}');
        }

      default:
        printLog('[App] unhandled deep link host: ${uri.host}');
    }
  }

  /// Verified App Links (SH5/D12): the server's web paths
  /// `/shared/<token>` (public share viewer) and `/invite/<token>` (join a
  /// home; opens the join sheet prefilled).
  void _handleWebLink(Uri uri) {
    final segments = uri.pathSegments.where((s) => s.isNotEmpty).toList();
    if (segments.length < 2) {
      printLog('[App] unhandled app link: ${uri.path}');
      return;
    }
    final router = ref.read(goRouterProvider);
    final token = segments[1];
    switch (segments.first) {
      case 'shared':
        router.go('${Routes.sharedView_}/$token');
      case 'invite':
        if ((ref.read(activeAuthTokenProvider) ?? '').isEmpty) {
          printLog('[App] invite link while signed out: ignored');
          return;
        }
        router.go(Routes.dashboard_);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          // The router's own navigator: this widget sits above it.
          final navContext = router.routerDelegate.navigatorKey.currentContext;
          if (navContext == null || !navContext.mounted) return;
          showJoinHomeSheet(navContext, onDone: () {}, code: token);
        });
      default:
        printLog('[App] unhandled app link: ${uri.path}');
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
    _observedRouter?.routerDelegate.removeListener(_maybeAskPrivacyConsent);
    _deepLinkSub?.cancel();
    _paymentRepository.dispose();
    if (identical(
      NotificationService.instance.onNotificationTap,
      _handleNotificationRoute,
    )) {
      NotificationService.instance.onNotificationTap = null;
    }
    if (identical(
      NotificationService.instance.onPushReceived,
      _refreshNotifications,
    )) {
      NotificationService.instance.onPushReceived = null;
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(goRouterProvider);
    final appearance = ref.watch(appearanceNotifierProvider);
    final locale = ref.watch(localeNotifierProvider);

    return MaterialApp.router(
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
      // Inside the app so the banner gets Directionality, Theme (dark mode)
      // and Localizations; above it, its Row could not even lay out.
      // GlassBackground paints the blobs once behind every (transparent)
      // scaffold.
      builder: (context, child) => _ForceUpdateGate(
        child: GlassBackground(
          child: NetworkBanner(
            onOpenDiagnostics: () {
              // Phase 164 OFFUX-03 — the pending/error banner taps land here.
              // Push (not go) so the user returns to whatever screen they were on.
              router.push(Routes.syncDiagnostics_);
            },
            // Global "N conflicts · Resolve": opens the conflict list over
            // whatever screen the user is on (the banner sits above the
            // Navigator, so the sheet needs the router's own context).
            onOpenConflicts: () {
              final navContext =
                  router.routerDelegate.navigatorKey.currentContext;
              if (navContext != null) showConflictReviewSheet(navContext);
            },
            child: child!,
          ),
        ),
      ),
    );
  }
}

/// Swaps the whole app for the blocking update page once the post-launch
/// version check (see `forceUpdateMinVersionProvider`) reports a stale
/// install. Sits inside the MaterialApp, so it has theme and l10n.
class _ForceUpdateGate extends ConsumerWidget {
  const _ForceUpdateGate({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stale = ref.watch(forceUpdateMinVersionProvider).valueOrNull;
    if (stale != null) return ForceUpdateDialog(minVersion: stale);
    return child;
  }
}
