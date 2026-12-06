import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/locations/data/floor_plan_controller.dart';

void main() {
  late Directory dir;

  setUp(() => dir = Directory.systemTemp.createTempSync('floor_plans'));
  tearDown(() => dir.deleteSync(recursive: true));

  Future<Uint8List> load(Future<Uint8List> Function() download, String plan) =>
      floorPlanBytesWithCache(
        download: download,
        cacheDir: Future.value(dir),
        locationId: 'loc-1',
        fileName: 'loc-1_$plan',
      );

  Future<Uint8List> offline() => Future.error(
    DioException.connectionError(
      requestOptions: RequestOptions(path: '/image'),
      reason: 'offline',
    ),
  );

  test('a downloaded plan is served from disk when offline', () async {
    final bytes = Uint8List.fromList([1, 2, 3]);
    expect(await load(() async => bytes, 'fp-1'), bytes);
    await Future<void>.delayed(const Duration(milliseconds: 20));

    expect(await load(offline, 'fp-1'), bytes);
  });

  test('a replaced plan drops the old file', () async {
    await load(() async => Uint8List.fromList([1]), 'fp-1');
    await Future<void>.delayed(const Duration(milliseconds: 20));
    await load(() async => Uint8List.fromList([2]), 'fp-2');
    await Future<void>.delayed(const Duration(milliseconds: 20));

    expect(File('${dir.path}/loc-1_fp-1').existsSync(), isFalse);
    expect(File('${dir.path}/loc-1_fp-2').existsSync(), isTrue);
  });

  test('no cached copy: the offline error surfaces', () {
    expect(load(offline, 'fp-9'), throwsA(isA<DioException>()));
  });
}
