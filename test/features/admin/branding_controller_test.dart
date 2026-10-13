import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/admin/controllers/admin_support_links_controller.dart';
import 'package:hoomi_app/features/admin/controllers/branding_controller.dart';
import 'package:hoomi_app/features/admin/data/admin_repository.dart';
import 'package:hoomi_app/features/admin/models/admin_models.dart';

class MockAdminRepository extends Mock implements AdminRepository {}

void main() {
  late MockAdminRepository mockRepo;
  late ProviderContainer container;

  const tBranding = BrandingSettings(appName: 'Hoomi');
  const tWithLogo = BrandingSettings(
    appName: 'Hoomi',
    logoUrl: '/api/v1/branding/logo',
    hasCustomLogo: true,
  );
  const tInput = BrandingInput(appName: 'Hoomi');

  setUpAll(() => registerFallbackValue(<int>[]));

  setUp(() {
    mockRepo = MockAdminRepository();
    container = ProviderContainer(
      overrides: [
        brandingControllerProvider.overrideWith(
          (ref) => BrandingController(
            repository: mockRepo,
            cancelToken: CancelToken(),
          ),
        ),
        adminSupportLinksControllerProvider.overrideWith(
          (ref) => AdminSupportLinksController(
            repository: mockRepo,
            cancelToken: CancelToken(),
          ),
        ),
      ],
    );
  });

  tearDown(() => container.dispose());

  BrandingController notifier() =>
      container.read(brandingControllerProvider.notifier);

  group('BrandingController', () {
    test('BRD-01: load() fetches branding and the logo bytes', () async {
      when(
        () => mockRepo.fetchBranding(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => tWithLogo);
      when(
        () => mockRepo.fetchLogoBytes(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [1, 2, 3]);

      await notifier().load();

      final state = container.read(brandingControllerProvider);
      expect(state.branding.value?.appName, 'Hoomi');
      expect(state.logoBytes, [1, 2, 3]);
    });

    test('BRD-02: a failed first load is a full-page error', () async {
      when(
        () => mockRepo.fetchBranding(cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const NetworkException(message: 'offline'));

      await notifier().load();

      expect(
        container.read(brandingControllerProvider).branding,
        isA<AsyncError<BrandingSettings>>(),
      );
    });

    test('BRD-03: a failed refresh keeps the loaded data', () async {
      when(
        () => mockRepo.fetchBranding(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => tBranding);
      await notifier().load();
      when(
        () => mockRepo.fetchBranding(cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const NetworkException(message: 'offline'));

      await notifier().load();

      final state = container.read(brandingControllerProvider);
      expect(state.branding.value, tBranding);
      expect(state.sectionError, isA<NetworkException>());
    });

    test('BRD-04: save() without a picked logo never uploads', () async {
      when(
        () => mockRepo.saveBranding(
          tInput,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => tBranding);

      expect(await notifier().save(tInput), isTrue);

      verifyNever(
        () => mockRepo.uploadLogo(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });

    test('BRD-05: save() uploads the picked logo bytes', () async {
      final bytes = Uint8List.fromList([9, 9]);
      when(
        () => mockRepo.saveBranding(
          tInput,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => tBranding);
      when(
        () => mockRepo.uploadLogo(
          bytes,
          'logo.png',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => tWithLogo);

      notifier().pickLogo(bytes, 'logo.png');
      expect(await notifier().save(tInput), isTrue);

      final state = container.read(brandingControllerProvider);
      expect(state.pendingLogo, isNull);
      expect(state.logoBytes, bytes);
      expect(state.branding.value?.hasCustomLogo, isTrue);
    });

    test('BRD-06: a second save while one runs is ignored', () async {
      when(
        () => mockRepo.saveBranding(
          tInput,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {
        await Future<void>.delayed(const Duration(milliseconds: 10));
        return tBranding;
      });

      final results = await Future.wait([
        notifier().save(tInput),
        notifier().save(tInput),
      ]);

      expect(results, [isTrue, isFalse]);
      verify(
        () => mockRepo.saveBranding(
          tInput,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test('BRD-07: removing a never-uploaded logo skips the API', () async {
      notifier().pickLogo(Uint8List.fromList([1]), 'a.png');

      expect(await notifier().deleteLogo(), isTrue);

      expect(container.read(brandingControllerProvider).pendingLogo, isNull);
      verifyNever(
        () => mockRepo.deleteLogo(cancelToken: any(named: 'cancelToken')),
      );
    });

    test('BRD-08: deleteLogo() clears the remote logo', () async {
      when(
        () => mockRepo.fetchBranding(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => tWithLogo);
      when(
        () => mockRepo.fetchLogoBytes(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [1]);
      when(
        () => mockRepo.deleteLogo(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => tBranding);
      await notifier().load();

      expect(await notifier().deleteLogo(), isTrue);

      final state = container.read(brandingControllerProvider);
      expect(state.logoBytes, isNull);
      expect(state.branding.value?.hasCustomLogo, isFalse);
    });
  });

  group('AdminSupportLinksController', () {
    AdminSupportLinksController links() =>
        container.read(adminSupportLinksControllerProvider.notifier);

    const settings = BrandingSettings(
      appName: 'Hoomi',
      supportLinks: [
        SupportLink(label: 'A', url: 'https://a.example'),
        SupportLink(label: 'B', url: 'https://b.example'),
      ],
      helpLinks: HelpLinks(documentation: 'https://docs.example'),
    );

    setUp(() {
      when(
        () => mockRepo.fetchBranding(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => settings);
      when(
        () => mockRepo.updateHelpLinks(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});
      when(
        () => mockRepo.updateSupportLinks(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});
    });

    setUpAll(() {
      registerFallbackValue(const HelpLinks());
      registerFallbackValue(<SupportLink>[]);
    });

    test('tracks dirty state and discards back to the loaded values', () async {
      await links().load();
      final generation = container
          .read(adminSupportLinksControllerProvider)
          .generation;
      expect(
        container.read(adminSupportLinksControllerProvider).isDirty,
        false,
      );

      links().removeSupportLink(0);
      expect(container.read(adminSupportLinksControllerProvider).isDirty, true);

      links().discard();
      final state = container.read(adminSupportLinksControllerProvider);
      expect(state.isDirty, isFalse);
      expect(state.supportLinks.first.label, 'A');
      expect(state.generation, greaterThan(generation));
    });

    test('removing the first link keeps the second one intact', () async {
      await links().load();

      links().removeSupportLink(0);

      final remaining = container
          .read(adminSupportLinksControllerProvider)
          .supportLinks;
      expect(remaining.single.label, 'B');
    });

    test('save rejects non-http URLs before calling the API', () async {
      await links().load();
      links().updateSupportLink(
        0,
        const SupportLink(label: 'A', url: 'javascript:alert(1)'),
      );

      expect(await links().save(), isFalse);

      verifyNever(
        () => mockRepo.updateSupportLinks(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });

    test('a successful save becomes the new clean baseline', () async {
      await links().load();
      links().setDocsUrl(' https://new.example ');

      expect(await links().save(), isTrue);

      final state = container.read(adminSupportLinksControllerProvider);
      expect(state.isDirty, isFalse);
      expect(state.docsUrl, 'https://new.example');
    });
  });
}
