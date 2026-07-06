import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/routing/page_header_provider.dart';

void main() {
  group('PageHeaderController', () {
    test('starts as null', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      expect(container.read(pageHeaderProvider), isNull);
    });

    test('set stores the header', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      final controller = container.read(pageHeaderProvider.notifier);

      controller.set(const PageHeader(title: 'Bedroom'));

      expect(container.read(pageHeaderProvider)?.title, 'Bedroom');
    });

    test('clear returns state to null', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      final controller = container.read(pageHeaderProvider.notifier);

      controller.set(const PageHeader(title: 'Bedroom', actions: [Icon(Icons.edit)]));
      controller.clear();

      expect(container.read(pageHeaderProvider), isNull);
    });

    test('last set wins', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      final controller = container.read(pageHeaderProvider.notifier);

      controller.set(const PageHeader(title: 'First'));
      controller.set(const PageHeader(title: 'Second'));

      expect(container.read(pageHeaderProvider)?.title, 'Second');
    });
  });
}
