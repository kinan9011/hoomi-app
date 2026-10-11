import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/app_exception.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/logging/logs.dart';
import '../../../core/offline/last_known_cache.dart';
import '../models/subscription_models.dart';
import 'subscription_status_notifier.dart';

const kPremiumProductId = 'com.swovo.hoomi.premium';
const kSelfHostProductId = 'com.swovo.hoomi.selfhost.onetime';

final paymentRepositoryProvider = Provider<PaymentRepository>((ref) {
  final repo = PaymentRepository(ref.watch(dioProvider));
  ref.onDispose(repo.dispose);
  return repo;
});

class PaymentRepository {
  PaymentRepository(this._dio);

  final Dio _dio;
  StreamSubscription<List<PurchaseDetails>>? _iapSub;

  void initIAP(SubscriptionStatusNotifier notifier) {
    if (_iapSub != null) {
      return;
    }

    _iapSub = InAppPurchase.instance.purchaseStream.listen(
      (details) => handlePurchaseUpdate(details, notifier),
      onDone: () {
        _iapSub?.cancel();
        _iapSub = null;
      },
    );
  }

  Future<ProductDetailsResponse> loadProducts(Set<String> ids) async {
    final available = await InAppPurchase.instance.isAvailable();
    if (!available) {
      throw const ServerException(message: 'In-app purchases unavailable.');
    }

    return InAppPurchase.instance.queryProductDetails(ids);
  }

  Future<void> purchasePremium(ProductDetails product) async {
    if (!_isMobile) {
      throw const ValidationException(
        message: 'Premium purchase is only available on mobile storefronts.',
      );
    }

    final param = PurchaseParam(productDetails: product);
    await InAppPurchase.instance.buyNonConsumable(purchaseParam: param);
  }

  Future<void> purchaseSelfHost(ProductDetails product) async {
    if (!_isMobile) {
      throw const ValidationException(
        message: 'Self-host purchase is only available on mobile storefronts.',
      );
    }

    final param = PurchaseParam(productDetails: product);
    await InAppPurchase.instance.buyNonConsumable(purchaseParam: param);
  }

  Future<void> openStripeCheckout(String tier) async {
    if (!_isDesktop) {
      throw const ValidationException(
        message: 'Stripe checkout is only available on desktop platforms.',
      );
    }

    final url = await fetchStripeCheckoutUrl(tier);
    final launched = await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
    );
    if (!launched) {
      throw const ServerException(message: 'Unable to open checkout URL.');
    }
  }

  Future<String> fetchStripeCheckoutUrl(
    String tier, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '/api/v1/subscription/checkout',
        data: {'tier': tier},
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
        return SubscriptionStatus.fromJson(response.data ?? const {});
      },
      toJson: (s) => s.toJson(),
      fromJson: SubscriptionStatus.fromJson,
    );
  }

  Future<void> handlePurchaseUpdate(
    List<PurchaseDetails> details,
    SubscriptionStatusNotifier notifier,
  ) async {
    for (final purchase in details) {
      switch (purchase.status) {
        case PurchaseStatus.purchased:
        case PurchaseStatus.restored:
          await notifier.refresh();
          break;
        case PurchaseStatus.pending:
        case PurchaseStatus.error:
        case PurchaseStatus.canceled:
          break;
      }

      if (purchase.pendingCompletePurchase) {
        await InAppPurchase.instance.completePurchase(purchase);
      }
    }
  }

  Future<void> restorePurchases() async {
    await InAppPurchase.instance.restorePurchases();
  }

  Future<bool> checkServerHealth(String url, {CancelToken? cancelToken}) async {
    final bareDio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );

    try {
      final response = await bareDio.getUri<void>(
        Uri.parse(url),
        cancelToken: cancelToken,
      );
      return response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300;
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
  }

  bool get _isMobile => Platform.isAndroid || Platform.isIOS;
  bool get _isDesktop =>
      Platform.isLinux || Platform.isMacOS || Platform.isWindows;
}
