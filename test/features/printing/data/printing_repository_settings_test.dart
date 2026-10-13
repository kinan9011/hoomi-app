import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockDio extends Mock implements Dio {}

RequestOptions _options() => RequestOptions(path: '', extra: const {});

Response<T> _resp<T>(T data, {int status = 200}) =>
    Response<T>(requestOptions: _options(), data: data, statusCode: status);

void main() {
  late _MockDio dio;
  late PrintingRepository repo;

  setUp(() {
    dio = _MockDio();
    repo = PrintingRepository(dio);
  });

  setUpAll(() {
    registerFallbackValue(_options());
    registerFallbackValue(Options());
  });

  group('SettingsOut.externalCatalogEnabled', () {
    test('defaults to false on const ctor', () {
      const s = SettingsOut();
      expect(s.externalCatalogEnabled, isFalse);
    });

    test('defaults to false on fromJson when missing', () {
      final s = SettingsOut.fromJson(<String, dynamic>{
        'lowStockThreshold': 0.1,
        'analyticsWindowMonths': 3,
        'historyRetentionMonths': 12,
        'autoArchiveEmpty': true,
      });
      expect(s.externalCatalogEnabled, isFalse);
    });

    test('parses true when backend returns true', () {
      final s = SettingsOut.fromJson(<String, dynamic>{
        'externalCatalogEnabled': true,
      });
      expect(s.externalCatalogEnabled, isTrue);
    });

    test(
      'fetchSettings returns externalCatalogEnabled=false by default',
      () async {
        when(
          () => dio.get<Map<String, dynamic>>(
            any(),
            queryParameters: any(named: 'queryParameters'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => _resp<Map<String, dynamic>>(<String, dynamic>{}),
        );

        final out = await repo.fetchSettings();
        expect(out.externalCatalogEnabled, isFalse);
      },
    );
  });

  group('SettingsUpdate.externalCatalogEnabled — serialization', () {
    test('non-null serializes the boolean', () {
      final json = const SettingsUpdate(externalCatalogEnabled: true).toJson();
      expect(json['externalCatalogEnabled'], isTrue);
    });

    test(
      'null omits externalCatalogEnabled from wire (includeIfNull=false)',
      () {
        final json = const SettingsUpdate().toJson();
        expect(json.containsKey('externalCatalogEnabled'), isFalse);
      },
    );

    test('updateSettings sends externalCatalogEnabled=true', () async {
      Map<String, dynamic>? captured;
      when(
        () => dio.put<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        captured = invocation.namedArguments[#data] as Map<String, dynamic>;
        return _resp<Map<String, dynamic>>(<String, dynamic>{
          'externalCatalogEnabled': true,
        });
      });

      await repo.updateSettings(
        const SettingsUpdate(externalCatalogEnabled: true),
      );

      expect(captured!['externalCatalogEnabled'], isTrue);
    });
  });

  group('Settings JSON round-trip', () {
    test('toJson/fromJson preserves externalCatalogEnabled=true', () {
      const original = SettingsOut(
        lowStockThreshold: 0.10,
        analyticsWindowMonths: 3,
        historyRetentionMonths: 12,
        autoArchiveEmpty: true,
        externalCatalogEnabled: true,
      );
      final round = SettingsOut.fromJson(original.toJson());
      expect(round.externalCatalogEnabled, isTrue);
      expect(round.lowStockThreshold, 0.10);
      expect(round.autoArchiveEmpty, isTrue);
    });
  });
}
