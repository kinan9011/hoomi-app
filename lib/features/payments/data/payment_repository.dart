import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/app_exception.dart';
import '../../../core/api/auth_api_paths.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/server_url.dart';
import '../../../core/logging/logs.dart';
import '../../../core/offline/last_known_cache.dart';
import '../models/subscription_models.dart';
import 'subscription_status_notifier.dart';

const kPremiumProductId = 'com.swovo.hoomi.premium';
const kSelfHostProductId = 'com.swovo.hoomi.selfhost.onetime';

/// [IAPError.source] of a purchase the store accepted but the Hoomi server
/// refused to verify; [IAPError.code] is the server's code
/// (`store_receipt_in_use`, `store_purchase_pending`, …).
const kStoreReceiptErrorSource = 'hoomi_server';

/// Stripe returns here; app.dart refreshes the plan on `/confirm` and
/// ignores `/cancel`.
const kCheckoutSuccessUrl = 'hoomi://subscription/confirm';
const kCheckoutCancelUrl = 'hoomi://subscription/cancel';

/// Android/iOS buy through the app store; every other platform (desktop,
/// web) buys through Stripe checkout in the browser.
bool get usesStorePurchases =>
    !kIsWeb &&
    (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS);

final paymentRepositoryProvider = Provider<PaymentRepository>((ref) {
  final repo = PaymentRepository(ref.watch(dioProvider));
  ref.onDispose(repo.dispose);
  return repo;
});

/// The store listing of the Premium subscription (localized price), or null
/// where there is no store (desktop/Stripe), the store is unavailable or the
/// product is not listed. The paywall falls back to its ARB price then.
final premiumProductProvider = FutureProvider.autoDispose<ProductDetails?>(
  (ref) => ref.watch(paymentRepositoryProvider).fetchPremiumProduct(),
);

class PaymentRepository {
  PaymentRepository(this._dio, {InAppPurchase? iap}) : _iapOverride = iap;

  final Dio _dio;
  final InAppPurchase? _iapOverride;
  InAppPurchase get _iap => _iapOverride ?? InAppPurchase.instance;

  StreamSubscription<List<PurchaseDetails>>? _iapSub;
  final _updates = StreamController<PurchaseDetails>.broadcast();

  /// Store purchase results (never `pending`), emitted after the
  /// subscription status has been refreshed. Screens wait on this instead of
  /// assuming `buyNonConsumable` returning means the purchase went through —
  /// it only means the store sheet opened.
  Stream<PurchaseDetails> get purchaseUpdates => _updates.stream;

  void initIAP(SubscriptionStatusNotifier notifier) {
    if (_iapSub != null) {
      return;
    }

    _iapSub = _iap.purchaseStream.listen(
      (details) => handlePurchaseUpdate(details, notifier),
      onDone: () {
        _iapSub?.cancel();
        _iapSub = null;
      },
    );
    // The server only learns about renewals from a re-sent receipt (store
    // notifications are optional). iOS re-delivers renewals and unfinished
    // transactions on launch by itself; Play needs a (silent) restore.
    if (usesStorePurchases && defaultTargetPlatform == TargetPlatform.android) {
      _iap.restorePurchases().catchError((Object e) {
        printLog('[PaymentRepository] launch restore failed: $e');
      });
    }
  }

  /// Store details (title, localized `price`) of [kPremiumProductId]; null
  /// when unavailable. Never throws: the price is display-only.
  Future<ProductDetails?> fetchPremiumProduct() async {
    if (!usesStorePurchases) return null;
    try {
      if (!await _iap.isAvailable()) return null;
      final response = await _iap.queryProductDetails({kPremiumProductId});
      return response.productDetails
          .where((p) => p.id == kPremiumProductId)
          .firstOrNull;
    } catch (e) {
      printLog('[PaymentRepository] fetchPremiumProduct failed: $e');
      return null;
    }
  }

  /// Starts a purchase of [productId] from the store, or opens Stripe
  /// checkout for [checkoutTier] where there is no store.
  Future<void> startPurchase({
    required String productId,
    required String checkoutTier,
  }) async {
    if (!usesStorePurchases) {
      await openStripeCheckout(checkoutTier);
      return;
    }

    if (!await _iap.isAvailable()) {
      throw const ServerException(message: 'In-app purchases unavailable.');
    }
    final response = await _iap.queryProductDetails({productId});
    final product = response.productDetails
        .where((p) => p.id == productId)
        .firstOrNull;
    if (product == null) {
      throw ServerException(message: 'Product $productId unavailable.');
    }
    await _iap.buyNonConsumable(
      purchaseParam: PurchaseParam(productDetails: product),
    );
  }

  Future<void> openStripeCheckout(String tier) async {
    final url = await fetchStripeCheckoutUrl(tier);
    final launched = await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
    );
    if (!launched) {
      throw const ServerException(message: 'Unable to open checkout URL.');
    }
  }

  /// POST /api/v1/subscription/checkout with the tier slug (`premium`,
  /// `selfhost`); the server resolves it to the admin-defined tier.
  Future<String> fetchStripeCheckoutUrl(
    String tier, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '/api/v1/subscription/checkout',
        data: {
          'tier': tier,
          'successUrl': kCheckoutSuccessUrl,
          'cancelUrl': kCheckoutCancelUrl,
        },
        cancelToken: cancelToken,
      ),
    );

    final url = response.data?['url'];
    if (url is! String || url.isEmpty) {
      throw const ServerException(message: 'Checkout URL missing from server.');
    }

    return url;
  }

  Future<SubscriptionStatus> fetchSubscriptionStatus({
    CancelToken? cancelToken,
  }) {
    // Offline: last server-verified tier, so premium modules don't lock
    // up without a connection. The server still enforces on every request.
    return fetchWithLastKnown(
      key: 'subscription_status',
      fetch: () async {
        final response = await _guard(
          () => _dio.get<Map<String, dynamic>>(
            '/api/v1/subscription/status',
            cancelToken: cancelToken,
          ),
        );
        return _usableStatus(response.data);
      },
      toJson: (s) => s.toJson(),
      fromJson: SubscriptionStatus.fromJson,
    );
  }

  /// Sends a store purchase to POST /api/v1/subscription/store-receipt;
  /// the server verifies it with Apple/Google, assigns the tier and answers
  /// with the new status. Idempotent per store transaction.
  Future<SubscriptionStatus> submitStoreReceipt(
    PurchaseDetails purchase, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '/api/v1/subscription/store-receipt',
        data: {
          'platform': defaultTargetPlatform == TargetPlatform.iOS
              ? 'ios'
              : 'android',
          'productId': purchase.productID,
          // StoreKit 2 signed transaction (JWS) / Play purchase token.
          'receipt': purchase.verificationData.serverVerificationData,
        },
        cancelToken: cancelToken,
      ),
    );
    return _usableStatus(response.data);
  }

  /// The server reports a lapsed plan as its tier with `isActive: false`;
  /// the app gates on Free then, so `tier` is what the user can use now.
  static SubscriptionStatus _usableStatus(Map<String, dynamic>? json) {
    final status = SubscriptionStatus.fromJson(json ?? const {});
    return status.isActive
        ? status
        : status.copyWith(tier: SubscriptionTier.free);
  }

  Future<void> handlePurchaseUpdate(
    List<PurchaseDetails> details,
    SubscriptionStatusNotifier notifier,
  ) async {
    for (final purchase in details) {
      var finish = purchase.pendingCompletePurchase;
      if (purchase.status == PurchaseStatus.purchased ||
          purchase.status == PurchaseStatus.restored) {
        try {
          notifier.setStatus(await submitStoreReceipt(purchase));
        } catch (e) {
          printLog('[PaymentRepository] store receipt rejected: $e');
          // Server unreachable or not set up: leave the transaction
          // unfinished so the store re-delivers it (and we re-send) on the
          // next launch. A definite refusal (4xx) is finished.
          final retryLater =
              e is! AppException ||
              e is NetworkException ||
              e is ServerException ||
              e is SessionExpiredException;
          if (retryLater) finish = false;
          purchase
            ..status = PurchaseStatus.error
            ..error = IAPError(
              source: kStoreReceiptErrorSource,
              code:
                  (e is AppException ? e.code : null) ??
                  (retryLater ? 'store_unavailable' : 'store_receipt_invalid'),
              message: e is AppException ? e.message : '$e',
            );
        }
      }

      if (finish) {
        await _iap.completePurchase(purchase);
      }
      if (purchase.status != PurchaseStatus.pending && !_updates.isClosed) {
        _updates.add(purchase);
      }
    }
  }

  /// Re-delivers store purchases through [purchaseUpdates]. Without a store
  /// there is nothing to restore; callers refresh the status instead.
  Future<void> restorePurchases() async {
    if (!usesStorePurchases) return;
    await _iap.restorePurchases();
  }

  /// True when [serverUrl] answers Hoomi's `/api/v1/status` with a 2xx —
  /// a plain website at that address does not count as a Hoomi server.
  Future<bool> checkServerHealth(
    String serverUrl, {
    CancelToken? cancelToken,
  }) async {
    final bareDio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );

    try {
      final response = await bareDio.getUri<void>(
        Uri.parse('${normalizeServerUrl(serverUrl)}${AuthApiPaths.status}'),
        cancelToken: cancelToken,
      );
      final code = response.statusCode;
      return code != null && code >= 200 && code < 300;
    } catch (e) {
      printLog('[PaymentRepository] checkServerHealth failed: $e');
      return false;
    } finally {
      bareDio.close();
    }
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      final inner = error.error;
      if (inner is Exception) {
        throw inner;
      }
      throw ApiErrorMapper.map(error);
    }
  }

  void dispose() {
    _iapSub?.cancel();
    _iapSub = null;
    _updates.close();
  }
}
