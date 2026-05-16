import 'package:flutter_test/flutter_test.dart';
// ignore: unused_import
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mocktail/mocktail.dart';
import 'package:hoomi_app/features/reports/data/reports_repository.dart';
// ignore: unused_import
import 'package:hoomi_app/features/reports/ui/controllers/insurance_report_controller.dart';

class MockReportsRepository extends Mock implements ReportsRepository {}

void main() {
  late MockReportsRepository mockRepo;
  late ProviderContainer container;

  setUp(() {
    mockRepo = MockReportsRepository();
  });
  tearDown(() {
    container.dispose();
  });

  test('RPT-02: generate() calls getInsurancePdf with correct params', () async {
    container = ProviderContainer(
      overrides: [
        reportsRepositoryProvider.overrideWithValue(mockRepo),
      ],
    );
    fail('RPT-02: not implemented — will pass after plan 03');
  });
}
