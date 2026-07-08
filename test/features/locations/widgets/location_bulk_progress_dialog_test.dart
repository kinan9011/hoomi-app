import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/locations/data/location_detail_controller.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/ui/widgets/location_bulk_progress_dialog.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  Widget wrap(Widget child) => MaterialApp(
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: child,
      );

  testWidgets('shows current/total progress + Cancel button', (tester) async {
    final controller = _StubController();
    controller.setBulkProgressForTest(
      const BulkProgress(
        done: 2,
        total: 5,
        currentLabel: 'Lamp',
        status: BulkProgressStatus.running,
      ),
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          locationDetailControllerProvider.overrideWith(
            (ref, id) => controller,
          ),
        ],
        child: wrap(const LocationBulkProgressDialog(locationId: 'loc-1')),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Lamp'), findsOneWidget);
    expect(find.byType(LinearProgressIndicator), findsOneWidget);
    expect(find.text('Cancel'), findsOneWidget);
  });

  testWidgets('Cancel invokes cancelBulkProgress', (tester) async {
    final controller = _StubController();
    controller.setBulkProgressForTest(
      const BulkProgress(
        done: 0,
        total: 3,
        currentLabel: 'X',
        status: BulkProgressStatus.running,
      ),
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          locationDetailControllerProvider.overrideWith(
            (ref, id) => controller,
          ),
        ],
        child: wrap(const LocationBulkProgressDialog(locationId: 'loc-1')),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pump();
    expect(controller.cancelCalled, isTrue);
  });
}

class _StubController extends LocationDetailController {
  _StubController()
      : super(
          locationId: 'loc-1',
          repository: _FakeLocationsRepository(),
          itemsRepository: _FakeItemsRepository(),
          cancelToken: CancelToken(),
        );

  bool cancelCalled = false;

  @override
  void cancelBulkProgress() {
    cancelCalled = true;
  }
}

class _FakeLocationsRepository extends LocationsRepository {
  _FakeLocationsRepository() : super(Dio());
}

class _FakeItemsRepository extends ItemsRepository {
  _FakeItemsRepository() : super(Dio());
}
