import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/templates/data/templates_controller.dart';
import 'package:hoomi_app/features/templates/ui/templates_screen.dart';

import '../helpers/screen_matrix.dart';

/// Fake controller: state is set in the constructor; all mutations are no-ops.
class FakeTemplatesController extends StateNotifier<TemplatesState>
    implements TemplatesController {
  FakeTemplatesController(TemplatesState initialState) : super(initialState);

  @override
  Future<void> load() async {}

  @override
  Future<void> loadMore() async {}

  @override
  void refresh() {}

  @override
  Future<bool> createTemplate(TemplateCreateBody body) async => false;

  @override
  Future<bool> updateTemplate(String id, TemplateUpdateBody body) async =>
      false;

  @override
  Future<void> deleteTemplate(String id) async {}

  @override
  Future<void> duplicateTemplate(String id) async {}

  @override
  Future<ItemSummary?> createItemFromTemplate(
    String id,
    String? locationId,
  ) async => null;
}

final _template = ItemTemplateSummary(
  id: '1',
  name: 'Template A',
  createdAt: DateTime(2024),
  updatedAt: DateTime(2024),
);

List<Override> _loadedOverrides() {
  return [
    templatesControllerProvider.overrideWith(
      (ref) => FakeTemplatesController(
        TemplatesState(
          status: TemplatesLoadStatus.loaded,
          templates: [_template],
          isSubmitting: false,
          isLoadingMore: false,
          currentPage: 1,
          hasMore: false,
        ),
      ),
    ),
  ];
}

void main() {
  testWidgets(
    'TemplatesScreen renders across width/RTL/text-scale matrix without exceptions',
    (tester) async {
      await pumpScreenMatrix(
        tester,
        screenBuilder: () => const TemplatesScreen(),
        overrides: _loadedOverrides(),
      );
    },
  );

  testWidgets(
    'TemplatesScreen meets tap-target and label guidelines at 390/en',
    (tester) async {
      await pumpScreenAt(
        tester,
        screenBuilder: () => const TemplatesScreen(),
        overrides: _loadedOverrides(),
        width: 390,
        locale: kMatrixLocaleEn,
      );

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    },
  );
}
