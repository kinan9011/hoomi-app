import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/templates/data/templates_providers.dart';
import 'package:hoomi_app/features/templates/ui/templates_screen.dart';

import '../helpers/screen_matrix.dart';

final _templates = [
  ItemTemplateSummary(
    id: '1',
    name: 'Template A',
    description: 'Office equipment with a fairly long description text',
    createdAt: DateTime(2024),
    updatedAt: DateTime(2024),
  ),
  ItemTemplateSummary(
    id: '2',
    name: 'A template with a very long name that has to wrap or ellipsize',
    createdAt: DateTime(2024),
    updatedAt: DateTime(2024),
  ),
];

List<Override> _loadedOverrides() => [
  templatesListProvider.overrideWith((ref) async => _templates),
  templatePermissionsProvider.overrideWithValue((
    create: true,
    edit: true,
    delete: true,
  )),
];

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
