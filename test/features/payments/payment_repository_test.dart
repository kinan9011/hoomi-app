import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/payments/data/payment_repository.dart';
import 'package:hoomi_app/features/payments/models/subscription_models.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'payments_fakes.dart';

class _FakeIap extends Fake implements InAppPurchase {
  _FakeIap(this.products);

  final List<ProductDetails> products;
  final bought = <String>[];
  int restores = 0;

  @override
  Future<bool> isAvailable() async => true;

  @override
  Future<ProductDetailsResponse> queryProductDetails(
    Set<String> identifiers,
  ) async => ProductDetailsResponse(
    productDetails: products,
    notFoundIDs: identifiers
        .where((id) => !products.any((p) => p.id == id))
        .toList(),
  );

  @override
  Future<bool> buyNonConsumable({required PurchaseParam purchaseParam}) async {
    bought.add(purchaseParam.productDetails.id);
    return true;
  }

  @override
  Future<void> restorePurchases({String? applicationUserName}) async =>
      restores++;

  final completed = <String>[];

  @override
  Future<void> completePurchase(PurchaseDetails purchase) async =>
      completed.add(purchase.productID);
}

/// Answers every request with [status]/[body] and records it.
class _Adapter implements HttpClientAdapter {
  _Adapter(this.status, this.body);

  final int status;
  final Object? body;
  final requests = <RequestOptions>[];

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    return ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }
}

Dio _dio(_Adapter adapter) => Dio()..httpClientAdapter = adapter;

PurchaseDetails _bought({String receipt = 'jws-or-token'}) => PurchaseDetails(
  productID: kPremiumProductId,
  verificationData: PurchaseVerificationData(
    localVerificationData: '',
    serverVerificationData: receipt,
    source: 'test',
  ),
  transactionDate: null,
  status: PurchaseStatus.purchased,
)..pendingCompletePurchase = true;

ProductDetails _product(String id) => ProductDetails(
  id: id,
  title: id,
  description: '',
  price: r'$1',
  rawPrice: 1,
  currencyCode: 'USD',
);

void _platform(TargetPlatform p) {
  debugDefaultTargetPlatformOverride = p;
  addTearDown(() => debugDefaultTargetPlatformOverride = null);
}

void main() {
  group('handlePurchaseUpdate', () {
    test(
      'sends the receipt, applies the returned tier, then reports',
      () async {
        _platform(TargetPlatform.iOS);
        final adapter = _Adapter(200, {
          'tier': 'premium',
          'isActive': true,
          'expiresAt': '2027-01-01T00:00:00Z',
        });
        final iap = _FakeIap([]);
        final repo = PaymentRepository(_dio(adapter), iap: iap);
        final notifier = FixedStatusNotifier(
          AsyncData(statusOf(SubscriptionTier.free)),
        );
        final seen = <PurchaseStatus>[];
        repo.purchaseUpdates.listen((p) => seen.add(p.status));

        await repo.handlePurchaseUpdate([
          purchaseOf(kPremiumProductId, PurchaseStatus.pending),
          _bought(),
          purchaseOf(kPremiumProductId, PurchaseStatus.canceled),
        ], notifier);
        await pumpEventQueue();

        final request = adapter.requests.single;
        expect(request.path, '/api/v1/subscription/store-receipt');
        expect(request.data, {
          'platform': 'ios',
          'productId': kPremiumProductId,
          'receipt': 'jws-or-token',
        });
        expect(notifier.state.value?.tier, SubscriptionTier.premium);
        expect(iap.completed, [kPremiumProductId]);
        // pending is not a verdict, so screens keep waiting on it.
        expect(seen, [PurchaseStatus.purchased, PurchaseStatus.canceled]);
        repo.dispose();
      },
    );

    test('a refused receipt is finished and reports the server code', () async {
      _platform(TargetPlatform.android);
      final adapter = _Adapter(409, {
        'error': 'in use',
        'code': 'store_receipt_in_use',
      });
      final iap = _FakeIap([]);
      final repo = PaymentRepository(_dio(adapter), iap: iap);
      final notifier = FixedStatusNotifier(
        AsyncData(statusOf(SubscriptionTier.free)),
      );
      final seen = <PurchaseDetails>[];
      repo.purchaseUpdates.listen(seen.add);

      await repo.handlePurchaseUpdate([_bought()], notifier);
      await pumpEventQueue();

      expect(adapter.requests.single.data['platform'], 'android');
      expect(seen.single.status, PurchaseStatus.error);
      expect(seen.single.error?.source, kStoreReceiptErrorSource);
      expect(seen.single.error?.code, 'store_receipt_in_use');
      expect(iap.completed, [kPremiumProductId]);
      expect(notifier.state.value?.tier, SubscriptionTier.free);
      repo.dispose();
    });

    test('an unverifiable receipt stays unfinished for a re-send', () async {
      _platform(TargetPlatform.android);
      final adapter = _Adapter(503, {
        'error': 'not configured',
        'code': 'store_verification_not_configured',
      });
      final iap = _FakeIap([]);
      final repo = PaymentRepository(_dio(adapter), iap: iap);
      final seen = <PurchaseDetails>[];
      repo.purchaseUpdates.listen(seen.add);

      await repo.handlePurchaseUpdate([
        _bought(),
      ], FixedStatusNotifier(AsyncData(statusOf(SubscriptionTier.free))));
      await pumpEventQueue();

      expect(seen.single.error?.code, 'store_verification_not_configured');
      expect(iap.completed, isEmpty);
      repo.dispose();
    });
  });

  test('status: a lapsed plan gates as Free', () async {
    SharedPreferences.setMockInitialValues({});
    final repo = PaymentRepository(
      _dio(
        _Adapter(200, {
          'tier': 'premium',
          'isActive': false,
          'expiresAt': '2026-01-01T00:00:00Z',
        }),
      ),
    );
    final status = await repo.fetchSubscriptionStatus();
    expect(status.tier, SubscriptionTier.free);
    expect(status.isActive, isFalse);
  });

  test('status: selfHost parses from the server slug', () async {
    SharedPreferences.setMockInitialValues({});
    final adapter = _Adapter(200, {
      'tier': 'selfHost',
      'isActive': true,
      'expiresAt': null,
    });
    final status = await PaymentRepository(
      _dio(adapter),
    ).fetchSubscriptionStatus();
    expect(adapter.requests.single.path, '/api/v1/subscription/status');
    expect(status.tier, SubscriptionTier.selfHost);
  });

  test('checkout sends the tier slug and the return links', () async {
    final adapter = _Adapter(200, {'url': 'https://checkout.example/s'});
    final url = await PaymentRepository(
      _dio(adapter),
    ).fetchStripeCheckoutUrl('premium');
    expect(url, 'https://checkout.example/s');
    expect(adapter.requests.single.data, {
      'tier': 'premium',
      'successUrl': kCheckoutSuccessUrl,
      'cancelUrl': kCheckoutCancelUrl,
    });
  });

  group('startPurchase', () {
    test('buys the product whose id matches, not the first one', () async {
      _platform(TargetPlatform.android);
      final iap = _FakeIap([
        _product('other.product'),
        _product(kPremiumProductId),
      ]);
      final repo = PaymentRepository(Dio(), iap: iap);

      await repo.startPurchase(
        productId: kPremiumProductId,
        checkoutTier: 'premium',
      );

      expect(iap.bought, [kPremiumProductId]);
    });

    test('throws when the store does not know the product', () async {
      _platform(TargetPlatform.iOS);
      final repo = PaymentRepository(Dio(), iap: _FakeIap([]));

      expect(
        repo.startPurchase(
          productId: kSelfHostProductId,
          checkoutTier: 'selfhost',
        ),
        throwsA(isA<ServerException>()),
      );
    });
  });

  test('restorePurchases only touches the store on mobile', () async {
    final iap = _FakeIap([]);
    final repo = PaymentRepository(Dio(), iap: iap);

    _platform(TargetPlatform.linux);
    await repo.restorePurchases();
    expect(iap.restores, 0);

    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    await repo.restorePurchases();
    expect(iap.restores, 1);
  });

  group('checkServerHealth', () {
    late HttpServer server;
    late String base;

    setUp(() async {
      server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      base = 'http://${server.address.host}:${server.port}';
      server.listen((req) {
        req.response.statusCode = req.uri.path == '/api/v1/status' ? 200 : 404;
        req.response.close();
      });
    });

    tearDown(() => server.close(force: true));

    test('probes /api/v1/status, tolerating a trailing slash', () async {
      final repo = PaymentRepository(Dio());
      expect(await repo.checkServerHealth('$base/'), isTrue);
    });

    test('a server without the Hoomi status route is not healthy', () async {
      final repo = PaymentRepository(Dio());
      expect(await repo.checkServerHealth('$base/not-hoomi'), isFalse);
    });

    test('an unreachable address is not healthy', () async {
      final repo = PaymentRepository(Dio());
      expect(await repo.checkServerHealth('http://127.0.0.1:1'), isFalse);
    });
  });
}
