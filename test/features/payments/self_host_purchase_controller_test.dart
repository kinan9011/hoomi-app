import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/env.dart';
import 'package:hoomi_app/features/payments/data/payment_repository.dart';
import 'package:hoomi_app/features/payments/data/self_host_purchase_controller.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import 'payments_fakes.dart';

void main() {
  late FakePaymentRepository repo;
  late SelfHostPurchaseController controller;

  setUp(() {
    repo = FakePaymentRepository();
    controller = SelfHostPurchaseController(repo, cancelToken: CancelToken());
  });

  void onPlatform(TargetPlatform p) {
    debugDefaultTargetPlatformOverride = p;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
  }

  group('purchase (store)', () {
    setUp(() => onPlatform(TargetPlatform.android));

    test('advances only once the store confirms the purchase', () async {
      repo.reply = PurchaseStatus.purchased;
      await controller.purchase();
      expect(repo.started, [kSelfHostProductId]);
      expect(controller.state.step, 1);
      expect(controller.state.isLoading, isFalse);
      expect(controller.state.error, isNull);
    });

    test('a cancelled purchase stays on step 0 without an error', () async {
      repo.reply = PurchaseStatus.canceled;
      await controller.purchase();
      expect(controller.state.step, 0);
      expect(controller.state.isLoading, isFalse);
      expect(controller.state.error, isNull);
    });

    test('a failed purchase stays on step 0 with an error', () async {
      repo.reply = PurchaseStatus.error;
      await controller.purchase();
      expect(controller.state.step, 0);
      expect(controller.state.error, SelfHostWizardError.purchase);
    });

    test('ignores outcomes for other products', () async {
      final pending = controller.purchase();
      await pumpEventQueue();
      repo.emit(purchaseOf(kPremiumProductId, PurchaseStatus.purchased));
      await pumpEventQueue();
      expect(controller.state.isLoading, isTrue);
      repo.emit(purchaseOf(kSelfHostProductId, PurchaseStatus.restored));
      await pending;
      expect(controller.state.step, 1);
    });

    test('is busy while waiting, so a second tap is ignored', () async {
      final first = controller.purchase();
      await pumpEventQueue();
      await controller.purchase();
      expect(repo.started, hasLength(1));
      repo.emit(purchaseOf(kSelfHostProductId, PurchaseStatus.purchased));
      await first;
    });
  });

  test('desktop moves on once Stripe checkout opened', () async {
    onPlatform(TargetPlatform.linux);
    await controller.purchase();
    expect(controller.state.step, 1);
  });

  test('a checkout that cannot start surfaces the purchase error', () async {
    onPlatform(TargetPlatform.windows);
    repo.startError = Exception('no network');
    await controller.purchase();
    expect(controller.state.step, 0);
    expect(controller.state.isLoading, isFalse);
    expect(controller.state.error, SelfHostWizardError.purchase);
  });

  group('checkHealth', () {
    test('normalizes the URL and records success', () async {
      await controller.checkHealth('https://hoomi.example.com/ ');
      expect(repo.checkedUrls, ['https://hoomi.example.com']);
      expect(controller.state.step, 2);
      expect(controller.state.healthCheckPassed, isTrue);
      expect(controller.state.serverUrl, 'https://hoomi.example.com');
    });

    test('unreachable server sets the unreachable error', () async {
      repo.healthy = false;
      await controller.checkHealth('https://down.example.com');
      expect(controller.state.healthCheckPassed, isFalse);
      expect(controller.state.error, SelfHostWizardError.unreachable);
      controller.returnToUrlStep();
      expect(controller.state.step, 1);
      expect(controller.state.error, isNull);
    });
  });

  test('finishAndSave switches the live server config, not only the '
      'stored preference', () async {
    final store = InMemoryServerStore();
    final config = ServerConfigController(store, null);
    await controller.checkHealth('https://self.example.com/');

    await controller.finishAndSave(config);

    expect(config.state.value!.currentBaseUrl, 'https://self.example.com');
    expect(config.state.value!.usesCustomUrl, isTrue);
    expect(
      await store.getString(Env.keyCustomServerUrl),
      'https://self.example.com',
    );
  });
}
