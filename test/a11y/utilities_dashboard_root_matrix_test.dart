import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/features/utilities/data/utilities_meters_controller.dart';
import 'package:hoomi_app/features/utilities/data/utilities_repository.dart';
import 'package:hoomi_app/features/utilities/models/utilities_models.dart';
import 'package:hoomi_app/features/utilities/ui/utilities_dashboard_screen.dart';

import '../helpers/screen_matrix.dart';

MeterOut _meter({
  required String id,
  required String name,
  MeterType type = MeterType.electricity,
}) => MeterOut(id: id, groupId: 'g1', name: name, type: type, unit: 'kWh');

void main() {
  List<Override> buildOverrides() {
    final controller = UtilitiesMetersController(
      repository: UtilitiesRepository(Dio()),
      cancelToken: CancelToken(),
    );
    controller.state = controller.state.copyWith(
      status: UtilitiesMetersStatus.loaded,
      meters: [
        _meter(id: 'm1', name: 'Kitchen Meter'),
        _meter(id: 'm2', name: 'Water Meter', type: MeterType.water),
      ],
    );

    return [
      utilitiesMetersControllerProvider.overrideWith((ref) => controller),
      serverPreferencesStoreProvider.overrideWith(
        (ref) => InMemoryServerStore(),
      ),
    ];
  }

  testWidgets(
    'UtilitiesDashboardScreen renders across width/RTL/text-scale matrix without exceptions',
    (tester) async {
      await pumpScreenMatrix(
        tester,
        screenBuilder: () => const UtilitiesDashboardScreen(showAppBar: true),
        overrides: buildOverrides(),
      );
    },
  );

  testWidgets(
    'UtilitiesDashboardScreen meets tap-target and label guidelines at 390/en',
    (tester) async {
      await pumpScreenAt(
        tester,
        screenBuilder: () => const UtilitiesDashboardScreen(showAppBar: true),
        overrides: buildOverrides(),
        width: 390,
        locale: kMatrixLocaleEn,
      );

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    },
  );
}
