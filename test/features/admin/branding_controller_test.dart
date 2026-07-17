import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/features/admin/controllers/branding_controller.dart';
import 'package:hoomi_app/features/admin/data/admin_repository.dart';
import 'package:hoomi_app/features/admin/models/admin_models.dart';

class MockAdminRepository extends Mock implements AdminRepository {}

void main() {
  late MockAdminRepository mockRepo;
  late ProviderContainer container;

  final tBranding = BrandingSettings(
    appName: 'Hoomi',
    supportUrl: 'https://support.hoomi.app',
    privacyUrl: 'https://hoomi.app/privacy',
    logoUrl: null,
  );

  final tInput = BrandingInput(
    appName: 'Hoomi',
    supportUrl: 'https://support.hoomi.app',
    privacyUrl: 'https://hoomi.app/privacy',
  );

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
      ],
    );
  });

  tearDown(() => container.dispose());

  group('BrandingController', () {
    test(
      'BRD-01: load() sets state.branding to AsyncData<BrandingSettings>',
      () async {
        when(
          () => mockRepo.fetchBranding(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => tBranding);

        final notifier = container.read(brandingControllerProvider.notifier);
        await notifier.load();

        final state = container.read(brandingControllerProvider);
        expect(state.branding, isA<AsyncData<BrandingSettings>>());
        expect(
          (state.branding as AsyncData<BrandingSettings>).value.appName,
          'Hoomi',
        );
      },
    );

    test('BRD-02: load() sets AsyncError when repo throws', () async {
      when(
        () => mockRepo.fetchBranding(cancelToken: any(named: 'cancelToken')),
      ).thenThrow(Exception('network'));

      final notifier = container.read(brandingControllerProvider.notifier);
      await notifier.load();

      expect(
        container.read(brandingControllerProvider).branding,
        isA<AsyncError>(),
      );
    });

    test(
      'BRD-03: save(input) calls repo.saveBranding then load() when no pendingLogoPath',
      () async {
        when(
          () => mockRepo.saveBranding(
            tInput,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async {});
        when(
          () => mockRepo.fetchBranding(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => tBranding);

        final notifier = container.read(brandingControllerProvider.notifier);
        await notifier.save(tInput);

        verify(
          () => mockRepo.saveBranding(
            tInput,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
        verifyNever(
          () => mockRepo.uploadLogo(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        );
      },
    );

    test(
      'BRD-04: save(input) calls uploadLogo when pendingLogoPath is set',
      () async {
        when(
          () => mockRepo.saveBranding(
            tInput,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async {});
        when(
          () => mockRepo.uploadLogo(
            '/path/to/logo.png',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async {});
        when(
          () => mockRepo.fetchBranding(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => tBranding);

        final notifier = container.read(brandingControllerProvider.notifier);
        notifier.pickLogo('/path/to/logo.png');
        await notifier.save(tInput);

        verify(
          () => mockRepo.uploadLogo(
            '/path/to/logo.png',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
      },
    );

    test('BRD-05: deleteLogo() calls repo.deleteLogo then load()', () async {
      when(
        () => mockRepo.deleteLogo(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async {});
      when(
        () => mockRepo.fetchBranding(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => tBranding);

      final notifier = container.read(brandingControllerProvider.notifier);
      await notifier.deleteLogo();

      verify(
        () => mockRepo.deleteLogo(cancelToken: any(named: 'cancelToken')),
      ).called(1);
    });
  });
}
