import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hoomi_app/features/payments/data/payment_repository.dart';
import 'package:hoomi_app/features/payments/data/subscription_status_notifier.dart';
import 'package:hoomi_app/features/payments/models/subscription_models.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

PurchaseDetails purchaseOf(String productId, PurchaseStatus status) =>
    PurchaseDetails(
      productID: productId,
      verificationData: PurchaseVerificationData(
        localVerificationData: '',
        serverVerificationData: '',
        source: 'test',
      ),
      transactionDate: null,
      status: status,
    );

/// Repository double: no Dio, no store. [reply] (when set) is emitted on
/// [purchaseUpdates] right after [startPurchase].
class FakePaymentRepository extends PaymentRepository {
  FakePaymentRepository() : super(Dio());

  final _ctrl = StreamController<PurchaseDetails>.broadcast();
  PurchaseStatus? reply;
  Object? startError;
  bool healthy = true;
  final started = <String>[];
  final checkedUrls = <String>[];
  int restores = 0;

  /// Store listing of Premium; null = store unavailable (desktop/Stripe).
  ProductDetails? premiumProduct;

  void emit(PurchaseDetails p) => _ctrl.add(p);

  @override
  Stream<PurchaseDetails> get purchaseUpdates => _ctrl.stream;

  @override
  Future<void> startPurchase({
    required String productId,
    required String checkoutTier,
  }) async {
    started.add(productId);
    if (startError != null) throw startError!;
    final r = reply;
    if (r != null) scheduleMicrotask(() => _ctrl.add(purchaseOf(productId, r)));
  }

  @override
  Future<ProductDetails?> fetchPremiumProduct() async => premiumProduct;

  @override
  Future<void> restorePurchases() async => restores++;

  @override
  Future<bool> checkServerHealth(
    String serverUrl, {
    CancelToken? cancelToken,
  }) async {
    checkedUrls.add(serverUrl);
    return healthy;
  }
}

/// Status notifier pinned to [initial]; `refresh()` counts instead of
/// fetching.
class FixedStatusNotifier extends SubscriptionStatusNotifier {
  FixedStatusNotifier(AsyncValue<SubscriptionStatus> initial)
    : super(FakePaymentRepository()) {
    state = initial;
  }

  int refreshes = 0;

  @override
  Future<void> load() async => refreshes++;
}

SubscriptionStatus statusOf(SubscriptionTier tier) =>
    SubscriptionStatus(tier: tier, isActive: true);

ProductDetails premiumProductOf(String price) => ProductDetails(
  id: kPremiumProductId,
  title: 'Hoomi Premium',
  description: 'Premium',
  price: price,
  rawPrice: 4.99,
  currencyCode: 'EUR',
);
